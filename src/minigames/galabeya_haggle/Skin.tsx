import { useEffect, useRef, useState } from "react";
import { SE_VOLUME } from "../../audio/se-rules";
import type { StepPickFieldProps, StepPickSkin, StepPickView } from "../engines/step_pick/EnginePlay";
import { seededRandom } from "../host/seed";
import { GALABEYA_GAME, GALABEYA_PRICES, type GalabeyaGame, type GalabeyaLook, type GalabeyaOutcome, type GalabeyaParams } from "./rules";
import "./skin.css";

// The white galabeya's haggle (a step_pick skin with moods): Luxor's cloth stall seen from the front. The white gown hangs in
// the middle; the seller stands on the right (his picture, or a drawn face), the heroine on the left, looking at him from the
// side; over them the three counters as hanging tags, the one on show large, the passed ones struck out, the coming ones
// faint. The play is read from her, not from him: she winks (a badge by her face lights up, her picture leans in) just
// before his small real sigh, which is the moment a push lands. His folding, his big stage sigh with a hand on his chest (no
// wink came) and her wink itself are the moments a push bounces; at the middle counter he turns to the shelf (a bluff: a
// push calls it). His words follow his look; the band shows the counter on show only, never his mood. With less motion
// the poses are still (no bob, lean or sway). A screen reader hears what is happening (his look, her wink) in a live line.

type FieldProps = StepPickFieldProps<GalabeyaParams, GalabeyaOutcome>;
const SOUNDS = { page: "ui_page", push: "ui_tap", flap: "cloth_flap" } as const;
/** What a push did (his answer) stays at least this long over his routine's next look. */
export const GALABEYA_SAY_MS = 1200;

/** His words for each look, and the ones when a push bounced (by the look it bounced on). */
const LOOK_WORDS: Record<GalabeyaLook, string> = {
  fold: "（布を、たたむ）", stage: "はあぁぁ……！", wink: "（……）", sigh: "……はあ", shelf: "（奥の棚を、ごそごそ）", settle: "七百。……包もう",
};
const BOUNCE_WORDS: Record<GalabeyaLook, readonly string[]> = {
  fold: ["今は、布の番だ", "待ちな。たたんでるんだ"],
  stage: ["ため息は、安くないぞ", "そんなに大げさに困ってないよ"],
  wink: ["ん？　もう少し待ちな", "せっかちだな"],
  sigh: [],
  shelf: [],
  settle: ["もう下げない。七百だ"],
};
const pick = <T,>(list: readonly T[], seed: number, index: number): T => list[Math.floor(seededRandom(seed * 31 + index)() * list.length)];

/** His look now (the stretch's, or none once decided). */
const lookOf = (view: StepPickView<GalabeyaOutcome>): GalabeyaLook | null => (view.ending ? null : (view.mood?.look as GalabeyaLook | undefined) ?? null);

/**
 * His words now: how it ended, what his last answer to a push was (kept a while), else his look's.
 * The look a bounced push landed on is read from the mood at that push, which the engine does not keep: it is the look on
 * show when the answer is shown (a push lasts longer than a tap, so the answer is the look of the moment it came).
 */
export function galabeyaCallJa(view: StepPickView<GalabeyaOutcome>, seed: number, holding: boolean, bouncedOn: GalabeyaLook | null): string {
  if (view.ending && view.ending.kind !== "take") return "……お嬢さんと話そうか";
  if (view.ending) return "七百。白は売れ残る色だからな";
  const look = lookOf(view);
  if (holding && view.lastPush === "bounced" && bouncedOn) {
    const list = BOUNCE_WORDS[bouncedOn];
    if (list.length) return pick(list, seed, view.pushes);
  }
  if (holding && view.lastPush === "called") return "お、おい、棚は見てないぞ";
  if (holding && view.lastPush === "landed") return view.step >= GALABEYA_PRICES.length - 1 ? "……七百だ。七百で、いい" : "……仕方ない。まけよう";
  return look ? LOOK_WORDS[look] : "";
}

/** What a screen reader hears of the stall (never on show): his look, and her wink. */
const LOOK_JA: Record<GalabeyaLook, string> = {
  fold: "主人：布をたたんでいる", stage: "主人：大きなため息をついて、胸に手を当てた", wink: "彼女：目配せした", sigh: "主人：小さく息を吐いた",
  shelf: "主人：奥の棚のほうを向いた", settle: "主人：もう下げないと言っている",
};

/** A drawn seller's face when his picture is not there (grey, as every person without a picture is). */
function DrawnSeller() {
  return (
    <svg viewBox="0 0 80 100" className="mg-galabeya-haggle-drawn" aria-hidden="true">
      <circle cx="40" cy="38" r="24" className="mg-galabeya-haggle-drawn-face" />
      <path d="M16 36 Q 40 6, 64 36 Q 40 24, 16 36 Z" className="mg-galabeya-haggle-drawn-hair" />
      <path d="M18 48 Q 40 82, 62 48 Q 40 62, 18 48 Z" className="mg-galabeya-haggle-drawn-hair" />
      <rect x="14" y="62" width="52" height="38" rx="14" className="mg-galabeya-haggle-drawn-body" />
    </svg>
  );
}

/** The white gown on its hanger: white and grey only, a white thread of embroidery at its neck. */
function Gown() {
  return (
    <svg viewBox="0 0 100 130" className="mg-galabeya-haggle-gown mg-play-object" aria-hidden="true">
      <path d="M50 4 L50 14 M50 14 Q 30 20, 8 30 L 2 60 L 18 64 L 22 50 L 20 124 L 80 124 L 78 50 L 82 64 L 98 60 L 92 30 Q 70 20, 50 14 Z" className="mg-galabeya-haggle-gown-body" />
      <path d="M36 17 Q 50 36, 64 17" className="mg-galabeya-haggle-gown-thread" />
      <path d="M40 22 Q 50 32, 60 22 M44 27 Q 50 33, 56 27" className="mg-galabeya-haggle-gown-thread" />
      <path d="M22 50 L 22 124 M78 50 L 78 124 M50 40 L 50 124" className="mg-galabeya-haggle-gown-fold" />
    </svg>
  );
}

/** Her eye in its badge: open, or (her wink) one eye closed. */
function Eye({ winking }: { winking: boolean }) {
  return (
    <svg viewBox="0 0 40 24" className="mg-galabeya-haggle-eye" aria-hidden="true" data-winking={winking || undefined}>
      {winking ? (
        <path d="M6 14 Q 20 2, 34 14" className="mg-galabeya-haggle-eye-closed" />
      ) : (
        <>
          <path d="M4 12 Q 20 -2, 36 12 Q 20 26, 4 12 Z" className="mg-galabeya-haggle-eye-line" />
          <circle cx="20" cy="12" r="5" className="mg-galabeya-haggle-eye-pupil" />
        </>
      )}
    </svg>
  );
}

/** The haggle as a step_pick skin for a game (the story's, or Debug's room's edited numbers: play.ts retune). */
export function galabeyaHaggleSkinFor(game: GalabeyaGame): StepPickSkin<GalabeyaParams, GalabeyaOutcome> {
  const { tuning } = game;
  const lastStep = GALABEYA_PRICES.length - 1;

  function GalabeyaField({ still, seed, cast, sound, vibrate, view, frames }: FieldProps) {
    const play = useRef(sound);
    play.current = sound;
    const buzz = useRef(vibrate);
    buzz.current = vibrate;
    const [holding, setHolding] = useState(false);
    useEffect(() => frames((ms) => {
      const held = view.pushedAt !== null && ms - view.pushedAt < GALABEYA_SAY_MS;
      setHolding((current) => (current === held ? current : held));
    }), [frames, view.pushedAt]);
    const look = lookOf(view);
    // The look a bounced push came on (his words follow it), kept from the push.
    const [bouncedOn, setBouncedOn] = useState<GalabeyaLook | null>(null);
    const words = galabeyaCallJa(view, seed, holding, bouncedOn);
    const decided = view.ending !== null;
    const winking = look === "wink";
    // A push: a soft tap; a bounce on his folding, the cloth's flap. A new price: the page's sound; his settling or hers: a buzz.
    useEffect(() => {
      if (!view.pushes) return;
      setBouncedOn(look);
      if (view.lastPush === "bounced") {
        play.current(look === "fold" ? SOUNDS.flap : SOUNDS.push, { volume: SE_VOLUME.normal, rate: 0.85 });
        buzz.current("tap");
      } else play.current(SOUNDS.push);
    }, [view.pushes]);
    useEffect(() => { if (view.step > 0 && !decided) play.current(SOUNDS.page); }, [view.step, decided]);
    useEffect(() => { if (winking && !still) buzz.current("tap"); }, [winking, still]);
    return (
      <div className="mg-galabeya-haggle" data-look={look ?? undefined} data-step={view.step} data-decided={decided || undefined} data-still={still || undefined}
        data-ended={view.ending?.kind ?? undefined}>
        <ol className="mg-galabeya-haggle-tags" aria-hidden="true">
          {GALABEYA_PRICES.map((price, step) => {
            const state = step < view.step ? "passed" : step === view.step ? "now" : "coming";
            return (
              <li key={price} data-state={state} data-deal={decided && view.ending?.kind === "take" && step === lastStep || undefined}>
                <small>EGP</small>
                <span className="mg-galabeya-haggle-price">{price}</span>
              </li>
            );
          })}
        </ol>
        <Gown />
        <span className="mg-galabeya-haggle-her mg-play-object" data-wink={winking || undefined}>{cast.heroine}</span>
        <span className="mg-galabeya-haggle-wink" data-on={winking || undefined} data-testid="galabeya-wink"><Eye winking={winking} /></span>
        <span className="mg-galabeya-haggle-seller mg-play-object" data-figure={cast.person ? "cast" : "drawn"}>
          {/* Each push: he flinches (it landed) or stiffens (it bounced); the key starts it again. */}
          <span className="mg-galabeya-haggle-sway" key={view.pushes} data-answer={view.lastPush ?? undefined}>{cast.person ?? <DrawnSeller />}</span>
        </span>
        {words && <p className="mg-galabeya-haggle-bubble" key={`${words}:${view.pushes}`} data-testid="galabeya-bubble">{words}</p>}
        <p className="sr-only" aria-live="polite" data-testid="galabeya-look">{look ? LOOK_JA[look] : ""}</p>
      </div>
    );
  }

  return {
    tuning,
    rules: game.rules,
    hintJa: "彼女が目配せした後の、主人の小さなため息に「七百」と言う",
    pushJa: "「七百」と言う",
    pushHintJa: "主人に七百だと言います。彼女が目配せをした後の、主人の小さなため息に合わせると値が下がります。布をたたんでいる時や、大げさなため息には効きません。三回効かないと、彼女が代わります。",
    takeJa: "これで決める",
    takeHintJa: "七百まで下がったら、それで決めます。",
    takeDetailJa: (step) => (step >= lastStep ? "EGP 700" : ""),
    leaveJa: "彼女に任せる",
    leaveHintJa: "値切りをやめて、彼女に代わってもらいます。",
    autoJa: "おまかせで値切っています",
    takeOpen: (step) => step >= lastStep,
    takeClosedJa: "まだ七百まで下がっていない。彼女の目配せを待とう",
    statusJa: (view) => `EGP ${GALABEYA_PRICES[Math.min(view.step, lastStep)]}`,
    endDelayMs: (ending, still) => (still ? 600 : ending.kind === "take" ? 900 : 1100),
    Field: GalabeyaField,
  };
}
export const galabeyaHaggleSkin = galabeyaHaggleSkinFor(GALABEYA_GAME);
