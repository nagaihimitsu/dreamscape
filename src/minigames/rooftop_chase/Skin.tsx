import { useEffect, useRef, useState } from "react";
import { SE_VOLUME } from "../../audio/se-rules";
import type { CueTapFieldProps, CueTapSkin } from "../engines/cue_tap/EnginePlay";
import type { CueTapTuning } from "../engines/cue_tap/engine";
import { useMiniGameKit } from "../host/kit";
import {
  ROOFTOP_TUNING, ROOFTOP_WARMUP_PLAN, rooftopPlan, rooftopRulesFor, isRooftopWarmup,
  type RooftopOutcome, type RooftopParams, type RooftopPlan, type RooftopTuning,
} from "./rules";
import "./skin.css";

// The rooftop chase's field (a cue_tap skin): the roofs of Khan el-Khalili at dusk, seen from the side. The player (a grey
// runner) and the heroine with the carved boat under her arm run to the right; Musa follows on the left. The roofs scroll
// past: the small gaps are hopped as they come, a satellite dish flashes, a water tank stands where the next gap would be,
// a laundry line hangs across the way (they duck); then Musa calls out and they speed up toward the last, widest gap over
// the lantern-lit alley (rules.ts rooftopPlan). A dashed line at the near edge of the big gap marks where the front foot
// must be; it brightens as the edge comes. One tap jumps: a long clean jump, a scramble at the far edge with her hand, or
// (far off, or none) she spots a stair door beside them and pulls the player through it.
//
// The host's flow (docs/13 2.6): the play ends as the field shows the outcome (the landing, or the door), with its juice and
// her face. No meter: the dashed line is the gauge. Practice (the tag's `warmup`) draws one plain gap: no hops, no dish, no
// tank, no laundry, no Musa, nothing said.

const clamp01 = (value: number) => Math.min(1, Math.max(0, value));

/** In percent of the field: where the front foot is, the roof's top, the gaps' widths. */
const RUNNER_X = 34;
const ROOF_TOP = 30;
const SMALL_GAP = 4;
const BIG_GAP = 18;
/** The pace so far (percent of the field's width per ms). */
const PACE = 0.03;
/** A small hop: its length and height; the big jump: its height, and how far a clean one lands past the far edge. */
const HOP_MS = 440;
const HOP_HIGH = 9;
const JUMP_HIGH = 20;
const CLEAN_ON = 6;
/** The dashed line brightens over this long before the edge. */
const LINE_GLOW_MS = 500;

/** What the field draws of a play: the story's roofs (rooftopPlan) or practice's plain gap. */
interface Course {
  tuning: CueTapTuning;
  edge: number;
  end: number;
  /** How far the roofs have scrolled by `ms` (percent of the field's width), before any stop. */
  at(ms: number): number;
  /** The pace after the surge (or the pace). */
  fast: number;
  plan: RooftopPlan | null;
}

function storyCourse(plan: RooftopPlan, t: RooftopTuning): Course {
  const fast = (PACE * t.paceMs) / Math.max(1, t.surgeMs);
  return {
    tuning: plan.tuning, edge: plan.edge, end: plan.script.end, fast, plan,
    at: (ms) => (ms <= plan.surge ? PACE * ms : PACE * plan.surge + fast * (ms - plan.surge)),
  };
}
const WARMUP_COURSE: Course = {
  tuning: ROOFTOP_WARMUP_PLAN.tuning, edge: ROOFTOP_WARMUP_PLAN.edge, end: ROOFTOP_WARMUP_PLAN.script.end, fast: PACE, plan: null, at: (ms) => PACE * ms,
};

/** Whether the jump crosses the gap (a clean escape or a close call). */
const crosses = (outcome: RooftopOutcome | null) => outcome === "clean_escape" || outcome === "close_call";

/** The big jump of a tap: where it starts (scrolled), how far it goes, how long it takes. */
function jumpOf(course: Course, tapMs: number, outcome: RooftopOutcome) {
  const from = Math.min(course.at(tapMs), course.at(course.edge));
  const to = course.at(course.edge) + BIG_GAP + (outcome === "clean_escape" ? CLEAN_ON : 1);
  return { from, to, ms: Math.max(420, (to - from) / course.fast) };
}

/** When the field shows each outcome (the play ends there). */
function impactOf(outcome: RooftopOutcome, tapMs: number | null, course: Course, t: RooftopTuning): number {
  if (tapMs === null) return course.end;
  if (crosses(outcome)) return tapMs + jumpOf(course, tapMs, outcome).ms;
  // Far too early: she pulls the player aside (by the edge at the latest); far too late: at once, from the edge.
  return tapMs < course.edge ? Math.max(tapMs + 120, Math.min(tapMs + t.pullMs, course.edge)) : tapMs;
}

/** When the field has shown all of it (the end of the host's hold). */
function endAtOf(outcome: RooftopOutcome, tapMs: number | null, still: boolean, course: Course, t: RooftopTuning): number {
  return impactOf(outcome, tapMs, course, t) + (still ? 450 : outcome === "clean_escape" ? 900 : 800);
}

/** What the runners do: run, stopped at the edge (teetering), across (landed well or scrambling), or pulled to the stair door. */
type Pose = "run" | "teeter" | "landed" | "scramble" | "pulled";

/** The sounds of a play (definition `sounds`): a foot on a small hop's landing, the laundry's flap, the landing, the stair door. */
const SOUNDS = { step: "footstep", cloth: "cloth_flap", land: "impact_thud", door: "door_open" } as const;

/** The moment the field shows each outcome: the burst, the shake; and the heroine's face. */
const IMPACTS: Readonly<Record<RooftopOutcome, { burst?: "dust" | "ring"; shake?: "s" | "m"; react: "cheer" | "surprise" | "tease" }>> = {
  clean_escape: { burst: "ring", shake: "s", react: "cheer" },
  close_call: { burst: "dust", shake: "m", react: "surprise" },
  her_shortcut: { react: "tease" },
};

/** Musa's words (unvoiced): his call as they speed up, and at the end by the outcome. */
const MUSA_CALL_JA = "お待ちください！";
const MUSA_END_JA: Record<RooftopOutcome, string> = { clean_escape: "……お見事です", close_call: "おっと……！", her_shortcut: "……あれ？" };
/** Her words while they run (unvoiced): at the tank, the laundry, and as they speed up. */
const TANK_JA = "回って！";
const LAUNDRY_JA = "頭、下げて！";
const SURGE_JA = "次、大きいよ！";

/** A runner drawn in grey (the player, and Musa without his picture). */
function Runner({ className }: { className: string }) {
  return (
    <svg viewBox="0 0 40 60" className={className} aria-hidden="true">
      <circle cx="22" cy="9" r="7" className="mg-rooftop-chase-figure-head" />
      <path d="M20 17 L 16 36 L 26 50 M 16 36 L 8 52 M 19 22 L 30 30 M 19 22 L 8 28" className="mg-rooftop-chase-figure-limb" />
    </svg>
  );
}

/** The carved boat under her arm (its sail up). */
function SmallBoat() {
  return (
    <svg viewBox="0 0 40 30" className="mg-rooftop-chase-boat" aria-hidden="true">
      <path d="M2 20 Q 8 28, 20 28 Q 32 28, 38 19 L 34 21 Q 20 24, 6 21 Z" className="mg-rooftop-chase-boat-hull" />
      <path d="M20 22 L 20 2" className="mg-rooftop-chase-boat-mast" />
      <path d="M21 4 L 32 18 L 21 19 Z" className="mg-rooftop-chase-boat-sail" />
    </svg>
  );
}

/** The skin with a tuning (the story's; Debug's room plays an edited one: play.ts retune). Practice's gap with either. */
export function rooftopChaseSkinFor(tuning: RooftopTuning): CueTapSkin<RooftopParams, RooftopOutcome> {
  const plan = rooftopPlan(tuning);
  const story = storyCourse(plan, tuning);
  const courseOf = (params: RooftopParams): Course => (isRooftopWarmup(params) ? WARMUP_COURSE : story);

  /** The gaps of a course in world places (percent from the field's left at the start): the small ones, then the big one. */
  const gapsOf = (course: Course) => {
    const small = course.plan ? course.plan.hops.map((hop) => RUNNER_X - 2 + course.at(hop) - SMALL_GAP / 2) : [];
    return { small, big: RUNNER_X + course.at(course.edge) };
  };

  function RooftopChaseField({ params, still, cast, sound, vibrate, frames }: CueTapFieldProps<RooftopParams, RooftopOutcome>) {
    const course = courseOf(params);
    const fake = course.plan;
    const gaps = gapsOf(course);
    const world = useRef<HTMLSpanElement>(null);
    const runners = useRef<HTMLSpanElement>(null);
    const musa = useRef<HTMLSpanElement>(null);
    const line = useRef<HTMLSpanElement>(null);
    const dish = useRef<HTMLSpanElement>(null);
    const [pose, setPose] = useState<Pose>("run");
    const [ducking, setDucking] = useState(false);
    const [musaSays, setMusaSays] = useState<string | null>(null);
    const kit = useMiniGameKit();
    const live = useRef({ sound, vibrate, kit });
    live.current = { sound, vibrate, kit };
    useEffect(() => {
      let shownPose: Pose = "run";
      let shownDuck = false;
      let struck = false;
      let jumped = false;
      let flapped = false;
      let called = false;
      const said = new Set<string>();
      const stepped = new Set<number>();
      const showPose = (next: Pose) => { if (next !== shownPose) { shownPose = next; setPose(next); } };
      const showDuck = (next: boolean) => { if (next !== shownDuck) { shownDuck = next; setDucking(next); } };
      const say = (key: string, kind: "surprise" | "tease", words: string) => {
        if (said.has(key)) return;
        said.add(key);
        live.current.kit.react(kind, words);
      };
      return frames(({ ms, tapMs, outcome, impactAt }) => {
        const { juice } = live.current.kit;
        const tapped = tapMs !== null && ms >= tapMs;
        const across = tapped && crosses(outcome);
        const stopped = tapped && !across;
        // The roofs' scroll: on with the run, stopped at the edge (no jump yet), across with the jump, or where a far tap stopped them.
        let scrolled = Math.min(course.at(ms), course.at(course.edge));
        let lift = 0;
        if (across && outcome) {
          const jump = jumpOf(course, tapMs!, outcome);
          const p = clamp01((ms - tapMs!) / jump.ms);
          scrolled = jump.from + (jump.to - jump.from) * p;
          lift = Math.sin(Math.PI * p) * JUMP_HIGH;
          if (!jumped) {
            jumped = true;
            live.current.vibrate("tap");
          }
        } else if (stopped) {
          scrolled = Math.min(course.at(tapMs!), course.at(course.edge));
          // A far-early tap: a useless little hop, then she has the player's arm.
          lift = Math.sin(Math.PI * clamp01((ms - tapMs!) / 300)) * (tapMs! < course.edge ? HOP_HIGH / 2 : 0);
        } else if (fake) {
          // The small hops as they come (only while running).
          for (const hop of fake.hops) {
            const p = (ms - (hop - HOP_MS / 2)) / HOP_MS;
            if (p >= 0 && p <= 1) lift = Math.sin(Math.PI * p) * HOP_HIGH;
            if (ms >= hop + HOP_MS / 2 && !stepped.has(hop)) {
              stepped.add(hop);
              live.current.sound(SOUNDS.step, { volume: SE_VOLUME.soft });
            }
          }
        }
        if (world.current) world.current.style.transform = `translateX(${-scrolled}%)`;
        if (runners.current) runners.current.style.bottom = `${ROOF_TOP + lift}%`;
        // The pose: stopped at the edge with no jump, across once landed, pulled once she has the arm.
        if (outcome === "her_shortcut" && impactAt !== null && ms >= impactAt - 200) showPose("pulled");
        else if (across && outcome && ms >= impactAt!) showPose(outcome === "clean_escape" ? "landed" : "scramble");
        else if (!across && (stopped || ms >= course.edge)) showPose("teeter");
        // Ducking under the laundry as it passes overhead.
        showDuck(fake !== null && !stopped && Math.abs(ms - fake.laundry) < 260);
        if (fake && !flapped && ms >= fake.laundry && !stopped) {
          flapped = true;
          live.current.sound(SOUNDS.cloth, { volume: SE_VOLUME.soft });
        }
        // The dish's flash (the feint).
        dish.current?.toggleAttribute("data-glint", fake !== null && ms >= fake.glint && ms < fake.glint + tuning.glintMs);
        // Musa: gaining from the left; at the edge once they are across.
        if (musa.current) {
          const edgeOnScreen = RUNNER_X + course.at(course.edge) - scrolled;
          musa.current.style.left = `${Math.min(-12 + 30 * clamp01(ms / course.edge), edgeOnScreen - 10)}%`;
        }
        // The dashed line at the edge brightens as it comes.
        if (line.current) line.current.style.opacity = `${0.45 + 0.55 * clamp01((ms - (course.edge - LINE_GLOW_MS)) / LINE_GLOW_MS)}`;
        // Her words and Musa's call (the story only, and not once the jump is spent).
        if (fake && tapMs === null) {
          if (ms >= fake.tank - tuning.tankTellMs + 300) say("tank", "surprise", TANK_JA);
          if (ms >= fake.laundry - tuning.laundryTellMs + 300) say("laundry", "surprise", LAUNDRY_JA);
          if (ms >= fake.surge) say("surge", "tease", SURGE_JA);
        }
        if (fake && !called && ms >= fake.surge) {
          called = true;
          setMusaSays(MUSA_CALL_JA);
        }
        // The moment the field shows the outcome (the engine ends the play in this frame): its juice, and her face.
        if (outcome && impactAt !== null && ms >= impactAt && !struck) {
          struck = true;
          const it = IMPACTS[outcome];
          if (it.burst) juice.burst(runners.current, it.burst, 1);
          if (it.shake && !still) juice.shake(it.shake);
          if (crosses(outcome)) {
            live.current.sound(SOUNDS.land, { volume: outcome === "clean_escape" ? SE_VOLUME.full : SE_VOLUME.normal });
            juice.squash(runners.current, "land");
            live.current.vibrate("hit");
          } else live.current.sound(SOUNDS.door);
          if (fake) setMusaSays(MUSA_END_JA[outcome]);
          live.current.kit.react(it.react);
        }
      });
    }, [frames, still, course]);
    return (
      <div className="mg-rooftop-chase" data-still={still || undefined} data-pose={pose} data-duck={ducking || undefined}>
        <span className="mg-rooftop-chase-sky" />
        <span className="mg-rooftop-chase-skyline" />
        <span className="mg-rooftop-chase-world" ref={world}>
          {/* The roofs between the gaps, and the far roof beyond the big one. */}
          {[-40, ...gaps.small.map((at) => at + SMALL_GAP)].map((from, index) => {
            const to = index < gaps.small.length ? gaps.small[index] : gaps.big;
            return <span key={from} className="mg-rooftop-chase-roof" style={{ left: `${from}%`, width: `${to - from}%` }} />;
          })}
          <span className="mg-rooftop-chase-roof mg-rooftop-chase-roof-far" style={{ left: `${gaps.big + BIG_GAP}%`, width: "300%" }} />
          {gaps.small.map((at) => <span key={at} className="mg-rooftop-chase-gap" style={{ left: `${at}%`, width: `${SMALL_GAP}%` }} />)}
          <span className="mg-rooftop-chase-alley" style={{ left: `${gaps.big}%`, width: `${BIG_GAP}%` }}>
            <span className="mg-rooftop-chase-lanterns" />
            <span className="mg-rooftop-chase-lanterns mg-rooftop-chase-lanterns-low" />
          </span>
          <span className="mg-rooftop-chase-line" ref={line} style={{ left: `${gaps.big}%` }} />
          {fake && (
            <>
              <span className="mg-rooftop-chase-dish" ref={dish} style={{ left: `${RUNNER_X + course.at(fake.glint) + 26}%` }} />
              <span className="mg-rooftop-chase-tank" style={{ left: `${RUNNER_X - 6 + course.at(fake.tank)}%` }} />
              <span className="mg-rooftop-chase-laundry" style={{ left: `${RUNNER_X - 10 + course.at(fake.laundry)}%` }}><span /><span /><span /></span>
            </>
          )}
        </span>
        {fake && (
          <span className="mg-rooftop-chase-musa" ref={musa} data-figure={cast.person ? "cast" : "drawn"}>
            {cast.person ?? <Runner className="mg-rooftop-chase-figure mg-rooftop-chase-figure-musa" />}
          </span>
        )}
        {fake && musaSays && <span className="mg-rooftop-chase-say" key={musaSays}>{musaSays}</span>}
        <span className="mg-rooftop-chase-door" data-open={pose === "pulled" || undefined} />
        <span className="mg-rooftop-chase-runners mg-play-object" ref={runners}>
          <span className="mg-rooftop-chase-heroine">{cast.heroine}<SmallBoat /></span>
          <Runner className="mg-rooftop-chase-figure mg-rooftop-chase-figure-player" />
        </span>
      </div>
    );
  }

  return {
    tuning: (params) => courseOf(params).tuning,
    rules: rooftopRulesFor(tuning),
    hintJa: "大きな隙間の点線に足が届く瞬間に「跳ぶ」",
    actionJa: "跳ぶ",
    actionHintJa: "屋根の上を走っています。小さな隙間は自動で跳びます。最後の大きな隙間の手前の点線に足が届くのに合わせて押します。アンテナの光、給水タンク、洗濯ひもでは跳ばないでください。ムーサが呼ぶと、走るのが速くなります。",
    practiceHintJa: "隙間の点線に足が届く瞬間に「跳ぶ」",
    practiceActionHintJa: "屋根の上を走っています。隙間の手前の点線に足が届くのに合わせて押します。",
    autoJa: "おまかせで跳んでいます",
    impactAt: ({ outcome, tapMs }, _still, params) => impactOf(outcome, tapMs, courseOf(params), tuning),
    endAt: ({ outcome, tapMs }, still, params) => endAtOf(outcome, tapMs, still, courseOf(params), tuning),
    Field: RooftopChaseField,
    // The dashed line at the edge is the gauge (it brightens as the edge comes): no meter.
    Gauge: null,
  };
}

/** The jump as a cue_tap skin: its timing, rules, words and field. */
export const rooftopChaseSkin = rooftopChaseSkinFor(ROOFTOP_TUNING);
