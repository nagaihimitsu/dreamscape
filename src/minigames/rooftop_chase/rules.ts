import type { MiniGameRules } from "../contract";
import { cueTapRules, cueTapScriptFairness, cueTapTuningFor, type CueTapRecord, type CueTapScript, type CueTapTuning } from "../engines/cue_tap/engine";

// The rooftop chase (docs/13 2.4): a cue_tap skin with a script. Over Khan el-Khalili at dusk, Musa (the debt collector's
// nephew: polite, persistent) is after the boat the heroine carries; she leads across the roofs and the player runs beside
// her. The small gaps between the roofs are hopped as they come (she leads, the player follows: no tap). The one jump the
// player makes is at the last, widest gap, over the lantern-lit alley: one tap as the front foot reaches the roof's edge.
// Right then, a long clean jump (`clean_escape`); a moment early or late, a scramble at the far edge with her hand
// (`close_call`); far too early (at one of the roof's fake-outs) or late, or not at all, she spots a stair door and pulls
// the player through it (`her_shortcut`).
//
// The roof's fake-outs before the edge (docs/13 2.4 「cue_tap の台本」): a satellite dish flashes in the low sun (a feint:
// only a flinch jumps at it); the small gaps come on a steady beat, and where the next would be stands a water tank (a
// rest: the beat's gap does not come; the tank is in sight well before); a laundry line hangs across the way (a decoy:
// cloth overhead, never a gap; they duck under it). Then Musa calls out (「お待ちください！」) and the two speed up: the edge
// comes sooner than the pace so far said (the late change). Nothing is random: the same roofs every time.
//
// Practice (the tag's `warmup`, which only practice sets) is one plain gap at one pace with wider windows: no hops, no
// fake-outs, no Musa, nothing said. Pure.

export type RooftopOutcome = "clean_escape" | "close_call" | "her_shortcut";
/** The tag's keys: practice's plain gap (practice sets it; a story never writes it). */
export type RooftopParams = { warmup?: "yes" };

/** Whether a play is practice's plain gap. */
export const isRooftopWarmup = (params: RooftopParams): boolean => params.warmup === "yes";

/**
 * The roofs' tuning (E1; Debug's room edits these numbers). Times are from the play's start (the host's 「スタート！」). The
 * windows are wider after the edge than before it (a phone lands a tap late).
 */
export const ROOFTOP_TUNING = {
  /** The run starts (a tap before it does not count). */
  leadMs: 900,
  /** The small gaps: the first this long after the start, then one each beat, this many. */
  firstHopAfterMs: 600,
  beatMs: 1100,
  hops: 3,
  /** This long after the first hop, a satellite dish flashes in the sun, for glintMs (a feint). */
  glintAfterMs: 500,
  glintMs: 400,
  /** Where the next beat's gap would be stands a water tank, in sight this long before (a rest). */
  tankTellMs: 1200,
  /** This long after the tank, a laundry line passes overhead (a decoy), in sight this long before. */
  laundryAfterMs: 1100,
  laundryTellMs: 1300,
  /** This long after the laundry, Musa calls out and they speed up: the edge comes surgeMs later (at the pace so far, paceMs later). */
  surgeAfterMs: 700,
  surgeMs: 900,
  paceMs: 1300,
  /** After the edge, a play without a jump ends this long after (she has pulled the player to the stair door). */
  noneAfterMs: 700,
  /** Jumped far too early: she pulls the player to the stair door this long after (the play ends there). */
  pullMs: 700,
  cleanEarlyMs: 90,
  cleanLateMs: 130,
  nearEarlyMs: 260,
  nearLateMs: 300,
};
export type RooftopTuning = typeof ROOFTOP_TUNING;

/** The roofs worked out from a tuning: the hops, the glint, the tank, the laundry, the surge and the edge, and the script. */
export interface RooftopPlan {
  start: number;
  /** When the runners are over each small gap. */
  hops: readonly number[];
  /** The dish flashes then, for glintMs. */
  glint: number;
  /** When the runners pass the tank (where the next gap would be), and when the laundry line passes overhead. */
  tank: number;
  laundry: number;
  /** Musa calls and they speed up; the front foot reaches the edge. */
  surge: number;
  edge: number;
  script: CueTapScript;
  tuning: CueTapTuning;
}

/** When a flinch at the dish's flash jumps (a startled foot). */
const FLINCH_MS = 200;

/** The roofs' script worked out from a tuning (the story's, or Debug's room's edited one). */
export function rooftopPlan(t: RooftopTuning): RooftopPlan {
  const start = t.leadMs;
  const count = Math.max(1, Math.round(t.hops));
  const hops = Array.from({ length: count }, (_, index) => start + t.firstHopAfterMs + index * t.beatMs);
  const glint = hops[0] + t.glintAfterMs;
  const tank = hops[count - 1] + t.beatMs;
  const laundry = tank + t.laundryAfterMs;
  const surge = laundry + t.surgeAfterMs;
  const edge = surge + t.surgeMs;
  const script: CueTapScript = {
    start, moment: edge, end: edge + t.noneAfterMs,
    // At the pace so far the edge would come paceMs after the surge; the surge shows it comes sooner.
    read: { guessAt: surge + t.paceMs, tellAt: surge },
    traps: [
      { kind: "feint", at: glint + FLINCH_MS, tellAt: glint },
      // The tank: the beat put a gap there; the tank is in sight well before.
      { kind: "rest", at: tank, tellAt: tank - t.tankTellMs },
      // The laundry: cloth overhead, never a gap, all along.
      { kind: "decoy", at: laundry, tellAt: laundry - t.laundryTellMs },
    ],
  };
  return { start, hops, glint, tank, laundry, surge, edge, script, tuning: cueTapTuningFor(script, t) };
}

/** A jump this close to a fake-out (before it, and a little after) fell for it. */
const NAMED_BEFORE_MS = 450;
const NAMED_AFTER_MS = 300;

/**
 * The fake-out a jump fell for, for the score line, or null (the seconds off): a small gap (they are hopped as they come),
 * the dish's flash, the tank, the laundry. A jump once Musa has called is judged on the edge alone.
 */
export function rooftopTrapJa(plan: RooftopPlan, tapMs: number): string | null {
  if (tapMs < plan.start || tapMs >= plan.surge) return null;
  const near = (at: number) => tapMs >= at - NAMED_BEFORE_MS && tapMs <= at + NAMED_AFTER_MS;
  if (tapMs >= plan.glint && tapMs <= plan.glint + NAMED_BEFORE_MS) return "アンテナの光で跳んだ";
  if (plan.hops.some(near)) return "小さな隙間で跳んだ";
  if (near(plan.tank)) return "給水タンクの前で跳んだ";
  if (near(plan.laundry)) return "洗濯ひもで跳んだ";
  return null;
}

/**
 * Practice's gap (the tag's `warmup`): one plain gap at one pace, wider windows than the story's. Its own numbers: Debug's
 * room edits only the story's tuning.
 */
export const ROOFTOP_WARMUP = {
  leadMs: 600,
  runMs: 2200,
  noneAfterMs: 500,
  cleanEarlyMs: 110,
  cleanLateMs: 150,
  nearEarlyMs: 280,
  nearLateMs: 320,
} as const;

export interface RooftopWarmupPlan {
  start: number;
  edge: number;
  script: CueTapScript;
  tuning: CueTapTuning;
}

export function rooftopWarmupPlan(w: typeof ROOFTOP_WARMUP = ROOFTOP_WARMUP): RooftopWarmupPlan {
  const start = w.leadMs;
  const edge = start + w.runMs;
  const script: CueTapScript = { start, moment: edge, end: edge + w.noneAfterMs, read: { guessAt: edge, tellAt: start }, traps: [] };
  const { cleanEarlyMs, cleanLateMs, nearEarlyMs, nearLateMs } = w;
  return { start, edge, script, tuning: cueTapTuningFor(script, { cleanEarlyMs, cleanLateMs, nearEarlyMs, nearLateMs }) };
}
export const ROOFTOP_WARMUP_PLAN = rooftopWarmupPlan();

/**
 * The jump's rules with a tuning (the story's, or Debug's room's edited one). Clean: a clean escape. A little early or late:
 * a close call. Far too early (a fake-out), far too late, or no jump: she pulls the player through the stair door. ★ from the
 * engine: clean ★3, a little off ★2, far off ★1, no jump none; the score line names the fake-out a jump fell for.
 */
export function rooftopRulesFor(tuning: RooftopTuning): MiniGameRules<RooftopParams, RooftopOutcome, CueTapRecord> {
  const plan = rooftopPlan(tuning);
  return cueTapRules<RooftopParams, RooftopOutcome>((params) => (isRooftopWarmup(params) ? ROOFTOP_WARMUP_PLAN.tuning : plan.tuning),
    { clean: "clean_escape", early: "close_call", late: "close_call", miss: "her_shortcut", none: "her_shortcut" },
    { trapJa: (tapMs, params) => (isRooftopWarmup(params) ? null : rooftopTrapJa(plan, tapMs)) });
}

/** Why an edited tuning would make the jump unfair (the engine's checks of the roofs' script, and its own; none: fair). */
export function rooftopFairness(tuning: RooftopTuning): string[] {
  const plan = rooftopPlan(tuning);
  const problems = cueTapScriptFairness(plan.script, tuning);
  if (tuning.surgeMs >= tuning.paceMs) problems.push("the speed-up does not bring the edge sooner");
  if (tuning.beatMs < 700) problems.push("the small gaps come too fast to see them hopped");
  if (tuning.glintMs < 200) problems.push("the dish's flash is too short to see");
  if (tuning.pullMs < 400) problems.push("she pulls the player aside too quickly to see");
  return problems;
}

export const rooftopRules = rooftopRulesFor(ROOFTOP_TUNING);
