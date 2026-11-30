import { useEffect, useRef, useState } from "react";
import { SE_VOLUME } from "../../audio/se-rules";
import type { RhythmTapFieldProps, RhythmTapSkin } from "../engines/rhythm_tap/EnginePlay";
import { useMiniGameKit } from "../host/kit";
import {
  KARNAK_GAME, KARNAK_LAPS, KARNAK_REST_KINDS, KARNAK_RESTS, KARNAK_WALKER_LAP_MS, karnakWalk,
  type KarnakGame, type KarnakOutcome, type KarnakParams,
} from "./rules";
import "./skin.css";

// The Karnak count's field (a rhythm_tap skin): the sacred lake's edge seen from above and a little in front, the stone
// scarab on its block with its head toward the player, and the ring of ground round it that people walk, in one direction
// and in silence. She walks the ring (a pale figure with her scarf); at the point in front of the scarab's head, a
// dashed ring on the ground, she passes and the player counts one. Another walker, grey, passes the same point twice
// (not hers); a tour group, four small dots, cross in front and she stands still for them. Under the ring, her fingers (seven
// small rounds that fill as she passes) and the player's (what the player has counted: a round for each tap, the eighth
// and ninth drawn heavier). With the use's art.temple the lake's far side is that picture (the temple wall behind it).

/** The ring the people walk (the field's own units, a 100 × 100 view): its centre and radii, and the point in front of the head. */
const CENTER = { x: 50, y: 67 };
const RADIUS = { x: 30, y: 11.5 };
const GATE_ANGLE = 90;
/** How long the gate's ring flashes at her pass. */
const FLASH_MS = 320;
/** The tour group crosses over this long in all, centred on its rest. */
const CROSS_MS = 2200;
/** The most rounds the player's row has. */
const MAX_PIPS = 9;

/** A point on the ring `frac` of the way round from the gate (clockwise from above), and how big a figure there looks (nearer is bigger). */
function ringAt(frac: number): { x: number; y: number; scale: number } {
  const angle = ((GATE_ANGLE + frac * 360) * Math.PI) / 180;
  const x = CENTER.x + RADIUS.x * Math.cos(angle);
  const y = CENTER.y + RADIUS.y * Math.sin(angle);
  return { x, y, scale: 0.75 + (0.5 * (y - (CENTER.y - RADIUS.y))) / (2 * RADIUS.y) };
}

/** A small figure seen from above and in front, its feet at the origin. */
function Walker({ kind }: { kind: "her" | "other" }) {
  return (
    <g className={`mg-karnak-seven-${kind}-body`}>
      <ellipse className="mg-karnak-seven-shade" cx="0" cy="0.4" rx="3" ry="1.1" />
      <path className="mg-karnak-seven-torso" d="M-2.6 0 Q -3 -5, 0 -5.6 Q 3 -5, 2.6 0 Z" />
      <circle className="mg-karnak-seven-head" cx="0" cy="-7.6" r="2.1" />
      {kind === "her" && <path className="mg-karnak-seven-scarf" d="M-1.8 -5.4 Q 0 -4.2, 1.8 -5.4 L 3 -2.4 Q 1 -3.4, -0.6 -2.8 Z" />}
    </g>
  );
}

/** The stone scarab on its block, its head toward the player (the bottom of the field). */
function Scarab() {
  return (
    <g className="mg-karnak-seven-scarab">
      <ellipse className="mg-karnak-seven-block" cx="50" cy="68" rx="10.5" ry="5.2" />
      <ellipse className="mg-karnak-seven-block-top" cx="50" cy="66.4" rx="10.5" ry="5.2" />
      <ellipse className="mg-karnak-seven-shell" cx="50" cy="64.6" rx="7" ry="4.2" />
      <path className="mg-karnak-seven-line" d="M50 60.6 V 68.4 M43.6 63.4 Q 50 65.4, 56.4 63.4" />
      <path className="mg-karnak-seven-head-stone" d="M45.6 68.4 Q 50 72.4, 54.4 68.4 Z" />
      <path className="mg-karnak-seven-line" d="M43.6 62.4 L 40.6 60.6 M43 65.2 L 39.8 66 M56.4 62.4 L 59.4 60.6 M57 65.2 L 60.2 66" />
    </g>
  );
}

/** The skin from a game (the story's; Debug's room plays an edited one). */
export function karnakSevenSkinFor(game: KarnakGame): RhythmTapSkin<KarnakParams, KarnakOutcome> {
  const groupAt = KARNAK_RESTS[KARNAK_REST_KINDS.indexOf("group")];
  const walkerPass = KARNAK_RESTS[KARNAK_REST_KINDS.indexOf("walker")];

  function KarnakSevenField({ still, art, sound, vibrate, frames }: RhythmTapFieldProps<KarnakParams, KarnakOutcome>) {
    const her = useRef<SVGGElement>(null);
    const other = useRef<SVGGElement>(null);
    const group = useRef<SVGGElement>(null);
    const gate = useRef<SVGEllipseElement>(null);
    const [hers, setHers] = useState(0);
    const [yours, setYours] = useState(0);
    const [turned, setTurned] = useState(false);
    const kit = useMiniGameKit();
    const live = useRef({ sound, vibrate, kit, still });
    live.current = { sound, vibrate, kit, still };
    useEffect(() => {
      let passed = 0;
      let counted = 0;
      let shownTurn = false;
      return frames(({ ms, summary }) => {
        const walk = karnakWalk(ms);
        const at = ringAt(walk.frac);
        if (her.current) {
          her.current.setAttribute("transform", `translate(${at.x.toFixed(2)} ${at.y.toFixed(2)}) scale(${at.scale.toFixed(3)})`);
          her.current.dataset.stalled = walk.stalled ? "yes" : "";
        }
        // The other walker: round the ring once in 8.7 s, at the gate when it is not hers (the rests' first and last).
        const around = ringAt((((ms - walkerPass) / KARNAK_WALKER_LAP_MS) % 1 + 1) % 1);
        if (other.current) other.current.setAttribute("transform", `translate(${around.x.toFixed(2)} ${around.y.toFixed(2)}) scale(${around.scale.toFixed(3)})`);
        // The tour group: four dots crossing in front of the ring, left to right, round the middle of her stop.
        const cross = (ms - groupAt) / CROSS_MS + 0.5;
        if (group.current) {
          group.current.style.opacity = cross > 0 && cross < 1 ? "1" : "0";
          group.current.setAttribute("transform", `translate(${(-14 + 128 * Math.min(1, Math.max(0, cross))).toFixed(2)} 0)`);
        }
        // Her pass: the gate's ring flashes, a footfall.
        while (passed < KARNAK_LAPS.length && ms >= KARNAK_LAPS[passed]) {
          passed += 1;
          live.current.sound("footstep", { volume: SE_VOLUME.faint });
          setHers(passed);
        }
        const lit = KARNAK_LAPS.some((time) => ms >= time && ms < time + FLASH_MS);
        if (gate.current) gate.current.dataset.flash = lit ? "on" : "off";
        // The player's count: a round and a soft tick for each tap.
        if (summary.taps > counted) {
          counted = summary.taps;
          live.current.sound("ui_tap", { volume: SE_VOLUME.soft });
          live.current.vibrate("tap");
          setYours(Math.min(MAX_PIPS, counted));
        }
        // After her seventh she stops and turns round to the player, a little shy.
        const turn = ms >= KARNAK_LAPS[KARNAK_LAPS.length - 1];
        if (turn !== shownTurn) {
          shownTurn = turn;
          setTurned(turn);
        }
      });
    }, [frames]);
    const pips = (count: number, total: number, extra: number) => Array.from({ length: total }, (_, index) => (
      <circle key={index} className="mg-karnak-seven-pip" data-filled={index < count || undefined} data-extra={index >= extra || undefined}
        cx={50 + (index - (total - 1) / 2) * 7} cy="0" r="2.2" />
    ));
    return (
      <div className="mg-karnak-seven" data-turned={turned || undefined} data-still={still || undefined}>
        {art.temple ? <img className="mg-karnak-seven-backdrop mg-photo" src={art.temple} alt="" /> : <span className="mg-karnak-seven-sky" />}
        <svg className="mg-karnak-seven-svg" viewBox="0 0 100 100" preserveAspectRatio="xMidYMax slice" aria-hidden="true">
          <rect className="mg-karnak-seven-ground" x="0" y="38" width="100" height="70" />
          <ellipse className="mg-karnak-seven-lake" cx={CENTER.x} cy={CENTER.y} rx="46" ry="21" />
          <ellipse className="mg-karnak-seven-ring" cx={CENTER.x} cy={CENTER.y} rx={RADIUS.x} ry={RADIUS.y} />
          <Scarab />
          <ellipse ref={gate} className="mg-karnak-seven-gate" data-flash="off" cx={CENTER.x} cy={CENTER.y + RADIUS.y} rx="7" ry="2.6" />
          <g className="mg-play-object">
            <g ref={other} className="mg-karnak-seven-other"><Walker kind="other" /></g>
            <g ref={her} className="mg-karnak-seven-her"><Walker kind="her" />{turned && <path className="mg-karnak-seven-blush" d="M-1.6 -7 h 1 M0.6 -7 h 1" />}</g>
            <g ref={group} className="mg-karnak-seven-group" transform="translate(-14 0)">
              {[0, 1, 2, 3].map((index) => <circle key={index} className="mg-karnak-seven-visitor" cx={index * 5} cy={88 + (index % 2) * 1.4} r="1.7" />)}
            </g>
          </g>
          <g transform="translate(0 90)">{pips(hers, KARNAK_LAPS.length, KARNAK_LAPS.length)}</g>
          <g transform="translate(0 96)">{pips(yours, MAX_PIPS, KARNAK_LAPS.length)}</g>
        </svg>
      </div>
    );
  }

  return {
    tuning: game.tuning,
    rules: game.rules,
    hintJa: "彼女がスカラベの頭の前を通るたびに「数える」。ほかの人が通るとき、団体が横切るときは数えない",
    actionJa: "数える",
    actionHintJa: "彼女の周回を、口に出さずに数えます。彼女が石のスカラベの頭の前を通るたびに押します（七回）。ほかの人が通るときや、団体客が横切って彼女が立ち止まるときは押しません。七回目は、彼女が少しゆっくりになります。",
    autoJa: "おまかせで数えています",
    stop: null,
    statusJa: (summary) => (summary.taps > 0 ? `数えた ${summary.taps}回` : ""),
    detailJa: () => undefined,
    endDelayMs: (_, still) => (still ? 600 : 1200),
    Field: KarnakSevenField,
  };
}

export const karnakSevenSkin = karnakSevenSkinFor(KARNAK_GAME);
