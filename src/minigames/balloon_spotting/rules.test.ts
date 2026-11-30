import { describe, expect, it } from "vitest";
import { searchFairness, type SearchRecord } from "../engines/search/engine";
import {
  BALLOON_ROUNDS, BALLOON_TARGETS, BALLOON_TUNING, BALLOON_WARMUP_TARGET, balloonActive, balloonFairness, balloonRules, balloonSetupFor, type BalloonOutcome,
} from "./rules";

// The balloon's rules (docs/13 2.4): a fair setup, every outcome reachable by 「おまかせ」, the outcome by how many rounds
// she found first, the ★ by the time and the wrong looks, and round 3's waves readable against its feints.

const story = {};
const OUTCOMES: readonly BalloonOutcome[] = ["all_you", "together", "all_her"];
const record = (actions: SearchRecord["actions"], endMs?: number): SearchRecord => ({ actions, lapse: null, ...(endMs === undefined ? {} : { endMs }) });
const finds = BALLOON_TARGETS.map((spot) => ({ spot }));

describe("balloon_spotting's rules", () => {
  it("has a fair setup", () => {
    expect(searchFairness(balloonSetupFor(BALLOON_TUNING)(story))).toEqual([]);
    expect(balloonFairness(BALLOON_TUNING)).toEqual([]);
    // No round's find is its first place (Tab would land on it).
    BALLOON_TARGETS.forEach((target, index) => expect(target, `round ${index + 1}`).toBeGreaterThan(0));
    // The names say a number, never which is the find.
    for (const round of BALLOON_ROUNDS) for (const spot of round) expect(spot.labelJa).toMatch(/\d$/u);
  });

  it("reaches every outcome with 「おまかせ」", () => {
    for (const outcome of OUTCOMES) expect(balloonRules.outcomeOf(balloonRules.autoRecord(outcome, story), story)).toBe(outcome);
    for (const outcome of ["all_you", "all_her"] as const)
      expect(balloonRules.outcomeOf(balloonRules.autoRecord(outcome, { warmup: "yes" }), { warmup: "yes" })).toBe(outcome);
  });

  it("decides by how many rounds she found first", () => {
    expect(balloonRules.outcomeOf(record(finds), story)).toBe("all_you");
    // A wrong look is only a look.
    expect(balloonRules.outcomeOf(record([{ spot: 0 }, { spot: 1 }, ...finds]), story)).toBe("all_you");
    expect(balloonRules.outcomeOf(record([finds[0], { gone: true }, finds[2]]), story)).toBe("together");
    expect(balloonRules.outcomeOf(record([{ button: "ask" }, finds[1], finds[2]]), story)).toBe("together");
    expect(balloonRules.outcomeOf(record([{ gone: true }, { gone: true }, { gone: true }]), story)).toBe("all_her");
    expect(balloonRules.outcomeOf(record([{ spot: BALLOON_WARMUP_TARGET }]), { warmup: "yes" })).toBe("all_you");
  });

  it("rates by the time and the wrong looks", () => {
    expect(balloonRules.rate?.(record(finds, 6000), story)).toEqual({ stars: 3, scoreJa: "6.0秒で全部" });
    expect(balloonRules.rate?.(record(finds, 9000), story)?.stars).toBe(2);
    expect(balloonRules.rate?.(record([{ spot: 0 }, ...finds], 6000), story)?.scoreJa).toMatch(/見間違い 1/u);
    expect(balloonRules.rate?.(record([finds[0], { gone: true }, { gone: true }], 6000), story)).toEqual({ stars: 1, scoreJa: "3つのうち1つ、先に見つけた" });
    expect(balloonRules.rate?.(record([{ gone: true }, { gone: true }, { gone: true }]), story)).toBeNull();
  });

  it("lets the child's waves be told from the feints", () => {
    const t = BALLOON_TUNING;
    expect(balloonActive("child", t.waveFirstMs, t)).toBe(true);
    expect(balloonActive("child", t.waveFirstMs - 1, t)).toBe(false);
    // The feints come between the waves, never over them.
    for (let ms = 0; ms < t.herMs3; ms += 50) {
      if (balloonActive("child", ms, t)) {
        expect(balloonActive("farmer", ms, t), `farmer at ${ms}`).toBe(false);
        expect(balloonActive("shade", ms, t), `shade at ${ms}`).toBe(false);
      }
    }
  });
});
