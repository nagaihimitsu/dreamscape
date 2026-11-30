import type { MiniGameRating, MiniGameRules } from "../contract";
import { rhythmTapRules, type RhythmTapRecord, type RhythmTapSummary, type RhythmTapTuning } from "../engines/rhythm_tap/engine";

// The sleeper's knock rules (docs/13 2.4): a rhythm_tap skin that plays call and answer. She knocks on the wall between
// the two rooms and the player knocks the same back, a bar later: four calls (two knocks; then one and a quick three;
// then a syncopated three; at last the two of 「おやすみ」), each answered when the track's joints have counted one bar. The
// beats are the player's answers only (her calls are drawn by the field, on the wall); the answers come at the same
// distances as her calls, so the player has to remember them, not read them off the lane at once. The train's joints
// tick every 0.6 s under it all (the beat to hold on to). The attendant, Samir, knocks three times at the door in the
// middle of the second exchange (rests: not to answer: a knock from the door, not the wall). Nothing is random. Pure.

export type TrainKnockOutcome = "answered" | "mixed_up" | "silent";
/** The knock has no keys of its own (a story's tag never sets one). */
export type TrainKnockParams = Record<string, never>;

/** The track's joints tick this often, and a bar (four ticks) is the distance between her call and the player's answer. */
export const TRAIN_TICK_MS = 600;
export const TRAIN_BAR_MS = 2400;
/** Her calls: when each knock sounds (the first of each call is on a tick of the track, from the first). */
export const TRAIN_CALLS: readonly (readonly number[])[] = [
  [1000, 1600],
  [5200, 5800, 6100, 6400],
  [9400, 9700, 10300],
  [13600, 14200],
];
/** Samir's three knocks at the door (rests: not to answer). */
export const TRAIN_SAMIR = [6600, 6950, 7300] as const;

/** The player's answers: each of her knocks, one bar later. */
export const TRAIN_ANSWERS: readonly number[] = TRAIN_CALLS.flat().map((at) => at + TRAIN_BAR_MS);

/**
 * The knock's numbers. Windows −100/+160 (the quick three are 0.3 s apart), the last two −90/+150; ぴったり −55 to +80; a tap
 * at Samir's knock fools from 0.06 s before it to 0.09 s after. Answered: 9 of the 11 knocks met, none of Samir's answered
 * and at most two taps on nothing (a tap in her call is one).
 */
export const TRAIN_KNOCK_NUMBERS = {
  earlyMs: 100,
  lateMs: 160,
  lastEarlyMs: 90,
  lastLateMs: 150,
  perfectEarlyMs: 55,
  perfectLateMs: 80,
  restEarlyMs: 60,
  restLateMs: 90,
  endAfterMs: 1200,
  answeredHits: 9,
  answeredStrays: 2,
  threeStarPerfects: 8,
} as const;
export type TrainKnockNumbers = { readonly [Key in keyof typeof TRAIN_KNOCK_NUMBERS]: number };

/** The knock as played. */
export interface TrainKnockGame {
  numbers: TrainKnockNumbers;
  tuning: RhythmTapTuning;
  outcome(summary: RhythmTapSummary): TrainKnockOutcome;
  rules: MiniGameRules<TrainKnockParams, TrainKnockOutcome, RhythmTapRecord>;
}

export function trainKnockGame(numbers: TrainKnockNumbers = TRAIN_KNOCK_NUMBERS): TrainKnockGame {
  const beats = [...TRAIN_ANSWERS];
  const tuning: RhythmTapTuning = {
    beats,
    earlyMs: numbers.earlyMs,
    lateMs: numbers.lateMs,
    peak: { from: beats.length - 2, earlyMs: numbers.lastEarlyMs, lateMs: numbers.lastLateMs },
    perfect: { earlyMs: numbers.perfectEarlyMs, lateMs: numbers.perfectLateMs },
    endAfterMs: numbers.endAfterMs,
    rests: { at: [...TRAIN_SAMIR], earlyMs: numbers.restEarlyMs, lateMs: numbers.restLateMs },
  };
  const outcome = (summary: RhythmTapSummary): TrainKnockOutcome => {
    if (summary.taps === 0) return "silent";
    return summary.hits >= numbers.answeredHits && summary.fooled === 0 && summary.strays <= numbers.answeredStrays ? "answered" : "mixed_up";
  };
  /** The result card's ★ (display only): answered ★2, with 8 or more right on the knock ★3; mixed up ★1; no knock none. */
  const rate = (summary: RhythmTapSummary, given: TrainKnockOutcome): MiniGameRating | null => {
    if (summary.taps === 0) return null;
    const stars = given === "answered" ? (summary.perfects >= numbers.threeStarPerfects ? 3 : 2) : 1;
    return { stars, scoreJa: `ぴったり ${summary.perfects}回・${beats.length}回中${summary.hits}回` };
  };
  const rules = rhythmTapRules<TrainKnockParams, TrainKnockOutcome>(tuning, outcome, {
    answered: { hit: () => true },
    mixed_up: { hit: (index) => index < 6, strays: [TRAIN_SAMIR[0]] },
    silent: {},
  }, rate);
  return { numbers, tuning, outcome, rules };
}

export const TRAIN_KNOCK_GAME = trainKnockGame();
export const trainKnockRules = TRAIN_KNOCK_GAME.rules;
