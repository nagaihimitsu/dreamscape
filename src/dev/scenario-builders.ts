/**
 * Development and test only: game states built with the real game functions.
 *
 * Unit tests, Debug (src/dev/debug-state.ts) and the E2E state shortcuts use
 * these builders, so a scene is prepared the same way everywhere. Progress is
 * made only through the domain functions the screens call (every action must
 * change the state, and a finished map event is settled like GameApp does);
 * every exported builder returns its state through validateGameState, and the
 * city builders stop with a message unless the finale cleared the city. Only
 * the scene openers and withRelationship/withClues set values directly, as
 * Debug always has: they place the player at the scene's place and set the
 * relationship and the clues found (only those the save check keeps).
 * Never imported by production code (scripts/dist-guard.ts checks the build).
 */
import { dates, episodes, getCities, getCityContent, getCityTours, getTour, landmarks, progression, sceneConditions, scenes, type DateDefinition, type QuizQuestion, type Tour } from "../content";
import { isTourOnlyPlace } from "../content/travel-schemas";
import { bookTour as bookTourOffer, continueTour, getTourOffers } from "../domain/tour";
import { getJourneyForCity, sceneRunsIn } from "../content/journeys";
import { advanceBattle, answerBattle, battleChoiceDisplay, battleDialogueStop, chooseBattle, getActiveBattleContent, selectReasoningClue, submitBattleEvidence } from "../domain/battle";
import { getNextEpisode, leaveBattleResult, startEpisode } from "../domain/chapter";
import { canDepart, departToNextCity } from "../domain/city-travel";
import { confessionThresholds } from "../domain/difficulty";
import {
  activeSceneEntry, advanceScene, chooseScene, continueAfterScene, sceneCanFinish, sceneVisitSlot, finishScene,
  getSceneOptionAvailability, insertedScenes, leaveBattleToFreeTime, nextObservationScene, proceedFromTourism, sceneLandmarkId, startObservationScene, visitedLandmarkOfEvent,
} from "../domain/scene";
import { advanceOccasion, closeRomanceEnding, completeArrivalLogo, enterShop, openEpilogue, openOccasion } from "../domain/occasion";
import { sceneById, sceneOption } from "../domain/scene-effects";
import { answerSceneQuiz, selectSceneClue, submitSceneEvidence } from "../domain/scene-quiz";
import { frameCall } from "../story/runtime";
import { isSceneOpen } from "../domain/game-state-schema";
import { hasObservation, landmarkParts } from "../content/tourism-schemas";
import { advanceCityEpilogue, chooseCityEpilogue, epilogueChoiceDisplay, isAuthoredEpilogueCity } from "../domain/epilogue";
import { completedDateCount, createGame, startDate, validateGameState, type GameState } from "../domain/game";
import {
  advanceTourismGuide, beginLandmarkGuide, chooseTourismGuide, clueRecordAllowed, getTourismAvailability, guideChoiceDisplay, openLandmarkVisit, openTourism,
  replayTourismGuide, startTourismBattle,
} from "../domain/tourism";

/** The first shown, choosable choice of the open guide (stage 3a: a guide may have choices), if any. */
const firstGuideChoice = (state: GameState) =>
  state.activeTourism?.frame?.choices.find((choice) => guideChoiceDisplay(state, choice.index).show === "open");
/** The first choosable choice of the open epilogue, if any. */
const firstEpilogueChoice = (state: GameState) =>
  state.activeEpilogue?.frame.choices.find((choice) => epilogueChoiceDisplay(state, choice.index).show === "open");
/** Go on in the open guide: its first choice when it shows choices, else its next line. */
const guideStep = (current: GameState) => {
  const choice = firstGuideChoice(current);
  return choice ? chooseTourismGuide(current, choice.index, current.revision) : advanceTourismGuide(current, current.revision);
};
/** Go on in the open epilogue: its first choice when it shows choices, else its next line. */
const epilogueStep = (current: GameState) => {
  const choice = firstEpilogueChoice(current);
  return choice ? chooseCityEpilogue(current, choice.index, current.revision) : advanceCityEpilogue(current, current.revision);
};
import {
  beginTravelEvent, finishTravelEventIfComplete, getTravelEventAvailability, getTravelSleepOptions, isCompletedTravelEvent, isTravelEventUnlocked, sleepAtHotel,
  waitForTravel,
} from "../domain/travel-game";
import { getTransportModes, WALK_MODE_ID } from "../content/transport";
import { minimumHomeFare } from "../domain/travel-routes";
import { getUsableRoutes } from "../domain/transport";
import { otherCityItemsMissing, unmetConditionLabels } from "./condition-explain";
import type { Condition } from "../content/condition-schemas";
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
export type EpisodePlayOptions = PlayOptions;
export interface CityPlayOptions extends EpisodePlayOptions {
  /** Called at each battle's result, before it is left. */
  onResult?: (state: GameState) => void;
  /** Stop in free time just before the finale would start (every earlier battle played), instead of at its result. */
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
 * One action in the open battle before its result: in the reasoning, a correct clue not chosen yet, else the submission (B/C);
 * a question's answer by `options.answer`; a conversation's first open choice; else the next line.
 */
function battleStep(state: GameState, options: PlayOptions = {}): GameState {
  const active = state.activeBattle!;
  const what = `クイズ ${active.battleId}（${active.phase}）`;
  const { battle, quiz } = getActiveBattleContent(active);
  if (active.phase === "reasoning") {
    const missing = battle.reasoning!.correctClueIds.find((clueId) => !active.reasoning!.selectedClueIds.includes(clueId));
    return missing !== undefined
      ? act(state, (current) => selectReasoningClue(current, missing, current.revision), what, options)
      : act(state, (current) => submitBattleEvidence(current, current.revision), what, options);
  }
  if (active.phase === "question") {
    const optionId = (options.answer ?? correctAnswer)(quiz.questions[active.roundIndex], active.roundIndex);
    return act(state, (current) => answerBattle(current, optionId, current.revision), what, options);
  }
  if (active.phase === "dialogue" && battleDialogueStop(active) === "choices") {
    const choice = active.frame!.choices.find((item) => battleChoiceDisplay(state, item.index).show === "open");
    if (!choice) throw new Error(`${what}：選べる選択肢がありません。`);
    return act(state, (current) => chooseBattle(current, choice.index, current.revision), what, options);
  }
  return act(state, (current) => advanceBattle(current, current.revision), what, options);
}

/**
 * One action at the open scene's quiz or reasoning quiz (docs/17 stage 2), as battleStep plays a battle's: the answer by
 * `options.answer`, a correct clue not chosen yet, else the submission; on from the explanation, or into the call its frame
 * stops at. Null when the scene is at neither.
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
  if (active.call === "reasoning") {
    const missing = scene.reasoning!.correctClueIds.find((clueId) => !active.reasoning!.selectedClueIds.includes(clueId));
    return missing !== undefined
      ? act(state, (current) => selectSceneClue(current, missing, current.revision), what, options)
      : act(state, (current) => submitSceneEvidence(current, current.revision), what, options);
  }
  return act(state, (current) => advanceScene(current, current.revision), what, options);
}

/** Play the active battle to its result screen: correct evidence for B/C, answers by `options.answer`, a conversation's first open choice. */
export function playBattleToResult(initial: GameState, options: PlayOptions = {}): GameState {
  let state = initial;
  for (let step = 0; state.activeBattle?.phase !== "result"; step++) {
    const active = state.activeBattle;
    if (!active) throw new Error("クイズが始まっていません。");
    if (step > MAX_STEPS) throw new Error(`クイズ ${active.battleId} を結果まで進められませんでした。`);
    state = battleStep(state, options);
  }
  return validateGameState(state);
}

/** Read the open sightseeing guide line by line to its end. */
export function readGuide(initial: GameState, options: PlayOptions = {}): GameState {
  let state = initial;
  for (let line = 0; state.activeTourism?.phase === "guide"; line++) {
    if (line > MAX_STEPS) throw new Error(`観光案内 ${state.activeTourism.landmarkId} を読み終えられませんでした。`);
    state = act(state, guideStep, "観光案内", options);
  }
  return validateGameState(state);
}

/** From an opened guide or observation, go on to the landmark's quiz scene (read the guide first; the observation's 「クイズへ」). */
function tourismToQuiz(initial: GameState, options: EpisodePlayOptions): GameState {
  let state = initial;
  if (state.activeTourism?.phase === "guide") state = readGuide(state, options);
  if (state.activeTourism)
    state = act(state, (current) => startTourismBattle(current, current.revision), "観光地のクイズ", options);
  return state;
}

/**
 * Start the city finale (its scene; docs/17 stage 2c-3a) and play it like a player: the scenes before it with their first choices,
 * its quiz answered by `options.answer`, until its `# then: epilogue` has opened the epilogue (the scenes before the epilogue
 * played); a city whose epilogue another scene opens (the sample's) is back in free time.
 */
export function playFinale(state: GameState, episodeId: string, options: EpisodePlayOptions = {}): GameState {
  let current = act(state, (now) => startEpisode(now, episodeId), `フィナーレ ${episodeId} を始める`, options);
  for (let step = 0; isSceneOpen(current) && !current.activeEpilogue; step++) {
    if (step > MAX_STEPS) throw new Error(`フィナーレ ${episodeId} を終えられませんでした。`);
    current = sceneCallStep(current, options) ?? sceneStep(current, rollTickets.positive);
  }
  return current;
}

/** After the finale: the epilogue its then: opened read to its end, with the scenes after it (free time after the clear). */
const readOpenedEpilogue = (state: GameState) => (state.activeEpilogue ? readEpilogue(state) : settleScenes(state, 0));

/**
 * Play an opened landmark visit through like a player (docs/17 stage 2c-2): the guide read with its first choices, the
 * observation left with 「クイズへ」, the landmark's quiz scene (answers by `options.answer`) and the scenes after it with their
 * first choices (a choice without a `# then:` first), back to free time.
 */
function playVisit(initial: GameState, options: PlayOptions = {}): GameState {
  let state = initial;
  for (let step = 0; isSceneOpen(state); step++) {
    if (step > MAX_STEPS) throw new Error("観光地の訪問を終えられませんでした。");
    if (state.activeTourism) state = tourismToQuiz(state, options);
    else if (state.activeScene) state = sceneCallStep(state, options) ?? sceneStep(state, rollTickets.positive);
    else state = playOccasionStep(state, rollTickets.positive);
  }
  return state;
}

/** The landmark whose quiz a scene is (docs/17 stage 2c-2). */
function quizLandmark(sceneId: string) {
  const landmark = landmarks.find((item) => item.sceneId === sceneId);
  if (!landmark) throw new Error(`場面 ${sceneId} はどの観光地のクイズでもありません。`);
  return landmark;
}

/**
 * Open a landmark's quiz scene from its visit, as a player gets there (the guide read with its first choices, the observation
 * left with 「クイズへ」, the scenes before it played): the scene at its first line.
 */
export function openLandmarkScene(state: GameState, sceneId: string, options: PlayOptions = {}): GameState {
  const landmark = quizLandmark(sceneId);
  let current = act(state, (now) => openLandmarkVisit(now, landmark.id, false), `${landmark.id} を訪ねる（${sceneId}）`, options);
  for (let step = 0; current.activeScene?.sceneId !== sceneId; step++) {
    if (step > MAX_STEPS || !isSceneOpen(current)) throw new Error(`場面 ${sceneId} を始められませんでした。`);
    if (current.activeTourism) current = tourismToQuiz(current, options);
    else if (current.activeScene) current = sceneCallStep(current, options) ?? sceneStep(current, rollTickets.positive);
    else current = playOccasionStep(current, rollTickets.positive);
  }
  return validateGameState(current);
}

/** A landmark's quiz scene that is its own map event (a reasoning quiz B/C, a special), its visit opened as an episode's is and played through. */
export function playLandmarkScene(state: GameState, sceneId: string, options: PlayOptions = {}): GameState {
  const landmark = quizLandmark(sceneId);
  const opened = act(state, (current) => openLandmarkVisit(current, landmark.id, false), `${landmark.id} を訪ねる（${sceneId}）`, options);
  const played = playVisit(opened, options);
  if (!played.doneSceneIds.includes(sceneId)) throw new Error(`場面 ${sceneId} を終えられませんでした。`);
  return played;
}

/** The current city's next special on the map (a landmark's quiz scene that is its own map event: docs/17 stage 2c-2), if any. */
function nextSpecialScene(state: GameState): string | undefined {
  return getCityContent(state.currentCityId).travel.events.find((event) => event.category === "main" &&
    landmarks.some((landmark) => landmark.sceneId === event.id) && isTravelEventUnlocked(state, event.id) &&
    !isCompletedTravelEvent(state, event.id))?.id;
}

/**
 * Leave the battle's result screen and play the inserted scenes that follow it (a visit's `# priority: +N` / `after battle`
 * scenes) with their first choices, back to free time.
 */
function leaveResult(result: GameState, options: PlayOptions): GameState {
  return settleScenes(act(result, (current) => leaveBattleResult(current, current.revision), "クイズの結果を閉じる", options), 0);
}

/**
 * Leave the open battle's result screen as its button does, then play the inserted scenes that follow it with their first
 * choices (a choice without a `# then:` first), until no inserted scene is open: a map visit's +N scenes (Milan's Nora,
 * Tino and Rina) come there.
 */
export function leaveBattleResultAndScenes(result: GameState): GameState {
  return validateGameState(leaveResult(result, {}));
}

/**
 * Finish one main episode like a player: a landmark's episode its visit (guide, the quiz scene, the scenes after it); the
 * finale its scene and the epilogue it opens, read (docs/17 stage 2c-3a).
 */
export function finishEpisode(state: GameState, episodeId: string, options: EpisodePlayOptions = {}): GameState {
  if (episodes.find((item) => item.id === episodeId)?.kind === "city_finale")
    return validateGameState(readOpenedEpilogue(playFinale(state, episodeId, options)));
  const started = act(state, (current) => startEpisode(current, episodeId), `エピソード ${episodeId} を始める`, options);
  return validateGameState(playVisit(started, options));
}

/**
 * Play the current city's remaining specials (a landmark's quiz scene on the map) and episodes in the order the city
 * recommends, then the finale until its then: has opened the epilogue (playFinale); stops with a message if that finale did not
 * clear the city. With `beforeFinale`, stops before the finale.
 */
export function playCityToFinaleResult(initial: GameState, options: CityPlayOptions = {}): GameState {
  const cityId = initial.currentCityId;
  let state = initial;
  let nights = 0;
  for (let count = 0; ; count++) {
    if (count > 50) throw new Error(`${cityId} のフィナーレまで進められませんでした。`);
    const special = nextSpecialScene(state);
    const episode = special ? null : getNextEpisode(state);
    // A round trip's hub whose finale waits for its other city (Egypt's Cairo, after Luxor): the round trip there, that
    // city cleared, and the way back, as a player goes.
    const away = getCities().find((item) => item.id === cityId)?.roundTripCityId;
    if (!special && !episode && away && !state.completedCityIds.includes(away)) {
      const there = settleArrival(settleScenes(advanceOccasion(departToNextCity(state, state.revision), () => 0), 0));
      if (there.currentCityId !== away) throw new Error(`${cityId} から行き来の都市 ${away} へ出発できませんでした。`);
      state = departFromClearedCity(clearCity(there, options));
      if (state.currentCityId !== cityId) throw new Error(`${away} から ${cityId} へ戻れませんでした。`);
      continue;
    }
    // A quiz that waits on the hotel's night or morning scenes (Egypt's Cairo after Luxor: the letter's third reading before
    // the night, the swap the next morning): rest as a player does, a few nights at most.
    if (!special && !episode && nights < 3) {
      state = settleScenes(restAtHotel(state, options), 0);
      nights++;
      continue;
    }
    if (!special && !episode) throw new Error(`${cityId} に次のクイズがありません。`);
    nights = 0;
    if (options.beforeFinale && episode?.kind === "city_finale") return state;
    // A battle at a tour-only place is played on its tour, as in play (tour stage 2a): booked, the night, the visit, the way back.
    const tour = tourOf(state, special ?? episode!.id);
    if (tour) {
      state = playTour(state, tour.id, options);
      continue;
    }
    if (special || episode!.kind !== "city_finale") {
      state = special ? playLandmarkScene(state, special, options) : finishEpisode(state, episode!.id, options);
      continue;
    }
    state = playFinale(state, episode!.id, options);
    if (!state.completedCityIds.includes(cityId))
      throw new Error(`${cityId} のフィナーレ ${episode!.id} を終えましたが、都市クリアになっていません。`);
    return state;
  }
}

/** Clear the current city: every remaining quiz, the finale, and the epilogue its then: opens, read (and the scenes after it). */
export function clearCity(state: GameState, options: CityPlayOptions = {}): GameState {
  return validateGameState(readOpenedEpilogue(playCityToFinaleResult(state, options)));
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
      return act(state, (current) => advanceOccasion(chooseScene(current, choice.index, current.revision, () => ticket), () => ticket), "場面の選択");
  }
  return playOccasionStep(state, ticket);
}

/**
 * Play the scenes the running occasion shows (stage 4: after the finale, around an arrival, an epilogue, a night) with their
 * quizzes answered correctly and their first choices, a choice without a `# then:` first (so a scene that offers to move on or to
 * start the epilogue stays where it is), until none is open. Another scene that starts (a guide, a map battle, a date, an arrival
 * or an epilogue) is left open for its own player.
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
 * with their quizzes answered correctly and their first choices, an epilogue or an arrival read line by line, its
 * main parts as they start — until `stop(state)` holds (checked before each action, so a stop that already holds returns the
 * state as it is). For a state at a stage of the moment (a quiz's conversation, question, reasoning or result, the scene after
 * it: the E2E's saves to resume from). Throws when the moment ends or cannot go on before `stop`.
 */
export function playMomentUntil(initial: GameState, stop: (state: GameState) => boolean): GameState {
  let state = initial;
  for (let step = 0; !stop(state); step++) {
    if (step > MAX_STEPS) throw new Error("時点を止める所まで進められませんでした。");
    const epilogue = state.activeEpilogue;
    if (!state.occasion && !epilogue && !state.activeScene && !state.activeBattle)
      throw new Error("時点が終わりました（止める所に届きませんでした）。");
    state = state.activeScene || state.activeBattle ? sceneStep(state, 0)
      : epilogue ? act(state, (current) => advanceOccasion(epilogueStep(current), () => 0), "エピローグ")
        : playOccasionStep(state, 0);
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

/** Read the open city epilogue to its end (and the scenes after it). */
export function readEpilogue(initial: GameState): GameState {
  let state = initial;
  for (let line = 0; state.activeEpilogue; line++) {
    if (line > MAX_STEPS) throw new Error("エピローグを読み終えられませんでした。");
    state = act(state, (current) => advanceOccasion(epilogueStep(current), () => 0), "エピローグ");
  }
  return validateGameState(settleScenes(state, 0));
}

/** The cleared current city with its epilogue read (opened and read to its end now, unless already read): ready to depart. */
export function withEpilogueRead(state: GameState): GameState {
  return state.viewedEpilogueCityIds.includes(state.currentCityId) ? state : readEpilogue(openEpilogueScene(state));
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

/** The city's finale played, every earlier quiz of the city played (correct answers by default): its epilogue open (playFinale). */
export function cityFinaleResult(cityId: string, options: CityPlayOptions & { names?: Names } = {}): GameState {
  return playCityToFinaleResult(cityStart(cityId, options.names), options);
}

/**
 * Midway through a city: its start, then the first half of the quizzes before its finale (its landmarks' quiz scenes,
 * specials first, in the order the city recommends) played, back in free time.
 */
export function cityMidway(cityId: string, options: CityPlayOptions & { names?: Names } = {}): GameState {
  let state = cityStart(cityId, options.names);
  const before = landmarks.filter((landmark) => landmark.cityId === cityId && landmark.sceneId).length;
  for (let played = 0; played < Math.ceil(before / 2); played++) {
    const special = nextSpecialScene(state);
    const episode = special ? null : getNextEpisode(state);
    if ((!episode && !special) || episode?.kind === "city_finale") throw new Error(`${cityId} の途中まで進められませんでした。`);
    const tour = tourOf(state, special ?? episode!.id);
    state = tour ? playTour(state, tour.id, options)
      : special ? playLandmarkScene(state, special, options) : finishEpisode(state, episode!.id, options);
  }
  return validateGameState(state);
}

/** The city cleared and the epilogue its finale opens read: free time after the clear. */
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
 * Play a running tour's current step like a player: an event step's visit (the guide read with its first choices, the
 * observation's 「進む」, the scenes with their first choices, the battle to its result (`options.onResult` there) and 「ツアーを続ける」),
 * or a leg's moment (its scenes with their first choices and its narration; tour stages 2b, 3). Stops when the tour has moved past
 * the step (its next step's moment, or its end).
 */
function playTourStep(initial: GameState, options: CityPlayOptions = {}): GameState {
  let state = initial;
  const step = state.tour?.status === "running" ? state.tour.step : -1;
  for (let count = 0; state.tour?.status === "running" && state.tour.step === step; count++) {
    if (count > MAX_STEPS) throw new Error("ツアーの見学を終えられませんでした。");
    if (state.activeBattle?.phase === "result") {
      options.onResult?.(state);
      state = act(state, (current) => leaveBattleToFreeTime(current, current.revision, () => rollTickets.positive), "ツアーを続ける", options);
    } else if (state.activeBattle) state = playBattleToResult(state, options);
    else if (state.activeTourism?.phase === "guide") state = readGuide(state, options);
    else state = playOccasionStep(state, rollTickets.positive);
  }
  return state;
}

/** Play a tour of the current city through (tour stage 2a): booked if it is not, the night, every event step's visit, the way back. */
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
 * played until that step's visit opens (earlier steps played through: their visits, and a leg's scenes and narration with their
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
 * state (tourism.ts clueRecordAllowed: a scene gives it with `# clue:` or `# on_done: clue`, or its landmark was visited, where
 * its observation finds it). Throws the reason for one that is not; the clues already found stay.
 */
export function withClues(state: GameState, clueIds: readonly string[]): GameState {
  const refused = clueIds.find((id) => !clueRecordAllowed(state, id));
  if (refused !== undefined)
    throw new Error(`手がかり「${refused}」は、この状態では手がかり帳に記録できません（記録できるのは、場面が # clue:・# on_done: clue で渡す手がかりと、訪ねた観光地の手がかりです）。`);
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

/** The place where the map starts a scene: its map event's place, else the place of its landmark. */
function scenePlaceId(cityId: string, eventId: string | undefined, landmarkId: string | undefined): string {
  const { travel } = getCityContent(cityId);
  const event = travel.events.find((item) => item.id === eventId);
  const place = travel.places.find((item) => item.id === event?.placeId) ??
    travel.places.find((item) => landmarkId && item.landmarkIds?.includes(landmarkId));
  if (!place) throw new Error("この街に場面の地点が見つかりません。");
  return place.id;
}

/** Open a landmark's sightseeing guide at its place (re-read when the landmark was already visited). */
export function openTourismScene(state: GameState, landmarkId: string): GameState {
  const at = atPlace(state, scenePlaceId(state.currentCityId, undefined, landmarkId));
  let next = openTourism(at, landmarkId);
  if (next.activeTourism?.phase === "exploring") next = replayTourismGuide(next, next.revision);
  // A visited landmark without an observation (India's) has no observation to re-read the guide from: the guide opens
  // as its visit opens it (beginLandmarkGuide), and its end goes on to the landmark's battle.
  else if (!next.activeTourism && at.visitedLandmarkIds.includes(landmarkId) && getTourismAvailability(at, landmarkId).available &&
      landmarks.some((item) => item.id === landmarkId && !hasObservation(item)))
    next = beginLandmarkGuide(at, landmarkId);
  if (!next.activeTourism) throw new Error("この進行状態では場所を開けません。都市クリア後を選んでください。");
  return validateGameState(next);
}

/**
 * Open a quiz scene (Debug's クイズ; docs/17 stages 2c-2, 2c-3a): a landmark's from its visit (openLandmarkScene), the city
 * finale's from its map event after the city's earlier quizzes (startFinaleInsertScene; before the clear only).
 */
export function openQuizScene(state: GameState, sceneId: string, ticket: number): GameState {
  if (landmarks.some((item) => item.sceneId === sceneId)) return openLandmarkScene(state, sceneId);
  if (!finaleOfScene(sceneId)) throw new Error(`場面 ${sceneId} はクイズの場面（観光地の scene: かフィナーレの scene:）ではありません。`);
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

/**
 * From an opened guide or observation, on to the landmark's quiz scene (`quizSceneId`) as a player goes: the guide read, then
 * the observation's 「進む」, its scenes played with their first choices, until the quiz scene starts.
 */
function throughObservation(initial: GameState, ticket: number, quizSceneId: string): GameState {
  let state = initial;
  for (let step = 0; state.activeScene?.sceneId !== quizSceneId; step++) {
    if (step > MAX_STEPS) throw new Error("観察からクイズへ進めませんでした。");
    if (state.activeTourism?.phase === "guide") state = readGuide(state);
    else if (state.activeScene) state = playSceneFirstChoice(state, ticket);
    else if (state.activeTourism) state = act(state, (current) => proceedFromTourism(current, current.revision, () => ticket), "観察の「進む」");
    else throw new Error("観察からクイズへ進めませんでした。");
  }
  return state;
}

/** Depart from the map to the landmark's map event (its episode or special battle) by the first mode that can go now. */
function departToLandmark(initial: GameState, landmarkId: string, ticket: number): GameState {
  const { travel } = getCityContent(initial.currentCityId);
  const modes = [WALK_MODE_ID, ...getTransportModes(initial.currentCityId).map((mode) => mode.id)];
  const departure = (state: GameState) => {
    const event = travel.events.find((item) => visitedLandmarkOfEvent(item.id) === landmarkId &&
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
 * landmark's visit its rule names (the unified event design, stage 1):
 * - before the main part (a negative priority): depart to the landmark from the map (beginTravelEvent);
 * - after it (a positive priority): depart, play the landmark's battle to its result with the real
 *   functions (guides read, every answer correct) and leave it with 「街歩きへ」;
 * - while observing: at its place the landmark's observation opens (a first visit reads the guide)
 *   and the encounter starts there under the observation's own rule (getObservationSceneAvailability);
 *   after the scene the observation goes on.
 * The encounters that run before it in the same moment are played with their first choices. Free time never starts one.
 */
/** The inserted scene of the city (a journey's scene, written for every city, is none: it has no landmark of its own). */
const cityScene = (id: string, cityId: string) => insertedScenes().find((item) => item.id === id && item.cityId === cityId);

/**
 * Debug's 「場面の確認」 of an encounter: startInsertedScene, except that a landmark already visited (Debug's cleared city)
 * cannot be departed to again, so its visit is opened as 「場面から始める」 opens it (the visit without its map event, played
 * through to the scene; 2026-11-30, the scenes after a main part). Tests that meet an encounter by its moment keep
 * startInsertedScene, which refuses it.
 */
export function startDebugInsertedScene(state: GameState, sceneId: string, ticket: number): GameState {
  try {
    return startInsertedScene(state, sceneId, ticket);
  } catch (error) {
    const encounter = cityScene(sceneId, state.currentCityId);
    const landmarkId = encounter && sceneLandmarkId(encounter);
    if (!landmarkId || sceneVisitSlot(sceneId) === "observe" || !state.visitedLandmarkIds.includes(landmarkId)) throw error;
    return startOccasionScene(state, landmarkId, sceneId, [], ticket);
  }
}

export function startInsertedScene(state: GameState, sceneId: string, ticket: number): GameState {
  const encounter = cityScene(sceneId, state.currentCityId);
  const landmarkId = encounter && sceneLandmarkId(encounter);
  const slot = sceneVisitSlot(sceneId);
  const unmetRule = (at: GameState) => {
    const when = sceneById(sceneId)?.when;
    const unmet = when ? unmetConditionLabels(at, when) : [];
    return `この進行状態では交流を始められません。必要な進行や品物を確認してください。${unmet.length ? `入場の条件を満たしていません：${unmet.join("、")}` : ""}`;
  };
  if (encounter && !landmarkId) throw new Error(`この場面は観光地の訪問の場面ではありません（${sceneId}）。時点を開く操作で流してください。`);
  if (landmarkId && slot !== "observe") {
    let next = untilScene(departToLandmark(state, landmarkId, ticket), sceneId, ticket);
    if (slot === "after" && next.activeScene?.sceneId !== sceneId) {
      if (next.activeScene) throw new Error(unmetRule(next));
      const arrived = next;
      // The landmark's quiz scene played with correct answers and its first choices, then the scenes after it until this one.
      const afterQuiz = (atQuiz: GameState) => {
        let current = untilScene(atQuiz, sceneId, ticket);
        // The visit's parts its `order` puts after the quiz (Cairo's Khan el-Khalili observes after it), as play meets them.
        for (let step = 0; current.activeScene?.sceneId !== sceneId && isSceneOpen(current) && step < MAX_STEPS; step++)
          current = playOccasionStep(current, ticket);
        return current;
      };
      next = afterQuiz(tourismToQuiz(arrived, {}));
      // A scene whose condition a scene of the observation meets (Rina's crest room after the Galleria's wish): the visit
      // again, through its observation's scenes with their first choices, as play meets them.
      const quizSceneId = landmarks.find((item) => item.id === landmarkId)?.sceneId;
      if (next.activeScene?.sceneId !== sceneId && quizSceneId) next = afterQuiz(throughObservation(arrived, ticket, quizSceneId));
    }
    if (next.activeScene?.sceneId !== sceneId) throw new Error(unmetRule(next));
    return validateGameState(next);
  }
  const placed = atPlace(state, scenePlaceId(state.currentCityId, undefined, landmarkId));
  let observing = landmarkId ? openTourism(placed, landmarkId) : placed;
  if (observing.activeTourism?.phase === "guide") observing = readGuide(observing);
  let next = startObservationScene(observing, sceneId, observing.revision);
  // A scene whose condition an earlier scene of the same observation meets (the Galleria's ticket talk after its wish): the
  // observation's scenes before it are played with their first choices, as play meets them, until it starts.
  for (let count = 0; next.activeScene?.sceneId !== sceneId && count < 20; count++) {
    if (next.activeScene) observing = playSceneFirstChoice(next, ticket);
    else {
      const earlier = nextObservationScene(observing);
      if (!earlier || earlier === sceneId) break;
      observing = playSceneFirstChoice(act(observing, (current) => proceedFromTourism(current, current.revision, () => ticket), "観察の「進む」"), ticket);
    }
    next = observing.activeScene ? observing : startObservationScene(observing, sceneId, observing.revision);
  }
  // The observation reads the rule's `when`; Debug names what is missing.
  if (next.activeScene?.sceneId !== sceneId) throw new Error(unmetRule(observing));
  return validateGameState(next);
}

/**
 * 「場面から始める」 (the unified event design 4.8, decision 6 (a)): open the landmark's visit the ordinary way
 * (from the map when it shows there, else a visit without a map event) and play it with the real functions — the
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
  const placed = atPlace(current, scenePlaceId(current.currentCityId, undefined, landmarkId));
  const event = getCityContent(current.currentCityId).travel.events.find((item) => visitedLandmarkOfEvent(item.id) === landmarkId);
  const mode = event && [WALK_MODE_ID, ...getTransportModes(current.currentCityId).map((item) => item.id)]
    .find((item) => getTravelEventAvailability(current, event.id, item).available);
  let next = event && mode ? act(current, (s) => beginTravelEvent(s, event.id, mode, s.revision, () => ticket), `${landmarkId} へ出発`)
    : advanceOccasion({ ...placed, occasion: { kind: "visit", eventId: null, landmarkId,
      parts: landmarkParts(landmarks.find((item) => item.id === landmarkId)!).filter((part) => part !== "guide" || !placed.visitedLandmarkIds.includes(landmarkId)),
      ran: [], at: null, started: [] }, visitedLandmarkIds: placed.visitedLandmarkIds.includes(landmarkId) ? placed.visitedLandmarkIds : [...placed.visitedLandmarkIds, landmarkId] }, () => ticket);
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
          "（Debug は前の都市を本筋（到着・クイズ・フィナーレと、エピローグの後に次の都市へ進む旅行編ではエピローグ。観光の案内は読む）に沿って遊んでから始まるので、デート・差し込み・観光の案内・道中交流でしかもらえない品物や、" +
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
    if (choice) return act(state, (current) => chooseScene(current, choice.index, current.revision, () => ticket), "交流の選択");
    return act(state, (current) => continueAfterScene(current, sceneCanFinish(current) ? finishScene(current, current.revision)
      : advanceScene(current, current.revision), () => ticket), "交流を進める");
  }
  if (state.activeTourism?.phase === "guide") return act(state, guideStep, "観光案内");
  if (state.activeTourism) return act(state, (current) => proceedFromTourism(current, current.revision, () => ticket), "観察の「進む」");
  if (state.activeBattle?.phase === "result") return act(state, (current) => leaveBattleToFreeTime(current, current.revision, () => ticket), "クイズの結果を閉じる");
  if (state.activeBattle) return playBattleToResult(state);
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

/** A scene of the hotel's moment (`# at: hotel …`: an insert before or after the night, not a landmark visit's scene). */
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
 * left only once cleared is cleared and its epilogue read first (a round trip's city is left from where it is); then the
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
  if (!canDepart(current)) current = withEpilogueRead(clearCity(current));
  current = advanceOccasion(departToNextCity(current, current.revision), () => ticket);
  for (let step = 0; current.activeScene?.sceneId !== sceneId; step++) {
    if (!isSceneOpen(current) || step > MAX_STEPS)
      throw new Error(`出発の時点の場面 ${sceneId} は出発の時点で始まりませんでした（条件が合わないか、先の場面が終わらせました）。`);
    current = playOccasionStep(current, ticket);
  }
  return validateGameState(current);
}

/** The city finale whose scene this is, or at whose scene it runs (`# at: scene <the finale's scene>`; docs/17 stage 2c-3a). */
function finaleOfScene(sceneId: string) {
  const finaleOf = (id: string) => episodes.find((item) => item.kind === "city_finale" && item.sceneId === id);
  // The epilogue moment its finale's `# then: epilogue` opens (docs/17 stage 2c-3a; Luxor's keel rubbing, before the epilogue).
  const epilogueOf = (cityId: string) => episodes.find((item) => {
    const then = item.kind === "city_finale" && item.cityId === cityId && item.sceneId ? sceneById(item.sceneId)?.then : undefined;
    return !!then && "epilogue" in then;
  });
  const scene = sceneById(sceneId);
  const before = typeof scene?.priority === "number" && scene.priority < 0;
  return finaleOf(sceneId) ?? scene?.at.map((at) => ("scene" in at ? finaleOf(at.scene)
    : "epilogue" in at && before ? epilogueOf(at.epilogue) : undefined)).find((item) => !!item);
}

/**
 * A city finale's scene, a scene at it (`# at: scene <the finale's scene>`), or one before the epilogue its `# then: epilogue`
 * opens (`# at: epilogue <city>`, a negative priority): it opens as the finale is played.
 */
export function isFinaleInsert(sceneId: string): boolean {
  return !!finaleOfScene(sceneId);
}

/**
 * A city finale's scene or a scene at it (`# at: scene <the finale's scene>`; Egypt's Luxor, where the temple is walked before
 * the captain's questions) or before the epilogue it opens (`# at: epilogue <city>`; Luxor's keel rubbing, 2026-12-07), from
 * `state` in its city: the records its own `when:` reads are set (withCondition);
 * every earlier quiz of the city is played (playCityToFinaleResult, stopped before the finale); then the finale's map event is
 * begun as on the map, and its moment (its scenes with their first choices) is played until the scene starts.
 */
export function startFinaleInsertScene(state: GameState, sceneId: string, ticket: number): GameState {
  const scene = sceneById(sceneId);
  if (!scene || !isFinaleInsert(sceneId))
    throw new Error(`${sceneId} はフィナーレの場面でも、その時点（# at: scene <フィナーレの場面>）・その後のエピローグの前（# at: epilogue <都市>）の場面でもありません。`);
  const needed = scene.when ? [scene.when] : [];
  let current = needed.reduce(withCondition, state);
  const unmet = needed.flatMap((condition) => unmetConditionLabels(current, condition));
  if (unmet.length) throw new Error(`フィナーレの時点の場面 ${sceneId} の条件をDebugでは満たせません：${unmet.join("、")}`);
  current = playCityToFinaleResult(validateGameState(current), { beforeFinale: true });
  const finale = getNextEpisode(current);
  if (finale?.kind !== "city_finale") throw new Error(`${current.currentCityId} のフィナーレを始められませんでした。`);
  const from = current;
  const mode = [WALK_MODE_ID, ...getTransportModes(from.currentCityId).map((item) => item.id)]
    .find((item) => getTravelEventAvailability(from, finale.id, item).available);
  if (!mode) throw new Error(`フィナーレ ${finale.id} へ地図から出発できませんでした。`);
  current = act(current, (now) => beginTravelEvent(now, finale.id, mode, now.revision, () => ticket), `フィナーレ ${finale.id} へ出発`);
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
  const placed = atPlace(ready, scenePlaceId(state.currentCityId, dateId, undefined));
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
 * Open the cleared current city's epilogue (as from its finale result or the city's records; a city whose author starts
 * it with a then: epilogue, as that then: does). The scenes before it (stage 4) are played with their first choices.
 */
export function openEpilogueScene(state: GameState): GameState {
  const cleared = state.completedCityIds.includes(state.currentCityId);
  const next = cleared ? settleScenes(openEpilogue(state, isAuthoredEpilogueCity(state.currentCityId), () => 0), 0) : state;
  if (!next.activeEpilogue) throw new Error("エピローグは都市クリア後に開けます。旅の進行を「都市クリア後」にしてください。");
  return validateGameState(next);
}
