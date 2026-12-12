import { cueTapPlay } from "../engines/cue_tap/EnginePlay";
import { ROOFTOP_TUNING, rooftopFairness, rooftopRules, type RooftopTuning } from "./rules";
import { rooftopChaseSkin, rooftopChaseSkinFor } from "./Skin";

// What the definition's load() reads (docs/13 2.3): the jump's play (the cue_tap engine with its skin) and its rules; its
// tuning (E1), and the same with Debug's room's edited numbers (retune; never in a story), and what in them would be
// unfair (the roofs' script, the engine's checks).
export const Play = cueTapPlay(rooftopChaseSkin);
export { rooftopRules as rules };
export const tuning = ROOFTOP_TUNING;
export function retune(edited: RooftopTuning) {
  const skin = rooftopChaseSkinFor(edited);
  return { Play: cueTapPlay(skin), rules: skin.rules };
}
export function fairness(edited: RooftopTuning): readonly string[] {
  return rooftopFairness(edited);
}
