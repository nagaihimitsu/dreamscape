import { shapeDragFairness } from "../engines/shape_drag/engine";
import { shapeDragPlay } from "../engines/shape_drag/EnginePlay";
import { KEEL_NUMBERS, keelFairness, keelGame, keelRules, type KeelNumbers } from "./rules";
import { keelSkin, keelSkinFor } from "./Skin";

// What the definition's load() reads (docs/13 2.3): the rubbings' play (the shape_drag engine with its skin) and its rules;
// its numbers (E1), the same with Debug's room's edited numbers (retune; never in a story), and what in them would be
// unfair (fairness: the engine's and the rubbings' own; the room says so).
export const Play = shapeDragPlay(keelSkin);
export { keelRules as rules };
export const tuning = KEEL_NUMBERS;
export function retune(edited: KeelNumbers) {
  const skin = keelSkinFor(keelGame(edited));
  return { Play: shapeDragPlay(skin), rules: skin.rules };
}
export function fairness(edited: KeelNumbers): string[] {
  const game = keelGame(edited);
  return [...shapeDragFairness(game.tuning, game.classifier), ...keelFairness(edited)];
}
