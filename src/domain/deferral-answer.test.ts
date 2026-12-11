import { describe, expect, it } from "vitest";
import { playDate, startDate } from "../../tests/fixtures/date-scene";
import { progression } from "../content";
import { canConfessSuccessfully, confessionResult, createGame, deferralAnswer, validateGameState, type GameState } from "./game";
import { createDebugState } from "../dev/debug-state";
import { relationshipAt } from "../dev/scenario-builders";

/**
 * Her answer to a deferred confession (a scene with `# confession: answer`; 2026-11-13, docs/17 stage 4a): a pure rule of the
 * relationship state. She says yes exactly when the confession's success condition holds (romance/progression.json), else a
 * final "not as lovers, for now" (`rejected`): never random, never another deferral.
 */

const need = progression.confession;
/** The relationship values with `completed` dates counted (`# on_done: count dates`): the experience the confession counts. */
function relationship(values: Pick<GameState, "affection" | "trust" | "spark">, completed = need.minCompletedDates): GameState {
  return validateGameState({ ...createGame(), ...values, counts: { dates: completed } });
}
const enough = { affection: need.minAffection, trust: need.minTrust, spark: need.minSpark };

const CONFESSION = "mi_milano_confession_01";
const ANSWER = "mi_milano_answer_01";
const REASSURANCE = "mi_milano_reassurance_01";
/**
 * Milan after its clear with its confession answered "wait" and the reassurance played (her answer's own `# when:`: the day, stage
 * 2), at the relationship values, `completed` dates counted.
 */
function waiting(values: Pick<GameState, "affection" | "trust" | "spark">, completed = need.minCompletedDates): GameState {
  const free = createDebugState({ scene: "free", id: "milano_duomo", progress: "completed", affection: 0, trust: 0, spark: 0, roll: "positive" });
  const played = [CONFESSION, REASSURANCE];
  return validateGameState({ ...free, ...values, counts: { ...free.counts, dates: completed }, romanceStage: 2, confessionStatus: "deferred",
    seenSceneIds: [...free.seenSceneIds, ...played], doneSceneIds: [...free.doneSceneIds, ...played] });
}

describe("her answer to a deferral (deferralAnswer)", () => {
  it("says yes exactly when the confession would succeed: each value and the shared dates at their minimum", () => {
    expect(deferralAnswer(relationship(enough))).toBe("accepted");
    expect(deferralAnswer(relationship({ ...enough, affection: need.minAffection - 1 }))).toBe("rejected");
    expect(deferralAnswer(relationship({ ...enough, trust: need.minTrust - 1 }))).toBe("rejected");
    expect(deferralAnswer(relationship({ ...enough, spark: need.minSpark - 1 }))).toBe("rejected");
    expect(deferralAnswer(relationship(enough, need.minCompletedDates - 1))).toBe("rejected");
  });

  it("is never another deferral: where a confession would defer, she says not now", () => {
    const deferring = relationship(relationshipAt.deferred);
    expect(confessionResult(deferring)).toBe("deferred");
    expect(deferralAnswer(deferring)).toBe("rejected");
  });

  it("follows the success condition over the whole range, the same every time (no randomness)", () => {
    for (let affection = -2; affection <= need.minAffection + 2; affection++)
      for (let trust = -2; trust <= need.minTrust + 2; trust++)
        for (let spark = -2; spark <= need.minSpark + 2; spark++) {
          const state = relationship({ affection, trust, spark });
          const answer = deferralAnswer(state);
          expect(answer).toBe(canConfessSuccessfully(state) ? "accepted" : "rejected");
          expect(deferralAnswer(state)).toBe(answer);
        }
  });

  it("is the outcome her answer fixes when it starts; a confession fixes its own", () => {
    // Her answer (`# confession: answer`) and a confession (`# confession`), started with any reaction source: the outcome is the
    // relationship's, saved with the scene as it starts.
    for (const roll of [0, 9999]) {
      const deferring = waiting(relationshipAt.deferred);
      expect(startDate(deferring, ANSWER, () => roll).activeScene).toMatchObject({ sceneId: ANSWER, confession: "rejected" });
      expect(startDate(waiting(enough), ANSWER, () => roll).activeScene).toMatchObject({ sceneId: ANSWER, confession: "accepted" });
      const confessing = validateGameState({ ...deferring, confessionStatus: "none", seenSceneIds: deferring.seenSceneIds.filter((id) => id !== CONFESSION && id !== REASSURANCE),
        doneSceneIds: deferring.doneSceneIds.filter((id) => id !== CONFESSION && id !== REASSURANCE) });
      expect(startDate(confessing, CONFESSION, () => roll).activeScene).toMatchObject({ sceneId: CONFESSION, confession: "deferred" });
    }
  });

  it("is decided like a confession: a confession and her answer decide the confession status, no other date does", () => {
    // Another date while she has not answered leaves the confession waiting.
    const deferred = waiting(enough);
    const dated = playDate(deferred, "mi_milano_cafe_01");
    expect(dated.doneSceneIds).toContain("mi_milano_cafe_01");
    expect(dated.confessionStatus).toBe("deferred");
    // Her answer decides it.
    const answered = playDate(dated, ANSWER);
    expect(answered.confessionStatus).toBe("accepted");
    expect(answered.endingReached).toBe(true);
    const refused = playDate(waiting(relationshipAt.deferred), ANSWER);
    expect(refused.confessionStatus).toBe("rejected");
    expect(refused.endingReached).toBe(false);
  });
});
