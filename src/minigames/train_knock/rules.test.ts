import { describe, expect, it } from "vitest";
import { rhythmTapFairness, rhythmTapJudge, rhythmTapRecordOf } from "../engines/rhythm_tap/engine";
import { TRAIN_ANSWERS, TRAIN_BAR_MS, TRAIN_CALLS, TRAIN_KNOCK_GAME, TRAIN_SAMIR, TRAIN_TICK_MS, trainKnockRules, type TrainKnockOutcome } from "./rules";

// The sleeper's knock rules (docs/13 2.4): call and answer are fair on a phone, 「おまかせ」 reaches every outcome, the answer
// repeats her call a bar later (on the track's ticks), and Samir's door knocks are not to be answered.

const { tuning } = TRAIN_KNOCK_GAME;
const OUTCOMES: readonly TrainKnockOutcome[] = ["answered", "mixed_up", "silent"];
const outcomeOf = (record: Parameters<typeof trainKnockRules.outcomeOf>[0]) => trainKnockRules.outcomeOf(record, {});

describe("train_knock's rules", () => {
  it("has fair beats and keeps Samir's knocks clear of every answer", () => {
    expect(rhythmTapFairness(tuning)).toEqual([]);
    expect(tuning.beats).toHaveLength(11);
    expect(tuning.rests?.at).toEqual([...TRAIN_SAMIR]);
  });

  it("answers each of her knocks one bar later, with the same distances, and her calls start on the track's ticks", () => {
    TRAIN_CALLS.forEach((call, index) => {
      expect((call[0] - TRAIN_CALLS[0][0]) % TRAIN_TICK_MS).toBe(0);
      const answer = TRAIN_ANSWERS.slice(TRAIN_CALLS.slice(0, index).flat().length, TRAIN_CALLS.slice(0, index + 1).flat().length);
      expect(answer.map((at) => at - TRAIN_BAR_MS)).toEqual([...call]);
    });
    // Each call is over before its answer begins (she is not heard over the player).
    TRAIN_CALLS.forEach((call, index) => expect(call[call.length - 1]).toBeLessThan(TRAIN_ANSWERS[TRAIN_CALLS.slice(0, index).flat().length]));
  });

  it("reaches every outcome with 「おまかせ」", () => {
    for (const outcome of OUTCOMES) expect(outcomeOf(trainKnockRules.autoRecord(outcome, {})), outcome).toBe(outcome);
  });

  it("is mixed up by an answer to Samir's knock, and allows two taps on nothing", () => {
    const every = rhythmTapRecordOf({ hit: () => true }, tuning);
    const withTaps = (...extra: number[]) => ({ ...every, taps: [...every.taps, ...extra].sort((a, b) => a - b) });
    expect(outcomeOf(every)).toBe("answered");
    expect(rhythmTapJudge(withTaps(TRAIN_SAMIR[1]), tuning).fooled).toBe(1);
    expect(outcomeOf(withTaps(TRAIN_SAMIR[1]))).toBe("mixed_up");
    // Two taps in her call (not in a window nor a rest): still an answer; three: not.
    expect(outcomeOf(withTaps(TRAIN_CALLS[2][0], TRAIN_CALLS[2][1]))).toBe("answered");
    expect(outcomeOf(withTaps(TRAIN_CALLS[2][0], TRAIN_CALLS[2][1], TRAIN_CALLS[3][0]))).toBe("mixed_up");
    // Two of the eleven missed is still an answer; three is not.
    expect(outcomeOf({ ...every, taps: every.taps.slice(2) })).toBe("answered");
    expect(outcomeOf({ ...every, taps: every.taps.slice(3) })).toBe("mixed_up");
  });

  it("answers in silence when the player does not knock, and rates only a knock that was tried", () => {
    expect(outcomeOf({ taps: [], stopMs: null })).toBe("silent");
    expect(trainKnockRules.rate?.({ taps: [], stopMs: null }, {})).toBeNull();
    expect(trainKnockRules.rate?.(trainKnockRules.autoRecord("mixed_up", {}), {})?.stars).toBe(1);
    expect(trainKnockRules.rate?.(trainKnockRules.autoRecord("answered", {}), {})?.stars).toBe(3);
  });
});
