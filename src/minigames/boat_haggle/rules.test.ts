import { describe, expect, it } from "vitest";
import { stepPickFairness, stepPickRoutine, stepPickStanding, stepPickStretchAt } from "../engines/step_pick/engine";
import { BOAT_GAME, BOAT_NUMBERS, boatGame, boatHaggleRules, boatOutcomeOf, boatShownPrice, type BoatHaggleOutcome } from "./rules";

// The carved boat's haggle (docs/13 2.4): every outcome reachable by 「おまかせ」, a fair routine, the line landing only when
// his eyes are on the knot, his bluff at 500, his stubbornness after a bounced line, and no price lowered by time alone.

const OUTCOMES: BoatHaggleOutcome[] = ["rope_deal", "ground_deal", "her_own_deal"];
const { tuning } = BOAT_GAME;
const routine = (step: number) => stepPickRoutine(tuning, { step, landed: 0 });
/** A time a little into the `index`-th stretch of a routine that began at `since`. */
const into = (step: number, index: number, since = 0) => since + routine(step).slice(0, index).reduce((sum, stretch) => sum + stretch.ms, 0) + 300;

describe("the boat haggle's rules", () => {
  it("gives every outcome with its own 「おまかせ」 record", () => {
    for (const outcome of OUTCOMES) expect(boatHaggleRules.outcomeOf(boatHaggleRules.autoRecord(outcome, {}), {}), outcome).toBe(outcome);
  });

  it("is a fair step_pick play (every open stretch long enough to read, opening in time)", () => {
    expect(stepPickFairness(tuning)).toEqual([]);
    expect(stepPickFairness(boatGame({ ...BOAT_NUMBERS, patience: 2 }).tuning)).toEqual([]);
  });

  it("lands her line only when his eyes are on the knot", () => {
    expect(routine(0).map((stretch) => `${stretch.look}:${stretch.mood}`).slice(0, 3)).toEqual(["boast:closed", "street:closed", "knot:open"]);
    expect(stepPickStanding([into(0, 0)], tuning).results).toEqual(["bounced"]);
    expect(stepPickStanding([into(0, 1)], tuning).results).toEqual(["bounced"]);
    expect(stepPickStanding([into(0, 2)], tuning).results).toEqual(["landed"]);
  });

  it("calls his turned back at 500 (the tag comes down at once)", () => {
    const first = into(0, 2);
    expect(routine(1)[2]).toMatchObject({ look: "turn", mood: "feint" });
    const called = stepPickStanding([first, into(1, 2, first)], tuning);
    expect(called.results).toEqual(["landed", "called"]);
    expect(called.standing.step).toBe(2);
  });

  it("reads the take: 300 with no bounce is the rope deal; 400, or after a bounce, the ground deal; else she haggles herself", () => {
    const clean = boatHaggleRules.autoRecord("rope_deal", {});
    expect(boatOutcomeOf(clean, tuning)).toBe("rope_deal");
    // Taken at 400 without a bounce.
    const at400 = clean.pushes.slice(0, 2);
    expect(boatOutcomeOf({ pushes: at400, end: { kind: "take", ms: at400[1] + 700 } }, tuning)).toBe("ground_deal");
    // A bounce first, then down to the last step: the tag stays at 400.
    expect(boatShownPrice(3, 1)).toBe(400);
    expect(boatShownPrice(3, 0)).toBe(300);
    expect(boatOutcomeOf(boatHaggleRules.autoRecord("ground_deal", {}), tuning)).toBe("ground_deal");
    // A take before 400, his patience gone, nothing: she haggles herself.
    expect(boatOutcomeOf({ pushes: [], end: { kind: "take", ms: 2000 } }, tuning)).toBe("her_own_deal");
    expect(boatOutcomeOf({ pushes: [500, 1000, 1500], end: null }, tuning)).toBe("her_own_deal");
    expect(boatOutcomeOf({ pushes: [], end: null }, tuning)).toBe("her_own_deal");
  });

  it("never lowers a price with time alone", () => {
    expect(stepPickStanding([], tuning, 60000).standing.step).toBe(0);
    expect(stepPickStretchAt(routine(3), 99999).stretch.mood).toBe("closed");
  });
});
