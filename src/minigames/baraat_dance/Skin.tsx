import { useEffect, useMemo, useRef, useState, type CSSProperties } from "react";
import { useMiniGameKit } from "../host/kit";
import { seededRandom } from "../host/seed";
import type { RhythmTapFieldProps, RhythmTapSkin } from "../engines/rhythm_tap/EnginePlay";
import { rhythmTapPerfect } from "../engines/rhythm_tap/engine";
import {
  BARAAT_GAME, BARAAT_WARMUP_GAME, baraatExtraTaps, baraatFeet, type BaraatGame, type BaraatOutcome, type BaraatParams, type BaraatPhrase,
} from "./rules";
import "./skin.css";
import { t } from "../../i18n";

// The baraat dance's field (a rhythm_tap skin): the procession's street over the scene, warm with the procession's lights;
// the band's drum at the bottom left, right over the lane's ring (one glance holds both), lighting on every beat (the
// count-in's four numbered on its face, the last two beats bigger); Kamla and the heroine dancing to it, a sway one way
// then the other with a dip on each beat; the player's raised hands going up with each tap (clapping along with the
// count-in too); a beat met rings the bangles and bursts over the drum, with a word for how (ぴったり, いいね) and the run
// of beats met from four on. Each phrase of the band is said a beat before it comes (round 3: 「ずらして」 for the 3-3-2
// groove, 「細かく」 for the burst, 「止まって！」 for the break, 「テンポが上がる！」, 「ラスト！」); at a rest the drum is
// silent, its stick up, and the dancers freeze with their arms up (a tap there: 「おっと！」; held: 「ピタッ！」). Mashing
// shows as it happens (group2 N6): from a beat's second extra tap, a beat met rings and bursts nothing, the hands go
// askew, and the dancers stagger into each other for a moment with 「もつれそう」 (rules.ts baraatFeet). With the use's art
// (`art.street`, `art.drummer` with `art.drummer_rest` for the rests, `art.kamla`, `art.heroine`, `art.hand`) those
// pictures take the drawn ones' places (Kamla's falls back to the speaker's figure). Practice's warm-up (rules.ts BARAAT_WARMUP_PHRASES) is the same field over its own beats:
// the drum's count of two and five even beats, so no phrase's word, no rest, no big beat and no line of hers; its words
// over the lane say only that.

/** How long the drum lights (and the dancers dip) on a beat; how long the hands stay up after a tap; a grade's word. */
const BEAT_MS = 140;
const HANDS_MS = 180;
const GRADE_MS = 360;
/** The dancers' stagger as the feet tangle, and its word (a little longer, to be read). */
const TANGLE_MS = 140;
const TANGLE_WORD_MS = 420;
/** A rest's freeze: from a little before it to a while after; the word for a rest tapped or held. */
const FREEZE_BEFORE_MS = 120;
const FREEZE_AFTER_MS = 320;
const REST_WORD_MS = 450;
/** A phrase's word shows from a beat before it until this long into it. */
const PHRASE_WORD_MS = 700;
/** The run of beats met that the field counts aloud (「4コンボ」). */
const RUN_FROM = 4;
/** The procession's lights over the dark street: how many. */
const LIGHTS = 6;
/** Her line as the band speeds up (the heroine's quick reaction). */
const HER_FASTER = t("わ、速くなる！");
/** What the field says as each phrase comes (none for the count-in and the first: the drum's count says it). */
const PHRASE_WORDS: Partial<Record<BaraatPhrase["name"], string>> = {
  chaal: t("ずらして"), burst: t("細かく"), break: t("止まって！"), faster: t("テンポが上がる！"), finale: t("ラスト！"),
};

/** The words over the lane and read out with 「踊る」: the story's dance's, and practice's warm-up's (its count and its beats only). */
const WORDS = {
  dance: {
    hintJa: t("太鼓が4つ数えたら、印が輪に重なるたびに「踊る」。棒の印（休み）では押さない"),
    actionHintJa: t("太鼓が鳴るたびに押します。最初の4つは数えるだけです。太鼓が止まる休み（レーンの棒の印）では押しません。拍の間に何度も押すと、足がもつれます。"),
  },
  warmup: {
    hintJa: t("太鼓が2つ数えたら、印が輪に重なるたびに「踊る」"),
    actionHintJa: t("太鼓が鳴るたびに押します。最初の2つは数えるだけです。拍の間に何度も押すと、足がもつれます。"),
  },
} as const;

/** The sounds of a play (definition `sounds`): the drum on every beat; the dancers' bangles on a beat met. */
const SOUNDS = { drum: "drum_beat", hit: "bangles_clink" } as const;

/** One of the player's raised hands (an open palm over a sleeve); the left one is this, mirrored. */
const Hand = () => (
  <svg viewBox="0 0 40 80" aria-hidden="true">
    <rect x="7" y="52" width="26" height="28" rx="4" fill="#e8e9ec" stroke="#24262b" strokeWidth="1.5" />
    <rect x="12" y="34" width="16" height="22" rx="5" fill="#c58b5c" stroke="#24262b" strokeWidth="1.5" />
    <rect x="9" y="20" width="22" height="22" rx="7" fill="#c58b5c" stroke="#24262b" strokeWidth="1.5" />
    {[9.5, 15, 20.5, 26].map((x) => <rect key={x} x={x} y={x === 9.5 || x === 26 ? 9 : 5} width="4.6" height="18" rx="2.3" fill="#c58b5c" stroke="#24262b" strokeWidth="1.2" />)}
    <rect x="1" y="22" width="5" height="15" rx="2.5" fill="#c58b5c" stroke="#24262b" strokeWidth="1.2" transform="rotate(-28 3.5 30)" />
  </svg>
);

/**
 * The dance's skin built from its game (the story's, or Debug's room's edited numbers: play.ts retune), or practice's
 * warm-up's (`words` its own).
 */
export function baraatSkinFor(game: BaraatGame, words: { hintJa: string; actionHintJa: string } = WORDS.dance): RhythmTapSkin<BaraatParams, BaraatOutcome> {
  const { tuning, countIn, numbers, sections, bigBeats } = game;
  const beatCount = tuning.beats.length;
  const rests = tuning.rests?.at ?? [];
  /** Every drum beat: the count-in, then the beats to dance (silent at the rests). */
  const drum = [...countIn, ...tuning.beats];
  const big = new Set(bigBeats.map((index) => index + countIn.length));
  /** A beat at the slower tempo (a phrase's word shows this long before it). */
  const quarter = 60000 / Math.max(1, numbers.bpm);
  const phraseWords = sections.flatMap((section) => {
    const word = PHRASE_WORDS[section.name];
    return word ? [{ word, from: section.startMs - quarter, to: section.startMs + PHRASE_WORD_MS, faster: section.name === "faster" }] : [];
  });
  const fasterAt = sections.find((section) => section.name === "faster")?.startMs ?? Number.POSITIVE_INFINITY;
  /** The last drum beat at or before `ms` (its index), or -1. */
  const lastBeat = (ms: number) => {
    let index = -1;
    while (index + 1 < drum.length && drum[index + 1] <= ms) index += 1;
    return index;
  };

  function BaraatField({ cast, art, seed, sound, vibrate, frames }: RhythmTapFieldProps<BaraatParams, BaraatOutcome>) {
    const [beat, setBeat] = useState(false);
    const [step, setStep] = useState<"l" | "r">("l");
    const [bigBeat, setBigBeat] = useState(false);
    const [count, setCount] = useState<number | null>(null);
    const [hands, setHands] = useState<"down" | "met" | "off">("down");
    const [grade, setGrade] = useState<{ kind: "perfect" | "good"; run: number; at: number } | null>(null);
    const [phrase, setPhrase] = useState<string | null>(null);
    const [freeze, setFreeze] = useState(false);
    const [restWord, setRestWord] = useState<"kept" | "fooled" | null>(null);
    const [tangle, setTangle] = useState<"l" | "r" | null>(null);
    const [tangleWord, setTangleWord] = useState(false);
    const [outcome, setOutcome] = useState<BaraatOutcome | null>(null);
    const drumFace = useRef<HTMLSpanElement>(null);
    const kit = useMiniGameKit();
    const live = useRef({ sound, vibrate, kit });
    live.current = { sound, vibrate, kit };
    // The procession's lights: where they hang and how they twinkle is looks only (from the seed).
    const lights = useMemo(() => {
      const random = seededRandom(seed);
      return Array.from({ length: LIGHTS }, (_, index) => ({
        x: 6 + (index / (LIGHTS - 1)) * 88 + (random() - 0.5) * 10,
        y: 8 + random() * 34,
        size: 26 + random() * 34,
        delay: Math.round(random() * 1600),
      }));
    }, [seed]);

    useEffect(() => {
      let rung = -1;
      let taps = 0;
      let hits = 0;
      let handsAt = Number.NEGATIVE_INFINITY;
      let handsMet = false;
      let gradeAt = Number.NEGATIVE_INFINITY;
      let strays = 0;
      let judgedRests = 0;
      let restAt = Number.NEGATIVE_INFINITY;
      let restKind: "kept" | "fooled" = "kept";
      /** When the dancers last staggered (the feet tangling), and which way. */
      let tangledAt = Number.NEGATIVE_INFINITY;
      let tangleSide: "l" | "r" = "r";
      let warned = false;
      /** The run of beats met with no tap beside them (a missed beat or an extra tap ends it: mashing is no run). */
      let run = 0;
      return frames(({ ms, record, summary, outcome: decided }) => {
        const { juice } = live.current.kit;
        const playing = summary.ended === null;
        const at = lastBeat(ms);
        // The drum plays on to the end of the play (not after it: the outcome shows); silent at a rest.
        if (at > rung && playing) {
          rung = at;
          live.current.sound(SOUNDS.drum);
        }
        setBeat(at >= 0 && ms - drum[at] < BEAT_MS && playing);
        setStep(at % 2 ? "r" : "l");
        setBigBeat(big.has(at) && playing);
        setCount(at >= 0 && at < countIn.length ? at + 1 : null);
        setPhrase(playing ? phraseWords.find((word) => ms >= word.from && ms < word.to)?.word ?? null : null);
        setFreeze(playing && rests.some((rest) => ms >= rest - FREEZE_BEFORE_MS && ms < rest + FREEZE_AFTER_MS));
        if (!warned && ms >= fasterAt && playing) {
          warned = true;
          live.current.kit.react("surprise", HER_FASTER);
        }
        // A rest judged: tapped (「おっと！」) or held (「ピタッ！」 and a ring on the drum).
        if (summary.rests.length > judgedRests) {
          judgedRests = summary.rests.length;
          restKind = summary.rests[judgedRests - 1];
          restAt = ms;
          if (restKind === "kept") juice.burst(drumFace.current, "ring", 0.6);
        }
        setRestWord(ms - restAt < REST_WORD_MS && playing ? restKind : null);
        // The player's hands: up with each tap (the count-in's clapping too), lit when it met a beat. A beat's second extra
        // tap (and on) tangles the feet: the dancers stagger.
        const feet = baraatFeet(record.taps, ms, tuning, numbers.tangleExtra);
        if (record.taps.length > taps) {
          taps = record.taps.length;
          handsAt = ms;
          handsMet = summary.hits > hits;
          if (feet.extra >= numbers.tangleExtra && playing) {
            tangledAt = ms;
            tangleSide = tangleSide === "l" ? "r" : "l";
          }
        }
        if (summary.strays > strays || summary.streak === 0) run = 0;
        strays = summary.strays;
        // A beat met: the bangles, a burst over the drum (a star right on it) and the drum pressed; the last big ones shake.
        // Met while the feet tangle (mashing): none of it, and the hands askew.
        const tangled = summary.hits > hits && feet.tangled;
        if (tangled) {
          run = 0;
          handsMet = false;
        }
        if (summary.hits > hits && !tangled) {
          run += summary.hits - hits;
          live.current.sound(SOUNDS.hit);
          const offset = summary.offsets[summary.offsets.length - 1];
          const kind = offset !== null && rhythmTapPerfect(tuning, offset) ? "perfect" : "good";
          gradeAt = ms;
          setGrade({ kind, run, at: summary.hits });
          juice.burst(drumFace.current, kind === "perfect" ? "star" : "ring", kind === "perfect" ? 0.9 : 0.7);
          juice.squash(drumFace.current, "press");
          const index = summary.judged.length - 1;
          if (bigBeats.includes(index)) {
            juice.shake(index === beatCount - 1 ? "m" : "s");
            live.current.vibrate("hit");
          }
        }
        hits = summary.hits;
        if (ms - gradeAt >= GRADE_MS) setGrade(null);
        setHands(ms - handsAt < HANDS_MS ? (handsMet ? "met" : "off") : "down");
        setTangle(ms - tangledAt < TANGLE_MS && playing ? tangleSide : null);
        setTangleWord(ms - tangledAt < TANGLE_WORD_MS && playing);
        setOutcome(decided);
      });
    }, [frames]);

    return (
      <div className="mg-baraat-dance" data-art-street={art.street ? true : undefined} data-beat={beat || undefined} data-step={step}
        data-big={bigBeat || undefined} data-freeze={freeze || undefined} data-tangle={tangle ?? undefined} data-outcome={outcome ?? undefined}>
        {art.street && <img className="mg-baraat-dance-backdrop mg-photo" src={art.street} alt="" />}
        <span className="mg-baraat-dance-lights" aria-hidden="true">
          {lights.map((light, index) => (
            <span key={index} style={{ left: `${light.x}%`, top: `${light.y}%`, width: light.size, height: light.size, "--mg-baraat-dance-twinkle": `${light.delay}ms` } as CSSProperties} />
          ))}
        </span>
        <span className="mg-baraat-dance-dancer mg-baraat-dance-kamla mg-play-object">
          <span>{art.kamla ? <img src={art.kamla} alt="" /> : cast.person}</span>
        </span>
        <span className="mg-baraat-dance-dancer mg-baraat-dance-heroine mg-play-object">
          <span>{art.heroine ? <img src={art.heroine} alt="" /> : cast.heroine}</span>
        </span>
        <span className="mg-baraat-dance-hands" data-hands={hands} data-art={art.hand ? true : undefined}>
          {[0, 1].map((index) => <span key={index}>{art.hand ? <img src={art.hand} alt="" /> : <Hand />}</span>)}
        </span>
        <span className="mg-baraat-dance-drummer mg-play-object" ref={drumFace} data-art={art.drummer ? true : undefined}>
          {art.drummer ? <>
            <img className="mg-baraat-dance-drummer-beat" src={art.drummer} alt="" />
            {art.drummer_rest && <img className="mg-baraat-dance-drummer-rest" src={art.drummer_rest} alt="" />}
          </> : <span className="mg-baraat-dance-drum"><span /></span>}
          {count !== null && <span className="mg-baraat-dance-count" key={count}>{count}</span>}
        </span>
        {grade && (
          <span className="mg-baraat-dance-grade" data-kind={grade.kind} key={grade.at}>
            {grade.kind === "perfect" ? t("ぴったり") : t("いいね")}
            {grade.run >= RUN_FROM && <small>{t("{run}コンボ", { run: grade.run })}</small>}
          </span>
        )}
        {restWord && !grade && <span className="mg-baraat-dance-grade" data-kind={restWord} data-testid="baraat-rest">{restWord === "kept" ? t("ピタッ！") : t("おっと！")}</span>}
        {phrase && <span className="mg-baraat-dance-faster" key={phrase} data-testid="baraat-phrase">{phrase}</span>}
        {tangleWord && <span className="mg-baraat-dance-tangle" data-testid="baraat-tangle">{t("もつれそう")}</span>}
      </div>
    );
  }

  return {
    tuning,
    rules: game.rules,
    hintJa: words.hintJa,
    actionJa: t("踊る"),
    actionHintJa: words.actionHintJa,
    autoJa: t("おまかせで踊っています"),
    stop: null,
    countIn,
    bigBeats,
    statusJa: (summary) => (summary.came > 0 ? t("のこり{count}拍", { count: beatCount - summary.came }) : ""),
    // Under the card's score (rules.ts): the extra taps, when there were any (why a dance with every beat met stumbled).
    detailJa: (summary) => {
      const extra = baraatExtraTaps(summary);
      return extra ? summary.fooled ? t("余分に押した {extra}回（休みで {fooled}回）", { extra, fooled: summary.fooled }) : t("余分に押した {extra}回", { extra }) : undefined;
    },
    endDelayMs: (_, still) => (still ? 300 : 600),
    Field: BaraatField,
  };
}

/** The baraat dance as a rhythm_tap skin: its beats, rules, words and field. */
export const baraatSkin = baraatSkinFor(BARAAT_GAME);
/** Practice's warm-up as a rhythm_tap skin: the same field over its few beats, its own words over the lane. */
export const baraatWarmupSkin = baraatSkinFor(BARAAT_WARMUP_GAME, WORDS.warmup);
