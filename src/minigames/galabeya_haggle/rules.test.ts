import { describe, expect, it } from "vitest";
import { stepPickEnding, stepPickFairness, stepPickStanding, stepPickStretchAt, stepPickRoutine } from "../engines/step_pick/engine";
import { GALABEYA_GAME, GALABEYA_NUMBERS, galabeyaGame, galabeyaOutcomeOf, galabeyaRules, type GalabeyaOutcome } from "./rules";

const OUTCOMES: GalabeyaOutcome[] = ["clean_deal", "ground_deal", "she_closed"];
const { tuning } = GALABEYA_GAME;

describe("the galabeya haggle's rules", () => {
  it("gives every outcome with its own 「おまかせ」 record", () => {
    for (const outcome of OUTCOMES) expect(galabeyaRules.outcomeOf(galabeyaRules.autoRecord(outcome, {}), {}), outcome).toBe(outcome);
  });

  it("is a fair step_pick play (every open stretch long enough to read, opening in time)", () => {
    expect(stepPickFairness(tuning)).toEqual([]);
    expect(stepPickFairness(galabeyaGame({ ...GALABEYA_NUMBERS, patience: 2 }).tuning)).toEqual([]);
  });

  it("brings the price down only at his real sigh, which her wink comes before", () => {
    const routine = stepPickRoutine(tuning, { step: 0, landed: 0 });
    const looks = routine.map((stretch) => `${stretch.look}:${stretch.mood}`);
    expect(looks.slice(0, 3)).toEqual(["fold:closed", "wink:closed", "sigh:open"]);
    // A push in his folding bounces, at the wink bounces, at the sigh lands.
    const fold = 500;
    const wink = routine[0].ms + 100;
    const sigh = routine[0].ms + routine[1].ms + 100;
    expect(stepPickStanding([fold], tuning).results).toEqual(["bounced"]);
    expect(stepPickStanding([wink], tuning).results).toEqual(["bounced"]);
    expect(stepPickStanding([sigh], tuning).results).toEqual(["landed"]);
  });

  it("makes a stage sigh at EGP 750 bounce, and a look at the shelf call the bluff to EGP 700", () => {
    const first = routineStart();
    const second = stepPickRoutine(tuning, { step: 1, landed: 0 });
    expect(second[0]).toMatchObject({ look: "stage", mood: "closed" });
    const shelfAt = second.slice(0, 2).reduce((sum, stretch) => sum + stretch.ms, 0) + 100;
    const afterFirst = first + 0;
    const stageHit = afterFirst + 200;
    expect(stepPickStanding([first, stageHit + 400], tuning).results).toEqual(["landed", "bounced"]);
    expect(stepPickStanding([first, first + shelfAt], tuning).results).toEqual(["landed", "called"]);
    expect(stepPickStanding([first, first + shelfAt], tuning).standing.step).toBe(2);
  });

  it("reads the take at 700 by the bounces: clean with none, ground with one or two, she closes it with his patience gone or a take too soon", () => {
    const clean = GALABEYA_GAME.rules.autoRecord("clean_deal", {});
    expect(galabeyaOutcomeOf(clean, tuning)).toBe("clean_deal");
    expect(galabeyaOutcomeOf({ pushes: [], end: { kind: "take", ms: 2000 } }, tuning)).toBe("she_closed");
    expect(galabeyaOutcomeOf({ pushes: [500, 1000, 1500, 2000], end: null }, tuning)).toBe("she_closed");
    expect(galabeyaOutcomeOf({ pushes: [], end: null }, tuning)).toBe("she_closed");
    expect(stepPickEnding({ pushes: [500, 1000, 1500, 2000], end: null }, tuning).kind).toBe("out");
  });

  it("never lowers a price with time alone", () => {
    expect(stepPickStanding([], tuning, 60000).standing.step).toBe(0);
    expect(stepPickStretchAt(stepPickRoutine(tuning, { step: 2, landed: 0 }), 99999).stretch.mood).toBe("closed");
  });
});

/** The time of the first landed push (in his first sigh). */
function routineStart(): number {
  const routine = stepPickRoutine(tuning, { step: 0, landed: 0 });
  return routine[0].ms + routine[1].ms + 100;
}
