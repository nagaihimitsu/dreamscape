import { useEffect, useRef, useState, type ComponentType, type CSSProperties, type ReactNode } from "react";
import { SE_VOLUME } from "../../audio/se-rules";
import type { MiniGamePlayProps } from "../contract";
import { searchPlay, type SearchFieldProps, type SearchSkin } from "../engines/search/EnginePlay";
import { searchFieldMs } from "../engines/search/engine";
import { useMiniGameKit } from "../host/kit";
import {
  TOWER_DRIFTERS, TOWER_ROUNDS, TOWER_TARGETS, TOWER_WARMUP_SPOTS, TOWER_WARMUP_TARGET, towerBlinkOn, towerGameFor, towerHaze, towerRulesFor,
  towerWarmup, type TowerOutcome, type TowerParams, type TowerSpot, type TowerTuning,
} from "./rules";
import "./skin.css";

// The tower's field (a search skin): looking down from the Cairo Tower's deck at night. The ground is black with the city's
// lights in dots; each round another stretch of it comes under the deck (the river, the hill, the bridges). The things are
// buttons with numbers for names (never which is the find); a wrong one gets a dashed ring and her word for what it is; a
// find gets a white ring, stars and the chime; one she finds first gets a dotted ring and her 「見つけた！」. Before her own
// time runs out she says 「あ……もしかして」. Round 1: boats on the river, some drifting along (with a wake behind), some
// blinking (the lamp goes on and off); the find does both. Round 2: lit buildings on the hill under a haze that comes and goes
// (a pale veil over them: the shapes are plain in its clear stretches); the find is the mosque with two minarets. Round 3:
// lines of lights across and along the river: cars' streaks stream along one bridge and a road (long dashes in two
// lanes), a train stands lit on another (square windows), a third has lamps and no cars; the find is the road bridge across
// the river with cars on it. The practice (`warmup`) is four boats on the river, the one blinking to find; she says nothing.

/** How long the round just over stays on show, drifting away, with its find's ring (ms). */
const RECENT_MS = 700;
/** Her warning this long before her own time runs out. */
const WARN_BEFORE_MS = 1500;
/** The find's stop between rounds (the last round's find ends the game: the host's finish comes over it). */
const FIND_STOP_MS = 80;

/** What she says as a round comes, as she is about to find it, and as she does. */
const ROUND_CALL_JA = ["動いて、ちかちかするの！", "丘の上の、塔が二本のやつ！", "川をまたぐ、車が流れる橋！"] as const;
const WARN_JA = "あ……もしかして";
const HER_FIND_JA = "見つけた！";
/** What she says when the player found it first. */
const YOUR_FIND_JA = ["うそ、早い！", "また先に……！", "夜でも目がいいの？"] as const;
/** Her word for each wrong one looked at: what it is. */
const WRONG_JA: Readonly<Record<string, string>> = {
  moored: "それは止まってる船。ちかちかもしない", ferry: "動いてるけど、ちかちかしてない", buoy: "ちかちかしてるけど、動かないね", felucca: "それは帆の船。ちかちかしない",
  block: "それは新しいビル。塔がない", minaret_one: "塔は一本だけだよ", dome: "丸い屋根だけ。塔がないね", hotel: "窓の灯りが並んでるだけ",
  riverside: "川ぞいの道。またいでない", rail: "電車みたい。止まってる", lamps: "灯りだけ並んでる。車がいない", flyover: "川までいかない道だよ",
};

const HINTS_JA = ["動きながら、ちかちか光る灯りを探して押す", "丘の上の、塔が二本ある明かりを探して押す", "川をまたいで、車が流れる橋を探して押す"] as const;
const WARMUP_HINT_JA = "ちかちかする灯りを探して押す";

const SOUNDS = { found: "clue_new", look: "ui_tap" } as const;

/** Points of light from a fixed seed (the same city every time): `count` dots in a box of the field (percent). */
function dots(seed: number, count: number, x0: number, x1: number, y0: number, y1: number): { x: number; y: number; s: number }[] {
  let state = seed;
  const next = () => { state = (state * 1103515245 + 12345) % 2147483648; return state / 2147483648; };
  return Array.from({ length: count }, () => ({ x: x0 + next() * (x1 - x0), y: y0 + next() * (y1 - y0), s: 0.5 + next() * 1.1 }));
}

/** The ground under each round: the city's lights, the river's black band (rounds 1 and 3), the hill (round 2). */
function Ground({ kind }: { kind: "river" | "hill" | "bridges" }) {
  const banks = kind === "hill" ? [] : [...dots(11, 70, 0, 34, 0, 100), ...dots(23, 70, 66, 100, 0, 100)];
  const hillDots = kind === "hill" ? [...dots(31, 90, 0, 100, 4, 96)] : [];
  return (
    <svg className="mg-tower-lights-land" viewBox="0 0 100 100" preserveAspectRatio="none" aria-hidden="true" focusable="false">
      <rect width="100" height="100" className="mg-tower-lights-night" />
      {kind !== "hill" && <path d="M34 0 Q 31 50, 36 100 H 64 Q 69 50, 66 0 Z" className="mg-tower-lights-river" />}
      {kind === "hill" && <path d="M0 100 V 52 Q 24 38, 50 30 Q 78 24, 100 40 V 100 Z" className="mg-tower-lights-hill" />}
      {kind === "river" && <path d="M40 10 Q 46 30, 40 50 M56 30 Q 52 62, 58 90" className="mg-tower-lights-glint" />}
      {[...banks, ...hillDots].map((dot, index) => <rect key={index} x={dot.x} y={dot.y} width={dot.s * 0.55} height={dot.s * 0.4} className="mg-tower-lights-city" />)}
    </svg>
  );
}

/** A boat's wake: two thin lines trailing behind it (to the left: it drifts to the right). */
const Wake = () => <path d="M10 41 Q 2 41, -6 46 M10 44 Q 4 45, -4 50" className="mg-tower-lights-wake" />;

/** One thing below, drawn from above at a slant: a boat on the river, a lit building on the hill, a line of lights over water. */
function Figure({ id }: { id: string }) {
  const svg = (children: ReactNode) => <svg viewBox="0 0 60 60" className="mg-tower-lights-figure" aria-hidden="true" focusable="false">{children}</svg>;
  const lamp = (cx: number, cy: number, blinking: boolean) => (
    <g {...(blinking ? { "data-blink": "" } : {})} className="mg-tower-lights-lamp">
      <circle cx={cx} cy={cy} r={11} className="mg-tower-lights-halo" />
      <circle cx={cx} cy={cy} r={3.6} className="mg-tower-lights-bulb" />
    </g>
  );
  switch (id) {
    case "moored": return svg(<>
      <path d="M6 44 H 54 L 50 50 H 10 Z" className="mg-tower-lights-hull" />
      <rect x={10} y={24} width={40} height={20} rx={2} className="mg-tower-lights-cabin" />
      {[14, 22, 30, 38].map((x) => <rect key={x} x={x} y={30} width={5} height={7} className="mg-tower-lights-window" />)}
      <path d="M10 24 H 50" className="mg-tower-lights-rail" />
    </>);
    case "ferry": return svg(<>
      <Wake />
      <path d="M12 44 H 50 L 46 50 H 16 Z" className="mg-tower-lights-hull" />
      <rect x={18} y={30} width={26} height={14} rx={2} className="mg-tower-lights-cabin" />
      {[21, 28, 35].map((x) => <rect key={x} x={x} y={34} width={4.4} height={6} className="mg-tower-lights-window" />)}
    </>);
    case "felucca": return svg(<>
      <Wake />
      <path d="M14 46 H 46 L 42 51 H 18 Z" className="mg-tower-lights-hull" />
      <path d="M30 44 V 12 L 46 44 Z" className="mg-tower-lights-sail" />
      <circle cx={21} cy={43} r={2.4} className="mg-tower-lights-bulb" />
    </>);
    case "buoy": return svg(<>
      <path d="M30 52 V 30" className="mg-tower-lights-pole" />
      <ellipse cx={30} cy={50} rx={10} ry={3.5} className="mg-tower-lights-hull" />
      {lamp(30, 27, true)}
    </>);
    case "launch": return svg(<>
      <Wake />
      <path d="M16 42 H 44 L 40 48 H 20 Z" className="mg-tower-lights-hull" />
      <rect x={24} y={34} width={12} height={8} rx={1.5} className="mg-tower-lights-cabin" />
      {lamp(30, 30, true)}
    </>);
    case "block": return svg(<>
      <rect x={16} y={6} width={28} height={50} className="mg-tower-lights-tower" />
      {[0, 1, 2, 3, 4, 5].flatMap((row) => [0, 1, 2].map((col) => <rect key={`${row}-${col}`} x={20 + col * 8} y={10 + row * 7.5} width={4.4} height={4.4} className="mg-tower-lights-window" />))}
    </>);
    case "minaret_one": return svg(<>
      <path d="M8 52 V 38 Q 8 24, 24 24 Q 40 24, 40 38 V 52 Z" className="mg-tower-lights-lit" />
      <path d="M46 52 V 18 L 49 8 L 52 18 V 52 Z" className="mg-tower-lights-lit" />
      <path d="M45 28 H 53" className="mg-tower-lights-detail" />
      <path d="M17 52 V 42 Q 24 36, 31 42 V 52" className="mg-tower-lights-detail" />
    </>);
    case "minaret_two": return svg(<>
      <path d="M16 52 V 38 Q 16 22, 30 22 Q 44 22, 44 38 V 52 Z" className="mg-tower-lights-lit" />
      <path d="M5 52 V 20 L 8 8 L 11 20 V 52 Z" className="mg-tower-lights-lit" />
      <path d="M49 52 V 20 L 52 8 L 55 20 V 52 Z" className="mg-tower-lights-lit" />
      <path d="M4 28 H 12 M48 28 H 56" className="mg-tower-lights-detail" />
      <path d="M24 52 V 42 Q 30 36, 36 42 V 52" className="mg-tower-lights-detail" />
    </>);
    case "dome": return svg(<>
      <path d="M6 52 V 42 Q 6 18, 30 18 Q 54 18, 54 42 V 52 Z" className="mg-tower-lights-lit" />
      {[14, 24, 34, 44].map((x) => <path key={x} d={`M${x} 52 V 44 Q ${x + 2.5} 39, ${x + 5} 44 V 52`} className="mg-tower-lights-detail" />)}
    </>);
    case "hotel": return svg(<>
      <rect x={4} y={22} width={52} height={32} className="mg-tower-lights-tower" />
      {[0, 1, 2].flatMap((row) => [0, 1, 2, 3, 4, 5].map((col) => <rect key={`${row}-${col}`} x={8 + col * 8} y={26 + row * 9} width={4.4} height={4.4} className="mg-tower-lights-window" />))}
      <circle cx={30} cy={15} r={3} className="mg-tower-lights-bulb" />
    </>);
    // The lines of lights (round 3) are long: drawn in their own box (preserveAspectRatio none, strokes not scaled).
    case "bridge": return <Line><path d="M0 50 H 100" className="mg-tower-lights-deck" /><path d="M0 36 H 100" className="mg-tower-lights-cars mg-tower-lights-flow-a" /><path d="M0 64 H 100" className="mg-tower-lights-cars-dim mg-tower-lights-flow-b" /></Line>;
    case "riverside": return <Line><path d="M50 0 V 100" className="mg-tower-lights-deck" /><path d="M38 0 V 100" className="mg-tower-lights-cars mg-tower-lights-flow-a" /><path d="M62 0 V 100" className="mg-tower-lights-cars-dim mg-tower-lights-flow-b" /></Line>;
    case "flyover": return <Line><path d="M36 100 C 36 60, 66 50, 66 0" className="mg-tower-lights-deck" /><path d="M24 100 C 24 60, 54 50, 54 0" className="mg-tower-lights-cars mg-tower-lights-flow-a" /><path d="M48 100 C 48 60, 78 50, 78 0" className="mg-tower-lights-cars-dim mg-tower-lights-flow-b" /></Line>;
    case "rail": return <Line><path d="M0 50 H 100" className="mg-tower-lights-deck" /><path d="M2 50 H 98" className="mg-tower-lights-train" /></Line>;
    case "lamps": return <Line><path d="M0 62 H 100" className="mg-tower-lights-deck" /><path d="M0 42 H 100" className="mg-tower-lights-lamplight" /></Line>;
    default: return svg(null);
  }
}

/** A line of lights over water: its own box, stretched to the thing's size, its strokes not scaled with it. */
function Line({ children }: { children: ReactNode }) {
  return <svg viewBox="0 0 100 100" preserveAspectRatio="none" className="mg-tower-lights-figure mg-tower-lights-line" aria-hidden="true" focusable="false">{children}</svg>;
}

type Ring = "wrong" | "found" | "pointed" | null;
interface Recent { round: number; found: boolean; at: number }

const towerFieldFor = (tuning: TowerTuning) => function TowerField({ params, setup, view, live, search, active, frames, still, sound, vibrate }: SearchFieldProps<TowerParams, TowerOutcome>) {
  const warmup = towerWarmup(params);
  const rounds: readonly (readonly TowerSpot[])[] = warmup ? [TOWER_WARMUP_SPOTS] : TOWER_ROUNDS;
  const targets: readonly number[] = warmup ? [TOWER_WARMUP_TARGET] : TOWER_TARGETS;
  const round = Math.min(view.round, rounds.length - 1);
  const ending = view.ending;
  const kit = useMiniGameKit();
  const kitRef = useRef(kit);
  kitRef.current = kit;
  const play = useRef({ sound, vibrate });
  play.current = { sound, vibrate };
  const fieldRef = useRef<HTMLDivElement>(null);
  const haze = useRef<HTMLSpanElement>(null);
  const latestView = useRef(view);
  latestView.current = view;
  const [recent, setRecent] = useState<Recent | null>(null);

  // Her words as a round comes and before her own time runs out; the blinking lights on and off; round 2's haze coming and going.
  useEffect(() => {
    let called = -1;
    let warned = -1;
    let blinking: boolean | null = null;
    return frames((ms) => {
      const shown = latestView.current;
      const t = searchFieldMs(shown, ms);
      const index = shown.round;
      const on = towerBlinkOn(t, tuning);
      if (on !== blinking) {
        blinking = on;
        for (const lamp of fieldRef.current?.querySelectorAll("[data-blink]") ?? []) lamp.toggleAttribute("data-on", on);
      }
      if (!warmup && !shown.ending) {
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
      if (haze.current) haze.current.style.opacity = `${index === 1 && !shown.done[1] ? towerHaze(t, tuning) : 0}`;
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
    if (!warmup && spot && WRONG_JA[spot.id]) kitRef.current.react("tease", WRONG_JA[spot.id]);
  }, [view.last]); // each action once

  // A round over: its find (or her pointing) shown a moment, drifting away as the next comes.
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

  // The find's juice, once its ring is drawn: the ring and stars from it (a short stop between rounds).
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
    const ground = warmup ? "river" : roundIndex === 1 ? "hill" : roundIndex === 2 ? "bridges" : "river";
    return (
      <div key={`${roundIndex}-${leaving ? "out" : "in"}`} className="mg-tower-lights-scene" data-scene={roundIndex} data-leaving={leaving || undefined}
        data-entering={!leaving && roundIndex > 0 && recent?.round === roundIndex - 1 ? true : undefined} aria-hidden={leaving || undefined}>
        <Ground kind={ground} />
        {rounds[roundIndex].map((spot, index) => {
          const ring = ringOf(roundIndex, index);
          const wide = spot.w !== undefined && spot.h !== undefined;
          const style = {
            left: `${spot.x}%`, top: `${spot.y}%`,
            ...(wide ? { width: `max(44px, ${spot.w}cqw)`, height: `max(44px, ${spot.h}cqw)`, aspectRatio: "auto" } : {}),
          } as CSSProperties;
          const marks = {
            "data-ring": ring ?? undefined, "data-target": index === targets[roundIndex] || undefined, "data-spot": spot.id,
            "data-drift": !warmup && roundIndex === 0 && TOWER_DRIFTERS.includes(spot.id) ? true : undefined,
            "data-line": wide || undefined,
          };
          const drawing = <><Figure id={spot.id} /><span className="mg-tower-lights-ring" /></>;
          if (!interactive) return <span key={spot.id} className="mg-tower-lights-spot mg-play-object" style={style} {...marks}>{drawing}</span>;
          const searched = ring === "wrong";
          return (
            <button key={spot.id} type="button" className="mg-tower-lights-spot mg-play-object" style={style} {...marks}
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
        {!warmup && roundIndex === 1 && <span className="mg-tower-lights-haze" ref={interactive ? haze : undefined} />}
      </div>
    );
  };

  const leavingRound = !still && recent && recent.round < round && !ending ? recent.round : null;
  const clocks = { "--tower-lights-drift": `${tuning.driftMs}ms`, "--tower-lights-flow": `${tuning.flowMs}ms` } as CSSProperties;
  return (
    <div className="mg-tower-lights" ref={fieldRef} style={clocks} data-round={round + 1} data-still={still || undefined} onPointerDown={() => active()}>
      <div className="mg-tower-lights-view">
        {leavingRound !== null && scene(leavingRound, true)}
        {scene(round, false)}
      </div>
    </div>
  );
};

/** The top band: which of the three rounds. */
const status = (view: { round: number; total: number }) => `${Math.min(view.round + 1, view.total)}/${view.total}`;

/** The night view as a search skin for a tuning (Debug's room retunes it): its game, rules, words and field. */
export const towerSkinFor = (tuning: TowerTuning): SearchSkin<TowerParams, TowerOutcome> => ({
  game: towerGameFor(tuning),
  rules: towerRulesFor(tuning),
  hintJa: (view) => HINTS_JA[Math.min(view.round, HINTS_JA.length - 1)],
  buttons: [{ id: "ask", labelJa: "どこ？", hintJa: "いま探している灯りがどこか、彼女に見つけてもらいます（その一つは、彼女が先に見つけたことになります）。", tone: "secondary" }],
  autoJa: "おまかせで探しています",
  endDelayMs: (_, still) => (still ? 700 : 1300),
  statusJa: (view) => status(view),
  Field: towerFieldFor(tuning),
});

/** The practice's look as a search skin: the same game and field (they read `warmup`), its own hint, a shorter hold. */
export const towerWarmupSkinFor = (tuning: TowerTuning, skin = towerSkinFor(tuning)): SearchSkin<TowerParams, TowerOutcome> => ({
  ...skin,
  hintJa: WARMUP_HINT_JA,
  endDelayMs: (_, still) => (still ? 500 : 800),
});

/** The tower's play for a tuning: the three rounds, or the practice's look when the params say `warmup`. */
export function towerPlayFor(tuning: TowerTuning): ComponentType<MiniGamePlayProps<TowerParams, TowerOutcome>> {
  const skin = towerSkinFor(tuning);
  const Look = searchPlay(skin);
  const Warmup = searchPlay(towerWarmupSkinFor(tuning, skin));
  return function TowerPlay(props: MiniGamePlayProps<TowerParams, TowerOutcome>) {
    return towerWarmup(props.params) ? <Warmup {...props} /> : <Look {...props} />;
  };
}

