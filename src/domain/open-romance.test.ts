import { describe, expect, it, onTestFinished } from "vitest";
import { dateOffered, installRepeatableDate, playDate, startDate } from "../../tests/fixtures/date-scene";
import { createDebugState } from "../dev/debug-state";
import { getCityContent, progression } from "../content";
import { relationshipAt } from "../dev/scenario-builders";
import {
  canConfessSuccessfully, completedDateCount, confessionResult, evaluateProgression, validateGameState, type GameState,
} from "./game";
import { advanceScene, chooseScene } from "./scene";
import { sceneById } from "./scene-effects";
import { isTravelEventVisible } from "./travel-game";


/** Generate a valid history via the current game rules. */
function currentFreeTime(): GameState {
  // Debug's free time at the Duomo after Milan's clear (a map event opens its scene now, docs/17 stage 3c-2: no running scene to strip).
  return validateGameState(createDebugState({ scene: "free", id: "milano_duomo", progress: "completed", affection: 0, trust: 0, spark: 0, roll: "positive" }));
}

const initial = () => currentFreeTime();
const visible = (state: GameState, id: string) =>
  isTravelEventVisible(state, getCityContent("milano").travel.events.find((event) => event.id === id)!);
function nextChoice(state: GameState): GameState {
  for (let i = 0; state.activeScene && !state.activeScene.frame.choices.length && !state.activeScene.frame.ended && i < 80; i++)
    state = advanceScene(state, state.revision);
  return state;
}
/** A date played through (its choices by their place among those shown), refusing a repeated tap and reloading after each choice. */
function play(state: GameState, id: string, choices: number[], transcript: string[] = []): GameState {
  let previous: GameState | undefined;
  const played = playDate(state, id, choices, { nextRoll: stableRolls(), transcript, each: (next) => {
    const before = previous;
    previous = next;
    const chose = before?.activeScene && next.activeScene?.runId === before.activeScene.runId &&
      next.activeScene.chosen.length > before.activeScene.chosen.length;
    if (!chose) return next;
    // The same tap again (the revision it was made at) changes nothing; the choice is in the save.
    expect(chooseScene(next, before.activeScene!.frame.choices[0].index, before.revision)).toBe(next);
    return (previous = validateGameState(JSON.parse(JSON.stringify(next))));
  } });
  expect(played.doneSceneIds).toContain(id);
  return played;
}
/** Dates recorded as played: seen and done, those written with `# on_done: count dates` counted. */
function withPlayed(state: GameState, ids: readonly string[]): GameState {
  const counted = ids.filter((id) => sceneById(id)!.done.counts?.includes("dates")).length;
  return { ...state, seenSceneIds: [...state.seenSceneIds, ...ids], doneSceneIds: [...state.doneSceneIds, ...ids],
    counts: { ...state.counts, dates: completedDateCount(state) + counted } };
}

describe("open romance progression", () => {
  it("offers four destination dates at the start, none of which needs the cafe date first", () => {
    const state = initial();
    for (const id of ["mi_milano_la_scala_date_01", "mi_milano_brera_date_01", "mi_milano_navigli_date_01", "mi_milano_novecento_date_01"]) {
      expect(visible(state, id)).toBe(true);
      expect(dateOffered(state, id)).toBe(true);
      expect(JSON.stringify(sceneById(id)?.when)).not.toContain("mi_milano_cafe_01");
    }
    expect(state.doneSceneIds).not.toContain("mi_milano_cafe_01");
  });

  it("applies negative affection and trust, restores them, and keeps other dates available", () => {
    let state = startDate(initial(), "mi_milano_novecento_date_01", negativeRolls());
    state = nextChoice(state);
    state = chooseScene(state, state.activeScene!.frame.choices[1].index, state.revision);
    expect(state.affection).toBe(-1);
    expect(state.trust).toBe(-1);
    expect(state.spark).toBe(0);
    state = validateGameState(JSON.parse(JSON.stringify(state)));
    const played = playDate(state, "mi_milano_novecento_date_01", [2]);
    expect(played.doneSceneIds).toContain("mi_milano_novecento_date_01");
    expect(dateOffered(played, "mi_milano_brera_date_01")).toBe(true);
    expect(validateGameState(JSON.parse(JSON.stringify(played)))).toEqual(played);
  });

  it("does not invent a cafe visit when another memory exists", () => {
    let state = play(initial(), "mi_milano_brera_date_01", [0, 0]);
    const seen: string[] = [];
    state = play(state, "mi_milano_navigli_date_01", [0, 0], seen);
    expect(seen.join("\n")).not.toContain("前にも運河の近くで話しましたね");
    expect(state.memories).not.toContain("mi_milano_memory_cafe_01");
  });

  it("advances by the relationship and experience rather than particular event IDs, and never lowers a stage", () => {
    const top = progression.stages.find((stage) => stage.stage === 4)!;
    const state = { ...initial(), affection: top.minAffection, trust: top.minTrust, spark: top.minSpark, counts: { dates: top.minCompletedDates } };
    const advanced = evaluateProgression(state);
    expect(advanced.romanceStage).toBe(4);
    expect(evaluateProgression({ ...state, counts: { dates: top.minCompletedDates - 1 } }).romanceStage).toBeLessThan(4);
    expect(evaluateProgression({ ...advanced, affection: -5, trust: -5, spark: -5 }).romanceStage).toBe(4);
  });

  it.each([
    ["rejected", 20, -2, 10, ["mi_milano_cafe_01"]],
    ["deferred", relationshipAt.deferred.affection, relationshipAt.deferred.trust, 0, ["mi_milano_cafe_01", "mi_milano_la_scala_date_01"]],
    ["accepted", relationshipAt.accepted.affection, relationshipAt.accepted.trust, relationshipAt.accepted.spark,
      ["mi_milano_cafe_01", "mi_milano_la_scala_date_01", "mi_milano_brera_date_01"]],
  ] as const)("actually records %s instead of using affection alone", (outcome, affection, trust, spark, played) => {
    const state = withPlayed({ ...initial(), romanceStage: 2 as const, affection, trust, spark }, played);
    expect(confessionResult(state)).toBe(outcome);
    expect(canConfessSuccessfully(state)).toBe(outcome === "accepted");
    const result = play(state, "mi_milano_confession_01", [0]);
    expect(result.confessionStatus).toBe(outcome);
    expect(result.endingReached).toBe(outcome === "accepted");
    expect(validateGameState(JSON.parse(JSON.stringify(result)))).toEqual(result);
  });

  it("requires a new shared date after rejection, while travel and other dates remain available", () => {
    // The wait after a rejection, on Milan's confession made repeatable for the test with the wait its writer would write
    // (# when: date_since_rejection; the journey's own is played once, and no confession can follow it).
    onTestFinished(installRepeatableDate("mi_milano_confession_01", { waitsAfterRejection: true }));
    const seed = withPlayed({ ...initial(), romanceStage: 2 as const, affection: 0, trust: 0, spark: 0 }, ["mi_milano_cafe_01"]);
    let state = play(seed, "mi_milano_confession_01", [0]);
    expect(state.confessionStatus).toBe("rejected");
    expect(dateOffered(state, "mi_milano_confession_01")).toBe(false);
    expect(startDate(state, "mi_milano_confession_01")).toBe(state);
    expect(dateOffered(state, "mi_milano_navigli_date_01")).toBe(true);
    state = play(state, "mi_milano_navigli_date_01", [0, 2]);
    expect(state.confessionStatus).toBe("rejected");
    expect(dateOffered(state, "mi_milano_confession_01")).toBe(true);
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
