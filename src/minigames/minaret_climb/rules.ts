import type { MiniGameRating, MiniGameRules } from "../contract";
import {
  rhythmTapPick, rhythmTapRules, rhythmTapSteps, type RhythmTapPhrase, type RhythmTapRecord, type RhythmTapSummary, type RhythmTapTuning,
} from "../engines/rhythm_tap/engine";

// The minaret climb's rules (docs/13 2.4): a rhythm_tap skin. She goes up the outside spiral stair ahead of the player and
// the player takes each step as hers lands: her gait is the beat, and it changes with the stair (a slow few steps, a gust
// at the wall where she stops and puts a hand on the stone, a quicker stretch on the outer curve, a corner where she stops
// again, and at the top a long last step as she turns and holds out a hand). A tap in a gust or at the corner is one step
// too many (a rest). Nothing ends the climb early: a slip only leaves the player a step behind her. Nothing is random. Pure.

export type MinaretOutcome = "in_step" | "paused" | "she_waited";
/** The climb has no keys of its own (a story's tag never sets one). */
export type MinaretParams = Record<string, never>;

/** The stair's phrases (each its own pace): `x` a step, `X` the big last step, `o` a stop (not to tap), `.` a step with nothing. */
export const MINARET_PHRASES: readonly (RhythmTapPhrase & { name: "count" | "slow" | "wind" | "outer" | "corner" | "top" })[] = [
  { name: "count", stepMs: 350, steps: "x.x." },
  { name: "slow", stepMs: 330, steps: "x.x.x." },
  { name: "wind", stepMs: 330, steps: "o.x.x." },
  { name: "outer", stepMs: 230, steps: "x.x.x.x.x.x." },
  { name: "corner", stepMs: 330, steps: "o.o.x.x." },
  { name: "top", stepMs: 450, steps: "x.x.X" },
];

/**
 * The climb's numbers. Windows −120/+200 (wider late: the sound and the picture come after the clock's beat), the top's
 * −100/+170; ぴったり −60 to +100; a tap at a stop fools from 0.1 s before it to 0.14 s after. In step: 13 of the 16 steps
 * and no more than one tap at a stop; paused: a second tap at a stop, or 8 steps; fewer than that, she waited at the top.
 */
export const MINARET_NUMBERS = {
  firstMs: 1100,
  earlyMs: 120,
  lateMs: 200,
  topEarlyMs: 100,
  topLateMs: 170,
  perfectEarlyMs: 60,
  perfectLateMs: 100,
  restEarlyMs: 100,
  restLateMs: 140,
  endAfterMs: 1100,
  inStepHits: 13,
  pausedFooled: 2,
  pausedHits: 8,
  threeStarPerfects: 10,
} as const;
export type MinaretNumbers = { readonly [Key in keyof typeof MINARET_NUMBERS]: number };

/** The climb as played: her steps (the count-in's too), the beats to tap, the stops, the top. */
export interface MinaretGame {
  numbers: MinaretNumbers;
  countIn: readonly number[];
  tuning: RhythmTapTuning;
  /** When the last phrase (the top) starts: her last stretch. */
  topFromMs: number;
  outcome(summary: RhythmTapSummary): MinaretOutcome;
  rules: MiniGameRules<MinaretParams, MinaretOutcome, RhythmTapRecord>;
}

export function minaretGame(numbers: MinaretNumbers = MINARET_NUMBERS): MinaretGame {
  // The phrases one after another from the first step (the count-in); each phrase starts where the one before ended.
  const sections: { name: string; steps: ReturnType<typeof rhythmTapSteps>["steps"] }[] = [];
  let at = numbers.firstMs;
  let topFromMs = at;
  for (const phrase of MINARET_PHRASES) {
    const played = rhythmTapSteps(at, [phrase]);
    sections.push({ name: phrase.name, steps: played.steps });
    if (phrase.name === "top") topFromMs = at;
    at = played.endMs;
  }
  const [count, ...climb] = sections;
  const steps = climb.flatMap((section) => section.steps);
  const countIn = rhythmTapPick(count.steps, "xX");
  const beats = rhythmTapPick(steps, "xX");
  const restsAt = rhythmTapPick(steps, "o");
  const tuning: RhythmTapTuning = {
    beats,
    earlyMs: numbers.earlyMs,
    lateMs: numbers.lateMs,
    peak: { from: beats.findIndex((beat) => beat >= topFromMs), earlyMs: numbers.topEarlyMs, lateMs: numbers.topLateMs },
    perfect: { earlyMs: numbers.perfectEarlyMs, lateMs: numbers.perfectLateMs },
    endAfterMs: numbers.endAfterMs,
    rests: { at: restsAt, earlyMs: numbers.restEarlyMs, lateMs: numbers.restLateMs },
  };
  const outcome = (summary: RhythmTapSummary): MinaretOutcome => {
    if (summary.taps === 0) return "she_waited";
    if (summary.fooled >= numbers.pausedFooled) return "paused";
    if (summary.hits >= numbers.inStepHits) return "in_step";
    return summary.hits >= numbers.pausedHits ? "paused" : "she_waited";
  };
  /** The result card's ★ (display only): in step ★2, with 10 or more right on her step and no tap at a stop ★3; paused or a step behind ★1; no step taken none. */
  const rate = (summary: RhythmTapSummary, given: MinaretOutcome): MiniGameRating | null => {
    if (summary.taps === 0) return null;
    const stars = given === "in_step" ? (summary.perfects >= numbers.threeStarPerfects && summary.fooled === 0 ? 3 : 2) : 1;
    return { stars, scoreJa: `ぴったり ${summary.perfects}歩・${beats.length}歩中${summary.hits}歩` };
  };
  const rules = rhythmTapRules<MinaretParams, MinaretOutcome>(tuning, outcome, {
    in_step: { hit: () => true },
    paused: { hit: (index) => index < numbers.pausedHits + 2 },
    she_waited: { hit: (index) => index < 3 },
  }, rate);
  return { numbers, countIn, tuning, topFromMs, outcome, rules };
}

export const MINARET_GAME = minaretGame();
export const minaretRules = MINARET_GAME.rules;
