import { useEffect, useMemo, useRef, useState, type CSSProperties, type FocusEvent, type PointerEvent, type RefObject } from "react";
import type { SearchFieldProps, SearchSkin } from "../engines/search/EnginePlay";
import { useMiniGameKit } from "../host/kit";
import { fieldPoint } from "../host/seed";
import { MEHNDI_HINT_JA } from "./definition";
import { LINGER_JA, NEAR_KNOWS_JA, NEAR_WONDERS_JA, mehndiAnswer, mehndiSaidMs } from "./lines";
import {
  MEHNDI_HIT, MEHNDI_MARK_PAD, MEHNDI_PLACES, MEHNDI_WRITING_MARK, mehndiHintRing, mehndiMarkRing, mehndiMarks, mehndiNear, mehndiPointAt, mehndiPointing,
  mehndiWritingRing, mehndiWrongRings, type MehndiPointed, type MehndiPointedAt,
} from "./marks";
import { createPalm3d } from "./palm3d";
import { PALM_H, PALM_W, paintPalm3d, type PalmColours, type PalmFonts } from "./pattern";
import {
  MEHNDI_SPOTS, MEHNDI_TUNING, mehndiGameFor, mehndiRulesFor, type MehndiOutcome, type MehndiParams, type MehndiSpot, type MehndiTuning,
} from "./rules";
import "./skin.css";
import { t } from "../../i18n";

// The hidden name's field (a search skin): her right palm held out in the night, in 3D (palm3d.ts, three.js; the user's
// decision of 2026-12-02), its henna painted after the album's photos of that night (pattern.ts), dim; where the lamp is
// held (a small soft-edged pool of its own light that flickers a little), the letters come out, and at one place, writing
// that pretends to be pattern. Round 3 (2026-11-14) made the look a hunt: the pool is small, so the palm must be
// explored; the real writing catches the light now and then (a glint, the tell); and her hand is the hot and cold: with
// the lamp near the writing her fingers curl in and she teases once (「ふふ……どうかな」: she knows what is written), or, in
// the branch where she does not know (FARHANA), she leans in (「ん？　そこ、何か……」); the lamp held long on another
// place, 「そこ、じっと見すぎ」 once. Round 4 (2026-11-17, the user: 「既存のものではかんたんすぎる」): in place of round 3's
// curls at the five other places (loops and dots: the name alone was in the thin Fasol SP hand, and showed from afar),
// runs of decorations that look like letters lie across the fingers, the palm and above the wrist (marks.ts): each mark a
// Fasol SP letter or two laid over each other, mirrored or turned, drawn as text from the font in the name's colour and at
// the name's size, lit only, never glinting, read as no word. Pointing at one (a tap on it, or the lamp held still on it)
// points at the place it belongs to: her word about decorations, a dashed ring round that run, her teasing face (a second
// run of a place already wrong: the same, though the look does not count the place again). The writing is pointed at on
// its letters too (its box), not only near its place. Drag to move the lamp (it rides a little above a finger, so the
// finger does not hide what it lights), tap to point. A wrong thing or place: her word by it, her teasing face and a
// dashed ring (the look goes on); her words follow the wrong things pointed at (the dashed rings), whichever places they
// belong to: at the second she warns, and from the third on she only hints the area (a dotted ring round it for a moment,
// 「このへん、かな」): the find is always the player's. The six places are buttons for Tab and the screen reader (the
// decorations are part of the picture: a key points at what lies at the place, the run there if there is one); a pointer
// hits them by where it lands. Finding the writing is the one moment of impact: a short stop, the pool
// opening over the whole palm, the writing aglow, her surprised face, stars from it (the host's juice). With the use's
// art (`art.palm`, `art.lamp`), those pictures in place of the painted hand and the drawn lamp; the writing and the decorations are
// drawn by the game either way.

/** The hand's units (the field keeps this shape: 5 wide to 7 high). */
const W = PALM_W;
const H = PALM_H;
/** On a small palm, a finger's reach is at least this (px): a 44px target, the nearest place taken. */
const FINGER_HIT_PX = 22;
/** And a finger is on a decoration (or the writing) this near its box (px): the smallest run about 45px across with it. */
const MARK_TAP_PX = 16;
/** Her hot and cold comes again at most once in this (her lines: lines.ts). */
const TELL_AGAIN_MS = 3500;
/** The lamp near the writing this long before her hand tells (a lamp only passing by does not). */
const NEAR_DWELL_MS = 200;
/** The stop as the writing is found (ms). */
const FOUND_STOP_MS = 120;
/** A drag starts after this much movement (px); a shorter touch is a tap. */
const DRAG_PX = 10;
/** A finger's lamp rides this far above it (px). */
const FINGER_LIFT_PX = 52;
/**
 * What a lifted finger points at (2026-11-14 playtest: a finger held still to light what was above it, then lifted, pointed
 * at the place under the finger): a finger that holds the lamp still over a place for AIM_MS aims at what is lit (a ring
 * and 「離すと、ここ」), and lifting it points there; a tap (lifted sooner, not moved) points under the finger, and the lamp
 * goes there; a drag, or a still finger whose lamp lit no place, points at nothing. A finger's lamp shows LAMP_SHOW_MS after
 * it goes down (a tap never flashes the lamp above the finger first).
 */
const AIM_MS = 450;
const LAMP_SHOW_MS = 120;
const AIM_JA = t("離すと、ここ");
const SOUNDS = { found: "clue_new", wrong: "ui_tap" } as const;
/** Her fingers' twitch as the lamp comes near the writing (ms; skin.css's, before 3D), and how curled they stay with less motion. */
const TWITCH_MS = 520;
const STILL_CURL = 0.4;
/** The lamp going out after 「明日にする」 (ms). */
const LAMP_OUT_MS = 600;

/** The fingers' curl through a twitch (0 to 1 of TWITCH_MS): in, a little back out, and still. */
function twitch(at: number): number {
  if (at <= 0 || at >= 1) return 0;
  if (at < 0.3) return at / 0.3;
  if (at < 0.65) return 1 - (1.4 * (at - 0.3)) / 0.35;
  return -0.4 * (1 - (at - 0.65) / 0.35);
}
/**
 * The writing's glint (the stylesheet's rhythm before 3D: dark through 68% of the beat, brightest at 82%), a faint
 * steady sheen with less motion, and lit through once found.
 */
function glint(ms: number, everyMs: number, still: boolean, found: boolean): number {
  if (found) return 0.75;
  if (still) return 0.28;
  const phase = (ms % everyMs) / everyMs;
  return phase < 0.68 ? 0 : 0.85 * (phase < 0.82 ? (phase - 0.68) / 0.14 : (1 - phase) / 0.18);
}

/** A picture loaded (the use's own palm), or nothing if it would not load. */
const loadPicture = (src: string) => new Promise<HTMLImageElement | undefined>((resolve) => {
  const image = new Image();
  image.onload = () => resolve(image);
  image.onerror = () => resolve(undefined);
  image.src = src;
});

/**
 * Her palm painted for this play (pattern.ts), once the writing's fonts are in: the colours from skin.css's names, the
 * name and the decorations in Fasol SP Demo (its @font-face is skin.css's), FARHANA in the game's face.
 */
function usePainting(params: MehndiParams, latin: string | null, picture: string | undefined, host: RefObject<HTMLElement | null>) {
  const [painting, setPainting] = useState<ReturnType<typeof paintPalm3d> | null>(null);
  useEffect(() => {
    const element = host.current;
    if (!element) return;
    let gone = false;
    const style = getComputedStyle(element);
    const named = (name: string, fallback: string) => style.getPropertyValue(name).trim() || fallback;
    const colours: PalmColours = {
      skin: named("--mehndi-hidden-name-skin-fill", "#efc6a8"),
      crease: named("--mehndi-hidden-name-crease-line", "#c99677"),
      henna: named("--mehndi-hidden-name-henna-fill", "#c4541c"),
      line: named("--mehndi-hidden-name-ink-line", "#8f3f17"),
      writing: named("--mehndi-hidden-name-writing-fill", "#7a3010"),
    };
    const fonts: PalmFonts = { lettering: "\"Fasol SP Demo\", \"Noto Sans JP\", sans-serif", sans: named("--ds-font-sans", "sans-serif") };
    const loading = document.fonts
      ? [document.fonts.load(`16px ${fonts.lettering}`, `abcdefghijklmnopqrstuvwxyz${latin ?? ""}`), document.fonts.load(`bold 10px ${fonts.sans}`, "FARHANA")]
      : [];
    void Promise.all([Promise.allSettled(loading), picture ? loadPicture(picture) : Promise.resolve(undefined)]).then(([, image]) => {
      if (!gone) setPainting(paintPalm3d(params, latin, colours, fonts, image));
    });
    return () => { gone = true; };
  }, [params.target, params.text, latin, picture]);
  return painting;
}

/**
 * Her palm on the page: in 3D (palm3d.ts) where there is WebGL, its light following the lamp the stylesheet places (read
 * back each frame from the palm's --mehndi-lamp-x, -y, -r and -k), her fingers curling as the palm's data-near comes on,
 * the writing glinting, the lamp going out after 「明日にする」. Without WebGL, the painting as a picture, dim, and lit in
 * the lamp's pool (skin.css's masks, as before 3D), the writing over it with its glint.
 */
function PalmPicture({ painting, palm, still, ending, glintEveryMs }: {
  painting: ReturnType<typeof paintPalm3d>; palm: RefObject<HTMLDivElement | null>; still: boolean; ending: string | undefined; glintEveryMs: number;
}) {
  const holder = useRef<HTMLDivElement>(null);
  const [flat, setFlat] = useState(false);
  const state = useRef({ still, ending, glintEveryMs, endedAt: 0 });
  if (state.current.ending !== ending) state.current.endedAt = performance.now();
  state.current = { ...state.current, still, ending, glintEveryMs };
  useEffect(() => {
    const box = palm.current;
    if (!holder.current || !box) return;
    // A canvas of its own each time (a context once lost, as the last one's on cleanup, never comes back).
    const element = holder.current.appendChild(document.createElement("canvas"));
    element.className = "mg-mehndi-hidden-name-picture";
    const view = createPalm3d(element, painting);
    if (!view) {
      element.remove();
      setFlat(true);
      return;
    }
    const size = () => view.resize(box.clientWidth, box.clientHeight);
    size();
    const watch = typeof ResizeObserver === "function" ? new ResizeObserver(size) : null;
    watch?.observe(box);
    let near = false;
    let nearAt = Number.NEGATIVE_INFINITY;
    let frame = 0;
    const draw = (now: number) => {
      frame = requestAnimationFrame(draw);
      const { still: calm, ending: end, glintEveryMs: every, endedAt } = state.current;
      const style = getComputedStyle(box);
      const width = box.clientWidth || 1;
      const flicker = Number.parseFloat(style.getPropertyValue("--mehndi-lamp-k")) || 1;
      const isNear = box.hasAttribute("data-near");
      if (isNear && !near) nearAt = now;
      near = isNear;
      const out = end === "button" || end === "timeout" || end === "idle" ? Math.max(0, 1 - (now - endedAt) / LAMP_OUT_MS) : 1;
      view.render({
        x: ((Number.parseFloat(style.getPropertyValue("--mehndi-lamp-x")) || 0) / 100) * W,
        y: ((Number.parseFloat(style.getPropertyValue("--mehndi-lamp-y")) || 0) / 100) * H,
        r: ((Number.parseFloat(style.getPropertyValue("--mehndi-lamp-r")) || 0) / width) * W * flicker,
        lamp: out,
        glint: glint(now, every, calm, end === "found"),
        curl: calm ? (near ? STILL_CURL : 0) : twitch((now - nearAt) / TWITCH_MS),
      });
    };
    frame = requestAnimationFrame(draw);
    return () => {
      cancelAnimationFrame(frame);
      watch?.disconnect();
      view.dispose();
      element.remove();
    };
  }, [painting]);
  const pictures = useMemo(() => (flat
    ? { colour: painting.colour.toDataURL(), letters: painting.letters.toDataURL(), writing: painting.writing.toDataURL() }
    : null), [flat, painting]);
  if (pictures) return (
    <>
      <div className="mg-mehndi-hidden-name-dark" aria-hidden="true"><img className="mg-mehndi-hidden-name-picture" src={pictures.colour} alt="" /></div>
      <div className="mg-mehndi-hidden-name-lit" aria-hidden="true">
        <img className="mg-mehndi-hidden-name-picture" src={pictures.colour} alt="" />
        <img className="mg-mehndi-hidden-name-picture" src={pictures.letters} alt="" />
        <img className="mg-mehndi-hidden-name-picture mg-mehndi-hidden-name-writing" src={pictures.writing} alt="" />
      </div>
    </>
  );
  return <div ref={holder} className="mg-mehndi-hidden-name-3d" aria-hidden="true" />;
}

/** What a point points at, as a key: the thing, or the place itself. */
const pointedKey = (pointed: MehndiPointed | null) => (pointed ? pointed.mark?.id ?? `place-${pointed.spot}` : null);
/** A point of the hand as a share of the palm. */
const share = ({ x, y }: { x: number; y: number }) => ({ left: `${(x / W) * 100}%`, top: `${(y / H) * 100}%` });
/** A ring's width (a diameter in the hand's units) in the palm's own unit. */
const across = (diameter: number) => `${((diameter / W) * 100).toFixed(2)}cqw`;

const mehndiFieldFor = (tuning: MehndiTuning) => function MehndiField({ params, setup, view, live, search, active, frames, names, art, still, sound, vibrate }: SearchFieldProps<MehndiParams, MehndiOutcome>) {
  const palm = useRef<HTMLDivElement>(null);
  // The lamp starts over the fingers, away from every place the writing may hide.
  const lamp = useRef({ x: 150 / W, y: 60 / H });
  /**
   * A finger (or the mouse) down on the palm: where it went down and when, whether it has moved (a drag), whether its lamp
   * shows yet, where its lamp would be, and when and where the lamp last came to rest (an aim needs it still).
   */
  const press = useRef<{
    id: number; x: number; y: number; at: number; moved: boolean; shown: boolean; lamp: { x: number; y: number };
    restAt: number; restX: number; restY: number;
  } | null>(null);
  const latin = names.playerLatin ?? null;
  /** The things that can be pointed at by themselves: the runs of decorations drawn and the writing (for the frames too). */
  const marks = useMemo(() => mehndiMarks(params, latin), [params.target, params.text, latin]);
  const marksRef = useRef(marks);
  marksRef.current = marks;
  /** What a resting lamp aims at (lifting the finger points there), shown by a ring: a thing, or a place. */
  const [aim, setAim] = useState<MehndiPointed | null>(null);
  const play = useRef({ sound, vibrate });
  play.current = { sound, vibrate };
  const kit = useMiniGameKit();
  const kitRef = useRef(kit);
  kitRef.current = kit;
  const writingRing = useRef<HTMLSpanElement>(null);
  const target = setup.rounds[0].targets[0];
  const ending = view.ending;
  /**
   * Her word, by the thing or the place it is about (`about`: that thing's or place's key; her hint is by the writing's
   * area), since when and for how long (a longer word shows longer: lines.ts).
   */
  const [said, setSaid] = useState<{ x: number; y: number; textJa: string; at: number; forMs: number; about: string; hint?: boolean } | null>(null);
  /**
   * The wrong things and places pointed at by hand (each once: their dashed rings), what the look's latest search pointed
   * at (the effect below reads it once), and how many words about decorations she has said (they come in turn).
   */
  const [pointedAt, setPointedAt] = useState<MehndiPointedAt[]>([]);
  const lastPointed = useRef<MehndiPointed | null>(null);
  const decoyWords = useRef(0);
  const clockMs = useRef(0);
  /**
   * Her hand's hot and cold: whether the lamp is near the writing and since when, when the lamp last moved, when she last
   * said something, whether she has for this visit near it or this rest elsewhere, and how many of each she has said.
   */
  const near = useRef(false);
  const nearSince = useRef(0);
  const movedAt = useRef(0);
  const told = useRef({ at: Number.NEGATIVE_INFINITY, near: false, linger: false, nearCount: 0, lingerCount: 0 });
  const liveRef = useRef(live);
  liveRef.current = live && !ending;

  const place = (x: number, y: number, glide: boolean) => {
    const next = { x: Math.min(1, Math.max(0, x)), y: Math.min(1, Math.max(0, y)) };
    // A move to another place lets her tease a long look there again.
    if (Math.hypot((next.x - lamp.current.x) * W, (next.y - lamp.current.y) * H) > MEHNDI_HIT / 2) told.current.linger = false;
    lamp.current = next;
    movedAt.current = clockMs.current;
    const box = palm.current;
    if (!box) return;
    box.style.setProperty("--mehndi-lamp-x", `${lamp.current.x * 100}%`);
    box.style.setProperty("--mehndi-lamp-y", `${lamp.current.y * 100}%`);
    box.toggleAttribute("data-glide", glide);
    // The lamp near the writing: her fingers curl in (each time it comes near); her word comes from the frames.
    const close = mehndiNear(lamp.current.x * W, lamp.current.y * H, params.target, tuning.nearUnits);
    if (close !== near.current) {
      near.current = close;
      nearSince.current = clockMs.current;
      if (!close) told.current.near = false;
      box.toggleAttribute("data-near", close);
    }
  };
  useEffect(() => { place(lamp.current.x, lamp.current.y, false); }, []);
  /** What the lamp is on (a thing under it, or a place within reach). */
  const lit = () => mehndiPointAt(marksRef.current, lamp.current.x * W, lamp.current.y * H);
  /** Her word for the hot and cold, in turn from its list, at most once in TELL_AGAIN_MS. */
  const tell = (kind: "near" | "linger", ms: number) => {
    const state = told.current;
    state.at = ms;
    if (kind === "near") {
      state.near = true;
      // She knows what is written where (her name for the player, her own secret), or not (FARHANA's own).
      const lines = params.text === "farhana" ? NEAR_WONDERS_JA : NEAR_KNOWS_JA;
      kitRef.current.react(params.text === "farhana" ? "surprise" : "tease", lines[state.nearCount++ % lines.length]);
    } else {
      state.linger = true;
      kitRef.current.react("tease", LINGER_JA[state.lingerCount++ % LINGER_JA.length]);
    }
  };
  // The lamp's flame flickers a little (the pool's edge breathes; not with less motion); her word fades on the play's
  // clock; a finger's lamp shows a moment after it goes down, and resting still over a thing or a place it aims there; the
  // lamp a moment near the writing, or held long on a decoration or another place, brings her hot and cold again and again
  // (TELL_AGAIN_MS apart).
  useEffect(() => frames((ms) => {
    clockMs.current = ms;
    if (!still) palm.current?.style.setProperty("--mehndi-lamp-k", (1 + 0.014 * Math.sin(ms * 0.0377) + 0.008 * Math.sin(ms * 0.0911)).toFixed(4));
    setSaid((current) => (current && ms - current.at >= current.forMs ? null : current));
    const down = press.current;
    if (down && !down.shown && ms - down.at >= LAMP_SHOW_MS) {
      down.shown = true;
      place(down.lamp.x, down.lamp.y, false);
    }
    const aiming = down && down.shown && liveRef.current && ms - down.restAt >= AIM_MS ? lit() : null;
    setAim((current) => (pointedKey(current) === pointedKey(aiming) ? current : aiming));
    if (!liveRef.current || ms - told.current.at < TELL_AGAIN_MS || (down && !down.shown)) return;
    if (near.current && !told.current.near && ms - nearSince.current >= NEAR_DWELL_MS) tell("near", ms);
    else if (!near.current && !told.current.linger && ms - movedAt.current >= tuning.lingerMs) {
      const on = lit();
      if (on && on.spot !== target) tell("linger", ms);
    }
  }), [frames, still]);
  // Her answer to a wrong thing or place, by it: her word about decorations (in turn) or about the pattern there, her
  // warning, or her hint (「このへん、かな」 over a dotted ring round the writing's area; the lamp stays where the player
  // pointed). Which of them is lines.ts's (mehndiAnswer): by the wrong things pointed at so far (`count`: the dashed
  // rings), and whether this one is new (`fresh`) or one pointed at again.
  const say = (hit: MehndiPointed, pointed: { count: number; fresh: boolean }) => {
    const decoration = hit.mark !== null && hit.mark.id !== MEHNDI_WRITING_MARK;
    const answer = mehndiAnswer(MEHNDI_SPOTS[hit.spot], decoration, pointed, tuning.hintAfter, decoyWords.current);
    if (answer.decoyWord) decoyWords.current += 1;
    const where = answer.hint ? MEHNDI_PLACES[params.target] : hit.mark ?? MEHNDI_PLACES[MEHNDI_SPOTS[hit.spot]];
    setSaid({
      x: where.x, y: where.y, textJa: answer.textJa, at: clockMs.current, forMs: mehndiSaidMs(answer.textJa), about: pointedKey(hit)!,
      ...(answer.hint ? { hint: true } : {}),
    });
  };
  /** A new wrong thing or place: the sound, her teasing face, and her answer (`count`: the wrong things so far, this one among them). */
  const wrong = (hit: MehndiPointed, count: number) => {
    play.current.sound(SOUNDS.wrong);
    kitRef.current.react("tease");
    say(hit, { count, fresh: true });
  };
  // A place pointed at (by hand or by おまかせ): the lamp goes to it (to the thing pointed at, if it was one); the writing
  // found rings; a wrong place, her answer and her teasing face.
  const searches = view.searched.length;
  useEffect(() => {
    if (!searches) return;
    const last = view.searched[searches - 1];
    const mark = lastPointed.current?.spot === last ? lastPointed.current.mark : null;
    lastPointed.current = null;
    const to = mark ?? MEHNDI_PLACES[MEHNDI_SPOTS[last]];
    place(to.x / W, to.y / H, true);
    if (last === target) {
      // The find: the writing lit, a short stop, stars from it, her face.
      play.current.sound(SOUNDS.found);
      play.current.vibrate("success");
      kitRef.current.juice.hitStop(FOUND_STOP_MS);
      kitRef.current.juice.burst(writingRing.current, "star", 0.9);
      // Her surprise always shows at the find (over a hot-and-cold word or a tease just before: 2026-11-14 playtest).
      kitRef.current.react("surprise", undefined, { over: true });
    } else wrong({ spot: last, mark }, mehndiWrongRings(params.target, view.searched, pointedAt, marks).length);
  }, [searches]); // each place pointed at once

  /**
   * Points at a thing or a place (marks.ts decides what that does: mehndiPointing): the look's search of its place; or,
   * for a wrong place the look has already counted, a new wrong thing in it (her answer and her teasing face, as for any
   * wrong thing: a player cannot see which place a decoration belongs to) or one pointed at again (her word again, or her
   * hint once she has warned: never a dead press). A new wrong thing or place is remembered for its dashed ring. The
   * second tap of a double tap (the same thing again while her word about it still shows) changes nothing: her word, or
   * her hint, stays to be read.
   */
  const pointAt = (hit: MehndiPointed) => {
    const { search: spot, ring, count } = mehndiPointing(params.target, view.searched, pointedAt, marks, hit);
    if (ring) setPointedAt((current) => (current.some((item) => item.spot === ring.spot && item.markId === ring.markId) ? current : [...current, ring]));
    if (spot !== null) {
      lastPointed.current = hit;
      search(spot);
    } else if (ring) wrong(hit, count);
    else if (said?.about !== pointedKey(hit)) say(hit, { count, fresh: false });
  };
  /**
   * Where a pointer's lamp is (in the palm's share): a finger's rides above it, so the finger does not hide what it lights,
   * and follows a finger that runs on below the palm (the finger's own place is not held at the palm's lower edge:
   * 2026-11-17 review, on a 320 × 568 phone the lamp stopped 52px above that edge and never came down to the wrist). The
   * lamp itself stays on the palm (`place`).
   */
  const lampOf = (event: PointerEvent<HTMLDivElement>, box: HTMLDivElement) => {
    const point = fieldPoint(event, box);
    if (event.pointerType !== "touch") return { ...point, lifted: false };
    const { top, height } = box.getBoundingClientRect();
    return { x: point.x, y: height ? (event.clientY - top - FINGER_LIFT_PX) / height : point.y, lifted: true };
  };
  const onPointerDown = (event: PointerEvent<HTMLDivElement>) => {
    if (event.button !== 0 || !live || !palm.current) return;
    palm.current.setPointerCapture?.(event.pointerId);
    const at = lampOf(event, palm.current);
    const now = clockMs.current;
    // A finger's lamp shows a moment later (the frames), a mouse's at once (it is the pointer).
    press.current = {
      id: event.pointerId, x: event.clientX, y: event.clientY, at: now, moved: false, shown: !at.lifted, lamp: { x: at.x, y: at.y },
      restAt: now, restX: event.clientX, restY: event.clientY,
    };
    if (!at.lifted) place(at.x, at.y, false);
    active();
  };
  const onPointerMove = (event: PointerEvent<HTMLDivElement>) => {
    const down = press.current;
    if (!down || down.id !== event.pointerId || !palm.current) return;
    if (Math.hypot(event.clientX - down.x, event.clientY - down.y) > DRAG_PX) down.moved = true;
    // The lamp comes to rest where it stays within a small reach (a finger's tremble keeps it at rest).
    if (Math.hypot(event.clientX - down.restX, event.clientY - down.restY) > DRAG_PX) {
      down.restAt = clockMs.current;
      down.restX = event.clientX;
      down.restY = event.clientY;
    }
    const at = lampOf(event, palm.current);
    down.lamp = { x: at.x, y: at.y };
    if (down.moved) down.shown = true;
    if (down.shown) place(at.x, at.y, false);
    active();
  };
  const onPointerUp = (event: PointerEvent<HTMLDivElement>) => {
    const down = press.current;
    press.current = null;
    setAim(null);
    if (!down || down.id !== event.pointerId || !palm.current || !live) return;
    const now = clockMs.current;
    // The lamp held still over a thing or a place (its aim ring showing), then the finger lifted: what is lit is what is pointed at.
    const aimed = down.shown && now - down.restAt >= AIM_MS ? lit() : null;
    if (aimed) {
      pointAt(aimed);
      return;
    }
    if (!down.moved && now - down.at < AIM_MS) {
      // A tap (lifted before any aim): the lamp to it, and what is there pointed at (what is lit then is what was pointed
      // at): a thing under the finger, a place within a finger's reach, or a thing a finger's width away.
      const point = fieldPoint(event, palm.current);
      place(point.x, point.y, true);
      const width = palm.current.getBoundingClientRect().width;
      const unit = width ? W / width : 0;
      const hit = mehndiPointAt(marks, point.x * W, point.y * H, Math.max(MEHNDI_HIT, FINGER_HIT_PX * unit), Math.max(MEHNDI_MARK_PAD, MARK_TAP_PX * unit));
      if (hit) pointAt(hit);
    }
    // Else a look (a drag, or a still finger whose lamp lit nothing to point at): nothing is pointed at.
  };
  const onFocus = (event: FocusEvent<HTMLButtonElement>, spot: MehndiSpot) => {
    // Tab brings the lamp (a focus the host gives at the start, after a finger, does not move it).
    if (event.currentTarget.matches(":focus-visible")) place(MEHNDI_PLACES[spot].x / W, MEHNDI_PLACES[spot].y / H, true);
  };

  const painting = usePainting(params, latin, art.palm, palm);
  // The writing ringed once found; the wrong things and places pointed at, each with a dashed ring (a decoration's round
  // the decoration); her hint's ring for a moment.
  const shownWriting = ending?.kind === "found";
  const wrongs = mehndiWrongRings(params.target, view.searched, pointedAt, marks);
  const ring = mehndiWritingRing(params.target);
  const hintRing = mehndiHintRing(params.target);
  const aimRing = aim?.mark ? mehndiMarkRing(aim.mark) : null;
  // The pool never smaller than a fingertip on a small phone.
  const pool = { "--mehndi-lamp-r": `max(${tuning.lampPct}cqw, 18px)`, "--mehndi-glint-every": `${Math.max(400, tuning.glintEveryMs)}ms` } as CSSProperties;
  return (
    <div className="mg-mehndi-hidden-name" data-ending={ending?.kind} data-art-palm={art.palm ? true : undefined}>
      <div className="mg-mehndi-hidden-name-palm" ref={palm} style={pool} onPointerDown={onPointerDown} onPointerMove={onPointerMove} onPointerUp={onPointerUp}
        onPointerCancel={() => { press.current = null; setAim(null); }}>
        {painting && <PalmPicture painting={painting} palm={palm} still={still} ending={ending?.kind} glintEveryMs={Math.max(400, tuning.glintEveryMs)} />}
        <span className="mg-mehndi-hidden-name-glow" aria-hidden="true" />
        <span className="mg-mehndi-hidden-name-lamp mg-play-object" aria-hidden="true">
          {art.lamp ? <img src={art.lamp} alt="" /> : (
            <svg viewBox="0 0 24 32" focusable="false">
              <path d="M8 4 h8 M12 0 v4" className="mg-mehndi-hidden-name-brass-line" />
              <path d="M6 6 h12 l-1 4 h-10 z M7 26 h10 l2 4 h-14 z" className="mg-mehndi-hidden-name-brass" />
              <rect x="7" y="10" width="10" height="16" rx="3" className="mg-mehndi-hidden-name-glass" />
              <ellipse cx="12" cy="19" rx="2.2" ry="3.6" className="mg-mehndi-hidden-name-flame" />
            </svg>
          )}
        </span>
        {wrongs.map((wrong) => (
          <span key={wrong.key} className="mg-mehndi-hidden-name-mark-ring" data-wrong
            style={wrong.diameter === null ? share(wrong) : { ...share(wrong), width: across(wrong.diameter) }} aria-hidden="true" />
        ))}
        {/* What a resting lamp aims at: lifting the finger points there (what is lit is what is chosen). */}
        {aim !== null && (
          <span key={`aim-${pointedKey(aim)}`} className="mg-mehndi-hidden-name-aim"
            style={aimRing ? { ...share(aimRing), width: across(aimRing.diameter) } : share(MEHNDI_PLACES[MEHNDI_SPOTS[aim.spot]])}
            data-testid="mehndi-aim" aria-hidden="true"><span>{AIM_JA}</span></span>
        )}
        {shownWriting && <span ref={writingRing} className="mg-mehndi-hidden-name-mark-ring" data-writing aria-hidden="true"
          style={{ ...share(ring), width: across(ring.diameter) }} />}
        {/* Her hint's ring: round the writing's area, as wide as marks.ts says (no decoration inside it). */}
        {said?.hint && <span key={`hint-${said.at}`} className="mg-mehndi-hidden-name-hint-ring" style={{ ...share(hintRing), width: across(hintRing.diameter) }}
          aria-hidden="true" />}
        {said && (
          <span key={said.at} className="mg-mehndi-hidden-name-said" data-below={said.y < H * 0.4 || undefined} data-hint={said.hint || undefined}
            style={{
              "--mehndi-said-x": `${((said.x / W) * 100).toFixed(2)}cqw`, top: `${(said.y / H) * 100}%`,
              ...(said.hint ? { "--mehndi-hint-r": across(hintRing.diameter / 2) } : {}),
            } as CSSProperties} role="status">{said.textJa}</span>
        )}
        {MEHNDI_SPOTS.map((spot, index) => (
          <button key={spot} type="button" className="mg-mehndi-hidden-name-spot" data-testid={`minigame-spot-${index}`}
            aria-disabled={!live || undefined} aria-label={MEHNDI_PLACES[spot].labelJa} style={share(MEHNDI_PLACES[spot])}
            onFocus={(event) => onFocus(event, spot)} onClick={() => {
              // Keys point at what lies at the place, where the lamp came by Tab: the run of decorations on it, if one
              // lies there (her word is then about what the lamp shows; 2026-11-17 review: she said 「孔雀の羽だけ」 with a
              // run lit under the focus ring), else the place itself. Pointed at again: her word again, never a dead press.
              if (!live) return;
              const at = mehndiPointAt(marks, MEHNDI_PLACES[spot].x, MEHNDI_PLACES[spot].y);
              pointAt(at?.spot === index ? at : { spot: index, mark: null });
            }} />
        ))}
      </div>
    </div>
  );
};

/** The hidden name as a search skin for a tuning (Debug's room retunes it): its game, rules, words and field. */
export const mehndiSkinFor = (tuning: MehndiTuning): SearchSkin<MehndiParams, MehndiOutcome> => ({
  game: mehndiGameFor(tuning),
  rules: mehndiRulesFor(tuning),
  hintJa: MEHNDI_HINT_JA,
  buttons: [{ id: "later", labelJa: t("明日にする"), hintJa: t("今夜は探すのをやめて、明日にします。"), tone: "secondary" }],
  autoJa: t("おまかせで探しています"),
  // The writing lit and ringed, or the lamp going out, before the outcome shows.
  endDelayMs: (ending, still) => (still ? 900 : ending.kind === "found" ? 1500 : 1100),
  Field: mehndiFieldFor(tuning),
});
export const mehndiSkin = mehndiSkinFor(MEHNDI_TUNING);
