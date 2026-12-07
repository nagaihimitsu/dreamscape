import { describe, expect, it } from "vitest";
import { searchFairness, type SearchRecord } from "../engines/search/engine";
import {
  LETTER_ROUNDS, LETTER_TARGETS, LETTER_TUNING, LETTER_WARMUP_SPOTS, LETTER_WARMUP_TARGET, letterFairness, letterLit, letterRules, letterSetupFor,
  type LetterOutcome,
} from "./rules";

// The letter's rules (docs/13 2.4): a fair setup, every outcome reachable by 「おまかせ」, the outcome by who found each
// round, the ★ by the time, and the light: every patch is lit long enough at a pass, and the find is the pen's grooves.

const story = {};
const warmup = { warmup: "yes" as const };
const OUTCOMES: readonly LetterOutcome[] = ["both_read", "one_read", "her_read"];
const record = (actions: SearchRecord["actions"], endMs?: number): SearchRecord => ({ actions, lapse: null, ...(endMs === undefined ? {} : { endMs }) });
const finds = LETTER_TARGETS.map((spot) => ({ spot }));

describe("letter_light's rules", () => {
  it("has a fair setup", () => {
    expect(searchFairness(letterSetupFor(LETTER_TUNING)(story))).toEqual([]);
    expect(searchFairness(letterSetupFor(LETTER_TUNING)(warmup))).toEqual([]);
    expect(letterFairness(LETTER_TUNING)).toEqual([]);
    // No round's find is its first place (Tab would land on it); the names say a number, never which is the find.
    LETTER_TARGETS.forEach((target, index) => expect(target, `round ${index + 1}`).toBeGreaterThan(0));
    expect(LETTER_WARMUP_TARGET).toBeGreaterThan(0);
    for (const round of [...LETTER_ROUNDS, LETTER_WARMUP_SPOTS]) for (const spot of round) expect(spot.labelJa).toMatch(/\d$/u);
  });

  it("makes each round's find the only patch with the pen's grooves", () => {
    LETTER_ROUNDS.forEach((round, index) => {
      expect(round[LETTER_TARGETS[index]].kind).toBe("groove");
      expect(round.filter((spot) => spot.kind === "groove")).toHaveLength(1);
    });
    expect(LETTER_ROUNDS[1].some((spot) => spot.kind === "through")).toBe(true);
    expect(LETTER_WARMUP_SPOTS[LETTER_WARMUP_TARGET].kind).toBe("groove");
  });

  it("reaches every outcome with 「おまかせ」", () => {
    for (const outcome of OUTCOMES) expect(letterRules.outcomeOf(letterRules.autoRecord(outcome, story), story)).toBe(outcome);
    for (const outcome of ["both_read", "her_read"] as const) expect(letterRules.outcomeOf(letterRules.autoRecord(outcome, warmup), warmup)).toBe(outcome);
  });

  it("decides by who found each round", () => {
    expect(letterRules.outcomeOf(record(finds), story)).toBe("both_read");
    expect(letterRules.outcomeOf(record([{ spot: 0 }, { spot: 1 }, ...finds]), story)).toBe("both_read");
    expect(letterRules.outcomeOf(record([finds[0], { gone: true }]), story)).toBe("one_read");
    expect(letterRules.outcomeOf(record([{ button: "ask" }, finds[1]]), story)).toBe("one_read");
    expect(letterRules.outcomeOf(record([{ gone: true }, { button: "ask" }]), story)).toBe("her_read");
    expect(letterRules.outcomeOf(record([{ spot: LETTER_WARMUP_TARGET }]), warmup)).toBe("both_read");
  });

  it("rates by the time and the wrong looks", () => {
    expect(letterRules.rate?.(record(finds, 6000), story)?.stars).toBe(3);
    expect(letterRules.rate?.(record(finds, 9500), story)?.stars).toBe(2);
    expect(letterRules.rate?.(record([{ spot: 0 }, ...finds], 6000), story)?.stars).toBe(2);
    expect(letterRules.rate?.(record([finds[0], { gone: true }], 6000), story)?.stars).toBe(1);
    expect(letterRules.rate?.(record([{ gone: true }, { gone: true }]), story)).toBeNull();
  });

  it("passes the light over every patch, and leaves it dark between", () => {
    for (const round of [...LETTER_ROUNDS, LETTER_WARMUP_SPOTS]) {
      for (const spot of round) {
        const lit = Array.from({ length: LETTER_TUNING.swayMs / 20 }, (_, step) => letterLit(spot.x, step * 20));
        expect(lit.some(Boolean), spot.id).toBe(true);
        expect(lit.every(Boolean), spot.id).toBe(false);
      }
    }
  });
});
