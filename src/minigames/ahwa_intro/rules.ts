import type { MiniGameRules } from "../contract";
import {
  cueTapRules, cueTapScriptFairness, cueTapTuningFor, type CueTapRecord, type CueTapScript, type CueTapTuning,
} from "../engines/cue_tap/engine";

// The alley café's intro (docs/13 2.4): a cue_tap skin with a script. Karim's radio plays the long intro of a song, and the
// three at the table (Karim, the heroine, the player) put a hand up at the moment the singer's voice comes in. The wave on
// the radio's little screen shows the music: tall bars that rise with each beat. One tap puts the player's hand up: as the
// voice comes in, together with Karim (`with_karim`); before it, ahead of the voice and of Karim (`before_karim`); after
// it, behind him (`after_karim`); no hand at all (`none`). Taps are judged against the voice alone: Karim's hand goes up
// with it, and the heroine's a moment after.
//
// The intro's fake-outs before the voice (round 3's 「読ませる」, docs/13 2.4 「cue_tap の台本」): the heroine's hand starts
// up and comes down (a feint: only a flinch follows it); the music stops for a beat, the bars lying flat, and the beat the
// pattern expects does not come (a rest: the quiet looks like the place for a voice); at the next table a customer lifts a
// fist to his mouth and coughs (a decoy: a figure and a word at another table, never the radio's wave). Then the music comes
// back in a faster phrase; Karim draws a breath (the tell, well before); the bars thin and, at the moment, become one line
// (the voice). Nothing is random: the same intro every time.
//
// Practice (the tag's `warmup`, which only practice sets) is a plain intro of its own (ahwaWarmupPlan): a few beats, then the
// voice, with wider windows; no hand that rises early, no stop, no cough. Pure.

export type AhwaOutcome = "before_karim" | "with_karim" | "after_karim" | "none";
/** The tag's keys: practice's plain intro (practice sets it; a story never writes it). */
export type AhwaParams = { warmup?: "yes" };

/** Whether a play is practice's plain intro (the definition's practice sets `warmup`). */
export const isAhwaWarmup = (params: AhwaParams): boolean => params.warmup === "yes";

/**
 * The intro's tuning (E1; Debug's room edits these numbers). Times are from the play's start (the host's 「スタート！」)
 * unless they say after something. The windows are wider after the voice than before it (a phone lands a tap late).
 */
export const AHWA_TUNING = {
  /** The first beat comes this long after the start (a hand up before it does not count). */
  calmMs: 1000,
  /** The beats of the intro's first part come this far apart. */
  beatMs: 600,
  /** The heroine's hand starts up this long after the first beat (a feint)… */
  feintAfterMs: 1300,
  /** …and a flinch follows it this long after it starts; it is up for feintForMs. */
  flinchMs: 200,
  feintForMs: 500,
  /** The beat the pattern expects, and which does not come, falls this long after the first one (a rest)… */
  restAfterMs: 3000,
  /** …and the bars lie flat this long before it (when the quiet shows). */
  restShowMs: 300,
  /** The customer coughs this long after the missing beat (a decoy), lifting his fist this long before. */
  coughAfterMs: 500,
  coughShowMs: 400,
  /** The music is back this long after the missing beat, in a phrase whose beats come this far apart. */
  resumeAfterMs: 1000,
  phraseBeatMs: 400,
  /** The voice comes in this long after the music is back… */
  voiceAfterMs: 2200,
  /** …Karim draws his breath this long before it (the tell), and the bars start to thin this long before it. */
  breathBeforeMs: 700,
  thinBeforeMs: 300,
  /** After the voice, a play without a tap ends this long after (Karim's hand has been up a while). */
  noneAfterMs: 800,
  /** Karim's hand goes up this long after the voice comes in; the heroine's this long after his. */
  karimLagMs: 40,
  heroineLagMs: 320,
  cleanEarlyMs: 80,
  cleanLateMs: 130,
  nearEarlyMs: 260,
  nearLateMs: 320,
};
export type AhwaTuning = typeof AHWA_TUNING;

/** The intro worked out from a tuning: the beats, the feint, the missing beat, the cough, the phrase, the voice, and the script. */
export interface AhwaPlan {
  /** The first part's beats (ms). */
  beats: readonly number[];
  /** The heroine's hand starts up, and is up until. */
  feint: { start: number; end: number };
  /** The beat that does not come (the quiet shows from `show`). */
  rest: { show: number; at: number };
  /** The customer lifts his fist (`show`), coughs (`at`), and is done. */
  cough: { show: number; at: number; end: number };
  /** The music is back, and the phrase's beats (ms). */
  resume: number;
  phrase: readonly number[];
  /** Karim draws his breath; the bars start to thin; the voice comes in. */
  breath: number;
  thin: number;
  voice: number;
  /** Karim's hand and the heroine's go up. */
  karimUp: number;
  heroineUp: number;
  script: CueTapScript;
  tuning: CueTapTuning;
}

/** The beats from `from` every `every` before `until`. */
const beatsOf = (from: number, every: number, until: number): number[] => {
  const beats: number[] = [];
  for (let at = from; at < until; at += Math.max(1, every)) beats.push(at);
  return beats;
};

/** The intro's script worked out from a tuning (the story's, or Debug's room's edited one). */
export function ahwaPlan(t: AhwaTuning): AhwaPlan {
  const first = t.calmMs;
  const restAt = first + t.restAfterMs;
  const feintStart = first + t.feintAfterMs;
  const coughAt = restAt + t.coughAfterMs;
  const resume = restAt + t.resumeAfterMs;
  const voice = resume + t.voiceAfterMs;
  const breath = voice - t.breathBeforeMs;
  const script: CueTapScript = {
    start: first, moment: voice, end: voice + t.noneAfterMs,
    // The voice comes when the phrase's beats stop and Karim's breath shows: no change of pace to read, only his breath.
    read: { guessAt: voice, tellAt: breath },
    traps: [
      { kind: "feint", at: feintStart + t.flinchMs, tellAt: feintStart },
      { kind: "rest", at: restAt, tellAt: restAt - t.restShowMs },
      { kind: "decoy", at: coughAt, tellAt: coughAt - t.coughShowMs },
    ],
  };
  return {
    beats: beatsOf(first, t.beatMs, restAt),
    feint: { start: feintStart, end: feintStart + t.feintForMs },
    rest: { show: restAt - t.restShowMs, at: restAt },
    cough: { show: coughAt - t.coughShowMs, at: coughAt, end: coughAt + 700 },
    resume,
    phrase: beatsOf(resume, t.phraseBeatMs, breath),
    breath, thin: voice - t.thinBeforeMs, voice,
    karimUp: voice + t.karimLagMs, heroineUp: voice + t.karimLagMs + t.heroineLagMs,
    script, tuning: cueTapTuningFor(script, t),
  };
}

/**
 * The fake-out a tap fell for, for the score line (as the felucca's 「旗のはためきで引いた」), or null (the seconds off): the
 * heroine's hand starting up (until the quiet shows), the quiet (until the cough shows), the cough (until the music is
 * back). A tap once the music is back is judged on the voice alone.
 */
export function ahwaTrapJa(plan: AhwaPlan, tapMs: number): string | null {
  if (tapMs < plan.feint.start || tapMs >= plan.resume) return null;
  if (tapMs < plan.rest.show) return "彼女の手につられて上げた";
  if (tapMs < plan.cough.show) return "前奏の休みで上げた";
  return "咳払いで上げた";
}

/**
 * Practice's plain intro (the tag's `warmup`): a few beats at one pace, then the voice, with wider windows than the
 * story's; Karim's breath shows a little before. Its own numbers: Debug's room edits only the story's tuning.
 */
export const AHWA_WARMUP = {
  calmMs: 600,
  beatMs: 500,
  beats: 4,
  breathBeforeMs: 600,
  noneAfterMs: 500,
  cleanEarlyMs: 110,
  cleanLateMs: 150,
  nearEarlyMs: 280,
  nearLateMs: 320,
} as const;

export interface AhwaWarmupPlan {
  beats: readonly number[];
  breath: number;
  thin: number;
  voice: number;
  script: CueTapScript;
  tuning: CueTapTuning;
}

export function ahwaWarmupPlan(w: typeof AHWA_WARMUP = AHWA_WARMUP): AhwaWarmupPlan {
  const start = w.calmMs;
  const voice = start + w.beats * w.beatMs;
  const script: CueTapScript = { start, moment: voice, end: voice + w.noneAfterMs, read: { guessAt: voice, tellAt: voice - w.breathBeforeMs }, traps: [] };
  const { cleanEarlyMs, cleanLateMs, nearEarlyMs, nearLateMs } = w;
  return {
    beats: beatsOf(start, w.beatMs, voice), breath: voice - w.breathBeforeMs, thin: voice - 300, voice, script,
    tuning: cueTapTuningFor(script, { cleanEarlyMs, cleanLateMs, nearEarlyMs, nearLateMs }),
  };
}
export const AHWA_WARMUP_PLAN = ahwaWarmupPlan();

/**
 * The intro's rules with a tuning (the story's, or Debug's room's edited one). With the voice: together with Karim. A little
 * before it, or far before (a fake-out): ahead of the voice, and of Karim. A little after it, or long after: behind him. No
 * hand: none. ★ from the engine: clean ★3, a little off ★2, far off ★1, no hand none; the score line names the fake-out a
 * tap fell for.
 */
export function ahwaRulesFor(tuning: AhwaTuning): MiniGameRules<AhwaParams, AhwaOutcome, CueTapRecord> {
  const plan = ahwaPlan(tuning);
  return cueTapRules<AhwaParams, AhwaOutcome>((params) => (isAhwaWarmup(params) ? AHWA_WARMUP_PLAN.tuning : plan.tuning),
    { clean: "with_karim", early: "before_karim", late: "after_karim", miss: { early: "before_karim", late: "after_karim" }, none: "none" },
    { trapJa: (tapMs, params) => (isAhwaWarmup(params) ? null : ahwaTrapJa(plan, tapMs)) });
}

/** Why an edited tuning would make the intro unfair (the engine's checks of its script, and its own; none: fair). */
export function ahwaFairness(tuning: AhwaTuning): string[] {
  const plan = ahwaPlan(tuning);
  const problems = cueTapScriptFairness(plan.script, tuning);
  if (plan.feint.end > plan.rest.show) problems.push("the heroine's hand is still up when the quiet shows");
  if (plan.phrase.length < 3) problems.push("the returning phrase has fewer than three beats before Karim's breath");
  if (plan.cough.end > plan.resume + 400) problems.push("the cough runs on well into the returning music");
  if (plan.breath <= plan.cough.end) problems.push("Karim draws his breath before the cough is over");
  if (tuning.karimLagMs > tuning.cleanLateMs) problems.push("Karim's hand goes up after the clean window: a clean tap would be ahead of him");
  if (plan.heroineUp - plan.voice > tuning.nearLateMs + 400) problems.push("the heroine's hand comes up too long after the voice");
  return problems;
}

export const ahwaRules = ahwaRulesFor(AHWA_TUNING);
