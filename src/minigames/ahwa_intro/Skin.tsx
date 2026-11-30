import { useEffect, useRef, useState } from "react";
import { SE_VOLUME } from "../../audio/se-rules";
import type { CueTapFieldProps, CueTapSkin } from "../engines/cue_tap/EnginePlay";
import type { CueTapTuning } from "../engines/cue_tap/engine";
import { useMiniGameKit } from "../host/kit";
import {
  AHWA_TUNING, AHWA_WARMUP_PLAN, ahwaPlan, ahwaRulesFor, isAhwaWarmup, type AhwaOutcome, type AhwaParams, type AhwaPlan, type AhwaTuning,
} from "./rules";
import "./skin.css";

// The café's field (a cue_tap skin): a table in a small alley café, seen from the player's seat. Karim's old radio stands in
// the middle; its little screen shows the music as a row of bars that rise with each beat. Karim sits on the left (the
// host's `cast.person`), the heroine on the right, a hand of each below the table's edge and the player's own in the
// middle; at the table behind the heroine a customer sits with his water pipe. The intro's fake-outs (rules.ts ahwaPlan):
// the heroine's hand starts up and comes down; the bars lie flat for a beat that does not come; the customer lifts a fist
// and coughs (a small word of his own); then the music comes back faster, Karim draws his breath (his shoulders lift),
// the bars thin and become one line: the voice. Karim's hand goes up with it, the heroine's a moment after, the player's
// at the tap.
//
// The host's flow (docs/13 2.6): the play ends as the field shows the outcome (the voice, the hands), with its juice and
// the heroine's face. No meter: the radio's screen and Karim's breath are the gauge. Practice (the tag's `warmup`) is a
// plain intro on the same table: a few beats, the voice; no fake-out, and she says nothing.

const clamp01 = (value: number) => Math.min(1, Math.max(0, value));
const BARS = 21;
/** A beat's bars fall away over this long (the first part, the phrase). */
const DECAY_MS = 450;
const PHRASE_DECAY_MS = 320;
/** The bars rise over this long into the hold before the voice; the held bars' height. */
const HELD = 0.34;
/** A tap far enough before the voice that the field does not wait for it. */
const FAR_EARLY_HOLD_MS = 900;

/** The sounds of a play (definition `sounds`): a beat's soft tick, the voice coming in, a hand going up. */
const SOUNDS = { beat: "ui_tap", voice: "clue_new", hand: "ui_tap" } as const;
const BEAT = { volume: SE_VOLUME.faint, rate: 0.7 } as const;

/** Her words while the play goes on (unvoiced). */
const FEINT_JA = "あ、今？";
const REST_JA = "……止まった？";
/** The customer's word. */
const COUGH_JA = "コホン";

/** The bars' relative heights for the `k`-th beat: a few mountains (never all alike). */
const shape = (index: number, k: number): number => 0.3 + 0.7 * Math.abs(Math.sin((index + 1) * 0.83 + k * 1.9));

/** What the field draws of a play: the story's intro (ahwaPlan) or practice's plain one. */
interface Course {
  tuning: CueTapTuning;
  beats: readonly number[];
  /** The phrase's beats (practice has none). */
  phrase: readonly number[];
  /** The bars lie flat from `show` until `until` (practice has none). */
  quiet: { show: number; until: number } | null;
  breath: number;
  thin: number;
  voice: number;
  karimUp: number;
  heroineUp: number;
  end: number;
  /** The fake-outs (practice has none). */
  plan: AhwaPlan | null;
}

function storyCourse(plan: AhwaPlan): Course {
  return {
    tuning: plan.tuning, beats: plan.beats, phrase: plan.phrase, quiet: { show: plan.rest.show, until: plan.resume }, breath: plan.breath, thin: plan.thin,
    voice: plan.voice, karimUp: plan.karimUp, heroineUp: plan.heroineUp, end: plan.script.end, plan,
  };
}

function warmupCourse(): Course {
  const w = AHWA_WARMUP_PLAN;
  return { tuning: w.tuning, beats: w.beats, phrase: [], quiet: null, breath: w.breath, thin: w.thin, voice: w.voice, karimUp: w.voice + 40, heroineUp: w.voice + 360, end: w.script.end, plan: null };
}
const WARMUP_COURSE = warmupCourse();

/** The height (0 to 1) of each bar at a time: the beats' mountains, the quiet, the held chord, the bars thinning into the line. */
function barsAt(ms: number, course: Course): number[] {
  if (ms >= course.voice) return Array.from({ length: BARS }, () => 0);
  const { quiet } = course;
  if (quiet && ms >= quiet.show && ms < quiet.until) return Array.from({ length: BARS }, () => 0.05);
  if (ms >= course.breath) {
    // Held: a low chord, then the bars gather into the line.
    const gather = clamp01((ms - course.thin) / (course.voice - course.thin));
    return Array.from({ length: BARS }, (_, index) => (0.05 + HELD * shape(index, 99)) * (1 - gather));
  }
  const inPhrase = course.phrase.length > 0 && quiet !== null && ms >= quiet.until;
  const beats = inPhrase ? course.phrase : course.beats;
  const decay = inPhrase ? PHRASE_DECAY_MS : DECAY_MS;
  let k = -1;
  for (const [index, at] of beats.entries()) if (ms >= at) k = index;
  if (k < 0) return Array.from({ length: BARS }, () => 0.05);
  const env = clamp01(1 - (ms - beats[k]) / decay);
  return Array.from({ length: BARS }, (_, index) => 0.05 + (inPhrase ? 0.95 : 0.8) * env * shape(index, k + (inPhrase ? 7 : 0)));
}

/** A hand, up or down (the shape is the same: a palm and four fingers and a thumb). */
function Hand() {
  return (
    <svg viewBox="0 0 34 48" className="mg-ahwa-intro-hand-figure" aria-hidden="true" focusable="false">
      <rect x={6} y={20} width={22} height={26} rx={8} className="mg-ahwa-intro-hand-shape" />
      {[7, 13, 19, 25].map((x, index) => <rect key={x} x={x} y={index === 1 || index === 2 ? 3 : 7} width={4.6} height={22} rx={2.3} className="mg-ahwa-intro-hand-shape" />)}
      <rect x={1} y={26} width={8} height={4.6} rx={2.3} transform="rotate(-24 5 28)" className="mg-ahwa-intro-hand-shape" />
    </svg>
  );
}

/** The customer at the next table: shoulders, a head, a water pipe; his fist at his mouth for the cough. */
function Customer() {
  return (
    <svg viewBox="0 0 60 70" className="mg-ahwa-intro-customer-figure" aria-hidden="true" focusable="false">
      <path d="M8 70 Q 10 40, 30 38 Q 50 40, 52 70 Z" className="mg-ahwa-intro-customer-body" />
      <circle cx={30} cy={24} r={11} className="mg-ahwa-intro-customer-head" />
      <path d="M19 20 Q 30 6, 41 20 Z" className="mg-ahwa-intro-customer-cap" />
      <path d="M44 52 Q 54 50, 56 36" className="mg-ahwa-intro-pipe" />
      <circle cx={31} cy={34} r={4.4} className="mg-ahwa-intro-fist" />
    </svg>
  );
}

/** Karim without a standing picture of his own (he has none yet): a waiter's shoulders and head, a cloth over his arm. */
function Waiter() {
  return (
    <svg viewBox="0 0 60 90" className="mg-ahwa-intro-waiter-figure" preserveAspectRatio="xMidYMax meet" aria-hidden="true" focusable="false">
      <path d="M6 90 Q 8 50, 30 46 Q 52 50, 54 90 Z" className="mg-ahwa-intro-customer-body" />
      <path d="M22 50 L 30 90 L 38 50 Z" className="mg-ahwa-intro-customer-cap" />
      <circle cx={30} cy={30} r={12} className="mg-ahwa-intro-customer-head" />
      <path d="M19 26 Q 30 10, 41 26 Q 30 20, 19 26 Z" className="mg-ahwa-intro-waiter-hair" />
    </svg>
  );
}

/** What the field shows when each outcome is decided: the stop, the burst at the radio's screen, the shake; and her face. */
const IMPACTS: Readonly<Record<AhwaOutcome, { stopMs?: number; burst?: { kind: "ring" | "splash" | "dust"; size: number }; shake?: "s" | "m"; react: "cheer" | "surprise" | "laugh" | "tease" }>> = {
  with_karim: { stopMs: 100, burst: { kind: "ring", size: 1.2 }, shake: "s", react: "cheer" },
  before_karim: { stopMs: 60, burst: { kind: "dust", size: 0.8 }, react: "surprise" },
  after_karim: { stopMs: 50, burst: { kind: "dust", size: 0.8 }, react: "laugh" },
  none: { react: "tease" },
};

/** Whether a hand is not up, half way (the heroine's feint), or up. */
type HandState = "down" | "half" | "up";

/** When the field shows the outcome (the play ends there). */
function impactOf(outcome: AhwaOutcome, tapMs: number | null, course: Course): number {
  if (tapMs === null) return course.end;
  // Far before the voice (a fake-out): the hand up alone is the whole of it; the music never gets there.
  if (outcome === "before_karim" && tapMs < course.voice - course.tuning.nearEarlyMs) return tapMs;
  return Math.max(tapMs, course.voice);
}

/** When the field has shown all of it (the end of the host's hold). */
function endAtOf(outcome: AhwaOutcome, tapMs: number | null, still: boolean, course: Course): number {
  const impact = impactOf(outcome, tapMs, course);
  if (outcome === "before_karim" && tapMs !== null && tapMs < course.voice - course.tuning.nearEarlyMs) return impact + (still ? 600 : FAR_EARLY_HOLD_MS);
  return impact + (still ? 500 : 900);
}

/** The skin with a tuning (the story's; Debug's room plays an edited one: play.ts retune). Practice's intro with either. */
export function ahwaIntroSkinFor(tuning: AhwaTuning): CueTapSkin<AhwaParams, AhwaOutcome> {
  const plan = ahwaPlan(tuning);
  const story = storyCourse(plan);
  const courseOf = (params: AhwaParams): Course => (isAhwaWarmup(params) ? WARMUP_COURSE : story);

  function AhwaIntroField({ params, still, art, cast, sound, vibrate, frames }: CueTapFieldProps<AhwaParams, AhwaOutcome>) {
    const course = courseOf(params);
    const bars = useRef<(HTMLSpanElement | null)[]>([]);
    const voiceLine = useRef<HTMLSpanElement>(null);
    const screen = useRef<HTMLSpanElement>(null);
    const [handKarim, setHandKarim] = useState<HandState>("down");
    const [handHeroine, setHandHeroine] = useState<HandState>("down");
    const [handYou, setHandYou] = useState<HandState>("down");
    const [customer, setCustomer] = useState<"idle" | "lift" | "cough">("idle");
    const [breathing, setBreathing] = useState(false);
    const [voiced, setVoiced] = useState(false);
    const kit = useMiniGameKit();
    const live = useRef({ sound, vibrate, kit });
    live.current = { sound, vibrate, kit };
    useEffect(() => {
      const fake = course.plan;
      let shownKarim: HandState = "down";
      let shownHeroine: HandState = "down";
      let shownYou: HandState = "down";
      let shownCustomer: "idle" | "lift" | "cough" = "idle";
      let shownBreath = false;
      let shownVoice = false;
      let beatIndex = -1;
      let phraseIndex = -1;
      let called = false;
      let silenced = false;
      let struck = false;
      let youUp = false;
      return frames(({ ms, tapMs, outcome, impactAt }) => {
        const { juice } = live.current.kit;
        const hands = (next: HandState, shown: HandState, set: (state: HandState) => void) => { if (next !== shown) set(next); return next; };
        // The music: a soft tick on each beat, the bars' heights from the course.
        const beatNow = course.beats.filter((at) => ms >= at).length - 1;
        if (beatNow > beatIndex) { beatIndex = beatNow; live.current.sound(SOUNDS.beat, BEAT); }
        const phraseNow = course.phrase.filter((at) => ms >= at).length - 1;
        if (phraseNow > phraseIndex) { phraseIndex = phraseNow; live.current.sound(SOUNDS.beat, BEAT); }
        const heights = barsAt(ms, course);
        for (const [index, bar] of bars.current.entries()) if (bar) bar.style.transform = `scaleY(${heights[index]})`;
        // The voice: the bars have gathered into one line, which then wavers.
        const line = voiceLine.current;
        if (line) {
          const gather = clamp01((ms - course.thin) / (course.voice - course.thin));
          line.style.opacity = `${ms >= course.voice ? 1 : gather * 0.6}`;
          line.style.transform = ms >= course.voice ? `scaleY(${1 + 1.4 * Math.abs(Math.sin((ms - course.voice) / 85))})` : "scaleY(1)";
        }
        if (!shownVoice && ms >= course.voice) {
          shownVoice = true;
          setVoiced(true);
          live.current.sound(SOUNDS.voice, { volume: SE_VOLUME.normal });
        }
        // Karim draws his breath (his shoulders lift) from the tell until the voice.
        const breath = ms >= course.breath && ms < course.voice;
        if (breath !== shownBreath) { shownBreath = breath; setBreathing(breath); }
        // The hands: Karim's and the heroine's with the voice (hers after his; her feint lifts it half way and lets it fall), the player's at the tap.
        const heroineNext: HandState = ms >= course.heroineUp ? "up" : fake && ms >= fake.feint.start && ms < fake.feint.end ? "half" : "down";
        shownKarim = hands(ms >= course.karimUp ? "up" : "down", shownKarim, setHandKarim);
        shownHeroine = hands(heroineNext, shownHeroine, setHandHeroine);
        shownYou = hands(tapMs !== null && ms >= tapMs ? "up" : "down", shownYou, setHandYou);
        if (tapMs !== null && !youUp && ms >= tapMs) {
          youUp = true;
          live.current.vibrate("tap");
          live.current.sound(SOUNDS.hand, { volume: SE_VOLUME.normal });
        }
        // The customer: the fist lifts (the tell), the cough, then he is done.
        if (fake) {
          const next = ms >= fake.cough.at && ms < fake.cough.end ? "cough" : ms >= fake.cough.show && ms < fake.cough.at ? "lift" : "idle";
          if (next !== shownCustomer) { shownCustomer = next; setCustomer(next); }
          // Her small words, once, if the player has not tapped.
          if (!called && tapMs === null && ms >= fake.feint.start + 100) { called = true; live.current.kit.react("surprise", FEINT_JA); }
          if (!silenced && tapMs === null && ms >= fake.rest.at) { silenced = true; live.current.kit.react("tease", REST_JA); }
        }
        // The moment the field shows the outcome (the engine ends the play in this frame): its juice, and her face.
        if (outcome && impactAt !== null && ms >= impactAt && !struck) {
          struck = true;
          const it = IMPACTS[outcome];
          if (it.stopMs) juice.hitStop(it.stopMs, screen.current);
          if (it.burst) juice.burst(screen.current, it.burst.kind, it.burst.size);
          if (it.shake) juice.shake(it.shake);
          if (outcome === "with_karim") live.current.vibrate("hit");
          live.current.kit.react(it.react);
        }
      });
    }, [frames, still, course]);
    const setBar = (index: number) => (element: HTMLSpanElement | null) => { bars.current[index] = element; };
    return (
      <div className="mg-ahwa-intro" data-art-lane={art.lane ? true : undefined} data-still={still || undefined}>
        {art.lane ? <img className="mg-ahwa-intro-backdrop mg-photo" src={art.lane} alt="" /> : <span className="mg-ahwa-intro-wall" />}
        <span className="mg-ahwa-intro-customer" data-state={customer}><Customer /></span>
        {customer === "cough" && <span className="mg-ahwa-intro-say">{COUGH_JA}</span>}
        <span className="mg-ahwa-intro-radio mg-play-object" data-voiced={voiced || undefined}>
          <span className="mg-ahwa-intro-grille" />
          <span className="mg-ahwa-intro-screen" ref={screen}>
            <span className="mg-ahwa-intro-bars">
              {Array.from({ length: BARS }, (_, index) => <span key={index} ref={setBar(index)} className="mg-ahwa-intro-bar" />)}
            </span>
            <span className="mg-ahwa-intro-voice" ref={voiceLine} />
          </span>
          <span className="mg-ahwa-intro-knob mg-ahwa-intro-knob-0" />
          <span className="mg-ahwa-intro-knob mg-ahwa-intro-knob-1" />
        </span>
        <span className="mg-ahwa-intro-karim" data-breath={breathing || undefined}>{cast.person ?? <Waiter />}</span>
        <span className="mg-ahwa-intro-heroine">{cast.heroine}</span>
        <span className="mg-ahwa-intro-table" />
        <span className="mg-ahwa-intro-glass mg-ahwa-intro-glass-0" />
        <span className="mg-ahwa-intro-glass mg-ahwa-intro-glass-1" />
        <span className="mg-ahwa-intro-hand mg-ahwa-intro-hand-karim" data-hand={handKarim}><Hand /></span>
        <span className="mg-ahwa-intro-hand mg-ahwa-intro-hand-heroine" data-hand={handHeroine}><Hand /></span>
        <span className="mg-ahwa-intro-hand mg-ahwa-intro-hand-you mg-play-object" data-hand={handYou}><Hand /></span>
      </div>
    );
  }

  return {
    tuning: (params) => courseOf(params).tuning,
    rules: ahwaRulesFor(tuning),
    hintJa: "歌い出しの瞬間に「手を上げる」",
    actionJa: "手を上げる",
    actionHintJa: "ラジオの画面の波が一本の細い線になって歌が入る瞬間、カリームが息を吸ったすぐ後に押します。前奏の休み、彼女の手、隣の卓の咳払い、にはつられないでください。",
    practiceHintJa: "歌い出しの瞬間に「手を上げる」",
    practiceActionHintJa: "ラジオの画面の波が一本の細い線になって歌が入る瞬間に押します。",
    autoJa: "おまかせで手を上げています",
    impactAt: ({ outcome, tapMs }, _still, params) => impactOf(outcome, tapMs, courseOf(params)),
    endAt: ({ outcome, tapMs }, still, params) => endAtOf(outcome, tapMs, still, courseOf(params)),
    Field: AhwaIntroField,
    // The radio's screen and Karim's breath are the gauge: no meter.
    Gauge: null,
  };
}

/** The intro as a cue_tap skin: its timing, rules, words and field. */
export const ahwaIntroSkin = ahwaIntroSkinFor(AHWA_TUNING);
