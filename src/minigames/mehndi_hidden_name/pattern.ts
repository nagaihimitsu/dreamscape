import { MEHNDI_PLACES, MEHNDI_WRITING, mehndiDecoyGlyphs, mehndiDecoySize, mehndiDecoysFor, type MehndiDecoy } from "./marks";
import type { MehndiParams } from "./rules";
import { WRITING_BASELINE, writingSize } from "./writing";

// Her palm and its mehndi, painted on a 2D canvas in the hand's units (300 × 420; Skin.tsx's field and marks.ts's places),
// for the 3D palm (palm3d.ts) to wear as its texture. The user's decision of 2026-12-02 (「今の模様はアルバムのと全然違う。
// アルバムの写真に近い手のひらの模様にして、three.js で再現して名前を探すゲームに」): the look follows the album's photos of
// that night (gt_album_j090–j093: the henna fresh and orange on her palm): every fingertip dyed solid with a scalloped
// edge, bands of lines and dots across the fingers, leaf vines and lattices up them, a row of arches along the fingers'
// roots, the peacock feather (barbs and an eye) rising from the palm toward the ring finger, the central vine with its
// leaves down to the wrist, the spiral at the thumb's base, flowers, trails of dots, and bands, lattice and fringe round
// the wrist. The places the look counts (marks.ts) are still these motifs, where they were.
//
// The letter-like decorations and the writing are painted on a sheet of their own, each letter ringed with a thin line of
// skin (the henna never touches it: in place of the old vine and feather gaps, for every run alike), which the 3D palm
// shows only in the lamp's light: in the dark there is no letter to see. Nothing is random: the same lines every time. Browser
// only (a canvas): the story checks never load it.

/** Texture pixels per unit of the hand. */
export const PALM_TEXTURE_SCALE = 4;
export const PALM_W = 300;
export const PALM_H = 420;

/** The colours the painting uses (Skin.tsx reads them from skin.css's names). */
export interface PalmColours {
  skin: string;
  crease: string;
  henna: string;
  line: string;
  writing: string;
}
/** The fonts of the writing (Fasol SP Demo for a name and the decorations; the game's face for FARHANA). */
export interface PalmFonts { lettering: string; sans: string }

/** A finger's bar (Skin.tsx's MEHNDI_FINGERS): turned about (cx, cy); `tip`: how far the fingertip is dyed. */
export interface PalmFinger { x: number; y: number; width: number; height: number; rotate: number; cx: number; cy: number; tip: number }
/** The four fingers and the thumb, little finger first (the hand's right edge is the thumb). */
export const PALM_FINGERS: readonly PalmFinger[] = [
  { x: 66, y: 118, width: 34, height: 140, rotate: -7, cx: 83, cy: 248, tip: 38 },
  { x: 103, y: 66, width: 38, height: 190, rotate: -2, cx: 122, cy: 246, tip: 46 },
  { x: 144, y: 44, width: 40, height: 210, rotate: 0, cx: 164, cy: 254, tip: 50 },
  // The index finger's cap stops short of its flower (the place 「人差し指の花」 just under it).
  { x: 187, y: 70, width: 37, height: 186, rotate: 5, cx: 205, cy: 246, tip: 16 },
  { x: 214, y: 206, width: 40, height: 114, rotate: 22, cx: 234, cy: 320, tip: 34 },
];
const THUMB = 4;
const INDEX = 3;
const PINKY = 0;
/** The palm's outline and the wrist (the wrist runs on off the picture's foot). */
export const PALM_OUTLINE = "M66 214 C60 280 70 350 100 384 L200 384 C232 352 244 300 236 228 C236 214 224 206 212 206 L84 206 C72 206 66 210 66 214 Z";
export const PALM_WRIST = "M100 376 L200 376 C204 392 206 406 208 420 L92 420 C94 406 96 392 100 376 Z";
/** The lines of her palm (her skin, not the henna). */
const CREASES = [
  "M68 240 C104 252 150 244 206 220",
  "M70 266 C110 262 150 276 214 262",
  "M222 250 C190 286 180 336 188 384",
];

type Ctx = CanvasRenderingContext2D;
const TAU = Math.PI * 2;

/** A finger's outline in its own frame (not turned): narrower at the tip, the tip round. */
function fingerPath(finger: PalmFinger): Path2D {
  const middle = finger.x + finger.width / 2;
  const base = finger.width / 2;
  const tip = base * 0.84;
  const path = new Path2D();
  path.moveTo(middle - base, finger.y + finger.height);
  path.lineTo(middle - tip, finger.y + tip);
  path.arc(middle, finger.y + tip, tip, Math.PI, 0);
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

/** The hand's silhouette, filled. */
export function paintHand(ctx: Ctx, fill: string) {
  ctx.fillStyle = fill;
  for (const finger of PALM_FINGERS) inFinger(ctx, finger, () => ctx.fill(fingerPath(finger)));
  ctx.fill(new Path2D(PALM_OUTLINE));
  ctx.fill(new Path2D(PALM_WRIST));
  // The webs between the fingers' roots, so the palm's top edge runs on without notches.
  ctx.beginPath();
  ctx.moveTo(70, 222);
  ctx.quadraticCurveTo(150, 196, 232, 222);
  ctx.lineTo(232, 240);
  ctx.lineTo(70, 240);
  ctx.fill();
  // The thumb's root, rounded into the heel of the palm.
  ctx.beginPath();
  ctx.moveTo(234, 232);
  ctx.bezierCurveTo(262, 280, 266, 330, 232, 362);
  ctx.lineTo(200, 384);
  ctx.lineTo(200, 260);
  ctx.closePath();
  ctx.fill();
}

// The henna's strokes and shapes.
const line = (ctx: Ctx, width: number) => { ctx.lineWidth = width; ctx.lineCap = "round"; ctx.lineJoin = "round"; };
function dot(ctx: Ctx, x: number, y: number, r: number) {
  ctx.beginPath();
  ctx.arc(x, y, r, 0, TAU);
  ctx.fill();
}
/** A leaf: a pointed teardrop from (x, y), `length` long toward `angle`. */
function leaf(ctx: Ctx, x: number, y: number, angle: number, length: number, width: number) {
  ctx.save();
  ctx.translate(x, y);
  ctx.rotate(angle);
  ctx.beginPath();
  ctx.moveTo(0, 0);
  ctx.quadraticCurveTo(length * 0.4, -width, length, 0);
  ctx.quadraticCurveTo(length * 0.4, width, 0, 0);
  ctx.fill();
  ctx.restore();
}
/** A heart, its point toward `angle` (0: down), `size` about its half width. */
function heart(ctx: Ctx, x: number, y: number, size: number, angle = 0) {
  ctx.save();
  ctx.translate(x, y);
  ctx.rotate(angle);
  ctx.beginPath();
  ctx.moveTo(0, size * 0.95);
  ctx.bezierCurveTo(-size * 1.15, size * 0.1, -size * 0.75, -size * 0.95, 0, -size * 0.35);
  ctx.bezierCurveTo(size * 0.75, -size * 0.95, size * 1.15, size * 0.1, 0, size * 0.95);
  ctx.fill();
  ctx.restore();
}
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
/** A flower of hearts round (x, y), their points in, a dot in its middle. */
function heartFlower(ctx: Ctx, x: number, y: number, size: number, petals: number) {
  for (let petal = 0; petal < petals; petal++) {
    const angle = (petal * TAU) / petals;
    heart(ctx, x + Math.sin(angle) * size * 1.25, y - Math.cos(angle) * size * 1.25, size * 0.72, angle + Math.PI);
  }
  dot(ctx, x, y, size * 0.32);
}
/** Two lines across a finger or the wrist. */
function bands(ctx: Ctx, left: number, right: number, ys: readonly number[], width = 1.4) {
  line(ctx, width);
  ctx.beginPath();
  for (const y of ys) {
    ctx.moveTo(left, y);
    ctx.lineTo(right, y);
  }
  ctx.stroke();
}
/** A trail of dots along a line, getting smaller. */
function trail(ctx: Ctx, points: readonly (readonly [number, number])[], from: number, to: number) {
  points.forEach(([x, y], index) => dot(ctx, x, y, from + ((to - from) * index) / Math.max(1, points.length - 1)));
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
 * A fishbone vine (the album's fingers and stems): its stem along the curve and a pair of plump leaves every `step`
 * (in t), each leaning `sweep` off the way the curve runs (toward its end), as long as `length`.
 */
function fishbone(ctx: Ctx, curve: Cubic, { length, width, step, sweep = 0.62, stem = 1.6, from = 0.06, to = 0.94 }: {
  length: number; width: number; step: number; sweep?: number; stem?: number; from?: number; to?: number;
}) {
  strokeCurve(ctx, curve, stem);
  for (let t = from; t <= to + 1e-6; t += step) {
    const { x, y, dx, dy } = onCurve(curve, t);
    const angle = Math.atan2(dy, dx);
    leaf(ctx, x, y, angle - sweep, length, width);
    leaf(ctx, x, y, angle + sweep, length, width);
  }
}

/**
 * A finger's henna, in its own frame (the album's fingers): dyed solid from the tip to the first joint, a skin line and
 * two bands under it, then a fishbone vine up the finger from its root (on the ring finger, a chain of hearts and dots),
 * broken by a joint's bands, and a heart at its root.
 */
function paintFinger(ctx: Ctx, finger: PalmFinger, index: number) {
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
    ctx.beginPath();
    ctx.moveTo(left - 2, top - 2);
    ctx.lineTo(right + 2, top - 2);
    ctx.lineTo(right + 2, capEnd - 2);
    ctx.quadraticCurveTo(middle, capEnd + 4, left - 2, capEnd - 2);
    ctx.closePath();
    ctx.fill();
    // The index finger's flower under its short cap (the place 「人差し指の花」).
    let y = capEnd + 6;
    if (index === INDEX) {
      heartFlower(ctx, MEHNDI_PLACES.index.x, MEHNDI_PLACES.index.y, 6, 5);
      y = MEHNDI_PLACES.index.y + 15;
    }
    bands(ctx, left, right, [y, y + 3.4]);
    y += 9;
    // From the root up to the bands: plump leaves packed up the finger (the little finger, a chain of hearts and dots).
    const root = index === THUMB ? top + finger.height * 0.82 : Math.min(top + finger.height - 6, 200);
    if (index === PINKY) {
      for (let at = y + 4, step = 0; at < root - 3; at += 9, step++) {
        if (step % 2) {
          dot(ctx, middle - half * 0.4, at, 1.6);
          dot(ctx, middle + half * 0.4, at, 1.6);
        } else heart(ctx, middle, at, 3.8, Math.PI);
      }
    } else {
      const leafLength = half * 0.9;
      fishbone(ctx, [[middle, root], [middle, root - (root - y) / 3], [middle, y + (root - y) / 3], [middle, y]],
        { length: leafLength, width: leafLength * 0.34, step: Math.min(0.5, 7.2 / Math.max(1, root - y)), sweep: 0.82, stem: 1.6, from: 0.05, to: 0.93 });
    }
    ctx.restore();
  });
}

/**
 * The peacock's feather, the album's: from its base (the place 「孔雀の羽の付け根」, under the fingers' roots) down across
 * the little finger's half of the palm to its eye above the heel; long thick barbs sweeping back from the shaft out to the
 * palm's edge (short ones on the other side), packed with thin lines of skin between, wrapping round the eye; the eye a
 * drop of henna in a ring of skin round a darker heart.
 */
const FEATHER: Cubic = [[150, 240], [142, 276], [118, 308], [102, 344]];
function paintFeather(ctx: Ctx, deep: string) {
  ctx.save();
  ctx.clip(new Path2D(PALM_OUTLINE));
  strokeCurve(ctx, FEATHER, 2.4);
  line(ctx, 2.5);
  for (let t = 0.08; t < 1.0; t += 0.033) {
    const { x, y, dx, dy } = onCurve(FEATHER, t);
    for (const [side, reach] of [[1, 14 + 50 * t], [-1, 6 + 10 * t]] as const) {
      const nx = -dy * side;
      const ny = dx * side;
      ctx.beginPath();
      ctx.moveTo(x, y);
      ctx.quadraticCurveTo(x + nx * reach * 0.62 + dx * reach * 0.12, y + ny * reach * 0.62 + dy * reach * 0.12,
        x + nx * reach - dx * reach * 0.9, y + ny * reach - dy * reach * 0.9);
      ctx.stroke();
    }
  }
  const eye = onCurve(FEATHER, 1);
  const angle = Math.atan2(eye.dy, eye.dx) - Math.PI / 2;
  ctx.save();
  ctx.translate(eye.x, eye.y);
  ctx.rotate(angle);
  // Skin round the eye, then its rings and its drop.
  ctx.save();
  ctx.globalCompositeOperation = "destination-out";
  ctx.beginPath();
  ctx.ellipse(0, 0, 24, 28, 0, 0, TAU);
  ctx.fill();
  ctx.restore();
  line(ctx, 2.4);
  ctx.beginPath();
  ctx.ellipse(0, 0, 21, 25, 0, 0, TAU);
  ctx.stroke();
  ctx.beginPath();
  ctx.ellipse(0, 1, 15, 18.5, 0, 0, TAU);
  ctx.fill();
  ctx.save();
  ctx.globalCompositeOperation = "destination-out";
  ctx.beginPath();
  ctx.ellipse(0, 2, 10, 12.5, 0, 0, TAU);
  ctx.fill();
  ctx.restore();
  ctx.fillStyle = deep;
  heart(ctx, 0, 3, 7, 0);
  ctx.restore();
  ctx.restore();
}

/** The central vine: a fishbone stem down the middle of the palm to the heel; curled tendrils where it is "unusually intricate". */
const VINE: readonly Cubic[] = [[[170, 250], [164, 288], [134, 296], [138, 324]], [[138, 324], [142, 350], [162, 358], [152, 384]]];
function paintVine(ctx: Ctx, intricate: boolean) {
  for (const curve of VINE) fishbone(ctx, curve, { length: 8, width: 2.6, step: 0.13, sweep: 0.75, stem: 1.9 });
  if (intricate) {
    line(ctx, 1.4);
    ctx.stroke(new Path2D("M114 290 c8 -6 16 2 10 8 c-6 6 -14 -2 -8 -8 M156 338 c6 -4 12 2 6 6 c-4 4 -9 0 -5 -4 M120 334 c-6 -2 -8 6 -2 8"));
  }
}

/** The vine round the thumb's root (the place 「親指の付け根の蔓」): a fishbone curving from the thumb into the palm, a curl at its end. */
const THUMB_VINE: Cubic = [[246, 262], [238, 286], [214, 290], [186, 300]];
function paintThumbVine(ctx: Ctx) {
  fishbone(ctx, THUMB_VINE, { length: 7.5, width: 2.5, step: 0.12, sweep: 0.75, stem: 1.8 });
  line(ctx, 1.8);
  ctx.beginPath();
  ctx.moveTo(186, 300);
  ctx.bezierCurveTo(176, 304, 172, 294, 179, 291);
  ctx.bezierCurveTo(184, 289, 186, 295, 182, 296);
  ctx.stroke();
}

/**
 * The rest of the palm, the album's: big hearts under the middle and index fingers' roots, a flower of hearts by the
 * little finger (the place 「小指の側の花」), and the thumb's mound full of hearts and drops.
 */
function paintPalm(ctx: Ctx) {
  ctx.save();
  ctx.clip(new Path2D(PALM_OUTLINE));
  heartFlower(ctx, MEHNDI_PLACES.pinky.x, MEHNDI_PLACES.pinky.y + 4, 7.5, 5);
  // Under the roots.
  for (const [x, y, size, angle] of [[172, 226, 8, 0.15], [193, 221, 7.5, -0.1], [214, 228, 8, -0.3], [118, 224, 5.5, 0.3], [228, 246, 6, -0.6], [186, 240, 5, 0.4]] as const) {
    heart(ctx, x, y, size, angle);
  }
  // The thumb's mound and the palm's thumb side, full of hearts and drops in turn (staggered rows), clear of the vines.
  const outline = new Path2D(PALM_OUTLINE);
  const scale = ctx.getTransform().a;
  const near = (x: number, y: number) => [THUMB_VINE, ...VINE].some((curve) => {
    for (let t = 0; t <= 1; t += 0.05) {
      const point = onCurve(curve, t);
      if (Math.hypot(point.x - x, point.y - y) < 11) return true;
    }
    return false;
  });
  for (let row = 0, y = 256; y < 376; row++, y += 12.5) {
    for (let x = 166 + (row % 2) * 7; x < 246; x += 14) {
      if (x < 176 && y < 300) continue;
      if (!ctx.isPointInPath(outline, (x + 6) * scale, y * scale) || !ctx.isPointInPath(outline, (x - 6) * scale, (y + 6) * scale) || near(x, y)) continue;
      const turn = Math.sin(x * 0.37 + y * 0.23) * 0.6;
      if ((row + Math.round(x / 14)) % 3 === 0) drop(ctx, x, y, -Math.PI / 2 + turn, 8.5, 2.5);
      else heart(ctx, x, y, 5.8, turn);
    }
  }
  trail(ctx, [[168, 372], [176, 376], [184, 378]], 2.2, 1.2);
  ctx.restore();
}

/** The wrist: a bracelet of dots hanging in little scallops, large to small (the album's wrist). */
function paintWrist(ctx: Ctx) {
  ctx.save();
  ctx.clip(new Path2D(PALM_WRIST));
  bands(ctx, 96, 204, [382]);
  for (let x = 104; x <= 196; x += 11.5) {
    dot(ctx, x, 390, 3);
    dot(ctx, x - 4, 397, 2);
    dot(ctx, x + 4, 397, 2);
    dot(ctx, x, 403, 1.6);
    dot(ctx, x + 5.75, 386, 1.2);
  }
  ctx.restore();
}

/**
 * Every motif of the henna, after the album's palm (gt_album_j090): bold shapes of the fresh orange with thin lines of
 * skin between them (no outline of another colour), the feather's heart a little darker. The skin round the letters is
 * not cut here: it is the letters' sheet's, shown in the lamp's light only.
 */
function paintHenna(ctx: Ctx, params: MehndiParams, colours: PalmColours) {
  ctx.fillStyle = colours.henna;
  ctx.strokeStyle = colours.henna;
  PALM_FINGERS.forEach((finger, index) => paintFinger(ctx, finger, index));
  paintPalm(ctx);
  paintFeather(ctx, colours.line);
  paintVine(ctx, params.target === "vine");
  paintThumbVine(ctx);
  paintWrist(ctx);
}

/** How wide the line of skin round each letter is (units). */
const HALO = 2.2;

/** A run of decorations: each glyph one letter, centred on its place, mirrored or half-turned about the small letters' middle. */
function paintDecoy(ctx: Ctx, decoy: MehndiDecoy, size: number, font: string) {
  const fontSize = size * decoy.scale;
  ctx.save();
  ctx.translate(decoy.x, decoy.y);
  ctx.rotate((decoy.rotate * Math.PI) / 180);
  ctx.font = `${fontSize}px ${font}`;
  ctx.textAlign = "center";
  ctx.textBaseline = "alphabetic";
  for (const glyph of mehndiDecoyGlyphs(decoy)) {
    const x = glyph.x * fontSize;
    ctx.save();
    if (glyph.turn === "mirror") {
      ctx.translate(2 * x, 0);
      ctx.scale(-1, 1);
    } else if (glyph.turn === "half") {
      ctx.translate(x, 0);
      ctx.rotate(Math.PI);
      ctx.translate(-x, 0);
    }
    ctx.fillText(glyph.letter, x, fontSize * WRITING_BASELINE);
    ctx.restore();
  }
  ctx.restore();
}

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

/** A canvas of the texture's size, its context in the hand's units. */
function sheet(): { canvas: HTMLCanvasElement; ctx: Ctx } {
  const canvas = document.createElement("canvas");
  canvas.width = PALM_W * PALM_TEXTURE_SCALE;
  canvas.height = PALM_H * PALM_TEXTURE_SCALE;
  const ctx = canvas.getContext("2d")!;
  ctx.scale(PALM_TEXTURE_SCALE, PALM_TEXTURE_SCALE);
  return { canvas, ctx };
}

/**
 * Her palm, painted: `colour` the hand with its henna (transparent round the hand); `letters` the decorations and the
 * writing on nothing (shown only in the lamp's light);
 * `relief` the henna's and the letters' shapes in white on black (they catch the lamp a little); `writing` the writing
 * alone in its colour on nothing, and `glow` in white on black (where it glints). With the use's own picture of the palm (`picture`, loaded), that picture
 * in place of the painted hand and henna.
 */
export function paintPalm3d(params: MehndiParams, latin: string | null, colours: PalmColours, fonts: PalmFonts, picture?: HTMLImageElement) {
  const colour = sheet();
  const henna = sheet();
  if (picture) colour.ctx.drawImage(picture, 0, 0, PALM_W, PALM_H);
  else {
    paintHand(colour.ctx, colours.skin);
    colour.ctx.strokeStyle = colours.crease;
    colour.ctx.globalAlpha = 0.55;
    line(colour.ctx, 1.1);
    for (const crease of CREASES) colour.ctx.stroke(new Path2D(crease));
    colour.ctx.globalAlpha = 1;
    paintHenna(henna.ctx, params, colours);
  }
  colour.ctx.save();
  colour.ctx.setTransform(1, 0, 0, 1, 0, 0);
  colour.ctx.globalCompositeOperation = "source-atop";
  colour.ctx.drawImage(henna.canvas, 0, 0);
  colour.ctx.restore();
  // The letters on a sheet of their own, each ringed with a thin line of skin (the artist draws round them, so the henna
  // never touches a letter): they come out only in the lamp's light (in the dark, too fine to make out).
  const ink = sheet();
  const size = mehndiDecoySize(params, latin);
  ink.ctx.fillStyle = colours.writing;
  ink.ctx.strokeStyle = colours.writing;
  for (const decoy of mehndiDecoysFor(params.target)) paintDecoy(ink.ctx, decoy, size, fonts.lettering);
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
