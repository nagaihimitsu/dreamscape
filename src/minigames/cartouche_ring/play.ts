import { shapeDragFairness } from "../engines/shape_drag/engine";
import { shapeDragPlay } from "../engines/shape_drag/EnginePlay";
import { RING_NUMBERS, ringGame, ringRules, type RingNumbers } from "./rules";
import { ringSkin, ringSkinFor } from "./Skin";

// What the definition's load() reads (docs/13 2.3): the ring's play (the shape_drag engine with its skin) and its rules; its
// numbers (E1), the same with Debug's room's edited numbers (retune; never in a story), and what in them the engine finds
// unfair (fairness: the room says so).
export const Play = shapeDragPlay(ringSkin);
export { ringRules as rules };
export const tuning = RING_NUMBERS;
export function retune(edited: RingNumbers) {
  const skin = ringSkinFor(ringGame(edited));
  return { Play: shapeDragPlay(skin), rules: skin.rules };
}
export function fairness(edited: RingNumbers): string[] {
  const game = ringGame(edited);
  return shapeDragFairness(game.tuning, game.classifier);
}
