import { describe, expect, it } from "vitest";
import { centreStroke, keyStroke, shapeDragFairness, type ShapeStroke } from "../engines/shape_drag/engine";
import {
  KEEL_DECK, KEEL_GAME, KEEL_NUMBERS, keelFacing, keelFairness, keelGame, keelPull, keelRules, keelStart, keelWalk, type KeelOutcome,
} from "./rules";

// The rubbings' rules (docs/13 2.4): every outcome by 「おまかせ」, the keys lay it, a pull turns it bow first, matching
// needs the bow up, misplacements and pulls decide `matched_slow`, and the numbers are fair for the engine.

const OUTCOMES: KeelOutcome[] = ["matched", "matched_slow", "her_match"];
const pull = (dx: number, dy: number): ShapeStroke => ({ from: { x: 0.5, y: 0.5 }, to: { x: 0.5 + dx, y: 0.5 + dy } });
const key = (name: string, shift = false) => keyStroke(name, shift, KEEL_GAME.tuning)!;

describe("keel_match's rules", () => {
  it("gives every outcome with its own 「おまかせ」 record", () => {
    for (const outcome of OUTCOMES) expect(keelRules.outcomeOf(keelRules.autoRecord(outcome, {}), {}), outcome).toBe(outcome);
  });

  it("lays it with the keys: Shift+↓ twice, then ↑", () => {
    const record = [key("ArrowDown", true), key("ArrowDown", true), key("ArrowUp")];
    const walk = keelWalk(record, KEEL_NUMBERS);
    expect(walk.matchedAt).toBe(3);
    expect(walk.misses).toBe(0);
    expect(keelRules.outcomeOf(record, {})).toBe("matched");
  });

  it("turns the rubbing bow first, to the nearest of the eight directions", () => {
    expect(keelFacing(1, 0)).toBe(0);
    expect(keelFacing(0, 1)).toBe(90);
    expect(keelFacing(-1, 0.1)).toBe(180);
    expect(keelFacing(0, -1)).toBe(270);
    expect(keelFacing(-1, 1)).toBe(135);
    expect(keelPull(keelStart(KEEL_NUMBERS), centreStroke(0, 0.1), KEEL_NUMBERS).facing).toBe(0);
  });

  it("matches only bow up: laid on it the wrong way round is a misplacement", () => {
    const start = keelStart(KEEL_NUMBERS);
    const onto = pull(KEEL_DECK.x - start.x, KEEL_DECK.y - start.y);
    const walk = keelWalk([onto], KEEL_NUMBERS);
    expect(walk.matchedAt).toBeNull();
    expect(walk.misses).toBe(1);
    expect(walk.lastMissed).toBe(true);
    expect(keelRules.outcomeOf([onto], {})).toBe("her_match");
    // From below, one pull up lays it.
    expect(keelRules.outcomeOf([onto, pull(0, 0.2), pull(0, -0.2)], {})).toBe("matched");
  });

  it("counts slowness in pulls and misplacements, never in time", () => {
    const wander = [pull(0, 0.1), pull(0, -0.1), pull(0, 0.1), pull(0, -0.1)];
    const lay = [...keelAuto()];
    expect(keelRules.outcomeOf(lay, {})).toBe("matched");
    expect(keelRules.outcomeOf([...wander, ...lay], {})).toBe("matched_slow");
    const slowFinger = lay.map((stroke, index) => ({ ...stroke, downMs: index * 5000, upMs: index * 5000 + 4000 }));
    expect(keelRules.outcomeOf(slowFinger, {})).toBe("matched");
    // Nothing pulled, or a tap: she lays it.
    expect(keelRules.outcomeOf([], {})).toBe("her_match");
    expect(keelRules.outcomeOf([pull(0.01, 0)], {})).toBe("her_match");
  });

  it("stops at the match, and at the most pulls", () => {
    const lay = [...keelAuto()];
    expect(keelWalk([...lay, pull(0.3, 0)], KEEL_NUMBERS).matchedAt).toBe(3);
    const twelve = Array.from({ length: KEEL_NUMBERS.pulls }, (_, index) => pull(index % 2 ? 0.1 : -0.1, 0));
    expect(keelRules.outcomeOf([...twelve, ...lay], {})).toBe("her_match");
  });

  it("is fair", () => {
    expect(shapeDragFairness(KEEL_GAME.tuning, KEEL_GAME.classifier)).toEqual([]);
    expect(keelFairness(KEEL_NUMBERS)).toEqual([]);
    expect(keelFairness({ ...KEEL_NUMBERS, keyStroke: 0.2 })).toEqual([]);
    expect(shapeDragFairness(keelGame({ ...KEEL_NUMBERS, pulls: 10 }).tuning, KEEL_GAME.classifier)).toEqual([]);
  });
});

function keelAuto(): ShapeStroke[] {
  return [...KEEL_GAME.rules.autoRecord("matched", {})];
}
