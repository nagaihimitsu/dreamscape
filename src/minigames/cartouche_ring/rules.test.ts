import { describe, expect, it } from "vitest";
import { centreStroke, shapeDragFairness, shapeOfRecord } from "../engines/shape_drag/engine";
import { RING_GAME, RING_NUMBERS, ringAuto, ringClearanceOf, ringGame, ringOutcomeOf, ringRules, type RingOutcome } from "./rules";

const OUTCOMES: RingOutcome[] = ["closed_ring", "wobbly_ring", "open_ring"];

describe("the cartouche ring's rules", () => {
  it("gives every outcome with its own 「おまかせ」 record", () => {
    for (const outcome of OUTCOMES) expect(ringRules.outcomeOf(ringRules.autoRecord(outcome, {}), {}), outcome).toBe(outcome);
  });

  it("leaves the name poking out of a ring nobody stretched, and closes a ring stretched out and across", () => {
    expect(ringRules.outcomeOf([], {})).toBe("open_ring");
    expect(ringRules.outcomeOf([centreStroke(0, 0.5), centreStroke(180, 0.5), centreStroke(270, 0.5), centreStroke(90, 0.5)], {})).toBe("closed_ring");
  });

  it("reads the ring against the plate only: the same strokes give the same ring, nothing else decides", () => {
    const record = ringAuto(RING_NUMBERS).closed_ring;
    expect(ringRules.outcomeOf(record, {})).toBe(ringRules.outcomeOf([...record], {}));
    expect(RING_GAME.clearanceOf(record)).toBeGreaterThanOrEqual(RING_NUMBERS.clearance);
  });

  it("reaches closed in four strokes of the five the ink lasts, and the ring may not be stretched only one way", () => {
    // Out and back, out and back again, along the name only: the ring is long but thin, the name touches (not closed).
    const along = [0, 180, 0, 180].map((degrees) => centreStroke(degrees, 0.5));
    expect(ringRules.outcomeOf(along, {})).not.toBe("closed_ring");
    // Across the name only: it never reaches the name's ends.
    const across = [90, 270, 90, 270].map((degrees) => centreStroke(degrees, 0.5));
    expect(ringRules.outcomeOf(across, {})).toBe("open_ring");
  });

  it("measures how far the plate's corners lie inside a ring (negative outside)", () => {
    const square = [{ x: -0.3, y: -0.3 }, { x: 0.3, y: -0.3 }, { x: 0.3, y: 0.3 }, { x: -0.3, y: 0.3 }];
    const corners = [{ x: -0.1, y: -0.1 }, { x: 0.1, y: 0.1 }];
    expect(ringClearanceOf(square, corners)).toBeCloseTo(0.2, 5);
    expect(ringClearanceOf(square, [{ x: 0.4, y: 0 }])).toBeLessThan(0);
    // Either winding gives the same.
    expect(ringClearanceOf([...square].reverse(), corners)).toBeCloseTo(0.2, 5);
  });

  it("maps a clearance to its outcome", () => {
    expect(ringOutcomeOf(0.05, RING_NUMBERS)).toBe("closed_ring");
    expect(ringOutcomeOf(0.01, RING_NUMBERS)).toBe("wobbly_ring");
    expect(ringOutcomeOf(-0.01, RING_NUMBERS)).toBe("open_ring");
  });

  it("softens the loop round for the drawing without moving its reach far, and marks its bar at the far end", async () => {
    const { ringBar, softLoop } = await import("./Skin");
    const record = [centreStroke(0, 0.5), centreStroke(180, 0.5), centreStroke(270, 0.5), centreStroke(90, 0.5)];
    const points = shapeOfRecord(record, RING_GAME.tuning, RING_GAME.classifier).points;
    const soft = softLoop(points);
    expect(soft.length).toBeGreaterThan(points.length);
    const reach = (list: readonly { x: number; y: number }[]) => Math.max(...list.map((point) => Math.hypot(point.x, point.y)));
    expect(reach(soft)).toBeGreaterThan(reach(points) * 0.85);
    expect(reach(soft)).toBeLessThanOrEqual(reach(points) + 1e-6);
    expect(ringBar(points)).not.toBeNull();
    expect(softLoop([])).toEqual([]);
  });

  it("is a fair play for the engine", () => {
    expect(shapeDragFairness(RING_GAME.tuning, RING_GAME.classifier)).toEqual([]);
    expect(shapeDragFairness(ringGame({ ...RING_NUMBERS, inkStrokes: 6 }).tuning, RING_GAME.classifier)).toEqual([]);
  });
});
