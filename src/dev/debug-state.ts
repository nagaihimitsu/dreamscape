import { landmarkOfScene, observedLandmarkOfScene, sceneLandmarkId } from "../domain/scene";
import { observeScenes } from "../domain/moments";
import { sceneById } from "../domain/scene-effects";
import { getCities, getCityContent, getTour, scenes, type CityContent } from "../content";
import type { SceneEntry } from "../content/scene-schemas";
import { isTourOnlyPlace } from "../content/travel-schemas";
import { encounters } from "../content/encounters";
import type { GameState } from "../domain/game";
import { defaultJourneyId, getJourney, sceneFirstCity, sceneRunsIn } from "../content/journeys";
import { clockText, type DebugQuery, type DebugSettings } from "./debug-query";
import {
  atPlace, cityEpilogueId, cityFinaleSceneId, cityStart, completedCity, finishMapScene, isFinaleInsert, landmarkOfMapScene, landmarkSceneId,
  openEpilogueScene, openMapSceneUntil, playCityToFinaleResult, playFinale, playPrepScenes, rollTickets, startArrivalInsertScene,
  startDebugInsertedScene, startDepartInsertScene, startFinaleInsertScene, startHotelInsertScene, startShopScene, startTourScene, tourOfEvent,
  withRelationship,
} from "./scenario-builders";
import {
  checkDebugClues, checkDebugFlags, checkDebugMet, checkDebugStories, cityStoryScenes, debugFlagIds, debugStories, withDebugClock, withDebugClues,
  withDebugFlags, withDebugMet, withDebugStage, withDebugStories,
} from "./debug-edits";
import type { Condition } from "../content/condition-schemas";

export type { DebugSettings } from "./debug-query";

/** Debug opens the first city of the default journey unless another city is chosen. */
export const defaultDebugCityId = getJourney(defaultJourneyId)!.cities[0].id;

/**
 * How Debug starts a scene (2026-12-13, the owner's decision 「場面のidで始める作りに変える」): the way play starts it (docs/17: from
 * its map event, at its moment `# at:`, or after the scene whose `# then:` names it), read from the scene itself, never chosen in
 * the URL. `map`: the map event of `host` (the scene's own, or the scene it runs at: `# at: scene <host>`) opens its occasion;
 * `finale`: the city's last map scene, or a scene at it or at the epilogue it opens, played from the city's start; `epilogue`:
 * the city's epilogue after the last map scene (Debug's values given there), or a scene at an epilogue another scene opens later
 * (the sample's); `moment`: a landmark's moment (`# at: observe`, `place`,
 * `scene <the landmark's scene>`); `hotel`, `shop`, `arrive`, `depart`: that moment (「休む」, 「店に入る」, the arrival, 「出発」);
 * `tour`: the tour that holds it; `none`: Debug cannot open it, and why.
 */
export type DebugSceneRoute =
  | { via: "map"; host: string }
  | { via: "finale" | "epilogue" | "moment" | "hotel" | "shop" | "arrive" | "depart" }
  | { via: "tour"; tourId: string }
  | { via: "none"; reason: string };

/** The scene of `id` of the table, if any. */
const sceneOf = (id: string): SceneEntry | undefined => scenes.find((scene) => scene.id === id);

/** How Debug starts `sceneId` in `cityId` (DebugSceneRoute). */
export function debugSceneRoute(sceneId: string, cityId: string): DebugSceneRoute {
  const scene = sceneOf(sceneId);
  const { city, travel } = getCityContent(cityId);
  if (!scene) return { via: "none", reason: `場面「${sceneId}」は登録されていません` };
  if (!sceneRunsIn(scene, cityId)) return { via: "none", reason: `場面「${sceneId}」は${city.nameJa}の場面ではありません` };
  const epilogue = cityEpilogueId(cityId);
  const at = (kind: string) => scene.at.some((moment) => kind in moment);
  const hosts = scene.at.flatMap((moment) => ("scene" in moment ? [moment.scene] : []));
  // The epilogue opens after the last map scene, with Debug's values given there. A scene at the epilogue opens with the last map
  // scene's, played from the city's start, unless another scene opens the epilogue later (the sample's).
  if (epilogue && sceneId === epilogue) return { via: "epilogue" };
  if (isFinaleInsert(sceneId)) return { via: "finale" };
  if (epilogue && hosts.includes(epilogue)) return { via: "epilogue" };
  const event = travel.events.find((item) => item.id === sceneId);
  const tourOnly = (placeId: string | undefined) => isTourOnlyPlace(travel.places.find((place) => place.id === placeId));
  if (event) {
    if (!tourOnly(event.placeId)) return { via: "map", host: sceneId };
    const tour = tourOfEvent(cityId, sceneId);
    return tour ? { via: "tour", tourId: tour.id } : { via: "none", reason: "ツアー専用の地点の場面ですが、それを開くツアーがありません" };
  }
  const landmarkId = scene.cityId ? sceneLandmarkId(scene) : undefined;
  if (landmarkId) {
    if (travel.places.some((place) => isTourOnlyPlace(place) && (place.id === landmarkId || place.landmarkIds?.includes(landmarkId))))
      return { via: "none", reason: "ツアー専用の地点の時点の場面です。ツアーの見学の場面から開いて進めます" };
    return { via: "moment" };
  }
  const host = hosts.find((id) => travel.events.some((item) => item.id === id && !tourOnly(item.placeId)));
  if (host) return { via: "map", host };
  if (at("hotel")) return { via: "hotel" };
  if (at("shop")) return { via: "shop" };
  if (at("arrive")) return { via: "arrive" };
  if (at("depart")) return { via: "depart" };
  const tour = scene.at.flatMap((moment) => ("tour" in moment ? [moment.tour] : []))[0];
  if (tour) return { via: "tour", tourId: tour };
  if (at("trip")) return { via: "none", reason: "移動の時点（# at: trip）の場面です。地図で移動すると流れます" };
  if (hosts.length) return { via: "none", reason: `場面「${hosts[0]}」の時点の場面です。「${hosts[0]}」を開いて進めます` };
  const from = scenes.find((item) => item.then && "scene" in item.then && item.then.scene === sceneId)?.id
    ?? scenes.find((item) => item.options.some((option) => option.then && "scene" in option.then && option.then.scene === sceneId))?.id;
  return { via: "none", reason: from ? `場面「${from}」の # then: で続く場面です。「${from}」を開いて進めます` : "始まる時点がありません" };
}

/**
 * The progress a scene opens from when none is chosen: the city's start for what happens before its clear (its last map scene and
 * the scenes at it, a tour, the departure, which clears a city that is left only once cleared), else the city cleared; free time
 * (no scene): the city cleared.
 */
export function debugDefaultProgress(cityId: string, sceneId?: string): DebugSettings["progress"] {
  const via = sceneId ? debugSceneRoute(sceneId, cityId).via : "free";
  return via === "finale" || via === "tour" || via === "depart" ? "initial" : "completed";
}

/**
 * A scene Debug lists for a city (場面の確認): its title (else its landmark's name), where it starts (`startJa`), and `unavailable`
 * when Debug can never open it (the screen shows it disabled, a URL is refused).
 */
export type DebugTarget = { id: string; name: string; startJa: string; unavailable?: string };

/**
 * Debug's states hold no items but those the main line gives. A scene met from an observation (`# at: observe`) starts after the
 * observation's scenes before it, played with their first choices (startInsertedScene), so one whose every choice needs an item
 * that no such scene gives never starts there (its observation refuses it: 必要な品物を持っていません).
 */
function itemsNeededAtObservation(item: SceneEntry): string | undefined {
  const landmarkId = observedLandmarkOfScene(item.id);
  if (!landmarkId) return undefined;
  const order = observeScenes(landmarkId);
  const givenBefore = new Set(order.slice(0, Math.max(0, order.indexOf(item.id))).flatMap((id) => sceneById(id)?.done.items ?? []));
  // The item a choice gives away or uses (`# give:`, `# use:`): it needs it.
  const spends = (option: SceneEntry["options"][number]) => option.give?.item ?? option.use;
  const choices = item.options.filter((option) => !option.later);
  const needed = choices.length && choices.every((option) => spends(option) && !givenBefore.has(spends(option)!))
    ? [...new Set(choices.map((option) => spends(option)!))] : [];
  const names = needed.map((id) => `「${encounters.items.find((entry) => entry.id === id)?.nameJa ?? id}」`).join("・");
  return needed.length ? `品物${names}が必要です（Debugの場面は、本筋がくれる品物だけを持って始まります）` : undefined;
}

/** Where a scene starts, in a few words (場面の確認's list): its map event, or its moment. */
function sceneStartJa(scene: SceneEntry, cityId: string): string {
  const { travel } = getCityContent(cityId);
  const placeName = (id: string) => travel.places.find((place) => place.id === id)?.nameJa ?? id;
  const event = travel.events.find((item) => item.id === scene.id);
  if (event) return `地図・${placeName(event.placeId)}`;
  const before = typeof scene.priority === "number" && scene.priority < 0;
  const moment = scene.at[0];
  if (!moment) return "続きの場面";
  if ("scene" in moment) return `${moment.scene} の${before ? "前" : "後"}`;
  if ("place" in moment) return `地点・${placeName(moment.place)}`;
  if ("observe" in moment) return `観察・${moment.observe}`;
  if ("hotel" in moment) return `宿・${before ? "休む前の夜" : "翌朝"}`;
  if ("shop" in moment) return "店";
  if ("arrive" in moment) return "到着";
  if ("depart" in moment) return "出発";
  if ("tour" in moment) return `ツアー・${moment.step}`;
  if ("trip" in moment) return "移動";
  return "時点";
}

/** The scenes of a city (its own and its journey's), in the scene table's order, as 場面の確認 lists them. */
export function debugSceneTargets(cityId: string): DebugTarget[] {
  return scenes.filter((scene) => sceneRunsIn(scene, cityId)).map((scene) => {
    const route = debugSceneRoute(scene.id, cityId);
    const unavailable = route.via === "none" ? route.reason : route.via === "moment" ? itemsNeededAtObservation(scene) : undefined;
    const name = scene.title ?? landmarkOfMapScene(scene.id)?.nameJa ?? "";
    return { id: scene.id, name, startJa: sceneStartJa(scene, cityId), ...(unavailable ? { unavailable } : {}) };
  });
}

/** The places of a city free time (no scene) can open at, the hotel first; a tour-only place cannot. */
export function debugPlaces(cityId: string): { id: string; name: string; unavailable?: string }[] {
  const { travel, travelSettings } = getCityContent(cityId);
  return [...travel.places].sort((a, b) => Number(b.id === travelSettings.hotelPlaceId) - Number(a.id === travelSettings.hotelPlaceId))
    .map((place) => ({ id: place.id, name: place.nameJa, ...(isTourOnlyPlace(place) ? { unavailable: "ツアー専用の地点です" } : {}) }));
}

/** The scene picker's starting values for a city: free time at the hotel, the city cleared. */
export function defaultDebugSettings(cityId = defaultDebugCityId): DebugSettings {
  return { cityId, progress: "completed", affection: 0, trust: 0, spark: 0, roll: "positive" };
}

export type DebugLaunch = { kind: "scene"; settings: DebugSettings } | { kind: "map"; cityId: string };

/** Check a launch URL against the content and fill the omitted values; throws a message for the person. */
export function resolveDebugLaunch(query: DebugQuery): DebugLaunch {
  const scene = query.scene === undefined ? undefined : sceneOf(query.scene);
  if (query.scene !== undefined && !scene)
    throw new Error(`場面「${query.scene}」は登録されていません。scene には場面のID（Inkの knot の名前）を書きます。${query.dataMode === "fixture" ? "" : "仮の場面なら data=fixture を付けます。"}`);
  const cityId = query.cityId ?? (scene ? sceneFirstCity(scene) : defaultDebugCityId);
  const city = getCities().find((item) => item.id === cityId);
  if (!city) throw new Error(`都市「${cityId}」は登録されていません。${query.dataMode === "fixture" ? "" : "仮の場面の都市なら data=fixture を付けます。"}`);
  if (city.productionStatus === "prototype") {
    const used = (Object.keys(query) as (keyof DebugQuery)[]).filter((key) => key !== "dataMode" && key !== "cityId" && query[key] !== undefined);
    if (used.length)
      throw new Error(`${city.nameJa}は制作中の都市で、物語・クイズはまだありません。地図・交通は ?debug&city=${cityId} だけで確認できます（${used.join("・")} は使えません）。`);
    return { kind: "map", cityId };
  }
  if (scene) {
    const target = debugSceneTargets(cityId).find((item) => item.id === scene.id);
    if (!target) throw new Error(`場面「${scene.id}」は${city.nameJa}の場面ではありません。`);
    if (target.unavailable) throw new Error(`「${scene.id}」${target.name ? `（${target.name}）` : ""}は、Debugでは開けません：${target.unavailable}。`);
  }
  if (query.place !== undefined) {
    const place = debugPlaces(cityId).find((item) => item.id === query.place);
    if (!place) throw new Error(`地点「${query.place}」は${city.nameJa}の地点ではありません。`);
    if (place.unavailable) throw new Error(`地点「${query.place}」（${place.name}）は${place.unavailable}。`);
  }
  checkDebugFlags(cityId, query.flags ?? []);
  checkDebugClues(cityId, query.clues ?? []);
  checkDebugMet(cityId, query.met ?? []);
  checkDebugStories(cityId, query.stories ?? []);
  const progress = query.progress ?? debugDefaultProgress(cityId, query.scene);
  if (query.stories && progress === "completed" && !query.before)
    throw new Error("stories は旅の進行が「旅の開始時」（progress=initial）のときに使います。都市クリア後は、どの話も終えています。");
  const defaults = defaultDebugSettings(cityId);
  return { kind: "scene", settings: { ...defaults, ...(query.scene ? { scene: query.scene } : {}), ...(query.place ? { place: query.place } : {}),
    progress, affection: query.affection ?? defaults.affection,
    trust: query.trust ?? defaults.trust, spark: query.spark ?? defaults.spark, roll: query.roll ?? defaults.roll,
    ...(query.prep ? { prep: query.prep } : {}), ...(query.without ? { without: query.without } : {}), ...(query.before ? { before: query.before } : {}),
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

/** The state without the held items `without` names (the branch of a player who never got them); each must be held. */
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
 * The scene's starting state from its progress's: with the 話 it plays (played first), without the items `without` names, with the
 * flags and the clues it adds, at its day and time when one is chosen (the party at the hotel, where every scene's opener starts
 * from; free time sets its clock at its own place: openFreeTime), Debug's relationship values, its 恋の段階 when one is chosen
 * (else the progress's own), and the people it has met (last, so they are first met at the scene's day, time and place; free time
 * meets them at its own place and clock).
 */
function prepared(state: GameState, settings: DebugSettings): GameState {
  const free = !settings.scene;
  const played = withDebugStories(state, settings.stories ?? []);
  const base = withDebugClues(withDebugFlags(withoutHeldItems(played, settings.without ?? []), settings.flags ?? []), settings.clues ?? []);
  const clocked = free || (settings.day === undefined && settings.time === undefined) ? base
    : withDebugClock(atPlace(base, base.travel.hotelPlaceId), { day: settings.day, minute: settings.time });
  const related = withRelationship(clocked, settings);
  const staged = settings.stage === undefined ? related : withDebugStage(related, settings.stage);
  return free ? staged : withDebugMet(staged, settings.met ?? []);
}

/** Free time (no scene) at a place of the city (the hotel by default), its clock at the settings' day and time, with the people it has met. */
function openFreeTime(state: GameState, settings: DebugSettings): GameState {
  const placeId = settings.place ?? state.travel.hotelPlaceId;
  return withDebugMet(withDebugClock(atPlace(state, placeId), { day: settings.day, minute: settings.time }), settings.met ?? []);
}

/** The opener of a route that starts from a prepared state (every route but `epilogue`, `arrive` and `none`). */
function openerOf(route: DebugSceneRoute, sceneId: string, ticket: number): (state: GameState) => GameState {
  switch (route.via) {
    case "map": return (state) => openMapSceneUntil(state, route.host, sceneId, ticket);
    case "finale": return (state) => startFinaleInsertScene(state, sceneId, ticket);
    case "moment": return (state) => startDebugInsertedScene(state, sceneId, ticket);
    case "hotel": return (state) => startHotelInsertScene(state, sceneId, ticket);
    case "shop": return (state) => startShopScene(state, sceneId, ticket);
    case "depart": return (state) => startDepartInsertScene(state, sceneId, ticket);
    case "tour": return (state) => startTourScene(state, route.tourId, sceneId, ticket);
    default: throw new Error(`「${sceneId}」は、決まった状態から開く場面です。`);
  }
}

/**
 * A scene opened before a 話 its story asks about (`before`): Debug's cleared city has played every 話, so that branch (Lodhi
 * Garden's for a player who has not seen Humayun's Tomb) would never open. From the city's start, the city's other 話 (not its
 * last map scene; debug-edits.ts cityStoryScenes) are played one by one, in the map's order, until the scene can start; one that
 * cannot be played that way (a tour's stop) is passed over.
 */
function sceneBeforeStory(settings: DebugSettings, before: string, cityId: string, open: (state: GameState) => GameState): GameState {
  const stories = cityStoryScenes(cityId);
  if (!stories.includes(before))
    throw new Error(`before の「${before}」は、${getCityContent(cityId).city.nameJa}の地図から行く場面（最後の場面を除く）ではありません。`);
  if (settings.stories?.includes(before)) throw new Error(`「${before}」は before（まだ終えていない）と、終えたことにする話の両方に選ばれています。`);
  let state = cityStart(cityId);
  for (const next of [...stories.filter((id) => id !== before), null]) {
    try {
      return open(prepared(state, settings));
    } catch (error) {
      // The scene's `when` is not met yet: one more 話.
      if (!next) throw new Error(`「${settings.scene}」は「${before}」の前には始められません（${error instanceof Error ? error.message : String(error)}）`);
    }
    try {
      state = finishMapScene(state, next);
    } catch {
      // Not playable from here (a tour's stop, say): the next one.
    }
  }
  throw new Error(`「${settings.scene}」は「${before}」の前には始められません`);
}

/** Build only states the real game functions can start; never alter player data. */
export function createDebugState(settings: DebugSettings): GameState {
  const scene = settings.scene === undefined ? undefined : sceneOf(settings.scene);
  const cityId = settings.cityId ?? (scene ? sceneFirstCity(scene) : defaultDebugCityId);
  if (settings.scene === undefined) return openFreeTime(prepared(debugCityState(cityId, settings.progress), settings), settings);
  const sceneId = settings.scene;
  const route = debugSceneRoute(sceneId, cityId);
  const ticket = rollTickets[settings.roll];
  if (route.via === "none") throw new Error(`「${sceneId}」は、Debugでは開けません：${route.reason}。`);
  if (route.via === "epilogue") return epilogueDebugState(cityId, sceneId, settings);
  if (route.via === "arrive") return arrivalDebugState(cityId, sceneId, settings, ticket);
  if ((route.via === "finale" || route.via === "tour") && settings.progress === "completed" && !settings.before)
    throw new Error(route.via === "tour" ? "ツアーは都市クリアの前に予約します。旅の進行を「旅の開始時」にしてください。"
      : "都市の最後の場面とその時点の場面は、都市クリアの前に開きます。旅の進行を「旅の開始時」にしてください。");
  const opener = openerOf(route, sceneId, ticket);
  const open = (state: GameState) => opener(settings.prep?.length ? playPrepScenes(state, settings.prep, ticket) : state);
  if (settings.before) return sceneBeforeStory(settings, settings.before, cityId, open);
  return open(prepared(debugCityState(cityId, settings.progress), settings));
}

/**
 * A scene of a city's arrival (`# at: arrive <city>`): the city reached as a new game reaches it (startArrivalInsertScene; the
 * progress is not read), Debug's relationship values and 恋の段階 set once the scene opens. The 話, flags, clues, people, items,
 * clock and `prep`/`before` belong to a city already arrived at, and are refused.
 */
function arrivalDebugState(cityId: string, sceneId: string, settings: DebugSettings, ticket: number): GameState {
  const refused = (["stories", "flags", "clues", "met", "without", "prep", "before", "day", "time"] as const).filter((key) => {
    const value = settings[key];
    return Array.isArray(value) ? value.length > 0 : value !== undefined;
  });
  if (refused.length) throw new Error(`到着の時点の場面は、新しい旅でその都市に着く所から開くので、${refused.join("・")} は使えません。`);
  const related = withRelationship(startArrivalInsertScene(cityId, sceneId, ticket), settings);
  return settings.stage === undefined ? related : withDebugStage(related, settings.stage);
}

const reaching = new Map<string, DebugSettings>();
/** The story flags a condition needs set (its own, or each of an `all`'s), which Debug can give a scene's start. */
function neededFlags(condition: Condition | undefined): string[] {
  return !condition ? [] : "all" in condition ? condition.all.flatMap(neededFlags) : "flag" in condition ? [condition.flag] : [];
}

/**
 * A scene at a landmark's moment whose landmark cannot be departed to once the city is done (its map event, a special battle, is
 * played already: the Egyptian museum's and Ibn Tulun's), that a cleared city no longer reaches (its `# until:` the city's
 * finale: Egypt's Khan el-Khalili coffee house, 2026-12-07), or that Debug's cleared city has played already (a scene after a
 * landmark's quiz scene, which the city's walk plays as the map does since docs/17 stage 2c-2: the Sphinx's papyrus shop),
 * opened from the city's start with the city's 話 played one by one, as few as let it start (the same way a scene opens before a
 * 話: sceneBeforeStory). The flags its own `# when:` and its landmark's scene's `# when:` need are given too (Debug's
 * 「フラグを得たことにする」: the letter's first reading, which the hotel's first night sets, also puts Khan el-Khalili's and the
 * Sphinx's scenes on the map); a 話 not on the map then is passed over.
 * The launch as it is when it starts as it is, or when no number of 話 lets it. 場面の確認 opens a scene that will not
 * start as chosen with these settings (openDebugScene), and the mini-game room links its uses with them.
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
  const sceneId = launch.scene ?? "";
  const offered = debugFlagIds(cityId);
  const landmarkId = landmarkOfScene(sceneId);
  const visit = landmarkId ? sceneById(landmarkSceneId(landmarkId) ?? "") : undefined;
  const flags = [...new Set([...launch.flags ?? [], ...neededFlags(sceneOf(sceneId)?.when), ...neededFlags(visit?.when)])]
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
 * 場面の確認's scene for `settings` and the settings it opened with: a scene at a landmark's moment that the city cleared
 * (progress=completed) will not start, because Debug's cleared city has played it already or no longer reaches it, opens as
 * debugSettingsToReach finds it (from the city's start, with its 話 played one by one; 2026-12-08, the scenes after a landmark's
 * quiz scene since docs/17 stage 2c-2: Cairo's papyrus shop). Any other refusal is thrown as it is.
 */
export function openDebugScene(settings: DebugSettings): { settings: DebugSettings; state: GameState } {
  try {
    return { settings, state: createDebugState(settings) };
  } catch (error) {
    const cityId = settings.cityId ?? defaultDebugCityId;
    if (!settings.scene || settings.progress !== "completed" || debugSceneRoute(settings.scene, cityId).via !== "moment") throw error;
    const reached = debugSettingsToReach(settings);
    if (reached === settings) throw error;
    return { settings: reached, state: createDebugState(reached) };
  }
}

/**
 * The city's epilogue, or a scene at it (the scene whose `# on_done: clear` clears the city, docs/17 stage 2c-3b), whatever the
 * progress setting: the city is played from its start to its last map scene (scenario-builders.ts cityFinaleSceneId), Debug's
 * settings are applied there, and that scene is played until the scene opens (the epilogue its `# then:` opens; a city whose
 * epilogue another scene opens later, the sample's, as play reaches it: openEpilogueScene).
 */
function epilogueDebugState(cityId: string, sceneId: string, settings: DebugSettings): GameState {
  const finale = cityFinaleSceneId(cityId);
  if (!finale) throw new Error(`${getCityContent(cityId).city.nameJa}には最後の地図の場面がありません。`);
  const atFinale = prepared(playCityToFinaleResult(cityStart(cityId), { beforeFinale: true }), settings);
  return openEpilogueScene(playFinale(atFinale, finale), sceneId === cityEpilogueId(cityId) ? undefined : sceneId);
}

/** Where the scene starts, for the Debug bar: the place, the day and the time (a tour's title first while one is booked or running). */
export function debugSceneLocation(state: GameState): string {
  const { travel, city } = getCityContent(state.currentCityId);
  const place = travel.places.find((item) => item.id === state.travel.currentPlaceId)?.nameJa ?? city.nameJa;
  const tour = state.tour ? getTour(state.tour.tourId) : undefined;
  return `${tour ? `ツアー：${tour.titleJa}・` : ""}${place}（${state.travel.day}日目 ${clockText(state.travel.minute)}）`;
}
