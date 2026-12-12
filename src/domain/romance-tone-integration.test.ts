import { describe, expect, it } from "vitest";
import { Story } from "inkjs";
import { startDate } from "../../tests/fixtures/date-scene";
import { createDebugState } from "../dev/debug-state";
import { stories } from "../content";
import { storyFileOf } from "../content/story-address";
import { validateGameState, type GameState } from "./game";
import { advanceScene, chooseScene } from "./scene";
import { deriveRelationshipTone } from "./romance-tone";


/** Generate a valid history via the current game rules. */
function currentFreeTime(): GameState {
  // Debug's free time at the Duomo after Milan's clear (a map event opens its scene now, docs/17 stage 3c-2: no running scene to strip).
  return validateGameState(createDebugState({ scene: "free", id: "milano_duomo", progress: "completed", affection: 0, trust: 0, spark: 0, roll: "positive" }));
}

/** The running date's Ink story (its knot's compiled story), at its saved state. */
function runningStory(state: GameState) {
  const active = state.activeScene!;
  const story = new Story(stories[storyFileOf(active.storyId)!]);
  story.state.LoadJson(active.storyState);
  return story;
}
const storyVariables = (state: GameState) => runningStory(state).variablesState;
function nextChoice(initial: GameState): GameState {
  let state = initial;
  for (let i = 0; i < 100 && state.activeScene && !state.activeScene.frame.choices.length; i++) {
    expect(state.activeScene.frame.ended).toBe(false);
    state = advanceScene(state, state.revision);
  }
  expect(state.activeScene?.frame.choices).toHaveLength(3);
  return state;
}
const choose = (state: GameState, index: number) => chooseScene(state, state.activeScene!.frame.choices[index].index, state.revision);

describe("relationship tone in an active date", () => {
  it("starts with current values, updates after the first choice and survives reload through the second", () => {
    const initial = { ...currentFreeTime(), affection: 0, trust: 0, spark: 2 };
    expect(deriveRelationshipTone(initial)).toBe("reserved");
    let state = startDate(initial, "mi_milano_novecento_date_01", () => 0);
    expect(state.activeScene?.sceneId).toBe("mi_milano_novecento_date_01");
    expect(storyVariables(state).$("relationship_tone")).toBe("reserved");
    state = nextChoice(state);
    state = choose(state, 2);
    expect(deriveRelationshipTone(state)).toBe("guarded_attraction");
    expect(storyVariables(state).$("relationship_tone_after")).toBe("guarded_attraction");
    expect(storyVariables(state).$("relationship_tone")).toBe("guarded_attraction");
    state = validateGameState(JSON.parse(JSON.stringify(state)));
    expect(deriveRelationshipTone(state)).toBe("guarded_attraction");
    state = nextChoice(state);
    expect(storyVariables(state).$("relationship_tone")).toBe("guarded_attraction");
    state = choose(state, 0);
    expect(storyVariables(state).$("relationship_tone_after")).toBe(deriveRelationshipTone(state));
    expect(validateGameState(JSON.parse(JSON.stringify(state)))).toEqual(state);
  });

  it("rederives a previously saved tone from relationship values without rejecting the Ink snapshot", () => {
    const state = startDate(currentFreeTime(), "mi_milano_novecento_date_01", () => 0);
    const active = state.activeScene!;
    const story = runningStory(state);
    // Simulate a future change to tone thresholds: the already displayed frame
    // and story fingerprint remain valid even if the old derived tone differs.
    story.variablesState.$("relationship_tone", "romantic_tension");
    const saved = { ...state, activeScene: { ...active, storyState: story.state.ToJson() } };
    const restored = validateGameState(saved);
    expect(restored.activeScene?.frame).toEqual(active.frame);
    const next = advanceScene(restored, restored.revision);
    expect(next).not.toBe(restored);
    expect(storyVariables(next).$("relationship_tone")).toBe(deriveRelationshipTone(next));
    expect(storyVariables(next).$("relationship_tone_after")).toBe(deriveRelationshipTone(next));
  });
});
