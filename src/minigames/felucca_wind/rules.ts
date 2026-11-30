import type { MiniGameRules } from "../contract";
import { cueTapRules, cueTapScriptFairness, cueTapTuningFor, type CueTapRecord, type CueTapScript, type CueTapTuning } from "../engines/cue_tap/engine";

// The felucca's wind (docs/13 2.4): a cue_tap skin with a script. On the Nile the wind has dropped; Abbas has handed the
// player the sail's rope (the sheet), the heroine holds the tiller, and the next gust comes across the water from the
// north (the right of the field). One tap hauls the rope in: as the gust reaches the boat, the sail takes it at once
// (`caught`); a moment early, the sail is pinned tight when the gust hits and the boat heels (`heeled`); a moment late or
// after, the gust hits a slack sail and it flogs (`flapped`); hauled in far too early (at one of the river's fake-outs) or
// not at all, Abbas takes the rope and does it himself (`abbas`).
//
// The river's fake-outs before the real gust (round 3's 「読ませる」, docs/13 2.4 「cue_tap の台本」): the pennant at the mast
// head lifts in a puff (a feint: only a flinch hauls at it); a small, pale cat's paw comes across the water and dies out
// before it reaches the boat (a rest: she calls 「来た？」 as it comes; it fades well before it would arrive); a motor boat
// crosses far out and its wake rolls in and rocks the hull (a decoy: lines, not a dark patch, all along). Then the real
// gust: a broad dark patch with white glints that comes at the same pace as the fake one, until its front races ahead
// (the late change: it arrives sooner than its pace said). Nothing is random: the same river every time.
//
// Practice (the tag's `warmup`, which only practice sets) is a plain gust of its own (feluccaWarmupPlan): one patch comes
// straight across and arrives, with wider windows; no pennant, no fake, no boat, nothing said. Pure.

export type FeluccaOutcome = "caught" | "heeled" | "flapped" | "abbas";
/** The tag's keys: practice's plain gust (practice sets it; a story never writes it). */
export type FeluccaParams = { warmup?: "yes" };

/** Whether a play is practice's plain gust (the definition's practice sets `warmup`). */
export const isFeluccaWarmup = (params: FeluccaParams): boolean => params.warmup === "yes";

/**
 * The river's tuning (E1; Debug's room edits these numbers). Times are from the play's start (the host's 「スタート！」).
 * The windows are wider after the gust arrives than before it (a phone lands a tap late).
 */
export const FELUCCA_TUNING = {
  /** Dead calm first: the slack sail, the still water, the rope in the hands (a haul in it does not count). */
  calmMs: 1000,
  /** This long after, the pennant at the mast head lifts in a puff, for flickMs (a feint). */
  flickAfterMs: 600,
  flickMs: 420,
  /** This long after the flick, a small cat's paw starts across the water (it would reach the boat in travelMs)… */
  puffAfterMs: 300,
  /** …and this long after it started, it begins to fade (gone fadeMs later, short of the boat). */
  puffFadeAfterMs: 1500,
  fadeMs: 600,
  /** A gust's (and the fake's) pace across the water: from the far water to the boat. */
  travelMs: 2400,
  /** This long after the fake started, the motor boat comes into view far out; its wake reaches the hull wakeMs later. */
  boatAfterMs: 2300,
  wakeMs: 1500,
  /** This long after the boat comes into view, the real gust starts across (at the same pace)… */
  gustAfterMs: 1200,
  /** …and this long after it started, its front races ahead: it arrives surgeMs later. */
  surgeAfterMs: 1500,
  surgeMs: 450,
  /** After the gust arrives, a play without a haul ends this long after (Abbas has the rope by then). */
  noneAfterMs: 700,
  /** Hauled in at a fake-out: Abbas reaches over and takes the rope this long after (the play ends there). */
  takeMs: 900,
  cleanEarlyMs: 80,
  cleanLateMs: 120,
  nearEarlyMs: 260,
  nearLateMs: 300,
};
export type FeluccaTuning = typeof FELUCCA_TUNING;

/** The river worked out from a tuning: the flick, the fake gust, the boat and its wake, the real gust, and the script. */
export interface FeluccaPlan {
  /** The pennant lifts then, for flickMs. */
  flick: number;
  /** The fake gust: starts across, would arrive, starts to fade, gone. */
  puff: { start: number; arrive: number; fade: number; gone: number };
  /** The motor boat comes into view; its wake reaches the hull. */
  boat: { start: number; wake: number };
  /** The real gust: starts across, its front races ahead, arrives. */
  gust: { start: number; surge: number; arrive: number };
  script: CueTapScript;
  tuning: CueTapTuning;
}

/** When a flinch at a feint hauls: as the pennant lifts (a startled hand pulls at once). */
const FLINCH_MS = 200;

/** The river's script worked out from a tuning (the story's, or Debug's room's edited one). */
export function feluccaPlan(t: FeluccaTuning): FeluccaPlan {
  const flick = t.calmMs + t.flickAfterMs;
  const puffStart = flick + t.flickMs + t.puffAfterMs;
  const puff = { start: puffStart, arrive: puffStart + t.travelMs, fade: puffStart + t.puffFadeAfterMs, gone: puffStart + t.puffFadeAfterMs + t.fadeMs };
  const boatStart = puffStart + t.boatAfterMs;
  const boat = { start: boatStart, wake: boatStart + t.wakeMs };
  const gustStart = boatStart + t.gustAfterMs;
  const surge = gustStart + t.surgeAfterMs;
  const gust = { start: gustStart, surge, arrive: surge + t.surgeMs };
  const script: CueTapScript = {
    start: t.calmMs, moment: gust.arrive, end: gust.arrive + t.noneAfterMs,
    // At its pace (as the fake one came) the gust would arrive travelMs after it started; the surge shows it comes sooner.
    read: { guessAt: gustStart + t.travelMs, tellAt: surge },
    traps: [
      { kind: "feint", at: flick + FLINCH_MS, tellAt: flick },
      // The fake: it promised to arrive at its pace, and fades well before.
      { kind: "rest", at: puff.arrive, tellAt: puff.fade },
      // The wake: white lines from the boat far out, never a dark patch.
      { kind: "decoy", at: boat.wake, tellAt: boat.start },
    ],
  };
  return { flick, puff, boat, gust, script, tuning: cueTapTuningFor(script, t) };
}

/**
 * The fake-out a haul fell for, for the score line (as the monkey's 「殻で手を閉じた」), or null (the seconds off): the
 * pennant's lift (until the fake gust starts), the fake gust (until a little after the boat shows), the wake (until a
 * little after it reached the hull). A haul once the real gust's front races ahead is judged on it alone.
 */
export function feluccaTrapJa(plan: FeluccaPlan, tapMs: number): string | null {
  if (tapMs < plan.flick || tapMs >= plan.gust.surge) return null;
  if (tapMs < plan.puff.start) return "旗のはためきで引いた";
  if (tapMs < plan.boat.start + WAKE_NAMED_MS) return "消えた風で引いた";
  return tapMs <= plan.boat.wake + WAKE_NAMED_MS ? "波で引いた" : null;
}
/** A haul this long after the boat shows (and up to this long after its wake reached the hull) fell for the wake. */
const WAKE_NAMED_MS = 600;

/** Whether a haul was far too early (an early miss: at a fake-out or long before the gust): Abbas takes the rope. */
export function feluccaTaken(plan: FeluccaPlan, tapMs: number | null): boolean {
  return tapMs !== null && tapMs < plan.gust.arrive - plan.tuning.nearEarlyMs;
}

/**
 * Practice's gust (the tag's `warmup`): one plain patch that teaches the haul and nothing of the real river's fake-outs.
 * A short calm (hauls do not count), then a patch comes straight across at one pace and arrives; the windows are wider
 * than the story's. Its own numbers: Debug's room edits only the story's tuning.
 */
export const FELUCCA_WARMUP = {
  calmMs: 600,
  travelMs: 1800,
  noneAfterMs: 500,
  cleanEarlyMs: 110,
  cleanLateMs: 150,
  nearEarlyMs: 280,
  nearLateMs: 320,
} as const;

export interface FeluccaWarmupPlan {
  gust: { start: number; arrive: number };
  script: CueTapScript;
  tuning: CueTapTuning;
}

export function feluccaWarmupPlan(w: typeof FELUCCA_WARMUP = FELUCCA_WARMUP): FeluccaWarmupPlan {
  const start = w.calmMs;
  const arrive = start + w.travelMs;
  const script: CueTapScript = { start, moment: arrive, end: arrive + w.noneAfterMs, read: { guessAt: arrive, tellAt: start }, traps: [] };
  const { cleanEarlyMs, cleanLateMs, nearEarlyMs, nearLateMs } = w;
  return { gust: { start, arrive }, script, tuning: cueTapTuningFor(script, { cleanEarlyMs, cleanLateMs, nearEarlyMs, nearLateMs }) };
}
export const FELUCCA_WARMUP_PLAN = feluccaWarmupPlan();

/**
 * The haul's rules with a tuning (the story's, or Debug's room's edited one). Clean: caught. A little early: heeled. A
 * little late, or long after: flapped. Far too early (a fake-out), or no haul: Abbas takes the rope. ★ from the engine:
 * clean ★3, a little off ★2, far off ★1, no haul none; the score line names the fake-out a haul fell for.
 */
export function feluccaRulesFor(tuning: FeluccaTuning): MiniGameRules<FeluccaParams, FeluccaOutcome, CueTapRecord> {
  const plan = feluccaPlan(tuning);
  return cueTapRules<FeluccaParams, FeluccaOutcome>((params) => (isFeluccaWarmup(params) ? FELUCCA_WARMUP_PLAN.tuning : plan.tuning),
    { clean: "caught", early: "heeled", late: "flapped", miss: { early: "abbas", late: "flapped" }, none: "abbas" },
    { trapJa: (tapMs, params) => (isFeluccaWarmup(params) ? null : feluccaTrapJa(plan, tapMs)) });
}

/** Why an edited tuning would make the haul unfair (the engine's checks of the river's script, and its own; none: fair). */
export function feluccaFairness(tuning: FeluccaTuning): string[] {
  const plan = feluccaPlan(tuning);
  const problems = cueTapScriptFairness(plan.script, tuning);
  if (tuning.puffFadeAfterMs + tuning.fadeMs >= tuning.travelMs) problems.push("the fake gust reaches the boat before it is gone");
  if (tuning.surgeAfterMs >= tuning.travelMs) problems.push("the real gust would arrive before its front races ahead");
  if (tuning.takeMs < 400) problems.push("Abbas takes the rope too quickly to see");
  return problems;
}

export const feluccaRules = feluccaRulesFor(FELUCCA_TUNING);
