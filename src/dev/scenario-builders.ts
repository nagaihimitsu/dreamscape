/**
 * Development and test only: game states built with the real game functions.
 *
 * Unit tests, Debug (src/dev/debug-state.ts) and the E2E state shortcuts use
 * these builders, so a scene is prepared the same way everywhere. Progress is
 * made only through the domain functions the screens call (every action must
 * change the state, and a finished map event is settled like GameApp does);
 * every exported builder returns its state through validateGameState, and the
 * city builders stop with a message unless the city was cleared. Only
 * the scene openers and withRelationship/withClues set values directly, as
 * Debug always has: they place the player at the scene's place and set the
 * relationship and the clues found (only those the save check keeps).
 * Never imported by production code (scripts/dist-guard.ts checks the build).
 */
import { dates, getCities, getCityContent, getCityTours, getTour, landmarks, progression, sceneConditions, scenes, type DateDefinition, type QuizQuestion, type Tour } from "../content";
import { isTourOnlyPlace } from "../content/travel-schemas";
import { bookTour as bookTourOffer, continueTour, getTourOffers } from "../domain/tour";
import { getJourneyForCity, sceneRunsIn } from "../content/journeys";
import { canDepart, departToNextCity } from "../domain/city-travel";
import { confessionThresholds } from "../domain/difficulty";
import {
  activeSceneEntry, advanceScene, chooseScene, continueAfterScene, sceneCanFinish, finishScene, observedLandmarkOfScene,
  getSceneOptionAvailability, insertedScenes, nextObservationScene, proceedFromObservation, sceneLandmarkId, startObservationScene,
} from "../domain/scene";
import { advanceOccasion, closeRomanceEnding, completeArrivalLogo, enterShop, openEventOccasion, openOccasion } from "../domain/occasion";
import { sceneById, sceneOption, sceneWithoutMoment } from "../domain/scene-effects";
import { answerSceneQuiz, selectSceneClue, submitSceneEvidence } from "../domain/scene-quiz";
import { frameCall } from "../story/runtime";
import { isSceneOpen } from "../domain/game-state-schema";
import { completedDateCount, createGame, startDate, validateGameState, type GameState } from "../domain/game";
import { clueRecordAllowed, openObservationLandmark } from "../domain/tourism";
import {
  beginTravelEvent, finishTravelEventIfComplete, getTravelEventAvailability, getTravelSleepOptions, isCompletedTravelEvent, isTravelEventUnlocked, sleepAtHotel,
  waitForTravel,
} from "../domain/travel-game";
import { getTransportModes, WALK_MODE_ID } from "../content/transport";
import { minimumHomeFare } from "../domain/travel-routes";
import { getUsableRoutes } from "../domain/transport";
import { otherCityItemsMissing, unmetConditionLabels } from "./condition-explain";
import type { Condition } from "../content/condition-schemas";
import { landmarkMapScene, lastMapScene } from "./fixture-template";
import { meets } from "../domain/conditions";
import { DAY_START, getTimePeriod, NIGHT_START } from "../domain/travel";

/** The option chosen for a quiz question (its round index counts from 0). */
export type AnswerPicker = (question: QuizQuestion, roundIndex: number) => string;
export const correctAnswer: AnswerPicker = (question) => question.correctOptionId;
export const wrongAnswer: AnswerPicker = (question) =>
  question.options.find((option) => option.id !== question.correctOptionId)!.id;
/** The first `score` questions correct, the rest wrong. */
export const firstCorrect = (score: number): AnswerPicker => (question, roundIndex) =>
  roundIndex < score ? correctAnswer(question, roundIndex) : wrongAnswer(question, roundIndex);

export interface PlayOptions {
  /** Default: every answer correct. */
  answer?: AnswerPicker;
  /** Called after every action with the new and the previous state, e.g. a save/restore round trip or a check. */
  after?: (next: GameState, previous: GameState) => GameState;
}
export interface CityPlayOptions extends PlayOptions {
  /** Stop in free time just before the city's last map scene would start (cityFinaleSceneId; every earlier one played), instead of playing it. */
  beforeFinale?: boolean;
}
/** Names of the player and the heroine for a new game. */
export type Names = readonly [player: string, heroine: string];

/** Date and encounter reactions use these saved tickets: 0 favours a positive and 9999 a negative reaction. */
export const rollTickets = { positive: 0, negative: 9999 } as const;

const MAX_STEPS = 400;

/**
 * One player action: it must change the state; a finished map event is settled and a booked or running tour goes on (tour stage
 * 2a) as GameApp's commit does (applyPlayerAction), with the reaction ticket 0.
 */
function act(state: GameState, change: (current: GameState) => GameState, what: string, options: PlayOptions = {}): GameState {
  const changed = change(state);
  if (changed === state) throw new Error(`${what}: この操作では状態が変わりませんでした。`);
  const settled = continueTour(finishTravelEventIfComplete(state, changed), () => rollTickets.positive);
  return options.after ? options.after(settled, state) : settled;
}

/**
 * One action at the open scene's quiz or reasoning quiz (docs/17 stage 2): the answer by
 * `options.answer`, a correct clue not chosen yet, else the submission; on from the explanation, or into the call its frame
 * stops at; on from its observation (stage 3a). Null when the scene is at none.
 */
export function sceneCallStep(state: GameState, options: PlayOptions = {}): GameState | null {
  const active = state.activeScene;
  if (!active || (!active.call && !frameCall(active.frame))) return null;
  const scene = activeSceneEntry(active)!;
  const what = `場面 ${active.sceneId} のクイズ（${active.call ?? "呼び出し"}）`;
  if (active.call === "question") {
    const roundIndex = active.answers?.length ?? 0;
    const optionId = (options.answer ?? correctAnswer)(scene.quiz![roundIndex], roundIndex);
    return act(state, (current) => answerSceneQuiz(current, optionId, current.revision), what, options);
  }
  // Its observation (`-> observe ->`; docs/17 stage 3a): 「進む」 (an `# at: observe` scene waiting there starts first).
  if (active.call === "observe")
    return act(state, (current) => proceedFromObservation(current, current.revision, () => rollTickets.positive), what, options);
  if (active.call === "reasoning") {
    const missing = scene.reasoning!.correctClueIds.find((clueId) => !active.reasoning!.selectedClueIds.includes(clueId));
    return missing !== undefined
      ? act(state, (current) => selectSceneClue(current, missing, current.revision), what, options)
      : act(state, (current) => submitSceneEvidence(current, current.revision), what, options);
  }
  return act(state, (current) => advanceScene(current, current.revision), what, options);
}

/**
 * Play the open moment like a player (the scenes' first choices, their quizzes answered by `options.answer`) until a scene's
 * observation (`-> observe ->`; docs/17 stage 3a) is open: of `landmarkId` when given. A landmark's guide and observation are in
 * its scene (docs/17 stage 3b), so this reads the guide of an opened scene. Stops with a message when none opens.
 */
export function playToObservation(initial: GameState, landmarkId?: string, options: PlayOptions = {}, ticket: number = rollTickets.positive): GameState {
  let state = initial;
  const observing = (current: GameState) => {
    const observed = openObservationLandmark(current);
    return !!observed && (!landmarkId || observed === landmarkId);
  };
  for (let step = 0; !observing(state); step++) {
    if (step > MAX_STEPS || !isSceneOpen(state)) throw new Error(`${landmarkId ?? "場面"} の観察が開きませんでした。`);
    state = state.activeScene ? sceneCallStep(state, options) ?? sceneStep(state, ticket) : playOccasionStep(state, ticket);
  }
  return validateGameState(state);
}

/** The city's epilogue: its scene whose `# on_done: clear` clears the city (docs/17 stage 2c-3b), if it has one. */
export const cityEpilogueId = (cityId: string): string | undefined =>
  scenes.find((scene) => scene.cityId === cityId && scene.done.clear)?.id;

/** The current city's epilogue is the scene on screen. */
const epilogueOnScreen = (state: GameState): boolean =>
  !!state.activeScene && state.activeScene.sceneId === cityEpilogueId(state.currentCityId);

/**
 * The city's last map scene (Debug and tests only; docs/17 stage 3c-1: the game tells no city finale apart): the scene the map
 * starts after which the city's epilogue (cityEpilogueId) opens (fixture-template.ts lastMapScene).
 */
export const cityFinaleSceneId = (cityId: string): string | undefined =>
  lastMapScene(scenes, getCityContent(cityId).travel.events, cityId)?.scene.id;

/** The scene a landmark's map event opens (Debug, tests; docs/17 stage 3c-2: fixture-template.ts landmarkMapScene). */
export function landmarkSceneId(landmarkId: string): string | undefined {
  const cityId = landmarks.find((item) => item.id === landmarkId)?.cityId;
  return cityId ? landmarkMapScene(scenes, getCityContent(cityId).travel, cityId, landmarkId)?.id : undefined;
}
/** The landmark whose map event opens a scene (landmarkSceneId), if any. */
export const landmarkOfMapScene = (sceneId: string) => landmarks.find((item) => landmarkSceneId(item.id) === sceneId);

/**
 * Open a scene the map starts as its map event opens it (Debug's 観光地, tests; docs/17 stage 3c-2): the party at its place, its map
 * event's occasion (the scenes at it: `# at: scene <it>`, `# at: place <its place>`), with no fare and no time (the event's window
 * ends now) and its `# when:` not checked. Unchanged when it cannot start (another scene open, no map event of its ID here).
 */
export function openMapEventScene(state: GameState, sceneId: string, ticket: number = rollTickets.positive): GameState {
  const event = getCityContent(state.currentCityId).travel.events.find((item) => item.id === sceneId);
  if (!event || !sceneWithoutMoment(sceneId) || isSceneOpen(state) || state.occasion) return state;
  const placed = atPlace(state, event.placeId);
  const reserved: GameState = { ...placed, travel: { ...placed.travel, activeEvent: { eventId: sceneId, placeId: event.placeId, endMinute: placed.travel.minute } } };
  const opened = openEventOccasion(reserved, sceneId, () => ticket);
  return opened === reserved ? state : opened;
}

/**
 * Start a scene the map starts outside the map (Debug, tests): a landmark's scene as its map event opens it (openMapEventScene;
 * not at a tour-only place), another in an occasion of its own without a map event, so the scenes at it (`# at: scene <it>`) run
 * around it and its `# then:` goes on as the map's would. Unchanged when it cannot start (another scene open, its `# when:` unmet;
 * a landmark's scene done before is not checked again).
 */
export function startMapScene(state: GameState, sceneId: string): GameState {
  const scene = sceneWithoutMoment(sceneId);
  const landmark = landmarkOfMapScene(sceneId);
  if (!scene || !sceneRunsIn(scene, state.currentCityId) || isSceneOpen(state) || state.occasion ||
      (!(landmark && state.doneSceneIds.includes(sceneId)) && !meets(state, scene.when))) return state;
  const { travel } = getCityContent(state.currentCityId);
  const place = travel.places.find((item) => item.id === travel.events.find((event) => event.id === sceneId)?.placeId);
  if (landmark && place && !isTourOnlyPlace(place)) return openMapEventScene(state, sceneId);
  return advanceOccasion({ ...state, occasion: { kind: "scene", cityId: state.currentCityId, sceneId, eventId: null,
    parts: ["scene"], ran: [], at: null, started: [] } }, () => 0);
}

/**
 * Start the city's last map scene (cityFinaleSceneId) and play it like a player: the scenes before it with their first choices,
 * its quiz answered by `options.answer`, until its `# then:` has opened the epilogue (the scenes before the epilogue played;
 * docs/17 stage 2c-3b); a city whose epilogue another scene opens later (the sample's) is back in free time.
 */
export function playFinale(state: GameState, sceneId: string, options: PlayOptions = {}): GameState {
  let current = act(state, (now) => startMapScene(now, sceneId), `フィナーレ ${sceneId} を始める`, options);
  for (let step = 0; isSceneOpen(current) && !epilogueOnScreen(current); step++) {
    if (step > MAX_STEPS) throw new Error(`フィナーレ ${sceneId} を終えられませんでした。`);
    current = sceneCallStep(current, options) ?? sceneStep(current, rollTickets.positive);
  }
  return current;
}

/**
 * Play an opened map scene through like a player (docs/17 stage 2c-2): the scene (a landmark's: its guide with its first choices,
 * its observation's 「進む」, its quiz answered by `options.answer`; stage 3b) and the scenes around it with their first choices (a
 * choice without a `# then:` first), back to free time.
 */
function playMapScene(initial: GameState, options: PlayOptions = {}): GameState {
  let state = initial;
  for (let step = 0; isSceneOpen(state); step++) {
    if (step > MAX_STEPS) throw new Error("地図の場面を終えられませんでした。");
    if (state.activeScene) state = sceneCallStep(state, options) ?? sceneStep(state, rollTickets.positive);
    else state = playOccasionStep(state, rollTickets.positive);
  }
  return state;
}

/** The landmark whose quiz a scene is (its map event opens it: landmarkOfMapScene). */
function quizLandmark(sceneId: string) {
  const landmark = landmarkOfMapScene(sceneId);
  if (!landmark) throw new Error(`場面 ${sceneId} はどの観光地のクイズでもありません。`);
  return landmark;
}

/**
 * Open a landmark's quiz scene as its map event opens it (startMapScene), as a player gets there (the scenes before it played with
 * their first choices): the scene at its first line (its guide's; docs/17 stage 3b).
 */
export function openLandmarkScene(state: GameState, sceneId: string, options: PlayOptions = {}): GameState {
  const landmark = quizLandmark(sceneId);
  let current = act(state, (now) => startMapScene(now, sceneId), `${landmark.id} を訪ねる（${sceneId}）`, options);
  for (let step = 0; current.activeScene?.sceneId !== sceneId; step++) {
    if (step > MAX_STEPS || !isSceneOpen(current)) throw new Error(`場面 ${sceneId} を始められませんでした。`);
    if (current.activeScene) current = sceneCallStep(current, options) ?? sceneStep(current, rollTickets.positive);
    else current = playOccasionStep(current, rollTickets.positive);
  }
  return validateGameState(current);
}

/** A landmark's quiz scene (its map event has the scene's ID), opened outside the map (startMapScene) and played through. */
export function playLandmarkScene(state: GameState, sceneId: string, options: PlayOptions = {}): GameState {
  const landmark = quizLandmark(sceneId);
  const opened = act(state, (current) => startMapScene(current, sceneId), `${landmark.id} を訪ねる（${sceneId}）`, options);
  const played = playMapScene(opened, options);
  if (!played.doneSceneIds.includes(sceneId)) throw new Error(`場面 ${sceneId} を終えられませんでした。`);
  return played;
}

/**
 * The current city's next main map scene to play (docs/17 stage 3c-1: the map event has the scene's ID), if any: shown on the map
 * now and not done, a landmark's scene first, in the map's order.
 */
function nextMapScene(state: GameState): string | undefined {
  const open = getCityContent(state.currentCityId).travel.events.filter((event) => event.category === "main" && sceneWithoutMoment(event.id) &&
    isTravelEventUnlocked(state, event.id) && !isCompletedTravelEvent(state, event.id));
  return (open.find((event) => landmarkOfMapScene(event.id)) ?? open[0])?.id;
}

/**
 * Play one scene the map starts like a player (startMapScene: a landmark's scene with its guide and observation; the
 * scenes around it); the city's last one (cityFinaleSceneId) with the epilogue it opens, read (docs/17 stage 2c-3b).
 */
export function finishMapScene(state: GameState, sceneId: string, options: PlayOptions = {}): GameState {
  if (sceneId === cityFinaleSceneId(state.currentCityId)) return readEpilogue(playFinale(state, sceneId, options));
  const started = act(state, (current) => startMapScene(current, sceneId), `場面 ${sceneId} を始める`, options);
  return validateGameState(playMapScene(started, options));
}

/**
 * Play the current city's main map scenes in the order nextMapScene gives, then its last (cityFinaleSceneId) until its then:
 * has opened the epilogue (playFinale; the city is cleared as the epilogue ends, readEpilogue). With `beforeFinale`, stops
 * before the last.
 */
export function playCityToFinaleResult(initial: GameState, options: CityPlayOptions = {}): GameState {
  const cityId = initial.currentCityId;
  const finale = cityFinaleSceneId(cityId);
  let state = initial;
  let nights = 0;
  for (let count = 0; ; count++) {
    if (count > 50) throw new Error(`${cityId} のフィナーレまで進められませんでした。`);
    const next = nextMapScene(state);
    // A round trip's hub whose finale waits for its other city (Egypt's Cairo, after Luxor): the round trip there, that
    // city cleared, and the way back, as a player goes.
    const away = getCities().find((item) => item.id === cityId)?.roundTripCityId;
    if (!next && away && !state.completedCityIds.includes(away)) {
      const there = settleArrival(settleScenes(advanceOccasion(departToNextCity(state, state.revision), () => 0), 0));
      if (there.currentCityId !== away) throw new Error(`${cityId} から行き来の都市 ${away} へ出発できませんでした。`);
      state = departFromClearedCity(clearCity(there, options));
      if (state.currentCityId !== cityId) throw new Error(`${away} から ${cityId} へ戻れませんでした。`);
      continue;
    }
    // A quiz that waits on the hotel's night or morning scenes (Egypt's Cairo after Luxor: the letter's third reading before
    // the night, the swap the next morning): rest as a player does, a few nights at most.
    if (!next && nights < 3) {
      state = settleScenes(restAtHotel(state, options), 0);
      nights++;
      continue;
    }
    if (!next) throw new Error(`${cityId} に次のクイズがありません。`);
    nights = 0;
    if (options.beforeFinale && next === finale) return state;
    // A quiz at a tour-only place is played on its tour, as in play (tour stage 2a): booked, the night, its step, the way back.
    const tour = tourOf(state, next);
    if (tour) {
      state = playTour(state, tour.id, options);
      continue;
    }
    if (next !== finale) {
      state = finishMapScene(state, next, options);
      continue;
    }
    return playFinale(state, next, options);
  }
}

/** Clear the current city: every remaining quiz, the finale, and the epilogue, read (and the scenes after it). */
export function clearCity(state: GameState, options: CityPlayOptions = {}): GameState {
  return readEpilogue(playCityToFinaleResult(state, options));
}

/**
 * One action in the running moment's turn: a scene's quiz answered correctly (sceneCallStep), else its first open choice (one
 * without a `# then:` first), else its next line.
 */
function sceneStep(state: GameState, ticket: number): GameState {
  if (state.occasion?.logo) return logoStep(state);
  const active = state.activeScene;
  const called = sceneCallStep(state);
  if (called) return called;
  if (active) {
    const scene = sceneById(active.sceneId);
    const open = active.frame.choices.filter((item) => getSceneOptionAvailability(state, item.index).available);
    const choice = open.find((item) => !sceneOption(scene, item.optionId)?.then) ?? open[0];
    if (choice)
      return act(state, (current) => advanceOccasion(chooseScene(current, choice.index, current.revision), () => ticket), "場面の選択");
  }
  return playOccasionStep(state, ticket);
}

/**
 * Play the scenes the running occasion shows (stage 4: after the finale, around an arrival, an epilogue, a night) with their
 * quizzes answered correctly and their first choices, a choice without a `# then:` first (so a scene that offers to move on or to
 * start the epilogue stays where it is), until none is open. Another scene that starts (a guide, a date, an
 * arrival) is left open for its own player.
 */
function settleScenes(initial: GameState, ticket: number): GameState {
  let state = initial;
  for (let step = 0; state.activeScene; step++) {
    if (step > MAX_STEPS) throw new Error("時点の場面を終えられませんでした。");
    state = sceneStep(state, ticket);
  }
  return state;
}

/**
 * Play the running moment (an occasion: a departure, an epilogue…) one action at a time as settleScenes does — inserted scenes
 * with their quizzes answered correctly and their first choices, an arrival read line by line, its
 * main parts as they start — until `stop(state)` holds (checked before each action, so a stop that already holds returns the
 * state as it is). For a state at a stage of the moment (a quiz's conversation, question, reasoning or result, the scene after
 * it: the E2E's saves to resume from). Throws when the moment ends or cannot go on before `stop`.
 */
export function playMomentUntil(initial: GameState, stop: (state: GameState) => boolean): GameState {
  let state = initial;
  for (let step = 0; !stop(state); step++) {
    if (step > MAX_STEPS) throw new Error("時点を止める所まで進められませんでした。");
    if (!state.occasion && !state.activeScene)
      throw new Error("時点が終わりました（止める所に届きませんでした）。");
    state = state.activeScene ? sceneStep(state, 0) : playOccasionStep(state, 0);
  }
  return validateGameState(state);
}

/** Finish the arrival's moment (its city-name logo, its scenes with the arrival's conversation) through their real transitions. */
export function settleArrival(initial: GameState): GameState {
  return validateGameState(settleScenes(initial, 0));
}

/** The arrival's city-name logo ends (as it does by itself on screen), and the scene under it goes on. */
function logoStep(state: GameState): GameState {
  return act(state, (current) => completeArrivalLogo(current, current.revision), "到着のロゴ");
}

/**
 * After the finale: the city's epilogue read to its end with the scenes after it (opened first if it is not open:
 * openEpilogueScene), so the city is cleared by its `# on_done: clear` (docs/17 stage 2c-3b); free time after the clear.
 */
export function readEpilogue(initial: GameState): GameState {
  const cleared = (state: GameState) => state.completedCityIds.includes(state.currentCityId);
  const state = cleared(initial) ? settleScenes(initial, 0) : settleScenes(openEpilogueScene(initial), 0);
  if (!cleared(state)) throw new Error(`${state.currentCityId} のエピローグを読み終えましたが、都市クリアになっていません。`);
  return validateGameState(state);
}

/** The current city cleared (its epilogue read now, unless it is cleared already): ready to depart. */
export function withEpilogueRead(state: GameState): GameState {
  return state.completedCityIds.includes(state.currentCityId) ? state : readEpilogue(state);
}

/** How a city's arrival moment is played on the way to a state: settled (settleArrival), or until one of its scenes starts (arrivalUntil). */
type Arrive = (state: GameState) => GameState;

/** A new game as the title screen starts it: the journey's first city with its arrival read. */
export function newJourney(journeyId: string, names?: Names, arrive: Arrive = settleArrival): GameState {
  const created = names ? createGame(names[0], names[1], { journeyId }) : createGame(undefined, undefined, { journeyId });
  return arrive(openOccasion(created, { kind: "arrive" }, created.revision, () => 0));
}

/**
 * Leave a cleared city the way the game does: its epilogue read first (a city is left only after it, in either way of moving on),
 * then the departure.
 */
export function departFromClearedCity(state: GameState, arrive: Arrive = settleArrival): GameState {
  const read = withEpilogueRead(state);
  const departed = advanceOccasion(departToNextCity(read, read.revision), () => 0);
  if (departed === read) throw new Error(`${state.currentCityId} から次の都市へ出発できませんでした。`);
  return arrive(settleScenes(departed, 0));
}

/**
 * The start of a city: earlier cities of its journey cleared and left through
 * the real rules, the arrival read. A city that is not the start of a playable
 * journey (Debug's 仮の場面) starts as the default journey's new game moved there.
 */
export function cityStart(cityId: string, names?: Names): GameState {
  return startOfCity(cityId, new Set(), names);
}

function startOfCity(cityId: string, visited: Set<string>, names?: Names, arrive: Arrive = settleArrival): GameState {
  if (visited.has(cityId)) throw new Error("都市の出発先が循環しています。");
  const chain = new Set(visited).add(cityId);
  const previous = getCities().find((item) => item.nextCityId === cityId && item.productionStatus === "complete");
  if (previous) {
    const arrived = departFromClearedCity(clearCity(startOfCity(previous.id, chain, names)), arrive);
    if (arrived.currentCityId !== cityId) throw new Error("前の街から出発できませんでした。");
    return arrived;
  }
  // A round trip's city (行き来できる都市): its hub's start, then the round trip there (no clear needed), the arrival read.
  const hub = getCities().find((item) => item.roundTripCityId === cityId && item.productionStatus === "complete");
  if (hub) {
    const start = startOfCity(hub.id, chain, names);
    const departed = advanceOccasion(departToNextCity(start, start.revision), () => 0);
    const arrived = arrive(settleScenes(departed, 0));
    if (arrived.currentCityId !== cityId) throw new Error("行き来の都市へ出発できませんでした。");
    return arrived;
  }
  const journey = getJourneyForCity(cityId);
  if (journey?.status === "available" && journey.cities[0]?.id === cityId) return newJourney(journey.id, names, arrive);
  const base = names ? createGame(names[0], names[1]) : createGame();
  const { travelSettings } = getCityContent(cityId);
  const initial = journey?.initialState;
  return validateGameState({ ...base, currentCityId: cityId, travelBudget: journey?.initialBudget ?? travelSettings.initialBudget,
    affection: initial?.affection ?? base.affection,
    trust: initial?.trust ?? base.trust, spark: initial?.spark ?? base.spark,
    romanceStage: initial?.romanceStage ?? base.romanceStage, confessionStatus: initial?.confessionStatus ?? base.confessionStatus,
    travel: { ...base.travel, currentPlaceId: travelSettings.hotelPlaceId, hotelPlaceId: travelSettings.hotelPlaceId,
      ...(journey?.startWeekday === undefined ? {} : { calendar: { journeyDay: 1, cityStartJourneyDay: 1, startWeekday: journey.startWeekday } }) } });
}

/**
 * The city's last map scene played, every earlier one played (correct answers by default): its epilogue open (playFinale),
 * or free time for a city whose epilogue another scene opens later (the sample's: openEpilogueScene opens it).
 */
export function cityFinaleResult(cityId: string, options: CityPlayOptions & { names?: Names } = {}): GameState {
  return playCityToFinaleResult(cityStart(cityId, options.names), options);
}

/**
 * Midway through a city: its start, then the first half of its landmarks' quiz scenes (in the order nextMapScene gives) played,
 * back in free time.
 */
export function cityMidway(cityId: string, options: CityPlayOptions & { names?: Names } = {}): GameState {
  let state = cityStart(cityId, options.names);
  const before = landmarks.filter((landmark) => landmark.cityId === cityId && landmarkSceneId(landmark.id)).length;
  for (let played = 0; played < Math.ceil(before / 2); played++) {
    const next = nextMapScene(state);
    if (!next || next === cityFinaleSceneId(cityId)) throw new Error(`${cityId} の途中まで進められませんでした。`);
    const tour = tourOf(state, next);
    state = tour ? playTour(state, tour.id, options) : finishMapScene(state, next, options);
  }
  return validateGameState(state);
}

/** The city cleared (its epilogue read): free time after the clear. */
export function completedCity(cityId: string, options: CityPlayOptions & { names?: Names } = {}): GameState {
  return clearCity(cityStart(cityId, options.names), options);
}

/** The tour of the current city whose event step opens a map event at a tour-only place (tour stage 2a), if the event is one. */
function tourOf(state: GameState, eventId: string): Tour | undefined {
  const { travel } = getCityContent(state.currentCityId);
  const event = travel.events.find((item) => item.id === eventId);
  if (!event || !isTourOnlyPlace(travel.places.find((place) => place.id === event.placeId))) return undefined;
  const tour = getCityTours(state.currentCityId).find((item) => item.steps.some((step) => step.kind === "event" && step.eventId === eventId));
  if (!tour) throw new Error(`${eventId} はツアー専用の地点の出来事ですが、それを開くツアーがありません。`);
  return tour;
}

/**
 * Book a tour of the current city (tour stage 2a): through `offerId`, or the first offer that can be booked here (a desk's place
 * first: the party is placed at the desk's place when it is elsewhere, as Debug places it; else the website).
 */
export function bookTour(state: GameState, tourId: string, offerId?: string): GameState {
  const tour = getTour(tourId);
  if (!tour || tour.cityId !== state.currentCityId) throw new Error(`ツアー「${tourId}」はこの都市のツアーではありません。`);
  const choose = (current: GameState) => getTourOffers(current).find((choice) => choice.tour.id === tourId && choice.available && (!offerId || choice.offer.id === offerId));
  let current = state;
  let choice = choose(current);
  const desk = tour.offers.find((offer) => (offerId ? offer.id === offerId : offer.channel === "desk") && offer.placeIds?.length);
  if (desk && (!choice || (!offerId && choice.offer.channel !== "desk"))) {
    const placed = atPlace(current, desk.placeIds![0]);
    if (choose(placed)) { current = placed; choice = choose(placed); }
  }
  if (!choice) {
    const reason = getTourOffers(state).find((item) => item.tour.id === tourId)?.reason;
    throw new Error(`この進行状態ではツアー「${tour.titleJa}」を予約できません。${reason ?? "見学先をもう訪ねたか、まだ開いていないか、ほかのツアーを予約しています。旅の進行を「旅の開始時」にしてください。"}`);
  }
  const offer = choice.offer;
  return validateGameState(act(current, (s) => bookTourOffer(s, tourId, offer.id, s.revision), `ツアー ${tourId} を予約する`));
}

/** Rest at the hotel by the first way home that can be taken (the night; a booked tour starts the next morning). */
function restAtHotel(state: GameState, options: PlayOptions = {}): GameState {
  const sleep = getTravelSleepOptions(state).find((option) => option.plan.ok);
  if (!sleep) throw new Error("ホテルへ帰って休めません。");
  return act(state, (current) => sleepAtHotel(current, sleep.route.mode, current.revision, sleep.route.viaPlaceId ?? null, () => rollTickets.positive), "休む", options);
}

/**
 * Play a running tour's current step like a player: an event step's scene (its scenes with their first choices and their
 * quizzes, an observation's 「進む」),
 * or a leg's moment (its scenes with their first choices and its narration; tour stages 2b, 3). Stops when the tour has moved past
 * the step (its next step's moment, or its end).
 */
function playTourStep(initial: GameState, options: CityPlayOptions = {}): GameState {
  let state = initial;
  const step = state.tour?.status === "running" ? state.tour.step : -1;
  for (let count = 0; state.tour?.status === "running" && state.tour.step === step; count++) {
    if (count > MAX_STEPS) throw new Error("ツアーの見学を終えられませんでした。");
    state = playOccasionStep(state, rollTickets.positive);
  }
  return state;
}

/** Play a tour of the current city through (tour stage 2a): booked if it is not, the night, every event step's scene, the way back. */
export function playTour(initial: GameState, tourId: string, options: CityPlayOptions = {}): GameState {
  let state = initial.tour?.tourId === tourId ? initial : bookTour(initial, tourId);
  if (state.tour?.status === "booked") state = settleScenes(restAtHotel(state, options), 0);
  for (let count = 0; state.tour?.status === "running"; count++) {
    if (count > 20) throw new Error(`ツアー ${tourId} を終えられませんでした。`);
    state = playTourStep(state, options);
  }
  if (!state.completedTourIds.includes(tourId)) throw new Error(`ツアー ${tourId} を最後まで終えられませんでした。`);
  return validateGameState(state);
}

/**
 * Debug's tour scene (scene=tour): the tour booked at the start of its city; with `stepId` (an event step's ID), its morning
 * played until that step's scene opens (earlier steps played through: their scenes, and a leg's scenes and narration with their
 * first choices, tour stages 2b, 3).
 */
export function tourScene(state: GameState, tourId: string, stepId?: string): GameState {
  const tour = getTour(tourId);
  if (!tour) throw new Error(`ツアー「${tourId}」はありません。`);
  const step = stepId === undefined ? undefined : tour.steps.findIndex((item) => item.id === stepId);
  if (step !== undefined && (step < 0 || tour.steps[step].kind !== "event"))
    throw new Error(`「${stepId}」は${tour.titleJa}の見学の行程ではありません（行程：${tour.steps.filter((item) => item.kind === "event").map((item) => item.id).join("、")}）。`);
  let current = bookTour(state, tourId);
  if (step === undefined) return current;
  current = settleScenes(restAtHotel(current), 0);
  for (let count = 0; current.tour?.status === "running" && current.tour.step < step; count++) {
    if (count > 20) throw new Error(`ツアー ${tourId} の行程 ${stepId} まで進められませんでした。`);
    current = playTourStep(current);
  }
  if (current.tour?.status !== "running" || current.tour.step !== step) throw new Error(`ツアー ${tourId} の行程 ${stepId} まで進められませんでした。`);
  return validateGameState(current);
}

type Values = Pick<GameState, "affection" | "trust" | "spark">;
const stageValues = (number: number): Values => {
  const stage = progression.stages.find((item) => item.stage === number)!;
  return { affection: stage.minAffection, trust: stage.minTrust, spark: stage.minSpark };
};
/**
 * Relationship values at the thresholds of romance/progression.json (the common confession, ふつう): stage 2's, a
 * confession's deferral (stage 3's affection and trust: date-rules.ts confessionResult), its acceptance, and none.
 * For Debug's presets and the tests, so that they follow the data when its scale is tuned.
 */
export const relationshipAt = {
  stage2: stageValues(2),
  deferred: { affection: stageValues(3).affection, trust: stageValues(3).trust, spark: 0 },
  accepted: { affection: progression.confession.minAffection, trust: progression.confession.minTrust, spark: progression.confession.minSpark },
  rejected: { affection: 0, trust: 0, spark: 0 },
} as const satisfies Record<string, Values>;

/** Debug's relationship values, set directly. */
export function withRelationship(state: GameState, values: Pick<GameState, "affection" | "trust" | "spark">): GameState {
  return validateGameState({ ...state, affection: values.affection, trust: values.trust, spark: values.spark });
}

/**
 * Clues recorded in 手がかり帳 as if heard or found (2026-11-18), set directly: each must be one the save check keeps in this
 * state (tourism.ts clueRecordAllowed: a scene gives it with `# clue:` or `# on_done: clue`, or a scene that opens its observation
 * has started, where the observation finds it). Throws the reason for one that is not; the clues already found stay.
 */
export function withClues(state: GameState, clueIds: readonly string[]): GameState {
  const refused = clueIds.find((id) => !clueRecordAllowed(state, id));
  if (refused !== undefined)
    throw new Error(`手がかり「${refused}」は、この状態では手がかり帳に記録できません（記録できるのは、場面が # clue:・# on_done: clue で渡す手がかりと、始めた場面が開く観察の手がかりです）。`);
  const added = clueIds.filter((id, index) => !state.discoveredClueIds.includes(id) && clueIds.indexOf(id) === index);
  return added.length ? validateGameState({ ...state, discoveredClueIds: [...state.discoveredClueIds, ...added] }) : state;
}

/** Put the player at a place of the current city (Debug's placement), keeping a payable way back to the hotel. */
export function atPlace(state: GameState, placeId: string): GameState {
  const { travel } = getCityContent(state.currentCityId);
  const place = travel.places.find((item) => item.id === placeId);
  if (!place) throw new Error("この街に場面の地点が見つかりません。");
  if (isTourOnlyPlace(place)) throw new Error("ツアー専用の地点です。ツアーの場面（scene=tour）から開けます。");
  const returnReserve = minimumHomeFare(getUsableRoutes(state), placeId, state.travel.hotelPlaceId, state.travel.minute);
  if (returnReserve === undefined || returnReserve > state.travelBudget)
    throw new Error("この地点からホテルへの帰り道を確認できません。");
  return { ...state, travel: { ...state.travel, currentPlaceId: placeId, returnReserve } };
}

/** The place where the map starts a scene: its map event's place. */
function scenePlaceId(cityId: string, eventId: string): string {
  const { travel } = getCityContent(cityId);
  const event = travel.events.find((item) => item.id === eventId);
  const place = travel.places.find((item) => item.id === event?.placeId);
  if (!place) throw new Error("この街に場面の地点が見つかりません。");
  return place.id;
}

/**
 * Open a landmark's scene at its place as its map event opens it (Debug's 観光地; docs/17 stage 3c-2: landmarkSceneId,
 * startMapScene): its occasion, which starts the scene (its guide, observation and quiz; stage 3b) after the scenes before it, also
 * when it was played before.
 */
export function openLandmarkAt(state: GameState, landmarkId: string): GameState {
  const sceneId = landmarkSceneId(landmarkId);
  if (!sceneId) throw new Error(`観光地 ${landmarkId} の場所には、地図が始める場面がありません。`);
  const next = startMapScene(state, sceneId);
  if (next === state) {
    const when = sceneById(sceneId)?.when;
    const unmet = when ? unmetConditionLabels(state, when) : [];
    throw new Error(`この進行状態では場所を開けません（${unmet.length ? `場面 ${sceneId} の条件：${unmet.join("、")}` : "場面が始まりません"}）。都市クリア後を選んでください。`);
  }
  return validateGameState(next);
}

/**
 * Open a landmark's observation as a player meets it (docs/17 stage 3b): its scene at its place (openLandmarkAt), played with
 * the first choices and correct answers until the scene's `-> observe ->` opens it.
 */
export function openLandmarkObservation(state: GameState, landmarkId: string, ticket: number = rollTickets.positive): GameState {
  return playToObservation(openLandmarkAt(state, landmarkId), landmarkId, {}, ticket);
}

/**
 * Open a quiz scene (Debug's クイズ; docs/17 stages 2c-2, 2c-3a): a landmark's as its map event opens it (openLandmarkScene), the
 * city's last map scene (cityFinaleSceneId) from its map event after the city's earlier ones (startFinaleInsertScene; before the
 * clear only).
 */
export function openQuizScene(state: GameState, sceneId: string, ticket: number): GameState {
  if (landmarkOfMapScene(sceneId)) return openLandmarkScene(state, sceneId);
  if (sceneId !== cityFinaleSceneId(state.currentCityId)) throw new Error(`場面 ${sceneId} はクイズの場面（観光地の scene: か都市の最後の場面）ではありません。`);
  if (state.completedCityIds.includes(state.currentCityId))
    throw new Error("フィナーレのクイズは都市クリアの前に開けます。旅の進行を「旅の開始時」にしてください。");
  return startFinaleInsertScene(state, sceneId, ticket);
}

/** Play the open encounter with its first selectable choice to its end, and let its moment go on (another encounter or the main part). */
function playSceneFirstChoice(initial: GameState, ticket: number): GameState {
  let state = initial;
  const id = state.activeScene!.sceneId;
  for (let step = 0; state.activeScene?.sceneId === id && state.activeScene.runId === initial.activeScene!.runId; step++) {
    if (step > MAX_STEPS) throw new Error(`場面 ${id} を終えられませんでした。`);
    const active = state.activeScene;
    const called = sceneCallStep(state);
    if (called) { state = called; continue; }
    const choice = active.frame.choices.find((item) => getSceneOptionAvailability(state, item.index).available);
    state = choice
      ? act(state, (current) => chooseScene(current, choice.index, current.revision), `場面 ${id} の選択`)
      : act(state, (current) => continueAfterScene(current,
        active.frame.ended ? finishScene(current, current.revision) : advanceScene(current, current.revision), () => ticket), `場面 ${id}`);
  }
  return state;
}

/** Run the encounters that come before the target in its moment with their first choices, until the target is open. */
function untilScene(initial: GameState, sceneId: string, ticket: number): GameState {
  let state = initial;
  for (let count = 0; state.activeScene && state.activeScene.sceneId !== sceneId; count++) {
    if (count > 20) throw new Error("前に流れる場面を終えられませんでした。");
    state = playSceneFirstChoice(state, ticket);
  }
  return state;
}

/** Depart from the map to the landmark's map event (its scene's ID: landmarkSceneId) by the first mode that can go now. */
function departToLandmark(initial: GameState, landmarkId: string, ticket: number): GameState {
  const { travel } = getCityContent(initial.currentCityId);
  const modes = [WALK_MODE_ID, ...getTransportModes(initial.currentCityId).map((mode) => mode.id)];
  const sceneId = landmarkSceneId(landmarkId);
  const departure = (state: GameState) => {
    const event = travel.events.find((item) => item.id === sceneId &&
      modes.some((mode) => getTravelEventAvailability(state, item.id, mode).available));
    const mode = event && modes.find((item) => getTravelEventAvailability(state, event.id, item).available);
    return event && mode ? { event, mode } : undefined;
  };
  // A place that opens later in the day (Milan's castle at 10:00): the party waits for it, as a player does on the map.
  let state = initial;
  for (let count = 0; !departure(state) && count < 24; count++) {
    const waited = waitForTravel(state, 30, state.revision);
    if (waited === state) break;
    state = waited;
  }
  const found = departure(state);
  if (!found)
    throw new Error("この交流は、地図から観光地へ出発したときに起きます。この進行状態ではその観光地へ出発できません。旅の進行を「旅の開始時」にしてください。");
  return act(state, (current) => beginTravelEvent(current, found.event.id, found.mode, current.revision, () => ticket), `${landmarkId} へ出発`);
}

/**
 * Start an encounter the way play meets it, with a saved reaction ticket, at the moment of its
 * landmark's scene its rule names (`# at: scene`, `# at: place`; the unified event design, stage 1):
 * - before the main part (a negative priority): depart to the landmark's map event from the map (beginTravelEvent);
 * - after it (a positive priority): depart, play the landmark's scene with the real functions (its guide, its observation's
 *   scenes with their first choices, every answer correct);
 * - at the observation (`# at: observe`): at its place the landmark's scene opens and is played to its
 *   `-> observe ->` (openLandmarkObservation), and the encounter starts there under the observation's own rule
 *   (getObservationSceneAvailability); after the scene the observation goes on.
 * The encounters that run before it in the same moment are played with their first choices. Free time never starts one.
 */
/** The inserted scene of the city (a journey's scene, written for every city, is none: it has no landmark of its own). */
const cityScene = (id: string, cityId: string) => insertedScenes().find((item) => item.id === id && item.cityId === cityId);

/**
 * Debug's 「場面の確認」 of an encounter: startInsertedScene, except that a landmark whose scene was played (Debug's cleared city)
 * cannot be departed to again, so its scene is opened as 「場面から始める」 opens it (its map event's occasion, played through to the
 * scene; 2026-11-30, the scenes after a main part). Tests that meet an encounter by its moment keep startInsertedScene, which
 * refuses it.
 */
export function startDebugInsertedScene(state: GameState, sceneId: string, ticket: number): GameState {
  try {
    return startInsertedScene(state, sceneId, ticket);
  } catch (error) {
    const encounter = cityScene(sceneId, state.currentCityId);
    const landmarkId = encounter && sceneLandmarkId(encounter);
    if (!landmarkId || observedLandmarkOfScene(sceneId) || !state.seenSceneIds.includes(landmarkSceneId(landmarkId) ?? "")) throw error;
    return startOccasionScene(state, landmarkId, sceneId, [], ticket);
  }
}

export function startInsertedScene(state: GameState, sceneId: string, ticket: number): GameState {
  const encounter = cityScene(sceneId, state.currentCityId);
  const landmarkId = encounter && sceneLandmarkId(encounter);
  // Met from the landmark's observation (`# at: observe`; docs/17 stage 3a).
  const observes = !!observedLandmarkOfScene(sceneId);
  const unmetRule = (at: GameState) => {
    const when = sceneById(sceneId)?.when;
    const unmet = when ? unmetConditionLabels(at, when) : [];
    return `この進行状態では交流を始められません。必要な進行や品物を確認してください。${unmet.length ? `入場の条件を満たしていません：${unmet.join("、")}` : ""}`;
  };
  if (encounter && !landmarkId) throw new Error(`この場面は観光地の場面の時点の場面ではありません（${sceneId}）。時点を開く操作で流してください。`);
  if (landmarkId && !observes) {
    // The landmark's scene (its guide, its observation's scenes, its quiz) and the scenes after it are played with correct
    // answers and their first choices until this one starts.
    const next = untilScene(departToLandmark(state, landmarkId, ticket), sceneId, ticket);
    if (next.activeScene?.sceneId !== sceneId) throw new Error(unmetRule(next));
    return validateGameState(next);
  }
  let observing = openLandmarkObservation(state, observedLandmarkOfScene(sceneId)!, ticket);
  let next = startObservationScene(observing, sceneId, observing.revision, () => ticket);
  // A scene whose condition an earlier scene of the same observation meets (the Galleria's ticket talk after its wish): the
  // observation's scenes before it are played with their first choices, as play meets them, until it starts.
  const atObservation = (current: GameState) => current.activeScene?.call === "observe";
  for (let count = 0; next.activeScene?.sceneId !== sceneId && count < 20; count++) {
    if (!atObservation(next)) observing = playSceneFirstChoice(next, ticket);
    else {
      const earlier = nextObservationScene(observing);
      if (!earlier || earlier === sceneId) break;
      observing = playSceneFirstChoice(act(observing, (current) => proceedFromObservation(current, current.revision, () => ticket), "観察の「進む」"), ticket);
    }
    next = atObservation(observing) ? startObservationScene(observing, sceneId, observing.revision, () => ticket) : observing;
  }
  // The observation reads the rule's `when`; Debug names what is missing.
  if (next.activeScene?.sceneId !== sceneId) throw new Error(unmetRule(observing));
  return validateGameState(next);
}

/**
 * 「場面から始める」 (the unified event design 4.8, decision 6 (a)): open the landmark's scene the ordinary way
 * (from the map when it shows there, else as its map event opens it: openMapEventScene) and play it with the real functions — the
 * first selectable choice, correct answers, the observation's 「進む」 — until the scene `from` starts. `prep`: scenes
 * played first (each at its own moment, also with the real functions), for the items `from` needs. Without `from`, it
 * stops at the occasion's first stop. When `from` does not come, it says which parts of its condition are false and
 * which scenes give the items they name.
 */
export function startOccasionScene(state: GameState, landmarkId: string, from: string | undefined, prep: readonly string[], ticket: number): GameState {
  let current = state;
  const cityNameJa = (cityId: string) => getCities().find((city) => city.id === cityId)?.nameJa ?? cityId;
  for (const id of prep) {
    // prep= plays the city's own scenes (an earlier city's scene, and the items it gives, are not played here).
    const owner = insertedScenes().find((item) => item.id === id)?.cityId;
    if (owner && owner !== current.currentCityId)
      throw new Error(`prep= の ${id} は${cityNameJa(owner)}の場面です。prep= は同じ都市（${cityNameJa(current.currentCityId)}）の場面だけを流します。`);
    current = untilScene(startInsertedScene(current, id, ticket), id, ticket);
    current = playSceneFirstChoice(current, ticket);
    for (let step = 0; isSceneOpen(current) && step < MAX_STEPS; step++) current = playOccasionStep(current, ticket);
  }
  const sceneId = landmarkSceneId(landmarkId);
  if (!sceneId) throw new Error(`観光地 ${landmarkId} の場所には、地図が始める場面がありません。`);
  const mode = [WALK_MODE_ID, ...getTransportModes(current.currentCityId).map((item) => item.id)]
    .find((item) => getTravelEventAvailability(current, sceneId, item).available);
  let next = mode ? act(current, (s) => beginTravelEvent(s, sceneId, mode, s.revision, () => ticket), `${landmarkId} へ出発`)
    : openMapEventScene(current, sceneId, ticket);
  if (!from) return validateGameState(next);
  for (let step = 0; next.activeScene?.sceneId !== from; step++) {
    if (!isSceneOpen(next) || step > MAX_STEPS) {
      const rule = sceneById(from)?.when;
      const unmet = rule ? unmetConditionLabels(next, rule) : [];
      // An item of an earlier city: Debug starts without it, and prep= plays only this city's scenes (the item design §2.7).
      const earlier = rule ? otherCityItemsMissing(next, rule) : [];
      const givers = insertedScenes().filter((item) => item.cityId === next.currentCityId && rule && (item.done.items ?? []).some((itemId) => JSON.stringify(rule).includes(`"${itemId}"`)))
        .map((item) => item.id);
      throw new Error(`場面 ${from} はこの時点で始まりませんでした。${unmet.length ? `偽の部品：${unmet.join("、")}。` : ""}` +
        `${earlier.length ? `${earlier.map((item) => `${item.cityNameJa}の品物 ${item.itemId} ${item.statusJa}こと`).join("、")}が要ります` +
          "（Debug は前の都市を本筋（到着・クイズ（観光地の場面。案内と観察を含む）・フィナーレと、エピローグの後に次の都市へ進む旅行編ではエピローグ）に沿って遊んでから始まるので、デート・差し込み・道中交流でしかもらえない品物や、" +
          "選択肢で渡した・使った記録はないことがあります。prep= は同じ都市の場面だけを流します）。" : ""}` +
        `${givers.length ? `品物をくれる場面：${givers.join("、")}（prep= で先に流せます）。` : ""}`);
    }
    next = playOccasionStep(next, ticket);
  }
  return validateGameState(next);
}

/** One step of an occasion as a player would take it (Debug's 「場面から始める」). */
function playOccasionStep(state: GameState, ticket: number): GameState {
  if (state.occasion?.logo) return logoStep(state);
  if (state.activeScene) {
    const active = state.activeScene;
    const called = sceneCallStep(state);
    if (called) return called;
    const choice = active.frame.choices.find((item) => getSceneOptionAvailability(state, item.index).available);
    if (choice) return act(state, (current) => chooseScene(current, choice.index, current.revision), "交流の選択");
    return act(state, (current) => continueAfterScene(current, sceneCanFinish(current) ? finishScene(current, current.revision)
      : advanceScene(current, current.revision), () => ticket), "交流を進める");
  }
  if (state.occasion?.romanceEnding) return act(state, (current) => closeRomanceEnding(current, current.revision, () => ticket), "「交際開始」");
  throw new Error("この時点を進められませんでした。");
}

/** A scene of the city's shop (`# at: shop …`, gone into from free time; 2026-11-30: a shop scene's mini-game opens through it). */
export function isShopScene(sceneId: string): boolean {
  return !!sceneById(sceneId)?.at.some((at) => "shop" in at);
}

/**
 * A shop scene as a player meets it: the state meets the scene's own condition (as startHotelInsertScene does), free time's
 * 「店に入る」 opens the shop's moment, and the scenes before it are played with their first choices until it starts. Stops with
 * a message when its condition cannot be met or it does not start.
 */
export function startShopScene(state: GameState, sceneId: string, ticket: number): GameState {
  const scene = sceneById(sceneId);
  if (!scene || !isShopScene(sceneId)) throw new Error(`${sceneId} は店の場面（# at: shop）ではありません。`);
  if (!sceneRunsIn(scene, state.currentCityId))
    throw new Error(`${sceneId} は${scene.cityId ? getCities().find((city) => city.id === scene.cityId)?.nameJa ?? scene.cityId : `旅行編 ${scene.journeyId}`}の場面です。`);
  let current = scene.when ? withCondition(state, scene.when) : state;
  const unmet = scene.when ? unmetConditionLabels(current, scene.when) : [];
  if (unmet.length) throw new Error(`店の場面 ${sceneId} の条件をDebugでは満たせません：${unmet.join("、")}`);
  current = enterShop(validateGameState(current), current.revision, () => ticket);
  for (let step = 0; current.activeScene?.sceneId !== sceneId; step++) {
    if (!isSceneOpen(current) || step > MAX_STEPS) throw new Error(`店の場面 ${sceneId} は店に入った時点で始まりませんでした（条件が合わないか、先の場面が終わらせました）。`);
    current = playOccasionStep(current, ticket);
  }
  return validateGameState(current);
}

/** A scene of the hotel's moment (`# at: hotel …`: an insert before or after the night, not a landmark scene's). */
export function isHotelInsert(sceneId: string): boolean {
  return !!sceneById(sceneId)?.at.some((at) => "hotel" in at);
}

/** A scene of a city's arrival moment (`# at: arrive <city>`), after or before the arrival is read. */
export function isArrivalInsert(sceneId: string): boolean {
  return !!sceneById(sceneId)?.at.some((at) => "arrive" in at);
}

/**
 * The arrival moment played as settleArrival plays it (its logo, its scenes with their first choices), but
 * stopped where the scene starts; throws when the moment ends without it (its condition unmet, or it ran already).
 */
function arrivalUntil(initial: GameState, sceneId: string, ticket: number): GameState {
  let state = initial;
  for (let line = 0; state.activeScene?.sceneId !== sceneId; line++) {
    if (!(state.occasion?.kind === "arrive" && state.activeScene) || line > MAX_STEPS)
      throw new Error(`到着の時点の場面 ${sceneId} は、到着の時点で始まりませんでした（条件が合わないか、もう流れました）。`);
    state = sceneStep(state, ticket);
  }
  return validateGameState(state);
}

/**
 * A scene of a city's arrival moment (`# at: arrive <city>`; Egypt's stall in Khan el-Khalili, where the boat is haggled
 * for, 2026-12-07): the city reached as cityStart reaches it (earlier cities cleared and left, a round trip's way there, the
 * journey's new game), its arrival played until the scene starts.
 */
export function startArrivalInsertScene(cityId: string, sceneId: string, ticket: number): GameState {
  if (!isArrivalInsert(sceneId)) throw new Error(`${sceneId} は到着の時点（# at: arrive）の場面ではありません。`);
  return startOfCity(cityId, new Set(), undefined, (state) => arrivalUntil(state, sceneId, ticket));
}

/** A scene of a city's departure moment (`# at: depart <city>`), before or after the leaving itself. */
export function isDepartInsert(sceneId: string): boolean {
  return !!sceneById(sceneId)?.at.some((at) => "depart" in at);
}

/**
 * A scene of a city's departure moment (`# at: depart <city>`; Egypt's sleeper south, where the letter is read by its
 * light, 2026-12-07), from `state` in its city: the records its own `when:` reads are set (withCondition); a city that is
 * left only once cleared is cleared first (its epilogue read; a round trip's city is left from where it is); then the
 * departure opens as on the map, and the moment's scenes before it are played with their first choices until it starts.
 */
export function startDepartInsertScene(state: GameState, sceneId: string, ticket: number): GameState {
  const scene = sceneById(sceneId);
  if (!scene || !isDepartInsert(sceneId)) throw new Error(`${sceneId} は出発の時点（# at: depart）の場面ではありません。`);
  const needed = scene.when ? [scene.when] : [];
  let current = needed.reduce(withCondition, state);
  const unmet = needed.flatMap((condition) => unmetConditionLabels(current, condition));
  if (unmet.length) throw new Error(`出発の時点の場面 ${sceneId} の条件をDebugでは満たせません：${unmet.join("、")}`);
  current = validateGameState(current);
  if (!canDepart(current)) current = clearCity(current);
  current = advanceOccasion(departToNextCity(current, current.revision), () => ticket);
  for (let step = 0; current.activeScene?.sceneId !== sceneId; step++) {
    if (!isSceneOpen(current) || step > MAX_STEPS)
      throw new Error(`出発の時点の場面 ${sceneId} は出発の時点で始まりませんでした（条件が合わないか、先の場面が終わらせました）。`);
    current = playOccasionStep(current, ticket);
  }
  return validateGameState(current);
}

/**
 * The city's last map scene (cityFinaleSceneId) this scene is, or whose `# then:` opens it (its epilogue; docs/17 stage 2c-3b), or
 * at whose scene or epilogue it runs (`# at: scene <the last scene>`, `# at: scene <its epilogue>`; docs/17 stage 2c-3a).
 */
function finaleOfScene(sceneId: string): string | undefined {
  const scene = sceneById(sceneId);
  const finale = scene?.cityId ? cityFinaleSceneId(scene.cityId) : undefined;
  if (!scene || !finale) return undefined;
  const then = sceneById(finale)?.then;
  const own = (id: string) => id === finale || (!!then && "scene" in then && then.scene === id);
  return own(sceneId) || scene.at.some((at) => "scene" in at && own(at.scene)) ? finale : undefined;
}

/**
 * The city's last map scene, the epilogue its `# then:` opens, or a scene at either (`# at: scene <the last scene>`,
 * `# at: scene <the epilogue>`): it opens as the last map scene is played.
 */
export function isFinaleInsert(sceneId: string): boolean {
  return !!finaleOfScene(sceneId);
}

/**
 * The city's last map scene or a scene at it (`# at: scene <the last scene>`; Egypt's Luxor, where the temple is walked before
 * the captain's questions), the epilogue it opens or a scene at that (`# at: scene <the epilogue>`; Luxor's keel rubbing), from
 * `state` in its city: the records its own `when:` reads are set (withCondition);
 * every earlier map scene of the city is played (playCityToFinaleResult, stopped before the last); then the last one's map event is
 * begun as on the map, and its moment (its scenes with their first choices) is played until the scene starts.
 */
export function startFinaleInsertScene(state: GameState, sceneId: string, ticket: number): GameState {
  const scene = sceneById(sceneId);
  if (!scene || !isFinaleInsert(sceneId))
    throw new Error(`${sceneId} は都市の最後の場面・その後のエピローグでも、その時点（# at: scene <最後の場面かエピローグ>）の場面でもありません。`);
  // The last map scene's own when: (its earlier map scenes done) is met by playing them below, as on the map: set directly, they
  // would be done without what their # on_done: gives (an item; the save check holds it).
  const needed = scene.when && sceneId !== cityFinaleSceneId(state.currentCityId) ? [scene.when] : [];
  let current = needed.reduce(withCondition, state);
  const unmet = needed.flatMap((condition) => unmetConditionLabels(current, condition));
  if (unmet.length) throw new Error(`フィナーレの時点の場面 ${sceneId} の条件をDebugでは満たせません：${unmet.join("、")}`);
  current = playCityToFinaleResult(validateGameState(current), { beforeFinale: true });
  const finale = cityFinaleSceneId(current.currentCityId);
  if (!finale || nextMapScene(current) !== finale) throw new Error(`${current.currentCityId} のフィナーレを始められませんでした。`);
  const from = current;
  const mode = [WALK_MODE_ID, ...getTransportModes(from.currentCityId).map((item) => item.id)]
    .find((item) => getTravelEventAvailability(from, finale, item).available);
  if (!mode) throw new Error(`フィナーレ ${finale} へ地図から出発できませんでした。`);
  current = act(current, (now) => beginTravelEvent(now, finale, mode, now.revision, () => ticket), `フィナーレ ${finale} へ出発`);
  for (let step = 0; current.activeScene?.sceneId !== sceneId; step++) {
    if (step > MAX_STEPS || !isSceneOpen(current))
      throw new Error(`フィナーレの時点の場面 ${sceneId} はフィナーレの時点で始まりませんでした（条件が合わないか、先の場面が終わらせました）。`);
    current = playOccasionStep(current, ticket);
  }
  return validateGameState(current);
}

/**
 * Debug's records for a condition a scene needs (its `when:`, or a `cond("…")` its story reads), set directly as Debug sets
 * the relationship: a date played, a flag, a scene seen or completed, the night (the clock moved on to 18:00), the day (the clock set
 * to the morning's 9:00, when it is not day). Any other leaf, and a `not`, is left as it is (the caller names what stays
 * unmet). `any` and `atLeast` take their children in order.
 */
/** The time-of-day parts of a condition that must all hold (`time day|night`, alone or inside `all`). */
const timeParts = (condition: Condition): Condition[] =>
  "all" in condition ? condition.all.flatMap(timeParts) : "time" in condition ? [condition] : [];

function withCondition(state: GameState, condition: Condition): GameState {
  if ("all" in condition) return condition.all.reduce(withCondition, state);
  if ("any" in condition) {
    for (const child of condition.any) {
      const next = withCondition(state, child);
      if (meets(next, child)) return next;
    }
    return state;
  }
  if ("atLeast" in condition) {
    let next = state;
    for (const child of condition.atLeast.of) {
      if (condition.atLeast.of.filter((item) => meets(next, item)).length >= condition.atLeast.count) break;
      next = withCondition(next, child);
    }
    return next;
  }
  if ("not" in condition || meets(state, condition)) return state;
  const add = (list: readonly string[], id: string) => (list.includes(id) ? [...list] : [...list, id]);
  if ("datePlayed" in condition) return { ...state, playedDateIds: add(state.playedDateIds, condition.datePlayed) };
  if ("flag" in condition) return { ...state, storyProgress: { ...state.storyProgress, flags: add(state.storyProgress.flags, condition.flag) } };
  if ("sceneSeen" in condition) return { ...state, seenSceneIds: add(state.seenSceneIds, condition.sceneSeen) };
  if ("sceneDone" in condition) return { ...state, seenSceneIds: add(state.seenSceneIds, condition.sceneDone),
    doneSceneIds: add(state.doneSceneIds, condition.sceneDone) };
  if ("time" in condition && condition.time === "night")
    return { ...state, travel: { ...state.travel, minute: Math.max(state.travel.minute, NIGHT_START) } };
  if ("time" in condition && condition.time === "day" && getTimePeriod(state.travel.minute) !== "day")
    return { ...state, travel: { ...state.travel, minute: DAY_START } };
  return state;
}

/**
 * Debug's records for a date that follows a deferral (needsDeferred: her answer, a reassurance), set directly as Debug sets
 * the relationship: the city's confession played and deferred, at the stage it needs, after the ordinary dates a confession counts (the
 * city's first ones recorded as played, as many as are missing), so Debug's relationship values alone decide her answer
 * (deferralAnswer). Then the parts of the date's own `when` Debug can set (withCondition: the reassurance played, the day).
 */
function withDeferral(state: GameState, date: DateDefinition): GameState {
  if (state.endingReached) throw new Error("交際エンディングの後は、保留の後の場面を開けません。");
  const own = dates.filter((item) => item.chapterId === state.currentCityId);
  const confession = own.find((item) => item.kind === "confession");
  if (!confession) throw new Error("この都市には告白のデートがないため、保留の後の場面を開けません。");
  const ordinary = missingCountedDates(state);
  const deferred: GameState = state.confessionStatus === "deferred" ? state : {
    ...state, confessionStatus: "deferred", lastRejectedDateCount: null, recoveryAfterRejection: false,
    romanceStage: Math.max(state.romanceStage, confession.minRomanceStage) as GameState["romanceStage"],
    playedDateIds: [...new Set([...state.playedDateIds, ...ordinary, confession.id])],
  };
  return date.when ? withCondition(deferred, date.when) : deferred;
}

/**
 * The current city's first ordinary dates not played yet, as many as a confession still counts (minCompletedDates at the
 * save's level, difficulty.ts confessionThresholds, less the completed ones); `keep` leaves a date out (one its story asks about).
 */
function missingCountedDates(state: GameState, keep: (dateId: string) => boolean = () => true): string[] {
  const missing = Math.max(0, confessionThresholds(state).minCompletedDates - completedDateCount(state));
  return dates.filter((item) => item.chapterId === state.currentCityId && item.kind === "normal" && !state.playedDateIds.includes(item.id) && keep(item.id))
    .slice(0, missing).map((item) => item.id);
}

/**
 * Debug's records for a confession date (2026-11-16: to see each of her answers without playing the city's dates first), set
 * directly as Debug sets the relationship: the stage it needs (its minRomanceStage, when the state's is lower) and the ordinary dates a
 * confession counts (missingCountedDates, the dates its story asks about with `cond("date …")` left out), so that Debug's
 * relationship values alone decide her answer (confessionResult: accepted, deferred or rejected, never by chance). Then the parts
 * of the date's own `when` Debug can set (withCondition: the night).
 */
function withConfession(state: GameState, date: DateDefinition): GameState {
  if (state.endingReached) throw new Error("交際エンディングの後は、告白のデートを開けません。");
  const read = scenes.find((scene) => scene.main && "date" in scene.main && scene.main.date === date.id)?.conds ?? [];
  const asked = (dateId: string) => read.some((text) => new RegExp(`(?:^|\\s)date ${dateId}(?:\\s|$)`, "u").test(text));
  const ordinary = missingCountedDates(state, (dateId) => !asked(dateId));
  const ready: GameState = { ...state, romanceStage: Math.max(state.romanceStage, date.minRomanceStage) as GameState["romanceStage"],
    playedDateIds: [...new Set([...state.playedDateIds, ...ordinary])] };
  return date.when ? withCondition(ready, date.when) : ready;
}

/**
 * Debug's opener of a hotel-moment insert (a scene with `# at: hotel …`; the mini-games' content test and 「ミニゲームの見本」):
 * the records its own `when:` reads are set (withCondition), and `conds` too (texts of the `cond("…")` its story reads, for
 * one of its branches); then 「休む」 opens the hotel's moment as on the map, and the moment's scenes before it are played with
 * their first choices until it starts. Stops with a message when its condition cannot be met or it does not start.
 */
export function startHotelInsertScene(state: GameState, sceneId: string, ticket: number, conds: readonly string[] = []): GameState {
  const scene = sceneById(sceneId);
  if (!scene || !isHotelInsert(sceneId)) throw new Error(`${sceneId} は宿の時点（# at: hotel）の場面ではありません。`);
  if (!sceneRunsIn(scene, state.currentCityId))
    throw new Error(`${sceneId} は${scene.cityId ? getCities().find((city) => city.id === scene.cityId)?.nameJa ?? scene.cityId : `旅行編 ${scene.journeyId}`}の場面です。`);
  const needed = [scene.when, ...conds.map((text) => {
    if (!Object.hasOwn(sceneConditions.conditions, text)) throw new Error(`場面の条件が見つかりません: ${text}`);
    return sceneConditions.conditions[text];
  })].filter((condition): condition is Condition => condition !== undefined);
  let current = needed.reduce(withCondition, state);
  const unmet = needed.flatMap((condition) => unmetConditionLabels(current, condition));
  if (unmet.length) throw new Error(`宿の時点の場面 ${sceneId} の条件をDebugでは満たせません：${unmet.join("、")}`);
  current = validateGameState(current);
  const sleep = getTravelSleepOptions(current).find((option) => option.plan.ok);
  if (!sleep) throw new Error("ホテルへ帰って休めません。");
  current = act(current, (now) => sleepAtHotel(now, sleep.route.mode, now.revision, sleep.route.viaPlaceId ?? null, () => ticket), "休む");
  for (let step = 0; current.activeScene?.sceneId !== sceneId; step++) {
    if (!isSceneOpen(current) || step > MAX_STEPS)
      throw new Error(`宿の時点の場面 ${sceneId} は「休む」の時点で始まりませんでした（条件が合わないか、先の場面が終わらせました）。`);
    current = playOccasionStep(current, ticket);
  }
  return validateGameState(current);
}

/**
 * Start a date at its place with a saved reaction ticket. A date that follows a deferral (her
 * answer) starts after Debug's records of one (withDeferral), a confession after Debug's records of what it needs
 * (withConfession): Debug's relationship values decide her answer.
 */
export function startDateScene(state: GameState, dateId: string, ticket: number): GameState {
  const definition = dates.find((item) => item.id === dateId);
  const ready = definition?.needsDeferred ? withDeferral(state, definition)
    : definition?.kind === "confession" ? withConfession(state, definition)
    // An ordinary date whose when asks for a time of day (Luxor's dawn balloon, set off the night before): the clock there.
    : definition?.when ? timeParts(definition.when).reduce(withCondition, state) : state;
  const placed = atPlace(ready, scenePlaceId(state.currentCityId, dateId));
  const next = startDate(placed, dateId, () => ticket);
  if (!next.activeDate) {
    // Debug names the unmet parts of the date's when, and an until that has been reached.
    const date = dates.find((item) => item.id === dateId);
    const parts = [...(date?.when ? [date.when] : []), ...(date?.until ? [{ not: date.until }] : [])];
    const unmet = parts.length ? unmetConditionLabels(placed, { all: parts }) : [];
    throw new Error(`この進行状態ではデートを始められません。解放条件を確認してください。${unmet.length ? `デートの条件を満たしていません：${unmet.join("、")}` : ""}`);
  }
  return validateGameState(next);
}

/**
 * From after the city's finale (playFinale): its epilogue on screen (docs/17 stage 2c-3b), as play reaches it: the scenes before
 * it played with their first choices (a choice without a `# then:` first), and, where the epilogue waits (the sample's: its
 * last morning opens it), a night or two at the hotel.
 */
export function openEpilogueScene(initial: GameState): GameState {
  const settle = (start: GameState) => {
    let state = start;
    for (let step = 0; isSceneOpen(state) && !epilogueOnScreen(state); step++) {
      if (step > MAX_STEPS) throw new Error("エピローグの前の場面を終えられませんでした。");
      state = sceneStep(state, 0);
    }
    return state;
  };
  let state = settle(initial);
  for (let nights = 0; !epilogueOnScreen(state) && nights < 2; nights++) state = settle(restAtHotel(state));
  if (!epilogueOnScreen(state)) throw new Error("エピローグを開けませんでした。旅の進行を「フィナーレの後」にしてください。");
  return validateGameState(state);
}
