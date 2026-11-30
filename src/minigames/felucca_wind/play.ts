import { cueTapPlay } from "../engines/cue_tap/EnginePlay";
import { FELUCCA_TUNING, feluccaFairness, feluccaRules, type FeluccaTuning } from "./rules";
import { feluccaWindSkin, feluccaWindSkinFor } from "./Skin";

// What the definition's load() reads (docs/13 2.3): the haul's play (the cue_tap engine with its skin) and its rules; its
// tuning (E1), and the same with Debug's room's edited numbers (retune; never in a story), and what in them would be
// unfair (the river's script, the engine's checks).
export const Play = cueTapPlay(feluccaWindSkin);
export { feluccaRules as rules };
export const tuning = FELUCCA_TUNING;
export function retune(edited: FeluccaTuning) {
  const skin = feluccaWindSkinFor(edited);
  return { Play: cueTapPlay(skin), rules: skin.rules };
}
export function fairness(edited: FeluccaTuning): readonly string[] {
  return feluccaFairness(edited);
}
