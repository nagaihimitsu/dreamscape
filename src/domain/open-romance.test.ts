import { describe, expect, it, onTestFinished } from "vitest";
import { installRepeatableDate } from "../../tests/fixtures/repeatable-date";
import { createDebugState } from "../dev/debug-state";
import { dates, progression } from "../content";
import { relationshipAt } from "../dev/scenario-builders";
import {
  advanceDate, canConfessSuccessfully, chooseDate, confessionResult, evaluateProgression,
  finishDate, getDateAvailability, isEventVisible, startDate, validateGameState, type GameState,
} from "./game";


/** Generate a valid history via the current game rules. */
function currentFreeTime(): GameState {
  // Debug's free time at the Duomo after Milan's clear (a map event opens its scene now, docs/17 stage 3c-2: no running scene to strip).
  return validateGameState(createDebugState({ scene: "free", id: "p_duomo", progress: "completed", affection: 0, trust: 0, spark: 0, roll: "positive" }));
}

const initial = () => currentFreeTime();
function nextChoice(state: GameState): GameState {
  for (let i = 0; state.activeDate && !state.activeDate.frame.choices.length && !state.activeDate.frame.ended && i < 80; i++)
    state = advanceDate(state, state.revision);
  return state;
}
function play(state: GameState, id: string, choices: number[], seen: string[] = []): GameState {
  state = startDate(state, id, stableRolls());
  expect(state.activeDate?.dateId).toBe(id);
  for (const choice of choices) {
    for (let i = 0; state.activeDate && !state.activeDate.frame.choices.length && !state.activeDate.frame.ended && i < 80; i++) {
      seen.push(state.activeDate.frame.text);
      state = advanceDate(state, state.revision);
    }
    const revision = state.revision;
    state = chooseDate(state, choice, revision);
    expect(chooseDate(state, choice, revision)).toBe(state);
    state = validateGameState(JSON.parse(JSON.stringify(state)));
  }
  state = nextChoice(state);
  expect(state.activeDate?.frame.ended).toBe(true);
  return finishDate(state, state.revision);
}

describe("open romance progression", () => {
  it("offers four destination dates at the start, none of which needs the cafe date first", () => {
    const state = initial();
    for (const id of ["milano_la_scala_date_01", "milano_brera_date_01", "milano_navigli_date_01", "milano_novecento_date_01"]) {
      expect(isEventVisible(state, id)).toBe(true);
      expect(getDateAvailability(state, id).available).toBe(true);
      expect(JSON.stringify(dates.find((date) => date.id === id)?.when)).not.toContain("datePlayed");
    }
    expect(state.playedDateIds).not.toContain("milano_cafe_01");
  });

  it("applies negative affection and trust, restores them, and keeps other dates available", () => {
    let state = startDate(initial(), "milano_novecento_date_01", negativeRolls());
    state = nextChoice(state);
    state = chooseDate(state, 1, state.revision);
    expect(state.affection).toBe(-1);
    expect(state.trust).toBe(-1);
    expect(state.spark).toBe(0);
    state = validateGameState(JSON.parse(JSON.stringify(state)));
    state = nextChoice(state);
    state = chooseDate(state, 2, state.revision);
    state = nextChoice(state);
    state = finishDate(state, state.revision);
    expect(getDateAvailability(state, "milano_brera_date_01").available).toBe(true);
    expect(validateGameState(JSON.parse(JSON.stringify(state)))).toEqual(state);
  });

  it("does not invent a cafe visit when another memory exists", () => {
    let state = play(initial(), "milano_brera_date_01", [0, 0]);
    const seen: string[] = [];
    state = play(state, "milano_navigli_date_01", [0, 0], seen);
    expect(seen.join("\n")).not.toContain("前にも運河の近くで話しましたね");
    expect(state.memories.some((id) => id.startsWith("milano_cafe_"))).toBe(false);
  });

  it("advances by the relationship and experience rather than particular event IDs, and never lowers a stage", () => {
    const top = progression.stages.find((stage) => stage.stage === 4)!;
    const state = { ...initial(), affection: top.minAffection, trust: top.minTrust, spark: top.minSpark,
      playedDateIds: ["milano_cafe_01", "milano_brera_date_01", "milano_la_scala_date_01"] };
    const advanced = evaluateProgression(state);
    expect(advanced.romanceStage).toBe(4);
    expect(evaluateProgression({ ...advanced, affection: -5, trust: -5, spark: -5 }).romanceStage).toBe(4);
  });

  it.each([
    ["rejected", 20, -2, 10, ["milano_cafe_01"]],
    ["deferred", relationshipAt.deferred.affection, relationshipAt.deferred.trust, 0, ["milano_cafe_01", "milano_la_scala_date_01"]],
    ["accepted", relationshipAt.accepted.affection, relationshipAt.accepted.trust, relationshipAt.accepted.spark,
      ["milano_cafe_01", "milano_la_scala_date_01", "milano_brera_date_01"]],
  ] as const)("actually records %s instead of using affection alone", (outcome, affection, trust, spark, playedDateIds) => {
    const state = { ...initial(), romanceStage: 2 as const, affection, trust, spark, playedDateIds: [...playedDateIds] };
    expect(confessionResult(state)).toBe(outcome);
    expect(canConfessSuccessfully(state)).toBe(outcome === "accepted");
    const result = play(state, "milano_confession_01", [0]);
    expect(result.confessionStatus).toBe(outcome);
    expect(result.endingReached).toBe(outcome === "accepted");
    expect(validateGameState(JSON.parse(JSON.stringify(result)))).toEqual(result);
  });

  it("requires a new shared date after rejection, while travel and other dates remain available", () => {
    // The wait after a rejection, on Milan's confession made repeatable for the test with the wait its writer would write
    // (# when: date_since_rejection; the journey's own is played once, and no confession can follow it).
    onTestFinished(installRepeatableDate("milano_confession_01", { waitsAfterRejection: true }));
    const seed = { ...initial(), romanceStage: 2 as const, affection: 0, trust: 0, spark: 0,
      playedDateIds: ["milano_cafe_01"] };
    let state = play(seed, "milano_confession_01", [0]);
    expect(state.confessionStatus).toBe("rejected");
    expect(getDateAvailability(state, "milano_confession_01").available).toBe(false);
    expect(startDate(state, "milano_confession_01")).toBe(state);
    expect(getDateAvailability(state, "milano_navigli_date_01").available).toBe(true);
    state = play(state, "milano_navigli_date_01", [0, 2]);
    expect(state.confessionStatus).toBe("rejected");
    expect(getDateAvailability(state, "milano_confession_01").available).toBe(true);
  });
});

/** Reproducible positive outcomes with varied delta tickets for these progression tests. */
function stableRolls() {
  let index = 0;
  const tickets = [0, 5000, 5000, 0];
  return () => tickets[index++ % tickets.length];
}

/** Force a failed response and the lower end of each delta range. */
function negativeRolls() {
  let index = 0;
  const tickets = [9999, 0, 0, 0];
  return () => tickets[index++ % tickets.length];
}
