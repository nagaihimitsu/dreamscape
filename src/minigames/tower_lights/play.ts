import { searchFairness } from "../engines/search/engine";
import { TOWER_TUNING, towerFairness, towerRulesFor, towerSetupFor, type TowerTuning } from "./rules";
import { towerPlayFor } from "./Skin";

// What the definition's load() reads (docs/13 2.3): the night view's play (the search engine with its skin: the three
// rounds, or the practice's own look when the params say `warmup`) and its rules (with the rating); its tuning (E1), the
// same with Debug's room's edited numbers (retune; never in a story), and what in them would be unfair (the room says so).
export const Play = towerPlayFor(TOWER_TUNING);
export { towerRules as rules } from "./rules";
export const tuning = TOWER_TUNING;
export function retune(edited: TowerTuning) {
  return { Play: towerPlayFor(edited), rules: towerRulesFor(edited) };
}
export function fairness(edited: TowerTuning): string[] {
  return [...searchFairness(towerSetupFor(edited)({})), ...towerFairness(edited)];
}
