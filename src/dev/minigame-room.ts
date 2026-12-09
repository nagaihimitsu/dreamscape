import { gameCatalog } from "../content/game-catalogs";
import { getCityContent, sceneConditions, scenes } from "../content";
import { sceneFirstCity } from "../content/journeys";
import type { GameState } from "../domain/game";
import { openMiniGame } from "../domain/minigame";
import { applyPlayerAction, listPlayerActions, playerActionChange } from "../domain/player-action";
import { debugQueryString, settingsQuery } from "./debug-query";
import { cityStoryScenes } from "./debug-edits";
import { createDebugState, debugCityState, debugSettingsToReach, debugTargets, defaultDebugSettings, type DebugScene, type DebugSettings } from "./debug-state";
import { isArrivalInsert, isDepartInsert, isFinaleInsert, isHotelInsert, isShopScene, landmarkOfMapScene, rollTickets, startArrivalInsertScene, startDepartInsertScene, startFinaleInsertScene, startHotelInsertScene, startShopScene, withRelationship } from "./scenario-builders";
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

/** The Debug scene each scene kind opens through (an arrival and a tour leg open with their city's start). */
const DEBUG_SCENE: Partial<Record<MiniGameUse["kind"], DebugScene>> = {
  scene: "encounter",
};

/**
 * How Debug opens a use's scene: its city and the Debug target of its scene (a date: a scene a date event of the map starts,
 * docs/17 stage 4b; a landmark's quiz scene (its guide and observation are in it; docs/17 stage 3b); the encounter), with 場面の確認's defaults; or why it cannot (a message). A scene
 * of the hotel's moment opens in 場面の確認 (scene=hotel, 2026-11-16) the first time only, while a use may be on a branch of a
 * later night (its own `seen`), so it is not linked.
 */
export function miniGameUseLaunch(use: MiniGameUse): DebugSettings | string {
  const entry = scenes.find((scene) => scene.id === use.sceneId);
  // A landmark's quiz scene (docs/17 stage 2c-2): Debug's クイズ opens it as its map event does (stage 3c-2).
  const quiz = !!entry && !!landmarkOfMapScene(entry.id);
  const date = !!entry && getCityContent(sceneFirstCity(entry)).travel.events.some((event) => event.id === entry.id && event.category === "date");
  const scene = quiz ? "battle" : date ? "date" : DEBUG_SCENE[use.kind];
  if (!entry || !scene) return `${use.sceneId}（${use.kind}）はDebugの場面の確認から開けません`;
  if (isShopScene(entry.id)) return `${use.sceneId}：店の場面です。自由時間の「店に入る」で流れます`;
  if (isHotelInsert(entry.id))
    return `${use.sceneId}：宿の時点（「休む」）の場面です。場面の確認の「宿の場面（休む）」で、初めて出るときの形を開けます（2回目からの分かれ道は、遊んで進めます）`;
  if (isArrivalInsert(entry.id)) return `${use.sceneId}：都市に着いた時点の場面です。新しい旅で、その都市に着いたときに流れます`;
  if (isDepartInsert(entry.id)) return `${use.sceneId}：都市を発つ時点の場面です。地図の「出発」で流れます`;
  if (isFinaleInsert(entry.id)) return `${use.sceneId}：都市の最後の場面かその後のエピローグ、またはその時点の場面です。最後の場面を遊ぶと流れます`;
  const target = entry.id;
  const offered = debugTargets(sceneFirstCity(entry))[scene].find((item) => item.id === target);
  if (!offered || offered.unavailable) return `${use.sceneId}：Debugでは ${scene} ${target} を開けません${offered?.unavailable ? `（${offered.unavailable}）` : ""}`;
  const launch: DebugSettings = { ...defaultDebugSettings(sceneFirstCity(entry)), scene, id: target };
  return scene === "encounter" ? debugSettingsToReach(launch) : launch;
}

/**
 * The Debug launch URL (`?debug&…`) that opens a use's scene on the use's own branch, or why it cannot be opened: 場面の確認's
 * settings, or for a date whose story asks whether an item is held or a 話 is done, the settings without the item
 * or before the 話 when only those reach the use (Akbar's Tomb's sunglasses, Lodhi Garden's 「一緒に言おう」:
 * dateBranches, which the content test walks too).
 */
export function miniGameUseUrl(use: MiniGameUse): { url: string } | { reason: string } {
  const launch = miniGameUseLaunch(use);
  return typeof launch === "string" ? { reason: launch } : { url: debugQueryString(settingsQuery("real", useBranch(use, launch))) };
}

const branches = new Map<string, DebugSettings>();
function useBranch(use: MiniGameUse, launch: DebugSettings): DebugSettings {
  const key = miniGameUseKey(use);
  const known = branches.get(key);
  if (known) return known;
  const variants = dateBranches(launch);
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
 * How the content test opens a use's scene: through 場面の確認 (Debug's settings), or, for a scene of the hotel's moment
 * (`# at: hotel …`, which 場面の確認 does not list), through 「休む」 after its city is cleared (startHotelInsertScene, with
 * 場面の確認's defaults for the relationship); for a scene of a city's arrival (`# at: arrive …`), through that arrival as a
 * new game reaches it (startArrivalInsertScene); for a scene of a city's departure (`# at: depart …`), through 「出発」 from
 * the city's start (startDepartInsertScene); for the city's last map scene or a scene at it (`# at: scene <the last scene>`;
 * docs/17 stage 2c-3a), through the last scene played from the city's start (startFinaleInsertScene); or why it cannot (a message).
 */
export type MiniGameUseOpening = { kind: "debug"; settings: DebugSettings } | { kind: "hotel" | "shop" | "arrive" | "depart" | "finale"; settings: DebugSettings; sceneId: string };

export function miniGameUseOpening(use: MiniGameUse): MiniGameUseOpening | string {
  const entry = scenes.find((scene) => scene.id === use.sceneId);
  if (entry && isShopScene(entry.id)) return { kind: "shop", settings: { ...defaultDebugSettings(sceneFirstCity(entry)), scene: "encounter", id: entry.id }, sceneId: entry.id };
  if (entry && isHotelInsert(entry.id)) return { kind: "hotel", settings: { ...defaultDebugSettings(sceneFirstCity(entry)), scene: "encounter", id: entry.id }, sceneId: entry.id };
  if (entry && isArrivalInsert(entry.id)) return { kind: "arrive", settings: { ...defaultDebugSettings(sceneFirstCity(entry)), scene: "encounter", id: entry.id }, sceneId: entry.id };
  if (entry && isDepartInsert(entry.id)) return { kind: "depart", settings: { ...defaultDebugSettings(sceneFirstCity(entry)), scene: "encounter", id: entry.id }, sceneId: entry.id };
  if (entry && isFinaleInsert(entry.id)) return { kind: "finale", settings: { ...defaultDebugSettings(sceneFirstCity(entry)), scene: "encounter", id: entry.id }, sceneId: entry.id };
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
 * A date whose story reads whether an item is held (`cond("item <id> held")`), opened again without each such item
 * Debug's state holds (the settings' `without`): Debug's cleared city holds every item met on the way, so the branch for a
 * player who never got it is walked and linked too. A state the save check refuses is left out (dateBranches): an item a
 * done scene gives is held (Delhi's rain attar, so Akbar's Tomb's sunglasses are reached by no state, 2026-12-08).
 */
function dateWithoutHeldItems(settings: DebugSettings): DebugSettings[] {
  if (settings.scene !== "date") return [];
  const read = scenes.find((scene) => scene.id === settings.id)?.conds ?? [];
  const items = read.map((text) => /^item (\S+) held$/u.exec(text)?.[1]).filter((id): id is string => !!id);
  if (!items.length) return [];
  const base = debugCityState(settings.cityId ?? "", settings.progress);
  return items.filter((id) => base.inventory[id] === "held").map((id) => ({ ...settings, without: [id] }));
}

/**
 * A date whose story reads whether a 話 of its city is done (`cond("done <scene>")`, a scene the map starts; debug-edits.ts
 * cityStoryScenes), opened again before it (the settings' `before`; createDebugState builds it from the city's start): Debug's
 * cleared city has done every 話, so Lodhi Garden's branch for a player who has not seen Humayun's Tomb, with its 「一緒に言おう」,
 * is walked and linked too.
 */
function dateBeforeStories(settings: DebugSettings): DebugSettings[] {
  if (settings.scene !== "date" || !settings.cityId) return [];
  const stories = cityStoryScenes(settings.cityId);
  const read = scenes.find((scene) => scene.id === settings.id)?.conds ?? [];
  return read.map((text) => /^done (\S+)$/u.exec(text)?.[1]).filter((id): id is string => !!id && stories.includes(id))
    .map((before) => ({ ...settings, progress: "initial" as const, before }));
}

/** The branches of a date Debug opens besides 場面の確認's: without a held item, before a 話; those it cannot start are left out. */
function dateBranches(settings: DebugSettings): { settings: DebugSettings; state: GameState }[] {
  return [...dateWithoutHeldItems(settings), ...dateBeforeStories(settings)].flatMap((branch) => {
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
 * The states a use's scene opens at for a reaction ticket: 場面の確認's one (a date also without each carried item its
 * story asks about: dateWithoutHeldItems; and before each 話 it asks about: dateBeforeStories); a hotel-moment
 * scene's, once per branch (hotelInsertBranches). A branch Debug cannot set up, or one where the scene does not start, is
 * left out (the test then names any use it did not reach); the first (no branch) must open.
 */
export function miniGameUseStates(opening: MiniGameUseOpening, roll: DebugSettings["roll"]): GameState[] {
  const settings = { ...opening.settings, roll };
  if (opening.kind === "debug") return [createDebugState(settings), ...dateBranches(settings).map((branch) => branch.state)];
  // A scene of the arrival moment: the city reached as a player reaches it, the arrival read until the scene starts.
  if (opening.kind === "arrive") return [startArrivalInsertScene(settings.cityId ?? "", opening.sceneId, rollTickets[roll])];
  // A scene of the departure moment: 「出発」 from the city's start (a city left only once cleared is cleared first).
  if (opening.kind === "depart")
    return [startDepartInsertScene(withRelationship(debugCityState(settings.cityId ?? "", "initial"), settings), opening.sceneId, rollTickets[roll])];
  // A scene at the city's last map scene: the city's earlier ones played from its start, then the last one until the scene starts.
  if (opening.kind === "finale")
    return [startFinaleInsertScene(withRelationship(debugCityState(settings.cityId ?? "", "initial"), settings), opening.sceneId, rollTickets[roll])];
  const base = withRelationship(debugCityState(settings.cityId ?? "", "completed"), settings);
  if (opening.kind === "shop") return [startShopScene(base, opening.sceneId, rollTickets[roll])];
  return hotelInsertBranches(opening.sceneId).flatMap((conds, index) => {
    try {
      return [startHotelInsertScene(base, opening.sceneId, rollTickets[roll], conds)];
    } catch (error) {
      if (index === 0) throw error;
      return [];
    }
  });
}
