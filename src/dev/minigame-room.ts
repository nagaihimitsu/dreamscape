import { gameCatalog } from "../content/game-catalogs";
import { episodes, landmarks, sceneConditions, scenes } from "../content";
import { sceneFirstCity } from "../content/journeys";
import type { GameState } from "../domain/game";
import { openMiniGame } from "../domain/minigame";
import { landmarkOfScene } from "../domain/scene";
import { applyPlayerAction, listPlayerActions, playerActionChange } from "../domain/player-action";
import { debugQueryString, settingsQuery } from "./debug-query";
import { debugEpisodes, debugFlagIds, withDebugEpisodes } from "./debug-edits";
import { createDebugState, debugCityState, debugTargets, defaultDebugSettings, type DebugScene, type DebugSettings } from "./debug-state";
import { isArrivalInsert, isDepartInsert, isFinaleInsert, isHotelInsert, isShopScene, rollTickets, startArrivalInsertScene, startDepartInsertScene, startFinaleInsertScene, startHotelInsertScene, startShopScene, withRelationship } from "./scenario-builders";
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
  date: "date", guide: "tourism", scene: "encounter",
};

/**
 * How Debug opens a use's scene: its city and the Debug target of its main part (the date, the landmark of a guide, a
 * landmark's quiz scene, the encounter), with 場面の確認's defaults; or why it cannot (a message). A scene
 * of the hotel's moment opens in 場面の確認 (scene=hotel, 2026-11-16) the first time only, while a use may be on a branch of a
 * later night (its own `seen`), so it is not linked.
 */
export function miniGameUseLaunch(use: MiniGameUse): DebugSettings | string {
  const entry = scenes.find((scene) => scene.id === use.sceneId);
  // A landmark's quiz scene (docs/17 stage 2c-2): Debug's クイズ opens it from its visit.
  const quiz = !!entry && landmarks.some((landmark) => landmark.sceneId === entry.id);
  const scene = quiz ? "battle" : DEBUG_SCENE[use.kind];
  if (!entry || !scene) return `${use.sceneId}（${use.kind}）はDebugの場面の確認から開けません`;
  if (isShopScene(entry.id)) return `${use.sceneId}：店の場面です。自由時間の「店に入る」で流れます`;
  if (isHotelInsert(entry.id))
    return `${use.sceneId}：宿の時点（「休む」）の場面です。場面の確認の「宿の場面（休む）」で、初めて出るときの形を開けます（2回目からの分かれ道は、遊んで進めます）`;
  if (isArrivalInsert(entry.id)) return `${use.sceneId}：都市に着いた時点の場面です。新しい旅で、その都市に着いたときに流れます`;
  if (isDepartInsert(entry.id)) return `${use.sceneId}：都市を発つ時点の場面です。地図の「出発」で流れます`;
  if (isFinaleInsert(entry.id)) return `${use.sceneId}：都市のフィナーレの場面かその後のエピローグ、またはその時点の場面です。フィナーレを遊ぶと流れます`;
  const main = entry.main;
  const target = !main || quiz ? entry.id : "date" in main ? main.date : main.guide;
  const offered = debugTargets(sceneFirstCity(entry))[scene].find((item) => item.id === target);
  if (!offered || offered.unavailable) return `${use.sceneId}：Debugでは ${scene} ${target} を開けません${offered?.unavailable ? `（${offered.unavailable}）` : ""}`;
  const launch: DebugSettings = { ...defaultDebugSettings(sceneFirstCity(entry)), scene, id: target };
  return scene === "encounter" ? withEpisodesToReach(launch) : launch;
}

const reaching = new Map<string, DebugSettings>();
/** The story flags a condition needs set (its own, or each of an `all`'s), which Debug can give a scene's start. */
function neededFlags(condition: Condition | undefined): string[] {
  return !condition ? [] : "all" in condition ? condition.all.flatMap(neededFlags) : "flag" in condition ? [condition.flag] : [];
}

/**
 * An encounter whose landmark cannot be departed to once the city is done (its map event, a special battle, is played
 * already: the Egyptian museum's and Ibn Tulun's), that a cleared city no longer reaches (its `# until:` the city's
 * finale: Egypt's Khan el-Khalili coffee house, 2026-12-07), or that Debug's cleared city has played already (a scene after a
 * landmark's quiz scene, which the city's walk plays as the map does since docs/17 stage 2c-2: the Sphinx's papyrus shop),
 * opened from the city's start with the city's episodes finished one by one, as few as let it start (the same way a date
 * opens before an episode: dateBeforeEpisode). The flags its own `# when:` and its landmark's episode's `when:` need are
 * given too (Debug's 「フラグを得たことにする」: the letter's first reading, which the hotel's first night sets, also puts Khan
 * el-Khalili's and the Sphinx's episodes on the map); an episode not on the map then is passed over.
 * The launch as it is when it starts as it is, or when no number of episodes lets it.
 */
function withEpisodesToReach(launch: DebugSettings): DebugSettings {
  const key = `${launch.cityId}|${launch.id}`;
  const known = reaching.get(key);
  if (known) return known;
  const starts = (settings: DebugSettings) => {
    try { createDebugState(settings); return true; } catch { return false; }
  };
  const offered = debugFlagIds(launch.cityId ?? "");
  const landmarkId = landmarkOfScene(launch.id);
  const visit = landmarkId ? episodes.find((episode) => episode.landmarkId === landmarkId) : undefined;
  const flags = [...new Set([...neededFlags(scenes.find((scene) => scene.id === launch.id)?.when), ...neededFlags(visit?.when)])]
    .filter((id) => offered.includes(id));
  const initial = (ids: readonly string[]): DebugSettings => ({ ...launch, progress: "initial", episodes: [...ids], ...(flags.length ? { flags } : {}) });
  const finishes = (ids: readonly string[]) => {
    try { withDebugEpisodes(debugCityState(launch.cityId ?? "", "initial"), ids); return true; } catch { return false; }
  };
  let found = launch;
  if (!starts(launch)) {
    let chosen: string[] = [];
    for (const id of [...debugEpisodes(launch.cityId ?? "").map((episode) => episode.id), null]) {
      const attempt = initial(chosen);
      if (starts(attempt)) { found = attempt; break; }
      if (id !== null && finishes([...chosen, id])) chosen = [...chosen, id];
    }
  }
  reaching.set(key, found);
  return found;
}

/**
 * The Debug launch URL (`?debug&…`) that opens a use's scene on the use's own branch, or why it cannot be opened: 場面の確認's
 * settings, or for a date whose story asks whether an item is held or an episode is done, the settings without the item
 * or before the episode when only those reach the use (Akbar's Tomb's sunglasses, Lodhi Garden's 「一緒に言おう」:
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
  const active = (state: GameState) => state.activeScene ?? state.activeTourism ?? state.activeDate;
  // The scene a state shows: the walk stays in the one it opened.
  const sceneOf = (state: GameState) => JSON.stringify([state.activeScene?.sceneId,
    state.activeTourism?.landmarkId, state.activeDate?.dateId]);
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
 * the city's start (startDepartInsertScene); for a city finale's scene or a scene at it (`# at: scene <the finale's scene>`;
 * docs/17 stage 2c-3a), through the finale played from the city's start (startFinaleInsertScene); or why it cannot (a message).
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
 * Debug's state holds (the settings' `without`): Debug's cleared city holds every item met on the way (the rain attar
 * bought in Delhi), so the branch for a player who never got it (Akbar's Tomb's sunglasses) is walked and linked too.
 */
function dateWithoutHeldItems(settings: DebugSettings): DebugSettings[] {
  if (settings.scene !== "date") return [];
  const read = scenes.find((scene) => scene.main && "date" in scene.main && scene.main.date === settings.id)?.conds ?? [];
  const items = read.map((text) => /^item (\S+) held$/u.exec(text)?.[1]).filter((id): id is string => !!id);
  if (!items.length) return [];
  const base = debugCityState(settings.cityId ?? "", settings.progress);
  return items.filter((id) => base.inventory[id] === "held").map((id) => ({ ...settings, without: [id] }));
}

/**
 * A date whose story reads whether an episode is done (`cond("episode <id>")`), opened again before it (the settings'
 * `before`; createDebugState builds it from the city's start): Debug's cleared city has done every episode, so Lodhi
 * Garden's branch for a player who has not seen Humayun's Tomb, with its 「一緒に言おう」, is walked and linked too.
 */
function dateBeforeEpisodes(settings: DebugSettings): DebugSettings[] {
  if (settings.scene !== "date") return [];
  const read = scenes.find((scene) => scene.main && "date" in scene.main && scene.main.date === settings.id)?.conds ?? [];
  return read.map((text) => /^episode (\S+)$/u.exec(text)?.[1]).filter((id): id is string => !!id).map((before) => ({ ...settings, progress: "initial" as const, before }));
}

/** The branches of a date Debug opens besides 場面の確認's: without a held item, before an episode; those it cannot start are left out. */
function dateBranches(settings: DebugSettings): { settings: DebugSettings; state: GameState }[] {
  return [...dateWithoutHeldItems(settings), ...dateBeforeEpisodes(settings)].flatMap((branch) => {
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
 * story asks about: dateWithoutHeldItems; and before each episode it asks about: dateBeforeEpisodes); a hotel-moment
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
  // A scene of the finale moment: the city's earlier battles played from its start, then the finale until the scene starts.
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
