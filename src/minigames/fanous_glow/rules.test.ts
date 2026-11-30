import { describe, expect, it } from "vitest";
import { searchFairness, type SearchRecord } from "../engines/search/engine";
import {
  FANOUS_ROUNDS, FANOUS_SWING_ORDER, FANOUS_TARGETS, FANOUS_TUNING, FANOUS_WALL, FANOUS_WARMUP_TARGET, fanousFairness, fanousRules, fanousSetupFor, fanousSwing,
  type FanousOutcome,
} from "./rules";

// The lantern game's rules (docs/13 2.4): a fair setup, every outcome reachable by 「おまかせ」, the outcome by the finds and
// the wrong looks, the ★ by the time, and the swings readable: each lantern once, the find's after a look and before she finds it.

const story = {};
const OUTCOMES: readonly FanousOutcome[] = ["found", "found_slow", "pointed"];
const record = (actions: SearchRecord["actions"], endMs?: number): SearchRecord => ({ actions, lapse: null, ...(endMs === undefined ? {} : { endMs }) });
const finds = FANOUS_TARGETS.map((spot) => ({ spot }));

describe("fanous_glow's rules", () => {
  it("has a fair setup", () => {
    expect(searchFairness(fanousSetupFor(FANOUS_TUNING)(story))).toEqual([]);
    expect(searchFairness(fanousSetupFor(FANOUS_TUNING)({ warmup: "yes" }))).toEqual([]);
    expect(fanousFairness(FANOUS_TUNING)).toEqual([]);
    // No round's find is its first place (Tab would land on it); the names say a number, never which is the find.
    FANOUS_TARGETS.forEach((target, index) => expect(target, `round ${index + 1}`).toBeGreaterThan(0));
    for (const round of FANOUS_ROUNDS) for (const spot of round) expect(spot.labelJa).toMatch(/\d$/u);
  });

  it("puts the wall's window in its round, and a lookalike beside it", () => {
    FANOUS_ROUNDS.forEach((round, index) => {
      expect(round[FANOUS_TARGETS[index]].id).toBe(FANOUS_WALL[index]);
      expect(round.filter((spot) => spot.id === FANOUS_WALL[index])).toHaveLength(1);
    });
    expect(FANOUS_ROUNDS[0].some((spot) => spot.id === "star6")).toBe(true);
    expect(FANOUS_ROUNDS[1].some((spot) => spot.id === "crescent_l")).toBe(true);
  });

  it("reaches every outcome with 「おまかせ」", () => {
    for (const outcome of OUTCOMES) {
      expect(fanousRules.outcomeOf(fanousRules.autoRecord(outcome, story), story)).toBe(outcome);
      expect(fanousRules.outcomeOf(fanousRules.autoRecord(outcome, { warmup: "yes" }), { warmup: "yes" })).toBe(outcome);
    }
  });

  it("decides by the finds and the wrong looks", () => {
    expect(fanousRules.outcomeOf(record(finds), story)).toBe("found");
    expect(fanousRules.outcomeOf(record([{ spot: 0 }, ...finds]), story)).toBe("found");
    expect(fanousRules.outcomeOf(record([{ spot: 0 }, { spot: 2 }, ...finds]), story)).toBe("found_slow");
    expect(fanousRules.outcomeOf(record([finds[0], { gone: true }]), story)).toBe("pointed");
    expect(fanousRules.outcomeOf(record([{ button: "ask" }, { button: "ask" }]), story)).toBe("pointed");
    expect(fanousRules.outcomeOf(record([{ spot: FANOUS_WARMUP_TARGET }]), { warmup: "yes" })).toBe("found");
  });

  it("rates by the time and the wrong looks", () => {
    expect(fanousRules.rate?.(record(finds, 6000), story)).toEqual({ stars: 3, scoreJa: "6.0秒で全部" });
    expect(fanousRules.rate?.(record(finds, 9500), story)?.stars).toBe(2);
    expect(fanousRules.rate?.(record([{ spot: 0 }, ...finds], 6000), story)?.scoreJa).toMatch(/見間違い 1/u);
    expect(fanousRules.rate?.(record([finds[0], { gone: true }], 6000), story)).toEqual({ stars: 1, scoreJa: "2つのうち1つ、先に見つけた" });
    expect(fanousRules.rate?.(record([{ gone: true }, { gone: true }]), story)).toBeNull();
  });

  it("swings every lantern once in turn, the find's in time to be seen", () => {
    const t = FANOUS_TUNING;
    FANOUS_SWING_ORDER.forEach((order, round) => {
      expect([...order].sort()).toEqual([0, 1, 2, 3, 4, 5]);
      expect(fanousSwing(round, t.swingFirstMs - 1, t)).toBeNull();
      expect(fanousSwing(round, t.swingFirstMs, t)).toBe(order[0]);
      expect(fanousSwing(round, t.swingFirstMs + t.swingForMs, t)).toBeNull();
      const seen = new Set<number>();
      for (let ms = 0; ms < t.swingFirstMs + order.length * t.swingEveryMs; ms += 50) {
        const swinging = fanousSwing(round, ms, t);
        if (swinging !== null) seen.add(swinging);
      }
      expect(seen.size).toBe(6);
    });
  });
});
