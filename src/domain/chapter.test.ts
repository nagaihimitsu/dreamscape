import { describe, expect, it, onTestFinished } from "vitest";
import { installRepeatableDate } from "../../tests/fixtures/repeatable-date";
import { meets } from "./conditions";
import { landmarks } from "../content";
import { finishMapScene, firstCorrect, landmarkSceneId, relationshipAt, withRelationship } from "../dev/scenario-builders";
import {
  createGame,
  validateGameState,
  startDate,
  advanceDate,
  chooseDate,
  finishDate,
  evaluateProgression,
  type GameState,
} from "./index";
import { canAccessFreeTime } from "./chapter";
import { isSceneOpen } from "./game-state-schema";
import { isTravelEventUnlocked } from "./travel-game";

// The first landmark of the reference journey (Milan; catalogs follow the title's order, which puts India first), and its scene
// (its map scene; docs/17 stage 3c-2).
const landmarkScene = landmarks.flatMap((item) => (item.cityId === "milano" ? landmarkSceneId(item.id) ?? [] : []))[0]!;
function reload(state: GameState): GameState {
  const next = validateGameState(JSON.parse(JSON.stringify(state)));
  expect(next).toEqual(state);
  return next;
}
/** A map scene played through (its quiz: the first `score` answers correct), saving and restoring every action. */
const playMapScene = (state: GameState, sceneId: string, score: number): GameState =>
  reload(finishMapScene(reload(state), sceneId, { answer: firstCorrect(score), after: (next) => reload(next) }));
function playDate(
  initial: GameState,
  id: string,
  choices: number[],
  nextRoll: () => number = stableRolls(),
): GameState {
  let state = startDate(initial, id, nextRoll);
  expect(state.activeDate?.dateId).toBe(id);
  for (let count = 0; state.activeDate && count < 100; count++) {
    state = reload(state);
    const active = state.activeDate!;
    state = active.frame.ended
      ? finishDate(state, state.revision)
      : active.frame.choices.length
        ? chooseDate(state, choices[active.choiceCount], state.revision)
        : advanceDate(state, state.revision);
  }
  expect(state.activeDate).toBeNull();
  return reload(state);
}

describe("integrated tourism, quiz scenes, and free time", () => {
  it.each([0, 1, 2, 3])(
    "completes an actual landmark's scene with %i correct, without a mock chapter button",
    (score) => {
      let state = createGame("航", "澪");
      expect(canAccessFreeTime(state)).toBe(true);
      // Milan's stories are counted by its map scenes' # on_done: count milano_stories (docs/17 stage 3c-1).
      expect(meets(state, { count: { name: "milano_stories", atLeast: 1 } })).toBe(false);
      state = playMapScene(state, landmarkScene, score);
      expect(state.seenSceneIds).toContain(landmarkScene);
      expect(state.doneSceneIds).toContain(landmarkScene);
      expect(meets(state, { count: { name: "milano_stories", atLeast: 1 } })).toBe(true);
      expect(state.completedCityIds).toEqual([]);
      expect(canAccessFreeTime(state)).toBe(true);
      expect(isSceneOpen(state)).toBe(false);
      state = startDate(state, "milano_cafe_01");
      expect(state.activeDate?.dateId).toBe("milano_cafe_01");
      reload(state);
    },
  );

  it("continues a zero-score journey after rejection, deferral and eventual acceptance", () => {
    // The repeat mechanism, on Milan's confession made repeatable for the test with the wait after a rejection its writer
    // would write (# when: date_since_rejection; the journey's own is played once).
    onTestFinished(installRepeatableDate("milano_confession_01", { waitsAfterRejection: true }));
    let state = playMapScene(createGame(), "milano_last_supper_01", 0);
    // One date opens the conversation, not a guaranteed success.
    // The values stand for each step's relationship (2026-11-29: they grow over more dates than these).
    state = playDate(state, "milano_cafe_01", [0, 2], lowAffectionRolls());
    state = evaluateProgression(withRelationship(state, relationshipAt.stage2));
    state = playDate(state, "milano_confession_01", [0]);
    expect(state.confessionStatus).toBe("rejected");
    expect(state.endingReached).toBe(false);
    expect(startDate(state, "milano_confession_01")).toBe(state);
    expect(canAccessFreeTime(state)).toBe(true);

    // Another independently chosen date permits a retry. A stronger bond can
    // still require more time: the second attempt is deferred, not accepted.
    state = playDate(state, "milano_brera_date_01", [0, 0], lowAffectionRolls());
    state = evaluateProgression(withRelationship(state, relationshipAt.deferred));
    state = playDate(state, "milano_confession_01", [0]);
    expect(state.confessionStatus).toBe("deferred");

    state = playDate(state, "milano_walk_01", [0, 0]);
    state = evaluateProgression(withRelationship(state, relationshipAt.accepted));
    state = playDate(state, "milano_confession_01", [0]);
    expect(state.confessionStatus).toBe("accepted");
    expect(state.endingReached).toBe(true);
    expect(state.completedCityIds).toEqual([]);
    expect(state.playedDateIds).not.toContain("milano_invitation_01");
    expect(state.playedDateIds).not.toContain("milano_night_01");
  });
});

/** Reproducible positive outcomes with varied delta tickets for these progression tests. */
function stableRolls() {
  let index = 0;
  const tickets = [0, 5000, 5000, 0];
  return () => tickets[index++ % tickets.length];
}

/** Keep affection below the confession threshold while retaining trust. */
function lowAffectionRolls() {
  let index = 0;
  const tickets = [0, 0, 5000, 0];
  return () => tickets[index++ % tickets.length];
}

describe("the city finale's scene", () => {
  it("is not on the map until its # when: is met (its map condition; docs/17 stage 3c-1)", () => {
    // Milan's finale also waits for its specials (its # when:); Delhi (Golden Triangle) has none.
    expect(isTravelEventUnlocked(createGame(), "milano_city_boss_01")).toBe(false);
    expect(isTravelEventUnlocked(createGame("旅人", "同行者", { journeyId: "golden_triangle" }), "gt_delhi_finale_battle")).toBe(false);
  });
});
