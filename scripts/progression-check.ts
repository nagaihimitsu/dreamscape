import {
  conditionLeaves, leafKind, requiredLeaves, type Condition, type Leaf, type LeafKind,
} from "../src/content/condition-schemas";

// The progression check (unified event design stage 2b, 3.3 check 9 and its warnings; pure, on
// plain content and a snapshot of the records). For each city it asks whether the city's clear can
// still come when the player plays as well as possible: the map scenes' conditions (their `# when:`;
// docs/17 stage 3c-1) are read as "can become true" over the map scenes that can be reached, until
// nothing new can be reached, and the clear comes once one of the scenes it comes from can. Facts that
// never turn back (a played map scene, a held item that may be obtained, …) count as true once their
// source can be reached; the romance parts without `not` count as "some day true" (decision:
// お答え1). content:build stops a city without a way to clear it (from the start of each city); the
// exploration walk asks the same from the current state of every step (tests/explore). The other
// results are warnings: they break nothing.

/** What the check reads of the content (the build's parsed catalogs or the runtime's). */
export type ProgressionContent = {
  /**
   * The tightest difficulty's share of the starting budget, in percent (romance/balance.json `difficulty`; 2026-11-19): the
   * checks start each journey with its budget at that share (rounded down). Without it, the budget as written.
   */
  budgetPercent?: number;
  /** Journeys in catalog order, their cities in travel order. */
  journeys: readonly { id: string; cities: readonly { id: string }[]; initialBudget?: number | null;
    cityTransition?: "manual" | "after_epilogue" }[];
  /**
   * The round trips (行き来できる都市, a city's `roundTripCityId`; 2026-11-29): the party may come to either city from the other at
   * any time, so each counts as a city before the other (its records may be either, its clues and carried items may come).
   */
  roundTrips?: readonly { cityId: string; roundTripCityId: string }[];
  /**
   * The cities whose clear the check asks for (content:build: the complete cities); a city with a scene that clears it, or leads
   * to one, is asked for too.
   */
  cityIds?: readonly string[];
  /**
   * The map scenes (mapScenesOf; docs/17 stage 3c-1): the scenes without `# at:` whose ID is a map event of their city. Each shows
   * on the map while its `# when:` holds; a landmark's scene (`landmarkId`: the landmark whose `scene:` it is) is its visit.
   */
  mapScenes: readonly MapScene[];
  /** The landmarks, each with its scene (`sceneId`, the landmark's `scene:`). */
  landmarks: readonly { id: string; cityId: string; observation?: boolean; sceneId?: string }[];
  /** The scenes that add to a count (`# on_done: count <name>`; sceneCountsOf), read by the condition `count <name> >= N`. */
  sceneCounts?: readonly SceneCount[];
  /**
   * The inserted scenes (the city whose `encounter`/`seen` conditions read them; their items are the scenes' sceneItems). A
   * journey's scene (journey.ink; docs/16 stage 4a-2) has no city: no city's check counts on it.
   */
  encounters: readonly { id: string; cityId?: string }[];
  items: readonly { id: string; cityId: string; carry?: "journey" }[];
  /**
   * What the scenes (stage 3 tags) do with items: the ones their `# on_done: item` gives, and the ones a choice's `# give:` /
   * `# use:` or the head's `# on_done: use` gives away or uses. A main part's scene gives only once its part comes: a map scene's
   * once it is played (`mapSceneId`; a landmark's guide is in it, docs/17 stage 3b); a city's epilogue (a clear scene) once the clear can come.
   */
  sceneItems?: readonly SceneItems[];
  /**
   * The clues (tourism/catalog.json; 2026-11-18) with their landmarks: an observation at a landmark that has one finds its
   * clues once the visit comes. A scene's `# clue:` or `# on_done: clue` gives one too (SceneItems.clues).
   */
  clues?: readonly { id: string; landmarkId: string }[];
  /**
   * `repeatable` and `rewardOnlyOnce` (romance/date_catalog.json): a date that can be played again (a special date, repeatable)
   * and is not a replay then (not reward-only-once) applies its choices' tags again (game.ts), its clues among them.
   */
  dates: readonly { id: string; chapterId: string; kind: string; when?: Condition; repeatable?: boolean; rewardOnlyOnce?: boolean }[];
  /**
   * Each city's travel: the hotel, the map events' places and admissions, the routes' fares, the starting budget, and the
   * tour-only places (`access: "tour"`, tour stage 2a), whose events only a tour reaches.
   */
  travel: readonly { cityId: string; hotelPlaceId: string; initialBudget: number;
    events: readonly { id: string; placeId: string; admissionCost?: number }[];
    routes: readonly { fromPlaceId: string; toPlaceId: string; cost: number }[];
    tourOnlyPlaceIds?: readonly string[] }[];
  /**
   * The tours (stage 2a): their city, condition, offers (each offer's condition and price, admissions included) and the map
   * events of their event steps, in step order. An event at a tour-only place shows only through a tour that holds it.
   */
  tours?: readonly { id: string; cityId: string; when?: Condition; offers: readonly { when?: Condition; price: number }[]; eventIds: readonly string[] }[];
  /** What each map scene pays when first finished (its `# on_done: money -X`), by its ID (the money warning, 3.3). */
  mainPayments?: Readonly<Record<string, number>>;
  /** The scenes that clear their city (`# on_done: clear`, a `# clear` choice; docs/17 stages 2b, 2c-3b: a city's epilogue). */
  clearSceneIds?: readonly string[];
  /**
   * The scenes a city's clear comes from (docs/17 stage 2c-3b): one that clears it, or one whose `# then:` (head or choice) goes on
   * to such a scene (a map scene to the epilogue): a map scene (`mapSceneId`: its ID), or an inserted scene with its `when` at the
   * visits of `landmarkIds`, at its dates, or around map scenes (`afterSceneIds`: its `# at: scene`, the map scenes of its
   * `# at: place`).
   */
  clearStarters?: readonly ClearStarter[];
};

/** A map scene as the check reads it (ProgressionContent.mapScenes). */
export type MapScene = { id: string; cityId: string; when?: Condition; landmarkId?: string };
/** A scene that adds to counts (ProgressionContent.sceneCounts): its city (none: a journey's scene), the names, and whether it repeats. */
export type SceneCount = { sceneId: string; cityId?: string; names: readonly string[]; repeat?: "once" | "always" };
/** A scene a city's clear comes from (ProgressionContent.clearStarters). */
export type ClearStarter = { sceneId: string; cityId: string; landmarkIds?: readonly string[]; mapSceneId?: string; afterSceneIds?: readonly string[];
  dateIds?: readonly string[]; when?: Condition;
  /**
   * Stage 4: at the city's arrival (once, as the city starts: `when` read at the start), or at a moment that comes again whenever
   * the player rests, travels or enters (`anytime`).
   */
  atArrival?: boolean; anytime?: boolean };

/**
 * The map scenes of the cities (ProgressionContent.mapScenes): the `# scene`s without `# at:` whose ID is a map event of their city
 * (docs/17 stages 2b, 3c-1), with their `# when:` and the landmark whose `scene:` each is.
 */
export function mapScenesOf(scenes: readonly { id: string; kind: string; cityId?: string; at: readonly unknown[]; when?: Condition }[],
  travel: readonly { cityId: string; events: readonly { id: string }[] }[], landmarks: readonly { id: string; sceneId?: string }[]): MapScene[] {
  return scenes.filter((scene) => scene.kind === "scene" && !scene.at.length && scene.cityId !== undefined &&
      travel.some((city) => city.cityId === scene.cityId && city.events.some((event) => event.id === scene.id)))
    .map((scene) => {
      const landmarkId = landmarks.find((landmark) => landmark.sceneId === scene.id)?.id;
      return { id: scene.id, cityId: scene.cityId!, ...(scene.when ? { when: scene.when } : {}), ...(landmarkId ? { landmarkId } : {}) };
    });
}

/** What clearStartersOf reads of the journeys: each city's map events and routes, the landmarks with their scenes, the dates' IDs. */
export type ClearPlaces = {
  travel: readonly { cityId: string; events: readonly { id: string; placeId: string; admissionCost?: number }[];
    routes: readonly { fromPlaceId: string; toPlaceId: string; mode: string }[] }[];
  landmarks: readonly { id: string; cityId: string; sceneId?: string }[];
  dateIds: readonly string[];
};
type StarterScene = { id: string; cityId: string; at: readonly Readonly<Record<string, string>>[]; main?: Readonly<Record<string, string>>;
  when?: Condition; then?: { scene: string } | { move: string }; options: readonly { then?: { scene: string } | { move: string }; clear?: boolean }[];
  done: { clear?: boolean } };

/**
 * The scenes a city's clear comes from (ProgressionContent.clearStarters), from the scene list content:build makes (a journey's
 * scene once for each of its cities): the scenes that clear their city (`# on_done: clear`, a `# clear` choice; docs/17 stages 2b,
 * 2c-3b) and the ones whose `# then:` (head or choice) goes on to such a scene (a map scene to the epilogue), each with where and
 * when it can come: a map scene once it is played (docs/17 stage 3c-1), an inserted scene at its moments.
 */
export function clearStartersOf(scenes: readonly StarterScene[], mapScenes: readonly MapScene[], places: ClearPlaces): ClearStarter[] {
  const clears = new Set(scenes.filter((scene) => scene.done.clear || scene.options.some((option) => option.clear)).map((scene) => scene.id));
  const toClear = (then: StarterScene["then"]) => !!then && "scene" in then && clears.has(then.scene);
  const events = places.travel.flatMap((city) => city.events);
  const eventsAt = (placeId: string) => events.filter((event) => event.placeId === placeId);
  // A place's landmarks: those whose scene is a map event there (a landmark's scene is its visit; docs/17 stage 3c-1).
  const landmarksAt = (placeId: string) => eventsAt(placeId).flatMap((event) => places.landmarks.find((landmark) => landmark.sceneId === event.id)?.id ?? []);
  // A place's map scenes of no landmark.
  const scenesAt = (placeId: string) => eventsAt(placeId).filter((event) => mapScenes.some((scene) => scene.id === event.id && !scene.landmarkId))
    .map((event) => event.id);
  return scenes.filter((scene) => clears.has(scene.id) || [scene.then, ...scene.options.map((option) => option.then)].some(toClear)).map((scene) => {
    const routes = places.travel.find((city) => city.cityId === scene.cityId)?.routes ?? [];
    // Stage 4: a moment that comes whenever the player rests, travels or enters, by its real opening rule (2.3, 4.2): the hotel's
    // on every rest; a trip's only on a route of its mode between two places it names; a ticket counter's only with an admission there.
    const comesAgain = (moment: Readonly<Record<string, string>>) => "hotel" in moment ||
      ("trip" in moment && routes.some((route) => route.fromPlaceId !== route.toPlaceId && route.mode === moment.trip &&
        (!moment.from || route.fromPlaceId === moment.from) && (!moment.to || route.toPlaceId === moment.to))) ||
      ("ticket" in moment && eventsAt(moment.ticket).some((event) => (event.admissionCost ?? 0) > 0));
    const dateIds = [...(scene.main?.date ? [scene.main.date] : []), ...scene.at.flatMap((moment) => "date" in moment ? [moment.date]
      : "place" in moment ? eventsAt(moment.place).filter((event) => places.dateIds.includes(event.id)).map((event) => event.id) : [])];
    // Around map scenes (docs/17 stage 2b): its # at: scene, and the map scenes of its # at: place.
    const afterSceneIds = [...new Set(scene.at.flatMap((moment) => "scene" in moment ? (mapScenes.some((item) => item.id === moment.scene) ? [moment.scene] : [])
      : "place" in moment ? scenesAt(moment.place) : []))];
    // The landmarks its moments run at (visit <landmark>, visit any = the city's landmarks, place <place> = the landmarks visited there).
    const landmarkIds = scene.at.flatMap((moment) => "place" in moment ? [...new Set(landmarksAt(moment.place))] : !("visit" in moment) ? []
      : moment.visit === "any" ? places.landmarks.filter((landmark) => landmark.cityId === scene.cityId).map((landmark) => landmark.id) : [moment.visit]);
    return { sceneId: scene.id, cityId: scene.cityId,
      ...(!scene.at.length && mapScenes.some((item) => item.id === scene.id) ? { mapSceneId: scene.id } : {}),
      ...(dateIds.length ? { dateIds } : {}),
      ...(scene.at.length ? { landmarkIds } : {}),
      ...(afterSceneIds.length ? { afterSceneIds } : {}),
      // Stage 4: at an arrival (once, as the city starts), or at a moment that comes again.
      ...(scene.at.some((moment) => "arrive" in moment) ? { atArrival: true } : {}),
      ...(scene.at.some(comesAgain) ? { anytime: true } : {}),
      ...(scene.when ? { when: scene.when } : {}) };
  });
}

/** The scenes that add to counts (ProgressionContent.sceneCounts), from the scene list content:build makes. */
export function sceneCountsOf(scenes: readonly { id: string; cityId?: string; repeat?: "once" | "always"; done: { counts?: readonly string[] } }[]): SceneCount[] {
  return scenes.filter((scene) => scene.done.counts?.length)
    .map((scene) => ({ sceneId: scene.id, ...(scene.cityId ? { cityId: scene.cityId } : {}), names: scene.done.counts!, ...(scene.repeat ? { repeat: scene.repeat } : {}) }));
}

/**
 * A scene that gives, gives away or uses items, or gives clues: a main scene (`main`: its main part) or an inserted scene
 * (`at`: the moments it runs at, from its `# at:`). `sceneId` is the scene's ID (an inserted scene's encounter has the same
 * ID). `clues` (2026-11-18): the clues its `# clue:` choices and `# on_done: clue` record, `choiceClues` those of its choices
 * (a date played again may give them again; its `# on_done:` only once); `repeat`: an inserted scene's `# repeat:` (a scene
 * played once gives nothing more once it is done).
 */
/** A scene's items and clues; a journey's scene (journey.ink, no city; docs/16 stage 4a-2) is counted in no city's check. */
export type SceneItems = { sceneId: string; cityId?: string; gives: readonly string[]; spends: readonly string[]; clues?: readonly string[];
  choiceClues?: readonly string[]; repeat?: "once" | "always"; main?: Readonly<Record<string, string>>; at?: readonly Readonly<Record<string, string>>[] };

/** The scenes' items and clues as the check reads them (ProgressionContent.sceneItems), from the scene list content:build makes. */
export function sceneItemsOf(scenes: readonly { id: string; cityId?: string; repeat?: "once" | "always"; main?: Record<string, string>; at: readonly Record<string, string>[];
  done: { items?: readonly string[]; use?: readonly string[]; clues?: readonly string[] };
  options: readonly { give?: { item: string }; use?: string; items?: readonly string[]; clues?: readonly string[] }[] }[]): SceneItems[] {
  const choiceCluesOf = (scene: (typeof scenes)[number]) => [...new Set(scene.options.flatMap((option) => option.clues ?? []))];
  const cluesOf = (scene: (typeof scenes)[number]) => [...new Set([...(scene.done.clues ?? []), ...choiceCluesOf(scene)])];
  // A choice's # item: gives as the scene's # on_done: item does (read as sure to come some day, as the build reads an item's sources).
  const givesOf = (scene: (typeof scenes)[number]) => [...new Set([...(scene.done.items ?? []), ...scene.options.flatMap((option) => option.items ?? [])])];
  return scenes.filter((scene) => givesOf(scene).length || scene.done.use?.length || scene.options.some((option) => option.give || option.use) ||
      cluesOf(scene).length)
    .map((scene) => {
      const clues = cluesOf(scene);
      const choiceClues = choiceCluesOf(scene);
      return { sceneId: scene.id, cityId: scene.cityId, gives: givesOf(scene),
        spends: [...(scene.done.use ?? []), ...scene.options.flatMap((option) => [option.give?.item, option.use].filter((id): id is string => !!id))],
        ...(clues.length ? { clues } : {}), ...(choiceClues.length ? { choiceClues } : {}), ...(scene.repeat ? { repeat: scene.repeat } : {}),
        ...(scene.main ? { main: scene.main } : { at: scene.at }) };
    });
}

/**
 * The records the check starts from. `exact`: the records of a real game state (the walk), so
 * other cities' records are fixed; without it (the build) each city is checked from its start
 * and an earlier city's records are unknown (they may be either).
 */
export type ProgressionSnapshot = {
  exact: boolean;
  cities: ReadonlySet<string>; landmarks: ReadonlySet<string>;
  /** The scenes done (doneSceneIds) and seen (seenSceneIds). */
  encounters: ReadonlySet<string>; seenEncounters: ReadonlySet<string>; dates: ReadonlySet<string>;
  items: Readonly<Record<string, string>>;
  /** The counts the scenes added to (`# on_done: count`). */
  counts: Readonly<Record<string, number>>;
  /** The clues in 手がかり帳 (discoveredClueIds; 2026-11-18). */
  clues: ReadonlySet<string>;
  couple: boolean; romanceStage: number; cityDay: number; journeyDay?: number; money: number;
};

/** A city's map scene (docs/17 stage 3c-1) with its condition (its `# when:`, at a tour-only place with the tours that reach it). */
type MainEvent = { id: string; landmarkId: string | null; condition?: Condition };

type City = {
  id: string; journeyId?: string; order: number;
  events: MainEvent[];
  /** Items a scene of the city gives (with the main part it comes after, if any), and those a choice or a scene's end gives away or uses. */
  itemSources: Map<string, ItemSource[]>; itemSpends: Set<string>;
  /** The city's sources of each clue (2026-11-18): its scenes' # clue: and # on_done: clue, and its landmarks' observations. */
  clueSources: Map<string, ClueSource[]>;
  /** The most money the party can have in the city (Infinity when a repeated scene pays). */
  maxMoney: number;
};

/** Leaves of the romance (decision: お答え1). */
const ROMANCE: readonly LeafKind[] = ["relationship", "romanceStage", "couple", "datePlayed", "datesCompleted", "confessionReady", "rejected"];
/** Leaves whose record never turns back once true. */
const MONOTONE: readonly LeafKind[] = ["cityCompleted", "landmarkVisited",
  "sceneDone", "sceneSeen", "sceneStarted", "datePlayed", "couple", "rented", "clue"];

/** How a run of the check reads some leaves (the warnings' "what if" runs). */
type Mode = {
  /** The romance parts never become true (the romance-only warning). */
  noRomance?: boolean;
  /** The parts that may turn false for good are false (the "may never be met again" warning). */
  fragile?: boolean;
  /** These map scenes are never played (a map scene left after the epilogue). */
  without?: ReadonlySet<string>;
  /** A play started at this city without the earlier cities' items (Debug, the walk's city starts; the item design §2.5 9). */
  noEarlierItems?: boolean;
};

/**
 * A source of an item and what it waits for: a map scene played (`mapSceneId`), a landmark visited, the city's clear (the epilogue,
 * a departure's scenes), a date (the romance); none: always there (an arrival, a hotel, a trip, a catalog encounter). `mainPath`: a
 * scene a Debug or walk start at a later city plays (the arrival's, a map scene, the epilogue: a city is cleared by it, and left only
 * after the clear).
 */
type ItemSource = { mapSceneId?: string; landmarkId?: string; afterClear?: boolean; dateId?: string; mainPath?: boolean };
/**
 * A source of a clue (2026-11-18): when it comes, as an item's, and whether it is over in the real records of an exact
 * snapshot (`over`: a scene played once and done, a main part already played; an observation is never counted as over).
 */
type ClueSource = ItemSource & { over?: (now: ProgressionSnapshot) => boolean };

/**
 * Whether a scene that gives `clueId` has given it for the last time, by the records of an exact snapshot. A date played once is
 * over, unless it can be played again and is no replay then (a repeatable special date not reward-only-once, game.ts) while one
 * of its choices gives the clue: a choice's tags apply on each such play (its `# on_done:` only on the first).
 */
function sceneOver(content: ProgressionContent, scene: SceneItems, cityId: string, clueId: string): (now: ProgressionSnapshot) => boolean {
  const main = scene.main;
  if (main?.date) {
    const date = content.dates.find((item) => item.id === main.date);
    const again = !!date && date.kind !== "normal" && !!date.repeatable && !date.rewardOnlyOnce && !!scene.choiceClues?.includes(clueId);
    return (now) => !again && now.dates.has(main.date);
  }
  return (now) => (scene.repeat ?? "once") === "once" && now.encounters.has(scene.sceneId);
}

/** The sources of a scene's items: one per main part, or one per moment the inserted scene runs at (any of them gives it). */
function sceneSources(content: ProgressionContent, scene: SceneItems): ItemSource[] {
  const main = scene.main;
  if (main) return [{ dateId: main.date }];
  // A map scene (docs/17 stage 3c-1) comes once it is played; a city's epilogue (a clear scene, 2c-3b) with the clear, and a
  // later-city start reads it (a city is left only after its clear); another scene without # at: (docs/17 stage 2b): a
  // # then: <scene> starts it as the city is played.
  if (!scene.at?.length) return [mapSceneOf(content, scene.sceneId) ? { mapSceneId: scene.sceneId, mainPath: true }
    : clearScene(content, scene.sceneId) ? { afterClear: true, mainPath: true } : {}];
  const travel = content.travel.find((item) => item.cityId === scene.cityId);
  return (scene.at ?? []).flatMap((moment): ItemSource[] => {
    if ("visit" in moment) return [moment.visit === "any" ? {} : { landmarkId: moment.visit }];
    // A landmark's observation (docs/17 stage 3a): at its visit (a scene's `-> observe ->` may open it too).
    if ("observe" in moment) return [{ landmarkId: moment.observe }];
    if ("date" in moment) return [{ dateId: moment.date }];
    if ("depart" in moment) return [{ afterClear: true }];
    // Around another scene (docs/17 stage 2b): a map scene's once it is played, the epilogue's with the clear.
    if ("scene" in moment) return [mapSceneOf(content, moment.scene) ? { mapSceneId: moment.scene } : clearScene(content, moment.scene) ? { afterClear: true } : {}];
    if ("place" in moment) {
      // A place's scene runs at its landmarks' visits, its dates and its map scenes (stage 4).
      const events = travel?.events.filter((event) => event.placeId === moment.place) ?? [];
      const sources = events.flatMap((event): ItemSource[] => {
        if (content.dates.some((date) => date.id === event.id)) return [{ dateId: event.id }];
        const map = mapSceneOf(content, event.id);
        return map ? [map.landmarkId ? { landmarkId: map.landmarkId } : { mapSceneId: map.id }] : [];
      });
      return sources.length ? sources : [{}];
    }
    // The arrival's scenes: a later-city start plays them as the city starts (settleArrival).
    if ("arrive" in moment) return [{ mainPath: true }];
    return [{}]; // hotel, trip, ticket: they come as the city is played.
  });
}

/** Whether a scene clears its city (a city's epilogue; docs/17 stage 2c-3b). */
const clearScene = (content: ProgressionContent, sceneId: string) => !!content.clearSceneIds?.includes(sceneId);
/** The map scene of the ID (docs/17 stage 3c-1), if it is one. */
const mapSceneOf = (content: ProgressionContent, sceneId: string) => content.mapScenes.find((scene) => scene.id === sceneId);
const journeyOf = (content: ProgressionContent, cityId: string) => content.journeys.find((journey) => journey.cities.some((city) => city.id === cityId));
const orderOf = (content: ProgressionContent, cityId: string) => journeyOf(content, cityId)?.cities.findIndex((city) => city.id === cityId) ?? -1;
/** The other city of the city's round trip, if any. */
const roundTripPartner = (content: ProgressionContent, cityId: string) =>
  content.roundTrips?.find((trip) => trip.cityId === cityId)?.roundTripCityId ?? content.roundTrips?.find((trip) => trip.roundTripCityId === cityId)?.cityId;
/** Whether the party may have been in `cityId` before `city`: earlier in the journey's order, or the other city of its round trip. */
const cameBefore = (content: ProgressionContent, cityId: string, city: { id: string; journeyId?: string; order: number }) =>
  (journeyOf(content, cityId)?.id === city.journeyId && orderOf(content, cityId) < city.order) || roundTripPartner(content, city.id) === cityId;

/** A tour as the check reads it (ProgressionContent.tours): its event steps' map events, in step order. */
export function tourProgression(tour: { id: string; cityId: string; when?: Condition; offers: readonly { when?: Condition; price: number }[];
  steps: readonly ({ kind: "leg" } | { kind: "event"; eventId: string })[] }): NonNullable<ProgressionContent["tours"]>[number] {
  return { id: tour.id, cityId: tour.cityId, ...(tour.when ? { when: tour.when } : {}),
    offers: tour.offers.map((offer) => ({ price: offer.price, ...(offer.when ? { when: offer.when } : {}) })),
    eventIds: tour.steps.flatMap((step) => (step.kind === "event" ? [step.eventId] : [])) };
}

/**
 * What each map scene pays when first finished (ProgressionContent.mainPayments): its `# on_done: money -X` (a landmark's guide is
 * in its scene, docs/17 stage 3b), by its ID, from the scene list content:build makes (map scenes that pay nothing are left out).
 */
export function mainPaymentsOf(scenes: readonly { id: string; done: { money?: number } }[], mapScenes: readonly { id: string }[]): Record<string, number> {
  const spend = (scene: { done: { money?: number } }) => Math.max(0, -(scene.done.money ?? 0));
  return Object.fromEntries(mapScenes.map((map): [string, number] => [map.id,
    scenes.filter((scene) => scene.id === map.id).reduce((sum, scene) => sum + spend(scene), 0)]).filter(([, money]) => money > 0));
}

/** Always true / never true, as conditions (judge reads an empty `all` as true and an empty `any` as false). */
const ALWAYS: Condition = { all: [] };
/** Whether a map event of the city is at a tour-only place. */
function isTourEvent(content: ProgressionContent, cityId: string, eventId: string): boolean {
  const travel = content.travel.find((item) => item.cityId === cityId);
  const placeId = travel?.events.find((event) => event.id === eventId)?.placeId;
  return !!placeId && !!travel?.tourOnlyPlaceIds?.includes(placeId);
}
/** The tours that can bring the party to a tour-only event: a tour holding it, its condition, one offer's, and its other steps' events shown. */
function tourGate(content: ProgressionContent, cityId: string, eventId: string, conditions: ReadonlyMap<string, Condition | undefined>): Condition {
  return { any: (content.tours ?? []).filter((tour) => tour.cityId === cityId && tour.eventIds.includes(eventId)).map((tour): Condition => ({ all: [
    ...(tour.when ? [tour.when] : []), { any: tour.offers.map((offer) => offer.when ?? ALWAYS) },
    ...tour.eventIds.filter((id) => id !== eventId).map((id) => conditions.get(id) ?? ALWAYS),
  ] })) };
}

function cityModel(content: ProgressionContent, cityId: string): City {
  // The map scenes (docs/17 stage 3c-1): each shows while its # when: holds.
  const events: MainEvent[] = content.mapScenes.filter((scene) => scene.cityId === cityId)
    .map((scene): MainEvent => ({ id: scene.id, landmarkId: scene.landmarkId ?? null, condition: scene.when }));
  // Check 10 (tour stage 2a): an event at a tour-only place shows only through a tour holding it, while the tour's and one of its
  // offers' conditions can hold and its other event steps can show.
  const base = new Map(events.map((event) => [event.id, event.condition]));
  for (const event of events)
    if (isTourEvent(content, cityId, event.id)) event.condition = { all: [...(event.condition ? [event.condition] : []), tourGate(content, cityId, event.id, base)] };
  const journey = journeyOf(content, cityId);
  // The journey's budget (decision: 3.3 check 9; a scene's money is not counted).
  const start = startBudget(content, journey?.initialBudget ?? content.travel.find((item) => item.cityId === (journey?.cities[0]?.id ?? cityId))?.initialBudget ?? 0);
  const scenes = (content.sceneItems ?? []).filter((item) => item.cityId === cityId);
  const itemSources = new Map<string, ItemSource[]>();
  const addSource = (itemId: string, source: ItemSource) => itemSources.set(itemId, [...(itemSources.get(itemId) ?? []), source]);
  // A scene gives by its moments.
  for (const scene of scenes) for (const id of scene.gives) for (const source of sceneSources(content, scene)) addSource(id, source);
  // A clue: the scenes that give it (as an item's sources) and the observations of the city's landmarks that have one.
  const clueSources = new Map<string, ClueSource[]>();
  const addClueSource = (clueId: string, source: ClueSource) => clueSources.set(clueId, [...(clueSources.get(clueId) ?? []), source]);
  for (const scene of scenes) for (const id of scene.clues ?? []) for (const source of sceneSources(content, scene))
    addClueSource(id, { ...source, over: sceneOver(content, scene, cityId, id) });
  for (const clue of content.clues ?? []) {
    const landmark = content.landmarks.find((item) => item.id === clue.landmarkId);
    if (landmark?.cityId === cityId && landmark.observation !== false) addClueSource(clue.id, { landmarkId: landmark.id });
  }
  return {
    id: cityId, journeyId: journey?.id, order: orderOf(content, cityId), events, itemSources, clueSources,
    itemSpends: new Set(scenes.flatMap((scene) => scene.spends)),
    maxMoney: start,
  };
}

/** What the run has reached in the city: the map scenes played, the landmarks visited, and whether its clear can come. */
type Reach = { scenes: Set<string>; landmarks: Set<string>; clear: boolean };
type Truth = { canTrue: boolean; canFalse: boolean };

function judge(content: ProgressionContent, city: City, now: ProgressionSnapshot, reach: Reach, mode: Mode, condition: Condition): Truth {
  if ("all" in condition) {
    const parts = condition.all.map((child) => judge(content, city, now, reach, mode, child));
    return { canTrue: parts.every((part) => part.canTrue), canFalse: parts.some((part) => part.canFalse) };
  }
  if ("any" in condition) {
    const parts = condition.any.map((child) => judge(content, city, now, reach, mode, child));
    return { canTrue: parts.some((part) => part.canTrue), canFalse: parts.every((part) => part.canFalse) };
  }
  if ("not" in condition) {
    const inner = judge(content, city, now, reach, mode, condition.not);
    return { canTrue: inner.canFalse, canFalse: inner.canTrue };
  }
  if ("atLeast" in condition) {
    const parts = condition.atLeast.of.map((child) => judge(content, city, now, reach, mode, child));
    return { canTrue: parts.filter((part) => part.canTrue).length >= condition.atLeast.count,
      canFalse: parts.filter((part) => part.canFalse).length > parts.length - condition.atLeast.count };
  }
  return judgeLeaf(content, city, now, reach, mode, condition as Leaf);
}

function judgeLeaf(content: ProgressionContent, city: City, now: ProgressionSnapshot, reach: Reach, mode: Mode, leaf: Leaf): Truth {
  const kind = leafKind(leaf);
  if (mode.noRomance && ROMANCE.includes(kind)) return { canTrue: false, canFalse: true };
  const truth = rawLeaf(content, city, now, reach, leaf, mode);
  if (!mode.fragile) return truth;
  // The parts that may turn false for good (3.3 「二度と満たされなくなるおそれ」).
  if (MONOTONE.includes(kind) || ("romanceStage" in leaf && leaf.romanceStage.atLeast !== undefined) ||
      ("datesCompleted" in leaf && leaf.datesCompleted.atLeast !== undefined) || ("count" in leaf && leaf.count.atMost === undefined)) return { ...truth, canFalse: false };
  // An ordinary date that can be started (normalDateAvailable) is gone for good once the city's dates are played.
  if (("money" in leaf && leaf.money.atLeast !== undefined) || ("item" in leaf && leaf.item.is === "held" && spentOnTheWay(content, city, leaf.item.id)) ||
      ("cityDay" in leaf && leaf.cityDay.atMost !== undefined) || ("journeyDay" in leaf && leaf.journeyDay.atMost !== undefined) ||
      ("romanceStage" in leaf && leaf.romanceStage.atMost !== undefined) || ("datesCompleted" in leaf && leaf.datesCompleted.atMost !== undefined) ||
      ("count" in leaf && leaf.count.atMost !== undefined) || "normalDateAvailable" in leaf)
    return { ...truth, canTrue: false };
  return truth;
}

/** A fact of the city (reachable here) or of another city (fixed in an exact snapshot; earlier: unknown, later: false otherwise). */
function fact(content: ProgressionContent, city: City, now: ProgressionSnapshot, factCity: string | undefined, isNow: boolean, reachable: boolean): Truth {
  if (factCity === city.id || factCity === undefined) return { canTrue: isNow || reachable, canFalse: !isNow };
  // The other city of a round trip is not over in an exact snapshot: the party may still go there (its records may come).
  if (now.exact) return { canTrue: isNow || roundTripPartner(content, city.id) === factCity, canFalse: !isNow };
  return { canTrue: cameBefore(content, factCity, city) || isNow, canFalse: !isNow };
}

/** Whether a source comes in the reach: it needs no main part, or its map scene, visit or the clear is reached (a date: some day). */
const comes = (reach: Reach, source: ItemSource, mode: Mode) =>
  (!source.mapSceneId || reach.scenes.has(source.mapSceneId)) &&
  (!source.landmarkId || reach.landmarks.has(source.landmarkId)) && (!source.afterClear || reach.clear) && (!source.dateId || !mode.noRomance);
/** Whether a source of the item comes in the reach. */
const sourceReached = (city: City, reach: Reach, itemId: string, mode: Mode = {}) => (city.itemSources.get(itemId) ?? []).some((source) => comes(reach, source, mode));

/**
 * Whether the clue can still be recorded (2026-11-18): a source in the city that comes in the reach (in an exact snapshot, one
 * not over yet), or, from a city's start, a source in an earlier city of the journey that comes there, playing that city from
 * its start in the same mode (without the romance: no date; a Debug or walk start at this city: only its main path, as an
 * item's; earlierSourceReachable). A clue no scene gives and no observation finds is never recorded.
 */
function clueMayCome(content: ProgressionContent, city: City, now: ProgressionSnapshot, reach: Reach, clueId: string, mode: Mode): boolean {
  if ((city.clueSources.get(clueId) ?? []).some((source) => comes(reach, source, mode) && !(now.exact && source.over?.(now)))) return true;
  if (now.exact || !city.journeyId) return false;
  return earlierClueSources(content, city).some(({ cityId }) => earlierClueReachable(content, cityId, clueId, mode));
}

/** The earlier cities of the city's journey whose scenes or observations give some clue, in travel order. */
const earlierClueSources = (content: ProgressionContent, city: City) =>
  (journeyOf(content, city.id)?.cities.filter(({ id }) => cameBefore(content, id, city)) ?? []).map(({ id }) => ({ cityId: id, sources: cityModel(content, id).clueSources }));

/** Whether a source of the clue in an earlier city comes there, played from its start (in a later-city start: on its main path only). */
function earlierClueReachable(content: ProgressionContent, cityId: string, clueId: string, mode: Mode): boolean {
  const city = cityModel(content, cityId);
  const sources = city.clueSources.get(clueId) ?? [];
  if (!sources.length) return false;
  const earlierMode: Mode = mode.noRomance ? { noRomance: true } : {};
  const reach = reachCity(content, city, startSnapshot(), earlierMode);
  return sources.some((source) => comes(reach, source, earlierMode) && (!mode.noEarlierItems || !!source.mainPath));
}

/** Whether a scene that a Debug or walk start at a later city plays gives it: an arrival's, a map scene, the epilogue (the item design §2.5 9). */
const onMainPath = (content: ProgressionContent, cityId: string, itemId: string) =>
  (cityModel(content, cityId).itemSources.get(itemId) ?? []).some((source) => source.mainPath);

/** An item carried through the journey (`"carry": "journey"`) from a city before `city` in the same journey. */
function carriedFromEarlier(content: ProgressionContent, city: City, itemId: string) {
  const item = content.items.find((entry) => entry.id === itemId);
  return !!item && item.carry === "journey" && cameBefore(content, item.cityId, city) ? item : undefined;
}

/**
 * Whether a choice or a scene's end can give the item away or use it before (or in) `city`: in the city, or, for an item
 * carried from an earlier city, in any city from its own to `city` (the item design §2.5 8).
 */
function spentOnTheWay(content: ProgressionContent, city: City, itemId: string): boolean {
  if (city.itemSpends.has(itemId)) return true;
  const carried = carriedFromEarlier(content, city, itemId);
  return !!carried && journeyOf(content, carried.cityId)!.cities
    .filter(({ id }) => id === carried.cityId || (cameBefore(content, id, city) && orderOf(content, id) > orderOf(content, carried.cityId)))
    .some(({ id }) => cityModel(content, id).itemSpends.has(itemId));
}

/** Whether a carried item's source in its own (earlier) city can come there, playing that city from its start (the item design §2.5 7). */
function earlierSourceReachable(content: ProgressionContent, cityId: string, itemId: string, mode: Mode): boolean {
  const city = cityModel(content, cityId);
  const earlierMode: Mode = mode.noRomance ? { noRomance: true } : {};
  return sourceReached(city, reachCity(content, city, startSnapshot(), earlierMode), itemId, earlierMode);
}

function rawLeaf(content: ProgressionContent, city: City, now: ProgressionSnapshot, reach: Reach, leaf: Leaf, mode: Mode = {}): Truth {
  const both = { canTrue: true, canFalse: true };
  const landmarkCity = (id: string) => content.landmarks.find((item) => item.id === id)?.cityId;
  if ("cityCompleted" in leaf) return fact(content, city, now, leaf.cityCompleted, now.cities.has(leaf.cityCompleted), reach.clear);
  if ("landmarkVisited" in leaf) return fact(content, city, now, landmarkCity(leaf.landmarkVisited), now.landmarks.has(leaf.landmarkVisited), reach.landmarks.has(leaf.landmarkVisited));
  if ("sceneDone" in leaf || "sceneSeen" in leaf || "sceneStarted" in leaf) {
    const id = "sceneDone" in leaf ? leaf.sceneDone : "sceneSeen" in leaf ? leaf.sceneSeen : leaf.sceneStarted;
    const done = ("sceneDone" in leaf ? now.encounters : now.seenEncounters).has(id);
    // A map scene (docs/17 stage 3c-1) is done once it is reached.
    const map = mapSceneOf(content, id);
    if (map) return fact(content, city, now, map.cityId, done, reach.scenes.has(id));
    return fact(content, city, now, content.encounters.find((item) => item.id === id)?.cityId, done, true);
  }
  // A count (`# on_done: count <name>`; docs/17 stage 2b): what it is now, and what the scenes that may still come add to it.
  if ("count" in leaf) {
    const { name, atLeast, atMost } = leaf.count;
    const have = now.counts[name] ?? 0;
    const most = have + countMayAdd(content, city, now, reach, name, mode);
    return { canTrue: (atLeast === undefined || most >= atLeast) && (atMost === undefined || have <= atMost),
      canFalse: (atLeast !== undefined && have < atLeast) || (atMost !== undefined && most > atMost) };
  }
  if ("datePlayed" in leaf)
    return fact(content, city, now, content.dates.find((item) => item.id === leaf.datePlayed)?.chapterId, now.dates.has(leaf.datePlayed), true);
  if ("item" in leaf) {
    const { id, is } = leaf.item;
    const status = now.items[id];
    const itemCity = content.items.find((item) => item.id === id)?.cityId;
    // Started here (a Debug or walk start), the earlier cities were played along their main path: an item only an optional
    // date, inserted scene or encounter gives there has no records.
    if (mode.noEarlierItems && itemCity !== undefined && itemCity !== city.id && journeyOf(content, itemCity)?.id === city.journeyId &&
        orderOf(content, itemCity) < city.order && !onMainPath(content, itemCity, id)) return { canTrue: false, canFalse: true };
    const carried = carriedFromEarlier(content, city, id);
    if (carried && is === "held") {
      // Held here: still held, or (from a city's start) some day true when its earlier city's source can come (the item design §2.5 7).
      if (now.exact) return { canTrue: status === "held", canFalse: status !== "held" || city.itemSpends.has(id) };
      return { canTrue: earlierSourceReachable(content, carried.cityId, id, mode), canFalse: true };
    }
    // Given or used here: a carried item still held can still be (exact records; from a city's start either way, below).
    if (carried && now.exact && (is === "gifted" || is === "used"))
      return { canTrue: status === is || (status === "held" && city.itemSpends.has(id)), canFalse: status !== is };
    if (itemCity !== city.id) return now.exact ? { canTrue: status === is || (is === "obtained" && !!status), canFalse: !(status === is || (is === "obtained" && !!status)) } : both;
    const obtainable = !status && sourceReached(city, reach, id, mode);
    if (is === "obtained") return { canTrue: !!status || sourceReached(city, reach, id, mode), canFalse: !status };
    if (is === "held") return { canTrue: status === "held" || obtainable, canFalse: true };
    if (is === "left_behind") return { canTrue: status === is, canFalse: status !== is };
    return { canTrue: status === is || ((status === "held" || obtainable) && city.itemSpends.has(id)), canFalse: status !== is };
  }
  // A clue (2026-11-18): recorded already (it stays), or a scene or an observation that records it can still come.
  if ("clue" in leaf) return now.clues.has(leaf.clue) ? { canTrue: true, canFalse: false }
    : { canTrue: clueMayCome(content, city, now, reach, leaf.clue, mode), canFalse: true };
  if ("cityDay" in leaf) return { canTrue: leaf.cityDay.atMost === undefined || now.cityDay <= leaf.cityDay.atMost,
    canFalse: leaf.cityDay.atLeast === undefined || now.cityDay < leaf.cityDay.atLeast || leaf.cityDay.atMost !== undefined };
  if ("journeyDay" in leaf) {
    if (now.journeyDay === undefined) return both;
    return { canTrue: leaf.journeyDay.atMost === undefined || now.journeyDay <= leaf.journeyDay.atMost,
      canFalse: leaf.journeyDay.atLeast === undefined || now.journeyDay < leaf.journeyDay.atLeast || leaf.journeyDay.atMost !== undefined };
  }
  if ("money" in leaf) return { canTrue: leaf.money.atLeast === undefined || Math.max(city.maxMoney, now.exact ? now.money : 0) >= leaf.money.atLeast, canFalse: true };
  if ("romanceStage" in leaf) return { canTrue: leaf.romanceStage.atMost === undefined || now.romanceStage <= leaf.romanceStage.atMost,
    canFalse: leaf.romanceStage.atLeast === undefined || now.romanceStage < leaf.romanceStage.atLeast };
  if ("couple" in leaf) return { canTrue: true, canFalse: !now.couple };
  if ("rented" in leaf) return both;
  // time, weekday, rides, relationship, a rejection (rejected) and the wait after it (dateSinceRejection), the completed dates (datesCompleted;
  // the snapshot keeps no count), a confession that would succeed (confessionReady), an ordinary date that can be started
  // (normalDateAvailable): they come round, or either way (3.3 check 9).
  return both;
}

/**
 * How much the scenes that may still come can add to the count (Infinity: one that repeats always): the city's map scenes in the
 * reach not done yet, its other scenes and a journey's (some day), a date's (without the romance: none), and an earlier city's
 * (from a city's start; in an exact snapshot, only the round trip's other city, where the party may still go).
 */
function countMayAdd(content: ProgressionContent, city: City, now: ProgressionSnapshot, reach: Reach, name: string, mode: Mode): number {
  let more = 0;
  for (const scene of (content.sceneCounts ?? []).filter((item) => item.names.includes(name))) {
    const comes = content.dates.some((date) => date.id === scene.sceneId) ? !mode.noRomance
      : scene.cityId === city.id ? !mapSceneOf(content, scene.sceneId) || reach.scenes.has(scene.sceneId)
      : scene.cityId === undefined ? true
      : now.exact ? roundTripPartner(content, city.id) === scene.cityId : cameBefore(content, scene.cityId, city);
    if (!comes) continue;
    if (scene.repeat === "always") return Infinity;
    if (!now.encounters.has(scene.sceneId)) more += 1;
  }
  return more;
}

/** Whether the snapshot has the map scene played (done). */
const playedNow = (now: ProgressionSnapshot, event: MainEvent) => now.encounters.has(event.id);

/** Reach every map scene of the city that can show on the map, and the clear, until nothing new comes. */
function reachCity(content: ProgressionContent, city: City, now: ProgressionSnapshot, mode: Mode): Reach {
  const reach: Reach = { scenes: new Set(), landmarks: new Set(), clear: now.cities.has(city.id) };
  const done = new Set<string>();
  for (let changed = true; changed;) {
    changed = false;
    for (const event of city.events) {
      if (done.has(event.id) || mode.without?.has(event.id)) continue;
      if (playedNow(now, event) || !event.condition || judge(content, city, now, reach, mode, event.condition).canTrue) {
        reach.scenes.add(event.id);
        if (event.landmarkId) reach.landmarks.add(event.landmarkId);
        done.add(event.id);
        changed = true;
      }
    }
    if (!reach.clear && startersOf(content, city.id).some((starter) => starterComes(content, city, now, reach, mode, starter))) {
      reach.clear = true;
      changed = true;
    }
  }
  return reach;
}

/** The records at the start of a city in the build's check: nothing played yet, other cities unknown. */
export function startSnapshot(): ProgressionSnapshot {
  const none = new Set<string>();
  return { exact: false, cities: none, landmarks: none, encounters: none, seenEncounters: none,
    dates: none, items: {}, counts: {}, clues: none, couple: false, romanceStage: 1, cityDay: 1, money: 0 };
}

/** Whether the city's clear can still come (or the city is cleared) from the snapshot. */
export function canStillClearCity(content: ProgressionContent, cityId: string, now: ProgressionSnapshot = startSnapshot()): boolean {
  return reachCity(content, cityModel(content, cityId), now, {}).clear;
}

/** The scenes the city's clear comes from. */
const startersOf = (content: ProgressionContent, cityId: string) => (content.clearStarters ?? []).filter((starter) => starter.cityId === cityId);

/** The cities the check reads: the ones asked for (cityIds) and every city with a scene its clear comes from. */
const checkedCities = (content: ProgressionContent) =>
  [...new Set([...(content.cityIds ?? []), ...(content.clearStarters ?? []).map((starter) => starter.cityId)])];

/**
 * Whether a scene the city's clear comes from can come in the reach (docs/17 stage 2c-3b): a map scene played, or, with its condition
 * true some day, its visit reached, a map scene it runs around played, its date (not without the romance) or a moment that comes
 * again; at the arrival, with its condition true as the city starts.
 */
function starterComes(content: ProgressionContent, city: City, now: ProgressionSnapshot, reach: Reach, mode: Mode, starter: ClearStarter): boolean {
  const dateWhen = (dateId: string) => content.dates.find((date) => date.id === dateId)?.when;
  const when = (condition: Condition | undefined) => !condition || judge(content, city, now, reach, mode, condition).canTrue;
  const nothing: Reach = { scenes: new Set(), landmarks: new Set(), clear: false };
  const atStart = (condition: Condition | undefined) => !condition || judge(content, city, startSnapshot(), nothing, mode, condition).canTrue;
  return (starter.mapSceneId !== undefined && reach.scenes.has(starter.mapSceneId)) ||
    (!!starter.atArrival && atStart(starter.when)) ||
    ((!!starter.anytime || (starter.afterSceneIds ?? []).some((id) => reach.scenes.has(id))) && when(starter.when)) ||
    (!mode.noRomance && (starter.dateIds ?? []).some((id) => when(dateWhen(id))) && when(starter.when)) ||
    ((starter.landmarkIds ?? []).some((id) => reach.landmarks.has(id)) && when(starter.when));
}
/** Check 9's errors: a city whose clear can never come, however well the player plays. */
export function progressionErrors(content: ProgressionContent): string[] {
  // Every city's clear must be able to come (docs/17 stage 2c-3b: its epilogue's `# on_done: clear`): a city is left only after it
  // (2026-11-29), and the journey ends with its last city's.
  return checkedCities(content).flatMap((cityId) => {
    const city = cityModel(content, cityId);
    const reach = reachCity(content, city, startSnapshot(), {});
    if (reach.clear) return [];
    const starters = startersOf(content, cityId).map((item) => item.sceneId);
    const unreached = city.events.filter((event) => !reach.scenes.has(event.id)).map((event) => event.id);
    return [`No way to clear city ${cityId}: ${starters.length ? `none of the scenes its clear comes from (${starters.join(", ")}) can ever come, ` +
      `however the city is played (map scenes that can be played: ${reach.scenes.size}${unreached.length ? `; never shown on the map: ${unreached.join(", ")}` : ""}; ` +
      "a map scene's # when: is its map condition, and a part without not that names a romance value counts as met some day)"
      : "no scene clears it (write # on_done: clear in the head of its epilogue, and # then: <the epilogue> in the scene it follows)"}; ` +
      `${journeyOf(content, cityId)?.cities.at(-1)?.id === cityId ? "the journey ends only with its last city's clear" : "the city is left only after its clear"} (A19)`];
  });
}

export type ProgressionWarning = {
  kind: "romance-only-city" | "unfindable-clue" | "battle-after-epilogue" | "never-offered" | "money-shortfall"
    | "clear-unreachable" | "earlier-item-start";
  message: string;
};

/**
 * The map scenes the city's clear needs at the least: for each scene it comes from that can come, the map scene it is (or the
 * cheapest it runs around or visits), followed through the required leaves of the conditions (a scene done, a landmark visited,
 * a count: its cheapest map scenes of the city, after the scenes that add to it for free); the cheapest of these ways.
 */
function requiredEvents(content: ProgressionContent, city: City, cost: (event: MainEvent) => number): MainEvent[] {
  const reach = reachCity(content, city, startSnapshot(), {});
  const total = (events: readonly MainEvent[]) => events.reduce((sum, event) => sum + cost(event), 0);
  const cheapest = (events: readonly MainEvent[]) => [...events].sort((left, right) => cost(left) - cost(right))[0];
  const ways = startersOf(content, city.id).filter((starter) => starterComes(content, city, startSnapshot(), reach, {}, starter)).map((starter) => {
    const anchors = starter.mapSceneId !== undefined ? city.events.filter((event) => event.id === starter.mapSceneId)
      : [cheapest(city.events.filter((event) => starter.afterSceneIds?.includes(event.id) || (!!event.landmarkId && starter.landmarkIds?.includes(event.landmarkId))))]
        .filter((event): event is MainEvent => !!event);
    return neededFor(content, city, anchors, starter.when, cost);
  });
  return ways.sort((left, right) => total(left) - total(right))[0] ?? [];
}

/** The map scenes needed for the anchors and the condition (requiredEvents). */
function neededFor(content: ProgressionContent, city: City, anchors: readonly MainEvent[], when: Condition | undefined,
  cost: (event: MainEvent) => number): MainEvent[] {
  const needed = new Map<string, MainEvent>();
  const queue: { condition: Condition; owner?: string }[] = when ? [{ condition: when }] : [];
  const add = (event: MainEvent) => {
    if (needed.has(event.id)) return;
    needed.set(event.id, event);
    if (event.condition) queue.push({ condition: event.condition, owner: event.id });
  };
  anchors.forEach(add);
  while (queue.length) {
    const { condition, owner } = queue.pop()!;
    for (const leaf of requiredLeaves(condition)) {
      if ("count" in leaf && leaf.count.atLeast !== undefined) {
        const counters = (content.sceneCounts ?? []).filter((scene) => scene.names.includes(leaf.count.name));
        // The scenes that add to it for nothing here: one not on this city's map (an inserted scene, a date, another city's).
        const free = counters.filter((scene) => !city.events.some((event) => event.id === scene.sceneId));
        if (free.some((scene) => scene.repeat === "always")) continue;
        const mapped = city.events.filter((event) => event.id !== owner && counters.some((scene) => scene.sceneId === event.id));
        let short = leaf.count.atLeast - free.length - mapped.filter((event) => needed.has(event.id)).length;
        for (const event of mapped.filter((item) => !needed.has(item.id)).sort((left, right) => cost(left) - cost(right))) {
          if (short <= 0) break;
          add(event);
          short -= 1;
        }
        continue;
      }
      const named = city.events.find((item) => ("sceneDone" in leaf && item.id === leaf.sceneDone) ||
        ("landmarkVisited" in leaf && item.landmarkId === leaf.landmarkVisited));
      if (named) add(named);
    }
  }
  return [...needed.values()];
}

/** The cheapest round trip from the hotel to a place: a fare there, the admission and a fare back (lower bounds). */
function tripCost(travel: ProgressionContent["travel"][number] | undefined, eventId: string): number {
  if (!travel) return 0;
  const event = travel.events.find((item) => item.id === eventId);
  if (!event) return 0;
  const fare = (from: string | undefined, to: string | undefined) => from === to ? 0
    : Math.min(...travel.routes.filter((route) => (from === undefined || route.fromPlaceId === from) && (to === undefined || route.toPlaceId === to))
      .map((route) => route.cost), Infinity);
  const out = event.placeId === travel.hotelPlaceId ? 0 : Math.min(fare(travel.hotelPlaceId, event.placeId), fare(undefined, event.placeId));
  const back = event.placeId === travel.hotelPlaceId ? 0 : Math.min(fare(event.placeId, travel.hotelPlaceId), fare(event.placeId, undefined));
  return (Number.isFinite(out) ? out : 0) + (Number.isFinite(back) ? back : 0) + (event.admissionCost ?? 0);
}

/**
 * What a main event costs at the least (3.3): the cheapest round trip with its admission (tripCost), or, at a tour-only place, the
 * cheapest offer of a tour holding it (offers without a condition first; the price includes the admissions; counted once, at the
 * tour's first event step), plus the `# on_done: money -X` its main parts pay when first finished (unified design 3.3).
 */
function eventCost(content: ProgressionContent, cityId: string): (eventId: string) => number {
  const travel = content.travel.find((item) => item.cityId === cityId);
  const tourPrice = (eventId: string) => {
    const prices = (content.tours ?? []).filter((tour) => tour.cityId === cityId && tour.eventIds.includes(eventId)).map((tour) => {
      if (tour.eventIds[0] !== eventId) return 0;
      const free = tour.offers.filter((offer) => !offer.when);
      return Math.min(...(free.length ? free : tour.offers).map((offer) => offer.price));
    });
    return prices.length ? Math.min(...prices) : 0;
  };
  return (eventId) => (isTourEvent(content, cityId, eventId) ? tourPrice(eventId) : tripCost(travel, eventId)) + (content.mainPayments?.[eventId] ?? 0);
}

/**
 * The money a city's clear needs at the least (3.3): the map scenes it requires (requiredEvents), each at its eventCost. The money
 * warning and the journeys' budget tests read it.
 */
export function requiredCitySpend(content: ProgressionContent, cityId: string): { eventIds: string[]; money: number } {
  const cost = eventCost(content, cityId);
  const required = requiredEvents(content, cityModel(content, cityId), (event) => cost(event.id));
  return { eventIds: required.map((event) => event.id), money: required.reduce((sum, event) => sum + cost(event.id), 0) };
}

/** A journey's starting budget as the checks read it: at the tightest difficulty's share (budgetPercent). */
export const startBudget = (content: Pick<ProgressionContent, "budgetPercent">, budget: number) =>
  Math.floor(budget * (content.budgetPercent ?? 100) / 100);

/** The money each journey needs for the cities' required main parts after playing everything else first (3.3 「お金で詰むおそれ」). */
function moneyWarnings(content: ProgressionContent): ProgressionWarning[] {
  return content.journeys.flatMap((journey): ProgressionWarning[] => {
    let money = startBudget(content, journey.initialBudget ?? content.travel.find((item) => item.cityId === journey.cities[0]?.id)?.initialBudget ?? 0);
    for (const { id: cityId } of journey.cities) {
      if (!checkedCities(content).includes(cityId)) continue;
      const city = cityModel(content, cityId);
      const travel = content.travel.find((item) => item.cityId === cityId);
      const costOf = eventCost(content, cityId);
      const cost = (event: MainEvent) => costOf(event.id);
      const required = requiredEvents(content, city, cost);
      const optional = [...city.events.filter((event) => !required.includes(event)).map(cost),
        ...content.dates.filter((date) => date.chapterId === cityId).map((date) => tripCost(travel, date.id))].reduce((sum, value) => sum + value, 0);
      const needed = required.reduce((sum, event) => sum + cost(event), 0);
      const left = money - optional - needed;
      if (left < 0)
        return [{ kind: "money-shortfall", message: `Money may run short in city ${cityId}: playing the dates and the other events first, each at its cheapest ` +
          `(fares, admissions, a tour's cheapest offer, the map scenes' payments and the fare back; lodging not counted), leaves ${money - optional}, ` +
          `and the map scenes the clear needs (${required.map((event) => event.id).join(", ")}) cost at least ${needed}: ${-left} short` +
          ` (not stopped: the budget is set when balancing the finished scenario)` }];
      money = left;
    }
    return [];
  });
}

/**
 * Check 9's warnings: probable dead ends that break nothing (content:build lists them). `findable` (4.3, 2026-11-18): the clues a
 * landmark without an observation may still list, because a scene gives them (`# clue:`, `# on_done: clue`) or they are a reasoning
 * quiz's case evidence (readable during its reasoning whether found or not).
 */
export function progressionWarnings(content: ProgressionContent, clueUses: readonly { clueId: string; usedBy: string }[] = [],
  landmarkClues: readonly { landmarkId: string; clueIds: readonly string[] }[] = [], findable: ReadonlySet<string> = new Set()): ProgressionWarning[] {
  const warnings: ProgressionWarning[] = [];
  for (const cityId of checkedCities(content)) {
    const city = cityModel(content, cityId);
    const start = startSnapshot();
    const reach = reachCity(content, city, start, {});
    if (!reach.clear) continue; // An error of progressionErrors.
    // The clear (docs/17 stage 2c-3b) may become impossible in some plays (fragile parts).
    if (!reachCity(content, city, start, { fragile: true }).clear)
      warnings.push({ kind: "clear-unreachable", message: `The clear of city ${cityId} may become impossible in some plays: the scenes it comes from ` +
        `(or a map scene they need) come only while a part holds that can turn false for good (money spent, an item given or used — an item carried ` +
        `through the journey also by a choice in an earlier city —, a scene played or a date or the couple under not, a day limit), and no other way is left` });
    if (!reachCity(content, city, start, { noEarlierItems: true }).clear) {
      const conditions = [...city.events.map((event) => event.condition), ...startersOf(content, cityId).map((starter) => starter.when)];
      const leaves = conditions.flatMap((condition) => (condition ? conditionLeaves(condition) : []));
      const items = [...new Set(leaves.flatMap((leaf) => ("item" in leaf ? [leaf.item.id] : [])).filter((id) => {
        const itemCity = content.items.find((item) => item.id === id)?.cityId;
        return itemCity !== undefined && itemCity !== cityId && journeyOf(content, itemCity)?.id === city.journeyId && orderOf(content, itemCity) < city.order &&
          !onMainPath(content, itemCity, id);
      }))];
      // A clue (2026-11-18) the city's own scenes and observations do not give, and an earlier city gives only off its main path.
      const clues = [...new Set(leaves.flatMap((leaf) => ("clue" in leaf ? [leaf.clue] : [])).filter((id) => !city.clueSources.has(id) &&
        earlierClueSources(content, city).some(({ sources }) => sources.has(id)) &&
        !earlierClueSources(content, city).some(({ cityId: earlier }) => earlierClueReachable(content, earlier, id, { noEarlierItems: true }))))];
      const what = items.length && clues.length ? "an item and a clue" : clues.length ? "a clue" : "an item";
      warnings.push({ kind: "earlier-item-start", message: `City ${cityId} needs ${what} from an earlier city that only an optional date, inserted scene ` +
        `or encounter there gives: its clear (or a map scene it needs) comes only with ` +
        `${[...items, ...clues].join(", ")}; a play started at ${cityId} (Debug, the exploration walk's start of a later city) has played the earlier cities along their ` +
        `main path only (arrival, map scenes, epilogue), so it may lack ` +
        `${clues.length && !items.length ? "the clue" : "the item"} and then cannot clear ${cityId} (normal play starts at the first city; not stopped)` });
    }
    if (!reachCity(content, city, start, { noRomance: true }).clear)
      warnings.push({ kind: "romance-only-city", message: `City ${cityId} can be cleared only through the romance: without the romance values ` +
        `(the couple, dates, the stage, the relationship values) its clear never comes, so a player who plays no dates cannot clear it` });
    if (journeyOf(content, cityId)?.cityTransition === "after_epilogue")
      for (const event of city.events)
        if (reachCity(content, city, start, { without: new Set([event.id]) }).clear)
          warnings.push({ kind: "battle-after-epilogue", message: `Map scene left after the epilogue: in city ${cityId}, the clear can come before ` +
            `${event.id} is played; the journey moves on after the epilogue, so that scene may never be played (let the # when: of the scene the ` +
            `epilogue follows wait for it)` });
    const laterCities = new Set(journeyOf(content, cityId)?.cities.slice(city.order + 1).map((item) => item.id) ?? []);
    for (const date of content.dates.filter((item) => item.chapterId === cityId && item.when)) {
      const later = conditionLeaves(date.when!).some((leaf) => {
        const named = "cityCompleted" in leaf ? leaf.cityCompleted
          : "datePlayed" in leaf ? content.dates.find((item) => item.id === leaf.datePlayed)?.chapterId : undefined;
        return !!named && laterCities.has(named);
      });
      if (!later && !judge(content, city, start, reach, {}, date.when!).canTrue)
        warnings.push({ kind: "never-offered", message: `Date never offered: the condition (when) of date ${date.id} can never be met, however city ${cityId} is played` });
    }
  }
  const closed = new Set(content.landmarks.filter((item) => item.observation === false).map((item) => item.id));
  for (const { landmarkId, clueIds: listed } of landmarkClues.filter((item) => closed.has(item.landmarkId))) {
    // Only the clues no way records or shows: a scene's # clue: / # on_done: clue and a reasoning quiz's case evidence do (4.3).
    const clueIds = listed.filter((id) => !findable.has(id));
    if (!clueIds.length) continue;
    const used = clueUses.filter((use) => clueIds.includes(use.clueId));
    warnings.push({ kind: "unfindable-clue", message: `Clues that can never be found: ${landmarkId} has no observation (observation: false) but lists ` +
      `${clueIds.join(", ")}, which no scene gives (# clue:, # on_done: clue) and no reasoning quiz shows as case evidence` +
      `${used.length ? `; used by ${used.map((use) => `${use.usedBy} (${use.clueId})`).join(", ")}` : ""} ` +
      `(not stopped: a question or the evidence can be answered without them)` });
  }
  return [...warnings, ...moneyWarnings(content)];
}

/**
 * The walk's money summary (3.3 探索テスト): whether the money now covers, at the cheapest, the
 * map scenes the current city's clear still needs. Undefined when it does (or cannot be told).
 */
export function moneyShortNow(content: ProgressionContent, cityId: string, now: ProgressionSnapshot): number | undefined {
  if (now.cities.has(cityId)) return undefined;
  const city = cityModel(content, cityId);
  const costOf = eventCost(content, cityId);
  const cost = (event: MainEvent) => costOf(event.id);
  const needed = requiredEvents(content, city, cost).filter((event) => !playedNow(now, event)).reduce((sum, event) => sum + cost(event), 0);
  return now.money < needed ? needed - now.money : undefined;
}
