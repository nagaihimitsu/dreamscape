import {
  conditionLeaves, leafKind, requiredLeaves, type Condition, type Leaf, type LeafKind,
} from "../src/content/condition-schemas";

// The progression check (unified event design stage 2b, 3.3 check 9 and its warnings; pure, on
// plain content and a snapshot of the records). For each city it asks whether the city finale can
// still show on the map when the player plays as well as possible: the map conditions (`when`, or
// the current rule written as the same condition) are read as "can become true" over the main
// parts that can be reached, until nothing new can be reached. Facts that never turn back
// (a played battle, a read guide, a held item that may be obtained, …) count as true once their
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
  /** The episodes: a finale has its scene (`sceneId`; docs/17 stage 2c-3a), a landmark's episode its landmark's quiz scene (2c-2). */
  episodes: readonly { id: string; kind: "episode" | "city_finale"; cityId: string; landmarkId: string | null; sceneId?: string;
    requiredEpisodeIds: readonly string[]; when?: Condition }[];
  battles: readonly { id: string; cityId?: string; landmarkId: string | null; scope?: string }[];
  /**
   * The landmarks, each with its quiz scene (`sceneId`, the landmark's `scene:`). A landmark of no episode whose scene is a map
   * event of its city is a special (a reasoning quiz B/C): the scene's `# when:` (`sceneWhen`) is its map condition.
   */
  landmarks: readonly { id: string; cityId: string; guideStoryId?: string; observation?: boolean; sceneId?: string }[];
  /** The `# when:` of the landmarks' quiz scenes, by scene ID (a special's map condition). */
  sceneWhen?: Readonly<Record<string, Condition>>;
  /**
   * The inserted scenes (the city whose `encounter`/`seen` conditions read them; their items are the scenes' sceneItems). A
   * journey's scene (journey.ink; docs/16 stage 4a-2) has no city: no city's check counts on it.
   */
  encounters: readonly { id: string; cityId?: string }[];
  items: readonly { id: string; cityId: string; carry?: "journey" }[];
  /**
   * What the scenes (stage 3 tags) do with items: the ones their `# on_done: item` gives, and the ones a choice's `# give:` /
   * `# use:` or the head's `# on_done: use` gives away or uses. A main part's scene gives only once its part comes: a battle's
   * once the battle is played (`battleId`), a guide's once it is read (`guideLandmarkId`); a city's epilogue (a clear scene) after the finale.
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
  /** What each map event's main parts pay when first finished (their `# on_done: money -X`), by event ID (the money warning, 3.3). */
  mainPayments?: Readonly<Record<string, number>>;
  /** The scenes that clear their city (`# on_done: clear`, a `# clear` choice; docs/17 stages 2b, 2c-3b: a city's epilogue). */
  clearSceneIds?: readonly string[];
  /**
   * The scenes a city's clear comes from (docs/17 stage 2c-3b): one that clears it, or one whose `# then:` (head or choice) goes on
   * to such a scene (the finale's scene to its epilogue): an inserted scene at the visits of `landmarkIds` with its `when`, or a
   * quiz scene's head (`battleId`: a landmark's or the finale's, its ID).
   */
  clearStarters?: readonly { sceneId: string; cityId: string; landmarkIds?: readonly string[]; battleId?: string; dateIds?: readonly string[]; when?: Condition;
    /**
     * Stage 4: at the city's finale (once its finale shows), at its arrival (once, as the city starts: `when` read at the start),
     * or at a moment that comes again whenever the player rests, travels or enters (`anytime`).
     */
    atFinale?: boolean; atArrival?: boolean; anytime?: boolean }[];
};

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
  battles: ReadonlySet<string>; episodes: ReadonlySet<string>; cities: ReadonlySet<string>; landmarks: ReadonlySet<string>;
  guides: ReadonlySet<string>; encounters: ReadonlySet<string>; seenEncounters: ReadonlySet<string>; dates: ReadonlySet<string>;
  items: Readonly<Record<string, string>>;
  /** The clues in 手がかり帳 (discoveredClueIds; 2026-11-18). */
  clues: ReadonlySet<string>;
  couple: boolean; romanceStage: number; cityDay: number; journeyDay?: number; money: number;
};

/**
 * A city's map events with a condition each: an episode's `when` or a special's scene's `# when:`, or the current rule written as a
 * condition. `quizId`: the finale's battle, or the landmark's quiz scene (docs/17 stage 2c-2), played once the event is.
 */
type MainEvent = { id: string; kind: "episode" | "finale" | "special"; quizId: string; landmarkId: string | null; guide: boolean; condition?: Condition };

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
const MONOTONE: readonly LeafKind[] = ["battlePlayed", "episodeCompleted", "episodesCompleted", "cityCompleted", "landmarkVisited", "guideRead",
  "sceneDone", "sceneSeen", "sceneStarted", "datePlayed", "couple", "rented", "clue"];

/** How a run of the check reads some leaves (the warnings' "what if" runs). */
type Mode = {
  /** The romance parts never become true (the romance-only warning). */
  noRomance?: boolean;
  /** The parts that may turn false for good are false (the "may never be met again" warning). */
  fragile?: boolean;
  /** These battles are never played (the battle left after the epilogue). */
  without?: ReadonlySet<string>;
  /** A play started at this city without the earlier cities' items (Debug, the walk's city starts; the item design §2.5 9). */
  noEarlierItems?: boolean;
};

/**
 * A source of an item and what it waits for: a battle or a landmark's quiz scene played (`battleId`), a guide read, a landmark visited, the finale (the epilogue,
 * a finale's or a departure's scenes), a date (the romance); none: always there (an arrival, a hotel, a trip, a catalog
 * encounter). `mainPath`: a scene a Debug or walk start at a later city plays (the arrival's, a battle, the epilogue: a city is
 * cleared by it, and left only after the clear). Guides are skipped there, so a guide's item counts as outside the main path.
 */
type ItemSource = { battleId?: string; guideLandmarkId?: string; landmarkId?: string; afterFinale?: boolean; dateId?: string; mainPath?: boolean };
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
  if (main?.battle) return (now) => now.battles.has(main.battle);
  if (main?.guide) return (now) => now.guides.has(main.guide);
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
  // A later-city start skips the guides.
  if (main) return [main.battle ? { battleId: main.battle, mainPath: true } : main.guide ? { guideLandmarkId: main.guide } : { dateId: main.date }];
  // A quiz scene (a landmark's, docs/17 stage 2c-2; the finale's, 2c-3a) comes once it is played, as a battle's did; a city's
  // epilogue (a clear scene, 2c-3b) after the finale, and a later-city start reads it (a city is left only after its clear);
  // another scene without # at: (docs/17 stage 2b): the map or a # then: <scene> starts it as the city is played.
  if (!main && !scene.at?.length) return [quizScene(content, scene.sceneId) ? { battleId: scene.sceneId, mainPath: true }
    : clearScene(content, scene.sceneId) ? { afterFinale: true, mainPath: true } : {}];
  const travel = content.travel.find((item) => item.cityId === scene.cityId);
  const landmarkOfEvent = (eventId: string) => content.episodes.find((episode) => episode.id === eventId)?.landmarkId ??
    content.landmarks.find((landmark) => landmark.sceneId === eventId)?.id ?? null;
  return (scene.at ?? []).flatMap((moment): ItemSource[] => {
    if ("visit" in moment) return [moment.visit === "any" ? {} : { landmarkId: moment.visit }];
    if ("date" in moment) return [{ dateId: moment.date }];
    if ("depart" in moment) return [{ afterFinale: true }];
    // Around another scene (docs/17 stage 2b): as it comes (the finale's or the epilogue's: the finale; a landmark's quiz scene:
    // once it is played).
    if ("scene" in moment) return [finaleScene(content, moment.scene) || clearScene(content, moment.scene) ? { afterFinale: true }
      : quizScene(content, moment.scene) ? { battleId: moment.scene } : {}];
    if ("place" in moment) {
      // A place's scene runs at its landmarks' visits, its dates and its finale (stage 4).
      const events = travel?.events.filter((event) => event.placeId === moment.place) ?? [];
      const sources = events.flatMap((event): ItemSource[] => {
        if (content.episodes.some((episode) => episode.id === event.id && episode.kind === "city_finale")) return [{ afterFinale: true }];
        if (content.dates.some((date) => date.id === event.id)) return [{ dateId: event.id }];
        const landmarkId = landmarkOfEvent(event.id);
        return landmarkId ? [{ landmarkId }] : [];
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

/** Whether a scene is a city finale's (`scene:` of its episode; docs/17 stage 2c-3a). */
const finaleScene = (content: ProgressionContent, sceneId: string) =>
  content.episodes.some((episode) => episode.kind === "city_finale" && episode.sceneId === sceneId);
/** Whether a scene is a quiz scene a main event plays: a landmark's (`scene:`; docs/17 stage 2c-2) or a city finale's (2c-3a). */
const quizScene = (content: ProgressionContent, sceneId: string) =>
  finaleScene(content, sceneId) || content.landmarks.some((landmark) => landmark.sceneId === sceneId);
const journeyOf = (content: ProgressionContent, cityId: string) => content.journeys.find((journey) => journey.cities.some((city) => city.id === cityId));
const orderOf = (content: ProgressionContent, cityId: string) => journeyOf(content, cityId)?.cities.findIndex((city) => city.id === cityId) ?? -1;
/** The other city of the city's round trip, if any. */
const roundTripPartner = (content: ProgressionContent, cityId: string) =>
  content.roundTrips?.find((trip) => trip.cityId === cityId)?.roundTripCityId ?? content.roundTrips?.find((trip) => trip.roundTripCityId === cityId)?.cityId;
/** Whether the party may have been in `cityId` before `city`: earlier in the journey's order, or the other city of its round trip. */
const cameBefore = (content: ProgressionContent, cityId: string, city: { id: string; journeyId?: string; order: number }) =>
  (journeyOf(content, cityId)?.id === city.journeyId && orderOf(content, cityId) < city.order) || roundTripPartner(content, city.id) === cityId;
const battleCityOf = (content: ProgressionContent, battleId: string) => {
  const battle = content.battles.find((item) => item.id === battleId);
  return battle?.cityId ?? content.landmarks.find((item) => item.id === battle?.landmarkId)?.cityId;
};

/** The current rule of an episode without `when`, as a condition (undefined: always shown). */
function currentRule(requiredEpisodeIds: readonly string[]): Condition | undefined {
  const parts: Condition[] = requiredEpisodeIds.map((id) => ({ episodeCompleted: id }));
  return parts.length ? { all: parts } : undefined;
}

/** A tour as the check reads it (ProgressionContent.tours): its event steps' map events, in step order. */
export function tourProgression(tour: { id: string; cityId: string; when?: Condition; offers: readonly { when?: Condition; price: number }[];
  steps: readonly ({ kind: "leg" } | { kind: "event"; eventId: string })[] }): NonNullable<ProgressionContent["tours"]>[number] {
  return { id: tour.id, cityId: tour.cityId, ...(tour.when ? { when: tour.when } : {}),
    offers: tour.offers.map((offer) => ({ price: offer.price, ...(offer.when ? { when: offer.when } : {}) })),
    eventIds: tour.steps.flatMap((step) => (step.kind === "event" ? [step.eventId] : [])) };
}

/**
 * What each main event's parts pay when first finished (ProgressionContent.mainPayments): the `# on_done: money -X` of the finale's
 * scene (docs/17 stage 2c-3a) or of the landmark's quiz scene (2c-2), and of its landmark's guide, from the scene list content:build
 * makes (by event ID: an episode's, or a special's, its scene's; events that pay nothing are left out).
 */
export function mainPaymentsOf(scenes: readonly { id: string; main?: Record<string, string>; done: { money?: number } }[],
  events: { episodes: readonly { id: string; sceneId?: string; landmarkId: string | null }[];
    landmarks: readonly { id: string; sceneId?: string }[] }): Record<string, number> {
  const spend = (scene: { done: { money?: number } }) => Math.max(0, -(scene.done.money ?? 0));
  const spendOf = (main: Record<string, string>) => scenes.filter((scene) => scene.main && JSON.stringify(scene.main) === JSON.stringify(main))
    .reduce((sum, scene) => sum + spend(scene), 0);
  const sceneSpend = (sceneId: string | undefined) => scenes.filter((scene) => scene.id === sceneId).reduce((sum, scene) => sum + spend(scene), 0);
  const landmarkScene = (landmarkId: string | null) => events.landmarks.find((landmark) => landmark.id === landmarkId)?.sceneId;
  return Object.fromEntries([
    ...events.episodes.map((episode) => [episode.id, sceneSpend(episode.sceneId ?? landmarkScene(episode.landmarkId)), episode.landmarkId] as const),
    ...events.landmarks.filter((landmark) => landmark.sceneId && !events.episodes.some((episode) => episode.landmarkId === landmark.id))
      .map((landmark) => [landmark.sceneId!, sceneSpend(landmark.sceneId), landmark.id] as const),
  ].map(([eventId, quiz, landmarkId]): [string, number] => [eventId, quiz + (landmarkId ? spendOf({ guide: landmarkId }) : 0)])
    .filter(([, money]) => money > 0));
}

/** The `# when:` of the landmarks' quiz scenes, by scene ID (ProgressionContent.sceneWhen: a special's map condition). */
export function landmarkSceneWhen(scenes: readonly { id: string; when?: Condition }[], landmarks: readonly { sceneId?: string }[]): Record<string, Condition> {
  return Object.fromEntries(scenes.flatMap((scene) => scene.when && landmarks.some((landmark) => landmark.sceneId === scene.id)
    ? [[scene.id, scene.when]] : []));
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
  const guided = (landmarkId: string | null) => !!content.landmarks.find((item) => item.id === landmarkId)?.guideStoryId;
  const mapEventIds = new Set(content.travel.find((item) => item.cityId === cityId)?.events.map((event) => event.id) ?? []);
  const events: MainEvent[] = [
    ...content.episodes.filter((episode) => episode.cityId === cityId).map((episode): MainEvent => {
      const kind = episode.kind === "city_finale" ? "finale" : "episode";
      const quizId = episode.sceneId ?? content.landmarks.find((item) => item.id === episode.landmarkId)?.sceneId ?? episode.id;
      return { id: episode.id, kind, quizId, landmarkId: episode.landmarkId, guide: guided(episode.landmarkId),
        condition: episode.when ?? currentRule(episode.requiredEpisodeIds) };
    }),
    // A special (docs/17 stage 2c-2): a landmark of no episode whose quiz scene is its own map event.
    ...content.landmarks.filter((landmark) => landmark.cityId === cityId && landmark.sceneId && mapEventIds.has(landmark.sceneId) &&
      !content.episodes.some((episode) => episode.landmarkId === landmark.id)).map((landmark): MainEvent =>
      ({ id: landmark.sceneId!, kind: "special", quizId: landmark.sceneId!, landmarkId: landmark.id, guide: guided(landmark.id),
        condition: content.sceneWhen?.[landmark.sceneId!] })),
  ];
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

/** What the run has reached in the city. */
type Reach = { battles: Set<string>; episodes: Set<string>; landmarks: Set<string>; guides: Set<string>; finale: boolean };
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
      ("datesCompleted" in leaf && leaf.datesCompleted.atLeast !== undefined)) return { ...truth, canFalse: false };
  // An ordinary date that can be started (normalDateAvailable) is gone for good once the city's dates are played.
  if (("money" in leaf && leaf.money.atLeast !== undefined) || ("item" in leaf && leaf.item.is === "held" && spentOnTheWay(content, city, leaf.item.id)) ||
      ("cityDay" in leaf && leaf.cityDay.atMost !== undefined) || ("journeyDay" in leaf && leaf.journeyDay.atMost !== undefined) ||
      ("romanceStage" in leaf && leaf.romanceStage.atMost !== undefined) || ("datesCompleted" in leaf && leaf.datesCompleted.atMost !== undefined) ||
      "normalDateAvailable" in leaf)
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

/** Whether a source comes in the reach: it needs no main part, or its battle, guide, visit or the finale is reached (a date: some day). */
const comes = (reach: Reach, source: ItemSource, mode: Mode) =>
  (!source.battleId || reach.battles.has(source.battleId)) && (!source.guideLandmarkId || reach.guides.has(source.guideLandmarkId)) &&
  (!source.landmarkId || reach.landmarks.has(source.landmarkId)) && (!source.afterFinale || reach.finale) && (!source.dateId || !mode.noRomance);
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

/** Whether a scene that a Debug or walk start at a later city plays gives it: an arrival's, a battle, the epilogue, never a guide (the item design §2.5 9). */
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
  if ("battlePlayed" in leaf) return fact(content, city, now, battleCityOf(content, leaf.battlePlayed), now.battles.has(leaf.battlePlayed), reach.battles.has(leaf.battlePlayed));
  if ("episodeCompleted" in leaf)
    return fact(content, city, now, content.episodes.find((item) => item.id === leaf.episodeCompleted)?.cityId, now.episodes.has(leaf.episodeCompleted), reach.episodes.has(leaf.episodeCompleted));
  if ("episodesCompleted" in leaf) {
    const ids = content.episodes.filter((item) => item.cityId === leaf.episodesCompleted.city).map((item) => item.id);
    const count = (set: ReadonlySet<string>) => ids.filter((id) => set.has(id) || now.episodes.has(id)).length;
    return fact(content, city, now, leaf.episodesCompleted.city, count(now.episodes) >= leaf.episodesCompleted.atLeast, count(reach.episodes) >= leaf.episodesCompleted.atLeast);
  }
  if ("cityCompleted" in leaf) return fact(content, city, now, leaf.cityCompleted, now.cities.has(leaf.cityCompleted), reach.finale);
  if ("landmarkVisited" in leaf) return fact(content, city, now, landmarkCity(leaf.landmarkVisited), now.landmarks.has(leaf.landmarkVisited), reach.landmarks.has(leaf.landmarkVisited));
  if ("guideRead" in leaf) return fact(content, city, now, landmarkCity(leaf.guideRead), now.guides.has(leaf.guideRead), reach.guides.has(leaf.guideRead));
  if ("sceneDone" in leaf || "sceneSeen" in leaf || "sceneStarted" in leaf) {
    const id = "sceneDone" in leaf ? leaf.sceneDone : "sceneSeen" in leaf ? leaf.sceneSeen : leaf.sceneStarted;
    const done = ("sceneDone" in leaf ? now.encounters : now.seenEncounters).has(id);
    // A landmark's quiz scene (docs/17 stage 2c-2) is done once its visit's quiz is reached.
    const landmark = content.landmarks.find((item) => item.sceneId === id);
    if (landmark) return fact(content, city, now, landmark.cityId, done, reach.battles.has(id));
    return fact(content, city, now, content.encounters.find((item) => item.id === id)?.cityId, done, true);
  }
  if ("datePlayed" in leaf)
    return fact(content, city, now, content.dates.find((item) => item.id === leaf.datePlayed)?.chapterId, now.dates.has(leaf.datePlayed), true);
  if ("item" in leaf) {
    const { id, is } = leaf.item;
    const status = now.items[id];
    const itemCity = content.items.find((item) => item.id === id)?.cityId;
    // Started here (a Debug or walk start), the earlier cities were played along their main path: an item only an optional
    // date, inserted scene, guide or encounter gives there has no records.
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

/** Whether the snapshot has the event's quiz played: the finale's battle, or the landmark's quiz scene done. */
const playedNow = (now: ProgressionSnapshot, event: MainEvent) => now.battles.has(event.quizId) || now.encounters.has(event.quizId);

/** Reach every main part of the city that can show on the map, until nothing new shows. */
function reachCity(content: ProgressionContent, city: City, now: ProgressionSnapshot, mode: Mode): Reach {
  const reach: Reach = { battles: new Set(), episodes: new Set(), landmarks: new Set(), guides: new Set(), finale: now.cities.has(city.id) };
  const add = (event: MainEvent) => {
    reach.battles.add(event.quizId);
    if (event.kind !== "special") reach.episodes.add(event.id);
    if (event.landmarkId) reach.landmarks.add(event.landmarkId);
    if (event.landmarkId && event.guide) reach.guides.add(event.landmarkId);
    if (event.kind === "finale") reach.finale = true;
  };
  const done = new Set<string>();
  for (let changed = true; changed;) {
    changed = false;
    for (const event of city.events) {
      if (done.has(event.id) || mode.without?.has(event.quizId)) continue;
      const played = playedNow(now, event);
      if (played || !event.condition || judge(content, city, now, reach, mode, event.condition).canTrue) {
        add(event);
        done.add(event.id);
        changed = true;
      }
    }
  }
  return reach;
}

/** The records at the start of a city in the build's check: nothing played yet, other cities unknown. */
export function startSnapshot(): ProgressionSnapshot {
  const none = new Set<string>();
  return { exact: false, battles: none, episodes: none, cities: none, landmarks: none, guides: none, encounters: none, seenEncounters: none,
    dates: none, items: {}, clues: none, couple: false, romanceStage: 1, cityDay: 1, money: 0 };
}

/** Whether the city's finale can still show on the map (or the city is cleared) from the snapshot. */
export function canStillClearCity(content: ProgressionContent, cityId: string, now: ProgressionSnapshot = startSnapshot()): boolean {
  return reachCity(content, cityModel(content, cityId), now, {}).finale;
}

/** The finale's condition, for messages. */
function finaleOf(city: City) {
  return city.events.find((event) => event.kind === "finale");
}

/** The cities with a finale (the ones the check reads). */
const finaleCities = (content: ProgressionContent) => [...new Set(content.episodes.filter((episode) => episode.kind === "city_finale").map((episode) => episode.cityId))];

/**
 * Whether one of the scenes the city's clear comes from can come in the reach (docs/17 stage 2c-3b): its battle played, its visit
 * reached, its date or a moment that comes again, with its condition true some day; at the arrival, with its condition true as
 * the city starts.
 */
function clearReachable(content: ProgressionContent, city: City, reach: Reach, mode: Mode): boolean {
  const dateWhen = (dateId: string) => content.dates.find((date) => date.id === dateId)?.when;
  const when = (condition: Condition | undefined) => !condition || judge(content, city, startSnapshot(), reach, mode, condition).canTrue;
  const nothing: Reach = { battles: new Set(), episodes: new Set(), landmarks: new Set(), guides: new Set(), finale: false };
  const atStart = (condition: Condition | undefined) => !condition || judge(content, city, startSnapshot(), nothing, mode, condition).canTrue;
  return (content.clearStarters ?? []).filter((starter) => starter.cityId === city.id).some((starter) =>
    (starter.battleId !== undefined && reach.battles.has(starter.battleId)) ||
    (!!starter.atArrival && atStart(starter.when)) ||
    ((!!starter.anytime || (!!starter.atFinale && reach.finale)) && when(starter.when)) ||
    ((starter.dateIds ?? []).some((id) => when(dateWhen(id))) && when(starter.when)) ||
    ((starter.landmarkIds ?? []).some((id) => reach.landmarks.has(id)) && when(starter.when)));
}
/** Check 9's errors: a city whose finale can never show on the map, however well the player plays; a city whose clear can never come. */
export function progressionErrors(content: ProgressionContent): string[] {
  // Every city's clear must be able to come (docs/17 stage 2c-3b: its epilogue's `# on_done: clear`): a city is left only after it
  // (2026-11-29), and the journey ends with its last city's.
  const clears = finaleCities(content).flatMap((cityId) => {
    const city = cityModel(content, cityId);
    if (clearReachable(content, city, reachCity(content, city, startSnapshot(), {}), {})) return [];
    const starters = (content.clearStarters ?? []).filter((item) => item.cityId === cityId).map((item) => item.sceneId);
    return [`No way to clear city ${cityId}: ${starters.length ? `none of the scenes its clear comes from (${starters.join(", ")}) can ever come, ` +
      "however the city is played" : "no scene clears it (write # on_done: clear in its epilogue, and # then: <the epilogue> in the finale's scene)"}; ` +
      `${journeyOf(content, cityId)?.cities.at(-1)?.id === cityId ? "the journey ends only with its last city's clear" : "the city is left only after its clear"} (A19)`];
  });
  return [...clears, ...finaleCities(content).flatMap((cityId) => {
    const city = cityModel(content, cityId);
    const reach = reachCity(content, city, startSnapshot(), {});
    if (reach.finale) return [];
    const finale = finaleOf(city)!;
    const unreached = city.events.filter((event) => event.kind !== "finale" && !reach.battles.has(event.quizId)).map((event) => event.id);
    return [`No way to clear city ${cityId}: the map condition of the finale ${finale.id} can never be met, however the city is played ` +
      `(quizzes that can be played: ${reach.battles.size}${unreached.length ? `; never shown on the map: ${unreached.join(", ")}` : ""}). ` +
      `Change its when in progression/journey.json (a part without not that names a romance value counts as met some day)`];
  })];
}

export type ProgressionWarning = {
  kind: "never-met-again" | "romance-only-city" | "unfindable-clue" | "battle-after-epilogue" | "never-offered" | "money-shortfall"
    | "clear-unreachable" | "earlier-item-start";
  message: string;
};

/** The main parts (and their cost) the finale needs at the least: its condition's required leaves, followed through the events they name. */
function requiredEvents(content: ProgressionContent, city: City, cost: (event: MainEvent) => number): MainEvent[] {
  const finale = finaleOf(city);
  if (!finale) return [];
  const needed = new Map<string, MainEvent>([[finale.id, finale]]);
  const queue = [finale];
  while (queue.length) {
    const event = queue.pop()!;
    for (const leaf of event.condition ? requiredLeaves(event.condition) : []) {
      const named = city.events.filter((item) =>
        ("battlePlayed" in leaf && item.quizId === leaf.battlePlayed) || ("sceneDone" in leaf && item.quizId === leaf.sceneDone) ||
        ("episodeCompleted" in leaf && item.id === leaf.episodeCompleted) ||
        ("landmarkVisited" in leaf && item.landmarkId === leaf.landmarkVisited) || ("guideRead" in leaf && item.landmarkId === leaf.guideRead));
      for (const item of named.slice(0, 1))
        if (!needed.has(item.id)) {
          needed.set(item.id, item);
          queue.push(item);
        }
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
 * The money a city's finale needs at the least (3.3): the main parts it requires (its condition's required leaves, followed through
 * the events they name), each at its eventCost. The money warning and the journeys' budget tests read it.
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
      if (!finaleCities(content).includes(cityId)) continue;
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
          `(fares, admissions, a tour's cheapest offer, the main parts' payments and the fare back; lodging not counted), leaves ${money - optional}, ` +
          `and the main parts the finale needs (${required.map((event) => event.id).join(", ")}) cost at least ${needed}: ${-left} short` +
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
  for (const cityId of finaleCities(content)) {
    const city = cityModel(content, cityId);
    const start = startSnapshot();
    const reach = reachCity(content, city, start, {});
    if (!reach.finale) continue; // An error of progressionErrors.
    const finale = finaleOf(city)!;
    if (!reachCity(content, city, start, { fragile: true }).finale)
      warnings.push({ kind: "never-met-again", message: `Finale condition may never be met again: city ${cityId}'s finale ${finale.id} (or a main part it needs) ` +
        `shows on the map only while a part holds that can turn false for good (money spent, an item given or used — an item carried ` +
        `through the journey also by a choice in an earlier city —, a battle played or a date or the couple under not, a day limit), and no other way is left` });
    if (!reachCity(content, city, start, { noEarlierItems: true }).finale) {
      const leaves = city.events.flatMap((event) => (event.condition ? conditionLeaves(event.condition) : []));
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
      warnings.push({ kind: "earlier-item-start", message: `City ${cityId} needs ${what} from an earlier city that only an optional date, inserted scene, ` +
        `guide or encounter there gives: its finale ${finale.id} (or a main part it needs) shows on the map only with ` +
        `${[...items, ...clues].join(", ")}; a play started at ${cityId} (Debug, the exploration walk's start of a later city) has played the earlier cities along their ` +
        `main path only (arrival, battles, finale, epilogue; guides skipped), so it may lack ` +
        `${clues.length && !items.length ? "the clue" : "the item"} and then cannot clear ${cityId} (normal play starts at the first city; not stopped)` });
    }
    if (!reachCity(content, city, start, { noRomance: true }).finale)
      warnings.push({ kind: "romance-only-city", message: `City ${cityId} can be cleared only through the romance: without the romance values ` +
        `(the couple, dates, the stage, the relationship values) its finale ${finale.id} never shows on the map, so a player who plays no dates cannot clear it` });
    if (journeyOf(content, cityId)?.cityTransition === "after_epilogue")
      for (const event of city.events.filter((item) => item.kind !== "finale"))
        if (reachCity(content, city, start, { without: new Set([event.quizId]) }).finale)
          warnings.push({ kind: "battle-after-epilogue", message: `Quiz left after the epilogue: in city ${cityId}, the finale can show on the map before ` +
            `${event.quizId} is played; the journey moves on after the epilogue, so that quiz may never be played (keep the finale's condition, ` +
            `or let a scene's # then: <the epilogue's scene> choose when the epilogue starts)` });
    const laterCities = new Set(journeyOf(content, cityId)?.cities.slice(city.order + 1).map((item) => item.id) ?? []);
    for (const date of content.dates.filter((item) => item.chapterId === cityId && item.when)) {
      const later = conditionLeaves(date.when!).some((leaf) => {
        const named = "battlePlayed" in leaf ? battleCityOf(content, leaf.battlePlayed) : "cityCompleted" in leaf ? leaf.cityCompleted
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
  // The clear (docs/17 stage 2c-3b): a city whose clear can never come is stopped above (progressionErrors); a city may lose it in
  // some plays (fragile parts).
  for (const cityId of finaleCities(content)) {
    const city = cityModel(content, cityId);
    const start = startSnapshot();
    if (clearReachable(content, city, reachCity(content, city, start, {}), {}) && !clearReachable(content, city, reachCity(content, city, start, { fragile: true }), { fragile: true }))
      warnings.push({ kind: "clear-unreachable", message: `The clear of city ${cityId} may become impossible in some plays: the scenes it comes from ` +
        `come only while a part holds that can turn false for good (money spent, an item given or used, a battle played, a day limit)` });
  }
  return [...warnings, ...moneyWarnings(content)];
}

/**
 * The walk's money summary (3.3 探索テスト): whether the money now covers, at the cheapest, the
 * main parts the current city's finale still needs. Undefined when it does (or cannot be told).
 */
export function moneyShortNow(content: ProgressionContent, cityId: string, now: ProgressionSnapshot): number | undefined {
  if (now.cities.has(cityId)) return undefined;
  const city = cityModel(content, cityId);
  const costOf = eventCost(content, cityId);
  const cost = (event: MainEvent) => costOf(event.id);
  const needed = requiredEvents(content, city, cost).filter((event) => !playedNow(now, event)).reduce((sum, event) => sum + cost(event), 0);
  return now.money < needed ? needed - now.money : undefined;
}
