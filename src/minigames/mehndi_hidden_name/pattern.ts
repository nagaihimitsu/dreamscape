import { MEHNDI_PLACES, MEHNDI_WRITING } from "./marks";
import type { MehndiParams } from "./rules";
import { WRITING_BASELINE, writingSize } from "./writing";

// Her palm and its mehndi, painted on a 2D canvas in the hand's units (300 × 420; Skin.tsx's field and marks.ts's places),
// for the 3D palm (palm3d.ts) to wear as its texture. The user's decisions of 2026-12-02 (「今の模様はアルバムのと全然違う」
// 「今のミニゲームの絵ではなくてアルバムの絵のほうに」「もっと似せられる」): the hand and its henna are copied from the album's
// picture of that night (gt_album_j090, turned fingers up: the same way round as the field, the thumb on the right):
// - the hand: pale skin inside a dark drawn outline, the fingers narrowing to round tips;
// - the henna: a vivid orange laid on thick, thin lines of skin between its shapes, no outline of another colour;
// - every fingertip dyed solid nearly halfway down (darker toward the tip), three curved bands under it, then a fern of
//   plump leaves up the finger (the ring finger: pairs of dots, and the feather's quill running up into it);
// - the peacock feather over the little finger's half of the palm: its shaft from the ring finger down to the eye above
//   the heel, long barbs flowing down and out from it to the palm's edge, rings round the eye, more barbs fanning below
//   it to the wrist; the eye an orange disc with a heart drawn in skin;
// - big hearts under the middle and index fingers; a band with a row of beads of skin curving from the middle of the palm
//   to the thumb's web, a few leaves along it (the place 「親指の付け根の蔓」); big hearts and drops over the thumb's mound;
// - a bracelet round the wrist, scalloped, rows of dots under it, large to small.
// What the story needs and the album's palm has not is kept small: a thin fern down the middle of the palm (the place
// 「真ん中の蔓」), a little flower left in skin on the index finger's dyed tip and one of hearts by the little finger (the
// places of those names). The places the look counts (marks.ts) stay where they were.
//
// The writing is painted on a sheet of its own, each letter ringed with a thin line of skin (the henna never touches it:
// in place of the old vine and feather gaps), which the 3D palm shows only in the lamp's light: in the dark there is no
// letter to see. Nothing is random: the same lines every time. Browser only (a canvas): the story checks never load it.

/** Texture pixels per unit of the hand. */
export const PALM_TEXTURE_SCALE = 4;
export const PALM_W = 300;
export const PALM_H = 420;

/** The colours the painting uses (Skin.tsx reads them from skin.css's names). */
export interface PalmColours {
  skin: string;
  /** The hand's drawn outline, and the lines of her palm. */
  outline: string;
  crease: string;
  henna: string;
  /** The darker henna of the fingertips' ends and the eye's heart. */
  deep: string;
  writing: string;
}
/** The fonts of the writing (Fasol SP Demo for a name; the game's face for FARHANA). */
export interface PalmFonts { lettering: string; sans: string }

/** A finger's bar: turned about (cx, cy); `tip`: how far the fingertip is dyed. */
export interface PalmFinger { x: number; y: number; width: number; height: number; rotate: number; cx: number; cy: number; tip: number }
/** The four fingers and the thumb, little finger first (the hand's right edge is the thumb). */
export const PALM_FINGERS: readonly PalmFinger[] = [
  { x: 66, y: 118, width: 34, height: 140, rotate: -7, cx: 83, cy: 248, tip: 36 },
  { x: 103, y: 66, width: 38, height: 190, rotate: -2, cx: 122, cy: 246, tip: 56 },
  { x: 144, y: 44, width: 40, height: 210, rotate: 0, cx: 164, cy: 254, tip: 62 },
  { x: 187, y: 70, width: 37, height: 186, rotate: 5, cx: 205, cy: 246, tip: 54 },
  { x: 215, y: 212, width: 38, height: 108, rotate: 27, cx: 234, cy: 320, tip: 44 },
];
const PINKY = 0;
const RING = 1;
const THUMB = 4;
/** The palm's outline and the wrist (the wrist runs on off the picture's foot). */
export const PALM_OUTLINE = "M66 214 C60 280 70 350 100 384 L200 384 C232 352 244 300 236 228 C236 214 224 206 212 206 L84 206 C72 206 66 210 66 214 Z";
export const PALM_WRIST = "M100 376 L200 376 C204 392 206 406 208 420 L92 420 C94 406 96 392 100 376 Z";
/** The two short lines in the middle of her palm (the album draws only these). */
const CREASES = ["M156 270 l24 -5", "M158 279 l17 -3"];

type Ctx = CanvasRenderingContext2D;
const TAU = Math.PI * 2;

/** A finger's outline in its own frame (not turned): narrowing to the tip, the tip round. */
function fingerPath(finger: PalmFinger): Path2D {
  const middle = finger.x + finger.width / 2;
  const base = finger.width / 2;
  const tip = base * 0.76;
  const round = tip * 1.15;
  const path = new Path2D();
  path.moveTo(middle - base, finger.y + finger.height);
  path.lineTo(middle - tip, finger.y + round);
  path.ellipse(middle, finger.y + round, tip, round, 0, Math.PI, TAU);
  path.lineTo(middle + base, finger.y + finger.height);
  path.closePath();
  return path;
}
/** Draws in a finger's own frame (turned as it lies). */
function inFinger(ctx: Ctx, finger: PalmFinger, draw: () => void) {
  ctx.save();
  if (finger.rotate) {
    ctx.translate(finger.cx, finger.cy);
    ctx.rotate((finger.rotate * Math.PI) / 180);
    ctx.translate(-finger.cx, -finger.cy);
  }
  draw();
  ctx.restore();
}

/** The hand's shapes, each filled or stroked (`paint`): the fingers, the palm, the wrist, the webs and the thumb's root. */
function handShapes(ctx: Ctx, paint: (path: Path2D) => void) {
  for (const finger of PALM_FINGERS) inFinger(ctx, finger, () => paint(fingerPath(finger)));
  paint(new Path2D(PALM_OUTLINE));
  paint(new Path2D(PALM_WRIST));
  // The webs between the fingers' roots, so the palm's top edge runs on without notches.
  paint(new Path2D("M70 222 Q150 196 232 222 L232 240 L70 240 Z"));
  // The thumb's root, rounded into the heel of the palm.
  paint(new Path2D("M234 232 C262 280 266 330 232 362 L200 384 L200 260 Z"));
}
/** The hand's silhouette, filled. */
export function paintHand(ctx: Ctx, fill: string) {
  ctx.fillStyle = fill;
  handShapes(ctx, (path) => ctx.fill(path));
}
/** The hand's drawn outline (the album's line): round the whole hand and down between the fingers, outside the silhouette. */
function paintOutline(ctx: Ctx, colour: string) {
  ctx.strokeStyle = colour;
  line(ctx, 3.4);
  handShapes(ctx, (path) => ctx.stroke(path));
  ctx.save();
  ctx.globalCompositeOperation = "destination-out";
  handShapes(ctx, (path) => ctx.fill(path));
  ctx.restore();
}

// The henna's strokes and shapes.
const line = (ctx: Ctx, width: number) => { ctx.lineWidth = width; ctx.lineCap = "round"; ctx.lineJoin = "round"; };
function dot(ctx: Ctx, x: number, y: number, r: number) {
  ctx.beginPath();
  ctx.arc(x, y, r, 0, TAU);
  ctx.fill();
}
/** A heart's outline, its point toward `angle` (0: down), `size` about its half width. */
function heartPath(ctx: Ctx, x: number, y: number, size: number, angle: number, paint: () => void) {
  ctx.save();
  ctx.translate(x, y);
  ctx.rotate(angle);
  ctx.beginPath();
  ctx.moveTo(0, size * 0.95);
  ctx.bezierCurveTo(-size * 1.15, size * 0.1, -size * 0.75, -size * 0.95, 0, -size * 0.35);
  ctx.bezierCurveTo(size * 0.75, -size * 0.95, size * 1.15, size * 0.1, 0, size * 0.95);
  paint();
  ctx.restore();
}
const heart = (ctx: Ctx, x: number, y: number, size: number, angle = 0) => heartPath(ctx, x, y, size, angle, () => ctx.fill());
/** A drop: round at (x, y), drawn out to a point `length` toward `angle`. */
function drop(ctx: Ctx, x: number, y: number, angle: number, length: number, width: number) {
  ctx.save();
  ctx.translate(x, y);
  ctx.rotate(angle);
  ctx.beginPath();
  ctx.moveTo(length, 0);
  ctx.bezierCurveTo(length * 0.45, width * 0.95, -width * 1.3, width * 1.3, -width * 1.25, 0);
  ctx.bezierCurveTo(-width * 1.3, -width * 1.3, length * 0.45, -width * 0.95, length, 0);
  ctx.fill();
  ctx.restore();
}
/** A plump leaf: its point at (x, y), swelling to a round end `length` away toward `angle`. */
const plump = (ctx: Ctx, x: number, y: number, angle: number, length: number, width: number) =>
  drop(ctx, x + Math.cos(angle) * length, y + Math.sin(angle) * length, angle + Math.PI, length, width);
/** A flower of hearts round (x, y), their points in, a dot in its middle. */
function heartFlower(ctx: Ctx, x: number, y: number, size: number, petals: number) {
  for (let petal = 0; petal < petals; petal++) {
    const angle = (petal * TAU) / petals;
    heart(ctx, x + Math.sin(angle) * size * 1.25, y - Math.cos(angle) * size * 1.25, size * 0.72, angle + Math.PI);
  }
  dot(ctx, x, y, size * 0.32);
}

type Point = readonly [number, number];
type Cubic = readonly [Point, Point, Point, Point];
/** A point of a cubic curve, and its direction there (a unit vector). */
function onCurve(curve: Cubic, t: number): { x: number; y: number; dx: number; dy: number } {
  const u = 1 - t;
  const [p0, p1, p2, p3] = curve;
  const x = u * u * u * p0[0] + 3 * u * u * t * p1[0] + 3 * u * t * t * p2[0] + t * t * t * p3[0];
  const y = u * u * u * p0[1] + 3 * u * u * t * p1[1] + 3 * u * t * t * p2[1] + t * t * t * p3[1];
  const dx = 3 * u * u * (p1[0] - p0[0]) + 6 * u * t * (p2[0] - p1[0]) + 3 * t * t * (p3[0] - p2[0]);
  const dy = 3 * u * u * (p1[1] - p0[1]) + 6 * u * t * (p2[1] - p1[1]) + 3 * t * t * (p3[1] - p2[1]);
  const length = Math.hypot(dx, dy) || 1;
  return { x, y, dx: dx / length, dy: dy / length };
}
const strokeCurve = (ctx: Ctx, curve: Cubic, width: number) => {
  line(ctx, width);
  ctx.beginPath();
  ctx.moveTo(...curve[0]);
  ctx.bezierCurveTo(...curve[1], ...curve[2], ...curve[3]);
  ctx.stroke();
};
/**
 * A fern (the album's fingers): its stem along the curve and a pair of plump leaves every `step` (in t), each leaning
 * `sweep` off the way the curve runs (toward its end), as long as `length`.
 */
function fern(ctx: Ctx, curve: Cubic, { length, width, step, sweep = 0.8, stem = 1.7, from = 0.06, to = 0.94 }: {
  length: number; width: number; step: number; sweep?: number; stem?: number; from?: number; to?: number;
}) {
  strokeCurve(ctx, curve, stem);
  for (let t = from; t <= to + 1e-6; t += step) {
    const { x, y, dx, dy } = onCurve(curve, t);
    const angle = Math.atan2(dy, dx);
    for (const side of [-1, 1]) {
      const lean = angle + side * sweep;
      plump(ctx, x + Math.cos(lean) * 1.2, y + Math.sin(lean) * 1.2, lean, length, width);
    }
  }
}

/**
 * A finger's henna, in its own frame (the album's fingers): dyed solid from the tip nearly halfway down, darker toward
 * the tip; three curved bands under it; then, from its root up to the bands, a fern of plump leaves (the ring finger:
 * pairs of dots; the feather's quill comes up under them).
 */
function paintFinger(ctx: Ctx, finger: PalmFinger, index: number, colours: PalmColours) {
  const middle = finger.x + finger.width / 2;
  const half = finger.width / 2;
  const top = finger.y;
  const capEnd = top + finger.tip;
  const left = middle - half;
  const right = middle + half;
  inFinger(ctx, finger, () => {
    ctx.save();
    ctx.clip(fingerPath(finger));
    // The cap, its lower edge a shallow curve.
    const shade = ctx.createLinearGradient(0, top, 0, capEnd);
    shade.addColorStop(0, colours.deep);
    shade.addColorStop(0.75, colours.henna);
    ctx.fillStyle = shade;
    ctx.beginPath();
    ctx.moveTo(left - 2, top - 2);
    ctx.lineTo(right + 2, top - 2);
    ctx.lineTo(right + 2, capEnd - 3);
    ctx.quadraticCurveTo(middle, capEnd + 3, left - 2, capEnd - 3);
    ctx.closePath();
    ctx.fill();
    ctx.fillStyle = colours.henna;
    line(ctx, 2.4);
    for (const y of [capEnd + 4.5, capEnd + 9.5, capEnd + 14.5]) {
      ctx.beginPath();
      ctx.moveTo(left - 2, y - 3);
      ctx.quadraticCurveTo(middle, y + 3, right + 2, y - 3);
      ctx.stroke();
    }
    const from = capEnd + 21;
    const root = index === THUMB ? top + finger.height * 0.9 : Math.min(top + finger.height - 6, 200);
    if (index === RING) {
      for (let y = from + 2; y < from + 24; y += 9.5) {
        dot(ctx, middle - half * 0.42, y, 3.1);
        dot(ctx, middle + half * 0.42, y, 3.1);
      }
    } else {
      const length = half * (index === PINKY ? 0.62 : 0.7);
      fern(ctx, [[middle, root], [middle - 2.5, root - (root - from) / 3], [middle + 2.5, from + (root - from) / 3], [middle, from]],
        { length, width: length * 0.3, step: Math.min(0.5, 9.4 / Math.max(1, root - from)), sweep: 0.85, stem: 1.7, from: 0.07, to: 0.9 });
      if (index === PINKY) dot(ctx, middle, root + 3, 2.6);
    }
    ctx.restore();
  });
}

/**
 * The peacock's feather, the album's: its shaft from the ring finger down across the little finger's half of the palm to
 * the eye above the heel (it passes the place 「孔雀の羽の付け根」 under the fingers' roots); thick barbs flowing down and out
 * from the shaft, long to the palm's edge on the little finger's side and shorter on the other; two rings round the eye
 * and barbs fanning below it to the wrist; the eye a disc of henna with a heart drawn in skin.
 */
const FEATHER: Cubic = [[119, 170], [124, 226], [130, 282], [112, 332]];
function paintFeather(ctx: Ctx, colours: PalmColours) {
  strokeCurve(ctx, FEATHER, 2.6);
  line(ctx, 2.7);
  for (let t = 0.03; t < 0.9; t += 0.038) {
    const { x, y, dx, dy } = onCurve(FEATHER, t);
    // On the finger, short barbs; in the palm, long ones to its edge and, on the thumb's side, as far as the middle vine.
    const inPalm = Math.min(1, Math.max(0, (y - 204) / 22));
    for (const [side, reach] of [[1, 11 + inPalm * (46 + 22 * t)], [-1, 11 + inPalm * (t < 0.55 ? 20 : 20 - 30 * (t - 0.55))]] as const) {
      const nx = -dy * side;
      const ny = dx * side;
      ctx.beginPath();
      ctx.moveTo(x, y);
      ctx.quadraticCurveTo(x + nx * reach * 0.62 + dx * reach * 0.08, y + ny * reach * 0.62 + dy * reach * 0.08,
        x + nx * reach * 0.92 + dx * reach * 0.7, y + ny * reach * 0.92 + dy * reach * 0.7);
      ctx.stroke();
    }
  }
  const eye = onCurve(FEATHER, 1);
  ctx.save();
  ctx.translate(eye.x, eye.y);
  // Skin round the eye, the barbs fanning below it, its two rings, its disc and the heart.
  ctx.save();
  ctx.globalCompositeOperation = "destination-out";
  ctx.beginPath();
  ctx.ellipse(0, 0, 28, 30, 0, 0, TAU);
  ctx.fill();
  ctx.restore();
  line(ctx, 3);
  for (let degrees = 52; degrees <= 196; degrees += 13) {
    const angle = (degrees * Math.PI) / 180;
    const reach = Math.min(46, Math.max(10, (372 - (eye.y + 30 * Math.sin(angle))) / Math.max(0.35, Math.sin(angle))));
    const bend = angle + (degrees < 90 ? -0.3 : 0.3);
    ctx.beginPath();
    ctx.moveTo(Math.cos(angle) * 29, Math.sin(angle) * 31);
    ctx.quadraticCurveTo(Math.cos(bend) * (29 + reach * 0.5), Math.sin(bend) * (31 + reach * 0.5), Math.cos(angle) * (29 + reach), Math.sin(angle) * (31 + reach));
    ctx.stroke();
  }
  for (const [rx, ry] of [[24.5, 26.5], [18.5, 20.5]] as const) {
    ctx.beginPath();
    ctx.ellipse(0, 0, rx, ry, 0, 0, TAU);
    ctx.stroke();
  }
  dot(ctx, 0, 0, 13);
  ctx.save();
  ctx.globalCompositeOperation = "destination-out";
  line(ctx, 1.9);
  heartPath(ctx, 0, 0.5, 7.2, 0, () => ctx.stroke());
  ctx.restore();
  ctx.fillStyle = colours.deep;
  heart(ctx, 0, 0.5, 4.4, 0);
  ctx.fillStyle = colours.henna;
  ctx.restore();
}

/** The middle vine (the place 「真ん中の蔓」; not the album's): a thin fern down the palm between the feather and the thumb's mound; curled tendrils where it is "unusually intricate". */
const VINE: readonly Cubic[] = [[[172, 254], [170, 284], [152, 298], [150, 326]], [[150, 326], [149, 346], [160, 356], [156, 374]]];
function paintVine(ctx: Ctx, intricate: boolean) {
  for (const curve of VINE) fern(ctx, curve, { length: 6.4, width: 2, step: 0.15, sweep: 0.8, stem: 1.7 });
  if (intricate) {
    line(ctx, 1.5);
    ctx.stroke(new Path2D("M160 292 c8 -6 16 2 10 8 c-6 6 -14 -2 -8 -8 M158 340 c6 -4 12 2 6 6 c-4 4 -9 0 -5 -4 M162 318 c6 -2 8 6 2 8"));
  }
}

/**
 * The beaded band, the album's: a thick line with a row of beads of skin in it, curving from the middle of the palm up to
 * the thumb's web, a thin line under it and a few leaves along it (the place 「親指の付け根の蔓」 lies on it).
 */
const BEADS: Cubic = [[166, 314], [188, 304], [214, 292], [240, 256]];
function paintBeads(ctx: Ctx) {
  strokeCurve(ctx, BEADS, 9.6);
  line(ctx, 2);
  ctx.beginPath();
  for (let t = 0; t <= 1.0001; t += 0.05) {
    const { x, y, dx, dy } = onCurve(BEADS, t);
    if (t === 0) ctx.moveTo(x - dy * 8.6, y + dx * 8.6);
    else ctx.lineTo(x - dy * 8.6, y + dx * 8.6);
  }
  ctx.stroke();
  for (let t = 0.12; t < 0.95; t += 0.165) {
    const { x, y, dx, dy } = onCurve(BEADS, t);
    plump(ctx, x + dy * 6, y - dx * 6, Math.atan2(-dx, dy) + 0.5, 8, 2.5);
  }
  ctx.save();
  ctx.globalCompositeOperation = "destination-out";
  for (let t = 0.035; t < 1; t += 0.0715) {
    const { x, y } = onCurve(BEADS, t);
    dot(ctx, x, y, 2.7);
  }
  ctx.restore();
}

/**
 * The rest of the palm, the album's: big hearts under the middle and index fingers' roots, big hearts and drops over the
 * thumb's mound with dots between them, and a flower of hearts by the little finger (the place 「小指の側の花」).
 */
function paintPalm(ctx: Ctx) {
  ctx.save();
  ctx.clip(new Path2D(PALM_OUTLINE));
  heartFlower(ctx, MEHNDI_PLACES.pinky.x - 2, MEHNDI_PLACES.pinky.y + 6, 5.6, 5);
  for (const [x, y, size, angle] of [
    [178, 229, 10.5, 0.2], [203, 225, 10, -0.15], [225, 238, 8.5, -0.55], [194, 249, 7.5, 0.5], [150, 222, 6, 0.1],
    [188, 330, 11, 0.35], [215, 320, 11, -0.2], [239, 304, 8, -0.7], [202, 356, 11, 0.1], [228, 344, 9.5, -0.45], [178, 358, 8, 0.5],
    [244, 284, 6, -0.9], [246, 326, 6, -0.9], [176, 300, 6, 0.4], [216, 374, 6.5, 0.2], [236, 364, 5.5, -0.5],
  ] as const) heart(ctx, x, y, size, angle);
  for (const [x, y, angle, length] of [
    [172, 340, -Math.PI * 0.4, 10], [218, 372, Math.PI * 0.95, 9], [240, 328, Math.PI * 0.7, 9], [214, 262, Math.PI * 0.55, 9], [196, 274, Math.PI * 0.35, 8],
    [176, 268, Math.PI * 0.3, 7],
  ] as const) drop(ctx, x, y, angle, length, 3);
  for (const [x, y, r] of [
    [164, 238, 1.8], [213, 243, 1.8], [236, 222, 1.8], [203, 340, 1.8], [222, 336, 1.6], [192, 348, 1.6], [240, 318, 1.6], [176, 348, 1.6], [190, 372, 1.8],
    [230, 268, 2.2], [222, 280, 1.8], [206, 284, 1.6],
    [76, 226, 2.6], [84, 234, 2.2], [74, 240, 2], [92, 226, 1.8], [80, 250, 1.6], [104, 216, 2], [112, 224, 1.6],
  ] as const) dot(ctx, x, y, r);
  ctx.restore();
}

/** The wrist, the album's: a bracelet (a thick curved band, scalloped under), then rows of dots, large to small. */
function paintWrist(ctx: Ctx) {
  const sag = (x: number) => 378 + 9 * (1 - ((x - 150) / 56) ** 2);
  line(ctx, 6);
  ctx.beginPath();
  ctx.moveTo(92, sag(92));
  for (let x = 96; x <= 208; x += 4) ctx.lineTo(x, sag(x));
  ctx.stroke();
  for (let x = 100; x <= 200; x += 7.7) {
    ctx.beginPath();
    ctx.arc(x, sag(x) + 2.4, 3.6, 0, Math.PI);
    ctx.fill();
  }
  for (const [offset, start, r] of [[11.5, 104, 3.1], [19.5, 108.6, 2.1], [26, 104, 1.5]] as const) {
    for (let x = start; x <= 198; x += 9.2) dot(ctx, x, sag(x) + offset, r);
  }
}

/**
 * Every motif of the henna, after the album's palm: bold shapes of the vivid orange with thin lines of skin between them
 * (no outline of another colour). The skin round the letters is not cut here: it is the letters' sheet's, shown in the
 * lamp's light only.
 */
function paintHenna(ctx: Ctx, params: MehndiParams, colours: PalmColours) {
  ctx.fillStyle = colours.henna;
  ctx.strokeStyle = colours.henna;
  PALM_FINGERS.forEach((finger, index) => paintFinger(ctx, finger, index, colours));
  // The index finger's flower, left in skin on its dyed tip (the place 「人差し指の花」 is at the finger's edge: the flower a little in).
  ctx.save();
  ctx.globalCompositeOperation = "destination-out";
  heartFlower(ctx, MEHNDI_PLACES.index.x + 8, MEHNDI_PLACES.index.y, 4.4, 5);
  ctx.restore();
  paintPalm(ctx);
  paintFeather(ctx, colours);
  paintVine(ctx, params.target === "vine");
  paintBeads(ctx);
  paintWrist(ctx);
}

/** How wide the line of skin round each letter is (units). */
const HALO = 2.2;

/**
 * The writing at the target (docs/13 2.10): the player's name in Latin letters in the Fasol SP hand (drawn as text, never
 * HTML), squeezed into its room if it must be; or the illegible mark (a top line and curls: no letters of any script are
 * made up), also for a name with no Latin form; or FARHANA over a row of unreadable marks.
 */
export function paintWriting(ctx: Ctx, params: MehndiParams, latin: string | null, fonts: PalmFonts) {
  const place = MEHNDI_WRITING[params.target];
  ctx.save();
  ctx.translate(place.x, place.y);
  ctx.rotate((place.rotate * Math.PI) / 180);
  ctx.textAlign = "center";
  if (params.text === "player" && latin) {
    const { fontSize, squeeze } = writingSize(latin, place.width);
    ctx.font = `${fontSize}px ${fonts.lettering}`;
    ctx.textBaseline = "alphabetic";
    if (squeeze) {
      const measured = ctx.measureText(latin).width;
      if (measured > 0) ctx.scale(place.width / measured, 1);
    }
    ctx.fillText(latin, 0, fontSize * WRITING_BASELINE);
  } else if (params.text === "farhana") {
    ctx.font = `bold 9.5px ${fonts.sans}`;
    ctx.textBaseline = "middle";
    if ("letterSpacing" in ctx) (ctx as Ctx & { letterSpacing: string }).letterSpacing = "0.6px";
    ctx.fillText("FARHANA", 0, -4);
    for (let index = 0; index < 9; index++) {
      ctx.beginPath();
      ctx.roundRect(-22 + index * 5, 5, 2.6, 3.6, 1);
      ctx.fill();
    }
  } else {
    line(ctx, 1.3);
    ctx.stroke(new Path2D("M-26 -7 H26 M-21 -7 c-5 4 -3 11 3 10 c4 -1 3 -6 -1 -5 M-8 -7 c4 3 5 9 0 11 c-4 2 -6 -3 -2 -4 M5 -7 c-4 4 -2 10 3 9 c4 -1 2 -6 -1 -4 M17 -7 c5 3 4 10 -1 10 c-3 0 -3 -4 0 -4"));
    dot(ctx, -13, 6, 1.2);
    dot(ctx, 11, 7, 1.2);
  }
  ctx.restore();
}

/** A canvas of the texture's size made by the page it will show on, its context in the hand's units. */
function sheetOf(page: Document): { canvas: HTMLCanvasElement; ctx: Ctx } {
  const canvas = page.createElement("canvas");
  canvas.width = PALM_W * PALM_TEXTURE_SCALE;
  canvas.height = PALM_H * PALM_TEXTURE_SCALE;
  const ctx = canvas.getContext("2d")!;
  ctx.scale(PALM_TEXTURE_SCALE, PALM_TEXTURE_SCALE);
  return { canvas, ctx };
}

/**
 * Her palm, painted: `colour` the hand with its henna (transparent round the hand); `letters` the writing on
 * nothing (shown only in the lamp's light);
 * `relief` the henna's and the letters' shapes in white on black (they catch the lamp a little); `writing` the writing
 * alone in its colour on nothing, and `glow` in white on black (where it glints). With the use's own picture of the palm (`picture`, loaded), that picture
 * in place of the painted hand and henna.
 */
export function paintPalm3d(page: Document, params: MehndiParams, latin: string | null, colours: PalmColours, fonts: PalmFonts, picture?: HTMLImageElement) {
  const sheet = () => sheetOf(page);
  const colour = sheet();
  const henna = sheet();
  if (picture) colour.ctx.drawImage(picture, 0, 0, PALM_W, PALM_H);
  else {
    paintHand(colour.ctx, colours.skin);
    colour.ctx.strokeStyle = colours.crease;
    line(colour.ctx, 1);
    for (const crease of CREASES) colour.ctx.stroke(new Path2D(crease));
    paintHenna(henna.ctx, params, colours);
  }
  colour.ctx.save();
  colour.ctx.setTransform(1, 0, 0, 1, 0, 0);
  colour.ctx.globalCompositeOperation = "source-atop";
  colour.ctx.drawImage(henna.canvas, 0, 0);
  colour.ctx.restore();
  // The drawn outline last, over the henna's edge and outside the silhouette.
  if (!picture) {
    const outline = sheet();
    paintOutline(outline.ctx, colours.outline);
    colour.ctx.save();
    colour.ctx.setTransform(1, 0, 0, 1, 0, 0);
    colour.ctx.drawImage(outline.canvas, 0, 0);
    colour.ctx.restore();
  }
  // The letters on a sheet of their own, each ringed with a thin line of skin (the artist draws round them, so the henna
  // never touches a letter): they come out only in the lamp's light (in the dark, too fine to make out).
  const ink = sheet();
  ink.ctx.fillStyle = colours.writing;
  ink.ctx.strokeStyle = colours.writing;
  paintWriting(ink.ctx, params, latin, fonts);
  const letters = sheet();
  letters.ctx.setTransform(1, 0, 0, 1, 0, 0);
  for (const radius of [HALO, HALO / 2]) {
    for (let step = 0; step < 16; step++) {
      const angle = (step * TAU) / 16;
      letters.ctx.drawImage(ink.canvas, Math.cos(angle) * radius * PALM_TEXTURE_SCALE, Math.sin(angle) * radius * PALM_TEXTURE_SCALE);
    }
  }
  letters.ctx.globalCompositeOperation = "source-in";
  letters.ctx.fillStyle = colours.skin;
  letters.ctx.fillRect(0, 0, letters.canvas.width, letters.canvas.height);
  letters.ctx.globalCompositeOperation = "source-over";
  letters.ctx.drawImage(ink.canvas, 0, 0);

  // The henna's shape (white on black) for its relief; not the letters', which would show in the dark.
  const relief = sheet();
  relief.ctx.setTransform(1, 0, 0, 1, 0, 0);
  relief.ctx.drawImage(henna.canvas, 0, 0);
  relief.ctx.globalCompositeOperation = "source-in";
  relief.ctx.fillStyle = "#fff";
  relief.ctx.fillRect(0, 0, relief.canvas.width, relief.canvas.height);
  relief.ctx.globalCompositeOperation = "destination-over";
  relief.ctx.fillStyle = "#000";
  relief.ctx.fillRect(0, 0, relief.canvas.width, relief.canvas.height);

  // The writing alone: in its colour on nothing (the page's own glint, without WebGL), and white on black (its glow).
  const writing = sheet();
  writing.ctx.fillStyle = colours.writing;
  writing.ctx.strokeStyle = colours.writing;
  paintWriting(writing.ctx, params, latin, fonts);
  const glow = sheet();
  glow.ctx.save();
  glow.ctx.setTransform(1, 0, 0, 1, 0, 0);
  glow.ctx.fillStyle = "#000";
  glow.ctx.fillRect(0, 0, glow.canvas.width, glow.canvas.height);
  glow.ctx.restore();
  glow.ctx.fillStyle = "#fff";
  glow.ctx.strokeStyle = "#fff";
  paintWriting(glow.ctx, params, latin, fonts);
  return { colour: colour.canvas, letters: letters.canvas, relief: relief.canvas, writing: writing.canvas, glow: glow.canvas };
}
