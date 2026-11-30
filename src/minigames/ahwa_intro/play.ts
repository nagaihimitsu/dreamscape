import { cueTapPlay } from "../engines/cue_tap/EnginePlay";
import { AHWA_TUNING, ahwaFairness, ahwaRules, type AhwaTuning } from "./rules";
import { ahwaIntroSkin, ahwaIntroSkinFor } from "./Skin";

// What the definition's load() reads (docs/13 2.3): the intro's play (the cue_tap engine with its skin) and its rules; its
// tuning (E1), and the same with Debug's room's edited numbers (retune; never in a story), and what in them would be
// unfair (the intro's script, the engine's checks).
export const Play = cueTapPlay(ahwaIntroSkin);
export { ahwaRules as rules };
export const tuning = AHWA_TUNING;
export function retune(edited: AhwaTuning) {
  const skin = ahwaIntroSkinFor(edited);
  return { Play: cueTapPlay(skin), rules: skin.rules };
}
export function fairness(edited: AhwaTuning): readonly string[] {
  return ahwaFairness(edited);
}
