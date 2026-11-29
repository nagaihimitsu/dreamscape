import { useEffect, useRef, useState, type ComponentType, type CSSProperties, type ReactNode } from "react";
import { SE_VOLUME } from "../../audio/se-rules";
import type { MiniGamePlayProps } from "../contract";
import { searchPlay, type SearchFieldProps, type SearchSkin } from "../engines/search/EnginePlay";
import { searchFieldMs } from "../engines/search/engine";
import { useMiniGameKit } from "../host/kit";
import {
  BALLOON_ROUNDS, BALLOON_TARGETS, BALLOON_WARMUP_SPOTS, BALLOON_WARMUP_TARGET, balloonActive, balloonGameFor, balloonRulesFor,
  balloonWarmup, type BalloonOutcome, type BalloonParams, type BalloonSpot, type BalloonTuning,
} from "./rules";
import "./skin.css";

// The balloon's field (a search skin): looking down over the basket's rim at Luxor's west bank at dawn, the sun low in
// the east (the right): everything throws a long shadow to the left. Each round is another stretch of the bank drifting
// under the basket (rules.ts): the fields with their pairs (the colossi are one), the cliff and the steps under it (the
// queen's terraces are one), the people in the fields (the child waving at the balloons is one). The things are buttons
// with numbers for names (never which is the find); a wrong one gets a dashed ring and her word for what it is; a find
// gets a white ring, stars and the chime; one she finds first gets a dotted ring and her 「見っけ！」. Before her own time
// runs out, she says 「あ……もしかして」 (she is about to find it). The round over drifts away with its ring as the next comes.
// The practice (`warmup`) is four other balloons below, the striped one to find; she says nothing.

/** How long the round just over stays on show, drifting away, with its find's ring (ms). */
const RECENT_MS = 700;
/** Her warning this long before her own time runs out. */
const WARN_BEFORE_MS = 1500;
/** The find's stop between rounds (the last round's find ends the game: the host's finish comes over it). */
const FIND_STOP_MS = 80;

/** What she says as a round comes, as she is about to find it, and as she does. */
const ROUND_CALL_JA = ["像、どこだ？", "次は、崖の下の神殿！", "最後。手を振ってる子！"] as const;
const WARN_JA = "あ……もしかして";
const HER_FIND_JA = "見っけ！";
/** What she says when the player found it first. */
const YOUR_FIND_JA = ["えっ、早い！", "また先に……！", "ずるい、目がいい！"] as const;
/** Her word for each wrong one looked at: what it is. */
const WRONG_JA: Readonly<Record<string, string>> = {
  palms: "それ、ヤシの木。二本だけど", haystacks: "干し草だよ。座ってはいないね", huts: "おうちだね", cows: "牛だよ。こっち見てる",
  buses: "それは、ツアーの車", ledges: "それは崖の岩", ruin: "崩れた石だね。もっとまっすぐなの", block: "新しい建物みたい",
  parking: "駐車場。車がいっぱい", farmer: "鍬を振り上げただけ", basket: "荷物を押さえてるだけだよ", shade: "まぶしいだけみたい",
  donkey: "ロバに乗ってる人", sitting: "座ってる子。手は振ってない",
};

const HINTS_JA = ["並んで座る二つの巨像を探して押す", "崖の下の、三段のテラスの神殿を探して押す", "気球に両手を振っている子を探して押す"] as const;
const WARMUP_HINT_JA = "縞の気球を探して押す";

const SOUNDS = { found: "clue_new", look: "ui_tap" } as const;

/** The ground under each round: the fields, or the cliff and the desert under it. */
function Ground({ kind }: { kind: "fields" | "cliff" | "sky" }) {
  if (kind === "sky") return <span className="mg-balloon-spotting-haze" />;
  return (
    <svg className="mg-balloon-spotting-land" viewBox="0 0 100 100" preserveAspectRatio="none" aria-hidden="true" focusable="false">
      {kind === "fields" ? (
        <>
          <rect width="100" height="100" className="mg-balloon-spotting-soil" />
          {[[0, 0, 38, 36], [40, 0, 60, 18], [40, 20, 30, 28], [72, 20, 28, 30], [0, 38, 34, 22], [36, 50, 32, 22], [70, 52, 30, 26],
            [0, 62, 30, 38], [32, 74, 40, 26], [74, 80, 26, 20]].map(([x, y, w, h], index) => (
            <rect key={index} x={x + 1} y={y + 1} width={w - 2} height={h - 2} className={`mg-balloon-spotting-crop mg-balloon-spotting-crop-${index % 3}`} />
          ))}
          <path d="M0 48 Q 40 46, 100 50" className="mg-balloon-spotting-canal" />
          <path d="M8 100 L 30 0" className="mg-balloon-spotting-track" />
        </>
      ) : (
        <>
          <rect width="100" height="100" className="mg-balloon-spotting-sand" />
          <path d="M0 0 H 100 V 24 Q 88 30, 76 26 Q 64 32, 52 28 Q 38 34, 24 27 Q 12 31, 0 26 Z" className="mg-balloon-spotting-cliff" />
          <path d="M0 10 Q 30 14, 100 9 M0 18 Q 40 22, 100 17" className="mg-balloon-spotting-strata" />
          <path d="M52 52 L 60 100 M0 84 Q 50 80, 100 86" className="mg-balloon-spotting-track" />
        </>
      )}
    </svg>
  );
}

/** One thing below, drawn from above at a slant (its shadow to the left: the sun is low in the east). */
function Figure({ id }: { id: string }) {
  const svg = (children: ReactNode) => <svg viewBox="0 0 60 60" className="mg-balloon-spotting-figure" aria-hidden="true" focusable="false">{children}</svg>;
  switch (id) {
    case "palms": return svg(<>
      {[18, 40].map((x) => <g key={x}><ellipse cx={x - 9} cy={36} rx={11} ry={3} className="mg-balloon-spotting-shadow" />
        <path d={`M${x} 32 l -9 -6 l 8 1 l -3 -9 l 5 7 l 3 -9 l 1 9 l 7 -6 l -4 8 l 9 1 l -9 3 l 5 6 l -8 -3 Z`} className="mg-balloon-spotting-palm" /></g>)}
    </>);
    case "haystacks": return svg(<>
      {[20, 42].map((x) => <g key={x}><ellipse cx={x - 8} cy={38} rx={10} ry={4} className="mg-balloon-spotting-shadow" />
        <circle cx={x} cy={32} r={9} className="mg-balloon-spotting-hay" /><path d={`M${x - 6} 30 q 6 -5 12 0`} className="mg-balloon-spotting-detail" /></g>)}
    </>);
    case "huts": return svg(<>
      {[18, 40].map((x) => <g key={x}><path d={`M${x - 10} 40 l -8 2 l 0 -12 l 8 -2 Z`} className="mg-balloon-spotting-shadow" />
        <rect x={x - 9} y={22} width={18} height={18} rx={1.5} className="mg-balloon-spotting-hut" /><rect x={x - 3} y={34} width={6} height={6} className="mg-balloon-spotting-door" /></g>)}
    </>);
    case "colossi": return svg(<>
      {[19, 41].map((x) => <g key={x}><path d={`M${x - 7} 46 L ${x - 26} 44 L ${x - 26} 38 L ${x - 7} 36 Z`} className="mg-balloon-spotting-shadow" />
        <rect x={x - 8} y={36} width={16} height={10} rx={1} className="mg-balloon-spotting-stone-base" />
        <path d={`M${x - 6} 38 V 22 Q ${x - 6} 18, ${x} 18 Q ${x + 6} 18, ${x + 6} 22 V 38 Z`} className="mg-balloon-spotting-stone" />
        <path d={`M${x - 6} 30 H ${x + 6} M${x - 6} 34 H ${x + 6}`} className="mg-balloon-spotting-detail" />
        <circle cx={x} cy={14} r={4.5} className="mg-balloon-spotting-stone" /></g>)}
    </>);
    case "cows": return svg(<>
      {[18, 40].map((x, index) => <g key={x} transform={`rotate(${index ? 12 : -10} ${x} 32)`}><ellipse cx={x - 8} cy={38} rx={10} ry={3.5} className="mg-balloon-spotting-shadow" />
        <ellipse cx={x} cy={32} rx={9} ry={5.5} className="mg-balloon-spotting-cow" /><circle cx={x + 9} cy={29} r={3.4} className="mg-balloon-spotting-cow" /></g>)}
    </>);
    case "buses": return svg(<>
      {[22, 40].map((y) => <g key={y}><rect x={8} y={y + 3} width={36} height={8} className="mg-balloon-spotting-shadow" />
        <rect x={14} y={y - 4} width={36} height={12} rx={2} className="mg-balloon-spotting-bus" /><rect x={17} y={y - 2} width={30} height={3} className="mg-balloon-spotting-glass" /></g>)}
    </>);
    case "ledges": return svg(<>
      <path d="M4 22 H 22 V 30 H 38 V 38 H 56" className="mg-balloon-spotting-ledge" />
      <path d="M2 30 H 18 V 38 H 34 V 46 H 50" className="mg-balloon-spotting-ledge" />
    </>);
    case "ruin": return svg(<>
      {[[8, 38, 14, 7], [24, 32, 12, 6], [38, 40, 14, 6], [16, 24, 10, 6], [34, 22, 10, 5]].map(([x, y, w, h], index) =>
        <rect key={index} x={x} y={y} width={w} height={h} rx={1} transform={`rotate(${index * 9 - 14} ${x} ${y})`} className="mg-balloon-spotting-ruin" />)}
    </>);
    case "temple": return svg(<>
      <path d="M2 50 H 58 V 44 H 2 Z M8 40 H 52 V 34 H 8 Z M14 30 H 46 V 24 H 14 Z" className="mg-balloon-spotting-terrace" />
      <path d="M5 47 h 50 M11 37 h 38 M17 27 h 26" className="mg-balloon-spotting-colonnade" />
      <path d="M26 50 L 28 30 H 32 L 34 50 Z" className="mg-balloon-spotting-ramp" />
    </>);
    case "block": return svg(<>
      <path d="M12 44 l -8 3 l 0 -24 l 8 -3 Z" className="mg-balloon-spotting-shadow" />
      <rect x={12} y={20} width={34} height={24} rx={1} className="mg-balloon-spotting-block" />
      <path d="M18 26 h 22 M18 32 h 22 M18 38 h 22" className="mg-balloon-spotting-detail" />
    </>);
    case "parking": return svg(<>
      <rect x={6} y={14} width={48} height={34} rx={2} className="mg-balloon-spotting-lot" />
      {[18, 28, 38].flatMap((y) => [12, 20, 28, 36, 44].map((x) => <rect key={`${x}-${y}`} x={x} y={y} width={5} height={7} rx={1}
        className={`mg-balloon-spotting-car mg-balloon-spotting-car-${(x + y) % 3}`} />))}
    </>);
    case "farmer": return svg(<Person arms="hoe" />);
    case "basket": return svg(<Person arms="basket" />);
    case "shade": return svg(<Person arms="shade" />);
    case "donkey": return svg(<>
      <ellipse cx={20} cy={48} rx={16} ry={3} className="mg-balloon-spotting-shadow" />
      <path d="M14 44 V 36 Q 14 30, 22 30 H 38 Q 44 30, 44 36 V 44 M18 44 V 38 M40 44 V 38 M44 32 L 50 24 L 53 27 L 48 34" className="mg-balloon-spotting-donkey" />
      <circle cx={28} cy={18} r={4} className="mg-balloon-spotting-skin" /><path d="M24 22 H 32 L 33 32 H 23 Z" className="mg-balloon-spotting-robe" />
    </>);
    case "child": return svg(<Person arms="wave" small />);
    case "sitting": return svg(<>
      <ellipse cx={20} cy={46} rx={12} ry={3} className="mg-balloon-spotting-shadow" />
      <circle cx={30} cy={28} r={4} className="mg-balloon-spotting-skin" /><path d="M24 32 H 36 L 38 44 H 22 Z" className="mg-balloon-spotting-shirt" />
    </>);
    default: return svg(<Balloon kind={id} />);
  }
}

/**
 * A person in the fields, seen from the basket: a long shadow to the left, a robe, a head; the arms by what they do (the
 * field's frames set data-active): the farmer's hoe goes up, the man shades his eyes with one hand, the child waves both.
 */
function Person({ arms, small = false }: { arms: "hoe" | "basket" | "shade" | "wave"; small?: boolean }) {
  const s = small ? 0.8 : 1;
  return (
    <g transform={`translate(30 52) scale(${s}) translate(-30 -52)`}>
      <ellipse cx={14} cy={50} rx={14} ry={3} className="mg-balloon-spotting-shadow" />
      <path d="M24 50 L 26 28 H 34 L 36 50 Z" className={arms === "wave" ? "mg-balloon-spotting-shirt" : "mg-balloon-spotting-robe"} />
      <circle cx={30} cy={22} r={5} className="mg-balloon-spotting-skin" />
      {arms === "basket" && <><rect x={23} y={11} width={14} height={6} rx={2} className="mg-balloon-spotting-hay" /><path d="M34 30 L 37 17" className="mg-balloon-spotting-arm" /></>}
      {arms === "hoe" && <g className="mg-balloon-spotting-hoe"><path d="M34 31 L 44 36" className="mg-balloon-spotting-arm" /><path d="M44 36 L 48 46 M45 45 L 52 44" className="mg-balloon-spotting-tool" /></g>}
      {arms === "shade" && <g className="mg-balloon-spotting-shading"><path d="M34 30 L 38 40" className="mg-balloon-spotting-arm" /></g>}
      {arms === "wave" && <g className="mg-balloon-spotting-waving"><path d="M26 31 L 22 40" className="mg-balloon-spotting-arm mg-balloon-spotting-arm-left" /><path d="M34 31 L 38 40" className="mg-balloon-spotting-arm mg-balloon-spotting-arm-right" /></g>}
      {arms !== "wave" && arms !== "basket" && <path d="M26 31 L 23 40" className="mg-balloon-spotting-arm" />}
    </g>
  );
}

/** Another balloon below (the practice), seen from above: its envelope's pattern tells them apart, never colour alone. */
function Balloon({ kind }: { kind: string }) {
  return (
    <>
      <ellipse cx={22} cy={44} rx={16} ry={5} className="mg-balloon-spotting-shadow" />
      <circle cx={30} cy={28} r={20} className="mg-balloon-spotting-envelope" />
      {kind === "rings" && <><circle cx={30} cy={28} r={13} className="mg-balloon-spotting-pattern" /><circle cx={30} cy={28} r={6} className="mg-balloon-spotting-pattern" /></>}
      {kind === "stripes" && [0, 45, 90, 135].map((turn) => <path key={turn} d="M30 8 Q 37 28, 30 48 Q 23 28, 30 8 Z" transform={`rotate(${turn} 30 28)`} className="mg-balloon-spotting-gore" />)}
      {kind === "dots" && [[22, 20], [38, 22], [30, 34], [20, 34], [40, 34]].map(([x, y]) => <circle key={`${x}-${y}`} cx={x} cy={y} r={2.6} className="mg-balloon-spotting-gore" />)}
      <circle cx={30} cy={28} r={3} className="mg-balloon-spotting-crown" />
    </>
  );
}

type Ring = "wrong" | "found" | "pointed" | null;
interface Recent { round: number; found: boolean; at: number }

const balloonFieldFor = (tuning: BalloonTuning) => function BalloonField({ params, setup, view, live, search, active, frames, still, sound, vibrate }: SearchFieldProps<BalloonParams, BalloonOutcome>) {
  const warmup = balloonWarmup(params);
  const rounds: readonly (readonly BalloonSpot[])[] = warmup ? [BALLOON_WARMUP_SPOTS] : BALLOON_ROUNDS;
  const targets: readonly number[] = warmup ? [BALLOON_WARMUP_TARGET] : BALLOON_TARGETS;
  const round = Math.min(view.round, rounds.length - 1);
  const ending = view.ending;
  const kit = useMiniGameKit();
  const kitRef = useRef(kit);
  kitRef.current = kit;
  const play = useRef({ sound, vibrate });
  play.current = { sound, vibrate };
  const fieldRef = useRef<HTMLDivElement>(null);
  const people = useRef(new Map<string, HTMLElement>());
  const latestView = useRef(view);
  latestView.current = view;
  const [recent, setRecent] = useState<Recent | null>(null);

  // Her words as a round comes and before her own time runs out; round 3's people lifting their arms.
  useEffect(() => {
    let called = -1;
    let warned = -1;
    return frames((ms) => {
      const shown = latestView.current;
      if (shown.ending || warmup) return;
      const t = searchFieldMs(shown, ms);
      const index = shown.round;
      if (called !== index && t >= 150) {
        called = index;
        kitRef.current.react("tease", ROUND_CALL_JA[index]);
      }
      const limit = setup.rounds[index]?.limitMs;
      if (limit !== undefined && warned !== index && t >= limit - WARN_BEFORE_MS) {
        warned = index;
        kitRef.current.react("surprise", WARN_JA);
      }
      if (index === 2) for (const [id, element] of people.current) element.toggleAttribute("data-active", balloonActive(id, t, tuning));
    });
  }, [frames, setup, warmup]);

  // A look: a soft tap and her word for what it is; a find, the chime, a ring and stars; her find, a tap and 「見っけ！」.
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

  // A round over: its find (or her pointing) shown a moment, drifting away under the next round.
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
    const ground = warmup ? "sky" : roundIndex === 1 ? "cliff" : "fields";
    return (
      <div key={`${roundIndex}-${leaving ? "out" : "in"}`} className="mg-balloon-spotting-scene" data-scene={roundIndex} data-leaving={leaving || undefined}
        data-entering={!leaving && roundIndex > 0 && recent?.round === roundIndex - 1 ? true : undefined} aria-hidden={leaving || undefined}>
        <Ground kind={ground} />
        {rounds[roundIndex].map((spot, index) => {
          const ring = ringOf(roundIndex, index);
          const style = { left: `${spot.x}%`, top: `${spot.y}%` } as CSSProperties;
          const marks = { "data-ring": ring ?? undefined, "data-target": index === targets[roundIndex] || undefined, "data-spot": spot.id };
          const ref = !warmup && roundIndex === 2 ? (element: HTMLElement | null) => { if (element) people.current.set(spot.id, element); else people.current.delete(spot.id); } : undefined;
          const drawing = <><Figure id={spot.id} /><span className="mg-balloon-spotting-ring" /></>;
          if (!interactive) return <span key={spot.id} ref={ref} className="mg-balloon-spotting-spot mg-play-object" style={style} {...marks}>{drawing}</span>;
          const searched = ring === "wrong";
          return (
            <button key={spot.id} type="button" ref={ref} className="mg-balloon-spotting-spot mg-play-object" style={style} {...marks}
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
    <div className="mg-balloon-spotting" ref={fieldRef} data-round={round + 1} data-still={still || undefined} onPointerDown={() => active()}>
      <div className="mg-balloon-spotting-view">
        {leavingRound !== null && scene(leavingRound, true)}
        {scene(round, false)}
      </div>
      <span className="mg-balloon-spotting-rope mg-balloon-spotting-rope-left" aria-hidden="true" />
      <span className="mg-balloon-spotting-rope mg-balloon-spotting-rope-right" aria-hidden="true" />
      <span className="mg-balloon-spotting-basket" aria-hidden="true" />
    </div>
  );
};

/** The top band: which of the three rounds. */
const status = (view: { round: number; total: number }) => `${Math.min(view.round + 1, view.total)}/${view.total}`;

/** The balloon as a search skin for a tuning (Debug's room retunes it): its game, rules, words and field. */
export const balloonSkinFor = (tuning: BalloonTuning): SearchSkin<BalloonParams, BalloonOutcome> => ({
  game: balloonGameFor(tuning),
  rules: balloonRulesFor(tuning),
  hintJa: (view) => HINTS_JA[Math.min(view.round, HINTS_JA.length - 1)],
  buttons: [{ id: "ask", labelJa: "どこ？", hintJa: "いま探しているものがどこか、彼女に見つけてもらいます（その一つは、彼女が先に見つけたことになります）。", tone: "secondary" }],
  autoJa: "おまかせで探しています",
  endDelayMs: (_, still) => (still ? 700 : 1300),
  statusJa: (view) => status(view),
  Field: balloonFieldFor(tuning),
});

/** The practice's look as a search skin: the same game and field (they read `warmup`), its own hint, a shorter hold. */
export const balloonWarmupSkinFor = (tuning: BalloonTuning, skin = balloonSkinFor(tuning)): SearchSkin<BalloonParams, BalloonOutcome> => ({
  ...skin,
  hintJa: WARMUP_HINT_JA,
  endDelayMs: (_, still) => (still ? 500 : 800),
});

/** The balloon's play for a tuning: the three rounds, or the practice's look when the params say `warmup`. */
export function balloonPlayFor(tuning: BalloonTuning): ComponentType<MiniGamePlayProps<BalloonParams, BalloonOutcome>> {
  const skin = balloonSkinFor(tuning);
  const Look = searchPlay(skin);
  const Warmup = searchPlay(balloonWarmupSkinFor(tuning, skin));
  return function BalloonPlay(props: MiniGamePlayProps<BalloonParams, BalloonOutcome>) {
    return balloonWarmup(props.params) ? <Warmup {...props} /> : <Look {...props} />;
  };
}
