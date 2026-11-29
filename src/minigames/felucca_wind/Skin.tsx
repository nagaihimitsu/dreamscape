import { useEffect, useRef, useState } from "react";
import { SE_VOLUME } from "../../audio/se-rules";
import type { CueTapFieldProps, CueTapSkin } from "../engines/cue_tap/EnginePlay";
import type { CueTapTuning } from "../engines/cue_tap/engine";
import { useMiniGameKit } from "../host/kit";
import {
  FELUCCA_TUNING, FELUCCA_WARMUP_PLAN, feluccaPlan, feluccaRulesFor, isFeluccaWarmup,
  type FeluccaOutcome, type FeluccaParams, type FeluccaPlan, type FeluccaTuning,
} from "./rules";
import "./skin.css";

// The felucca's field (a cue_tap skin): from the boat, looking out across the Nile (Abbas's felucca, heading south; the
// north wind comes from the right). The lateen sail hangs slack on the left, its rope running down to the player's hands at
// the bottom; the heroine at the stern on the right, both hands on the tiller. A gust shows on the water as a dark patch
// coming from the right; a dashed line on the water by the hull marks where it reaches the boat and brightens as anything
// is about to (the line says when; the thing's look says what: a dark patch with glints, a pale one that fades, or the
// white lines of a wake). The river's fake-outs (rules.ts feluccaPlan): the pennant lifts in a puff, a small pale patch
// comes and fades, a motor boat's wake rolls in and rocks the hull; then the real gust, whose front races ahead.
//
// The host's flow (docs/13 2.6): the play ends as the field shows the outcome (the sail taking the gust, the boat heeling,
// the sail flogging, Abbas's hand on the rope), with its juice and the heroine's face. No meter: the line on the water is
// the gauge. Practice (the tag's `warmup`) draws one plain patch on the same river; no pennant puff, no fake, no boat, and
// she says nothing.

const clamp01 = (value: number) => Math.min(1, Math.max(0, value));

// In percent of the field: where a patch comes into view (off the right edge), where it reaches the boat (the dashed
// line by the hull), and the height of the water it crosses.
const FROM_X = 114;
const ARRIVE_X = 44;
const PATCH_Y = 63;
/** The line by the hull brightens over this long before something reaches it. */
const LINE_GLOW_MS = 400;
/** The motor boat crosses far out over this long; its wake's lines start rolling in this long after it shows. */
const BOAT_CROSS_MS = 2000;
const WAKE_FROM_MS = 300;

/** What the field draws of a play: the story's river (feluccaPlan) or practice's plain gust. */
interface Course {
  tuning: CueTapTuning;
  /** The real gust: starts across, its front races ahead (null: no surge), arrives. */
  gust: { start: number; surge: number | null; arrive: number };
  /** How far across the real gust is at `ms` (0 at the right edge, 1 at the boat). */
  gustAt(ms: number): number;
  end: number;
  /** The fake-outs (practice has none). */
  plan: FeluccaPlan | null;
}

function storyCourse(plan: FeluccaPlan, t: FeluccaTuning): Course {
  const { gust } = plan;
  const paced = (gust.surge - gust.start) / t.travelMs;
  return {
    tuning: plan.tuning,
    gust,
    gustAt: (ms) => {
      if (ms < gust.start) return 0;
      if (ms < gust.surge) return (ms - gust.start) / t.travelMs;
      return paced + (1 - paced) * clamp01((ms - gust.surge) / t.surgeMs) + Math.max(0, ms - gust.arrive) / t.travelMs;
    },
    end: plan.script.end,
    plan,
  };
}

function warmupCourse(): Course {
  const { gust, script, tuning } = FELUCCA_WARMUP_PLAN;
  const span = gust.arrive - gust.start;
  return { tuning, gust: { ...gust, surge: null }, gustAt: (ms) => Math.max(0, (ms - gust.start) / span), end: script.end, plan: null };
}
const WARMUP_COURSE = warmupCourse();

/** Where the fake patch is (0 to 1 across) and how much of it is left (1 to 0 as it fades), or null when it is not on show. */
function puffAt(ms: number, plan: FeluccaPlan, t: FeluccaTuning): { at: number; left: number } | null {
  const { puff } = plan;
  if (ms < puff.start || ms >= puff.gone) return null;
  return { at: (ms - puff.start) / t.travelMs, left: 1 - clamp01((ms - puff.fade) / t.fadeMs) };
}

/** When the field shows each outcome (the play ends there). */
function impactOf(outcome: FeluccaOutcome, tapMs: number | null, course: Course, t: FeluccaTuning): number {
  const { arrive } = course.gust;
  if (tapMs === null) return course.end;
  // Hauled far too early: Abbas reaches over and takes the rope (by the time the gust comes, at the latest).
  if (outcome === "abbas") return Math.max(tapMs + 120, Math.min(tapMs + t.takeMs, arrive));
  // The sail takes the gust, or the gust hits the pinned sail: as it arrives (the haul came first).
  if (outcome === "caught" || outcome === "heeled") return Math.max(tapMs, arrive);
  // Late: the gust hit the slack sail first; the haul shows it flogging in the hands.
  return tapMs;
}

/** When the field has shown all of it (the end of the host's hold). */
function endAtOf(outcome: FeluccaOutcome, tapMs: number | null, still: boolean, course: Course, t: FeluccaTuning): number {
  return impactOf(outcome, tapMs, course, t) + (still ? 450 : outcome === "caught" ? 900 : 800);
}

/** What the sail looks like: hanging slack, hauled tight with no wind in it, full of the gust, or flogging. */
type Sail = "slack" | "taut" | "full" | "flog";
/** The pennant at the mast head: hanging, lifted by a puff, streaming in the wind. */
type Pennant = "hang" | "lift" | "stream";

/**
 * The sounds of a play (definition `sounds`): the rope in the hands, the sail taking the wind (the cloth's snap, as loud
 * as the moment), the hull's knock as the wake or a gust on a pinned sail rocks it.
 */
const SOUNDS = { rope: "cloth_grab", sail: "cloth_flap", hull: "impact_thud" } as const;
const SAIL_FULL = { volume: SE_VOLUME.full } as const;
const SAIL_FLOG = { volume: SE_VOLUME.normal, rate: 1.2 } as const;
const HULL_WAKE = { volume: SE_VOLUME.faint, rate: 1.3 } as const;
const HULL_HEEL = { volume: SE_VOLUME.normal } as const;

/** The moment the field shows each outcome: the stop, the burst at the sail, the shake; and the heroine's face. */
const IMPACTS: Readonly<Record<FeluccaOutcome, { stopMs?: number; burst?: { kind: "ring" | "splash" | "dust"; size: number }; shake?: "s" | "m"; react: "cheer" | "surprise" | "laugh" | "tease" }>> = {
  caught: { stopMs: 110, burst: { kind: "ring", size: 1.2 }, shake: "s", react: "cheer" },
  heeled: { stopMs: 70, burst: { kind: "splash", size: 1 }, shake: "m", react: "surprise" },
  flapped: { stopMs: 50, burst: { kind: "dust", size: 0.8 }, react: "laugh" },
  abbas: { react: "tease" },
};

/** Her words while the play goes on (unvoiced): as the fake patch comes, and once it has faded. */
const PUFF_CALL_JA = "来た？";
const PUFF_GONE_JA = "……消えちゃった";
/** Abbas's word as he takes the rope from hands that hauled far too early. */
const ABBAS_TAKE_JA = "まだだ。貸しな";

/** The lateen sail (drawn): its long yard slanting up from the bow, the cloth below it in one of four shapes. */
function SailFigure({ sail }: { sail: Sail }) {
  // The cloth's leech (its free edge, from the yard's top end down to the clew at the bottom): its curve is the sail's shape.
  const leech = sail === "full" ? "Q 96 70, 70 124" : sail === "taut" ? "Q 80 72, 70 124" : sail === "flog" ? "Q 58 66, 70 124" : "Q 56 84, 70 124";
  return (
    <svg viewBox="0 0 110 140" className="mg-felucca-wind-sail-figure" aria-hidden="true">
      <path d="M8 132 L 100 4" className="mg-felucca-wind-yard" />
      <path d={`M14 124 L 100 4 ${leech} Z`} className="mg-felucca-wind-cloth" />
      {sail === "slack" && <path d="M30 112 Q 50 92, 62 70 M46 118 Q 62 98, 70 80" className="mg-felucca-wind-crease" />}
      {sail === "full" && <path d="M34 108 Q 64 86, 84 40" className="mg-felucca-wind-seam" />}
      <path d="M14 124 L 70 124" className="mg-felucca-wind-boom" />
    </svg>
  );
}

/** A hand on the rope (the right one is the same, mirrored). */
function Hand({ side }: { side: "left" | "right" }) {
  return (
    <svg viewBox="0 0 40 48" className={`mg-felucca-wind-hand mg-felucca-wind-hand-${side}`} aria-hidden="true">
      <g transform={side === "right" ? "translate(40 0) scale(-1 1)" : undefined} className="mg-felucca-wind-hand-shape">
        <path d="M6 30 Q 4 16, 12 10 Q 24 4, 34 12 Q 38 20, 34 30 Q 30 42, 18 44 Q 8 42, 6 30 Z" />
        <path d="M12 18 Q 22 14, 32 18 M11 25 Q 22 21, 33 25 M12 32 Q 22 28, 32 32" className="mg-felucca-wind-knuckles" />
      </g>
    </svg>
  );
}

/** The motor boat far out (a small grey hull with a canopy), and nothing else of it. */
function MotorBoat() {
  return (
    <svg viewBox="0 0 60 24" className="mg-felucca-wind-boat-figure" aria-hidden="true">
      <path d="M2 14 L 58 14 L 50 22 L 8 22 Z" className="mg-felucca-wind-boat-hull" />
      <path d="M16 14 L 18 5 L 40 5 L 42 14" className="mg-felucca-wind-boat-canopy" />
    </svg>
  );
}

/** The skin with a tuning (the story's; Debug's room plays an edited one: play.ts retune). Practice's gust with either. */
export function feluccaWindSkinFor(tuning: FeluccaTuning): CueTapSkin<FeluccaParams, FeluccaOutcome> {
  const plan = feluccaPlan(tuning);
  const story = storyCourse(plan, tuning);
  const courseOf = (params: FeluccaParams): Course => (isFeluccaWarmup(params) ? WARMUP_COURSE : story);

  function FeluccaWindField({ params, still, art, cast, sound, vibrate, frames }: CueTapFieldProps<FeluccaParams, FeluccaOutcome>) {
    const course = courseOf(params);
    const gust = useRef<HTMLSpanElement>(null);
    const puff = useRef<HTMLSpanElement>(null);
    const boat = useRef<HTMLSpanElement>(null);
    const wake = useRef<HTMLSpanElement>(null);
    const line = useRef<HTMLSpanElement>(null);
    const sailBox = useRef<HTMLSpanElement>(null);
    const hull = useRef<HTMLSpanElement>(null);
    const [sail, setSail] = useState<Sail>("slack");
    const [pennant, setPennant] = useState<Pennant>("hang");
    const [hauled, setHauled] = useState(false);
    const [taken, setTaken] = useState(false);
    const [scolded, setScolded] = useState(false);
    const [heel, setHeel] = useState<"wake" | "heel" | null>(null);
    const [surging, setSurging] = useState(false);
    const kit = useMiniGameKit();
    const live = useRef({ sound, vibrate, kit });
    live.current = { sound, vibrate, kit };
    useEffect(() => {
      const fake = course.plan;
      let shownSail: Sail = "slack";
      let shownPennant: Pennant = "hang";
      let shownHeel: "wake" | "heel" | null = null;
      let pulled = false;
      let struck = false;
      let rocked = false;
      let called = false;
      let faded = false;
      let surged = false;
      let tookRope = false;
      let flogged = false;
      const showSail = (next: Sail) => { if (next !== shownSail) { shownSail = next; setSail(next); } };
      const showPennant = (next: Pennant) => { if (next !== shownPennant) { shownPennant = next; setPennant(next); } };
      const showHeel = (next: "wake" | "heel" | null) => { if (next !== shownHeel) { shownHeel = next; setHeel(next); } };
      return frames(({ ms, tapMs, outcome, impactAt }) => {
        const { juice } = live.current.kit;
        const { arrive } = course.gust;
        // The haul: the hands pull the rope down (the sail comes in tight if there is no wind in it yet).
        if (tapMs !== null && !pulled && ms >= tapMs) {
          pulled = true;
          setHauled(true);
          live.current.vibrate("tap");
          live.current.sound(SOUNDS.rope);
        }
        // Abbas reaches over for the rope (nobody hauled, or the hands hauled far too early: then he says so).
        if (outcome === "abbas" && impactAt !== null && !tookRope && ms >= impactAt - 260) {
          tookRope = true;
          setTaken(true);
          if (tapMs !== null) setScolded(true);
        }
        // The sail: slack, tight once hauled before the wind, full of the gust, flogging when the gust finds it slack.
        const windIn = ms >= arrive;
        const hauledNow = tapMs !== null && ms >= tapMs;
        if (outcome === "abbas" && impactAt !== null && ms >= impactAt) showSail("full");
        else if (hauledNow && windIn && (outcome === "caught" || outcome === "heeled")) showSail("full");
        else if (hauledNow && outcome === "flapped") showSail("full");
        else if (windIn) showSail("flog");
        else showSail(hauledNow ? "taut" : "slack");
        // The sail flogging before anyone hauls: its loud snapping, once.
        if (windIn && !hauledNow && !flogged && outcome !== "abbas") {
          flogged = true;
          live.current.sound(SOUNDS.sail, SAIL_FLOG);
        }
        // The pennant: it lifts in the puff (the feint), and streams once the wind is in.
        const lift = fake !== null && ms >= fake.flick && ms < fake.flick + tuning.flickMs;
        showPennant(windIn ? "stream" : lift ? "lift" : "hang");
        // The real gust on the water: across from the right, darker and stretched once its front races ahead.
        const across = course.gustAt(ms);
        const g = gust.current;
        if (g) {
          const on = ms >= course.gust.start;
          g.style.opacity = on ? `${clamp01(0.4 + across)}` : "0";
          g.style.left = `${FROM_X + (ARRIVE_X - FROM_X) * Math.min(across, 1.4)}%`;
          const stretch = course.gust.surge !== null && ms >= course.gust.surge ? 1 + 0.6 * clamp01((ms - course.gust.surge) / 200) : 1;
          g.style.transform = `translate(-30%, -50%) scale(${(0.7 + 0.3 * clamp01(across)) * stretch}, ${0.7 + 0.3 * clamp01(across)})`;
        }
        if (course.gust.surge !== null && !surged && ms >= course.gust.surge) {
          surged = true;
          setSurging(true);
        }
        // The fake patch: it comes at the same pace, then fades short of the boat.
        if (fake) {
          const p = puff.current;
          const on = puffAt(ms, fake, tuning);
          if (p) {
            p.style.opacity = on ? `${0.85 * on.left}` : "0";
            if (on) {
              p.style.left = `${FROM_X + (ARRIVE_X - FROM_X) * on.at}%`;
              p.style.transform = `translate(-30%, -50%) scale(${(0.55 + 0.2 * on.at) * (0.6 + 0.4 * on.left)})`;
            }
          }
          if (!called && tapMs === null && ms >= fake.puff.start + 400) {
            called = true;
            live.current.kit.react("surprise", PUFF_CALL_JA);
          }
          if (!faded && tapMs === null && ms >= fake.puff.gone + 100) {
            faded = true;
            live.current.kit.react("laugh", PUFF_GONE_JA);
          }
          // The motor boat far out, and its wake's white lines rolling in to the hull.
          const b = boat.current;
          if (b) {
            const crossing = (ms - fake.boat.start) / BOAT_CROSS_MS;
            b.style.opacity = crossing >= 0 && crossing <= 1 ? "1" : "0";
            b.style.left = `${92 - 70 * clamp01(crossing)}%`;
          }
          const w = wake.current;
          if (w) {
            const rolling = (ms - (fake.boat.start + WAKE_FROM_MS)) / (fake.boat.wake - fake.boat.start - WAKE_FROM_MS);
            w.style.opacity = rolling >= 0 && rolling < 1.25 ? `${1 - clamp01((rolling - 1) * 4)}` : "0";
            w.style.transform = `translateY(${clamp01(rolling) * 480}%)`;
          }
          if (!rocked && ms >= fake.boat.wake) {
            rocked = true;
            live.current.sound(SOUNDS.hull, HULL_WAKE);
            if (!still) showHeel("wake");
          }
          if (rocked && shownHeel === "wake" && ms >= fake.boat.wake + 500) showHeel(null);
        }
        // The line by the hull brightens as the wake or the gust is about to reach it.
        const soon = [course.gust.arrive, ...(fake ? [fake.boat.wake] : [])]
          .reduce((most, at) => (ms <= at + 80 ? Math.max(most, clamp01((ms - (at - LINE_GLOW_MS)) / LINE_GLOW_MS)) : most), 0);
        if (line.current) line.current.style.opacity = `${0.45 + 0.55 * soon}`;
        // The moment the field shows the outcome (the engine ends the play in this frame): its juice, and her face.
        if (outcome && impactAt !== null && ms >= impactAt && !struck) {
          struck = true;
          const it = IMPACTS[outcome];
          if (it.stopMs) juice.hitStop(it.stopMs, sailBox.current);
          if (it.burst) juice.burst(outcome === "heeled" ? hull.current : sailBox.current, it.burst.kind, it.burst.size);
          if (it.shake) juice.shake(it.shake);
          if (outcome === "caught") {
            live.current.sound(SOUNDS.sail, SAIL_FULL);
            juice.squash(sailBox.current, "pop");
            live.current.vibrate("hit");
          } else if (outcome === "heeled") {
            live.current.sound(SOUNDS.sail, SAIL_FULL);
            live.current.sound(SOUNDS.hull, HULL_HEEL);
            if (!still) showHeel("heel");
          } else if (outcome === "flapped") {
            live.current.sound(SOUNDS.sail, SAIL_FLOG);
          } else {
            live.current.sound(SOUNDS.rope);
            live.current.sound(SOUNDS.sail, SAIL_FULL);
          }
          live.current.kit.react(it.react);
        }
      });
    }, [frames, still, course]);
    return (
      <div className="mg-felucca-wind" data-art-river={art.river ? true : undefined} data-still={still || undefined}>
        <span className="mg-felucca-wind-stage" data-heel={heel ?? undefined}>
          {art.river ? <img className="mg-felucca-wind-backdrop mg-photo" src={art.river} alt="" /> : <span className="mg-felucca-wind-sky" />}
          <span className="mg-felucca-wind-water" />
          <span className="mg-felucca-wind-boat" ref={boat}><MotorBoat /></span>
          <span className="mg-felucca-wind-wake" ref={wake}><span /><span /><span /></span>
          <span className="mg-felucca-wind-puff" ref={puff} />
          <span className="mg-felucca-wind-gust" ref={gust} data-surge={surging || undefined}><span /><span /><span /></span>
          <span className="mg-felucca-wind-line" ref={line} />
          <span className="mg-felucca-wind-hull" ref={hull} />
          <span className="mg-felucca-wind-mast" />
          <span className="mg-felucca-wind-pennant" data-pennant={pennant} />
          <span className="mg-felucca-wind-sail mg-play-object" ref={sailBox} data-sail={sail}><SailFigure sail={sail} /></span>
          <svg className="mg-felucca-wind-rope" viewBox="0 0 100 100" preserveAspectRatio="none" aria-hidden="true">
            {/* From the sail's corner down to the hands: sagging, then tight once hauled. */}
            <path d={hauled ? "M34 69 L 52 91" : "M34 69 Q 36 88, 52 89"} />
          </svg>
          <span className="mg-felucca-wind-heroine">{cast.heroine}</span>
          <span className="mg-felucca-wind-tiller" />
          <span className="mg-felucca-wind-hands mg-play-object" data-hauled={hauled || undefined}>
            <Hand side="left" />
            <Hand side="right" />
          </span>
          {taken && <span className="mg-felucca-wind-abbas" />}
          {scolded && <span className="mg-felucca-wind-say">{ABBAS_TAKE_JA}</span>}
        </span>
      </div>
    );
  }

  return {
    tuning: (params) => courseOf(params).tuning,
    rules: feluccaRulesFor(tuning),
    hintJa: "風の影が船に届く瞬間に「綱を引く」",
    actionJa: "綱を引く",
    actionHintJa: "右から水面を渡ってくる風の影（暗いさざ波）が、船のそばの点線に届くのに合わせて押します。旗だけ揺れる、途中で消える、ほかの船の波が来る、にはつられないでください。",
    practiceHintJa: "風の影が船に届く瞬間に「綱を引く」",
    practiceActionHintJa: "右から水面を渡ってくる風の影が、船のそばの点線に届くのに合わせて押します。",
    autoJa: "おまかせで綱を引いています",
    impactAt: ({ outcome, tapMs }, _still, params) => impactOf(outcome, tapMs, courseOf(params), tuning),
    endAt: ({ outcome, tapMs }, still, params) => endAtOf(outcome, tapMs, still, courseOf(params), tuning),
    Field: FeluccaWindField,
    // The dashed line on the water by the hull is the gauge (it brightens for whatever is about to reach the boat): no meter.
    Gauge: null,
  };
}

/** The haul as a cue_tap skin: its timing, rules, words and field. */
export const feluccaWindSkin = feluccaWindSkinFor(FELUCCA_TUNING);
