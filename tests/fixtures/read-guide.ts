import type { GameState } from "../../src/domain/game";
import { advanceScene, chooseScene, getSceneOptionAvailability } from "../../src/domain/scene";
import { frameCall } from "../../src/story/frame-reader";

/**
 * Read the open scene's lines as a player does (its first open choice at each choice) until it stops at a call (its
 * observation `-> observe ->`, its quiz) or at its last line, with the game's own functions only: for unit tests whose states are
 * planted. A landmark's guide is a knot its scene calls (docs/17 stage 3b), so this reads an opened visit's guide. Returns the
 * state unchanged when no scene is open or it already stops there.
 */
export function readGuide(initial: GameState): GameState {
  let state = initial;
  for (let step = 0; state.activeScene && !state.activeScene.call && !state.activeScene.frame.ended; step++) {
    const active = state.activeScene;
    if (step > 1000) throw new Error(`the scene ${active.sceneId} does not stop`);
    const call = frameCall(active.frame);
    const choice = call ? undefined : active.frame.choices.find((item) => getSceneOptionAvailability(state, item.index).available);
    const next = choice ? chooseScene(state, choice.index, state.revision, () => 0) : advanceScene(state, state.revision);
    if (next === state) throw new Error(`the scene ${active.sceneId} does not go on`);
    state = next;
  }
  return state;
}
