import { useEffect, useRef, useState } from "react";
import { SE_VOLUME } from "../../audio/se-rules";
import type { RhythmTapFieldProps, RhythmTapSkin } from "../engines/rhythm_tap/EnginePlay";
import { useMiniGameKit } from "../host/kit";
import { MINARET_GAME, type MinaretGame, type MinaretOutcome, type MinaretParams } from "./rules";
import "./skin.css";

// The minaret climb's field (a rhythm_tap skin): the tower seen from the side, its stair winding round the outside. She
// goes up ahead, the player one step behind her (a back view of each, plain shapes); her steps are the beats, and each step
// of the player's lands as it is tapped, so a slip shows as a step lost between them. The camera follows her: the roofs and
// the other minarets sink as they climb. A gust (a rest of the rhythm) comes in white streaks across the field; she stops
// with a hand on the wall and the shadow line on the tower shivers. At the top she turns and holds out a hand.

/** The stair in the field's own units (a 100 × 100 view): one step's rise, the steps in a turn of the stair, where she stands at first and on the screen. */
const RISE = 3.25;
const STEPS_PER_RAMP = 4;
const VISIBLE_SHARE = 0.75;
const START_Y = 96;
const SCREEN_Y = 62;
const CENTER_X = 50;
const RAMPS = 7;
/** Her step takes this long to land (it ends on her beat). */
const STEP_MS = 320;
/** The gust shows this long before its stop comes, and this long after. */
const WIND_AHEAD_MS = 450;
const WIND_AFTER_MS = 700;
/** The field's seconds of the player's step settling toward where the player stands (a smoothing, in ms). */
const FOLLOW_MS = 130;

const clamp01 = (value: number) => Math.min(1, Math.max(0, value));
const ease = (value: number) => 1 - (1 - clamp01(value)) ** 2;
/** Half the tower's width at a height (it narrows as it rises). */
const halfWidth = (y: number) => 6 + Math.max(0, y - 20) * 0.125;

/** Where a figure stands on the stair after `steps` steps: x and feet y in the view's units, and whether it is round the back of the tower. */
function stairAt(steps: number): { x: number; y: number; hidden: boolean } {
  const y = START_Y - RISE * steps;
  const turn = steps / STEPS_PER_RAMP;
  const along = (turn - Math.floor(turn)) / VISIBLE_SHARE;
  const hidden = along >= 1;
  const reach = halfWidth(y) + 2.5;
  return { x: CENTER_X - reach + 2 * reach * clamp01(along), y, hidden };
}

type Phase = "walk" | "wind" | "top";

/** The stair, the tower and the city as drawn (everything that moves with the camera). */
function World() {
  const ramps = Array.from({ length: RAMPS }, (_, index) => {
    const y0 = START_Y - STEPS_PER_RAMP * RISE * index;
    const y1 = y0 - STEPS_PER_RAMP * RISE * VISIBLE_SHARE;
    const from = halfWidth(y0) + 2.5;
    const to = halfWidth(y1) + 2.5;
    return { y0, y1, x0: CENTER_X - from, x1: CENTER_X + to, back: y0 - STEPS_PER_RAMP * RISE, nextX: CENTER_X - (halfWidth(y0 - STEPS_PER_RAMP * RISE) + 2.5) };
  });
  return (
    <g>
      <g className="mg-minaret-climb-city">
        <path d="M0 108 V 88 H 10 V 80 H 20 V 90 H 26 V 76 Q 30 70, 34 76 V 88 H 38 V 108 Z" />
        <path d="M62 108 V 86 H 70 V 74 H 80 V 84 H 88 V 78 Q 92 72, 96 78 V 90 H 100 V 108 Z" />
        <rect x="6" y="66" width="2.4" height="26" /><path d="M5 66 L 7.2 58 L 9.4 66 Z" />
        <rect x="90" y="60" width="2.6" height="30" /><path d="M89 60 L 91.3 51 L 93.6 60 Z" />
        <rect x="22" y="72" width="2" height="18" /><path d="M21.2 72 L 23 65 L 24.8 72 Z" />
        <rect x="76" y="68" width="2" height="22" /><path d="M75.2 68 L 77 61 L 78.8 68 Z" />
        <rect x="0" y="100" width="100" height="40" />
      </g>
      <path className="mg-minaret-climb-tower" d={`M${CENTER_X - halfWidth(100)} 100 L ${CENTER_X - halfWidth(20)} 20 H ${CENTER_X + halfWidth(20)} L ${CENTER_X + halfWidth(100)} 100 Z`} />
      <path className="mg-minaret-climb-cap" d={`M${CENTER_X - 7} 20 Q ${CENTER_X} 6, ${CENTER_X + 7} 20 Z`} />
      <rect className="mg-minaret-climb-spire" x={CENTER_X - 0.6} y="2" width="1.2" height="9" rx="0.6" />
      <rect className="mg-minaret-climb-balcony" x={CENTER_X - 11} y="35" width="22" height="2" rx="1" />
      <path className="mg-minaret-climb-shadow" data-testid="minaret-shadow" d={`M${CENTER_X + 4} 22 L ${CENTER_X + 9} 100`} />
      {ramps.map((ramp) => (
        <g key={ramp.y0}>
          <path className="mg-minaret-climb-back" d={`M${ramp.x1} ${ramp.y1} L ${ramp.nextX} ${ramp.back}`} />
          <path className="mg-minaret-climb-ramp" d={`M${ramp.x0} ${ramp.y0} L ${ramp.x1} ${ramp.y1}`} />
        </g>
      ))}
    </g>
  );
}

/** A back view of a figure (head, shoulders, a body) with its feet at the origin; hers has a long scarf, her arm out when `reach` shows. */
function Figure({ who }: { who: "her" | "you" }) {
  return (
    <g className={`mg-minaret-climb-${who}-body`}>
      <path className="mg-minaret-climb-legs" d="M-1.5 0 V -3 M1.5 0 V -3" />
      <path className="mg-minaret-climb-torso" d="M-3 -3 Q -3.4 -8.4, 0 -9 Q 3.4 -8.4, 3 -3 Z" />
      <circle className="mg-minaret-climb-head" cx="0" cy="-11.6" r="2.3" />
      {who === "her" && <path className="mg-minaret-climb-scarf" d="M-2 -9 Q 0 -7.6, 2 -9 L 3.6 -5 Q 1.4 -6.4, -0.6 -5.6 Z" />}
      {who === "her" && <path className="mg-minaret-climb-reach" d="M2.4 -8 Q 7 -9.4, 9 -6.4" />}
      {who === "her" && <path className="mg-minaret-climb-wallhand" d="M-3 -7.6 Q -5.6 -8, -6.4 -6.2" />}
    </g>
  );
}

/** The skin from a game (the story's; Debug's room plays an edited one). */
export function minaretClimbSkinFor(game: MinaretGame): RhythmTapSkin<MinaretParams, MinaretOutcome> {
  const { beats, rests } = game.tuning;
  const restsAt = rests?.at ?? [];
  const stepTimes = [...game.countIn, ...beats];
  const total = beats.length;

  function MinaretClimbField({ still, sound, vibrate, frames }: RhythmTapFieldProps<MinaretParams, MinaretOutcome>) {
    const world = useRef<SVGGElement>(null);
    const her = useRef<SVGGElement>(null);
    const you = useRef<SVGGElement>(null);
    const [phase, setPhase] = useState<Phase>("walk");
    const kit = useMiniGameKit();
    const live = useRef({ sound, vibrate, kit, still });
    live.current = { sound, vibrate, kit, still };
    useEffect(() => {
      let shownPhase: Phase = "walk";
      let stepped = 0;
      let hits = 0;
      let windSaid = false;
      let follow = 0;
      let last = 0;
      return frames(({ ms, summary }) => {
        const { react } = live.current.kit;
        // Her steps: the landing animates over the STEP_MS before each step's time.
        let steps = stepTimes.filter((time) => ms >= time).length;
        const next = stepTimes[steps];
        if (next !== undefined && ms > next - STEP_MS) steps += ease((ms - (next - STEP_MS)) / STEP_MS);
        while (stepped < stepTimes.length && ms >= stepTimes[stepped]) {
          stepped += 1;
          live.current.sound("footstep", { volume: SE_VOLUME.faint });
        }
        // The player's steps: the count-in with her (a step behind), then a step for each beat met, settling toward it.
        const target = Math.min(game.countIn.filter((time) => ms >= time).length, 2) + summary.hits;
        if (summary.hits > hits) {
          hits = summary.hits;
          live.current.sound("footstep", { volume: SE_VOLUME.normal });
          live.current.vibrate("tap");
        }
        follow += (target - 0.75 - follow) * clamp01((ms - last) / FOLLOW_MS);
        last = ms;
        const herAt = stairAt(steps);
        const youAt = stairAt(Math.max(0, follow));
        const bob = (value: number) => -Math.abs(Math.sin(value * Math.PI)) * 0.9;
        if (world.current) world.current.style.transform = `translateY(${(SCREEN_Y - START_Y + RISE * steps).toFixed(3)}px)`;
        if (her.current) {
          her.current.setAttribute("transform", `translate(${herAt.x.toFixed(2)} ${(herAt.y + (live.current.still ? 0 : bob(steps))).toFixed(2)})`);
          her.current.style.opacity = herAt.hidden ? "0.25" : "1";
        }
        if (you.current) {
          you.current.setAttribute("transform", `translate(${youAt.x.toFixed(2)} ${(youAt.y + (live.current.still ? 0 : bob(follow))).toFixed(2)})`);
          you.current.style.opacity = youAt.hidden ? "0.25" : "1";
        }
        // The gust: shown a little before its stop and a little after; she says so at the first one.
        const gust = restsAt.some((at) => ms >= at - WIND_AHEAD_MS && ms <= at + WIND_AFTER_MS);
        const top = ms >= game.topFromMs && !gust;
        const nextPhase: Phase = gust ? "wind" : top ? "top" : "walk";
        if (nextPhase !== shownPhase) {
          shownPhase = nextPhase;
          setPhase(nextPhase);
          if (nextPhase === "wind" && !windSaid) {
            windSaid = true;
            react("surprise", "あ、風……！");
          }
        }
      });
    }, [frames]);
    return (
      <div className="mg-minaret-climb" data-phase={phase} data-still={still || undefined}>
        <span className="mg-minaret-climb-sky" />
        <svg className="mg-minaret-climb-svg" viewBox="0 0 100 100" preserveAspectRatio="xMidYMid slice" aria-hidden="true">
          <g ref={world} className="mg-minaret-climb-world"><World /></g>
          <g className="mg-play-object">
            <g ref={her} className="mg-minaret-climb-her"><Figure who="her" /></g>
            <g ref={you} className="mg-minaret-climb-you"><Figure who="you" /></g>
          </g>
        </svg>
        <span className="mg-minaret-climb-wind" aria-hidden="true"><span /><span /><span /><span /><span /></span>
      </div>
    );
  }

  return {
    tuning: game.tuning,
    rules: game.rules,
    hintJa: "彼女が一歩ずつ上る足どりに合わせて「上る」。風が来て彼女が止まるとき、角で止まるときは押さない",
    actionJa: "上る",
    actionHintJa: "塔の外の階段を上ります。彼女の足が着く拍に合わせて押します。強い風が来て彼女が壁に手をつくとき、角で立ち止まるときは押しません。最後の大きな一歩は、彼女が振り返って手を出す拍です。",
    autoJa: "おまかせで上っています",
    stop: null,
    countIn: game.countIn,
    bigBeats: [total - 1],
    statusJa: (summary) => (summary.came > 0 ? `のこり${total - summary.came}歩` : ""),
    detailJa: () => undefined,
    endDelayMs: (_, still) => (still ? 500 : 1000),
    Field: MinaretClimbField,
  };
}

export const minaretClimbSkin = minaretClimbSkinFor(MINARET_GAME);
