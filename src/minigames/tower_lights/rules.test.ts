import { describe, expect, it } from "vitest";
import { searchFairness, type SearchRecord } from "../engines/search/engine";
import {
  TOWER_BLINKERS, TOWER_DRIFTERS, TOWER_HAZE_CLEAR, TOWER_ROUNDS, TOWER_TARGETS, TOWER_TUNING, TOWER_WARMUP_SPOTS, TOWER_WARMUP_TARGET, towerBlinkOn, towerFairness,
  towerHaze, towerRules, towerSetupFor, type TowerOutcome,
} from "./rules";

// The tower's rules (docs/13 2.4): a fair setup, every outcome reachable by 「おまかせ」, the outcome by how many rounds she
// found first, the ★ by the time and the wrong looks, and each round's find readable by what it is: it moves and blinks
// where others only move or only blink (round 1), it is plain in the clear stretches of the haze (round 2), and it is the
// one line that crosses the river with cars on it (round 3).

const story = {};
const OUTCOMES: readonly TowerOutcome[] = ["all_you", "together", "all_her"];
const record = (actions: SearchRecord["actions"], endMs?: number): SearchRecord => ({ actions, lapse: null, ...(endMs === undefined ? {} : { endMs }) });
const finds = TOWER_TARGETS.map((spot) => ({ spot }));

describe("tower_lights's rules", () => {
  it("has a fair setup", () => {
    expect(searchFairness(towerSetupFor(TOWER_TUNING)(story))).toEqual([]);
    expect(searchFairness(towerSetupFor(TOWER_TUNING)({ warmup: "yes" }))).toEqual([]);
    expect(towerFairness(TOWER_TUNING)).toEqual([]);
    // No round's find is its first place (Tab would land on it); the names say a number, never which is the find.
    TOWER_TARGETS.forEach((target, index) => expect(target, `round ${index + 1}`).toBeGreaterThan(0));
    for (const round of TOWER_ROUNDS) for (const spot of round) expect(spot.labelJa).toMatch(/\d$/u);
    for (const spot of TOWER_WARMUP_SPOTS) expect(spot.labelJa).toMatch(/\d$/u);
  });

  it("makes round 1's find the only light that both moves and blinks", () => {
    const find = TOWER_ROUNDS[0][TOWER_TARGETS[0]].id;
    const both = TOWER_ROUNDS[0].filter((spot) => TOWER_BLINKERS.includes(spot.id) && TOWER_DRIFTERS.includes(spot.id));
    expect(both.map((spot) => spot.id)).toEqual([find]);
    // Each of the others is one or neither: a blinker that stays, drifters that stay on.
    expect(TOWER_ROUNDS[0].filter((spot) => TOWER_BLINKERS.includes(spot.id))).toHaveLength(2);
    expect(TOWER_ROUNDS[0].filter((spot) => TOWER_DRIFTERS.includes(spot.id))).toHaveLength(3);
    // The practice's find is the only one that blinks.
    expect(TOWER_WARMUP_SPOTS.filter((spot) => TOWER_BLINKERS.includes(spot.id)).map((spot) => spot.id)).toEqual([TOWER_WARMUP_SPOTS[TOWER_WARMUP_TARGET].id]);
  });

  it("blinks on and off, slower than a strobe", () => {
    const t = TOWER_TUNING;
    expect(towerBlinkOn(0, t)).toBe(true);
    expect(towerBlinkOn(t.blinkMs / 2, t)).toBe(false);
    expect(towerBlinkOn(t.blinkMs, t)).toBe(true);
    expect(t.blinkMs).toBeGreaterThanOrEqual(800);
  });

  it("lets the haze clear and thicken, the shapes plain a good part of the time", () => {
    const t = TOWER_TUNING;
    expect(towerHaze(0, t)).toBe(0);
    expect(towerHaze(t.hazeMs / 2, t)).toBeCloseTo(t.hazeMax);
    let clear = 0;
    for (let ms = 0; ms < t.hazeMs; ms += 20) if (towerHaze(ms, t) < TOWER_HAZE_CLEAR) clear += 20;
    expect(clear / t.hazeMs).toBeGreaterThan(0.35);
    // Two hazes pass before she finds the mosque.
    expect(t.herMs2).toBeGreaterThanOrEqual(2 * t.hazeMs);
  });

  it("makes round 3's find the one crossing line with cars", () => {
    const ids = TOWER_ROUNDS[2].map((spot) => spot.id);
    expect(ids[TOWER_TARGETS[2]]).toBe("bridge");
    // The three bridges cross the river's band (the middle fifth of the field) from side to side; the two other lines stay on a bank.
    for (const spot of TOWER_ROUNDS[2]) {
      const left = spot.x - (spot.w ?? 0) / 2;
      const right = spot.x + (spot.w ?? 0) / 2;
      const crosses = left < 40 && right > 60;
      expect(crosses, spot.id).toBe(["rail", "bridge", "lamps"].includes(spot.id));
    }
    // No two long buttons overlap: a thumb reaches each.
    const sized = TOWER_ROUNDS[2].map((spot) => ({ id: spot.id, l: spot.x - (spot.w ?? 0) / 2, r: spot.x + (spot.w ?? 0) / 2, t: spot.y - (spot.h ?? 0) / 2, b: spot.y + (spot.h ?? 0) / 2 }));
    for (const a of sized) for (const b of sized) if (a.id < b.id) expect(a.r <= b.l || b.r <= a.l || a.b <= b.t || b.b <= a.t, `${a.id} and ${b.id} overlap`).toBe(true);
  });

  it("reaches every outcome with 「おまかせ」", () => {
    for (const outcome of OUTCOMES) expect(towerRules.outcomeOf(towerRules.autoRecord(outcome, story), story)).toBe(outcome);
    for (const outcome of ["all_you", "all_her"] as const)
      expect(towerRules.outcomeOf(towerRules.autoRecord(outcome, { warmup: "yes" }), { warmup: "yes" })).toBe(outcome);
  });

  it("decides by how many rounds she found first", () => {
    expect(towerRules.outcomeOf(record(finds), story)).toBe("all_you");
    // A wrong look is only a look.
    expect(towerRules.outcomeOf(record([{ spot: 0 }, { spot: 1 }, ...finds]), story)).toBe("all_you");
    expect(towerRules.outcomeOf(record([finds[0], { gone: true }, finds[2]]), story)).toBe("together");
    expect(towerRules.outcomeOf(record([{ button: "ask" }, finds[1], finds[2]]), story)).toBe("together");
    expect(towerRules.outcomeOf(record([{ gone: true }, { gone: true }, { gone: true }]), story)).toBe("all_her");
    expect(towerRules.outcomeOf(record([{ spot: TOWER_WARMUP_TARGET }]), { warmup: "yes" })).toBe("all_you");
  });

  it("rates by the time and the wrong looks", () => {
    expect(towerRules.rate?.(record(finds, 7000), story)).toEqual({ stars: 3, scoreJa: "7.0秒で全部" });
    expect(towerRules.rate?.(record(finds, 11000), story)?.stars).toBe(2);
    expect(towerRules.rate?.(record([{ spot: 0 }, ...finds], 6000), story)?.scoreJa).toMatch(/見間違い 1/u);
    expect(towerRules.rate?.(record([finds[0], { gone: true }, { gone: true }], 6000), story)).toEqual({ stars: 1, scoreJa: "3つのうち1つ、先に見つけた" });
    expect(towerRules.rate?.(record([{ gone: true }, { gone: true }, { gone: true }]), story)).toBeNull();
  });
});
