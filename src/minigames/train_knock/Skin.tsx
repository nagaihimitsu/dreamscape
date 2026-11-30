import { useEffect, useRef, useState } from "react";
import { SE_VOLUME } from "../../audio/se-rules";
import type { RhythmTapFieldProps, RhythmTapSkin } from "../engines/rhythm_tap/EnginePlay";
import { useMiniGameKit } from "../host/kit";
import { TRAIN_CALLS, TRAIN_KNOCK_GAME, TRAIN_SAMIR, TRAIN_TICK_MS, type TrainKnockGame, type TrainKnockOutcome, type TrainKnockParams } from "./rules";
import "./skin.css";

// The sleeper's knock field (a rhythm_tap skin): the wall of the player's compartment, a grey panelled wall with her side
// beyond it, a door at the left with the attendant's knock, a window at the right where the night's lights stream by. Her
// knock comes as a white ring spreading out of the wall at one spot (her hand); the player's answer is a ring from the
// spot below it (solid when it met her knock's place, dashed when it met nothing); Samir's three are the door shaking with
// three notches lighting on it (from the door's side, a different ring of its own). Under the wall the track's joints tick
// every 0.6 s: a small bar pulses at the bottom, and two small figures above show whose turn it is (hers in her call,
// the player's in the answer).

/** A ring lives this long (spreading and fading), and the door shakes this long at each of Samir's knocks. */
const RING_MS = 760;
const DOOR_MS = 220;
/** The wall's two spots (the field's own units, a 100 × 100 view): hers, and the player's below it. */
const HER_SPOT = { x: 52, y: 40 };
const YOUR_SPOT = { x: 52, y: 62 };
/** The most of the player's rings drawn at once. */
const YOUR_RINGS = 6;
/** Whose turn it is: her call from this long before it, the player's answer from this long before it (each until a moment after its last knock). */
const LEAD_MS = 350;
const TAIL_MS = 500;

type Turn = "none" | "her" | "you";

/** The skin from a game (the story's; Debug's room plays an edited one). */
export function trainKnockSkinFor(game: TrainKnockGame): RhythmTapSkin<TrainKnockParams, TrainKnockOutcome> {
  const { beats, earlyMs, lateMs } = game.tuning;
  const calls = TRAIN_CALLS.flat();
  const answerSpans = TRAIN_CALLS.map((call, index) => {
    const start = TRAIN_CALLS.slice(0, index).flat().length;
    return { from: beats[start], to: beats[start + call.length - 1] };
  });
  const callSpans = TRAIN_CALLS.map((call) => ({ from: call[0], to: call[call.length - 1] }));
  const turnAt = (ms: number): Turn => (callSpans.some((span) => ms >= span.from - LEAD_MS && ms <= span.to + TAIL_MS) ? "her"
    : answerSpans.some((span) => ms >= span.from - LEAD_MS && ms <= span.to + TAIL_MS) ? "you" : "none");
  const metBeat = (tap: number) => beats.some((beat) => tap >= beat - earlyMs && tap <= beat + lateMs);

  function TrainKnockField({ still, sound, vibrate, frames }: RhythmTapFieldProps<TrainKnockParams, TrainKnockOutcome>) {
    const her = useRef<(SVGCircleElement | null)[]>([]);
    const yours = useRef<(SVGCircleElement | null)[]>([]);
    const door = useRef<SVGGElement>(null);
    const [turn, setTurn] = useState<Turn>("none");
    const [tick, setTick] = useState(-1);
    const [notches, setNotches] = useState(0);
    const kit = useMiniGameKit();
    const live = useRef({ sound, vibrate, kit, still });
    live.current = { sound, vibrate, kit, still };
    useEffect(() => {
      let knocked = 0;
      let samir = 0;
      let answered = 0;
      let shownTurn: Turn = "none";
      let shownTick = -1;
      let shownNotches = 0;
      const ring = (circle: SVGCircleElement | null, age: number, spot: { x: number; y: number }, base: number) => {
        if (!circle) return;
        const alive = age >= 0 && age < RING_MS;
        circle.style.opacity = alive ? `${1 - age / RING_MS}` : "0";
        if (alive) circle.setAttribute("r", (base + (age / RING_MS) * 11).toFixed(2));
        circle.setAttribute("cx", `${spot.x}`);
        circle.setAttribute("cy", `${spot.y}`);
      };
      return frames(({ ms, record, summary }) => {
        // Her knocks: a ring out of the wall each (a soft, far knock).
        calls.forEach((at, index) => ring(her.current[index] ?? null, ms - at, HER_SPOT, 1.5));
        while (knocked < calls.length && ms >= calls[knocked]) {
          knocked += 1;
          live.current.sound("door_knock", { volume: SE_VOLUME.faint, rate: 1.3 });
        }
        // Samir's knocks: the door shakes, a notch lights for each (and clears when the next exchange starts).
        const shaking = TRAIN_SAMIR.some((at) => ms >= at && ms < at + DOOR_MS);
        if (door.current) door.current.dataset.knock = shaking && !live.current.still ? "yes" : "";
        while (samir < TRAIN_SAMIR.length && ms >= TRAIN_SAMIR[samir]) {
          samir += 1;
          live.current.sound("door_knock", { volume: SE_VOLUME.normal, rate: 0.8 });
        }
        const lit = ms >= TRAIN_SAMIR[TRAIN_SAMIR.length - 1] + 2400 ? 0 : TRAIN_SAMIR.filter((at) => ms >= at).length;
        if (lit !== shownNotches) {
          shownNotches = lit;
          setNotches(lit);
        }
        // The player's answers: the latest taps, a ring each from the spot under hers.
        const taps = record.taps.filter((time) => time >= beats[0] - earlyMs - 5000 && time <= ms);
        const recent = taps.slice(-YOUR_RINGS);
        yours.current.forEach((circle, slot) => {
          const tap = recent[slot];
          if (circle) circle.dataset.met = tap !== undefined && metBeat(tap) ? "yes" : "";
          ring(circle, tap === undefined ? -1 : ms - tap, YOUR_SPOT, 1.2);
        });
        if (summary.taps > answered) {
          answered = summary.taps;
          live.current.sound("door_knock", { volume: SE_VOLUME.normal });
          live.current.vibrate("tap");
        }
        // Whose turn, and the track's joint ticking under it.
        const nextTurn = turnAt(ms);
        if (nextTurn !== shownTurn) {
          shownTurn = nextTurn;
          setTurn(nextTurn);
        }
        const nextTick = ms >= 0 ? Math.floor(ms / TRAIN_TICK_MS) : -1;
        if (nextTick !== shownTick) {
          shownTick = nextTick;
          setTick(nextTick);
        }
      });
    }, [frames]);
    return (
      <div className="mg-train-knock" data-turn={turn} data-still={still || undefined}>
        <svg className="mg-train-knock-svg" viewBox="0 0 100 100" preserveAspectRatio="xMidYMid slice" aria-hidden="true">
          <rect className="mg-train-knock-wall" x="0" y="0" width="100" height="100" />
          <path className="mg-train-knock-seams" d="M30 0 V 86 M46 0 V 86 M64 0 V 86 M0 86 H 100" />
          <rect className="mg-train-knock-window" x="72" y="14" width="22" height="34" rx="2" />
          <g className="mg-train-knock-door" ref={door}>
            <rect className="mg-train-knock-door-leaf" x="4" y="20" width="22" height="66" rx="1.5" />
            <circle className="mg-train-knock-handle" cx="22" cy="56" r="1.2" />
            {[0, 1, 2].map((index) => <rect key={index} className="mg-train-knock-notch" data-lit={index < notches || undefined} x={8 + index * 5.6} y="30" width="3.4" height="7" rx="1" />)}
          </g>
          <g className="mg-train-knock-rings">
            {calls.map((at, index) => <circle key={at} className="mg-train-knock-ring-her" ref={(element) => { her.current[index] = element; }} cx={HER_SPOT.x} cy={HER_SPOT.y} r="1.5" />)}
            {Array.from({ length: YOUR_RINGS }, (_, slot) => <circle key={slot} className="mg-train-knock-ring-you" ref={(element) => { yours.current[slot] = element; }} cx={YOUR_SPOT.x} cy={YOUR_SPOT.y} r="1.2" />)}
          </g>
          <circle className="mg-train-knock-spot mg-train-knock-spot-her" cx={HER_SPOT.x} cy={HER_SPOT.y} r="1.1" />
          <circle className="mg-train-knock-spot mg-train-knock-spot-you" cx={YOUR_SPOT.x} cy={YOUR_SPOT.y} r="1" />
        </svg>
        <span className="mg-train-knock-lights" />
        <span className="mg-train-knock-turns">
          <span className="mg-train-knock-turn mg-train-knock-turn-her" data-on={turn === "her" || undefined} />
          <span className="mg-train-knock-turn mg-train-knock-turn-you" data-on={turn === "you" || undefined} />
        </span>
        <span className="mg-train-knock-joint" key={tick} data-tick={tick >= 0 || undefined} />
      </div>
    );
  }

  return {
    tuning: game.tuning,
    rules: game.rules,
    hintJa: "彼女の壁のノックを聞いて、次の小節で同じ間でたたき返す。扉のノック（サミール）には返さない",
    actionJa: "ノックする",
    actionHintJa: "壁のノックを返します。彼女が壁をノックしたら、聞いて、そのあと線路の継ぎ目が4つ数えたところから、同じ数、同じ間で押します（4回のやりとり）。扉の方から来るサミールの3回のノックには返しません。最後は、おやすみの二回です。",
    autoJa: "おまかせでノックしています",
    stop: null,
    bigBeats: [beats.length - 1],
    statusJa: (summary) => (summary.came > 0 ? `のこり${beats.length - summary.came}回` : ""),
    detailJa: () => undefined,
    endDelayMs: (_, still) => (still ? 500 : 1000),
    Field: TrainKnockField,
  };
}

export const trainKnockSkin = trainKnockSkinFor(TRAIN_KNOCK_GAME);
