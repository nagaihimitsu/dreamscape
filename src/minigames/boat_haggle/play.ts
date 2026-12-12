import { stepPickFairness } from "../engines/step_pick/engine";
import { stepPickPlay } from "../engines/step_pick/EnginePlay";
import { BOAT_NUMBERS, boatGame, boatHaggleRules, type BoatNumbers } from "./rules";
import { boatHaggleSkin, boatHaggleSkinFor } from "./Skin";

// What the definition's load() reads (docs/13 2.3): the haggle's play (the step_pick engine with its skin) and its rules; its
// numbers (E1), the same with Debug's room's edited numbers (retune; never in a story), and what in them the engine finds
// unfair (fairness: the room says so).
export const Play = stepPickPlay(boatHaggleSkin);
export { boatHaggleRules as rules };
export const tuning = BOAT_NUMBERS;
export function retune(edited: BoatNumbers) {
  const skin = boatHaggleSkinFor(boatGame(edited));
  return { Play: stepPickPlay(skin), rules: skin.rules };
}
export function fairness(edited: BoatNumbers): string[] {
  return stepPickFairness(boatGame(edited).tuning);
}
