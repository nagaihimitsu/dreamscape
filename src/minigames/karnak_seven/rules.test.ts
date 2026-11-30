import { describe, expect, it } from "vitest";
import { rhythmTapFairness, rhythmTapRecordOf } from "../engines/rhythm_tap/engine";
import { KARNAK_GAME, KARNAK_LAPS, KARNAK_RESTS, karnakRules, karnakWalk, type KarnakOutcome } from "./rules";

// The Karnak count's rules (docs/13 2.4): seven slow laps are fair on a phone, 「おまかせ」 reaches both outcomes, and the
// count is seven only with seven laps met and not one tap more.

const { tuning } = KARNAK_GAME;
const OUTCOMES: readonly KarnakOutcome[] = ["counted_seven", "miscounted"];
const outcomeOf = (record: Parameters<typeof karnakRules.outcomeOf>[0]) => karnakRules.outcomeOf(record, {});

describe("karnak_seven's rules", () => {
  it("has fair, slow beats: seven laps, no two closer than a lap", () => {
    expect(rhythmTapFairness(tuning)).toEqual([]);
    expect(tuning.beats).toHaveLength(7);
    const gaps = tuning.beats.slice(1).map((beat, index) => beat - tuning.beats[index]);
    expect(Math.min(...gaps)).toBeGreaterThanOrEqual(1700);
    // The seventh is her longest lap, and the other walkers pass in front of the scarab's head twice and the group once.
    expect(gaps[gaps.length - 1]).toBe(Math.max(...gaps));
    expect(tuning.rests?.at).toHaveLength(3);
  });

  it("reaches both outcomes with 「おまかせ」", () => {
    for (const outcome of OUTCOMES) expect(outcomeOf(karnakRules.autoRecord(outcome, {})), outcome).toBe(outcome);
  });

  it("counts seven only with seven laps and not one tap more", () => {
    const every = rhythmTapRecordOf({ hit: () => true }, tuning);
    const withTap = (extra: number) => ({ ...every, taps: [...every.taps, extra].sort((a, b) => a - b) });
    expect(outcomeOf(every)).toBe("counted_seven");
    // One tap at another walker's pass, one between two laps, one too early for her last lap: each is a count of eight.
    expect(outcomeOf(withTap(KARNAK_RESTS[0]))).toBe("miscounted");
    expect(outcomeOf(withTap(KARNAK_RESTS[1]))).toBe("miscounted");
    expect(outcomeOf(withTap(KARNAK_LAPS[2] + 1000))).toBe("miscounted");
    // One lap missed: a count of six.
    expect(outcomeOf({ ...every, taps: every.taps.slice(1) })).toBe("miscounted");
    expect(outcomeOf({ taps: [], stopMs: null })).toBe("miscounted");
  });

  it("rates the count only when the player counted", () => {
    expect(karnakRules.rate?.({ taps: [], stopMs: null }, {})).toBeNull();
    expect(karnakRules.rate?.(karnakRules.autoRecord("miscounted", {}), {})?.stars).toBe(1);
    expect(karnakRules.rate?.(karnakRules.autoRecord("counted_seven", {}), {})?.stars).toBe(3);
  });

  it("walks her round the scarab so that she is at its head on each of her passes, and still while the group crosses", () => {
    for (const [index, pass] of KARNAK_LAPS.entries()) {
      const walk = karnakWalk(pass - 1);
      expect(walk.laps, `lap ${index + 1}`).toBe(index);
      expect(walk.frac, `lap ${index + 1}`).toBeGreaterThan(0.97);
      expect(karnakWalk(pass).frac).toBe(0);
    }
    expect(karnakWalk(KARNAK_RESTS[1]).stalled).toBe(true);
    expect(karnakWalk(KARNAK_RESTS[0]).stalled).toBe(false);
    expect(karnakWalk(KARNAK_RESTS[1] - 300).frac).toBe(karnakWalk(KARNAK_RESTS[1] + 300).frac);
  });
});
