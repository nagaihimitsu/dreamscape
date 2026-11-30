import type { MiniGameRating, MiniGameRules } from "../contract";
import { rhythmTapRules, type RhythmTapRecord, type RhythmTapSummary, type RhythmTapTuning } from "../engines/rhythm_tap/engine";

// The Karnak count's rules (docs/13 2.4): a rhythm_tap skin, and a very slow one. She walks round the stone scarab on the
// sacred lake's edge, seven times, and the player counts her laps without a word: one tap each time she passes in front of
// the scarab's head. A lap takes two to three seconds, not a beat to keep time by, so the player has to watch her, not
// the clock: the lap before a stall (a tour group crosses the path and she stops for them) is a long one, the two laps that
// follow are quicker (she passes the old men ahead), the seventh is the longest (she slows, shy). Other walkers pass the
// scarab's head too (two of them, not to count: rests), the second right before her last lap comes round. A count that
// is not seven (one too many, one too few) is no count. Nothing is random. Pure.

export type KarnakOutcome = "counted_seven" | "miscounted";
/** The count has no keys of its own (a story's tag never sets one). */
export type KarnakParams = Record<string, never>;

/** Her laps: when she passes in front of the scarab's head (the beats). */
export const KARNAK_LAPS = [2600, 4600, 6600, 9400, 11100, 12800, 15800] as const;
/** The other walkers who pass in front of the scarab's head (not hers: rests) and the tour group who cross the path (she stops). */
export const KARNAK_REST_KINDS = ["walker", "group", "walker"] as const;
export const KARNAK_RESTS = [5600, 8000, 14300] as const;
/** How long a lap before the first one took (she started walking this long before her first pass). */
export const KARNAK_FIRST_LAP_MS = 2000;
/** She stands still this long either side of the tour group's crossing. */
export const KARNAK_STALL_MS = 420;
/** The other walkers' lap, one round of the scarab (they pass its head at each of their rests, and 8.7 s apart). */
export const KARNAK_WALKER_LAP_MS = 8700;

/**
 * The count's numbers. Wide windows (−200/+320: a lap is long and nothing is faster than a lap), the seventh's −250/+450;
 * ぴったり −90 to +150; a tap at another walker's pass or the group's crossing fools from 0.12 s before it to 0.16 s after.
 * Seven is counted when all seven are met and not one tap is extra. ★3 with five right on her pass.
 */
export const KARNAK_NUMBERS = {
  earlyMs: 200,
  lateMs: 320,
  lastEarlyMs: 250,
  lastLateMs: 450,
  perfectEarlyMs: 90,
  perfectLateMs: 150,
  restEarlyMs: 120,
  restLateMs: 160,
  endAfterMs: 1200,
  threeStarPerfects: 5,
} as const;
export type KarnakNumbers = { readonly [Key in keyof typeof KARNAK_NUMBERS]: number };

/** The count as played. */
export interface KarnakGame {
  numbers: KarnakNumbers;
  tuning: RhythmTapTuning;
  outcome(summary: RhythmTapSummary): KarnakOutcome;
  rules: MiniGameRules<KarnakParams, KarnakOutcome, RhythmTapRecord>;
}

export function karnakGame(numbers: KarnakNumbers = KARNAK_NUMBERS): KarnakGame {
  const beats = [...KARNAK_LAPS];
  const tuning: RhythmTapTuning = {
    beats,
    earlyMs: numbers.earlyMs,
    lateMs: numbers.lateMs,
    peak: { from: beats.length - 1, earlyMs: numbers.lastEarlyMs, lateMs: numbers.lastLateMs },
    perfect: { earlyMs: numbers.perfectEarlyMs, lateMs: numbers.perfectLateMs },
    endAfterMs: numbers.endAfterMs,
    rests: { at: [...KARNAK_RESTS], earlyMs: numbers.restEarlyMs, lateMs: numbers.restLateMs },
  };
  /** Seven laps met and no tap beyond them (a tap at another walker's pass, between laps or one too many is an extra). */
  const outcome = (summary: RhythmTapSummary): KarnakOutcome => (summary.hits === beats.length && summary.strays === 0 ? "counted_seven" : "miscounted");
  /** The result card's ★ (display only): seven counted ★2, five or more right on her pass ★3; any other count ★1; no tap at all none. */
  const rate = (summary: RhythmTapSummary, given: KarnakOutcome): MiniGameRating | null => {
    if (summary.taps === 0) return null;
    const stars = given === "counted_seven" ? (summary.perfects >= numbers.threeStarPerfects ? 3 : 2) : 1;
    return { stars, scoreJa: `数えたのは ${summary.taps}回` };
  };
  const rules = rhythmTapRules<KarnakParams, KarnakOutcome>(tuning, outcome, {
    counted_seven: { hit: () => true },
    miscounted: { hit: (index) => index < 5, strays: [KARNAK_RESTS[0]] },
  }, rate);
  return { numbers, tuning, outcome, rules };
}

export const KARNAK_GAME = karnakGame();
export const karnakRules = KARNAK_GAME.rules;

/**
 * Where she is on her lap at a moment (the field's look only, never the outcome): the laps passed (0 to 7), how far round
 * the lap she is (0 to 1; 0 and 1 are the scarab's head), and whether she is standing still for the tour group. Each lap
 * runs from her last pass to the next; the first from `KARNAK_FIRST_LAP_MS` before her first. A lap with the group's crossing
 * in it keeps her still for `KARNAK_STALL_MS` either side of it, the rest of the lap at an even pace.
 */
export function karnakWalk(ms: number): { laps: number; frac: number; stalled: boolean } {
  const starts = [KARNAK_LAPS[0] - KARNAK_FIRST_LAP_MS, ...KARNAK_LAPS];
  if (ms <= starts[0]) return { laps: 0, frac: 0, stalled: false };
  if (ms >= KARNAK_LAPS[KARNAK_LAPS.length - 1]) return { laps: KARNAK_LAPS.length, frac: 0, stalled: false };
  const lap = starts.findIndex((_, index) => ms < starts[index + 1]);
  const from = starts[lap];
  const to = starts[lap + 1];
  const crossing = KARNAK_RESTS.find((at, index) => KARNAK_REST_KINDS[index] === "group" && at > from && at < to);
  if (crossing === undefined) return { laps: lap, frac: (ms - from) / (to - from), stalled: false };
  const stallFrom = crossing - KARNAK_STALL_MS;
  const stallTo = crossing + KARNAK_STALL_MS;
  const moving = to - from - (stallTo - stallFrom);
  const travelled = Math.min(ms, stallFrom) - from + Math.max(0, ms - stallTo);
  return { laps: lap, frac: travelled / moving, stalled: ms >= stallFrom && ms < stallTo };
}
