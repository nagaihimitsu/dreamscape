import { describe, expect, it, onTestFinished } from "vitest";
import { installRepeatableDate } from "../../tests/fixtures/repeatable-date";
import { dates } from "../content";
import { relationshipAt } from "../dev/scenario-builders";
import type { Condition } from "../content/condition-schemas";
import { createDebugState } from "../dev/debug-state";
import { dateSinceRejection } from "./conditions";
import {
  advanceDate, canConfessSuccessfully, chooseDate, completedDateCount, finishDate,
  getDateAvailability, isEventVisible, startDate, validateGameState, type GameState,
} from "./game";


/** Generate a valid history via the current game rules. */
function currentFreeTime(): GameState {
  // Debug's free time at the Duomo after Milan's clear (a map event opens its scene now, docs/17 stage 3c-2: no running scene to strip).
  return validateGameState(createDebugState({ scene: "free", id: "p_duomo", progress: "completed", affection: 0, trust: 0, spark: 0, roll: "positive" }));
}

const recoveryId = "milano_recovery_01";
const confessionId = "milano_confession_01";

/** Milan's ordinary dates. */
const ordinaryDates = dates.filter((date) => date.kind === "normal" && date.chapterId === "milano").map((date) => date.id);

/** Milan's confession played and refused after `before` ordinary dates; low relationships model unfortunate choices. */
function rejected(before: readonly string[] = ordinaryDates.slice(0, 1)): GameState {
  const base: GameState = { ...currentFreeTime(), affection: -8, trust: -8, spark: -8, playedDateIds: [...before] };
  return validateGameState({ ...base, playedDateIds: [...before, confessionId], confessionStatus: "rejected",
    lastRejectedDateCount: completedDateCount(base) });
}

/** Refused, then one more ordinary date finished: Milan's recovery shows (2026-11-29). */
function afterRejection(): GameState {
  const state = rejected();
  return validateGameState({ ...state, playedDateIds: [...state.playedDateIds, ordinaryDates[1]] });
}

/** Tests only: the catalog's date with another `when`; the returned function puts the catalog's own back. */
function withWhen(dateId: string, when: Condition | undefined): () => void {
  const definition = dates.find((date) => date.id === dateId)!;
  const original = definition.when;
  definition.when = when;
  return () => { definition.when = original; };
}

const ordinaryAvailable = (state: GameState) => dates.some((date) => date.kind === "normal" && getDateAvailability(state, date.id).available);

/**
 * Milan's recovery as its writer means it (2026-11-29 user decision, written in its when): after a refused confession,
 * once a new ordinary date (or a recovery) is finished; never after the ending. The reference the grid below checks.
 */
function milanRule(state: GameState): boolean {
  return !state.endingReached && state.confessionStatus === "rejected" && dateSinceRejection(state);
}

function toChoice(state: GameState): GameState {
  for (let i = 0; i < 50 && state.activeDate && !state.activeDate.frame.choices.length && !state.activeDate.frame.ended; i++)
    state = advanceDate(state, state.revision);
  return state;
}

function toEnd(state: GameState): GameState {
  for (let i = 0; i < 50 && state.activeDate && !state.activeDate.frame.ended; i++) {
    if (state.activeDate.frame.choices.length) throw new Error("Unexpected additional choice");
    state = advanceDate(state, state.revision);
  }
  expect(state.activeDate?.frame.ended).toBe(true);
  return state;
}

function complete(state: GameState, dateId: string, choice = 0, roll = 0): GameState {
  state = startDate(state, dateId, () => roll);
  expect(state.activeDate?.dateId).toBe(dateId);
  state = toChoice(state);
  expect(state.activeDate?.frame.choices).toHaveLength(3);
  state = chooseDate(state, choice, state.revision);
  state = toEnd(state);
  return finishDate(state, state.revision);
}

describe("Milan's relationship recovery after a refused confession (2026-11-29)", () => {
  it("appears once a date is finished after a rejection, and not before it nor without one", () => {
    const free = currentFreeTime();
    expect(isEventVisible(free, recoveryId)).toBe(false);
    expect(isEventVisible({ ...free, playedDateIds: ordinaryDates.slice(0, 2) }, recoveryId)).toBe(false);
    const refused = rejected();
    expect(isEventVisible(refused, recoveryId)).toBe(false);
    expect(getDateAvailability(refused, recoveryId).available).toBe(false);
    const after = afterRejection();
    expect(ordinaryAvailable(after)).toBe(true);
    expect(isEventVisible(after, recoveryId)).toBe(true);
    expect(getDateAvailability(after, recoveryId)).toEqual({ available: true, reason: "" });
  });

  it("shows Milan's recovery exactly when its rule says", () => {
    let shown = 0;
    let states = 0;
    for (const played of [[], ordinaryDates.slice(0, 1), ordinaryDates.slice(0, 2), ordinaryDates])
      for (const values of [{ affection: -8, trust: -8, spark: -8 }, { affection: 10, trust: 10, spark: 10 }])
        for (const answer of ["none", "rejected", "repaired", "dated", "accepted"] as const) {
          let state: GameState = { ...currentFreeTime(), ...values, playedDateIds: [...played] };
          if (answer !== "none") state = { ...state, playedDateIds: [...played, confessionId],
            confessionStatus: answer === "accepted" ? "accepted" : "rejected", endingReached: answer === "accepted",
            lastRejectedDateCount: answer === "accepted" ? null : completedDateCount(state) };
          if (answer === "repaired")
            state = { ...state, playedDateIds: [...state.playedDateIds, recoveryId], completedRecoveryCount: 1, recoveryAfterRejection: true };
          const next = ordinaryDates.find((id) => !played.includes(id));
          if (answer === "dated" && next) state = { ...state, playedDateIds: [...state.playedDateIds, next] };
          const expected = milanRule(state);
          expect({ visible: isEventVisible(state, recoveryId), available: getDateAvailability(state, recoveryId).available },
            JSON.stringify({ played: played.length, values, answer })).toEqual({ visible: expected, available: expected });
          shown += expected ? 1 : 0;
          states++;
        }
    // The grid holds states on both sides of the rule.
    expect(shown).toBeGreaterThan(0);
    expect(shown).toBeLessThan(states);
  });

  it("shows a recovery date its writer gave no conditions whenever its other conditions hold: the game forces no rule (2026-11-15)", () => {
    onTestFinished(withWhen(recoveryId, undefined));
    // Free time, no date completed yet, and ordinary dates to start.
    const free = currentFreeTime();
    expect(ordinaryAvailable(free)).toBe(true);
    expect(completedDateCount(free)).toBe(0);
    expect(isEventVisible(free, recoveryId)).toBe(true);
    expect(getDateAvailability(free, recoveryId)).toEqual({ available: true, reason: "" });
    // A relationship that is settled, too.
    const settled = { ...free, ...relationshipAt.accepted, playedDateIds: ["milano_cafe_01", "milano_walk_01", "milano_night_01"] };
    expect(canConfessSuccessfully(settled)).toBe(true);
    expect(isEventVisible(settled, recoveryId)).toBe(true);
    // What every special date keeps: after the ending it closes.
    const ended: GameState = { ...settled, confessionStatus: "accepted", endingReached: true, playedDateIds: [...settled.playedDateIds, confessionId] };
    expect(isEventVisible(ended, recoveryId)).toBe(false);
    expect(getDateAvailability(ended, recoveryId)).toEqual({ available: false, reason: "ふたりの物語は、交際エンディングを迎えました。" });
    // It plays and counts as a recovery as before.
    const played = complete(free, recoveryId, 0, 0);
    expect(played.completedRecoveryCount).toBe(1);
    expect(isEventVisible(played, recoveryId)).toBe(true);
  });

  it("lets a hurt relationship recover repeatedly without granting memories", () => {
    let state = afterRejection();
    const originalMemories = [...state.memories];
    const ordinaryCount = completedDateCount(state);
    // Each completed conversation is genuine. Experience is capped at three, while further plays remain possible.
    for (let i = 0; i < 4; i++) {
      state = complete(state, recoveryId, 0, 0);
      expect(state.memories).toEqual(originalMemories);
      expect(state.playedDateIds.filter((id) => id === recoveryId)).toHaveLength(1);
      expect(state.completedRecoveryCount).toBe(Math.min(i + 1, 3));
      expect(completedDateCount(state)).toBe(ordinaryCount + Math.min(i + 1, 3));
      state = validateGameState(JSON.parse(JSON.stringify(state)));
    }
    expect(state.affection).toBeGreaterThan(-8);
    expect(state.trust).toBeGreaterThan(-8);
    expect(getDateAvailability(state, recoveryId).available).toBe(true);
  });

  it("allows retrying after a negative roll without redrawing during reload", () => {
    let state = startDate(afterRejection(), recoveryId, () => 9999);
    state = toChoice(state);
    const beforeChoice = validateGameState(JSON.parse(JSON.stringify(state)));
    const result = chooseDate(beforeChoice, 0, beforeChoice.revision);
    expect(result.activeDate?.resolvedChoices[0]?.result).toBe("negative");
    expect(chooseDate(result, 0, beforeChoice.revision)).toBe(result);
    const restored = validateGameState(JSON.parse(JSON.stringify(result)));
    expect(restored.activeDate?.resolvedChoices).toEqual(result.activeDate?.resolvedChoices);
    state = toEnd(restored);
    state = finishDate(state, state.revision);
    expect(getDateAvailability(state, recoveryId).available).toBe(true);
  });

  it("waits for a new ordinary date after a rejection; then the recovery and a confession that waits both open", () => {
    // Milan's confession made repeatable for the test with the wait its writer would write (# when: date_since_rejection).
    onTestFinished(installRepeatableDate(confessionId, { waitsAfterRejection: true }));
    let state: GameState = { ...currentFreeTime(), playedDateIds: ordinaryDates.slice(0, 3), romanceStage: 2, affection: 0, trust: 0, spark: 0 };
    state = complete(state, confessionId);
    expect(state.confessionStatus).toBe("rejected");
    expect(getDateAvailability(state, confessionId).available).toBe(false);
    expect(getDateAvailability(state, recoveryId).available).toBe(false);
    // A new ordinary date finished (recorded as played: completedDateCount reads the played dates).
    const next = ordinaryDates.find((id) => !state.playedDateIds.includes(id))!;
    state = validateGameState({ ...state, playedDateIds: [...state.playedDateIds, next] });
    expect(getDateAvailability(state, recoveryId).available).toBe(true);
    expect(getDateAvailability(state, confessionId).available).toBe(true);
    state = validateGameState(JSON.parse(JSON.stringify(state)));
    state = complete(state, recoveryId, 0, 0);
    expect(state.completedRecoveryCount).toBe(1);
    expect(getDateAvailability(state, recoveryId).available).toBe(true);
  });
});
