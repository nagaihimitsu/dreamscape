import { useEffect, useRef, type ComponentType } from "react";
import type { MiniGamePlayProps } from "../contract";
import { searchPlayWithWarmup, type SearchFieldProps } from "../engines/search/EnginePlay";
import { searchFieldMs } from "../engines/search/engine";
import { searchRaceSkin, useSearchRace, type SearchRaceWords } from "../engines/search/RaceField";
import {
  FANOUS_ROUNDS, FANOUS_TARGETS, FANOUS_WALL, FANOUS_WALL_EXTRAS, FANOUS_WARMUP_SPOTS, FANOUS_WARMUP_TARGET, fanousGameFor, fanousRulesFor, fanousSwing,
  fanousWarmup, type FanousOutcome, type FanousParams, type FanousSpot, type FanousTuning, type FanousWindow,
} from "./rules";
import "./skin.css";

// The lantern stall's field (a search skin): a lane in Khan el-Khalili. The board wall at the top holds the pattern the
// heroine asks about, thrown by a lit lantern (a pale shape on the dim boards, with the other lanterns' patterns smaller
// and dimmer around it); the six lanterns hang below on two rails, their pierced windows showing the same shapes. The
// lanterns are buttons named by number (never which is the find); a wrong one gets a dashed ring and her word for what it
// is; a find gets a white ring, stars and the chime; one she finds first gets a dotted ring and her word. The seller sets
// the lanterns swinging in turn (rules.ts fanousSwing): the wall's pattern swings with the lantern that casts it. Before
// her own time runs out she says 「あ……もしかして」. The practice is four lanterns and one star on the wall; she says nothing.

/** Her word for a wrong lantern looked at: what its window is. */
function wrongJa(id: string, round: number): string {
  switch (id) {
    case "star6": return "それは六つ。壁のは八つ";
    case "star8": return "それは星。今は三日月";
    case "flower": return "それは花だよ";
    case "lattice": return "それは格子。星じゃないね";
    case "dots": return "丸い穴が並んでるだけ";
    case "crescent_l": return round === 1 ? "三日月でも、向きが逆" : "それは三日月だね";
    default: return "";
  }
}

/** What she says as a round comes, as she finds it, when the player found it first, and for each wrong one. */
const WORDS: SearchRaceWords = {
  roundCallJa: ["あの星、どのランタン？", "次の三日月は、向きも！"],
  herFindJa: "これだ！",
  yourFindJa: ["わ、目がいい", "また先に……！"],
  wrongJa,
};

const HINTS_JA = ["壁に映った星と同じ窓のランタンを探して押す", "壁の三日月と、向きまで同じ窓のランタンを探して押す"] as const;
const WARMUP_HINT_JA = "壁の星と同じ窓のランタンを探して押す";

/** The points of a star with `n` points around (25, 32). */
function starPoints(n: number, outer: number, inner: number): string {
  return Array.from({ length: n * 2 }, (_, index) => {
    const radius = index % 2 === 0 ? outer : inner;
    const turn = (Math.PI * index) / n - Math.PI / 2;
    return `${(25 + radius * Math.cos(turn)).toFixed(2)},${(32 + radius * Math.sin(turn)).toFixed(2)}`;
  }).join(" ");
}

/** A window's pattern around (25, 32), about 24 across: the lantern's pierced holes and the wall's thrown light are the same shape. */
function Pattern({ kind }: { kind: FanousWindow }) {
  switch (kind) {
    case "star8": return <polygon points={starPoints(8, 12, 6)} />;
    case "star6": return <polygon points={starPoints(6, 12, 6.5)} />;
    case "crescent_r": return <path d="M30.5 23.126 A 11 11 0 1 0 30.5 40.874 A 9 9 0 1 1 30.5 23.126 Z" />;
    case "crescent_l": return <path transform="translate(50 0) scale(-1 1)" d="M30.5 23.126 A 11 11 0 1 0 30.5 40.874 A 9 9 0 1 1 30.5 23.126 Z" />;
    case "flower": return <>{[0, 60, 120, 180, 240, 300].map((turn) => <circle key={turn} cx={25 + 6.5 * Math.cos((turn * Math.PI) / 180)} cy={32 + 6.5 * Math.sin((turn * Math.PI) / 180)} r={4.2} />)}<circle cx={25} cy={32} r={3} /></>;
    case "lattice": return <>{[-8, 0, 8].flatMap((dy) => [-8, 0, 8].map((dx) => <rect key={`${dx}-${dy}`} x={25 + dx - 3.2} y={32 + dy - 3.2} width={6.4} height={6.4} transform={`rotate(45 ${25 + dx} ${32 + dy})`} />))}</>;
    case "dots": return <>{[[25, 32], [17, 26], [33, 26], [17, 38], [33, 38]].map(([x, y]) => <circle key={`${x}-${y}`} cx={x} cy={y} r={3.2} />)}</>;
  }
}

/** One lantern: its chain and cap, its dark metal body with the window pierced (pale light through the holes), its foot. */
function Lantern({ kind }: { kind: FanousWindow }) {
  return (
    <svg viewBox="0 0 50 64" className="mg-fanous-glow-figure" aria-hidden="true" focusable="false">
      <path d="M25 0 V 9" className="mg-fanous-glow-chain" />
      <path d="M16 15 L 25 8 L 34 15 Z" className="mg-fanous-glow-metal" />
      <path d="M13 16 H 37 Q 44 32 37 50 H 13 Q 6 32 13 16 Z" className="mg-fanous-glow-body" />
      <g className="mg-fanous-glow-hole"><Pattern kind={kind} /></g>
      <path d="M18 50 H 32 L 29 58 H 21 Z" className="mg-fanous-glow-metal" />
    </svg>
  );
}

/** A pattern on the wall: the light thrown through a window, bigger and softer than the window. */
function WallPattern({ kind }: { kind: FanousWindow }) {
  return <svg viewBox="0 0 50 64" className="mg-fanous-glow-thrown" aria-hidden="true" focusable="false"><g><Pattern kind={kind} /></g></svg>;
}

const fanousFieldFor = (tuning: FanousTuning) => function FanousField(props: SearchFieldProps<FanousParams, FanousOutcome>) {
  const { params, frames, art } = props;
  const warmup = fanousWarmup(params);
  const rounds: readonly (readonly FanousSpot[])[] = warmup ? [FANOUS_WARMUP_SPOTS] : FANOUS_ROUNDS;
  const targets: readonly number[] = warmup ? [FANOUS_WARMUP_TARGET] : FANOUS_TARGETS;
  const wall: readonly FanousWindow[] = warmup ? ["star8"] : FANOUS_WALL;
  const race = useSearchRace(props, { warmup, rounds, targets, words: WORDS });
  const lanterns = useRef(new Map<number, HTMLElement>());
  const thrown = useRef<HTMLElement>(null);
  const latestView = useRef(props.view);
  latestView.current = props.view;

  // The lanterns swinging in turn, and the wall's pattern with the find's.
  useEffect(() => {
    if (warmup) return undefined;
    let swinging: string | null = null;
    return frames((ms) => {
      const shown = latestView.current;
      const index = shown.round;
      const next = shown.done[index] ? null : fanousSwing(index, searchFieldMs(shown, ms), tuning);
      const key = next === null ? null : `${index}:${next}`;
      if (key === swinging) return;
      swinging = key;
      for (const [spot, element] of lanterns.current) element.toggleAttribute("data-swing", spot === next);
      thrown.current?.toggleAttribute("data-swing", next !== null && next === FANOUS_TARGETS[index]);
    });
  }, [frames, warmup]);

  const scene = (roundIndex: number, leaving: boolean) => {
    const interactive = !leaving && roundIndex === race.round;
    const extras = warmup ? [] : FANOUS_WALL_EXTRAS[roundIndex];
    return (
      <div key={`${roundIndex}-${leaving ? "out" : "in"}`} className="mg-fanous-glow-scene" {...race.sceneMarks(roundIndex, leaving)}>
        <span className="mg-fanous-glow-wall">
          <span className="mg-fanous-glow-glow" />
          {extras.map((kind, index) => <span key={kind} className={`mg-fanous-glow-extra mg-fanous-glow-extra-${index}`}><WallPattern kind={kind} /></span>)}
          <span className="mg-fanous-glow-main" ref={interactive ? thrown : undefined}><WallPattern kind={wall[roundIndex]} /></span>
        </span>
        <span className="mg-fanous-glow-rail mg-fanous-glow-rail-0" />
        <span className="mg-fanous-glow-rail mg-fanous-glow-rail-1" />
        {rounds[roundIndex].map((spot, index) => race.spot({
          roundIndex, index, id: spot.id, labelJa: spot.labelJa, className: "mg-fanous-glow-spot mg-play-object",
          style: { left: `${spot.x}%`, top: `${spot.y}%` }, interactive,
          spotRef: interactive ? (element) => { if (element) lanterns.current.set(index, element); else lanterns.current.delete(index); } : undefined,
          children: <><Lantern kind={spot.id} /><span className="mg-fanous-glow-ring" /></>,
        }))}
      </div>
    );
  };

  return (
    <div className="mg-fanous-glow" {...race.root}>
      {art.alley ? <img className="mg-fanous-glow-backdrop mg-photo" src={art.alley} alt="" /> : <span className="mg-fanous-glow-lane" />}
      <div className="mg-fanous-glow-view">{race.scenes(scene)}</div>
    </div>
  );
};

/** The lanterns' play for a tuning: the two rounds, or the practice's look when the params say `warmup`. */
export function fanousPlayFor(tuning: FanousTuning): ComponentType<MiniGamePlayProps<FanousParams, FanousOutcome>> {
  return searchPlayWithWarmup(searchRaceSkin({
    game: fanousGameFor(tuning),
    rules: fanousRulesFor(tuning),
    hintsJa: HINTS_JA,
    askJa: "いま探しているランタンがどれか、彼女に見つけてもらいます（その一つは、彼女が先に見つけたことになります）。",
    Field: fanousFieldFor(tuning),
  }), WARMUP_HINT_JA, fanousWarmup);
}
