// The shape of a landmark's main part (unified event design stage 2b, 3.9 (a)(b), 4.8 「本筋の形の試験」),
// on a fictional test city (installTestCity): a landmark without a guide, without an observation, or
// with neither (the quiz scene starts on arrival; docs/17 stage 2c-2); map conditions (`when`) of all / any / atLeast, money,
// items and the romance; a played finale whose condition later turns false; the map condition checked
// once, on departing (decision 21).
import { afterEach, beforeEach, describe, expect, it } from "vitest";
import { episodes, landmarks, scenes } from "../content";
import { installTestCity } from "../dev/test-cities";
import { playBattleToResult, playMomentUntil, readGuide } from "../dev/scenario-builders";
import type { Condition } from "../content/condition-schemas";
import { isEpisodeUnlocked } from "./chapter";
import { isSceneOpen } from "./game-state-schema";
import { meets } from "./conditions";
import { proceedFromTourism } from "./scene";
import { createGame, validateGameState, type GameState } from "./game";
import { listPlayerActions } from "./player-action";
import { beginTravelEvent, finishTravelEventIfComplete, getTravelEventAvailability, isTravelEventUnlocked, isTravelEventVisible, startTravelEventScene } from "./travel-game";
import { cityContents } from "../content";

const EPISODE = "test_episode";
const LANDMARK = "test_landmark";
const FINALE = "test_finale";
const restore = (state: GameState) => validateGameState(JSON.parse(JSON.stringify(state)));
const landmark = () => landmarks.find((item) => item.id === LANDMARK)!;
/** The landmark's quiz scene (its `scene:`; docs/17 stage 2c-2). */
const QUIZ = "test_battle";
/** Play the running visit to its end: the quiz scene with correct answers and first choices, and the scenes after it. */
const playVisit = (state: GameState) => playMomentUntil(state, (current) => !isSceneOpen(current));
const episode = (id: string) => episodes.find((item) => item.id === id)!;
const event = (id: string) => cityContents.test_city.travel.events.find((item) => item.id === id)!;

/** A new game standing at the test city's hotel. */
function atTestCity(): GameState {
  const game = createGame();
  return validateGameState({ ...game, currentCityId: "test_city",
    travel: { ...game.travel, currentPlaceId: "test_hotel", hotelPlaceId: "test_hotel" } });
}
/** Depart from the map like GameApp (walking), settling a finished map event. */
const depart = (state: GameState, eventId: string) =>
  restore(finishTravelEventIfComplete(state, beginTravelEvent(state, eventId, "walk", state.revision, () => 0)));

describe("the shape of a landmark's main part (stage 2b)", () => {
  let cleanup: () => void;
  beforeEach(() => {
    cleanup = installTestCity();
  });
  afterEach(() => cleanup());

  it("opens the observation at once at a landmark without a guide, records the visit, and offers no guide", () => {
    delete landmark().guideStoryId;
    const visit = depart(atTestCity(), EPISODE);
    expect(visit.activeTourism).toMatchObject({ landmarkId: LANDMARK, phase: "exploring", storyState: null, frame: null });
    expect(meets(visit, { landmarkVisited: LANDMARK })).toBe(true);
    expect(listPlayerActions(visit).map((action) => action.kind)).not.toContain("guide_again");
    const quiz = restore(proceedFromTourism(visit, visit.revision, () => 0));
    expect(quiz.activeScene?.sceneId).toBe(QUIZ);
    const done = playVisit(quiz);
    expect(done.completedGuideIds).toEqual([]);
    expect(done.completedEpisodeIds).toContain(EPISODE);
  });

  it("goes from the guide straight to the quiz scene at a landmark without an observation", () => {
    landmark().observation = false;
    const visit = depart(atTestCity(), EPISODE);
    expect(visit.activeTourism?.phase).toBe("guide");
    const quiz = restore(readGuide(visit));
    expect(quiz.activeTourism).toBeNull();
    expect(quiz.activeScene?.sceneId).toBe(QUIZ);
    expect(quiz.completedGuideIds).toEqual([LANDMARK]);
    expect(meets(quiz, { landmarkVisited: LANDMARK })).toBe(true);
    // No observation to return to from the quiz.
    expect(listPlayerActions(quiz).map((action) => action.kind)).not.toContain("battle_observe");
  });

  it("starts the quiz scene on arrival at a landmark with neither, and records the visit", () => {
    delete landmark().guideStoryId;
    landmark().observation = false;
    const arrived = depart(atTestCity(), EPISODE);
    expect(arrived.activeTourism).toBeNull();
    expect(arrived.activeScene?.sceneId).toBe(QUIZ);
    expect(meets(arrived, { landmarkVisited: LANDMARK })).toBe(true);
    const done = playVisit(arrived);
    expect(done.completedEpisodeIds).toContain(EPISODE);
    expect(done.doneSceneIds).toContain(QUIZ);
  });

  it("reads all, any and atLeast, money, items and the romance in a finale's when; without when the current rule holds", () => {
    const finale = episode(FINALE);
    const base = atTestCity();
    // The specials: a landmark's quiz scene that is its own map event (docs/17 stage 2c-2).
    const specials = scenes.filter((scene) => scene.id.startsWith("test_special")).map((scene) => scene.id);
    // The current rule: the required episode (the specials are not required: a finale names them in its when).
    expect(isEpisodeUnlocked(base, finale)).toBe(false);
    expect(isEpisodeUnlocked({ ...base, completedEpisodeIds: [EPISODE] }, finale)).toBe(true);
    finale.requiredEpisodeIds = [];
    const cases: [Condition, Partial<GameState>, boolean][] = [
      [{ all: [{ sceneDone: QUIZ }, { sceneDone: specials[0] }] }, { doneSceneIds: [specials[0]] }, false],
      [{ all: [{ sceneDone: QUIZ }, { sceneDone: specials[0] }] }, { doneSceneIds: [specials[0], QUIZ] }, true],
      [{ any: [{ episodesCompleted: { city: "test_city", atLeast: 2 } }, { money: { atLeast: 3000 } }] }, { travelBudget: 3000 }, true],
      [{ any: [{ episodesCompleted: { city: "test_city", atLeast: 2 } }, { money: { atLeast: 3000 } }] }, { travelBudget: 2999 }, false],
      [{ atLeast: { count: 2, of: [...specials, QUIZ].map((id) => ({ sceneDone: id })) } }, { doneSceneIds: [specials[0]] }, false],
      [{ atLeast: { count: 2, of: [...specials, QUIZ].map((id) => ({ sceneDone: id })) } }, { doneSceneIds: [specials[0], QUIZ] }, true],
      [{ item: { id: "test_item", is: "held" } }, { inventory: { test_item: "held" } }, true],
      [{ item: { id: "test_item", is: "held" } }, { inventory: { test_item: "gifted" } }, false],
      [{ couple: true }, { confessionStatus: "accepted" }, true],
      [{ couple: true }, {}, false],
      [{ not: { couple: true } }, {}, true],
      [{ relationship: { axis: "affection", atLeast: 5 } }, { affection: 5 }, true],
    ];
    for (const [when, change, expected] of cases) {
      finale.when = when;
      expect(isEpisodeUnlocked({ ...base, ...change }, finale), JSON.stringify(when)).toBe(expected);
    }
    // A special's map condition is its scene's # when:, read the same way.
    const special = scenes.find((scene) => scene.id === specials[0])!;
    special.when = { money: { atLeast: 500 } };
    expect(isTravelEventUnlocked({ ...base, travelBudget: 499 }, specials[0])).toBe(false);
    expect(isTravelEventUnlocked({ ...base, travelBudget: 500 }, specials[0])).toBe(true);
  });

  it("records a finale and loads the save although its when turned false after it was played (4.2)", () => {
    const finale = episode(FINALE);
    finale.requiredEpisodeIds = [];
    finale.when = { money: { atLeast: 50 } };
    const rich = atTestCity();
    expect(isTravelEventVisible(rich, event(FINALE))).toBe(true);
    const result = playBattleToResult(depart(rich, FINALE));
    expect(result.completedCityIds).toContain("test_city");
    // Spending afterwards makes the condition false; the records stay and the save still loads.
    const spent = restore({ ...result, travelBudget: 10 });
    expect(meets(spent, finale.when)).toBe(false);
    expect(spent.completedEpisodeIds).toContain(FINALE);
  });

  it("checks the map condition once, on departing: money spent before the main part or while observing does not refuse it (decision 21)", () => {
    const normal = episode(EPISODE);
    normal.when = { money: { atLeast: 50 } };
    const start = { ...atTestCity(), travelBudget: 60 };
    expect(getTravelEventAvailability(start, EPISODE, "walk").available).toBe(true);
    // The state of a trip after an encounter before the main part spent 20 (activeScene.trip goes on here).
    const departed = { ...start, revision: start.revision + 1, travelBudget: 40,
      travel: { ...start.travel, currentPlaceId: event(EPISODE).placeId, activeEvent: { eventId: EPISODE, placeId: event(EPISODE).placeId, endMinute: start.travel.minute + 30 } } };
    expect(meets(departed, normal.when)).toBe(false);
    expect(getTravelEventAvailability({ ...departed, travel: { ...departed.travel, activeEvent: null } }, EPISODE, "walk").available).toBe(false);
    const opened = restore(startTravelEventScene(departed, EPISODE, () => 0));
    expect(opened.activeTourism?.landmarkId).toBe(LANDMARK);
    // While observing (as an encounter after observe would), money spent does not refuse the way on to the quiz scene either.
    normal.when = { money: { atLeast: 30 } };
    const observing = restore(readGuide(opened));
    expect(observing.activeTourism?.phase).toBe("exploring");
    const spent = restore({ ...observing, revision: observing.revision + 1, travelBudget: 20 });
    expect(meets(spent, normal.when)).toBe(false);
    const quiz = restore(proceedFromTourism(spent, spent.revision, () => 0));
    expect(quiz.activeScene?.sceneId).toBe(QUIZ);
  });
});
