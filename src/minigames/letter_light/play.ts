import { searchFairness } from "../engines/search/engine";
import { LETTER_TUNING, letterFairness, letterRulesFor, letterSetupFor, type LetterTuning } from "./rules";
import { letterPlayFor } from "./Skin";

// What the definition's load() reads (docs/13 2.3): the letter's play (the search engine with its skin: the two rounds, or
// the practice's own look when the params say `warmup`) and its rules (with the rating); its tuning (E1), the same with
// Debug's room's edited numbers (retune; never in a story), and what in them would be unfair (the room says so).
export const Play = letterPlayFor(LETTER_TUNING);
export { letterRules as rules } from "./rules";
export const tuning = LETTER_TUNING;
export function retune(edited: LetterTuning) {
  return { Play: letterPlayFor(edited), rules: letterRulesFor(edited) };
}
export function fairness(edited: LetterTuning): string[] {
  return [...searchFairness(letterSetupFor(edited)({})), ...letterFairness(edited)];
}
