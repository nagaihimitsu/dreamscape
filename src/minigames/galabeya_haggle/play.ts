import { stepPickFairness } from "../engines/step_pick/engine";
import { stepPickPlay } from "../engines/step_pick/EnginePlay";
import { GALABEYA_NUMBERS, galabeyaGame, galabeyaRules, type GalabeyaNumbers } from "./rules";
import { galabeyaHaggleSkin, galabeyaHaggleSkinFor } from "./Skin";

// What the definition's load() reads (docs/13 2.3): the haggle's play (the step_pick engine with its skin) and its rules; its
// numbers (E1), the same with Debug's room's edited numbers (retune; never in a story), and what in them the engine finds
// unfair (fairness: the room says so).
export const Play = stepPickPlay(galabeyaHaggleSkin);
export { galabeyaRules as rules };
export const tuning = GALABEYA_NUMBERS;
export function retune(edited: GalabeyaNumbers) {
  const skin = galabeyaHaggleSkinFor(galabeyaGame(edited));
  return { Play: stepPickPlay(skin), rules: skin.rules };
}
export function fairness(edited: GalabeyaNumbers): string[] {
  return stepPickFairness(galabeyaGame(edited).tuning);
}
