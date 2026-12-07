import { useEffect, useRef } from "react";
import { useMiniGameKit } from "../host/kit";
import type { ShapeDragFieldProps, ShapeDragSkin, ShapeDragView } from "../engines/shape_drag/EnginePlay";
import type { ShapeStroke } from "../engines/shape_drag/engine";
import { KEEL_DECK, KEEL_GAME, keelPull, keelWalk, type KeelGame, type KeelOutcome, type KeelParams, type KeelWalk } from "./rules";
import "./skin.css";

// The keel rubbings' field (a shape_drag skin): the felucca's deck at Luxor at sunset, the sky pale low over the west bank's
// hills, the sun a white disc on them, the sail's edge at the side and the heroine looking on. On the deck's planks lie two
// rubbings of keels, panes of frosted glass with the keel's outline (its bow the pointed end) and half of a sign each, drawn
// as strokes (never letters): the deck's rubbing below the middle, bow up (the sign's top and its first line); the loose one,
// clearer glass, bow down at the top right (the sign's lower lines, its upright and its four dots). A pull moves the loose
// one with the finger and turns its bow the way it is pulled; laid on the deck's rubbing bow up, the halves make one sign
// (「窯」) and the play ends there. Left to her, she slides it into place. With less motion it moves without gliding.

type FieldProps = ShapeDragFieldProps<KeelParams, KeelOutcome>;

/** The keel's outline on a rubbing (bow up, the rubbing's middle at 0 0): a pointed bow, full sides, a square stern. */
const KEEL = "M 0 -0.2 C 0.06 -0.17 0.08 -0.1 0.08 0 L 0.06 0.18 L -0.06 0.18 L -0.08 0 C -0.08 -0.1 -0.06 -0.17 0 -0.2 Z";
/** The nails along the keel, as the rubbing took them. */
const NAILS = [-0.13, -0.06, 0.02, 0.1].flatMap((y) => [{ x: -0.062, y }, { x: 0.062, y }]);
/** The deck's half of the sign: its top (a dot, a roof, two legs), the two small marks under it and its first line. */
const DECK_HALF = [
  "M 0 -0.155 L 0.008 -0.138",
  "M -0.052 -0.11 L -0.052 -0.128 L 0.052 -0.128 L 0.048 -0.108",
  "M -0.015 -0.118 Q -0.025 -0.09 -0.045 -0.075", "M 0.015 -0.118 Q 0.028 -0.09 0.048 -0.075",
  "M -0.022 -0.06 L -0.012 -0.045", "M 0.022 -0.06 L 0.012 -0.045",
  "M -0.04 -0.03 L 0.04 -0.03",
].join(" ");
/** The loose half: the two lower lines, the upright through them and the four dots. */
const LOOSE_HALF = [
  "M -0.034 0.005 L 0.034 0.005", "M -0.05 0.04 L 0.05 0.04", "M 0 -0.03 L 0 0.04",
  "M -0.04 0.07 L -0.046 0.095", "M -0.014 0.07 L -0.017 0.095", "M 0.014 0.07 L 0.017 0.095", "M 0.04 0.07 L 0.048 0.095",
].join(" ");
/** The deck's planks (across the board). */
const PLANKS = [-0.36, -0.24, -0.12, 0, 0.12, 0.24, 0.36];

/** How long the matched rubbings stay before the host shows the finish. */
const HOLD_MS = 700;

/** Follows the engine's pulls from its view: each rolled stroke shows once as its last stroke; a new play starts with none. */
export function followStrokes(log: readonly ShapeStroke[], view: Pick<ShapeDragView, "strokes" | "lastStroke">): readonly ShapeStroke[] {
  if (view.strokes === 0) return log.length ? [] : log;
  if (view.strokes > log.length && view.lastStroke && view.lastStroke !== log[log.length - 1]) return [...log, view.lastStroke];
  return log;
}

/** The words over the button (null: how to play): matched, or the last pull laid it the wrong way round. */
export function keelNoteJa(walk: Pick<KeelWalk, "matchedAt" | "lastMissed">): string | null {
  if (walk.matchedAt !== null) return "ぴったり重なった";
  return walk.lastMissed ? "舳先の向きが、下の拓本と違う" : null;
}

/** A rubbing: its pane, the keel's outline and nails, and its half of the sign. */
function Rubbing({ half, className }: { half: string; className: string }) {
  return (
    <g className={className}>
      <rect x="-0.12" y="-0.23" width="0.24" height="0.46" rx="0.014" className="mg-keel-match-sheet" />
      <path d={KEEL} className="mg-keel-match-keel" />
      {NAILS.map((nail) => <circle key={`${nail.x}:${nail.y}`} cx={nail.x} cy={nail.y} r="0.006" className="mg-keel-match-nail" />)}
      <path d={half} className="mg-keel-match-sign" />
    </g>
  );
}

function KeelBackdrop({ cast }: FieldProps) {
  return (
    <div className="mg-keel-match-backdrop">
      <span className="mg-keel-match-sky" />
      <span className="mg-keel-match-sun" />
      <svg className="mg-keel-match-bank" viewBox="0 0 100 20" preserveAspectRatio="none" aria-hidden="true" focusable="false">
        <path d="M0 20 L 0 12 Q 10 6, 22 9 Q 34 3, 48 8 Q 60 4, 74 9 Q 86 6, 100 10 L 100 20 Z" />
      </svg>
      <span className="mg-keel-match-river" />
      <svg className="mg-keel-match-sail" viewBox="0 0 40 100" preserveAspectRatio="none" aria-hidden="true" focusable="false">
        <path d="M40 0 L 40 100 L 4 100 Q 20 50, 40 0 Z" />
      </svg>
      <span className="mg-keel-match-her mg-play-object">{cast.heroine}</span>
    </div>
  );
}

/** The rubbings as a shape_drag skin for a game (the story's, or Debug's room's edited numbers: play.ts retune). */
export function keelSkinFor(game: KeelGame): ShapeDragSkin<KeelParams, KeelOutcome> {
  const { numbers } = game;

  function KeelBoard({ params, view, still }: FieldProps) {
    const kit = useMiniGameKit();
    const live = useRef(kit);
    live.current = kit;
    // The pulls so far, followed from the view (the same strokes the engine's record holds), and where they lay the rubbing.
    const log = useRef<readonly ShapeStroke[]>([]);
    log.current = followStrokes(log.current, view);
    const walk = keelWalk(log.current, numbers);
    const matched = walk.matchedAt !== null;
    const hers = view.outcome !== null && !matched;
    // A drag: from where the pin first showed to where it is now, the rubbing follows it (as the pull would lay it).
    const dragFrom = useRef<{ x: number; y: number } | null>(null);
    if (!view.pin) dragFrom.current = null;
    else dragFrom.current ??= { x: view.pin.x, y: view.pin.y };
    let pose = matched || hers ? KEEL_DECK : walk.pose;
    const from = dragFrom.current;
    if (view.pin && from && !matched && !hers && Math.hypot(view.pin.x - from.x, view.pin.y - from.y) >= numbers.minStroke)
      pose = keelPull(walk.pose, { from, to: { x: view.pin.x, y: view.pin.y } }, numbers);
    // Its turn as drawn: the shortest way round from the last.
    const turned = useRef(pose.facing - KEEL_DECK.facing);
    turned.current += ((((pose.facing - KEEL_DECK.facing - turned.current) % 360) + 540) % 360) - 180;

    // Laid on the deck's rubbing bow up: the play ends at once (the first end counts; the engine's own later does nothing).
    const ended = useRef(false);
    useEffect(() => {
      if (!matched || ended.current) return;
      ended.current = true;
      const record = [...log.current];
      live.current.end(game.rules.outcomeOf(record, params), undefined, { record, holdMs: live.current.still ? HOLD_MS / 2 : HOLD_MS });
    }, [matched, params]);
    // Her word once, the first time it lies on hers the wrong way round.
    const warned = useRef(false);
    useEffect(() => {
      if (!walk.lastMissed || warned.current) return;
      warned.current = true;
      live.current.react("tease", "おしい。向き、違うみたい");
    }, [walk.lastMissed, walk.pulls]);

    return (
      <svg className="mg-keel-match mg-play-object" viewBox="-0.5 -0.5 1 1" data-matched={matched || undefined} data-hers={hers || undefined}
        data-dragging={view.pin ? true : undefined} data-still={still || undefined}>
        <rect x="-0.48" y="-0.48" width="0.96" height="0.96" rx="0.03" className="mg-keel-match-deck" />
        {PLANKS.map((y) => <line key={y} x1="-0.46" y1={y} x2="0.46" y2={y} className="mg-keel-match-plank" />)}
        <g transform={`translate(${KEEL_DECK.x} ${KEEL_DECK.y})`}>
          <Rubbing half={DECK_HALF} className="mg-keel-match-deck-rubbing" />
        </g>
        <g className="mg-keel-match-loose" data-testid="keel-loose" style={{ transform: `translate(${pose.x}px, ${pose.y}px) rotate(${turned.current}deg)` }}>
          <Rubbing half={LOOSE_HALF} className="mg-keel-match-loose-rubbing" />
        </g>
      </svg>
    );
  }

  // The words over the button follow the same pulls (from the view the engine gives it each time it draws).
  let noted: readonly ShapeStroke[] = [];
  return {
    tuning: game.tuning,
    classifier: game.classifier,
    rules: game.rules,
    hintJa: "拓本を引いて、下の拓本に重ねる。引いた向きに舳先が向く",
    doneJa: "任せる",
    doneHintJa: "拓本を重ねるのを、彼女に任せます。引ける回数を使い切っても、彼女が重ねます。",
    autoJa: "おまかせで拓本を重ねています",
    noteJa: (_measures, view) => {
      noted = followStrokes(noted, view);
      return keelNoteJa(keelWalk(noted, numbers));
    },
    notReadyJa: "まず、拓本を一度引いてみよう",
    strokeSound: "ui_page",
    Backdrop: KeelBackdrop,
    Board: KeelBoard,
  };
}

/** The story's rubbings. */
export const keelSkin = keelSkinFor(KEEL_GAME);
