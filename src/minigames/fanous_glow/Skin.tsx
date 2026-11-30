import { useEffect, useRef, useState, type ComponentType, type CSSProperties } from "react";
import { SE_VOLUME } from "../../audio/se-rules";
import type { MiniGamePlayProps } from "../contract";
import { searchPlay, type SearchFieldProps, type SearchSkin } from "../engines/search/EnginePlay";
import { searchFieldMs } from "../engines/search/engine";
import { useMiniGameKit } from "../host/kit";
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

/** How long the round just over stays on show, fading, with its find's ring (ms). */
const RECENT_MS = 700;
/** Her warning this long before her own time runs out. */
const WARN_BEFORE_MS = 1500;
/** The find's stop between rounds. */
const FIND_STOP_MS = 80;

const ROUND_CALL_JA = ["あの星、どのランタン？", "次の三日月は、向きも！"] as const;
const WARN_JA = "あ……もしかして";
const HER_FIND_JA = "これだ！";
const YOUR_FIND_JA = ["わ、目がいい", "また先に……！"] as const;

/** Her word for a wrong lantern looked at: what its window is. */
function wrongJa(id: FanousWindow, round: number): string {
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

const HINTS_JA = ["壁に映った星と同じ窓のランタンを探して押す", "壁の三日月と、向きまで同じ窓のランタンを探して押す"] as const;
const WARMUP_HINT_JA = "壁の星と同じ窓のランタンを探して押す";

const SOUNDS = { found: "clue_new", look: "ui_tap" } as const;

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

type Ring = "wrong" | "found" | "pointed" | null;
interface Recent { round: number; found: boolean; at: number }

const fanousFieldFor = (tuning: FanousTuning) => function FanousField({ params, setup, view, live, search, active, frames, still, art, sound, vibrate }: SearchFieldProps<FanousParams, FanousOutcome>) {
  const warmup = fanousWarmup(params);
  const rounds: readonly (readonly FanousSpot[])[] = warmup ? [FANOUS_WARMUP_SPOTS] : FANOUS_ROUNDS;
  const targets: readonly number[] = warmup ? [FANOUS_WARMUP_TARGET] : FANOUS_TARGETS;
  const wall: readonly FanousWindow[] = warmup ? ["star8"] : FANOUS_WALL;
  const round = Math.min(view.round, rounds.length - 1);
  const ending = view.ending;
  const kit = useMiniGameKit();
  const kitRef = useRef(kit);
  kitRef.current = kit;
  const play = useRef({ sound, vibrate });
  play.current = { sound, vibrate };
  const fieldRef = useRef<HTMLDivElement>(null);
  const lanterns = useRef(new Map<number, HTMLElement>());
  const thrown = useRef<HTMLElement>(null);
  const latestView = useRef(view);
  latestView.current = view;
  const [recent, setRecent] = useState<Recent | null>(null);

  // Her words as a round comes and before her own time runs out; the lanterns swinging in turn, and the wall's pattern with the find's.
  useEffect(() => {
    let called = -1;
    let warned = -1;
    let swinging: string | null = null;
    return frames((ms) => {
      const shown = latestView.current;
      if (warmup) return;
      const t = searchFieldMs(shown, ms);
      const index = shown.round;
      if (!shown.ending) {
        if (called !== index && t >= 150) {
          called = index;
          kitRef.current.react("tease", ROUND_CALL_JA[index]);
        }
        const limit = setup.rounds[index]?.limitMs;
        if (limit !== undefined && warned !== index && t >= limit - WARN_BEFORE_MS) {
          warned = index;
          kitRef.current.react("surprise", WARN_JA);
        }
      }
      const next = shown.done[index] ? null : fanousSwing(index, t, tuning);
      const key = next === null ? null : `${index}:${next}`;
      if (key === swinging) return;
      swinging = key;
      for (const [spot, element] of lanterns.current) element.toggleAttribute("data-swing", spot === next);
      thrown.current?.toggleAttribute("data-swing", next !== null && next === FANOUS_TARGETS[index]);
    });
  }, [frames, setup, warmup]);

  // A look: a soft tap and her word for what it is; a find, the chime, a ring and stars; her find, a tap and her word.
  const roundsOver = useRef(0);
  useEffect(() => {
    const last = view.last;
    const over = view.done.length > roundsOver.current;
    roundsOver.current = view.done.length;
    if (!last) return;
    const index = view.done.length - 1;
    if (over && !view.done[index].found) {
      play.current.sound(SOUNDS.look, { volume: SE_VOLUME.normal });
      if (!warmup) kitRef.current.react("cheer", HER_FIND_JA, { over: true });
      return;
    }
    if (!("spot" in last.action)) return;
    if (over) {
      play.current.sound(SOUNDS.found);
      play.current.vibrate("clue");
      if (!warmup) kitRef.current.react("surprise", YOUR_FIND_JA[Math.min(index, YOUR_FIND_JA.length - 1)]);
      return;
    }
    play.current.sound(SOUNDS.look);
    const spot = rounds[round]?.[last.action.spot];
    if (!warmup && spot) kitRef.current.react("tease", wrongJa(spot.id, round));
  }, [view.last]); // each action once

  // A round over: its find (or her pointing) shown a moment, fading out over the next round.
  useEffect(() => {
    const count = view.done.length;
    if (!count || !view.last) return undefined;
    const at = view.last.at;
    setRecent({ round: count - 1, found: view.done[count - 1].found, at });
    const field = fieldRef.current;
    const page = field?.ownerDocument;
    if (count < setup.rounds.length && field && page && (!page.activeElement || page.activeElement === page.body))
      field.querySelector<HTMLElement>("[data-first]")?.focus({ preventScroll: true });
    return frames((ms) => { if (ms - at >= RECENT_MS) setRecent((current) => (current?.at === at ? null : current)); });
  }, [view.done.length]); // each round over once

  // The find's juice, once its ring is drawn.
  useEffect(() => {
    if (!recent?.found) return;
    const found = fieldRef.current?.querySelector<HTMLElement>(`[data-scene="${recent.round}"] [data-target]`) ?? null;
    kitRef.current.juice.burst(found, "ring");
    if (recent.round < setup.rounds.length - 1) {
      kitRef.current.juice.hitStop(FIND_STOP_MS, found);
      kitRef.current.juice.burst(found, "star", 0.8);
    }
  }, [recent?.at]);

  const ringOf = (roundIndex: number, index: number): Ring => {
    if (roundIndex === round && !view.done[roundIndex] && index !== targets[roundIndex] && view.searched.includes(index)) return "wrong";
    const over = view.done[roundIndex];
    if (over && index === targets[roundIndex]) return over.found ? "found" : "pointed";
    return null;
  };

  const scene = (roundIndex: number, leaving: boolean) => {
    const interactive = !leaving && roundIndex === round;
    const extras = warmup ? [] : FANOUS_WALL_EXTRAS[roundIndex];
    return (
      <div key={`${roundIndex}-${leaving ? "out" : "in"}`} className="mg-fanous-glow-scene" data-scene={roundIndex} data-leaving={leaving || undefined}
        data-entering={!leaving && roundIndex > 0 && recent?.round === roundIndex - 1 ? true : undefined} aria-hidden={leaving || undefined}>
        <span className="mg-fanous-glow-wall">
          <span className="mg-fanous-glow-glow" />
          {extras.map((kind, index) => <span key={kind} className={`mg-fanous-glow-extra mg-fanous-glow-extra-${index}`}><WallPattern kind={kind} /></span>)}
          <span className="mg-fanous-glow-main" ref={interactive ? thrown : undefined}><WallPattern kind={wall[roundIndex]} /></span>
        </span>
        <span className="mg-fanous-glow-rail mg-fanous-glow-rail-0" />
        <span className="mg-fanous-glow-rail mg-fanous-glow-rail-1" />
        {rounds[roundIndex].map((spot, index) => {
          const ring = ringOf(roundIndex, index);
          const style = { left: `${spot.x}%`, top: `${spot.y}%` } as CSSProperties;
          const marks = { "data-ring": ring ?? undefined, "data-target": index === targets[roundIndex] || undefined, "data-spot": spot.id };
          const ref = interactive ? (element: HTMLElement | null) => { if (element) lanterns.current.set(index, element); else lanterns.current.delete(index); } : undefined;
          const drawing = <><Lantern kind={spot.id} /><span className="mg-fanous-glow-ring" /></>;
          if (!interactive) return <span key={spot.id} className="mg-fanous-glow-spot mg-play-object" style={style} {...marks}>{drawing}</span>;
          const searched = ring === "wrong";
          return (
            <button key={spot.id} type="button" ref={ref} className="mg-fanous-glow-spot mg-play-object" style={style} {...marks}
              data-testid={`minigame-spot-${index}`} data-first={index === 0 || undefined}
              aria-disabled={!live || searched || undefined} aria-label={`${spot.labelJa}${searched ? "：違った" : ""}`}
              onClick={(event) => {
                if (live && !searched) search(index);
                else if (live) kit.juice.denied(event.currentTarget);
              }}>
              {drawing}
            </button>
          );
        })}
      </div>
    );
  };

  const leavingRound = !still && recent && recent.round < round && !ending ? recent.round : null;
  return (
    <div className="mg-fanous-glow" ref={fieldRef} data-round={round + 1} data-still={still || undefined} onPointerDown={() => active()}>
      {art.alley ? <img className="mg-fanous-glow-backdrop mg-photo" src={art.alley} alt="" /> : <span className="mg-fanous-glow-lane" />}
      <div className="mg-fanous-glow-view">
        {leavingRound !== null && scene(leavingRound, true)}
        {scene(round, false)}
      </div>
    </div>
  );
};

/** The top band: which of the two rounds. */
const status = (view: { round: number; total: number }) => `${Math.min(view.round + 1, view.total)}/${view.total}`;

/** The lanterns as a search skin for a tuning (Debug's room retunes it): its game, rules, words and field. */
export const fanousSkinFor = (tuning: FanousTuning): SearchSkin<FanousParams, FanousOutcome> => ({
  game: fanousGameFor(tuning),
  rules: fanousRulesFor(tuning),
  hintJa: (view) => HINTS_JA[Math.min(view.round, HINTS_JA.length - 1)],
  buttons: [{ id: "ask", labelJa: "どこ？", hintJa: "いま探しているランタンがどれか、彼女に見つけてもらいます（その一つは、彼女が先に見つけたことになります）。", tone: "secondary" }],
  autoJa: "おまかせで探しています",
  endDelayMs: (_, still) => (still ? 700 : 1300),
  statusJa: (view) => status(view),
  Field: fanousFieldFor(tuning),
});

/** The practice's look as a search skin: the same game and field (they read `warmup`), its own hint, a shorter hold. */
export const fanousWarmupSkinFor = (tuning: FanousTuning, skin = fanousSkinFor(tuning)): SearchSkin<FanousParams, FanousOutcome> => ({
  ...skin,
  hintJa: WARMUP_HINT_JA,
  endDelayMs: (_, still) => (still ? 500 : 800),
});

/** The lanterns' play for a tuning: the two rounds, or the practice's look when the params say `warmup`. */
export function fanousPlayFor(tuning: FanousTuning): ComponentType<MiniGamePlayProps<FanousParams, FanousOutcome>> {
  const skin = fanousSkinFor(tuning);
  const Look = searchPlay(skin);
  const Warmup = searchPlay(fanousWarmupSkinFor(tuning, skin));
  return function FanousPlay(props: MiniGamePlayProps<FanousParams, FanousOutcome>) {
    return fanousWarmup(props.params) ? <Warmup {...props} /> : <Look {...props} />;
  };
}
