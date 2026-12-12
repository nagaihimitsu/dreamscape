import { landmarkOfScene, insertedScenes, insertedSceneTitle, observedLandmarkOfScene, sceneLandmarkId } from "../domain/scene";
import { observeScenes } from "../domain/moments";
import { sceneById } from "../domain/scene-effects";
import { getCities, getCityContent, getCityTours, getTour, landmarks, scenes, type CityContent } from "../content";
import type { SceneEntry } from "../content/scene-schemas";
import { isTourOnlyPlace } from "../content/travel-schemas";
import { encounters } from "../content/encounters";
import type { GameState } from "../domain/game";
import { defaultJourneyId, getJourney, sceneRunsIn } from "../content/journeys";
import { clockText, debugSceneLabels, type DebugQuery, type DebugScene, type DebugSettings } from "./debug-query";
import {
  atPlace, cityDateSceneIds, cityFinaleSceneId, cityStart, completedCity, finishMapScene, isHotelInsert, landmarkOfMapScene, landmarkSceneId, openEpilogueScene, openLandmarkAt, openQuizScene,
  playCityToFinaleResult, cityEpilogueId, playFinale, rollTickets, startDateScene, startDebugInsertedScene, startHotelInsertScene, startOccasionScene, tourScene, withRelationship,
} from "./scenario-builders";
import {
  checkDebugClues, checkDebugFlags, checkDebugMet, checkDebugStories, cityStoryScenes, debugFlagIds, debugStories, withDebugClock, withDebugClues,
  withDebugFlags, withDebugMet, withDebugStage, withDebugStories,
} from "./debug-edits";
import type { Condition } from "../content/condition-schemas";

export type { DebugScene, DebugSettings } from "./debug-query";

/** Debug opens the first city of the default journey unless another city is chosen. */
export const defaultDebugCityId = getJourney(defaultJourneyId)!.cities[0].id;

/**
 * A scene target; `unavailable` says why Debug can never open it (the screen shows it disabled, a URL is refused), and
 * `unavailableKind` what kind of reason it is: an item Debug's states lack, or a tour-only place (scene=tour opens it).
 */
export type DebugTarget = { id: string; name: string; unavailable?: string; unavailableKind?: "item" | "tour" };

/** Debug opens a tour-only place's scenes (tour stage 2a) only through its tour. */
const TOUR_ONLY = { unavailable: "ツアーの場面（scene=tour）から開けます", unavailableKind: "tour" as const };

/**
 * Debug's states hold no items: items come only from encounters. An encounter met from an observation (`# at: observe`)
 * starts after the observation's scenes before it, played with their first choices (startInsertedScene),
 * so one whose every choice needs an item that no such scene gives never starts there (its observation
 * refuses it: 必要な品物を持っていません). One met before or after a landmark's main part follows its
 * moment, playing the encounters before it with their first choices, which may give the item; when
 * not, its start explains the rule.
 */
function encounterTarget(item: SceneEntry): DebugTarget {
  const name = insertedSceneTitle(item.id);
  const landmarkId = observedLandmarkOfScene(item.id);
  if (!landmarkId) return { id: item.id, name };
  const order = observeScenes(landmarkId);
  const givenBefore = new Set(order.slice(0, Math.max(0, order.indexOf(item.id))).flatMap((id) => sceneById(id)?.done.items ?? []));
  // The item a choice gives away or uses (`# give:`, `# use:`): it needs it.
  const spends = (option: SceneEntry["options"][number]) => option.give?.item ?? option.use;
  const choices = item.options.filter((option) => !option.later);
  const needed = choices.length && choices.every((option) => spends(option) && !givenBefore.has(spends(option)!))
    ? [...new Set(choices.map((option) => spends(option)!))] : [];
  const names = needed.map((id) => `「${encounters.items.find((entry) => entry.id === id)?.nameJa ?? id}」`).join("・");
  return { id: item.id, name, ...(needed.length ? { unavailable: `品物${names}が必要なため開けません`, unavailableKind: "item" as const } : {}) };
}

/**
 * A scene of the hotel's moment (`# at: hotel …`; 2026-11-16, scene=hotel): its title (else 「宿の場面」) and when it runs, before
 * the night's rest (a negative `# priority:`) or the morning after.
 */
function hotelTarget(scene: SceneEntry): DebugTarget {
  const night = typeof scene.priority === "number" && scene.priority < 0;
  return { id: scene.id, name: `${scene.title ?? "宿の場面"}（${night ? "休む前の夜" : "翌朝"}）` };
}

/** The first target Debug can open, as the scene picker (場面の確認) preselects it. */
export function firstDebugTarget(targets: readonly DebugTarget[]): string {
  return targets.find((item) => !item.unavailable)?.id ?? "";
}

/** What each scene of the scene picker (場面の確認) lists for a city. */
export function debugTargets(cityId: string): Record<DebugScene, DebugTarget[]> {
  const { city, travel, travelSettings } = getCityContent(cityId);
  // A tour-only place's landmarks and map events (tour stage 2a): their scenes open only through the tour.
  const tourOnly = new Set(travel.places.filter((place) => isTourOnlyPlace(place)).flatMap((place) => [place.id, ...(place.landmarkIds ?? [])]));
  const atTourOnly = (landmarkId: string | null | undefined, eventId?: string) => (!!landmarkId && tourOnly.has(landmarkId)) ||
    (eventId !== undefined && tourOnly.has(travel.events.find((event) => event.id === eventId)?.placeId ?? ""));
  const mark = (target: DebugTarget, tour: boolean): DebugTarget => (tour ? { ...target, ...TOUR_ONLY } : target);
  // A landmark's scene (its guide, observation and quiz; docs/17 stage 3b), the one its map event opens (landmarkSceneId; stage 3c-2):
  // a landmark with none at its place (one that keeps the clues of a scene's reasoning quiz, stage 2c-1) is not listed.
  const visited = landmarks.flatMap((item) => {
    const sceneId = item.cityId === cityId ? landmarkSceneId(item.id) : undefined;
    return sceneId ? [{ ...item, sceneId }] : [];
  });
  // The city's last map scene (its epilogue follows it; scenario-builders.ts cityFinaleSceneId).
  const finale = cityFinaleSceneId(cityId);
  return {
    tourism: visited.map((item) => mark({ id: item.id, name: item.nameJa }, atTourOnly(item.id))),
    // The city's quiz scenes (docs/17 stages 2c-2, 2c-3a): its landmarks', opened as their map events open them, and its last map
    // scene, opened from its map event.
    battle: [
      ...visited.map((item) => mark({ id: item.sceneId, name: sceneById(item.sceneId)?.title ?? item.nameJa }, atTourOnly(item.id, item.sceneId))),
      ...(finale ? [mark({ id: finale, name: sceneById(finale)?.title ?? finale }, atTourOnly(undefined, finale))] : []),
    ],
    // The scenes at a landmark's scene or place (a scene of another moment, stage 4, runs when its moment opens in play: the hotel…).
    encounter: insertedScenes().filter((item) => item.cityId === cityId && sceneLandmarkId(item))
      .map((item) => (atTourOnly(sceneLandmarkId(item)) ? { id: item.id, name: insertedSceneTitle(item.id), ...TOUR_ONLY } : encounterTarget(item))),
    // The dates (the map's scenes but its landmarks' and its last: scenario-builders.ts cityDateSceneIds; docs/17 stage 5), the
    // confession (2026-11-16) and her answer to a deferral among them, each opened after Debug's records of what it needs (startDateScene).
    date: cityDateSceneIds(cityId).flatMap((id) => {
      const scene = sceneById(id);
      const event = travel.events.find((item) => item.id === id);
      return scene && event ? [mark({ id: scene.id, name: `${scene.title ?? event.titleJa}${scene.confession === "confess" ? "（告白）" : ""}` }, atTourOnly(undefined, scene.id))] : [];
    }),
    epilogue: finale && cityEpilogueId(cityId) ? [{ id: finale, name: `${city.nameJa}のエピローグ` }] : [],
    occasion: visited.map((item) => mark({ id: item.id, name: `${item.nameJa}の時点` }, atTourOnly(item.id))),
    tour: getCityTours(cityId).map((item) => ({ id: item.id, name: item.titleJa })),
    // Free time (the map) at a place of the city, the hotel first (where a day starts).
    free: [...travel.places].sort((a, b) => Number(b.id === travelSettings.hotelPlaceId) - Number(a.id === travelSettings.hotelPlaceId))
      .map((place) => mark({ id: place.id, name: place.nameJa }, isTourOnlyPlace(place))),
    // The hotel's moment's scenes (a sick night, the morning after), opened through 「休む」 (startHotelInsertScene).
    hotel: scenes.filter((scene) => sceneRunsIn(scene, cityId) && isHotelInsert(scene.id)).map(hotelTarget),
  };
}

/** The scene picker's starting values for a city. */
export function defaultDebugSettings(cityId = defaultDebugCityId): DebugSettings {
  return { cityId, scene: "tourism", id: firstDebugTarget(debugTargets(cityId).tourism), progress: "completed",
    affection: 0, trust: 0, spark: 0, roll: "positive" };
}

export type DebugLaunch = { kind: "scene"; settings: DebugSettings } | { kind: "map"; cityId: string };

/** Check a launch URL against the content and fill the omitted values; throws a message for the person. */
export function resolveDebugLaunch(query: DebugQuery): DebugLaunch {
  const cityId = query.cityId ?? defaultDebugCityId;
  const city = getCities().find((item) => item.id === cityId);
  if (!city) throw new Error(`都市「${cityId}」は登録されていません。${query.dataMode === "fixture" ? "" : "仮の場面の都市なら data=fixture を付けます。"}`);
  const prototype = city.productionStatus === "prototype";
  if (query.scene === "map") {
    if (!prototype) throw new Error(`地図・交通の確認（scene=map）は制作中の都市だけで使えます。${city.nameJa}では観光・クイズなどの場面を指定してください。`);
    return { kind: "map", cityId };
  }
  if (prototype) throw new Error(`${city.nameJa}は制作中の都市で、物語・クイズはまだありません。地図・交通は scene=map で確認できます。`);
  const label = debugSceneLabels[query.scene];
  const targets = debugTargets(cityId)[query.scene];
  if (!targets.length) throw new Error(`${city.nameJa}には「${label}」の場面がありません。`);
  const id = query.target ?? firstDebugTarget(targets);
  if (!id) throw new Error(`${city.nameJa}の「${label}」は、どれもDebugでは開けません（理由は場面の確認の一覧にあります）。`);
  const target = targets.find((item) => item.id === id);
  if (!target) throw new Error(`「${id}」は${city.nameJa}の「${label}」にありません。`);
  if (target.unavailable)
    throw new Error(`「${id}」（${target.name}）は、${target.unavailable}。${target.unavailableKind === "item" ? "Debugの場面は品物を持たない状態から始まります。" : ""}`);
  checkDebugFlags(cityId, query.flags ?? []);
  checkDebugClues(cityId, query.clues ?? []);
  checkDebugMet(cityId, query.met ?? []);
  checkDebugStories(cityId, query.stories ?? []);
  const defaults = defaultDebugSettings(cityId);
  // A tour is booked before the city is cleared (a cleared city has played its tour): it starts at the city's start.
  const progress = query.progress ?? (query.scene === "tour" ? "initial" : defaults.progress);
  if (query.stories && progress === "completed" && !query.before)
    throw new Error("stories は旅の進行が「旅の開始時」（progress=initial）のときに使います。都市クリア後は、どの話も終えています。");
  return { kind: "scene", settings: { ...defaults, scene: query.scene, id,
    progress, affection: query.affection ?? defaults.affection,
    trust: query.trust ?? defaults.trust, spark: query.spark ?? defaults.spark, roll: query.roll ?? defaults.roll,
    ...(query.from ? { from: query.from } : {}), ...(query.prep ? { prep: query.prep } : {}), ...(query.step ? { step: query.step } : {}),
    ...(query.without ? { without: query.without } : {}), ...(query.before ? { before: query.before } : {}),
    ...(query.day !== undefined ? { day: query.day } : {}), ...(query.time !== undefined ? { time: query.time } : {}),
    ...(query.stories ? { stories: query.stories } : {}), ...(query.flags ? { flags: query.flags } : {}), ...(query.clues ? { clues: query.clues } : {}),
    ...(query.met ? { met: query.met } : {}), ...(query.stage !== undefined ? { stage: query.stage } : {}) } };
}

// Keyed by the city's content object: installing 仮の場面 again (possibly from another
// template city) registers new objects, so a cleared state of an older copy is never reused.
const completedByCity = new WeakMap<CityContent, GameState>();

/** Debug reuses a city's cleared state while it stays open (about 0.1 s per city to build). */
function completedJourney(cityId: string): GameState {
  const content = getCityContent(cityId);
  const cached = completedByCity.get(content) ?? completedCity(cityId);
  completedByCity.set(content, cached);
  return cached;
}

/** The state a Debug scene starts from: the city's start, or its cleared state (kept while Debug stays open). */
export function debugCityState(cityId: string, progress: DebugSettings["progress"]): GameState {
  return progress === "initial" ? cityStart(cityId) : completedJourney(cityId);
}

/** The state without the held items a date's `without` names (the branch of a player who never got them); each must be held. */
function withoutHeldItems(state: GameState, itemIds: readonly string[]): GameState {
  if (!itemIds.length) return state;
  const inventory = { ...state.inventory };
  for (const id of itemIds) {
    if (inventory[id] !== "held") throw new Error(`without の「${id}」は、Debugのこの場面の状態で持っている品物ではありません。`);
    delete inventory[id];
  }
  return { ...state, inventory };
}

/**
 * A date opened before a 話 its story asks about (`before`): Debug's cleared city has played every 話, so that branch (Lodhi
 * Garden's for a player who has not seen Humayun's Tomb) would never open. From the city's start, the city's other 話 (not its
 * last map scene; debug-edits.ts cityStoryScenes) are played one by one, in the map's order, until the date can start (its own
 * `when`); one that cannot be played that way (a tour's stop) is passed over.
 */
function dateBeforeStory(settings: DebugSettings, before: string, cityId: string): GameState {
  const stories = cityStoryScenes(cityId);
  if (!stories.includes(before))
    throw new Error(`before の「${before}」は、${getCityContent(cityId).city.nameJa}の地図から行く場面（最後の場面を除く）ではありません。`);
  if (settings.stories?.includes(before)) throw new Error(`「${before}」は before（まだ終えていない）と、終えたことにする話の両方に選ばれています。`);
  let state = cityStart(cityId);
  for (const next of [...stories.filter((id) => id !== before), null]) {
    try {
      return startDateScene(prepared(state, settings), settings.id, rollTickets[settings.roll]);
    } catch (error) {
      // The date's `when` is not met yet: one more 話.
      if (!next) throw new Error(`「${settings.id}」は「${before}」の前には始められません（${error instanceof Error ? error.message : String(error)}）`);
    }
    try {
      state = finishMapScene(state, next);
    } catch {
      // Not playable from here (a tour's stop, say): the next one.
    }
  }
  throw new Error(`「${settings.id}」は「${before}」の前には始められません`);
}

/**
 * The scene's starting state from its progress's: with the 話 it plays (played first), without the items `without` names, with the flags and the clues it adds, at its day and
 * time when one is chosen (the party at the hotel, where every scene's opener starts from; free time sets its clock at its
 * own place: openFreeTime), Debug's relationship values, its 恋の段階 when one is chosen (else the progress's own), and
 * the people it has met (last, so they are first met at the scene's day, time and place; free time meets them at its own
 * place and clock: openFreeTime).
 */
function prepared(state: GameState, settings: DebugSettings): GameState {
  const played = withDebugStories(state, settings.stories ?? []);
  const base = withDebugClues(withDebugFlags(withoutHeldItems(played, settings.without ?? []), settings.flags ?? []), settings.clues ?? []);
  const clocked = settings.scene === "free" || (settings.day === undefined && settings.time === undefined) ? base
    : withDebugClock(atPlace(base, base.travel.hotelPlaceId), { day: settings.day, minute: settings.time });
  const related = withRelationship(clocked, settings);
  const staged = settings.stage === undefined ? related : withDebugStage(related, settings.stage);
  return settings.scene === "free" ? staged : withDebugMet(staged, settings.met ?? []);
}

/**
 * Free time (scene=free) at a place of the city, its clock at the settings' day and time (each the progress's own when left out),
 * with the people it has met (first met there and then).
 */
function openFreeTime(state: GameState, placeId: string, settings: DebugSettings): GameState {
  return withDebugMet(withDebugClock(atPlace(state, placeId), { day: settings.day, minute: settings.time }), settings.met ?? []);
}

/** Build only states the real game functions can start; never alter player data. */
export function createDebugState(settings: DebugSettings): GameState {
  const cityId = settings.cityId ?? defaultDebugCityId;
  if (settings.scene === "epilogue") return epilogueDebugState(cityId, settings);
  if (settings.scene === "tour" && settings.progress === "completed")
    throw new Error("ツアーは都市クリアの前に予約します。旅の進行を「旅の開始時」にしてください。");
  const state = prepared(debugCityState(cityId, settings.progress), settings);
  const ticket = rollTickets[settings.roll];
  switch (settings.scene) {
    case "free": return openFreeTime(state, settings.id, settings);
    case "tourism": return openLandmarkAt(state, settings.id);
    case "battle": return openQuizScene(state, settings.id, ticket);
    case "encounter": return startDebugInsertedScene(state, settings.id, ticket);
    case "date": return settings.before ? dateBeforeStory(settings, settings.before, cityId) : startDateScene(state, settings.id, ticket);
    case "occasion": return startOccasionScene(state, settings.id, settings.from, settings.prep ?? [], ticket);
    case "hotel": return startHotelInsertScene(state, settings.id, ticket);
    case "tour": {
      if (!getCityTours(cityId).some((item) => item.id === settings.id))
        throw new Error(`「${settings.id}」は${getCityContent(cityId).city.nameJa}のツアーではありません。`);
      return tourScene(state, settings.id, settings.step);
    }
  }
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
 * opened from the city's start with the city's 話 played one by one, as few as let it start (the same way a date
 * opens before a 話: dateBeforeStory). The flags its own `# when:` and its landmark's scene's `# when:` need are
 * given too (Debug's 「フラグを得たことにする」: the letter's first reading, which the hotel's first night sets, also puts Khan
 * el-Khalili's and the Sphinx's scenes on the map); a 話 not on the map then is passed over.
 * The launch as it is when it starts as it is, or when no number of 話 lets it. 場面の確認 opens a scene that will not
 * start as chosen with these settings (DebugMode's openScene), and the mini-game room links its uses with them.
 */
export function debugSettingsToReach(launch: DebugSettings): DebugSettings {
  // Keyed by every setting: a scene's own `# when:` may read the relationship, the roll or the flags chosen.
  const key = JSON.stringify(launch);
  const known = reaching.get(key);
  if (known) return known;
  const starts = (settings: DebugSettings) => {
    try { createDebugState(settings); return true; } catch { return false; }
  };
  const cityId = launch.cityId ?? defaultDebugCityId;
  const offered = debugFlagIds(cityId);
  const landmarkId = landmarkOfScene(launch.id);
  const visit = landmarkId ? sceneById(landmarkSceneId(landmarkId) ?? "") : undefined;
  const flags = [...new Set([...launch.flags ?? [], ...neededFlags(scenes.find((scene) => scene.id === launch.id)?.when), ...neededFlags(visit?.when)])]
    .filter((id) => offered.includes(id));
  const initial = (ids: readonly string[]): DebugSettings => ({ ...launch, cityId, progress: "initial", stories: [...ids], ...(flags.length ? { flags } : {}) });
  const finishes = (ids: readonly string[]) => {
    try { withDebugStories(debugCityState(cityId, "initial"), ids); return true; } catch { return false; }
  };
  let found = launch;
  if (!starts(launch)) {
    let chosen: string[] = [];
    for (const id of [...debugStories(cityId).map((story) => story.id), null]) {
      const attempt = initial(chosen);
      if (starts(attempt)) { found = attempt; break; }
      if (id !== null && finishes([...chosen, id])) chosen = [...chosen, id];
    }
  }
  reaching.set(key, found);
  return found;
}

/**
 * 場面の確認's scene for `settings` and the settings it opened with: an encounter (scene=encounter) that the city cleared
 * (progress=completed) will not start, because Debug's cleared city has played it already or no longer reaches it, opens as
 * debugSettingsToReach finds it (from the city's start, with its 話 played one by one; 2026-12-08, the scenes after
 * a landmark's quiz scene since docs/17 stage 2c-2: Cairo's papyrus shop). Any other refusal is thrown as it is.
 */
export function openDebugScene(settings: DebugSettings): { settings: DebugSettings; state: GameState } {
  try {
    return { settings, state: createDebugState(settings) };
  } catch (error) {
    if (settings.scene !== "encounter" || settings.progress !== "completed") throw error;
    const reached = debugSettingsToReach(settings);
    if (reached === settings) throw error;
    return { settings: reached, state: createDebugState(reached) };
  }
}

/**
 * The city's epilogue (scene=epilogue, named by the city's last map scene: scenario-builders.ts cityFinaleSceneId; the scene whose
 * `# on_done: clear` clears the city, docs/17 stage 2c-3b), whatever the progress setting: the city is played from its start to
 * its last map scene, Debug's settings are applied there, and that scene is played until the epilogue opens (its `# then:`; a
 * city whose epilogue another scene opens later, the sample's, as play reaches it: openEpilogueScene).
 */
function epilogueDebugState(cityId: string, settings: DebugSettings): GameState {
  if (settings.id !== cityFinaleSceneId(cityId))
    throw new Error(`「${settings.id}」は${getCityContent(cityId).city.nameJa}の最後の場面ではありません。`);
  return openEpilogueScene(playFinale(prepared(playCityToFinaleResult(cityStart(cityId), { beforeFinale: true }), settings), settings.id));
}

/** Where the scene starts, for the Debug bar: the landmark, the date's place or the city; a tour with its step (「予約中」 before it starts). */
export function debugSceneLocation(settings: DebugSettings, state: GameState): string {
  if (settings.scene === "tour") {
    const tour = getTour(settings.id);
    const record = state.tour;
    const step = record?.status === "running" ? tour?.steps[record.step] : undefined;
    const label = step?.kind === "event" ? step.labelJa ?? getCityContent(state.currentCityId).travel.events.find((event) => event.id === step.eventId)?.titleJa
      : step?.labelJa;
    return `ツアー：${tour?.titleJa ?? settings.id}（${label ?? (record?.status === "booked" ? "予約中" : "行程")}）`;
  }
  if (settings.scene === "free" || settings.scene === "hotel") {
    const place = getCityContent(state.currentCityId).travel.places.find((item) => item.id === state.travel.currentPlaceId);
    return `${place?.nameJa ?? state.travel.currentPlaceId}（${state.travel.day}日目 ${clockText(state.travel.minute)}）`;
  }
  const landmarkId = settings.scene === "tourism" ? settings.id
    : settings.scene === "battle" ? landmarkOfMapScene(settings.id)?.id
      : settings.scene === "encounter" ? landmarkOfScene(settings.id)
        : undefined;
  const { travel } = getCityContent(state.currentCityId);
  const datePlaceId = settings.scene === "date" ? travel.events.find((event) => event.id === settings.id)?.placeId : undefined;
  return landmarks.find((item) => item.id === landmarkId)?.nameJa ??
    travel.places.find((place) => place.id === datePlaceId)?.nameJa ??
    getCityContent(state.currentCityId).city.nameJa;
}
