// Integration route through the whole Milan journey with the game's real Ink and domain functions
// (formerly qa/full-route.ts), each scene started the way a player starts it: from the title
// (newJourney), every sightseeing stop, special battle and the finale from the map
// (getTravelDestinations → beginTravelEvent, as TravelMenu → travelToEvent), the guide, observation,
// place encounters, the landmarks' quiz scenes and the finale's battle like TourismScreen, SceneScreen and BattleScreen, every action applied
// with applyPlayerAction as GameApp's commit applies it. Waiting or resting at the hotel (TravelActions)
// is only a fallback for a route that cannot start its next event: today every start fits on day 1.
// Two routes: skipped guides and wrong answers; read guides and correct answers, then the epilogue,
// every standard date and the three confession outcomes (the dates start directly with startDate).
// The specials B and C (their landmarks' quiz scenes; docs/17 stage 2c-2) open their guide on the first visit, so the read route also reads their guides.
import { describe, expect, it } from "vitest";
import { dates, episodes, getCityContent, landmarks } from "../../../src/content";
import { newJourney, relationshipAt, sceneCallStep, withRelationship, type PlayOptions } from "../../../src/dev/scenario-builders";
import { advanceBattle, answerBattle, getActiveBattleContent, getReasoningContext, selectReasoningClue, submitBattleEvidence } from "../../../src/domain/battle";
import { leaveBattleResult } from "../../../src/domain/chapter";
import {
  advanceScene, chooseScene, continueAfterScene, sceneCanFinish,
  finishScene, activeSceneEntry, getSceneOptionAvailability, proceedFromTourism,
} from "../../../src/domain/scene";
import { advanceCityEpilogue, startCityEpilogue } from "../../../src/domain/epilogue";
import { advanceDate, chooseDate, confessionResult, evaluateProgression, finishDate, startDate, validateGameState, type GameState } from "../../../src/domain/game";
import { advanceTourismGuide } from "../../../src/domain/tourism";
import { getTravelDestinations, getTravelWaitOptions } from "../../../src/domain/travel-destinations";
import { applyPlayerAction } from "../../../src/domain/player-action";
import { beginTravelEvent, getTravelEventAvailability, getTravelSleepOptions, sleepAtHotel, waitForTravel } from "../../../src/domain/travel-game";

const CITY = "milano";
const restore = (state: GameState) => validateGameState(JSON.parse(JSON.stringify(state)));
const roll = () => 0;

const mainEvents = getCityContent(CITY).travel.events.filter((event) => event.category === "main").map((event) => event.id);
// The specials: map events that are a landmark's quiz scene.
const specials = mainEvents.filter((id) => landmarks.some((landmark) => landmark.sceneId === id));
// The specials B and C first (they are open from the start), then the stops and the finale.
const route = [...specials, ...episodes.filter((episode) => episode.cityId === CITY).map((episode) => episode.id)];
/** Whether a scene is a landmark's quiz. */
const isQuizScene = (sceneId: string) => landmarks.some((landmark) => landmark.sceneId === sceneId);

/** Apply one player action as GameApp's commit does (applyPlayerAction), then save and restore. */
function act(state: GameState, change: (current: GameState) => GameState): GameState {
  const next = applyPlayerAction(state, change);
  expect(next, "the action changed nothing").not.toBe(state);
  return restore(next);
}

/** In free time: start the next event of the route from the map; when none can start, wait or rest at the hotel. */
function nextFromMap(s: GameState): GameState {
  const { candidates } = getTravelDestinations(s);
  for (const id of route) {
    const event = candidates.find((candidate) => candidate.id === id && candidate.available);
    const mode = event?.routes.find((item) => getTravelEventAvailability(s, id, item.mode).available)?.mode;
    if (mode) return act(s, (current) => beginTravelEvent(current, id, mode, current.revision, roll));
  }
  // The 待機 card's 「30分待つ」 (step by step, so no opening is waited past), while it can be waited.
  const wait = getTravelWaitOptions(s).find((option) => option.until === null && option.available);
  if (wait) return act(s, (current) => waitForTravel(current, wait.minutes, current.revision));
  const night = getTravelSleepOptions(s).find((option) => option.plan.ok);
  expect(night, "no way to start an event, wait or rest").toBeDefined();
  return act(s, (current) => sleepAtHotel(current, night!.route.mode, current.revision, night!.route.viaPlaceId ?? null));
}

/** One step of the active scene: its quiz's call (an answer, the evidence), the first usable choice, or go on. */
function encounterStep(s: GameState, options: PlayOptions): GameState {
  const call = sceneCallStep(s, options);
  if (call) return restore(call);
  const active = s.activeScene!;
  const event = activeSceneEntry(active);
  if (active.frame.choices.length) {
    const choice = active.frame.choices.find((item) => getSceneOptionAvailability(s, item.index).available);
    expect(choice, `${event.id}: no usable choice`).toBeDefined();
    return act(s, (current) => chooseScene(current, choice!.index, current.revision));
  }
  const finish = sceneCanFinish(s);
  return act(s, (current) => continueAfterScene(current, finish ? finishScene(current, current.revision) : advanceScene(current, current.revision), roll));
}

/** One step of the active battle: the evidence, an answer, or go on. */
function battleStep(s: GameState, allCorrect: boolean): GameState {
  const active = s.activeBattle!;
  const { battle, quiz } = getActiveBattleContent(active);
  if (active.phase === "reasoning") {
    // Evidence works without observing anything first.
    expect(getReasoningContext(s)!.claimText.length).toBeGreaterThan(0);
    let next = s;
    for (const id of [...battle.reasoning!.correctClueIds].reverse()) next = act(next, (current) => selectReasoningClue(current, id, current.revision));
    return act(next, (current) => submitBattleEvidence(current, current.revision));
  }
  if (active.phase === "question") {
    const question = quiz.questions[active.roundIndex];
    const answer = allCorrect ? question.correctOptionId : question.options.find((option) => option.id !== question.correctOptionId)!.id;
    return act(s, (current) => answerBattle(current, answer, current.revision));
  }
  return act(s, (current) => advanceBattle(current, current.revision));
}

function playMilano(allCorrect: boolean): GameState {
  let s = newJourney("milano", ["ユウ", "ミオ"]);
  const options: PlayOptions = allCorrect ? {} : { answer: (question) => question.options.find((option) => option.id !== question.correctOptionId)!.id };
  const quizzesSeen: string[] = [];
  const guidesOpened: string[] = [];
  for (let step = 0; !s.completedCityIds.includes(CITY); step++) {
    expect(step, "route stuck").toBeLessThan(4000);
    if (s.activeTourism?.phase === "guide") {
      const { landmarkId } = s.activeTourism;
      if (!guidesOpened.includes(landmarkId)) guidesOpened.push(landmarkId);
      s = act(s, (current) => advanceTourismGuide(current, current.revision));
    } else if (s.activeScene) {
      if (isQuizScene(s.activeScene.sceneId) && !quizzesSeen.includes(s.activeScene.sceneId)) quizzesSeen.push(s.activeScene.sceneId);
      s = encounterStep(s, options);
    }
    else if (s.activeTourism) s = act(s, (current) => proceedFromTourism(current, current.revision, roll));
    else if (s.activeBattle?.phase === "result") {
      // The finale's result screen: 戻る.
      s = act(s, (current) => leaveBattleResult(current, current.revision));
    } else if (s.activeBattle) {
      if (!quizzesSeen.includes(s.activeBattle.battleId)) quizzesSeen.push(s.activeBattle.battleId);
      s = battleStep(s, allCorrect);
    } else s = nextFromMap(s);
  }
  // Every quiz of the city, the specials B and C among them, started from the map.
  expect(quizzesSeen).toHaveLength(7);
  expect(quizzesSeen.slice(0, specials.length)).toEqual(specials);
  for (const sceneId of specials) {
    const landmarkId = landmarks.find((landmark) => landmark.sceneId === sceneId)!.id;
    // The first visit opens the special's guide like any sightseeing stop; reading it to the end completes it.
    expect(guidesOpened).toContain(landmarkId);
    expect(s.completedGuideIds).toContain(landmarkId);
  }
  // The Galleria's observation runs its fortune-teller encounter before the battle, even after wrong answers.
  expect(s.doneSceneIds).toContain("galleria_fortune");
  s = act(s, (current) => startCityEpilogue(current, CITY, current.revision));
  while (s.activeEpilogue) s = act(s, (current) => advanceCityEpilogue(current, current.revision));
  expect(s.viewedEpilogueCityIds).toContain(CITY);
  expect(s.playedDateIds).toHaveLength(0);
  return s;
}

/** Milan's reassurance is offered at night (2026-11-13: her answer follows on a later day). */
const atNight = (state: GameState): GameState => validateGameState({ ...state, travel: { ...state.travel, minute: 19 * 60 } });
function playDate(initial: GameState, id: string, amount = 9999, picks = [0, 0]): GameState {
  let n = 0;
  let s = startDate(initial, id, () => (n++ % 4 === 0 ? 0 : amount));
  expect(s.activeDate?.dateId).toBe(id);
  for (let tick = 0; s.activeDate; tick++) {
    expect(tick, `${id} stuck`).toBeLessThan(100);
    const frame = s.activeDate.frame;
    if (frame.choices.length) s = chooseDate(s, frame.choices[picks[s.activeDate.choiceCount] ?? 0].index, s.revision);
    else if (frame.ended) s = finishDate(s, s.revision);
    else s = advanceDate(s, s.revision);
  }
  return restore(s);
}

describe("full Milan route", () => {
  it("clears all seven quizzes from the map with wrong answers", () => {
    playMilano(false);
  });

  it("clears the city from the map with read guides, plays every standard date and reaches each confession outcome", () => {
    let s = playMilano(true);
    // At a deferral's values (2026-11-29: the values grow over more dates than one).
    const early = withRelationship(playDate(s, "milano_cafe_01", 5000), relationshipAt.deferred);
    expect(confessionResult(early)).toBe("deferred");
    const postponed = playDate(early, "milano_confession_01");
    expect(postponed.confessionStatus).toBe("deferred");
    expect(playDate(atNight(postponed), "milano_reassurance_01").endingReached).toBe(false);
    // Stage 2's values open the confession, below a deferral's (2026-11-29).
    const rejectedSeed = evaluateProgression(withRelationship(playDate(s, "milano_san_satiro_date_01", 0, [0, 2]), relationshipAt.stage2));
    expect(confessionResult(rejectedSeed)).toBe("rejected");
    expect(playDate(rejectedSeed, "milano_confession_01").confessionStatus).toBe("rejected");

    const normal = dates.filter((date) => date.kind === "normal" && date.chapterId === "milano");
    expect(normal).toHaveLength(12);
    for (const date of [...normal].reverse()) {
      s = playDate(s, date.id);
    }
    expect(confessionResult(s)).toBe("accepted");
    s = playDate(s, "milano_confession_01");
    expect(s.endingReached).toBe(true);
  });
});
