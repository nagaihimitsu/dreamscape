import { useEffect, useMemo, useRef } from "react";
import { useMiniGameKit } from "../host/kit";
import { shapePath, type ShapeDragFieldProps, type ShapeDragSkin, type ShapeDragView } from "../engines/shape_drag/EnginePlay";
import type { ShapePoint } from "../engines/shape_drag/engine";
import { RING_GAME, ringClearanceOf, type RingGame, type RingOutcome, type RingParams } from "./rules";
import "./skin.css";

// The cartouche ring's field (a shape_drag skin): the paper of Shaimaa's stall seen from above, a pane of faint glass with
// fibres, the heroine's name in the middle on its plate (a dotted frame, a fixed size whatever the letters), and the loop
// of ink round it. The loop starts small and a stroke pulls the part of it under the finger along the finger's way, so the
// player stretches it out along the name and up and down. A corner of the plate that pokes out of the loop shows a cross;
// all four inside with air round them, the plate's frame turns solid and white (the hint says so too: not by the frame alone).
// The brush follows the finger; the ink pot in the corner empties with each stroke (the strokes left: `maxStrokes`).
// The cartouche's bar shows at the loop's far end. With less motion nothing moves but the loop itself.

type FieldProps = ShapeDragFieldProps<RingParams, RingOutcome>;

/** How the plate's letters are fitted: this much of the plate's width, this tall. */
const NAME_FIT = 0.88;
const NAME_SIZE = 0.074;

/** How the loop is softened for the drawing: rays round its middle, and how many are averaged each side, a few times over. */
const SOFT = { rays: 72, reach: 2, passes: 2 } as const;

/**
 * The loop as drawn: its radius round the middle, each averaged with its neighbours, so a loop of a few straight sides
 * reads as a brush stroke's round curve. The drawing only, never the rules (which read the loop's own corners). The shape is
 * convex and centred, so every ray from the middle meets it once.
 */
export function softLoop(points: readonly ShapePoint[]): ShapePoint[] {
  if (points.length < 3) return [...points];
  const cross = (a: ShapePoint, b: ShapePoint) => a.x * b.y - a.y * b.x;
  let radii = Array.from({ length: SOFT.rays }, (_, ray) => {
    const angle = (ray / SOFT.rays) * Math.PI * 2;
    const way = { x: Math.cos(angle), y: Math.sin(angle) };
    let far = 0;
    points.forEach((a, index) => {
      const b = points[(index + 1) % points.length];
      const side = { x: b.x - a.x, y: b.y - a.y };
      const denominator = cross(way, side);
      if (Math.abs(denominator) < 1e-12) return;
      const t = cross(a, side) / denominator;
      const u = cross(a, way) / denominator;
      if (t > 0 && u >= -1e-9 && u <= 1 + 1e-9) far = Math.max(far, t);
    });
    return far;
  });
  for (let pass = 0; pass < SOFT.passes; pass++) {
    radii = radii.map((_, ray) => {
      let sum = 0;
      for (let step = -SOFT.reach; step <= SOFT.reach; step++) sum += radii[(ray + step + SOFT.rays) % SOFT.rays];
      return sum / (SOFT.reach * 2 + 1);
    });
  }
  return radii.map((radius, ray) => {
    const angle = (ray / SOFT.rays) * Math.PI * 2;
    return { x: Math.cos(angle) * radius, y: Math.sin(angle) * radius };
  });
}

/** The loop's bar: at its far end from the middle, across the loop (board offsets). */
export function ringBar(points: readonly ShapePoint[]): { x1: number; y1: number; x2: number; y2: number } | null {
  if (points.length < 3) return null;
  let far = points[0];
  for (const point of points) if (Math.hypot(point.x, point.y) > Math.hypot(far.x, far.y)) far = point;
  const reach = Math.hypot(far.x, far.y);
  if (reach < 0.05) return null;
  const along = { x: far.x / reach, y: far.y / reach };
  const across = { x: -along.y, y: along.x };
  const inset = Math.max(0.02, reach - 0.045);
  const half = 0.04;
  return {
    x1: along.x * inset + across.x * half, y1: along.y * inset + across.y * half,
    x2: along.x * inset - across.x * half, y2: along.y * inset - across.y * half,
  };
}

/** The plate's corners and how far each lies inside the loop (negative: poking out). */
export function ringCornerClearances(points: readonly ShapePoint[], game: RingGame = RING_GAME): { corner: ShapePoint; clearance: number }[] {
  return game.corners.map((corner) => ({ corner, clearance: ringClearanceOf(points, [corner]) }));
}

/** The words over the button: what the loop does to the name now (null: how to play). */
export function ringNoteJa(view: Pick<ShapeDragView, "points" | "strokes">, game: RingGame = RING_GAME): string | null {
  if (view.strokes === 0) return null;
  const least = ringClearanceOf(view.points, game.corners);
  if (least < 0) return "名前が輪からはみ出している";
  if (least < game.numbers.clearance) return "輪が名前にくっついている";
  return "名前のまわりに、ちょうど輪が閉じた";
}

function RingBackdrop({ cast }: FieldProps) {
  return (
    <div className="mg-cartouche-ring-backdrop">
      <span className="mg-cartouche-ring-shaimaa mg-play-object">{cast.person}</span>
    </div>
  );
}

/** The ring as a shape_drag skin for a game (the story's, or Debug's room's edited numbers: play.ts retune). */
export function ringSkinFor(game: RingGame): ShapeDragSkin<RingParams, RingOutcome> {
  const { plateWidth, plateHeight, clearance, inkStrokes } = game.numbers;

  function RingBoard({ names, view, still }: FieldProps) {
    const kit = useMiniGameKit();
    const live = useRef(kit);
    live.current = kit;
    const path = useMemo(() => shapePath(softLoop(view.points)), [view.points]);
    const bar = useMemo(() => ringBar(view.points), [view.points]);
    const corners = useMemo(() => ringCornerClearances(view.points, game), [view.points]);
    const decided = view.outcome !== null;
    const closed = view.strokes > 0 && corners.every((item) => item.clearance >= clearance);
    const left = Math.max(0, inkStrokes - view.strokes);
    // Her word once, when the ring first closes with air round the name (at most one reaction in 1.5 s: the host's rule).
    const said = useRef(false);
    useEffect(() => {
      if (!closed || said.current || decided) return;
      said.current = true;
      live.current.react("surprise", "あ、ちょうど入った");
    }, [closed, decided]);
    const pin = view.pin;
    const fit = Math.min(plateWidth * NAME_FIT, Math.max(0.1, names.heroine.length * NAME_SIZE));
    return (
      <svg className="mg-cartouche-ring mg-play-object" viewBox="-0.5 -0.5 1 1" data-closed={closed || undefined} data-outcome={view.outcome ?? undefined}
        data-still={still || undefined}>
        {/* The paper: a pane of glass with its fibres. */}
        <rect x="-0.46" y="-0.46" width="0.92" height="0.92" rx="0.03" className="mg-cartouche-ring-paper" />
        {[-0.36, -0.24, -0.12, 0, 0.12, 0.24, 0.36].map((y) => <line key={y} x1="-0.44" y1={y} x2="0.44" y2={y} className="mg-cartouche-ring-fibre" />)}
        {/* The plate and the name on it. */}
        <rect x={-plateWidth / 2} y={-plateHeight / 2} width={plateWidth} height={plateHeight} rx="0.012" className="mg-cartouche-ring-plate" data-testid="ring-plate" />
        <text x="0" y="0" textAnchor="middle" dominantBaseline="central" fontSize={NAME_SIZE} textLength={fit}
          lengthAdjust="spacingAndGlyphs" className="mg-cartouche-ring-name">{names.heroine}</text>
        {/* The ring of ink and its bar. */}
        <path d={path} className="mg-cartouche-ring-loop" data-testid="ring-loop" />
        {bar && <line x1={bar.x1} y1={bar.y1} x2={bar.x2} y2={bar.y2} className="mg-cartouche-ring-bar" />}
        {/* A corner of the plate poking out of the loop. */}
        {view.strokes > 0 && corners.filter((item) => item.clearance < 0).map((item) => (
          <path key={`${item.corner.x}:${item.corner.y}`} d={`M ${item.corner.x - 0.016} ${item.corner.y - 0.016} l 0.032 0.032 m 0 -0.032 l -0.032 0.032`}
            className="mg-cartouche-ring-poke" data-testid="ring-poke" />
        ))}
        {/* The ink pot: it empties a fifth with each stroke. */}
        <g transform="translate(-0.36 0.34)" className="mg-cartouche-ring-pot" aria-hidden="true">
          <rect x="-0.05" y="-0.045" width="0.1" height="0.09" rx="0.018" className="mg-cartouche-ring-pot-body" />
          <rect x="-0.036" y={-0.032 + 0.064 * (1 - left / Math.max(1, inkStrokes))} width="0.072" height={0.064 * (left / Math.max(1, inkStrokes))} rx="0.008"
            className="mg-cartouche-ring-pot-ink" data-testid="ring-ink" />
        </g>
        {/* The brush while a stroke goes on: its tip at the finger, its handle up and to the right. */}
        {pin && (
          <g transform={`translate(${pin.x} ${pin.y})`} className="mg-cartouche-ring-brush">
            <line x1="0" y1="0" x2="0.07" y2="-0.1" className="mg-cartouche-ring-brush-handle" />
            <circle r="0.011" className="mg-cartouche-ring-brush-tip" />
          </g>
        )}
      </svg>
    );
  }

  return {
    tuning: game.tuning,
    classifier: game.classifier,
    rules: game.rules,
    hintJa: "名前のまわりに、横へ、上へ、下へなぞって輪を広げる",
    doneJa: "輪を閉じる",
    doneHintJa: "輪を閉じて、筆を置きます。墨がなくなっても閉じます。",
    autoJa: "おまかせで輪を描いています",
    noteJa: (_measures, view) => ringNoteJa(view, game),
    notReadyJa: "まず、輪を一度なぞって広げよう",
    strokeSound: "cloth_grab",
    Backdrop: RingBackdrop,
    Board: RingBoard,
  };
}

/** The story's ring. */
export const ringSkin = ringSkinFor(RING_GAME);
