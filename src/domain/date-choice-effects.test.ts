import { describe, expect, it } from "vitest";
import { responseProfiles } from "../content";
import { responseProfileSchema } from "../content/schemas";
import { createDebugState, type DebugSettings } from "../dev/debug-state";
import { validateGameState, type GameState } from "./game";
import { resolveRomanceChoice } from "./romance-random";
import { advanceScene, chooseScene } from "./scene";
import { sceneById, sceneTicketIndex } from "./scene-effects";

// Debug's opener of a date by its scene ID: the map scene at its place, as its map event opens it (docs/17 stage 4b).
const seed: DebugSettings = { scene: "mi_milano_novecento_date_01", progress: "completed", affection: 0, trust: 0, spark: 0, roll: "positive" };

function untilChoice(initial: GameState): GameState {
  let state = initial;
  for (let n = 0; n < 100 && state.activeScene && !state.activeScene.frame.choices.length && !state.activeScene.frame.ended; n++)
    state = advanceScene(state, state.revision);
  expect(state.activeScene?.frame.choices).toHaveLength(3);
  return state;
}

describe("applying a date choice's saved random result", () => {
  it.each([
    [1, 0, "positive"], [1, 9999, "negative"],
    [4, 0, "positive"], [4, 9999, "negative"],
  ] as const)("applies only saved random deltas at stage %i and roll %i", (stage, roll, outcome) => {
    // The third choice of the first moment: its option ID and # profile: in the date's knot.
    const currentId = "first_bold";
    const scene = sceneById(seed.scene!)!;
    const option = scene.options.find((item) => item.id === currentId)!;
    expect(option.profile).toBe("bold");
    const ready = untilChoice(createDebugState({ ...seed, roll: roll === 0 ? "positive" : "negative", affection: stage === 1 ? 0 : 10, trust: stage === 1 ? 0 : 10, spark: stage === 1 ? 0 : 10 }));
    expect(ready.activeScene?.sceneId).toBe(seed.scene);
    // Stage is independent of the current relationship values; use a valid
    // current state to confirm the saved random result isn't applied twice.
    const prepared = stage === 1 ? ready : validateGameState({ ...ready, romanceStage: 4 });
    const index = prepared.activeScene!.frame.choices[2].index;
    const after = chooseScene(prepared, index, prepared.revision);
    const resolved = after.activeScene!.chosen[0];
    expect(resolved.optionId).toBe(currentId);
    expect(resolved.result).toBe(outcome);
    // The deltas of the ticket the date saved as it started (one for each # profile: option), from the values before the choice.
    const ticket = prepared.activeScene!.tickets![sceneTicketIndex(scene, currentId)];
    const expected = resolveRomanceChoice(responseProfileSchema.parse(responseProfiles.find((item) => item.id === option.profile)), prepared, ticket);
    expect(expected.result).toBe(outcome);
    expect(after.affection - prepared.affection).toBe(expected.deltas.affection);
    expect(after.trust - prepared.trust).toBe(expected.deltas.trust);
    expect(after.spark - prepared.spark).toBe(expected.deltas.spark);
    // Written with tags: the choice's # profile: applies once, and its first moment gives no memory.
    expect(after.memories).toEqual(prepared.memories);
    expect(chooseScene(after, index, prepared.revision)).toBe(after);
    expect(validateGameState(JSON.parse(JSON.stringify(after)))).toEqual(after);
  });
});
