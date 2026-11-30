import { describe, expect, it } from "vitest";
import { cueTapFairness, cueTapMoment, cueTapOutcome, cueTapScriptFairness } from "../engines/cue_tap/engine";
import {
  AHWA_TUNING, AHWA_WARMUP, AHWA_WARMUP_PLAN, ahwaFairness, ahwaPlan, ahwaRules, ahwaTrapJa, type AhwaOutcome,
} from "./rules";

// The intro's rules (docs/13 2.4): a fair script and tuning, every outcome reachable by 「おまかせ」, each fake-out a
// tap at it is far before the voice (judged ahead of it) and named on the score line, the tells shown well before, and
// Karim's and the heroine's hands readable against the voice.

const story = {};
const OUTCOMES: readonly AhwaOutcome[] = ["before_karim", "with_karim", "after_karim", "none"];
const plan = ahwaPlan(AHWA_TUNING);

describe("ahwa_intro's rules", () => {
  it("has a fair script and tuning", () => {
    expect(ahwaFairness(AHWA_TUNING)).toEqual([]);
    expect(cueTapScriptFairness(plan.script, AHWA_TUNING)).toEqual([]);
    expect(cueTapFairness(AHWA_WARMUP_PLAN.tuning)).toEqual([]);
    expect(cueTapScriptFairness(AHWA_WARMUP_PLAN.script, AHWA_WARMUP)).toEqual([]);
  });

  it("reaches every outcome with 「おまかせ」", () => {
    for (const outcome of OUTCOMES) {
      expect(ahwaRules.outcomeOf(ahwaRules.autoRecord(outcome, story), story)).toBe(outcome);
      if (outcome !== "none") expect(ahwaRules.outcomeOf(ahwaRules.autoRecord(outcome, { warmup: "yes" }), { warmup: "yes" })).toBe(outcome);
    }
  });

  it("judges a tap against the voice alone", () => {
    const voice = cueTapMoment(plan.tuning);
    expect(voice).toBe(plan.voice);
    expect(ahwaRules.outcomeOf(voice, story)).toBe("with_karim");
    expect(ahwaRules.outcomeOf(voice - 180, story)).toBe("before_karim");
    expect(ahwaRules.outcomeOf(voice + 200, story)).toBe("after_karim");
    expect(ahwaRules.outcomeOf(null, story)).toBe("none");
    // A tap before the music's first beat does not count: it reads as no tap.
    expect(cueTapOutcome(plan.script.start - 100, plan.tuning)).toBe("none");
  });

  it("makes a tap at each fake-out far before the voice, and names it", () => {
    const traps = [[plan.script.traps[0].at, "彼女の手につられて上げた"], [plan.rest.at, "前奏の休みで上げた"], [plan.cough.at, "咳払いで上げた"]] as const;
    for (const [at, name] of traps) {
      expect(ahwaRules.outcomeOf(at, story)).toBe("before_karim");
      expect(ahwaRules.rate?.(at, story)).toEqual({ stars: 1, scoreJa: name });
      expect(ahwaTrapJa(plan, at)).toBe(name);
    }
    expect(ahwaRules.rate?.(plan.voice, story)).toEqual({ stars: 3, scoreJa: "0.00秒差" });
    // A tap once the music is back is the seconds off, not a fake-out.
    expect(ahwaTrapJa(plan, plan.resume + 200)).toBeNull();
  });

  it("shows each fake-out and the voice's tell in time to read them", () => {
    for (const trap of plan.script.traps) if (trap.kind !== "feint") expect(trap.at - trap.tellAt).toBeGreaterThanOrEqual(300);
    expect(plan.voice - plan.breath).toBeGreaterThanOrEqual(250);
    // The quiet shows before the cough, the cough is over before the music is back, and the voice comes after Karim's breath.
    expect(plan.rest.show).toBeLessThan(plan.cough.show);
    expect(plan.cough.end).toBeLessThan(plan.resume + 400);
    expect(plan.breath).toBeLessThan(plan.thin);
    expect(plan.thin).toBeLessThan(plan.voice);
    // The first part's beats stop where the rest is; none falls inside it.
    expect(plan.beats.every((beat) => beat < plan.rest.at)).toBe(true);
    expect(plan.phrase.length).toBeGreaterThanOrEqual(3);
  });

  it("has the hands go up with the voice: Karim's inside the clean window, the heroine's after it", () => {
    expect(plan.karimUp - plan.voice).toBeLessThanOrEqual(AHWA_TUNING.cleanLateMs);
    expect(plan.heroineUp).toBeGreaterThan(plan.karimUp);
  });

  it("plays a plain intro in practice: no fake-out, the voice after a few beats", () => {
    expect(AHWA_WARMUP_PLAN.script.traps).toHaveLength(0);
    expect(AHWA_WARMUP_PLAN.beats).toHaveLength(AHWA_WARMUP.beats);
    expect(ahwaRules.rate?.(AHWA_WARMUP_PLAN.voice, { warmup: "yes" })).toEqual({ stars: 3, scoreJa: "0.00秒差" });
  });
});
