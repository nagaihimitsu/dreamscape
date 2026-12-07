import { useEffect, useRef, useState } from "react";
import { SE_VOLUME } from "../../audio/se-rules";
import type { StepPickFieldProps, StepPickSkin, StepPickView } from "../engines/step_pick/EnginePlay";
import { seededRandom } from "../host/seed";
import {
  BOAT_GAME, BOAT_PRICES, BOAT_STUBBORN_PRICE, BOAT_TAKE_STEP, boatShownPrice, type BoatGame, type BoatHaggleOutcome, type BoatHaggleParams, type BoatLook,
} from "./rules";
import "./skin.css";

// The carved boat's haggle (a step_pick skin with moods): Adly's stall in Khan el-Khalili at dusk, seen from the front. The
// carved boat stands on the counter in the middle, its sail up, the rigging tied to the bow with a knot of real rope; Adly
// stands on the right (his picture, or a drawn figure), the heroine on the left; over them the four tags, the one on show
// large, the passed ones struck out, the coming ones faint (once a line has bounced, the last tag is struck too: he goes no
// lower than 400). The play is read from his face: as his eyes go to the rope knot, a dotted line runs from him to the knot
// and the knot lights (the moment her line lands); boasting, he puffs up by the boat; calling to the street, he turns
// away to the right; his bluff at 500 turns his back entirely. Each cue shows her line in her own bubble, and his answer in
// his. The band shows the tag on show only, never his mood. A screen reader hears his look in a live line. With less
// motion the poses are still (no bob, lean or sway).

type FieldProps = StepPickFieldProps<BoatHaggleParams, BoatHaggleOutcome>;
const SOUNDS = { page: "ui_page", push: "ui_tap" } as const;
/** What a line did (his answer, her line) stays at least this long over his routine's next look. */
export const BOAT_SAY_MS = 1200;
const LAST_STEP = BOAT_PRICES.length - 1;

/** His words for each look, and the ones when her line bounced (by the look it bounced on). */
const LOOK_WORDS: Record<BoatLook, string> = {
  boast: "この舟は、うちの自慢だ", street: "そこの旦那、見ていきな！", knot: "……", turn: "買わないなら、いいさ。全部売れる店だ", settle: "三百。……これ以上はない",
};
const BOUNCE_WORDS: Record<BoatLook, readonly string[]> = {
  boast: ["縄？　舟を見な、舟を", "自慢の舟に、文句かい？"],
  street: ["今は、あっちの客だ", "ちょっと待ちな"],
  knot: [],
  turn: [],
  settle: ["三百だ。もう下げない"],
};
/** Her line about the rope (one each cue, in turn: the drawing only). */
const HER_LINES = ["この縄、本物ですよね", "結び目も、ちゃんと縄で……", "この縄、手で結んでありますよね"] as const;
const pick = <T,>(list: readonly T[], seed: number, index: number): T => list[Math.floor(seededRandom(seed * 31 + index)() * list.length)];

/** His look now (the stretch's, or none once decided). */
const lookOf = (view: StepPickView<BoatHaggleOutcome>): BoatLook | null => (view.ending ? null : (view.mood?.look as BoatLook | undefined) ?? null);

/** His words now: how it ended, what his last answer was (kept a while), else his look's. */
export function boatCallJa(view: StepPickView<BoatHaggleOutcome>, seed: number, holding: boolean, bouncedOn: BoatLook | null): string {
  if (view.ending && view.ending.kind !== "take") return "……お嬢さん、自分で言ってみな";
  if (view.ending) return "毎度。……大事にしな";
  const look = lookOf(view);
  if (holding && view.lastPush === "bounced" && bouncedOn) {
    const list = BOUNCE_WORDS[bouncedOn];
    if (list.length) return pick(list, seed, view.pushes);
  }
  if (holding && view.lastPush === "called") return "……なんだ、見抜かれたか。まけよう";
  if (holding && view.lastPush === "landed") {
    if (view.bounces > 0 && view.step >= BOAT_TAKE_STEP) return "……四百だ。それより下はない";
    return view.step >= LAST_STEP ? "本物の縄だと、分かるか。……三百だ" : "……分かった、分かった。まけよう";
  }
  return look ? LOOK_WORDS[look] : "";
}

/** What a screen reader hears of the stall (never on show): his look. */
const LOOK_JA: Record<BoatLook, string> = {
  boast: "主人：舟を自慢している", street: "主人：通りの客に声をかけている", knot: "主人：舟の縄の結び目に、目が行った",
  turn: "主人：全部売れる店だと言って、背を向けた", settle: "主人：もう下げないと言っている",
};

/** A drawn stall owner when his picture is not there (grey, as every person without a picture is). */
function DrawnOwner() {
  return (
    <svg viewBox="0 0 80 100" className="mg-boat-haggle-drawn" aria-hidden="true">
      <circle cx="40" cy="36" r="22" className="mg-boat-haggle-drawn-face" />
      <path d="M18 30 Q 40 4, 62 30 Q 40 20, 18 30 Z" className="mg-boat-haggle-drawn-hair" />
      <path d="M26 46 Q 40 54, 54 46" className="mg-boat-haggle-drawn-line" />
      <rect x="12" y="60" width="56" height="40" rx="14" className="mg-boat-haggle-drawn-body" />
    </svg>
  );
}

/** The carved boat on the counter: its hull, the mast and the raised sail, the rigging, and the rope knot at the bow. */
function Boat({ knot }: { knot: boolean }) {
  return (
    <svg viewBox="0 0 120 110" className="mg-boat-haggle-boat mg-play-object" aria-hidden="true">
      <path d="M8 78 Q 20 98, 60 98 Q 100 98, 114 74 L 104 80 Q 60 86, 16 80 Z" className="mg-boat-haggle-hull" />
      <path d="M22 84 Q 60 92, 100 84" className="mg-boat-haggle-grain" />
      <path d="M60 82 L 60 10" className="mg-boat-haggle-mast" />
      <path d="M62 14 L 98 64 L 62 70 Z" className="mg-boat-haggle-sail" />
      <path d="M60 12 L 20 76 M 60 12 L 106 74" className="mg-boat-haggle-rope" />
      <g className="mg-boat-haggle-knot" data-on={knot || undefined}>
        <circle cx="21" cy="75" r="7" className="mg-boat-haggle-knot-ring" />
        <path d="M17 72 Q 21 79, 25 72 M17 78 Q 21 71, 25 78" className="mg-boat-haggle-knot-loop" />
      </g>
    </svg>
  );
}

/** The haggle as a step_pick skin for a game (the story's, or Debug's room's edited numbers: play.ts retune). */
export function boatHaggleSkinFor(game: BoatGame): StepPickSkin<BoatHaggleParams, BoatHaggleOutcome> {
  const { tuning } = game;

  function BoatField({ still, seed, cast, sound, vibrate, view, frames }: FieldProps) {
    const play = useRef(sound);
    play.current = sound;
    const buzz = useRef(vibrate);
    buzz.current = vibrate;
    const [holding, setHolding] = useState(false);
    useEffect(() => frames((ms) => {
      const held = view.pushedAt !== null && ms - view.pushedAt < BOAT_SAY_MS;
      setHolding((current) => (current === held ? current : held));
    }), [frames, view.pushedAt]);
    const look = lookOf(view);
    // The look a bounced line came on (his words follow it), kept from the cue.
    const [bouncedOn, setBouncedOn] = useState<BoatLook | null>(null);
    const words = boatCallJa(view, seed, holding, bouncedOn);
    const decided = view.ending !== null;
    const knot = look === "knot";
    const shown = boatShownPrice(view.step, view.bounces);
    const stubborn = view.bounces > 0;
    // A cue: a soft tap (lower when it bounced, with a buzz). A new tag: the page's sound.
    useEffect(() => {
      if (!view.pushes) return;
      setBouncedOn(look);
      if (view.lastPush === "bounced") {
        play.current(SOUNDS.push, { volume: SE_VOLUME.normal, rate: 0.85 });
        buzz.current("tap");
      } else play.current(SOUNDS.push);
    }, [view.pushes]);
    useEffect(() => { if (!decided && shown < BOAT_PRICES[0]) play.current(SOUNDS.page); }, [shown, decided]);
    return (
      <div className="mg-boat-haggle" data-look={look ?? undefined} data-step={view.step} data-decided={decided || undefined} data-still={still || undefined}
        data-ended={view.ending?.kind ?? undefined}>
        <ol className="mg-boat-haggle-tags" aria-hidden="true">
          {BOAT_PRICES.map((price) => {
            const state = price === shown ? "now" : price > shown ? "passed" : stubborn && price < BOAT_STUBBORN_PRICE ? "gone" : "coming";
            return (
              <li key={price} data-state={state} data-deal={decided && view.ending?.kind === "take" && price === shown || undefined}>
                <small>EGP</small>
                <span className="mg-boat-haggle-price">{price}</span>
              </li>
            );
          })}
        </ol>
        <span className="mg-boat-haggle-counter" />
        <Boat knot={knot} />
        {/* His eyes on the knot: a dotted line from his face to the bow. */}
        <svg className="mg-boat-haggle-gaze" viewBox="0 0 100 100" preserveAspectRatio="none" aria-hidden="true" data-on={knot || undefined}>
          <path d="M78 46 Q 60 52, 40 66" />
        </svg>
        <span className="mg-boat-haggle-her mg-play-object" data-cue={holding && view.pushes > 0 || undefined}>{cast.heroine}</span>
        <span className="mg-boat-haggle-owner mg-play-object" data-figure={cast.person ? "cast" : "drawn"}>
          {/* Each cue: he flinches (it landed) or stiffens (it bounced); the key starts it again. */}
          <span className="mg-boat-haggle-sway" key={view.pushes} data-answer={view.lastPush ?? undefined}>{cast.person ?? <DrawnOwner />}</span>
        </span>
        {holding && view.pushes > 0 && !decided && (
          <p className="mg-boat-haggle-line" key={`her:${view.pushes}`} data-testid="boat-her-line">{HER_LINES[(view.pushes - 1) % HER_LINES.length]}</p>
        )}
        {words && <p className="mg-boat-haggle-bubble" key={`${words}:${view.pushes}`} data-testid="boat-bubble">{words}</p>}
        <p className="sr-only" aria-live="polite" data-testid="boat-look">{look ? LOOK_JA[look] : ""}</p>
      </div>
    );
  }

  return {
    tuning,
    rules: game.rules,
    hintJa: "主人の目が縄の結び目に行ったら「合図する」",
    pushJa: "合図する",
    pushHintJa: "彼女に合図して、舟の縄のことを言ってもらいます。主人の目が縄の結び目に行った時だと、値が下がります。舟を自慢している時や、通りの客を見ている時には効きません。効かないと、主人は四百より下げなくなります。三回効かないと、彼女が自分で値切ります。",
    takeJa: "これで買う",
    takeHintJa: "四百か三百まで下がったら、その値で買います。",
    leaveJa: "任せる",
    leaveHintJa: "合図をやめて、彼女に自分で値切ってもらいます。",
    autoJa: "おまかせで値切っています",
    takeOpen: (step) => step >= BOAT_TAKE_STEP,
    takeClosedJa: "まだ高い。主人の目が縄に行くのを待とう",
    statusJa: (view) => `EGP ${boatShownPrice(view.step, view.bounces)}`,
    endDelayMs: (ending, still) => (still ? 600 : ending.kind === "take" ? 900 : 1100),
    Field: BoatField,
  };
}
export const boatHaggleSkin = boatHaggleSkinFor(BOAT_GAME);
