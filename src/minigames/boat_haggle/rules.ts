import type { MiniGameRules } from "../contract";
import {
  stepPickAutoRecord, stepPickEnding, stepPickMoodPush, stepPickRoutine, stepPickStanding, stepPickStretchAt, type StepPickRecord, type StepPickStanding,
  type StepPickStretch, type StepPickTuning,
} from "../engines/step_pick/engine";

// The carved boat's haggle (docs/13 2.4): a step_pick skin with moods, at Adly's stall in Khan el-Khalili on the evening of
// the arrival. It is the heroine's first haggle ever, for the one boat whose sail is tied with real rope; the player reads
// the stall owner's face and gives her the cue for her line about the rope (「この縄、本物ですよね」). Adly is proud of the
// boat: while he boasts of it or calls to the passers-by, her line bounces; when his eyes go to the rope knot (he knows it
// is real), it lands and the tag comes down a step: EGP 600, 500, 400, 300. At EGP 500 he also turns his back (「全部売れる
// 店だ」: a bluff), which her line calls at once. At EGP 300 he has nothing left to give (every line bounces). A line that
// bounced makes him stubborn: from then on he goes no lower than EGP 400 (the tags say so). Three bounced lines, 「任せる」 or
// a long while of nothing, and she haggles by herself, shyly but firmly. The story pays what it pays for each outcome (300,
// 400, 350); the play never passes a number. Time alone never lowers a price; his moods follow the numbers and what the
// player did, never the seed (docs/13 2.8). Pure.

export type BoatHaggleOutcome = "rope_deal" | "ground_deal" | "her_own_deal";
/** The haggle has no keys of its own. */
export type BoatHaggleParams = object;

/** The tags the player is shown at each step (display only: the story pays by the outcome). */
export const BOAT_PRICES = [600, 500, 400, 300] as const;
/** Once a line has bounced, he goes no lower than this (the tag stays there; taken, it is `ground_deal`). */
export const BOAT_STUBBORN_PRICE = 400;
/** The step whose tag is the stubborn price: the take works from there on. */
export const BOAT_TAKE_STEP = BOAT_PRICES.indexOf(BOAT_STUBBORN_PRICE);

/** How Adly looks in each stretch of his routine (the field's drawing and words follow it). */
export type BoatLook = "boast" | "street" | "knot" | "turn" | "settle";

/** The haggle's numbers (E1; Debug's room edits them for its next play). Times in ms. */
export const BOAT_NUMBERS = {
  /** The bounced lines he takes; the next ends the cueing (she haggles by herself). */
  patience: 3,
  /** Cues closer together than this count once. */
  pushGapMs: 400,
  /** Doing nothing this long ends the cueing (she haggles by herself). */
  idleMs: 12000,
  /** His first boast at EGP 600, and later boasts. */
  boastFirstMs: 1500,
  boastMs: 1300,
  /** Calling to the passers-by (his eyes on the street). */
  streetMs: 1100,
  /** His eyes on the rope knot (a line lands). */
  knotMs: 1200,
  /** At EGP 500: his back turned (「全部売れる店だ」, a bluff her line calls). */
  turnMs: 1500,
  /** At EGP 300: he is settled. */
  settleMs: 1500,
} as const;
export type BoatNumbers = { readonly [Key in keyof typeof BOAT_NUMBERS]: number };

const ms = (value: number) => Math.max(1, Math.round(value));
const closed = (look: BoatLook, length: number): StepPickStretch => ({ mood: "closed", ms: ms(length), look });
const open = (look: BoatLook, length: number): StepPickStretch => ({ mood: "open", ms: ms(length), look });

/** His routines for numbers: `[price][landed lines]`, each from the moment the play came there. */
export function boatRoutines(numbers: BoatNumbers): StepPickStretch[][][] {
  const knot = open("knot", numbers.knotMs);
  const boast = closed("boast", numbers.boastMs);
  const street = closed("street", numbers.streetMs);
  const six = [closed("boast", numbers.boastFirstMs), street, knot, boast, knot];
  const five = [street, boast, { mood: "feint" as const, ms: ms(numbers.turnMs), look: "turn" }, street, knot];
  const four = [boast, street, boast, knot];
  return [[six], [five], [four], [[closed("settle", numbers.settleMs)]]];
}

/** The engine's steps for numbers: four tags, one landed line each, his routines and his patience. */
export function boatTuning(numbers: BoatNumbers): StepPickTuning {
  return {
    pushesPerStep: [1, 1, 1], pushLimit: null, pushGapMs: Math.max(0, Math.round(numbers.pushGapMs)), idleMs: Math.max(1, Math.round(numbers.idleMs)),
    moods: { routines: boatRoutines(numbers), patience: Math.max(1, Math.round(numbers.patience)) },
  };
}

/** The tag on show for where the play stands: the step's, but no lower than the stubborn price once a line has bounced. */
export function boatShownPrice(step: number, bounces: number): number {
  const price = BOAT_PRICES[Math.min(Math.max(0, step), BOAT_PRICES.length - 1)];
  return bounces > 0 ? Math.max(price, BOAT_STUBBORN_PRICE) : price;
}

/**
 * The outcome of a record: taken at EGP 300 without a bounced line (`rope_deal`); taken at EGP 400, or after a bounced line
 * (the tag stays at 400: `ground_deal`); else (his patience gone, 「任せる」, a long while of nothing, a take before 400)
 * she haggles by herself (`her_own_deal`).
 */
export function boatOutcomeOf(record: StepPickRecord, tuning: StepPickTuning): BoatHaggleOutcome {
  const ending = stepPickEnding(record, tuning);
  if (ending.kind !== "take" || ending.step < BOAT_TAKE_STEP) return "her_own_deal";
  const takenAt = record?.end?.ms ?? Infinity;
  const { bounces } = stepPickStanding(record?.pushes ?? [], tuning, takenAt).standing;
  return boatShownPrice(ending.step, bounces) < BOAT_STUBBORN_PRICE ? "rope_deal" : "ground_deal";
}

/** The first time at or after `from` that the routine of where the play stands is in a mood of `moods`, a little into it. */
function nextAt(tuning: StepPickTuning, standing: StepPickStanding, from: number, moods: readonly string[]): number {
  const routine = stepPickRoutine(tuning, standing);
  for (let at = Math.max(from, standing.since); at < standing.since + 120000; at += 50) {
    const { stretch, intoMs } = stepPickStretchAt(routine, at - standing.since);
    if (moods.includes(stretch.mood) && intoMs >= Math.min(300, stretch.ms / 2)) return at;
  }
  return from;
}

/** 「おまかせ」's ground deal: one line into his first boast (it bounces), then the clean way down to the last tag, then the take (at 400). */
export function boatGroundRecord(tuning: StepPickTuning): StepPickRecord {
  const pushes: number[] = [600];
  let standing = stepPickMoodPush(tuning, { step: 0, landed: 0, bounces: 0, since: 0 }, 600).standing;
  let at = 600;
  const last = tuning.pushesPerStep.length;
  while (standing.step < last && pushes.length < 20) {
    at = nextAt(tuning, standing, at + tuning.pushGapMs + 50, ["open", "feint"]);
    pushes.push(at);
    standing = stepPickMoodPush(tuning, standing, at).standing;
  }
  return { pushes, end: { kind: "take", ms: at + 700 } };
}

/** The haggle's game for numbers (Debug's room edits them): tuning and rules. */
export function boatGame(numbers: BoatNumbers = BOAT_NUMBERS) {
  const tuning = boatTuning(numbers);
  const rope = stepPickAutoRecord({ kind: "take", step: BOAT_PRICES.length - 1 }, tuning);
  const ground = boatGroundRecord(tuning);
  const herOwn = stepPickAutoRecord({ kind: "leave" }, tuning);
  const rules: MiniGameRules<BoatHaggleParams, BoatHaggleOutcome, StepPickRecord> = {
    outcomeOf: (record) => boatOutcomeOf(record, tuning),
    autoRecord: (outcome) => {
      if (outcome === "rope_deal") return rope;
      if (outcome === "ground_deal") return ground;
      if (outcome === "her_own_deal") return herOwn;
      throw new Error(`No boat haggle record gives ${outcome}`);
    },
  };
  return { numbers, tuning, rules };
}
export type BoatGame = ReturnType<typeof boatGame>;
export const BOAT_GAME = boatGame();
export const boatHaggleRules = BOAT_GAME.rules;
