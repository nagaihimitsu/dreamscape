import { gameCatalog } from "../content/game-catalogs";
import { sceneConditions, scenes } from "../content";
import { sceneFirstCity } from "../content/journeys";
import type { GameState } from "../domain/game";
import { openMiniGame } from "../domain/minigame";
import { applyPlayerAction, listPlayerActions, playerActionChange } from "../domain/player-action";
import { debugQueryString, settingsQuery } from "./debug-query";
import { cityStoryScenes } from "./debug-edits";
import {
  createDebugState, debugCityState, debugDefaultProgress, debugSceneRoute, debugSceneTargets, debugSettingsToReach, defaultDebugSettings, type DebugSettings,
} from "./debug-state";
import { rollTickets, startHotelInsertScene, withRelationship } from "./scenario-builders";
import { usableMoney } from "../domain/reservations";
import type { Condition } from "../content/condition-schemas";
import { miniGameOptionId, miniGameOutcomeIds, miniGameTagText } from "../minigames/tag";
import { miniGameUseKey, miniGameUseTag, type MiniGameUse } from "../minigames/uses";

// Debug's 「ミニゲームの見本」 (docs/13 6.6) and the content-driven test of every use (src/minigames/minigame-uses.test.ts):
// where the stories use each game (content:build's generated/minigame-uses.json, which each journey's part brings its
// share of) and how Debug opens each use's scene.

/**
 * Every use the build's walk met, as the game holds them once Debug has loaded every journey (src/main.tsx
 * loadAllJourneyContent; the unit tests bring every part): the game's own files name no journey (編パック計画の段階2e).
 */
export const miniGameUses: readonly MiniGameUse[] = gameCatalog<readonly MiniGameUse[]>("minigame-uses.json");

/**
 * How Debug opens a use's scene: its ID in its first city (debug-state.ts debugSceneRoute starts it as play does), with
 * 場面の確認's defaults; or why it cannot (a message). A scene of the hotel's moment opens in 場面の確認 the first time only, while
 * a use may be on a branch of a later night (its own `seen`), so it is not linked (miniGameUseOpening opens its branches).
 */
export function miniGameUseLaunch(use: MiniGameUse): DebugSettings | string {
  const entry = scenes.find((scene) => scene.id === use.sceneId);
  if (!entry) return `${use.sceneId}（${use.kind}）は登録された場面ではありません`;
  const cityId = sceneFirstCity(entry);
  const route = debugSceneRoute(entry.id, cityId);
  if (route.via === "hotel")
    return `${use.sceneId}：宿の時点（「休む」）の場面です。場面の確認で、初めて出るときの形を開けます（2回目からの分かれ道は、遊んで進めます）`;
  const offered = debugSceneTargets(cityId).find((item) => item.id === entry.id);
  if (!offered || offered.unavailable) return `${use.sceneId}：Debugでは開けません${offered?.unavailable ? `（${offered.unavailable}）` : ""}`;
  const launch: DebugSettings = { ...defaultDebugSettings(cityId), scene: entry.id, progress: debugDefaultProgress(cityId, entry.id) };
  return route.via === "moment" ? debugSettingsToReach(launch) : launch;
}

/**
 * The Debug launch URL (`?debug&…`) that opens a use's scene on the use's own branch, or why it cannot be opened: 場面の確認's
 * settings, or for a scene whose story asks whether an item is held or a 話 is done, the settings without the item
 * or before the 話 when only those reach the use (Lodhi Garden's 「一緒に言おう」:
 * sceneBranches, which the content test walks too).
 */
export function miniGameUseUrl(use: MiniGameUse): { url: string } | { reason: string } {
  const launch = miniGameUseLaunch(use);
  return typeof launch === "string" ? { reason: launch } : { url: debugQueryString(settingsQuery("real", branchReaching(use, launch))) };
}

const branches = new Map<string, DebugSettings>();
function branchReaching(use: MiniGameUse, launch: DebugSettings): DebugSettings {
  const key = miniGameUseKey(use);
  const known = branches.get(key);
  if (known) return known;
  const variants = sceneBranches(launch);
  const options = [{ settings: launch, state: variants.length ? createDebugState(launch) : null }, ...variants];
  const index = variants.length ? firstReaching(options.map((option) => option.state!), miniGameTagText(miniGameUseTag(use))) : 0;
  const branch = options[index]?.settings ?? launch;
  branches.set(key, branch);
  return branch;
}

/** How many places of a scene firstReaching looks at, all starts together, before it gives up (-1). */
const REACH_LIMIT = 3000;
/**
 * Which start (its index) reaches a mini-game whose tag reads `tagText` first, walking every start's scene by the player's
 * actions (every choice; each outcome of a mini-game on the way) one place at a time in turn, so a start that leads
 * there soon is found without walking the others to their ends; -1 when none does within REACH_LIMIT.
 */
function firstReaching(starts: readonly GameState[], tagText: string): number {
  const roll = () => 0;
  const active = (state: GameState) => state.activeScene;
  // The scene a state shows: the walk stays in the one it opened.
  const sceneOf = (state: GameState) => state.activeScene?.sceneId ?? "";
  const walks = starts.map((start) => ({ scene: sceneOf(start), waiting: [start], seen: new Set<string>() }));
  for (let step = 0; step < REACH_LIMIT && walks.some((walk) => walk.waiting.length); step++) {
    const index = step % walks.length;
    const walk = walks[index];
    const state = walk.waiting.pop();
    const scene = state && active(state);
    if (!state || !scene || sceneOf(state) !== walk.scene) continue;
    // Where the story is (its Ink state, line and phase; the budget its choices change), to walk each place once.
    const place = JSON.stringify(["storyState" in scene ? scene.storyState : "", "phase" in scene ? scene.phase : "",
      scene.frame?.text ?? "", state.travelBudget]);
    if (walk.seen.has(place)) continue;
    walk.seen.add(place);
    const game = openMiniGame(state);
    if (game && miniGameTagText(game.tag) === tagText) return index;
    for (const action of listPlayerActions(state)) {
      const next = applyPlayerAction(state, playerActionChange(action, roll), roll);
      if (next !== state) walk.waiting.push(next);
    }
  }
  return -1;
}

/**
 * How the content test opens a use's scene: as Debug opens it by its ID (its settings), or, for a scene of the hotel's moment
 * (`# at: hotel …`), through 「休む」 after its city is cleared once per branch of its story (startHotelInsertScene, with
 * 場面の確認's defaults for the relationship); or why it cannot (a message).
 */
export type MiniGameUseOpening = { kind: "debug"; settings: DebugSettings } | { kind: "hotel"; settings: DebugSettings; sceneId: string };

export function miniGameUseOpening(use: MiniGameUse): MiniGameUseOpening | string {
  const entry = scenes.find((scene) => scene.id === use.sceneId);
  if (entry && debugSceneRoute(entry.id, sceneFirstCity(entry)).via === "hotel")
    return { kind: "hotel", settings: { ...defaultDebugSettings(sceneFirstCity(entry)), scene: entry.id }, sceneId: entry.id };
  const launch = miniGameUseLaunch(use);
  return typeof launch === "string" ? launch : { kind: "debug", settings: launch };
}

/**
 * The branches of a hotel-moment scene the content test opens it at: none, and each `cond("…")` its story reads, alone (a
 * flag set, another scene seen), from the scene's own list of them; not its own `seen` (the scene runs once).
 */
export function hotelInsertBranches(sceneId: string): string[][] {
  const scene = scenes.find((item) => item.id === sceneId);
  const ownSeen = (text: string) => JSON.stringify(sceneConditions.conditions[text] ?? null).includes(`"${sceneId}"`);
  return [[], ...(scene?.conds ?? []).filter((text) => !ownSeen(text)).map((text) => [text])];
}

/**
 * A scene whose story reads whether an item is held (`cond("item <id> held")`), opened again without each such item
 * Debug's state holds (the settings' `without`): Debug's cleared city holds every item met on the way, so the branch for a
 * player who never got it is walked and linked too. A state the save check refuses is left out (sceneBranches): an item a
 * done scene gives is held (Delhi's rain attar: Akbar's Tomb read it for its sunglasses, which no state reached, so they
 * were taken out of the story, 2026-12-12).
 */
function withoutHeldItems(settings: DebugSettings): DebugSettings[] {
  const read = scenes.find((scene) => scene.id === settings.scene)?.conds ?? [];
  const items = read.map((text) => /^item (\S+) held$/u.exec(text)?.[1]).filter((id): id is string => !!id);
  if (!items.length) return [];
  const base = debugCityState(settings.cityId ?? "", settings.progress);
  return items.filter((id) => base.inventory[id] === "held").map((id) => ({ ...settings, without: [id] }));
}

/**
 * A scene whose story reads whether a 話 of its city is done (`cond("done <scene>")`, a scene the map starts; debug-edits.ts
 * cityStoryScenes), opened again before it (the settings' `before`; createDebugState builds it from the city's start): Debug's
 * cleared city has done every 話, so Lodhi Garden's branch for a player who has not seen Humayun's Tomb, with its 「一緒に言おう」,
 * is walked and linked too.
 */
function beforeStories(settings: DebugSettings): DebugSettings[] {
  if (!settings.cityId) return [];
  const stories = cityStoryScenes(settings.cityId);
  const read = scenes.find((scene) => scene.id === settings.scene)?.conds ?? [];
  return read.map((text) => /^done (\S+)$/u.exec(text)?.[1]).filter((id): id is string => !!id && stories.includes(id))
    .map((before) => ({ ...settings, progress: "initial" as const, before }));
}

/** The branches of a scene Debug opens besides 場面の確認's: without a held item, before a 話; those it cannot start are left out. */
function sceneBranches(settings: DebugSettings): { settings: DebugSettings; state: GameState }[] {
  return [...withoutHeldItems(settings), ...beforeStories(settings)].flatMap((branch) => {
    try {
      return [{ settings: branch, state: createDebugState(branch) }];
    } catch {
      return [];
    }
  });
}

/**
 * The money to spend a scene's own `# when:` guarantees when it opens (its `money` at least, alone or inside `all`; docs/13
 * 4.2: a payment the head's condition guarantees is always choosable, Egypt's boat at the stall, 2026-12-07); 0 when it
 * guarantees none.
 */
export function sceneGuaranteedMoney(sceneId: string): number {
  const least = (condition: Condition | undefined): number => !condition ? 0
    : "all" in condition ? Math.max(0, ...condition.all.map(least))
    : "money" in condition ? condition.money.atLeast ?? 0 : 0;
  return least(scenes.find((scene) => scene.id === sceneId)?.when);
}

/**
 * A scene whose mini-game outcomes pay money (docs/13 4.2: an outcome the player may not afford falls back, a haggle's
 * prices), opened again with the money to spend just short of each payment: the outcomes it cannot pay are greyed there,
 * and a play that ends on one takes its fallback. None for a scene whose outcomes pay nothing, nor for a payment its
 * `# when:` guarantees (the scene never opens with less: sceneGuaranteedMoney).
 */
export function miniGameShortPurseStates(state: GameState, sceneId: string): GameState[] {
  const optionIds = new Set(miniGameUses.filter((use) => use.sceneId === sceneId)
    .flatMap((use) => miniGameOutcomeIds(use.game).map((outcome) => miniGameOptionId(use, outcome))));
  const guaranteed = sceneGuaranteedMoney(sceneId);
  const payments = (scenes.find((scene) => scene.id === sceneId)?.options ?? [])
    .flatMap((option) => (optionIds.has(option.id) && (option.money ?? 0) < 0 && -option.money! > guaranteed ? [-option.money!] : []));
  return [...new Set(payments)].sort((a, b) => b - a)
    .map((amount) => ({ ...state, travelBudget: Math.max(0, state.travelBudget - usableMoney(state) + amount - 1) }));
}

/**
 * The states a use's scene opens at for a reaction ticket: 場面の確認's one (and without each carried item its story asks about:
 * withoutHeldItems; and before each 話 it asks about: beforeStories); a hotel-moment scene's, once per branch
 * (hotelInsertBranches). A branch Debug cannot set up, or one where the scene does not start, is left out (the test then names
 * any use it did not reach); the first (no branch) must open.
 */
export function miniGameUseStates(opening: MiniGameUseOpening, roll: DebugSettings["roll"]): GameState[] {
  const settings = { ...opening.settings, roll };
  if (opening.kind === "debug") return [createDebugState(settings), ...sceneBranches(settings).map((branch) => branch.state)];
  const base = withRelationship(debugCityState(settings.cityId ?? "", "completed"), settings);
  return hotelInsertBranches(opening.sceneId).flatMap((conds, index) => {
    try {
      return [startHotelInsertScene(base, opening.sceneId, rollTickets[roll], conds)];
    } catch (error) {
      if (index === 0) throw error;
      return [];
    }
  });
}
