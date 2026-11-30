import { describe, expect, it } from "vitest";
import { rhythmTapFairness, rhythmTapJudge, rhythmTapRecordOf } from "../engines/rhythm_tap/engine";
import { MINARET_GAME, minaretRules, type MinaretOutcome } from "./rules";

// The minaret climb's rules (docs/13 2.4): the stair's beats are fair on a phone, 「おまかせ」 reaches every outcome, and a
// tap in a gust or at the corner (a stop) is a step too many that pauses the climb.

const { tuning } = MINARET_GAME;
const OUTCOMES: readonly MinaretOutcome[] = ["in_step", "paused", "she_waited"];
const outcomeOf = (record: Parameters<typeof minaretRules.outcomeOf>[0]) => minaretRules.outcomeOf(record, {});

describe("minaret_climb's rules", () => {
  it("has fair beats", () => {
    expect(rhythmTapFairness(tuning)).toEqual([]);
    expect(tuning.beats).toHaveLength(16);
    expect(tuning.rests?.at).toHaveLength(3);
  });

  it("changes her pace with the stair: slow, quicker on the outer curve, a long last step", () => {
    const gaps = tuning.beats.slice(1).map((beat, index) => beat - tuning.beats[index]);
    expect(Math.min(...gaps)).toBeLessThan(Math.max(...gaps) / 1.8);
    expect(gaps[gaps.length - 1]).toBeGreaterThan(gaps[gaps.length - 3]);
  });

  it("reaches every outcome with 「おまかせ」", () => {
    for (const outcome of OUTCOMES) expect(outcomeOf(minaretRules.autoRecord(outcome, {})), outcome).toBe(outcome);
  });

  it("pauses the climb at the second tap in a gust, and keeps in step with one", () => {
    const rests = tuning.rests?.at ?? [];
    const every = rhythmTapRecordOf({ hit: () => true }, tuning);
    expect(outcomeOf({ ...every, taps: [...every.taps, rests[0]].sort((a, b) => a - b) })).toBe("in_step");
    expect(outcomeOf({ ...every, taps: [...every.taps, rests[0], rests[1]].sort((a, b) => a - b) })).toBe("paused");
    expect(rhythmTapJudge({ ...every, taps: [...every.taps, rests[2]].sort((a, b) => a - b) }, tuning).fooled).toBe(1);
  });

  it("lets her wait at the top when the player barely climbs, and rates only a climb that was tried", () => {
    expect(outcomeOf({ taps: [], stopMs: null })).toBe("she_waited");
    expect(minaretRules.rate?.({ taps: [], stopMs: null }, {})).toBeNull();
    expect(minaretRules.rate?.(minaretRules.autoRecord("she_waited", {}), {})?.stars).toBe(1);
    expect(minaretRules.rate?.(minaretRules.autoRecord("in_step", {}), {})?.stars).toBe(3);
  });
});
