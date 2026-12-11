// Integration route through the whole Milan journey with the game's real Ink and domain functions
// (formerly qa/full-route.ts), each scene started the way a player starts it: from the title
// (newJourney), every sightseeing stop, special and the finale from the map
// (getTravelDestinations → beginTravelEvent, as TravelMenu → travelToEvent), the landmarks' scenes (their guide, observation
// and quiz in them; docs/17 stage 3b), place encounters and the finale's scene like SceneScreen, every action applied
// with applyPlayerAction as GameApp's commit applies it. Waiting or resting at the hotel (TravelActions)
// is only a fallback for a route that cannot start its next event: today every start fits on day 1.
// Two routes: wrong answers; correct answers, then the epilogue,
// every standard date and the three confession outcomes (the dates, map scenes since docs/17 stage 4b, start directly as their
// map events open them: tests/fixtures/date-scene.ts).
// The specials B and C (their landmarks' quiz scenes; docs/17 stage 2c-2) read their guides in their scenes like any sightseeing stop.
import { describe, expect, it } from "vitest";
import { getCityContent, landmarks, scenes } from "../../../src/content";
import { cityDateSceneIds, landmarkOfMapScene, newJourney, relationshipAt, sceneCallStep, withRelationship, type PlayOptions } from "../../../src/dev/scenario-builders";
import {
  advanceScene, chooseScene, continueAfterScene, sceneCanFinish,
  finishScene, activeSceneEntry, getSceneOptionAvailability,
} from "../../../src/domain/scene";
import { confessionResult, evaluateProgression, validateGameState, type GameState } from "../../../src/domain/game";
import { getTravelDestinations, getTravelWaitOptions } from "../../../src/domain/travel-destinations";
import { applyPlayerAction } from "../../../src/domain/player-action";
import { beginTravelEvent, getTravelEventAvailability, getTravelSleepOptions, sleepAtHotel, waitForTravel } from "../../../src/domain/travel-game";
import { playDate as playDateScene } from "../../../tests/fixtures/date-scene";

const CITY = "milano";
const restore = (state: GameState) => validateGameState(JSON.parse(JSON.stringify(state)));
const roll = () => 0;

/** The dates: the map scenes neither a landmark's nor the city's last (src/content/map-scene-roles.ts; docs/17 stage 5). */
const dateIds = cityDateSceneIds(CITY);
/** The map's other scenes: the landmarks' and the finale. */
const mainEvents = getCityContent(CITY).travel.events.map((event) => event.id).filter((id) => !dateIds.includes(id));
// The landmarks' scenes among the map events (docs/17 stages 3c-1, 3c-2), and the specials among them: the ones with a reasoning quiz.
const landmarkScenes = mainEvents.filter((id) => !!landmarkOfMapScene(id));
const specials = landmarkScenes.filter((id) => scenes.some((scene) => scene.id === id && scene.reasoning));
// The specials B and C first, then the stops and the finale (the map scene of no landmark).
const route = [...specials, ...landmarkScenes.filter((id) => !specials.includes(id)), ...mainEvents.filter((id) => !landmarkScenes.includes(id))];
/** Whether a scene is a quiz: a map scene's (a landmark's, docs/17 stage 2c-2; the finale's, 2c-3a). */
const isQuizScene = (sceneId: string) => mainEvents.includes(sceneId);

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

function playMilano(allCorrect: boolean): GameState {
  let s = newJourney("milano", ["ユウ", "ミオ"]);
  const options: PlayOptions = allCorrect ? {} : { answer: (question) => question.options.find((option) => option.id !== question.correctOptionId)!.id };
  const quizzesSeen: string[] = [];
  for (let step = 0; !s.completedCityIds.includes(CITY); step++) {
    expect(step, "route stuck").toBeLessThan(4000);
    if (s.activeScene) {
      if (isQuizScene(s.activeScene.sceneId) && !quizzesSeen.includes(s.activeScene.sceneId)) quizzesSeen.push(s.activeScene.sceneId);
      s = encounterStep(s, options);
    }
    else s = nextFromMap(s);
  }
  // Every quiz of the city, the specials B and C among them, started from the map.
  expect(quizzesSeen).toHaveLength(7);
  expect(quizzesSeen.slice(0, specials.length)).toEqual(specials);
  for (const sceneId of specials) {
    // The special's scene is its landmark's, like any sightseeing stop (its guide and observation in it; docs/17 stage 3b).
    expect(landmarkOfMapScene(sceneId)).toBeDefined();
    expect(s.doneSceneIds).toContain(sceneId);
  }
  // The Galleria's observation (in its scene, before its quiz) runs its fortune-teller encounter, even after wrong answers.
  expect(s.doneSceneIds).toContain("mi_milano_galleria_fortune");
  // (The epilogue is an ordinary scene the route above played to its end: its `# on_done: clear` cleared the city.)
  expect(s.completedCityIds).toContain(CITY);
  expect(s.doneSceneIds.filter((id) => dateIds.includes(id))).toEqual([]);
  expect(s.counts?.dates).toBeUndefined();
  return s;
}

/** Milan's reassurance is offered at night (2026-11-13: her answer follows on a later day). */
const atNight = (state: GameState): GameState => validateGameState({ ...state, travel: { ...state.travel, minute: 19 * 60 } });
/**
 * A date the map offers played to free time (the scenes after it, a 「交際開始」 included), every step saved and restored: its
 * reaction tickets' reactions positive and their changes' rolls `amount`, its n-th choice the shown choice at `picks[n]`.
 */
function playDate(initial: GameState, id: string, amount = 9999, picks = [0, 0]): GameState {
  let n = 0;
  const s = playDateScene(initial, id, picks, { nextRoll: () => (n++ % 4 === 0 ? 0 : amount), each: restore });
  expect(s.doneSceneIds).toContain(id);
  return restore(s);
}

describe("full Milan route", () => {
  it("clears all seven quizzes from the map with wrong answers", () => {
    playMilano(false);
  });

  it("clears the city from the map with correct answers, plays every standard date and reaches each confession outcome", () => {
    let s = playMilano(true);
    // At a deferral's values (2026-11-29: the values grow over more dates than one).
    const early = withRelationship(playDate(s, "mi_milano_cafe_01", 5000), relationshipAt.deferred);
    expect(confessionResult(early)).toBe("deferred");
    const postponed = playDate(early, "mi_milano_confession_01");
    expect(postponed.confessionStatus).toBe("deferred");
    expect(playDate(atNight(postponed), "mi_milano_reassurance_01").endingReached).toBe(false);
    // Stage 2's values open the confession, below a deferral's (2026-11-29).
    const rejectedSeed = evaluateProgression(withRelationship(playDate(s, "mi_milano_san_satiro_date_01", 0, [0, 2]), relationshipAt.stage2));
    expect(confessionResult(rejectedSeed)).toBe("rejected");
    expect(playDate(rejectedSeed, "mi_milano_confession_01").confessionStatus).toBe("rejected");

    // The standard dates: the ones counted (`# on_done: count dates`) that are not played again (a recovery is).
    const normal = dateIds.filter((id) => scenes.some((scene) => scene.id === id && scene.done.counts?.includes("dates") && scene.repeat !== "always"));
    expect(normal).toHaveLength(12);
    for (const id of [...normal].reverse()) {
      s = playDate(s, id);
    }
    expect(s.counts?.dates).toBe(12);
    expect(confessionResult(s)).toBe("accepted");
    s = playDate(s, "mi_milano_confession_01");
    expect(s.endingReached).toBe(true);
  });
});
