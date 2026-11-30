import { rhythmTapFairness } from "../engines/rhythm_tap/engine";
import { rhythmTapPlay } from "../engines/rhythm_tap/EnginePlay";
import { MINARET_NUMBERS, minaretGame, minaretRules, type MinaretNumbers } from "./rules";
import { minaretClimbSkin, minaretClimbSkinFor } from "./Skin";

// What the definition's load() reads (docs/13 2.3): the minaret climb's play (the rhythm_tap engine with its skin) and its
// rules; its numbers (E1), and the same with Debug's room's edited numbers (retune; never in a story) and what in them the
// engine finds unfair (fairness: the room says so).
export const Play = rhythmTapPlay(minaretClimbSkin);
export { minaretRules as rules };
export const tuning = MINARET_NUMBERS;
export function retune(edited: MinaretNumbers) {
  const game = minaretGame(edited);
  return { Play: rhythmTapPlay(minaretClimbSkinFor(game)), rules: game.rules };
}
export function fairness(edited: MinaretNumbers): string[] {
  return rhythmTapFairness(minaretGame(edited).tuning);
}
