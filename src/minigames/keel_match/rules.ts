import type { MiniGameRules } from "../contract";
import { shapeRoll, shapeStart, type ShapeClassifier, type ShapeDragRecord, type ShapeDragTuning, type ShapeStroke } from "../engines/shape_drag/engine";

// The keel rubbings' rules (docs/13 2.4): a shape_drag skin. On the felucca's deck at Luxor at sunset, two rubbings of the
// boats' keels lie side by side: one on the deck (bow up), one in the player's hand (the other way round). Each carries half
// of a sign; laid one on the other the right way round, the halves make one (「窯」). A one-finger stroke pulls the loose
// rubbing along the finger's way, and it turns to point its bow the way it was pulled (bow first, snapped to the eight
// directions). It matches when it lies on the deck's rubbing with its bow up. A pull that ends on the deck's rubbing the wrong
// way round is a misplacement. The engine's dough is not drawn: its strokes are the pulls (every stroke longer than a tap
// rolls it), its stroke limit the most pulls, its 「done」 button hands it to her.
// Outcomes: matched within a few pulls with at most one misplacement (`matched`), matched otherwise (`matched_slow`: counted in
// pulls, never in time), never matched (`her_match`: she lays it). Nothing is random, and nothing reads a time. Pure.
// Every number to tune is in KEEL_NUMBERS (E1; Debug's room edits them). Lengths are in board widths; directions are
// degrees on the screen (0 right, 90 down, 270 up).

export type KeelOutcome = "matched" | "matched_slow" | "her_match";
/** The rubbings have no keys of their own. */
export type KeelParams = object;

export const KEEL_NUMBERS = {
  /** Shorter is a tap, not a pull. */
  minStroke: 0.05,
  /** A key's pull (the arrows; Shift: the diagonal clockwise of it). */
  keyStroke: 0.17,
  /** The most pulls (then she lays it). */
  pulls: 12,
  /** A pull moves the rubbing at most this far. */
  reach: 0.4,
  /** The rubbing's middle stays within this of the board's middle. */
  roam: 0.34,
  /** Matched: its middle within this of the deck's rubbing's, bow up. */
  fit: 0.07,
  /** A misplacement: a pull that ends within this of the deck's rubbing, the wrong way round. */
  near: 0.12,
  /** `matched`: within this many pulls, with at most `quickMisses` misplacements. */
  quickPulls: 5,
  quickMisses: 1,
} as const;
export type KeelNumbers = { readonly [Key in keyof typeof KEEL_NUMBERS]: number };

/** Where a rubbing lies: its middle (offsets from the board's middle) and the way its bow points (one of the eight directions). */
export interface KeelPose { x: number; y: number; facing: number }

/** The deck's rubbing: below the middle, bow up. */
export const KEEL_DECK: KeelPose = { x: 0, y: 0.02, facing: 270 };
/** The bow's direction for a pull's way (snapped to the eight directions). */
export const keelFacing = (dx: number, dy: number): number => (((Math.round((Math.atan2(dy, dx) * 180) / Math.PI / 45) * 45) % 360) + 360) % 360;

/**
 * Where the loose rubbing starts: up and to the right of the deck's, bow down; three key pulls (Shift+↓ twice, then ↑)
 * lay it exactly, and a finger can in two (down and left past it, then up onto it).
 */
export function keelStart(numbers: Pick<KeelNumbers, "keyStroke">): KeelPose {
  const k = numbers.keyStroke;
  return { x: KEEL_DECK.x + Math.SQRT2 * k, y: KEEL_DECK.y - (Math.SQRT2 - 1) * k, facing: 90 };
}

const clamp = (value: number, limit: number) => Math.max(-limit, Math.min(limit, value));
const fromDeck = (pose: KeelPose) => Math.hypot(pose.x - KEEL_DECK.x, pose.y - KEEL_DECK.y);

/** The rubbing after one pull: moved along the pull (at most `reach`, its middle kept on the board) and turned bow first. */
export function keelPull(pose: KeelPose, stroke: ShapeStroke, numbers: Pick<KeelNumbers, "reach" | "roam">): KeelPose {
  const dx = stroke.to.x - stroke.from.x;
  const dy = stroke.to.y - stroke.from.y;
  const length = Math.hypot(dx, dy);
  if (!Number.isFinite(length) || length === 0) return pose;
  const scale = Math.min(1, numbers.reach / length);
  return { x: clamp(pose.x + dx * scale, numbers.roam), y: clamp(pose.y + dy * scale, numbers.roam), facing: keelFacing(dx, dy) };
}

/** Whether a rubbing lies on the deck's, bow up. */
export const keelMatches = (pose: KeelPose, numbers: Pick<KeelNumbers, "fit">): boolean => pose.facing === KEEL_DECK.facing && fromDeck(pose) <= numbers.fit;
/** Whether a rubbing lies on the deck's the wrong way round. */
export const keelMisplaced = (pose: KeelPose, numbers: Pick<KeelNumbers, "fit" | "near">): boolean => !keelMatches(pose, numbers) && fromDeck(pose) <= numbers.near;

/** The engine's tuning: a dough as wide as most of the board and a pin wider than it, so every stroke longer than a tap rolls (a pull). */
export function keelTuning(numbers: KeelNumbers): ShapeDragTuning {
  return {
    startRadius: 0.4, sides: 12, gain: 0.01, maxPush: 0.005, band: 0.5, minStroke: numbers.minStroke, turnDeg: 0, timeMs: null,
    maxStrokes: Math.max(1, Math.round(numbers.pulls)), minStrokesToFinish: 0, keyStroke: numbers.keyStroke,
  };
}

/** The engine needs a classifier for its ending checks; the rubbings end by matching (the skin ends the play), the pulls or 「任せる」. */
const NO_ENDING: ShapeClassifier<KeelOutcome> = { classes: [], fallback: "her_match" };

/** A record's walk: where the rubbing lies, the pulls, the misplacements, and the pull that matched it (null: none). */
export interface KeelWalk { pose: KeelPose; pulls: number; misses: number; matchedAt: number | null; lastMissed: boolean }

/** The pulls of a record in order (the strokes the engine rolls, up to its limit), stopping where the rubbing matches. */
export function keelWalk(record: ShapeDragRecord, numbers: KeelNumbers): KeelWalk {
  const tuning = keelTuning(numbers);
  let shape = shapeStart(tuning);
  let walk: KeelWalk = { pose: keelStart(numbers), pulls: 0, misses: 0, matchedAt: null, lastMissed: false };
  for (const stroke of Array.isArray(record) ? record : []) {
    if (tuning.maxStrokes !== null && shape.strokes >= tuning.maxStrokes) break;
    if (!stroke || !stroke.from || !stroke.to) continue;
    const rolled = shapeRoll(shape, stroke, tuning);
    if (rolled.strokes === shape.strokes) continue;
    shape = rolled;
    const pose = keelPull(walk.pose, stroke, numbers);
    const pulls = walk.pulls + 1;
    if (keelMatches(pose, numbers)) return { pose: { ...KEEL_DECK }, pulls, misses: walk.misses, matchedAt: pulls, lastMissed: false };
    const missed = keelMisplaced(pose, numbers);
    walk = { pose, pulls, misses: walk.misses + (missed ? 1 : 0), matchedAt: null, lastMissed: missed };
  }
  return walk;
}

/** The outcome of a walk. */
export function keelOutcomeOf(walk: KeelWalk, numbers: Pick<KeelNumbers, "quickPulls" | "quickMisses">): KeelOutcome {
  if (walk.matchedAt === null) return "her_match";
  return walk.matchedAt <= numbers.quickPulls && walk.misses <= numbers.quickMisses ? "matched" : "matched_slow";
}

/** A pull by a way across the board (board widths), through the board's middle. */
const pull = (dx: number, dy: number): ShapeStroke => ({ from: { x: 0.5 - dx / 2, y: 0.5 - dy / 2 }, to: { x: 0.5 + dx / 2, y: 0.5 + dy / 2 } });

/**
 * 「おまかせ」's pulls for each outcome: the keys' three (matched); onto the deck's rubbing sideways, a nudge still sideways,
 * then down and up (two misplacements: matched slowly); one pull past it, then left to her (her_match).
 */
export function keelAuto(numbers: KeelNumbers): Record<KeelOutcome, ShapeDragRecord> {
  const start = keelStart(numbers);
  const k = numbers.keyStroke;
  const diagonal = k / Math.SQRT2;
  const onto = { dx: KEEL_DECK.x - start.x, dy: KEEL_DECK.y - start.y };
  return {
    matched: [pull(-diagonal, diagonal), pull(-diagonal, diagonal), pull(0, -k)],
    matched_slow: [pull(onto.dx, onto.dy), pull(numbers.minStroke * 1.2, 0), pull(-numbers.minStroke * 1.2, k), pull(0, -k)],
    her_match: [pull(-k, 0)],
  };
}

/** Why the numbers would make the game unfair (Debug's room lists them; none: fair). */
export function keelFairness(numbers: KeelNumbers): string[] {
  const problems: string[] = [];
  if (numbers.fit >= numbers.near) problems.push(`fit ${numbers.fit} is not less than near ${numbers.near}: a match would count as a misplacement`);
  if (numbers.reach < numbers.keyStroke) problems.push(`reach ${numbers.reach} is shorter than keyStroke: a key's pull would be cut short`);
  if (numbers.roam > 0.4) problems.push(`roam ${numbers.roam} lets the rubbing leave the board`);
  if (numbers.quickPulls < 3) problems.push(`quickPulls ${numbers.quickPulls}: the keys need three pulls`);
  if (numbers.pulls <= numbers.quickPulls) problems.push(`pulls ${numbers.pulls} leaves no room past quickPulls to match slowly`);
  const auto = keelAuto(numbers);
  for (const outcome of Object.keys(auto) as KeelOutcome[]) {
    const reached = keelOutcomeOf(keelWalk(auto[outcome], numbers), numbers);
    if (reached !== outcome) problems.push(`「おまかせ」's ${outcome} gives ${reached}`);
  }
  return problems;
}

/** The rubbings' game for numbers (Debug's room edits them): tuning, rules and the engine's classifier. */
export function keelGame(numbers: KeelNumbers = KEEL_NUMBERS) {
  const tuning = keelTuning(numbers);
  const auto = keelAuto(numbers);
  const rules: MiniGameRules<KeelParams, KeelOutcome, ShapeDragRecord> = {
    outcomeOf: (record) => keelOutcomeOf(keelWalk(record, numbers), numbers),
    autoRecord: (outcome) => {
      if (!Object.hasOwn(auto, outcome)) throw new Error(`No keel record gives ${outcome}`);
      return auto[outcome];
    },
  };
  return { numbers, tuning, classifier: NO_ENDING, rules };
}

export type KeelGame = ReturnType<typeof keelGame>;
export const KEEL_GAME = keelGame();
export const keelRules = KEEL_GAME.rules;
