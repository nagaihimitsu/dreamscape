import { searchFairness } from "../engines/search/engine";
import { BALLOON_TUNING, balloonFairness, balloonRulesFor, balloonSetupFor, type BalloonTuning } from "./rules";
import { balloonPlayFor } from "./Skin";

// What the definition's load() reads (docs/13 2.3): the balloon's play (the search engine with its skin: the three
// rounds, or the practice's own look when the params say `warmup`) and its rules (with the rating); its tuning (E1), the
// same with Debug's room's edited numbers (retune; never in a story), and what in them would be unfair (the room says so).
export const Play = balloonPlayFor(BALLOON_TUNING);
export { balloonRules as rules } from "./rules";
export const tuning = BALLOON_TUNING;
export function retune(edited: BalloonTuning) {
  return { Play: balloonPlayFor(edited), rules: balloonRulesFor(edited) };
}
export function fairness(edited: BalloonTuning): string[] {
  return [...searchFairness(balloonSetupFor(edited)({})), ...balloonFairness(edited)];
}
