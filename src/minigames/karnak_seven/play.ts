import { rhythmTapFairness } from "../engines/rhythm_tap/engine";
import { rhythmTapPlay } from "../engines/rhythm_tap/EnginePlay";
import { KARNAK_NUMBERS, karnakGame, karnakRules, type KarnakNumbers } from "./rules";
import { karnakSevenSkin, karnakSevenSkinFor } from "./Skin";

// What the definition's load() reads (docs/13 2.3): the Karnak count's play (the rhythm_tap engine with its skin) and its
// rules; its numbers (E1), and the same with Debug's room's edited numbers (retune; never in a story) and what in them the
// engine finds unfair (fairness: the room says so).
export const Play = rhythmTapPlay(karnakSevenSkin);
export { karnakRules as rules };
export const tuning = KARNAK_NUMBERS;
export function retune(edited: KarnakNumbers) {
  const game = karnakGame(edited);
  return { Play: rhythmTapPlay(karnakSevenSkinFor(game)), rules: game.rules };
}
export function fairness(edited: KarnakNumbers): string[] {
  return rhythmTapFairness(karnakGame(edited).tuning);
}
