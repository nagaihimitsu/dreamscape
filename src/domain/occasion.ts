import { t } from "../i18n";
import { battles, dates, episodes, getCityContent, getCityShop, getTour, landmarks } from "../content";
import { landmarkParts } from "../content/tourism-schemas";
import { decidesConfession } from "../content/schemas";
import { secureRomanceRoll } from "../random/romance-source";
import { momentBattleAvailability, startVisitBattle } from "./battle";
import { battlePlayed, meets } from "./conditions";
import { deliverSns } from "./sns";
import { beginMomentScene, momentSceneAvailability, nextObservationScene, sceneSchedule, visitedLandmarkOfEvent } from "./scene";
import { beginCityEpilogue, canStartAuthoredEpilogue, epilogueOpening } from "./epilogue";
import { canDepart, departToNextCity, leaveForNextCity, registerMomentOpeners } from "./city-travel";
import { startDate, type Availability } from "./game";
import { eventCity, eventPlace, momentHasScenes, momentSchedule, tourMoment, tripMoment, type Moment, type MomentSchedule } from "./moments";
import { DAY_START, getGameWeekday, moveToPlace, planTravelEvent } from "./travel";
import { isSceneOpen, type GameState } from "./game-state-schema";
import { leftCityIds } from "./round-trip";
import type { Occasion, OccasionPart, OccasionThen, OccasionTour, OccasionTrip } from "./occasion-state";
import { mainPartPayments, mainScene, runningMainPayment, tourKeepBack, type Payment } from "./reservations";
import { beginLandmarkGuide, beginLandmarkObservation } from "./tourism";
import { sceneById, sceneWithoutMoment } from "./scene-effects";
import { cheapestOnTimeFare, compareRouteCost, findTravelHomeRoutes } from "./travel-routes";
import { getUsableRoutes } from "./transport";
import { getTravelEventDefinition, getTravelHomeRoutes, isCompletedTravelEvent, isTravelEventVisible, reasonJa } from "./travel-game";
import { momentQuizBattle, type AfterPart, type SceneEntry, type SceneMain, type SceneThen } from "../content/scene-schemas";
import { WALK_MODE_ID } from "../content/transport";
import { sceneRunsIn } from "../content/journeys";
import { registerOccasionHooks } from "./occasion-hooks";

/**
 * The moments of the unified event design (stage 3b, 4.1–4.3): every visit, city finale and date
 * the map opens runs through one record (state.occasion) and one step function. Opening decides
 * the main group and its order once (the landmark's `order`; the guide only on a first visit; the
 * visit is recorded right away); advancing starts the next thing in the order — the inserted
 * scenes before the main group (negative priorities), each main part with its `after <part>`
 * scenes, the observation as the place `after observe` scenes return to, the positive
 * priorities — and closes the occasion (the time window settles) when nothing is left. A scene's
 * `# then:` ends the occasion right after the scene: the move (or the epilogue) opens next.
 *
 * Stage 4 adds the other moments of 2.3, each opened only when a scene runs there (otherwise the
 * game goes on as before): the date's and the finale's scenes around their main part (`after date`,
 * `after battle`; `place <place>` matches them too), a trip's scenes at the place it leaves (the
 * "move" part applies the move afterwards) and the ticket counter's before the entry, the hotel's
 * before and after the night (the "sleep" part; the party is at the hotel at its arrival time first,
 * decision 44), the city's epilogue, its departure (then the next city's arrival) and an arrival
 * (its scenes before the city-name logo, the logo, then its scenes after it in number order: docs/17 1-3).
 * Tour stages 2b and 3 add a running tour's steps: a leg's own moment (its scenes before the move in number order — its
 * narration, the in-car talk —, its move, its scenes after it), and an event step's scenes around its visit.
 * Pure: the random source is passed in.
 */

/** Whether one of the scene fields is open (the occasion itself waits for them). */
const sceneRunning = (state: Readonly<GameState>) =>
  !!(state.activeDate || state.activeBattle || state.activeTourism || state.activeScene || state.activeEpilogue);

const withOccasion = (state: GameState, occasion: Occasion | null): GameState => ({ ...state, occasion });

/** The landmark whose visit a map event opens, the date it is or a battle (a finale or a battle without a landmark), or a scene. */
function occasionOf(state: Readonly<GameState>, eventId: string): Occasion | undefined {
  const base = { eventId, ran: [], at: null, started: [] };
  // A scene without # at: (docs/17 stage 2b): the map event of its ID opens it, with its # at: scene scenes around it.
  if (sceneWithoutMoment(eventId)) return { ...base, kind: "scene", cityId: state.currentCityId, sceneId: eventId, landmarkId: null, parts: ["scene"] };
  const date = dates.find((item) => item.id === eventId);
  // A confession or her answer may begin the relationship: 「交際開始」 follows it when it does (3.9 (c)).
  if (date) return { ...base, kind: "date", landmarkId: null, parts: decidesConfession(date) ? ["date", "ending"] : ["date"] };
  const landmarkId = visitedLandmarkOfEvent(eventId);
  if (landmarkId) return visitOccasion(state, landmarkId, eventId);
  const battleId = episodes.find((item) => item.id === eventId)?.battleId ?? battles.find((item) => item.id === eventId)?.id;
  return battleId ? { ...base, kind: "battle", landmarkId: null, parts: ["battle"] } : undefined;
}

/**
 * A landmark's visit: its main group in its order (the guide on a first visit only; the battle when
 * a map event opened it; a special battle's revisit observes only when an `after observe` scene waits).
 * A running tour's event step opens it with that step (tour stage 3: the step's scenes run around the visit).
 */
function visitOccasion(state: Readonly<GameState>, landmarkId: string, eventId: string | null): Occasion | undefined {
  const landmark = landmarks.find((item) => item.id === landmarkId);
  if (!landmark) return undefined;
  const first = !state.visitedLandmarkIds.includes(landmarkId);
  const special = eventId !== null && !episodes.some((item) => item.id === eventId);
  const parts = eventId === null ? [] : landmarkParts(landmark).filter((part) => part !== "guide" || first);
  const tour = eventId === null ? undefined : runningTourStep(state, eventId);
  return { kind: "visit", eventId, landmarkId, parts, ran: [], at: null, started: [], ...(tour ? { tour } : {}),
    ...(special && battlePlayed(state, landmark.battleId) ? { observeIfWaiting: true as const } : {}) };
}

/**
 * The running tour's step as an occasion names it (tour stages 2b, 3): its leg (no `eventId`), or the event step that opens the
 * visit of `eventId`; undefined when the tour is not at such a step.
 */
function runningTourStep(state: Readonly<GameState>, eventId?: string): OccasionTour | undefined {
  const record = state.tour;
  const step = record?.status === "running" ? getTour(record.tourId)?.steps[record.step] : undefined;
  if (!record || !step) return undefined;
  const fits = eventId === undefined ? step.kind === "leg" : step.kind === "event" && step.eventId === eventId;
  return fits ? { id: record.tourId, step: step.id } : undefined;
}

/** Record the visit (any order, 3.9 (b)): after the group was decided, so the guide's first-visit rule read the record before it. */
const recordVisit = (state: GameState, landmarkId: string | null): GameState => !landmarkId || state.visitedLandmarkIds.includes(landmarkId)
  ? state : { ...state, visitedLandmarkIds: [...state.visitedLandmarkIds, landmarkId] };

/**
 * The trip and ticket steps before a map event's moment (stage 4): the trip's scenes run at the place it
 * leaves when any runs at that trip (the move waits for them), the ticket counter's when the event charges
 * admission and any runs there. Otherwise none: the caller has moved already, as before.
 */
export type OccasionPrefix = { trip?: OccasionTrip; ticket?: string };
export function eventPrefix(state: Readonly<GameState>, eventId: string, trip: OccasionTrip | undefined): OccasionPrefix {
  const event = getCityContent(state.currentCityId).travel.events.find((item) => item.id === eventId);
  const tripRuns = !!trip && trip.from !== trip.to && momentHasScenes(tripMoment(state.currentCityId, trip.modeId, trip.from, trip.to));
  const ticketRuns = !!event && (event.admissionCost ?? 0) > 0 && momentHasScenes({ kind: "ticket", cityId: state.currentCityId, placeId: event.placeId });
  return { ...(tripRuns ? { trip } : {}), ...(ticketRuns && event ? { ticket: event.placeId } : {}) };
}
/** An occasion with its prefix: the "move" and "ticket" parts before its own. */
const withPrefix = (occasion: Occasion, prefix: OccasionPrefix): Occasion => ({ ...occasion,
  ...(prefix.trip ? { trip: prefix.trip } : {}), ...(prefix.ticket ? { ticket: prefix.ticket } : {}),
  parts: [...(prefix.trip ? ["move" as const] : []), ...(prefix.ticket ? ["ticket" as const] : []), ...occasion.parts] });

/**
 * Open the occasion of a map event (4.2) after its departure was paid (beginTravelEvent), and run it
 * to its first stop. Returns the state unchanged when nothing could start (the caller then refuses
 * the departure as before). `prefix` (stage 4): a trip still to make (the state has not moved yet) and
 * the ticket counter.
 */
export function openEventOccasion(state: GameState, eventId: string, nextRoll: () => number = secureRomanceRoll, prefix: OccasionPrefix = {}): GameState {
  if (sceneRunning(state) || state.occasion) return state;
  const own = occasionOf(state, eventId);
  if (!own) return state;
  const occasion = withPrefix(own, prefix);
  // The visit is recorded as it opens (3.9 (b)), or on arriving when the trip's move waits.
  const opened = advanceOccasion(prefix.trip ? withOccasion(state, occasion) : recordVisit(withOccasion(state, occasion), occasion.landmarkId), nextRoll);
  // Nothing of the occasion started (its main part refused): no departure.
  return opened.occasion?.ran.some((part) => part !== "move" && part !== "ticket") || opened.occasion?.started.length || sceneRunning(opened) ? opened : state;
}

/** The sequence of an occasion (4.3): negative scenes, each main part with its `after <part>` scenes (not observe's), positive scenes. */
export type OccasionStep = { scene: string; after?: OccasionPart } | { part: OccasionPart };
type Step = OccasionStep;
/** The occasion's steps in order (also read by Debug's candidate table, src/dev/occasion-candidates.ts). */
export const occasionSteps = (occasion: Occasion): OccasionStep[] => sequence(occasion);
function sequence(occasion: Occasion): Step[] {
  const schedule = ownSchedule(occasion);
  const prefix: Step[] = [];
  const city = occasionCity(occasion);
  if (occasion.parts.includes("move") && occasion.trip && city)
    // (A rest at the hotel itself makes no trip: its move part only reads the time.)
    prefix.push(...(occasion.trip.from === occasion.trip.to ? [] : momentSchedule(tripMoment(city, occasion.trip.modeId, occasion.trip.from, occasion.trip.to)).before.map((scene) => ({ scene }))),
      { part: "move" });
  if (occasion.parts.includes("ticket") && occasion.ticket && city)
    prefix.push(...momentSchedule({ kind: "ticket", cityId: city, placeId: occasion.ticket }).before.map((scene) => ({ scene })), { part: "ticket" });
  return [
    ...prefix,
    ...schedule.before.map((scene) => ({ scene })),
    ...occasion.parts.filter((part) => part !== "move" && part !== "ticket").flatMap((part): Step[] => [{ part },
      ...(part === "observe" ? [] : (schedule.afterPart[part as AfterPart] ?? []).map((scene) => ({ scene, after: part })))]),
    ...schedule.after.map((scene) => ({ scene })),
  ];
}

/** The city of an occasion (its moments' scenes are of that city). */
function occasionCity(occasion: Occasion): string | undefined {
  return occasion.cityId ?? landmarks.find((item) => item.id === occasion.landmarkId)?.cityId ?? eventCity(occasion.eventId) ??
    battles.find((item) => item.id === occasion.eventId)?.cityId ?? undefined;
}

/** The moment of an occasion other than a visit (stage 4), for its scenes. */
export function occasionMoment(occasion: Occasion): Moment | undefined {
  const city = occasionCity(occasion);
  if (!city) return undefined;
  switch (occasion.kind) {
    case "visit": return undefined;
    case "date": return occasion.eventId ? { kind: "date", dateId: occasion.eventId, placeId: eventPlace(city, occasion.eventId) } : undefined;
    case "battle": return { kind: "finale", cityId: city, placeId: eventPlace(city, occasion.eventId) };
    case "hotel": return { kind: "hotel", cityId: city, placeId: getCityContent(city).travelSettings.hotelPlaceId };
    case "epilogue": case "depart": case "arrive": return { kind: occasion.kind, cityId: city };
    case "tour": return occasion.tour ? tourMoment(occasion.tour) : undefined;
    case "shop": return occasion.shop ? { kind: "shop", shopId: occasion.shop } : undefined;
    case "scene": return occasion.sceneId ? { kind: "scene", sceneId: occasion.sceneId, ...(occasion.eventId ? { placeId: eventPlace(city, occasion.eventId) } : {}) } : undefined;
  }
}

/** The scenes of the occasion's own moment: a visit's (encounter.ts places today's catalogs too), or a stage-4 moment's. */
function ownSchedule(occasion: Occasion): MomentSchedule {
  if (occasion.kind === "visit") {
    if (!occasion.landmarkId) return { before: [], after: [], afterPart: {} };
    const visit = sceneSchedule(occasion.landmarkId);
    // A tour's event step (tour stage 3): its own scenes run around the visit's (before its negative ones, after its positive ones).
    const tour = occasion.tour ? momentSchedule(tourMoment(occasion.tour)) : { before: [], after: [] };
    return { before: [...tour.before, ...visit.before], after: [...visit.after, ...tour.after], afterPart: visit.afterPart };
  }
  // A finale or a battle without a landmark: a special battle's (no city finale) has no moment of its own.
  if (occasion.kind === "battle" && !episodes.some((item) => item.id === occasion.eventId && item.kind === "city_finale")) return { before: [], after: [], afterPart: {} };
  const moment = occasionMoment(occasion);
  return moment ? momentSchedule(moment) : { before: [], after: [], afterPart: {} };
}
const keyOf = (step: Step) => ("scene" in step ? step.scene : `main:${step.part}`);
function nextIndex(steps: readonly Step[], at: string | null, ran: readonly OccasionPart[]): number {
  if (at === null) return 0;
  const key = at === "left:observe" ? "main:observe" : at;
  // A scene listed at two moments of the occasion (a trip's and the visit's): it ran at its first slot after the furthest main part that ran.
  const furthest = steps.reduce((last, step, index) => ("part" in step && ran.includes(step.part) ? index : last), -1);
  const slot = steps.findIndex((step, index) => keyOf(step) === key && ("part" in step || index > furthest));
  const index = slot < 0 ? steps.findIndex((step) => keyOf(step) === key) : slot;
  return index < 0 ? steps.length : index + 1;
}

/** The main scene (its tags) of a part of the occasion, for its head `# then:`. */
function partScene(occasion: Occasion, part: OccasionPart): SceneEntry | undefined {
  const landmark = landmarks.find((item) => item.id === occasion.landmarkId);
  const main: SceneMain | undefined = part === "guide" && landmark ? { guide: landmark.id }
    : part === "battle" ? { battle: landmark?.battleId ?? episodes.find((item) => item.id === occasion.eventId)?.battleId ?? occasion.eventId ?? "" }
      : part === "date" && occasion.eventId ? { date: occasion.eventId }
        : part === "epilogue" && occasion.cityId ? { epilogue: occasion.cityId } : undefined;
  return main && mainScene(main);
}

/** The battle of a moment quiz (時点のクイズ: a battle knot's `# at:`; 2026-11-18) the step's scene plays, if it is one. */
const momentQuizOf = (sceneId: string): string | undefined => {
  const scene = sceneById(sceneId);
  return scene && momentQuizBattle(scene);
};

/**
 * Why a scene step of the occasion can or cannot start now (Debug's candidate table reads the reason). A moment quiz: its `# when:`
 * (read now, as its turn comes), its `# repeat:` (once: not after it was played), then whether the battle can start (its city, no
 * other scene open; momentBattleAvailability). An inserted scene: its entry rules (encounter.ts momentSceneAvailability).
 */
export function momentStepAvailability(state: GameState, sceneId: string): Availability {
  const scene = sceneById(sceneId);
  const battleId = scene && momentQuizBattle(scene);
  if (!scene || !battleId) return momentSceneAvailability(state, sceneId);
  if (!meets(state, scene.when)) return { available: false, reason: t("時点の条件を満たしていません。") };
  if (scene.repeat === "once" && battlePlayed(state, battleId)) return { available: false, reason: t("もう遊んだクイズです。") };
  return momentBattleAvailability(state, battleId);
}
/** A scene step of the occasion can start now. */
export const momentStepEligible = (state: GameState, sceneId: string): boolean => momentStepAvailability(state, sceneId).available;

/** Start a main part; undefined when it does not start (the next step is tried). */
function startPart(state: GameState, part: OccasionPart, nextRoll: () => number): GameState | undefined {
  const occasion = state.occasion!;
  const landmark = landmarks.find((item) => item.id === occasion.landmarkId);
  let started: GameState | undefined;
  if (part === "guide" && landmark) started = beginLandmarkGuide(state, landmark.id);
  else if (part === "observe" && landmark) {
    if (occasion.observeIfWaiting && !nextObservationScene(state)) return undefined;
    started = beginLandmarkObservation(state, landmark.id);
  } else if (part === "battle") {
    const battleId = landmark?.battleId ?? episodes.find((item) => item.id === occasion.eventId)?.battleId ?? occasion.eventId;
    if (battleId) started = startVisitBattle(state, battleId, true);
  } else if (part === "date" && occasion.eventId) started = startDate(state, occasion.eventId, nextRoll, true);
  // A scene without # at: (docs/17 stage 2b): its head # then: is decided as it starts (beginMomentScene).
  else if (part === "scene" && occasion.sceneId) return beginMomentScene(state, occasion.sceneId);
  else if (part === "ending") {
    // 「交際開始」 (3.9 (c)): only when the confession of this date succeeded.
    return state.confessionStatus === "accepted" ? { ...state, occasion: { ...occasion, romanceEnding: true } } : undefined;
  }
  // Stage 4: the steps that change the state and go on (no stop): the trip's move, the ticket counter's entry
  // (admission was paid on departing), the night, the departure (then the next city's arrival opens).
  else if (part === "move") return applyTrip(state);
  else if (part === "ticket") return state;
  // Tour stages 2b, 3: a leg's move (its scenes before it, the narration and the in-car talk among them, run first).
  else if (part === "leg_move") return moveTourLeg(state);
  else if (part === "sleep") return sleep(state);
  else if (part === "depart") return openArrival(leaveForNextCity({ ...state, occasion: null }));
  else if (part === "epilogue" && occasion.cityId) started = beginCityEpilogue(state, occasion.cityId);
  // An arrival's city-name logo (docs/17 1-3): shown over the scene that follows, in a city reached for the first time.
  else if (part === "logo") return firstArrival(state) ? withOccasion(state, { ...occasion, logo: true }) : state;
  if (!started || started === state) return undefined;
  const scene = partScene(occasion, part);
  return scene?.then ? commitThen(started, scene.then, scene.id) : started;
}

/**
 * Run the occasion to its next stop (4.1): a scene's line, choice or quiz, the observation, a
 * result screen, the 「交際開始」 screen, or free time. A stopped state is returned unchanged, so
 * this is safe to call after any action (and on a loaded state).
 */
export function advanceOccasion(state: GameState, nextRoll: () => number = secureRomanceRoll): GameState {
  let current = state;
  for (let guard = 0; guard < 200; guard++) {
    const next = stepOccasion(current, nextRoll);
    if (next === current) return current;
    current = next;
  }
  throw new Error("時点が終わりません。");
}

function stepOccasion(state: GameState, nextRoll: () => number): GameState {
  const occasion = state.occasion;
  if (!occasion || sceneRunning(state) || occasion.romanceEnding) return state;
  if (occasion.then) {
    // A then: of the confession date itself goes on after its 「交際開始」 screen (2.3, 3.9 (c)): the screen is the date's result.
    if (occasion.at === "main:date" && occasion.parts.includes("ending") && !occasion.ran.includes("ending") && state.confessionStatus === "accepted")
      return withOccasion(state, { ...occasion, at: "main:ending", ran: [...occasion.ran, "ending"], romanceEnding: true });
    return runThen(state, nextRoll);
  }
  // The observation is where `after observe` scenes return to: the next waiting one, else the observation again.
  if (occasion.at === "main:observe" && occasion.landmarkId) {
    const waiting = nextObservationScene(state);
    if (waiting) return beginMomentScene(withOccasion(state, { ...occasion, started: [...occasion.started, waiting] }), waiting);
    return beginLandmarkObservation(state, occasion.landmarkId);
  }
  const steps = sequence(occasion);
  for (let index = nextIndex(steps, occasion.at, occasion.ran); index < steps.length; index++) {
    const step = steps[index];
    if ("scene" in step) {
      if ((step.after && !occasion.ran.includes(step.after)) || occasion.started.includes(step.scene) || !momentStepEligible(state, step.scene)) continue;
      const moved = withOccasion(state, { ...occasion, at: step.scene, started: [...occasion.started, step.scene] });
      // A moment quiz (時点のクイズ, 2026-11-18) runs as the turn's battle: its result screen's exit goes on with the next step.
      const quiz = momentQuizOf(step.scene);
      if (!quiz) return beginMomentScene(moved, step.scene);
      // An arrival's city-name logo shows over a scene only (docs/17 1-3): a quiz that follows it passes it over.
      const { logo: _logo, ...unmarked } = moved.occasion!;
      const started = startVisitBattle(withOccasion(moved, unmarked), quiz, true);
      // Not started (it cannot start now): the next step is tried, and the scene is not recorded as started.
      if (!started.activeBattle) continue;
      return started;
    }
    // Each main part runs once (a scene listed at two moments of the occasion resumes the walk after its first slot).
    if (occasion.ran.includes(step.part)) continue;
    const started = startPart(withOccasion(state, { ...occasion, at: `main:${step.part}`, ran: [...occasion.ran, step.part] }), step.part, nextRoll);
    if (started) return started;
  }
  // The finale result's 「エピローグへ」: the epilogue follows its moment's end.
  return occasion.onClose === "epilogue" ? openEpilogue(closeOccasion(state), false, nextRoll) : closeOccasion(state);
}

/** The trip's move (stage 4): the place, the arrival time and a ride (a rest's walk home counts none, as before); the visit is recorded on arriving. */
function applyTrip(state: GameState): GameState {
  const occasion = state.occasion!;
  const trip = occasion.trip;
  if (!trip) return state;
  const moved = trip.to !== trip.from;
  const ride = moved && trip.modeId !== WALK_MODE_ID && occasion.kind !== "hotel";
  const next: GameState = { ...state, travel: { ...state.travel, ...moveToPlace(state.travel, trip.to), minute: trip.arrivalMinute,
    rideCounts: ride ? { ...state.travel.rideCounts, [trip.modeId]: (state.travel.rideCounts[trip.modeId] ?? 0) + 1 } : state.travel.rideCounts },
    occasion: { ...occasion, ...(moved ? { moved: trip.modeId } : {}) } };
  // (A visit without its main part, a then: move's empty visit, is not recorded: the first real visit keeps its guide, 3.9 (b).)
  return recordVisit(next, occasion.kind === "visit" && occasion.eventId !== null ? occasion.landmarkId : null);
}

/** A tour leg's move (tour stage 2b): the party at the leg's place, its minutes passed; no fare and no ride, as a leg without scenes moves (tour.ts). */
function moveTourLeg(state: GameState): GameState {
  const tour = state.occasion!.tour;
  const leg = tour && getTour(tour.id)?.steps.find((step) => step.id === tour.step);
  if (leg?.kind !== "leg") return state;
  return { ...state, travel: { ...state.travel, ...moveToPlace(state.travel, leg.toPlaceId), minute: state.travel.minute + leg.minutes } };
}

/** The night (the hotel's main part): the next day's morning (decision 44: night until waking), its route and headlines still empty. */
function sleep(night: GameState): GameState {
  // The night's SNS (src/domain/sns.ts): what the hotel's scenes made arrive tonight.
  const state = deliverSns(night);
  const calendar = state.travel.calendar;
  return { ...state, travel: { ...state.travel, day: state.travel.day + 1, minute: DAY_START, todayPlaceIds: [],
    ...(calendar ? { calendar: { ...calendar, journeyDay: calendar.journeyDay + 1 } } : {}) } };
}

/** Close the occasion: the trip's time window settles here (4.2), at the end of the connected occasion. */
export function closeOccasion(state: GameState): GameState {
  const trip = state.travel.activeEvent;
  return { ...state, occasion: null, travel: trip ? { ...state.travel, minute: trip.endMinute, activeEvent: null } : state.travel };
}

/** Leave the observation for good (its 「進む」 with no `after observe` scene waiting): the next part follows. */
export function leaveObservation(state: GameState, nextRoll: () => number = secureRomanceRoll): GameState {
  const occasion = state.occasion;
  if (!occasion || occasion.at !== "main:observe" || state.activeTourism?.phase !== "exploring" || state.activeBattle) return state;
  return advanceOccasion({ ...state, revision: state.revision + 1, activeTourism: null, occasion: { ...occasion, at: "left:observe" } }, nextRoll);
}

/** The 「交際開始」 screen's 「街歩きへ」 (an action now; the occasion goes on, 3.9 (c)). */
export function closeRomanceEnding(state: GameState, expectedRevision: number, nextRoll: () => number = secureRomanceRoll): GameState {
  const occasion = state.occasion;
  if (state.revision !== expectedRevision || !occasion?.romanceEnding) return state;
  const { romanceEnding: _shown, ...rest } = occasion;
  return advanceOccasion({ ...state, revision: state.revision + 1, occasion: rest }, nextRoll);
}

// ── # then: (2.3, 4.4) ──────────────────────────────────────────────────────────────────────────

/** Why a then: cannot be paid (the choice greys out, the inserted scene does not show, a main head does not move). */
export type ThenPlan = { ok: true; plan: OccasionThen; cost: number } | { ok: "still" } | { ok: false; reason: string };

/** A map event at a place whose main part shows there now (its visit opens with it), if any. */
function mainEventAt(state: Readonly<GameState>, placeId: string) {
  return getCityContent(state.currentCityId).travel.events.find((event) => event.placeId === placeId && visitedLandmarkOfEvent(event.id) &&
    event.contentStatus !== "pending_content" && isTravelEventVisible(state as GameState, event) && !isCompletedTravelEvent(state as GameState, event.id));
}
/** The landmark visited at a place (a then: move's visit), if any. */
function landmarkAt(state: Readonly<GameState>, placeId: string): string | undefined {
  return getCityContent(state.currentCityId).travel.events.filter((event) => event.placeId === placeId)
    .map((event) => visitedLandmarkOfEvent(event.id)).find((id) => !!id);
}

/**
 * The fare home a then: epilogue keeps back: a trip whose move has not run is dropped (4.1), so the party stays where it
 * is; the cheapest way home from there that arrives in time, at the minute the occasion settles ("none": no way home from
 * there; "late": none arrives in time).
 */
function epilogueReturnFare(state: Readonly<GameState>): number | "none" | "late" {
  const occasion = state.occasion;
  if (!occasion?.trip || occasion.ran.includes("move")) return state.travel.returnReserve;
  const homes = findTravelHomeRoutes(getUsableRoutes(state as GameState), state.travel.currentPlaceId, state.travel.hotelPlaceId);
  if (!homes.length) return "none";
  return cheapestOnTimeFare(homes, state.travel.activeEvent?.endMinute ?? state.travel.minute) ?? "late";
}

/**
 * The time of a `# then: move` (4.2: the same commitment as a map departure): it leaves as this occasion settles. A main part there
 * opens when it passes the map's check (planTravelEvent: arrival before the day's end, the place's and the event's windows, closed
 * weekdays, the way home within the day; the event's time as the map reads it, a retry's included); when it cannot open now, the
 * visit opens without it (`dropped`: an empty visit, decision 20; the then: still moves, 2.3). Either way the party must find a
 * way home in time from there: the fare kept back is the cheapest one, as the save checks it.
 */
function moveTiming(state: Readonly<GameState>, to: string, route: { mode: string; cost: number; minutes: number }, eventId: string | null):
  { arrival: number; end?: number; fare: number; dropped?: true } | { reason: string } {
  const start = state.travel.activeEvent?.endMinute ?? state.travel.minute;
  const arrival = start + route.minutes;
  const homes = getTravelHomeRoutes(state as GameState, to).sort(compareRouteCost);
  if (!homes.length) return { reason: t("移動・入場や帰りのための旅行予算が足りません。") };
  const event = eventId === null ? undefined : getTravelEventDefinition(state as GameState, eventId);
  const place = getCityContent(state.currentCityId).travel.places.find((item) => item.id === to);
  if (event && place) {
    // (Money is checked by planThen; only the time and the windows are read here.)
    const snapshot = { ...state.travel, minute: start, weekday: getGameWeekday(state.travel.calendar), travelBudget: Number.MAX_SAFE_INTEGER };
    const outbound = { fromPlaceId: state.travel.currentPlaceId, toPlaceId: to, mode: route.mode, cost: route.cost, minutes: route.minutes };
    const fit = homes.map((home) => planTravelEvent(snapshot, event, outbound, home, place)).find((plan) => plan.ok);
    if (fit?.ok) return { arrival, end: fit.endMinute, fare: cheapestOnTimeFare(homes, fit.endMinute) ?? homes[0].cost };
  }
  const fare = arrival > 24 * 60 + 9 * 60 ? undefined : cheapestOnTimeFare(homes, arrival);
  return fare === undefined ? { reason: reasonJa.time } : { arrival, fare, ...(event ? { dropped: true as const } : {}) };
}

/**
 * What a decided `# then:` keeps back until it runs (2.3, 4.4): the fare home from where it leaves the party (as runThen keeps it
 * back), and what it pays there: the main parts of the visit a then: move opens (its fare and admission were paid as it was
 * decided), or the epilogue's first payment. The scene's later choices spend only what is left (reservations.ts).
 */
export function thenKeepBack(state: Readonly<GameState>): Payment | undefined {
  const then = state.occasion?.then;
  if (!then) return undefined;
  // A then: <scene> (docs/17 stage 2b) plays here: today's fare home, and what that scene pays when it is done.
  if ("scene" in then) return { money: state.travel.returnReserve + Math.max(0, -(sceneById(then.scene)?.done.money ?? 0)) };
  if ("epilogue" in then) {
    const fare = epilogueReturnFare(state);
    const epilogue = mainScene({ epilogue: state.currentCityId })?.done;
    return { money: (typeof fare === "number" ? fare : state.travel.returnReserve) + Math.max(0, -(epilogue?.money ?? 0)) };
  }
  const timing = moveTiming(state, then.move, { mode: then.modeId, cost: 0, minutes: then.minutes }, then.eventId);
  const payments = then.eventId ? mainPartPayments(state, then.eventId) : { money: 0 };
  return { money: ("fare" in timing ? timing.fare : state.travel.returnReserve) + payments.money };
}

/**
 * The plan of a then: now: the move's fare and the main part's admission and payments there, checked against what is usable
 * after this occasion. `spend`: the money its scene still pays before the then: runs (an inserted scene's `# on_done:`;
 * a choice's own tags are applied to `state` first); the main part running now adds its first payment (4.1 step 1).
 */
export function planThen(state: Readonly<GameState>, then: SceneThen, sceneId: string, spend: Payment = { money: 0 }): ThenPlan {
  // A running tour (tour stage 2a) goes on from its visit: no then: leaves it. A booked tour starts the morning after its night:
  // a then: of the hotel's scenes after waking does not run, so the start is never skipped (A20).
  const tour = state.tour;
  if (tour?.status === "running") return { ok: false, reason: "epilogue" in then ? t("ツアーの途中ではエピローグに進めません。")
    : "scene" in then ? t("ツアーの途中では、ほかの場面へ続けられません。") : t("ツアーの途中では移動できません。") };
  if (tour?.status === "booked" && state.travel.day === tour.bookedDay + 1) return { ok: "still" };
  // What a booked tour keeps back for its event steps (tourKeepBack) is not spent by the then: either.
  const kept = tourKeepBack(state);
  const running = runningMainPayment(state);
  const paying = spend.money + running.money + kept.money;
  // A then: <scene> (docs/17 stage 2b): no move; that scene's own # on_done: that spends must be payable after this one's, the fare
  // home kept back. (The build checks it is a scene of this city without # at:.)
  if ("scene" in then) {
    const next = sceneWithoutMoment(then.scene);
    if (!next) return { ok: "still" };
    const money = Math.max(0, -(next.done.money ?? 0));
    if (state.travelBudget - paying < state.travel.returnReserve + money) return { ok: false, reason: t("この先の場面での支払いや帰りのための旅行予算が足りません。") };
    return { ok: true, plan: { scene: next.id, sceneId }, cost: 0 };
  }
  if ("epilogue" in then) {
    if (!canStartAuthoredEpilogue(state as GameState, state.currentCityId)) return { ok: "still" };
    const epilogue = mainScene({ epilogue: state.currentCityId });
    const money = Math.max(0, -(epilogue?.done.money ?? 0));
    const reserve = epilogueReturnFare(state);
    if (reserve === "none") return { ok: false, reason: t("ここからホテルへ帰る経路がありません。") };
    if (reserve === "late") return { ok: false, reason: t("今日はホテルへの帰路を含めると時間が足りません。") };
    // (Until it runs, the fare home of today stays kept back too: every save in between keeps it.)
    if (state.travelBudget - paying < Math.max(state.travel.returnReserve, reserve + money)) return { ok: false, reason: t("エピローグでの支払いや帰りのための旅行予算が足りません。") };
    return { ok: true, plan: { epilogue: true, sceneId }, cost: 0 };
  }
  const from = state.travel.currentPlaceId;
  const routes = getUsableRoutes(state as GameState).filter((route) => route.fromPlaceId === from && route.toPlaceId === then.move &&
    (!then.by || route.mode === then.by)).sort((left, right) => (left.mode === WALK_MODE_ID ? -1 : 0) - (right.mode === WALK_MODE_ID ? -1 : 0) || left.cost - right.cost);
  const route = from === then.move ? { mode: then.by ?? WALK_MODE_ID, cost: 0, minutes: 0 } : routes[0];
  if (!route) return { ok: false, reason: t("この移動経路はまだ利用できません。") };
  const timing = moveTiming(state, then.move, route, mainEventAt(state, then.move)?.id ?? null);
  if ("reason" in timing) return { ok: false, reason: timing.reason };
  // A main part there that cannot open now (its time, windows or closed day) is not opened: the visit opens without it.
  const event = "dropped" in timing ? undefined : mainEventAt(state, then.move);
  const admission = event?.admissionCost ?? 0;
  const payments = event ? mainPartPayments(state, event.id) : { money: 0 };
  const cost = route.cost + admission;
  if (state.travelBudget - paying - cost < Math.max(state.travel.returnReserve, timing.fare + payments.money))
    return { ok: false, reason: t("移動・入場や帰りのための旅行予算が足りません。") };
  return { ok: true, plan: { move: then.move, modeId: route.mode, minutes: route.minutes, eventId: event?.id ?? null, sceneId }, cost };
}

/** Decide a then: (chosen, or the head of a scene that starts): its move is paid now; it runs when its scene ends. Nothing without an occasion, or when it cannot move. */
export function commitThen(state: GameState, then: SceneThen, sceneId: string, spend?: Payment): GameState {
  const occasion = state.occasion;
  if (!occasion || occasion.then) return state;
  const plan = planThen(state, then, sceneId, spend);
  if (plan.ok !== true) return state;
  return { ...state, travelBudget: state.travelBudget - plan.cost, occasion: { ...occasion, then: plan.plan } };
}

/** The then: of a scene that has ended: the occasion closes (its other steps do not run) and the next one opens. */
function runThen(state: GameState, nextRoll: () => number): GameState {
  const then = state.occasion!.then!;
  const closed = closeOccasion(state);
  // A then: <scene> (docs/17 stage 2b): that scene's occasion opens here (its # at: scene scenes around it).
  if ("scene" in then) return advanceOccasion(withOccasion(closed, { kind: "scene", cityId: closed.currentCityId, sceneId: then.scene, eventId: null,
    landmarkId: null, parts: ["scene"], ran: [], at: null, started: [] }), nextRoll);
  // The move still to make is dropped (4.1): the fare home is kept back from where the party is.
  if ("epilogue" in then) {
    const reserve = epilogueReturnFare(state);
    return openEpilogue(typeof reserve !== "number" ? closed : { ...closed, travel: { ...closed.travel, returnReserve: reserve } }, true, nextRoll);
  }
  const cityId = closed.currentCityId;
  const arrival = closed.travel.minute + then.minutes;
  // The fare home kept back as planThen planned it (the cheapest way home in time after the main part there, or on arriving).
  const timing = moveTiming(closed, then.move, { mode: then.modeId, cost: 0, minutes: then.minutes }, then.eventId);
  const home = "fare" in timing ? { cost: timing.fare } : getTravelHomeRoutes(closed, then.move).sort(compareRouteCost)[0];
  const event = then.eventId ? getTravelEventDefinition(closed, then.eventId) : undefined;
  const landmarkId = event ? visitedLandmarkOfEvent(event.id) : landmarkAt(closed, then.move);
  const trip: OccasionTrip = { from: closed.travel.currentPlaceId, to: then.move, modeId: then.modeId, arrivalMinute: arrival };
  // The trip's and the ticket counter's scenes (stage 4) run first when any runs there: the move waits for them.
  const prefix = eventPrefix(closed, event?.id ?? "", trip);
  const paid: GameState = { ...closed, travel: { ...closed.travel, returnReserve: home?.cost ?? closed.travel.returnReserve,
    activeEvent: event ? { eventId: event.id, placeId: event.placeId, endMinute: arrival + event.activityMinutes } : null } };
  const rides = then.modeId !== WALK_MODE_ID && then.move !== closed.travel.currentPlaceId
    ? { ...closed.travel.rideCounts, [then.modeId]: (closed.travel.rideCounts[then.modeId] ?? 0) + 1 } : closed.travel.rideCounts;
  const moved: GameState = prefix.trip ? paid : { ...paid, travel: { ...paid.travel, ...moveToPlace(paid.travel, then.move), minute: arrival, rideCounts: rides } };
  // A place with no landmark (a date's or a finale's only): free time there (decision 20), after the trip's scenes when any runs.
  const occasion: Occasion | undefined = landmarkId ? visitOccasion(moved, landmarkId, event?.id ?? null)
    : prefix.trip ? { kind: "visit", cityId, eventId: null, landmarkId: null, parts: [], ran: [], at: null, started: [] } : undefined;
  if (!occasion) return { ...moved, travel: { ...moved.travel, activeEvent: null } };
  if (prefix.trip) return advanceOccasion(withOccasion(moved, withPrefix(occasion, prefix)), nextRoll);
  // A visit without its main part (decision 20) is not recorded: the landmark's first real visit keeps its guide (3.9 (b)).
  return advanceOccasion(recordVisit(withOccasion(moved, { ...withPrefix(occasion, prefix), moved: then.modeId }), occasion.eventId === null ? null : occasion.landmarkId), nextRoll);
}

/**
 * The moment record of a loaded save (4.5): its shape against the content (its event, landmark,
 * parts and scenes), its trip window, and that it is at a stop (advancing it changes nothing).
 * Conditions are not checked again (decision 21).
 */
export function validateOccasionState(state: GameState): void {
  const occasion = state.occasion;
  if (!occasion) return;
  const fail = (): never => { throw new Error("時点の記録が一致しません。元のデータは保管されています。"); };
  const prefix = occasion.parts.filter((part) => part === "move" || part === "ticket");
  const own = occasion.parts.filter((part) => part !== "move" && part !== "ticket");
  if ((occasion.parts.includes("move") !== !!occasion.trip) || (occasion.parts.includes("ticket") !== !!occasion.ticket) ||
      prefix.some((part, index) => occasion.parts[index] !== part) ||
      (occasion.trip && !getCityContent(state.currentCityId).travel.places.some((place) => place.id === occasion.trip!.to)) ||
      (occasion.trip && !occasion.ran.includes("move") && state.travel.currentPlaceId !== occasion.trip.from)) fail();
  // A tour step's occasion (tour stages 2b, 3): a leg's own, or the visit its event step opened; no other occasion names a tour.
  const tour = occasion.kind === "tour" ? runningTourStep(state) : occasion.kind === "visit" && occasion.eventId !== null ? runningTourStep(state, occasion.eventId) : undefined;
  if (occasion.tour?.id !== tour?.id || occasion.tour?.step !== tour?.step || (occasion.kind === "tour" && !tour)) fail();
  // A shop's occasion (2026-11-26): the current city's shop, free time's (no tour, no map event), no main part.
  if ((occasion.kind === "shop") !== !!occasion.shop || (occasion.kind === "scene") !== !!occasion.sceneId) fail();
  if (occasion.kind === "scene") {
    // A scene without # at: (docs/17 stage 2b): of this city; opened by its map event (the trip's window is its) or by a then: (no trip).
    const scene = sceneWithoutMoment(occasion.sceneId);
    if (!scene || !sceneRunsIn(scene, state.currentCityId) || occasion.cityId !== state.currentCityId || occasion.landmarkId !== null ||
        own.join() !== "scene" || occasion.eventId !== (state.travel.activeEvent?.eventId ?? null) ||
        (occasion.eventId !== null ? occasion.eventId !== scene.id : prefix.length > 0)) fail();
  } else if (occasion.kind === "shop") {
    if (occasion.cityId !== state.currentCityId || getCityShop(state.currentCityId)?.id !== occasion.shop || occasion.eventId !== null ||
        occasion.landmarkId !== null || state.travel.activeEvent || state.tour?.status === "running" || occasion.parts.length || occasion.trip ||
        occasion.ticket || occasion.then) fail();
  } else if (occasion.kind === "hotel" || occasion.kind === "epilogue" || occasion.kind === "depart" || occasion.kind === "arrive" || occasion.kind === "tour") {
    // A stage-4 moment of its own: its city (the current one), its fixed main parts, no map event nor landmark.
    const parts = { hotel: ["move", "sleep"], epilogue: ["epilogue"], depart: ["depart"], arrive: ["logo"], tour: ["leg_move"] }[occasion.kind];
    if (occasion.cityId !== state.currentCityId || occasion.eventId !== null || occasion.landmarkId !== null || state.travel.activeEvent ||
        occasion.parts.join() !== parts.join() || occasion.ticket || (occasion.kind === "hotel") !== !!occasion.trip ||
        (occasion.kind === "hotel" && occasion.trip!.to !== state.travel.hotelPlaceId)) fail();
  } else {
    const expected = occasion.eventId === null ? undefined : occasionOf({ ...state, visitedLandmarkIds: [] }, occasion.eventId);
    // A then: move's trip to a place with no landmark (its trip's scenes, then free time there) names its city.
    const placeOnly = occasion.kind === "visit" && occasion.eventId === null && occasion.landmarkId === null;
    if ((placeOnly ? occasion.cityId !== state.currentCityId || !occasion.trip || own.length > 0 : occasion.cityId !== undefined) ||
        occasion.eventId !== (state.travel.activeEvent?.eventId ?? null) || (occasion.eventId !== null && expected?.kind !== occasion.kind) ||
        (occasion.eventId !== null && expected?.landmarkId !== occasion.landmarkId) || (occasion.eventId === null && own.some((part) => part !== "guide" && part !== "observe" && part !== "battle")) ||
        (occasion.landmarkId !== null && !landmarks.some((landmark) => landmark.id === occasion.landmarkId && landmark.cityId === state.currentCityId)) ||
        (occasion.landmarkId !== null && !state.visitedLandmarkIds.includes(occasion.landmarkId) && !(occasion.trip && !occasion.ran.includes("move")) &&
          !(occasion.eventId === null && own.length === 0)))
      fail();
  }
  if (occasion.ran.some((part) => !occasion.parts.includes(part)) || new Set(occasion.started).size !== occasion.started.length ||
      (occasion.onClose && (occasion.kind !== "battle" || !occasion.ran.includes("battle"))) ||
      (occasion.romanceEnding && !occasion.ran.includes("ending")) ||
      // The city-name logo: over a scene of a first arrival's moment, after its logo part.
      (occasion.logo && (occasion.kind !== "arrive" || !occasion.ran.includes("logo") || !state.activeScene || !firstArrival(state)))) fail();
  const steps = sequence(occasion);
  if (occasion.at !== null && occasion.at !== "left:observe" && occasion.at !== "main:observe" && !steps.some((step) => keyOf(step) === occasion.at) &&
      !occasion.started.includes(occasion.at)) fail();
  if (!occasion.romanceEnding && !sceneRunning(state)) fail();
}

/**
 * The entries that open something besides the map's departure (4.2): every one goes through here,
 * then the occasion advances in the same action. The new journey's arrival, the city's epilogue
 * (free time's or the finale result's 「エピローグへ」), and the departure to the next city. (The
 * map's departure opens its occasion in beginTravelEvent; a then: in runThen.)
 */
export type OccasionEntry = { kind: "arrive" } | { kind: "epilogue" } | { kind: "depart" };
export function openOccasion(state: GameState, entry: OccasionEntry, expectedRevision: number, nextRoll: () => number = secureRomanceRoll): GameState {
  if (state.revision !== expectedRevision) return state;
  if (entry.kind === "arrive") return advanceOccasion(openArrival(state, nextRoll), nextRoll);
  if (entry.kind === "depart") return advanceOccasion(departToNextCity(state, expectedRevision), nextRoll);
  // (The finale result's 「エピローグへ」 leaves the result and closes its occasion first: epilogueOpening.)
  const opened = openEpilogue(state, false, nextRoll);
  return opened === state ? state : advanceOccasion(opened, nextRoll);
}

// ── Stage 4's moments that open by themselves (2.3): the epilogue, the departure, the arrival, the hotel ───────────

/** A moment's occasion with no map event (the hotel's, the epilogue's, the departure's, an arrival's, a tour leg's). */
const momentOccasion = (kind: "hotel" | "epilogue" | "depart" | "arrive" | "tour" | "shop", cityId: string, parts: OccasionPart[], trip?: OccasionTrip): Occasion =>
  ({ kind, cityId, eventId: null, landmarkId: null, parts, ran: [], at: null, started: [], ...(trip ? { trip } : {}) });

/** Whether a main part's scene has a `# then:` (its head or a choice; an arrival's or an epilogue's runs only inside its moment). */
const hasThen = (scene: SceneEntry | undefined) => !!scene && (!!scene.then || scene.options.some((option) => !!option.then));

/**
 * The city's epilogue (free time's or the finale result's 「エピローグへ」, the automatic one, or a `then: epilogue`):
 * through its moment when scenes run there or the epilogue has a then: (stage 4), else at once as before.
 */
export function openEpilogue(state: GameState, authored: boolean, nextRoll: () => number = secureRomanceRoll): GameState {
  const cityId = state.currentCityId;
  const finale = state.occasion;
  // The finale result's 「エピローグへ」 (stage 4): the rest of the finale's moment runs first (after battle, +N); the epilogue opens as it ends.
  if (!authored && state.activeBattle?.phase === "result" && finale?.kind === "battle" && !finale.then && !finale.onClose) {
    if (!epilogueOpening(state, cityId)) return state;
    return advanceOccasion({ ...state, revision: state.revision + 1, activeBattle: null, occasion: { ...finale, onClose: "epilogue" } }, nextRoll);
  }
  const opening = epilogueOpening(state, cityId, authored);
  if (!opening) return state;
  if (!momentHasScenes({ kind: "epilogue", cityId }) && !hasThen(mainScene({ epilogue: cityId }))) return beginCityEpilogue(opening, cityId);
  return advanceOccasion({ ...opening, revision: opening.revision + 1, occasion: momentOccasion("epilogue", cityId, ["epilogue"]) }, nextRoll);
}

/**
 * The next city's arrival (a new journey's first city: its opening): its moment, when scenes run there (the arrival's conversation is
 * one of them: `# at: arrive <city>`; docs/17 1-3). Its negative scenes, the city-name logo (a city reached for the first time: not
 * one a round trip has left before, 行き来できる都市), its positive scenes; the logo shows over the first of them.
 */
export function openArrival(state: GameState, nextRoll: () => number = secureRomanceRoll): GameState {
  const cityId = state.currentCityId;
  if (state.occasion || isSceneOpen(state) || state.travel.activeEvent || !momentHasScenes({ kind: "arrive", cityId })) return state;
  return advanceOccasion({ ...state, revision: state.revision + 1, occasion: momentOccasion("arrive", cityId, ["logo"]) }, nextRoll);
}

/** The city is reached for the first time (not one a round trip has left before, nor a cleared one): its arrival shows its logo. */
function firstArrival(state: GameState): boolean {
  return !leftCityIds(state).includes(state.currentCityId) && !state.completedCityIds.includes(state.currentCityId);
}

/** The city-name logo has ended (by itself or a tap): the scene under it goes on (saved, so a reload goes on with the scene). */
export function completeArrivalLogo(state: GameState, expectedRevision: number): GameState {
  if (state.revision !== expectedRevision || !state.occasion?.logo) return state;
  const { logo: _logo, ...occasion } = state.occasion;
  return { ...state, revision: state.revision + 1, occasion };
}

/** The departure to the next city: through its moment when scenes run there (they come before the items are left behind). */
function openDeparture(state: GameState, nextRoll: () => number = secureRomanceRoll): GameState {
  if (!canDepart(state)) return state;
  const cityId = state.currentCityId;
  if (!momentHasScenes({ kind: "depart", cityId })) {
    const arrived = leaveForNextCity(state);
    return arrived === state ? state : openArrival(arrived, nextRoll);
  }
  return advanceOccasion({ ...state, revision: state.revision + 1, occasion: momentOccasion("depart", cityId, ["depart"]) }, nextRoll);
}

/**
 * A rest (「休む」, paid by the caller) through the hotel's moment when scenes run there or on the trip home (stage 4):
 * the trip's scenes at the place it leaves (the time 「休む」 was pressed), the move (the party at the hotel at its
 * arrival time, which may pass 21:00; decision 44), the hotel's negative scenes, the night, the positive ones.
 * Undefined when no scene runs there (the caller sleeps at once, as before).
 */
export function openHotel(state: GameState, trip: OccasionTrip, nextRoll: () => number = secureRomanceRoll): GameState | undefined {
  const cityId = state.currentCityId;
  const moving = trip.from !== trip.to;
  if (!momentHasScenes({ kind: "hotel", cityId, placeId: trip.to }) && !(moving && momentHasScenes(tripMoment(cityId, trip.modeId, trip.from, trip.to)))) return undefined;
  return advanceOccasion({ ...state, occasion: momentOccasion("hotel", cityId, ["move", "sleep"], trip) }, nextRoll);
}

/**
 * A running tour's leg through its moment when scenes run there (tour stages 2b, 3): the scenes before it, its narration, the scene
 * after the narration (the in-car encounter), the move, the scenes after it. The tour's post-step calls it with the record at the
 * leg (tour.ts). Undefined when no scene runs there (the caller moves the party at once, as before).
 */
export function openTourLeg(state: GameState, tourId: string, legId: string, nextRoll: () => number = secureRomanceRoll): GameState | undefined {
  const moment = tourMoment({ id: tourId, step: legId });
  const cityId = getTour(tourId)?.cityId;
  if (!cityId || state.occasion || !momentHasScenes(moment)) return undefined;
  return advanceOccasion({ ...state, occasion: { ...momentOccasion("tour", cityId, ["leg_move"]), tour: { id: tourId, step: legId } } }, nextRoll);
}

/** The shop's scenes that can run now, in order (2026-11-26: free time's 「店に入る」 shows while one does). */
export function shopScenesNow(state: GameState): string[] {
  const shop = getCityShop(state.currentCityId);
  if (!shop || sceneRunning(state) || state.occasion || state.tour?.status === "running" || state.travel.activeEvent) return [];
  const schedule = momentSchedule({ kind: "shop", shopId: shop.id });
  return [...schedule.before, ...schedule.after].filter((sceneId) => momentStepEligible(state, sceneId));
}

/**
 * Go into the city's shop from free time (2026-11-26): its `# at: shop <shop>` scenes run in priority order (no main part, no game
 * time passes), and free time comes back after the last. Unchanged when none can run now.
 */
export function enterShop(state: GameState, expectedRevision: number, nextRoll: () => number = secureRomanceRoll): GameState {
  const shop = getCityShop(state.currentCityId);
  if (state.revision !== expectedRevision || !shop || !shopScenesNow(state).length) return state;
  const opened = advanceOccasion({ ...state, revision: state.revision + 1,
    occasion: { ...momentOccasion("shop", state.currentCityId, []), shop: shop.id } }, nextRoll);
  return sceneRunning(opened) ? opened : state;
}

registerMomentOpeners({ depart: (state) => openDeparture(state), epilogue: (state) => openEpilogue(state, false) });

registerOccasionHooks({
  advance: (state, nextRoll) => advanceOccasion(state, nextRoll),
  thenPlan: (state, then, spend) => planThen(state, then, "", spend),
  commitThen,
  keepBack: thenKeepBack,
});
