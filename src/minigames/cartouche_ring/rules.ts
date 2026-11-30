import type { MiniGameRules } from "../contract";
import {
  centreStroke, shapeOfRecord, type ShapeClassifier, type ShapeDragRecord, type ShapeDragTuning, type ShapePoint,
} from "../engines/shape_drag/engine";

// The cartouche ring's rules (docs/13 2.4): a shape_drag skin. Shaimaa hands the player her thin brush and the paper with the
// heroine's name written in the middle; the ring is a loop of ink that starts small and is stretched with strokes (each
// stroke pulls the part of the loop under it along the finger's way, as the engine's pin does), and the ink lasts a few
// strokes (`maxStrokes`). The rules read the loop against the name's plate (a fixed rectangle in the middle of the board,
// whatever the name's letters): it closes with air around the name (`closed_ring`), it closes but the name touches its
// edge (`wobbly_ring`), or the name pokes out of it (`open_ring`). Nothing is random: the same strokes give the same ring.
// Pure. Every number to tune is in RING_NUMBERS (E1; Debug's room edits them).

export type RingOutcome = "closed_ring" | "wobbly_ring" | "open_ring";
/** The ring has no keys of its own. */
export type RingParams = object;

/** The ring's numbers (lengths in board widths). */
export const RING_NUMBERS = {
  startRadius: 0.09,
  gain: 0.7,
  maxPush: 0.14,
  band: 0.14,
  minStroke: 0.05,
  keyStroke: 0.4,
  inkStrokes: 5,
  /** The name's plate: its width and height. */
  plateWidth: 0.32,
  plateHeight: 0.12,
  /** The air a ring leaves around the plate's corners to be closed (less: the name touches its edge). */
  clearance: 0.03,
} as const;
export type RingNumbers = { readonly [Key in keyof typeof RING_NUMBERS]: number };

/** The engine's tuning for the numbers. */
export function ringTuning(numbers: RingNumbers): ShapeDragTuning {
  return {
    startRadius: numbers.startRadius, sides: 48, gain: numbers.gain, maxPush: numbers.maxPush, band: numbers.band, minStroke: numbers.minStroke,
    turnDeg: 0, timeMs: null, maxStrokes: Math.max(1, Math.round(numbers.inkStrokes)), minStrokesToFinish: 1, keyStroke: numbers.keyStroke,
  };
}

/** The plate's four corners (offsets from the board's centre). */
export function ringPlateCorners(numbers: Pick<RingNumbers, "plateWidth" | "plateHeight">): ShapePoint[] {
  const x = numbers.plateWidth / 2;
  const y = numbers.plateHeight / 2;
  return [{ x: -x, y: -y }, { x, y: -y }, { x, y }, { x: -x, y }];
}

/**
 * How far the plate's nearest corner lies inside the ring (board widths; negative: outside it). The ring is the engine's
 * convex shape, so a point is inside when it is on the inner side of every side; the distance is the least over the sides.
 */
export function ringClearanceOf(points: readonly ShapePoint[], corners: readonly ShapePoint[]): number {
  if (points.length < 3) return -1;
  let twice = 0;
  points.forEach((a, index) => {
    const b = points[(index + 1) % points.length];
    twice += a.x * b.y - b.x * a.y;
  });
  const sign = twice >= 0 ? 1 : -1;
  let least = Infinity;
  for (const corner of corners) {
    points.forEach((a, index) => {
      const b = points[(index + 1) % points.length];
      const length = Math.hypot(b.x - a.x, b.y - a.y) || 1;
      const inside = (sign * ((b.x - a.x) * (corner.y - a.y) - (b.y - a.y) * (corner.x - a.x))) / length;
      least = Math.min(least, inside);
    });
  }
  return least;
}

/** The outcome for a clearance. */
export const ringOutcomeOf = (clearance: number, numbers: Pick<RingNumbers, "clearance">): RingOutcome =>
  clearance >= numbers.clearance ? "closed_ring" : clearance >= 0 ? "wobbly_ring" : "open_ring";

/** The shape_drag engine needs a classifier for its ending checks; the ring ends only by its ink or 「できた」, so it has none. */
const NO_ENDING: ShapeClassifier<RingOutcome> = { classes: [], fallback: "open_ring" };

const RIGHT = 0;
const DOWN = 90;
const LEFT = 180;
const UP = 270;

/** 「おまかせ」's strokes for each outcome: out along the name and back, then up and down (closed); out and back and out (touching); one stroke (short). */
export function ringAuto(numbers: Pick<RingNumbers, "keyStroke">): Record<RingOutcome, ShapeDragRecord> {
  const stroke = (degrees: number) => centreStroke(degrees, numbers.keyStroke + 0.1);
  return {
    closed_ring: [stroke(RIGHT), stroke(LEFT), stroke(UP), stroke(DOWN)],
    wobbly_ring: [stroke(RIGHT), stroke(LEFT), stroke(RIGHT)],
    open_ring: [stroke(RIGHT)],
  };
}

/** The ring's game for numbers (Debug's room edits them): tuning, rules and the engine's classifier. */
export function ringGame(numbers: RingNumbers = RING_NUMBERS) {
  const tuning = ringTuning(numbers);
  const corners = ringPlateCorners(numbers);
  const auto = ringAuto(numbers);
  const clearanceOf = (record: ShapeDragRecord): number => ringClearanceOf(shapeOfRecord(record, tuning, NO_ENDING).points, corners);
  const rules: MiniGameRules<RingParams, RingOutcome, ShapeDragRecord> = {
    outcomeOf: (record) => ringOutcomeOf(clearanceOf(record), numbers),
    autoRecord: (outcome) => {
      if (!Object.hasOwn(auto, outcome)) throw new Error(`No ring record gives ${outcome}`);
      return auto[outcome];
    },
  };
  return { numbers, tuning, corners, classifier: NO_ENDING, clearanceOf, rules };
}

export type RingGame = ReturnType<typeof ringGame>;
export const RING_GAME = ringGame();
export const ringRules = RING_GAME.rules;
