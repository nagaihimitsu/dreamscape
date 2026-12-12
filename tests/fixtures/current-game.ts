import { createGame, type GameState } from "../../src/domain/game";
import { finishMapScene } from "../../src/dev/scenario-builders";

/**
 * Milan free time reached with the real rules: play the Duomo's scene (its guide and quiz). This counts Milan's first story
 * (`# on_done: count milano_stories`, which the `when` of Milan's ordinary dates asks for; docs/17 stage 3c-1).
 */
export function seedCurrentFreeTime(initial: GameState = createGame()): GameState {
  return finishMapScene(initial, "mi_milano_duomo_01");
}
