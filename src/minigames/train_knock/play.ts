import { rhythmTapFairness } from "../engines/rhythm_tap/engine";
import { rhythmTapPlay } from "../engines/rhythm_tap/EnginePlay";
import { TRAIN_KNOCK_NUMBERS, trainKnockGame, trainKnockRules, type TrainKnockNumbers } from "./rules";
import { trainKnockSkin, trainKnockSkinFor } from "./Skin";

// What the definition's load() reads (docs/13 2.3): the sleeper's knock play (the rhythm_tap engine with its skin) and its
// rules; its numbers (E1), and the same with Debug's room's edited numbers (retune; never in a story) and what in them the
// engine finds unfair (fairness: the room says so).
export const Play = rhythmTapPlay(trainKnockSkin);
export { trainKnockRules as rules };
export const tuning = TRAIN_KNOCK_NUMBERS;
export function retune(edited: TrainKnockNumbers) {
  const game = trainKnockGame(edited);
  return { Play: rhythmTapPlay(trainKnockSkinFor(game)), rules: game.rules };
}
export function fairness(edited: TrainKnockNumbers): string[] {
  return rhythmTapFairness(trainKnockGame(edited).tuning);
}
