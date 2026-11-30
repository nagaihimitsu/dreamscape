import { searchFairness } from "../engines/search/engine";
import { FANOUS_TUNING, fanousFairness, fanousRulesFor, fanousSetupFor, type FanousTuning } from "./rules";
import { fanousPlayFor } from "./Skin";

// What the definition's load() reads (docs/13 2.3): the lanterns' play (the search engine with its skin: the two rounds, or
// the practice's own look when the params say `warmup`) and its rules (with the rating); its tuning (E1), the same with
// Debug's room's edited numbers (retune; never in a story), and what in them would be unfair (the room says so).
export const Play = fanousPlayFor(FANOUS_TUNING);
export { fanousRules as rules } from "./rules";
export const tuning = FANOUS_TUNING;
export function retune(edited: FanousTuning) {
  return { Play: fanousPlayFor(edited), rules: fanousRulesFor(edited) };
}
export function fairness(edited: FanousTuning): string[] {
  return [...searchFairness(fanousSetupFor(edited)({})), ...fanousFairness(edited)];
}
