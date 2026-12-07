import { describe, expect, it } from "vitest";
import { ROOFTOP_TUNING, ROOFTOP_WARMUP_PLAN, rooftopFairness, rooftopPlan, rooftopRules, type RooftopOutcome } from "./rules";

// The rooftop chase's rules (docs/13 2.4): the roofs' script is fair on a phone, every outcome is reachable by 「おまかせ」,
// a jump is judged against the edge, and a jump at each fake-out is far early (she pulls the player aside) with the
// fake-out named on the card.

const plan = rooftopPlan(ROOFTOP_TUNING);
const story = {};
const warmup = { warmup: "yes" } as const;
const OUTCOMES: readonly RooftopOutcome[] = ["clean_escape", "close_call", "her_shortcut"];

describe("rooftop_chase's rules", () => {
  it("has a fair script, the edge coming sooner than the pace said", () => {
    expect(rooftopFairness(ROOFTOP_TUNING)).toEqual([]);
    expect(plan.edge).toBeLessThan(plan.surge + ROOFTOP_TUNING.paceMs);
    // The tank stands where the beat put the next gap.
    expect(plan.tank - plan.hops[plan.hops.length - 1]).toBe(ROOFTOP_TUNING.beatMs);
  });

  it("reaches every outcome with 「おまかせ」, in the story and in practice", () => {
    for (const outcome of OUTCOMES) {
      expect(rooftopRules.outcomeOf(rooftopRules.autoRecord(outcome, story), story)).toBe(outcome);
      expect(rooftopRules.outcomeOf(rooftopRules.autoRecord(outcome, warmup), warmup)).toBe(outcome);
    }
  });

  it("judges a jump against the edge", () => {
    expect(rooftopRules.outcomeOf(plan.edge, story)).toBe("clean_escape");
    expect(rooftopRules.outcomeOf(plan.edge - 180, story)).toBe("close_call");
    expect(rooftopRules.outcomeOf(plan.edge + 220, story)).toBe("close_call");
    expect(rooftopRules.outcomeOf(plan.edge + 600, story)).toBe("her_shortcut");
    expect(rooftopRules.outcomeOf(null, story)).toBe("her_shortcut");
    // A tap before the run starts does not count (the player can still jump).
    expect(rooftopRules.outcomeOf(ROOFTOP_TUNING.leadMs - 100, story)).toBe("her_shortcut");
  });

  it("gives a jump at a fake-out to her shortcut, and names it", () => {
    const jumps = [
      [plan.hops[1], "小さな隙間で跳んだ"],
      [plan.glint + 200, "アンテナの光で跳んだ"],
      [plan.tank, "給水タンクの前で跳んだ"],
      [plan.laundry, "洗濯ひもで跳んだ"],
    ] as const;
    for (const [tapMs, name] of jumps) {
      expect(rooftopRules.outcomeOf(tapMs, story)).toBe("her_shortcut");
      expect(rooftopRules.rate?.(tapMs, story)).toEqual({ stars: 1, scoreJa: name });
    }
    expect(rooftopRules.rate?.(plan.edge, story)?.stars).toBe(3);
  });

  it("plays practice as one plain gap", () => {
    expect(ROOFTOP_WARMUP_PLAN.script.traps).toEqual([]);
    expect(rooftopRules.outcomeOf(ROOFTOP_WARMUP_PLAN.edge, warmup)).toBe("clean_escape");
    expect(rooftopRules.rate?.(ROOFTOP_WARMUP_PLAN.edge - 500, warmup)?.scoreJa).toMatch(/秒早い$/u);
  });
});
