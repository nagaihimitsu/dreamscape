import { describe, expect, it } from "vitest";
import { FELUCCA_TUNING, FELUCCA_WARMUP_PLAN, feluccaFairness, feluccaPlan, feluccaRules, type FeluccaOutcome } from "./rules";

// The felucca's rules (docs/13 2.4): the river's script is fair on a phone, every outcome is reachable by 「おまかせ」, and a
// haul at each fake-out is far early (Abbas takes the rope) with the fake-out named on the card.

const plan = feluccaPlan(FELUCCA_TUNING);
const story = {};
const OUTCOMES: readonly FeluccaOutcome[] = ["caught", "heeled", "flapped", "abbas"];

describe("felucca_wind's rules", () => {
  it("has a fair script", () => {
    expect(feluccaFairness(FELUCCA_TUNING)).toEqual([]);
    // The fake fades well before it would arrive; the real gust races ahead where the fake one faded.
    expect(plan.puff.gone).toBeLessThan(plan.puff.arrive);
    expect(plan.gust.arrive).toBeLessThan(plan.gust.start + FELUCCA_TUNING.travelMs);
  });

  it("reaches every outcome with 「おまかせ」, in the story and in practice", () => {
    for (const outcome of OUTCOMES) {
      expect(feluccaRules.outcomeOf(feluccaRules.autoRecord(outcome, story), story)).toBe(outcome);
      expect(feluccaRules.outcomeOf(feluccaRules.autoRecord(outcome, { warmup: "yes" }), { warmup: "yes" })).toBe(outcome);
    }
  });

  it("judges a haul against the real gust's arrival", () => {
    const at = plan.gust.arrive;
    expect(feluccaRules.outcomeOf(at, story)).toBe("caught");
    expect(feluccaRules.outcomeOf(at - 150, story)).toBe("heeled");
    expect(feluccaRules.outcomeOf(at + 200, story)).toBe("flapped");
    expect(feluccaRules.outcomeOf(at + 600, story)).toBe("flapped");
    expect(feluccaRules.outcomeOf(null, story)).toBe("abbas");
    // A haul in the calm does not count (the player can still haul).
    expect(feluccaRules.outcomeOf(FELUCCA_TUNING.calmMs - 100, story)).toBe("abbas");
  });

  it("gives a haul at a fake-out to Abbas, and names it", () => {
    const hauls = [
      [plan.flick + 200, "旗のはためきで引いた"],
      [plan.puff.start + 1200, "消えた風で引いた"],
      [plan.boat.wake, "波で引いた"],
    ] as const;
    for (const [tapMs, name] of hauls) {
      expect(feluccaRules.outcomeOf(tapMs, story)).toBe("abbas");
      expect(feluccaRules.rate?.(tapMs, story)).toEqual({ stars: 1, scoreJa: name });
    }
    expect(feluccaRules.rate?.(plan.gust.arrive, story)?.stars).toBe(3);
  });

  it("plays practice as one plain gust", () => {
    expect(FELUCCA_WARMUP_PLAN.script.traps).toEqual([]);
    expect(feluccaRules.outcomeOf(FELUCCA_WARMUP_PLAN.gust.arrive, { warmup: "yes" })).toBe("caught");
    expect(feluccaRules.rate?.(FELUCCA_WARMUP_PLAN.gust.arrive - 500, { warmup: "yes" })?.scoreJa).toMatch(/秒早い$/);
  });
});
