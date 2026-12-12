import { useEffect, useRef, type ComponentType } from "react";
import type { MiniGamePlayProps } from "../contract";
import { searchPlayWithWarmup, type SearchFieldProps } from "../engines/search/EnginePlay";
import { searchFieldMs } from "../engines/search/engine";
import { searchRaceSkin, useSearchRace, type SearchRaceWords } from "../engines/search/RaceField";
import {
  LETTER_PHRASES, LETTER_ROUNDS, LETTER_TARGETS, LETTER_WARMUP_SPOTS, LETTER_WARMUP_TARGET, letterGameFor, letterLampX, letterLit, letterRulesFor, letterWarmup,
  type LetterOutcome, type LetterParams, type LetterPatch, type LetterSpot, type LetterTuning,
} from "./rules";
import "./skin.css";

// The letter against the lamp (a search skin): the night sleeper's compartment, the berth lamp at the top swaying with the
// train, and the letter held up to it: a pane of pale frosted glass with lines of writing drawn as grey strokes (no letters:
// the writing is never read from the drawing), tea rings, and the washed patches. The light's pool crosses the letter to and
// fro with the lamp (rules.ts letterLampX). The patches are buttons named by number (never which is the find); in the light
// the grooves of the pen's pressure stand out as short glinting strokes, a fold crease as one long line, and nothing shows
// in a tea ring or a blotch; the back's writing showing through (round 2) is seen all the time, mirrored, and never glints.
// A find keeps its strokes standing out with the ring; what it reads (「上りと下り」「二つそろえて」) is shown under the letter as
// words of the screen and said in a live line, never drawn as letters. The practice is four patches; she says nothing.

/** Her word for a wrong patch looked at: what it is. */
function wrongJa(id: string): string {
  if (id.startsWith("tea")) return "お茶の輪っか、だね";
  switch (id) {
    case "blot": return "にじんでるだけ。跡はないね";
    case "crease": return "それは折り目。一本だけ光るの";
    case "through": return "それは、裏の字が透けてるだけ";
    default: return "";
  }
}

/** What she says as a round comes, as she finds it, when the player found it first (the words read), and for each wrong one. */
const WORDS: SearchRaceWords = {
  roundCallJa: ["消えた所、ペンの跡が残ってないかな", "もう一か所。裏の字と、間違えないでね"],
  herFindJa: "あ、ここ……！",
  yourFindJa: [`……「${LETTER_PHRASES[0]}」？`, `「${LETTER_PHRASES[1]}」……`],
  wrongJa,
};

const HINTS_JA = ["灯りが通った時に、ペンの跡が光るにじみを押す", "裏から透けた字ではなく、灯りで光るペンの跡を押す"] as const;
const WARMUP_HINT_JA = "灯りが通った時に、ペンの跡が光るにじみを押す";

/** The pen's grooves of each round (short strokes, never letters): round 1 two marks that rise and fall, round 2 two marks alike. */
const GROOVES: readonly string[] = [
  "M10 26 L 18 14 L 26 26 M 22 20 L 30 20 M 34 14 L 42 26 L 50 14",
  "M10 16 L 24 16 M 12 24 L 22 24 M 36 16 L 50 16 M 38 24 L 48 24 M 30 12 L 30 28",
];
const WARMUP_GROOVE = "M12 20 L 26 14 L 40 22 L 50 16";

/** A washed patch as drawn (about 60 × 40): the pale wash, and what is in it. */
function Patch({ kind, round }: { kind: LetterPatch; round: number }) {
  return (
    <svg viewBox="0 0 60 40" className="mg-letter-light-figure" aria-hidden="true" focusable="false">
      <path d="M8 18 Q 6 6, 22 6 Q 34 2, 46 8 Q 58 12, 54 26 Q 50 38, 32 36 Q 12 38, 8 28 Z" className="mg-letter-light-wash" />
      {kind === "tea" && <ellipse cx="30" cy="21" rx="17" ry="13" className="mg-letter-light-tea" />}
      {kind === "blot" && <path d="M22 16 Q 30 10, 38 18 Q 40 28, 28 28 Q 18 26, 22 16 Z" className="mg-letter-light-blot" />}
      {kind === "crease" && <path d="M2 30 L 58 10" className="mg-letter-light-crease" />}
      {kind === "through" && <path d={GROOVES[1]} transform="translate(60 0) scale(-1 1)" className="mg-letter-light-through" />}
      {kind === "groove" && <path d={round < 0 ? WARMUP_GROOVE : GROOVES[round]} className="mg-letter-light-groove" />}
    </svg>
  );
}

/** A line of writing on the letter: a grey stroke that runs like handwriting (no letters). */
const WRITING = [14, 22, 46, 62, 84].map((y, index) => ({ y, d: `M0 6 Q 10 ${index % 2 ? 2 : 10}, 20 6 T 40 6 T 60 6 T 80 6 T 100 6` }));

const letterFieldFor = (tuning: LetterTuning) => function LetterField(props: SearchFieldProps<LetterParams, LetterOutcome>) {
  const { params, frames, view } = props;
  const warmup = letterWarmup(params);
  const rounds: readonly (readonly LetterSpot[])[] = warmup ? [LETTER_WARMUP_SPOTS] : LETTER_ROUNDS;
  const targets: readonly number[] = warmup ? [LETTER_WARMUP_TARGET] : LETTER_TARGETS;
  const race = useSearchRace(props, { warmup, rounds, targets, words: WORDS });
  const patches = useRef(new Map<number, HTMLElement>());
  const lamp = useRef<HTMLSpanElement>(null);
  const pool = useRef<HTMLSpanElement>(null);
  const latestView = useRef(view);
  latestView.current = view;

  // The lamp swaying with the train, its light's pool across the letter, and the patches under it lit.
  useEffect(() => {
    let shown = "";
    return frames((ms) => {
      const now = latestView.current;
      const index = now.round;
      const t = searchFieldMs(now, ms);
      const x = letterLampX(t, tuning);
      if (lamp.current) lamp.current.style.left = `${x}%`;
      if (pool.current) pool.current.style.left = `${x}%`;
      const spots = rounds[Math.min(index, rounds.length - 1)];
      const lit = spots.map((spot, at) => (letterLit(spot.x, t, tuning) ? at : -1)).filter((at) => at >= 0).join(",");
      if (lit === shown) return;
      shown = lit;
      const on = new Set(lit ? lit.split(",").map(Number) : []);
      for (const [spot, element] of patches.current) element.toggleAttribute("data-lit", on.has(spot));
    });
  }, [frames, warmup]);

  // What has been read so far (by either): the rounds over.
  const read = warmup ? [] : view.done.map((_, index) => LETTER_PHRASES[index]).filter(Boolean);

  const scene = (roundIndex: number, leaving: boolean) => {
    const interactive = !leaving && roundIndex === race.round;
    return (
      <div key={`${roundIndex}-${leaving ? "out" : "in"}`} className="mg-letter-light-scene" {...race.sceneMarks(roundIndex, leaving)}>
        {rounds[roundIndex].map((spot, index) => race.spot({
          roundIndex, index, id: spot.id, labelJa: spot.labelJa, className: "mg-letter-light-spot mg-play-object",
          style: { left: `${spot.x}%`, top: `${spot.y}%` }, interactive,
          spotRef: interactive ? (element) => { if (element) patches.current.set(index, element); else patches.current.delete(index); } : undefined,
          children: <><Patch kind={spot.kind} round={warmup ? -1 : roundIndex} /><span className="mg-letter-light-ring" /></>,
        }))}
      </div>
    );
  };

  return (
    <div className="mg-letter-light" {...race.root}>
      <span className="mg-letter-light-cabin" />
      <span className="mg-letter-light-lamp" ref={lamp} />
      <span className="mg-letter-light-sheet">
        <svg viewBox="0 0 100 100" preserveAspectRatio="none" className="mg-letter-light-writing" aria-hidden="true" focusable="false">
          {WRITING.map((line) => <path key={line.y} d={line.d} transform={`translate(8 ${line.y}) scale(0.84 1)`} />)}
        </svg>
        <span className="mg-letter-light-stain" />
      </span>
      <span className="mg-letter-light-pool" ref={pool} />
      <div className="mg-letter-light-view">{race.scenes(scene)}</div>
      {read.length > 0 && (
        <ol className="mg-letter-light-read" aria-hidden="true">
          {read.map((phrase) => <li key={phrase}>「{phrase}」</li>)}
        </ol>
      )}
      <p className="sr-only" aria-live="polite">{read.length ? `読めた：${read.map((phrase) => `「${phrase}」`).join("、")}` : ""}</p>
    </div>
  );
};

/** The letter's play for a tuning: the two rounds, or the practice's look when the params say `warmup`. */
export function letterPlayFor(tuning: LetterTuning): ComponentType<MiniGamePlayProps<LetterParams, LetterOutcome>> {
  return searchPlayWithWarmup(searchRaceSkin({
    game: letterGameFor(tuning),
    rules: letterRulesFor(tuning),
    hintsJa: HINTS_JA,
    askJa: "いま探しているペンの跡がどれか、彼女に見つけてもらいます（その一つは、彼女が先に見つけたことになります）。",
    Field: letterFieldFor(tuning),
  }), WARMUP_HINT_JA, letterWarmup);
}
