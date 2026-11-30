import type { MiniGameRules } from "../contract";
import {
  stepPickEnding, stepPickMoodPush, stepPickAutoRecord, stepPickRoutine, stepPickStanding, stepPickStretchAt, type StepPickRecord, type StepPickStanding,
  type StepPickStretch, type StepPickTuning,
} from "../engines/step_pick/engine";

// The white galabeya's haggle (docs/13 2.4): a step_pick skin with moods, in Luxor's cloth stall. The story's choice has
// already fixed the price (Seven hundred? is the player's number, and the story pays it whatever happens here), so what
// the play decides is how the haggle goes, never what is paid: the seller's counters come down EGP 850, 750, 700 with one
// landed push each, and the player takes 700 at the last one. The other haggle (raju_haggle) is read from the seller's own
// tells; this one is read from the heroine: she watches his face from the side and winks just before his real sigh. So the
// order of the seller's routine is what is learnt: he folds the cloth (a push bounces), his stage sigh, big, a hand on his
// chest (a push bounces: it comes with no wink from her), her wink (a push bounces: not yet), then his small real sigh
// (a push lands: his price comes down a step). At EGP 750 he also turns to look at the shelf behind as if to check his
// stock (a bluff: a push then calls it and the price drops at once). At EGP 700 he has nothing left to give (every push
// bounces): the player takes it. Three bounces and he turns away from the haggler (the heroine steps in and closes it
// with a smile), and so does a long while of nothing, or 「彼女に任せる」. Time alone never lowers a price; the heroine's
// wink is looks and a cue, never rules (his moods follow the numbers, never the seed: docs/13 2.8). Pure.

export type GalabeyaOutcome = "clean_deal" | "ground_deal" | "she_closed";
/** The haggle has no keys of its own. */
export type GalabeyaParams = object;

/** What the player is shown the seller asking at each step (the story pays 700 whatever; this is the counters on the tag). */
export const GALABEYA_PRICES = [850, 750, 700] as const;

/** How the seller looks in each stretch of his routine (the field's drawing and words follow it). */
export type GalabeyaLook = "fold" | "stage" | "shelf" | "wink" | "sigh" | "settle";

/** The haggle's numbers (E1; Debug's room edits them for its next play). Times in ms. */
export const GALABEYA_NUMBERS = {
  /** The bounced pushes he takes; the next ends the haggle (she closes it). */
  patience: 3,
  /** Pushes closer together than this count once. */
  pushGapMs: 400,
  /** Doing nothing this long ends the haggle (she closes it). */
  idleMs: 12000,
  /** At EGP 850: his first folding, and later foldings. */
  foldFirstMs: 1500,
  foldMs: 1400,
  /** Her wink (a push bounces: the sigh is next) and his real sigh (a push lands). */
  winkMs: 800,
  sighMs: 1300,
  /** At EGP 750: his stage sigh (no wink: a push bounces) and his look at the shelf (a push calls the bluff). */
  stageMs: 1200,
  shelfMs: 1400,
  /** At EGP 700: he is settled; the player takes it. */
  settleMs: 1500,
} as const;
export type GalabeyaNumbers = { readonly [Key in keyof typeof GALABEYA_NUMBERS]: number };

const ms = (value: number) => Math.max(1, Math.round(value));
const closed = (look: GalabeyaLook, length: number): StepPickStretch => ({ mood: "closed", ms: ms(length), look });
const open = (look: GalabeyaLook, length: number): StepPickStretch => ({ mood: "open", ms: ms(length), look });

/** His routines for numbers: `[price][landed pushes]`, each from the moment the play came there. */
export function galabeyaRoutines(numbers: GalabeyaNumbers): StepPickStretch[][][] {
  const wink = closed("wink", numbers.winkMs);
  const sigh = open("sigh", numbers.sighMs);
  const nine = [closed("fold", numbers.foldFirstMs), wink, sigh, closed("fold", numbers.foldMs), wink, sigh];
  const eight = [closed("stage", numbers.stageMs), closed("fold", numbers.foldMs), { mood: "feint" as const, ms: ms(numbers.shelfMs), look: "shelf" },
    closed("stage", numbers.stageMs), wink, sigh];
  return [[nine], [eight], [[closed("settle", numbers.settleMs)]]];
}

/** The engine's steps for numbers: three prices, one landed push each, his routines and his patience. */
export function galabeyaTuning(numbers: GalabeyaNumbers): StepPickTuning {
  return {
    pushesPerStep: [1, 1], pushLimit: null, pushGapMs: Math.max(0, Math.round(numbers.pushGapMs)), idleMs: Math.max(1, Math.round(numbers.idleMs)),
    moods: { routines: galabeyaRoutines(numbers), patience: Math.max(1, Math.round(numbers.patience)) },
  };
}

/** How many pushes of a record bounced. */
function bouncesOf(record: StepPickRecord, tuning: StepPickTuning): number {
  return stepPickStanding(record.pushes, tuning).standing.bounces;
}

/**
 * The outcome of a record: taken at EGP 700 without a bounce, taken at 700 after a bounce or two, else (his patience gone,
 * 「彼女に任せる」, a long while of nothing, a take before 700) she closes it. The price is the story's whatever the outcome.
 */
export function galabeyaOutcomeOf(record: StepPickRecord, tuning: StepPickTuning): GalabeyaOutcome {
  const ending = stepPickEnding(record, tuning);
  if (ending.kind !== "take" || ending.step < GALABEYA_PRICES.length - 1) return "she_closed";
  return bouncesOf(record, tuning) === 0 ? "clean_deal" : "ground_deal";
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

/** 「おまかせ」's ground deal: one push into his first folding (it bounces), then the clean way to EGP 700, then the take. */
export function galabeyaGroundRecord(tuning: StepPickTuning): StepPickRecord {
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
export function galabeyaGame(numbers: GalabeyaNumbers = GALABEYA_NUMBERS) {
  const tuning = galabeyaTuning(numbers);
  const clean = stepPickAutoRecord({ kind: "take", step: GALABEYA_PRICES.length - 1 }, tuning);
  const ground = galabeyaGroundRecord(tuning);
  const closedByHer = stepPickAutoRecord({ kind: "leave" }, tuning);
  const rules: MiniGameRules<GalabeyaParams, GalabeyaOutcome, StepPickRecord> = {
    outcomeOf: (record) => galabeyaOutcomeOf(record, tuning),
    autoRecord: (outcome) => {
      if (outcome === "clean_deal") return clean;
      if (outcome === "ground_deal") return ground;
      if (outcome === "she_closed") return closedByHer;
      throw new Error(`No galabeya haggle record gives ${outcome}`);
    },
  };
  return { numbers, tuning, rules };
}
export type GalabeyaGame = ReturnType<typeof galabeyaGame>;
export const GALABEYA_GAME = galabeyaGame();
export const galabeyaRules = GALABEYA_GAME.rules;
