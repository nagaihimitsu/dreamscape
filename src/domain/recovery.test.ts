import { describe, expect, it, onTestFinished } from "vitest";
import { dateOffered, installRepeatableDate, playDate, startDate } from "../../tests/fixtures/date-scene";
import { getCityContent, scenes } from "../content";
import type { SceneEntry } from "../content/scene-schemas";
import { relationshipAt } from "../dev/scenario-builders";
import type { Condition } from "../content/condition-schemas";
import { createDebugState } from "../dev/debug-state";
import { dateSinceRejection } from "./conditions";
import { canConfessSuccessfully, completedDateCount, validateGameState, type GameState } from "./game";
import { advanceScene, chooseScene, momentSceneAvailability } from "./scene";
import { sceneById } from "./scene-effects";
import { isTravelEventVisible } from "./travel-game";


/** Generate a valid history via the current game rules. */
function currentFreeTime(): GameState {
  // Debug's free time at the Duomo after Milan's clear (a map event opens its scene now, docs/17 stage 3c-2: no running scene to strip).
  return validateGameState(createDebugState({ scene: "free", id: "p_duomo", progress: "completed", affection: 0, trust: 0, spark: 0, roll: "positive" }));
}

const recoveryId = "milano_recovery_01";
const confessionId = "milano_confession_01";

/** Milan's dates on its map (docs/17 stage 4b: scenes the map starts). */
const milanDates = getCityContent("milano").travel.events.filter((event) => event.category === "date").map((event) => event.id);
/** Milan's ordinary dates: counted as dates (`# on_done: count dates`), played once (not the recovery). */
const ordinaryDates = milanDates.filter((id) => sceneById(id)!.done.counts?.includes("dates") && sceneById(id)!.repeat !== "always");

/** Dates recorded as played: seen and done, those written with `# on_done: count dates` counted. */
function withPlayed(state: GameState, ids: readonly string[]): GameState {
  const counted = ids.filter((id) => sceneById(id)!.done.counts?.includes("dates")).length;
  return { ...state, seenSceneIds: [...state.seenSceneIds, ...ids], doneSceneIds: [...state.doneSceneIds, ...ids],
    counts: { ...state.counts, dates: completedDateCount(state) + counted } };
}

/** Milan's confession played and refused after `before` ordinary dates; low relationships model unfortunate choices. */
function rejected(before: readonly string[] = ordinaryDates.slice(0, 1)): GameState {
  const base = withPlayed({ ...currentFreeTime(), affection: -8, trust: -8, spark: -8 }, before);
  return validateGameState({ ...withPlayed(base, [confessionId]), confessionStatus: "rejected", lastRejectedDateCount: completedDateCount(base) });
}

/** Refused, then one more ordinary date finished: Milan's recovery shows (2026-11-29). */
function afterRejection(): GameState {
  return validateGameState(withPlayed(rejected(), [ordinaryDates[1]]));
}

/** Tests only: the date's scene with another `when`; the returned function puts the content's own back. */
function withWhen(sceneId: string, when: Condition | undefined): () => void {
  const list = scenes as SceneEntry[];
  const index = list.findIndex((scene) => scene.id === sceneId);
  const original = list[index];
  const { when: _own, ...rest } = original;
  list[index] = when ? { ...rest, when } : rest;
  return () => { list[index] = original; };
}

const event = (id: string) => getCityContent("milano").travel.events.find((item) => item.id === id)!;
/** On the map now: its map event shown (its `# when:`, not done unless it repeats). */
const visible = (state: GameState, id: string) => isTravelEventVisible(state, event(id));
const ordinaryAvailable = (state: GameState) => ordinaryDates.some((id) => dateOffered(state, id));

/**
 * Milan's recovery as its writer means it (2026-11-29 user decision, written in its when): after a refused confession,
 * once a new ordinary date (or a recovery) is finished; never after the ending. The reference the grid below checks.
 */
function milanRule(state: GameState): boolean {
  return !state.endingReached && state.confessionStatus === "rejected" && dateSinceRejection(state);
}

/** A date played through with its one choice (`choice`, under the reaction ticket `roll`), saved and restored. */
function complete(state: GameState, dateId: string, choice = 0, roll = 0): GameState {
  return validateGameState(JSON.parse(JSON.stringify(playDate(state, dateId, [choice], { nextRoll: () => roll }))));
}

describe("Milan's relationship recovery after a refused confession (2026-11-29)", () => {
  it("appears once a date is finished after a rejection, and not before it nor without one", () => {
    const free = currentFreeTime();
    expect(visible(free, recoveryId)).toBe(false);
    expect(visible(withPlayed(free, ordinaryDates.slice(0, 2)), recoveryId)).toBe(false);
    const refused = rejected();
    expect(visible(refused, recoveryId)).toBe(false);
    expect(momentSceneAvailability(refused, recoveryId).available).toBe(false);
    const after = afterRejection();
    expect(ordinaryAvailable(after)).toBe(true);
    expect(visible(after, recoveryId)).toBe(true);
    expect(momentSceneAvailability(after, recoveryId)).toEqual({ available: true, reason: "" });
  });

  it("shows Milan's recovery exactly when its rule says", () => {
    let shown = 0;
    let states = 0;
    for (const played of [[], ordinaryDates.slice(0, 1), ordinaryDates.slice(0, 2), ordinaryDates])
      for (const values of [{ affection: -8, trust: -8, spark: -8 }, { affection: 10, trust: 10, spark: 10 }])
        for (const answer of ["none", "rejected", "repaired", "dated", "accepted"] as const) {
          let state: GameState = withPlayed({ ...currentFreeTime(), ...values }, played);
          if (answer !== "none") state = { ...withPlayed(state, [confessionId]),
            confessionStatus: answer === "accepted" ? "accepted" : "rejected", endingReached: answer === "accepted",
            lastRejectedDateCount: answer === "accepted" ? null : completedDateCount(state) };
          if (answer === "repaired") state = withPlayed(state, [recoveryId]);
          const next = ordinaryDates.find((id) => !played.includes(id));
          if (answer === "dated" && next) state = withPlayed(state, [next]);
          const expected = milanRule(state);
          expect({ visible: visible(state, recoveryId), available: momentSceneAvailability(state, recoveryId).available },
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
    expect(visible(free, recoveryId)).toBe(true);
    expect(momentSceneAvailability(free, recoveryId)).toEqual({ available: true, reason: "" });
    // A relationship that is settled, too.
    const settled = withPlayed({ ...free, ...relationshipAt.accepted }, ["milano_cafe_01", "milano_walk_01", "milano_night_01"]);
    expect(canConfessSuccessfully(settled)).toBe(true);
    expect(visible(settled, recoveryId)).toBe(true);
    // Not even the ending closes it (docs/17 stage 4b: a date the couple no longer has is written `# when: not couple`).
    const ended: GameState = { ...withPlayed(settled, [confessionId]), confessionStatus: "accepted", endingReached: true };
    expect(visible(ended, recoveryId)).toBe(true);
    // It plays and counts as a date, and is offered again (`# repeat: always`).
    const played = complete(free, recoveryId, 0, 0);
    expect(completedDateCount(played)).toBe(1);
    expect(played.doneSceneIds).toContain(recoveryId);
    expect(visible(played, recoveryId)).toBe(true);
  });

  it("lets a hurt relationship recover repeatedly without granting memories", () => {
    let state = afterRejection();
    const originalMemories = [...state.memories];
    const ordinaryCount = completedDateCount(state);
    // Each completed conversation is genuine and counts as a date (docs/17 stage 4b: no cap of three recoveries).
    for (let i = 0; i < 4; i++) {
      state = complete(state, recoveryId, 0, 0);
      expect(state.memories).toEqual(originalMemories);
      expect(state.doneSceneIds.filter((id) => id === recoveryId)).toHaveLength(1);
      expect(completedDateCount(state)).toBe(ordinaryCount + i + 1);
    }
    expect(state.affection).toBeGreaterThan(-8);
    expect(state.trust).toBeGreaterThan(-8);
    expect(dateOffered(state, recoveryId)).toBe(true);
  });

  it("allows retrying after a negative roll without redrawing during reload", () => {
    let state = startDate(afterRejection(), recoveryId, () => 9999);
    expect(state.activeScene?.sceneId).toBe(recoveryId);
    for (let i = 0; i < 50 && !state.activeScene!.frame.choices.length; i++) state = advanceScene(state, state.revision);
    const beforeChoice = validateGameState(JSON.parse(JSON.stringify(state)));
    const result = chooseScene(beforeChoice, beforeChoice.activeScene!.frame.choices[0].index, beforeChoice.revision);
    expect(result.activeScene?.chosen[0]?.result).toBe("negative");
    expect(chooseScene(result, 0, beforeChoice.revision)).toBe(result);
    const restored = validateGameState(JSON.parse(JSON.stringify(result)));
    expect(restored.activeScene?.chosen).toEqual(result.activeScene?.chosen);
    expect(restored.activeScene?.tickets).toEqual(beforeChoice.activeScene?.tickets);
    state = playDate(afterRejection(), recoveryId, [0], { nextRoll: () => 9999 });
    expect(state.doneSceneIds).toContain(recoveryId);
    expect(dateOffered(state, recoveryId)).toBe(true);
  });

  it("waits for a new ordinary date after a rejection; then the recovery and a confession that waits both open", () => {
    // Milan's confession made repeatable for the test with the wait its writer would write (# when: date_since_rejection).
    onTestFinished(installRepeatableDate(confessionId, { waitsAfterRejection: true }));
    let state: GameState = { ...withPlayed(currentFreeTime(), ordinaryDates.slice(0, 3)), romanceStage: 2, affection: 0, trust: 0, spark: 0 };
    state = complete(state, confessionId);
    expect(state.confessionStatus).toBe("rejected");
    expect(dateOffered(state, confessionId)).toBe(false);
    expect(dateOffered(state, recoveryId)).toBe(false);
    // A new ordinary date finished (recorded as played: completedDateCount reads the dates counted).
    const next = ordinaryDates.find((id) => !state.doneSceneIds.includes(id))!;
    state = validateGameState(withPlayed(state, [next]));
    expect(dateOffered(state, recoveryId)).toBe(true);
    expect(dateOffered(state, confessionId)).toBe(true);
    const counted = completedDateCount(state);
    state = complete(state, recoveryId, 0, 0);
    expect(completedDateCount(state)).toBe(counted + 1);
    expect(dateOffered(state, recoveryId)).toBe(true);
  });
});
