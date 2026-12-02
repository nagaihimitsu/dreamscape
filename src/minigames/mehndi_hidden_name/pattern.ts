import {
  MEHNDI_PLACES, MEHNDI_WRITING, mehndiDecoyGlyphs, mehndiDecoySize, mehndiDecoysFor, mehndiMarks, type MehndiDecoy, type MehndiMark,
} from "./marks";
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
// The letter-like decorations and the writing are painted on a sheet of their own, each on a clear patch of skin (a blank
// the artist leaves for them: the old vine and feather gaps, for every run alike), which the 3D palm shows only in the
// lamp's light: in the dark there is no letter and no blank to see. Nothing is random: the same lines every time. Browser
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
  { x: 66, y: 118, width: 34, height: 140, rotate: -7, cx: 83, cy: 248, tip: 26 },
  { x: 103, y: 66, width: 38, height: 190, rotate: -2, cx: 122, cy: 246, tip: 30 },
  { x: 144, y: 44, width: 40, height: 210, rotate: 0, cx: 164, cy: 254, tip: 32 },
  // The index finger's cap stops short of its flower (the place 「人差し指の花」 just under it).
  { x: 187, y: 70, width: 37, height: 186, rotate: 5, cx: 205, cy: 246, tip: 15 },
  { x: 214, y: 206, width: 40, height: 114, rotate: 22, cx: 234, cy: 320, tip: 28 },
];
const THUMB = 4;
const INDEX = 3;
const RING = 1;
/** The palm's outline and the wrist (the wrist runs on off the picture's foot). */
export const PALM_OUTLINE = "M66 214 C60 280 70 350 100 384 L200 384 C232 352 244 300 236 228 C236 214 224 206 212 206 L84 206 C72 206 66 210 66 214 Z";
export const PALM_WRIST = "M100 376 L200 376 C204 392 206 406 208 420 L92 420 C94 406 96 392 100 376 Z";
/** The peacock's feather: from its base in the palm (the place 「孔雀の羽の付け根」) up toward the ring finger. */
const FEATHER = "M150 236 C134 216 106 198 108 166 C110 140 140 138 145 164 C150 190 156 210 150 236 Z";
const FEATHER_EYE = { x: 127, y: 168 };
/** The central vine, from the feather's base down to the wrist. */
const VINE = "M150 240 C162 262 128 282 140 304 C150 324 124 346 138 374";
/** The curls that make the central vine "unusually intricate" where the writing hides in it (the story says so). */
const INTRICATE = "M114 284 c8 -6 16 2 10 8 c-6 6 -14 -2 -8 -8 M152 336 c6 -4 12 2 6 6 M124 334 c-6 -2 -8 6 -2 8";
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
  ctx.quadraticCurveTo(length * 0.45, -width, length, 0);
  ctx.quadraticCurveTo(length * 0.45, width, 0, 0);
  ctx.fill();
  ctx.restore();
}
/** A flower: six petals round (x, y), the inner ones filled, a dot in the heart. */
function flower(ctx: Ctx, x: number, y: number, size: number) {
  ctx.save();
  ctx.translate(x, y);
  line(ctx, 1.3);
  for (let petal = 0; petal < 6; petal++) {
    ctx.save();
    ctx.rotate((petal * TAU) / 6);
    ctx.beginPath();
    ctx.ellipse(0, -size, size * 0.42, size * 0.75, 0, 0, TAU);
    ctx.stroke();
    ctx.beginPath();
    ctx.ellipse(0, -size * 0.92, size * 0.18, size * 0.42, 0, 0, TAU);
    ctx.fill();
    ctx.restore();
  }
  dot(ctx, 0, 0, size * 0.36);
  ctx.restore();
}
/** A row of arches hanging from a line (open side up), a dot under each. */
function arches(ctx: Ctx, from: number, to: number, y: number, count: number, depth: number) {
  const step = (to - from) / count;
  line(ctx, 1.3);
  ctx.beginPath();
  for (let index = 0; index < count; index++) {
    const left = from + index * step;
    ctx.moveTo(left, y);
    ctx.quadraticCurveTo(left + step / 2, y + depth * 2, left + step, y);
  }
  ctx.stroke();
  for (let index = 0; index < count; index++) dot(ctx, from + (index + 0.5) * step, y + depth * 0.55, Math.min(1.5, step * 0.12));
}
/** Two lines across a band with a row of dots between them. */
function band(ctx: Ctx, left: number, right: number, y: number, gap: number) {
  line(ctx, 1.1);
  ctx.beginPath();
  ctx.moveTo(left, y);
  ctx.lineTo(right, y);
  ctx.moveTo(left, y + gap);
  ctx.lineTo(right, y + gap);
  ctx.stroke();
  const count = Math.max(2, Math.round((right - left) / 6));
  for (let index = 0; index < count; index++) dot(ctx, left + ((index + 0.5) * (right - left)) / count, y + gap / 2, 0.9);
}
/** A criss-cross lattice over a box (drawn where the clip lets it). */
function lattice(ctx: Ctx, left: number, top: number, right: number, bottom: number, step: number) {
  line(ctx, 0.8);
  ctx.beginPath();
  const span = right - left + bottom - top;
  for (let offset = -span; offset <= span; offset += step) {
    ctx.moveTo(left + offset, top);
    ctx.lineTo(left + offset + (bottom - top), bottom);
    ctx.moveTo(left + offset, bottom);
    ctx.lineTo(left + offset + (bottom - top), top);
  }
  ctx.stroke();
}
/** A trail of dots along a line, getting smaller. */
function trail(ctx: Ctx, points: readonly (readonly [number, number])[], from: number, to: number) {
  points.forEach(([x, y], index) => dot(ctx, x, y, from + ((to - from) * index) / Math.max(1, points.length - 1)));
}
/** Three dots in a little triangle. */
const triad = (ctx: Ctx, x: number, y: number, r = 1.1) => {
  dot(ctx, x, y - 2.6, r);
  dot(ctx, x - 2.4, y + 1.6, r);
  dot(ctx, x + 2.4, y + 1.6, r);
};

/** A finger's henna, in its own frame: the dyed cap, bands and a vine or a lattice up it, down to where the palm's motifs start. */
function paintFinger(ctx: Ctx, finger: PalmFinger, index: number) {
  const middle = finger.x + finger.width / 2;
  const half = finger.width / 2;
  const top = finger.y;
  const capEnd = top + finger.tip;
  inFinger(ctx, finger, () => {
    ctx.save();
    ctx.clip(fingerPath(finger));
    // The cap, its lower edge scalloped.
    ctx.beginPath();
    ctx.rect(finger.x - 2, top - 2, finger.width + 4, finger.tip + 2);
    ctx.fill();
    const scallops = 3;
    for (let scallop = 0; scallop < scallops; scallop++) {
      const x = finger.x + ((scallop + 0.5) * finger.width) / scallops;
      ctx.beginPath();
      ctx.arc(x, capEnd, finger.width / scallops / 2, 0, Math.PI);
      ctx.fill();
    }
    const left = middle - half;
    const right = middle + half;
    // The index finger: its flower under the cap (Skin.tsx draws none; the place's motif is here).
    let y = capEnd + finger.width / scallops / 2 + 4;
    if (index === INDEX) {
      y = MEHNDI_PLACES.index.y + 22;
    } else {
      for (let row = 0; row < 3; row++) dot(ctx, middle + (row - 1) * half * 0.55, y, 1.1);
      y += 5;
    }
    band(ctx, left, right, y, 4);
    y += 10;
    // The middle of the finger: a leaf vine, or a lattice (the middle finger and the little finger).
    // Down to the finger's root (the palm's arches start under it); the ring finger to where the feather rises.
    const end = index === RING ? 142 : index === THUMB ? y + finger.height * 0.22 : Math.min(y + finger.height * 0.42, 188);
    if (index === 2 || index === 0) {
      ctx.save();
      ctx.beginPath();
      ctx.rect(left, y, finger.width, end - y);
      ctx.clip();
      lattice(ctx, left, y, right, end, 6);
      ctx.restore();
    } else {
      line(ctx, 1.1);
      ctx.beginPath();
      ctx.moveTo(middle, y);
      for (let step = y; step <= end; step += 4) ctx.lineTo(middle + Math.sin((step - y) / 7) * 2, step);
      ctx.stroke();
      for (let step = y + 5, side = 1; step < end - 3; step += 8, side = -side) {
        leaf(ctx, middle + Math.sin((step - y) / 7) * 2, step, side > 0 ? -0.5 : Math.PI + 0.5, half * 0.62, half * 0.22);
      }
    }
    // A joint's band under it, and a half flower on the knuckle's crease.
    if (index !== RING && index !== THUMB) {
      band(ctx, left, right, end + 3, 3.5);
      ctx.beginPath();
      ctx.arc(middle, end + 14, half * 0.45, Math.PI, 0);
      line(ctx, 1.1);
      ctx.stroke();
      dot(ctx, middle, end + 11, 1.6);
      for (let ray = 1; ray < 6; ray++) dot(ctx, middle + Math.cos(Math.PI + (ray * Math.PI) / 6) * half * 0.72, end + 14 + Math.sin(Math.PI + (ray * Math.PI) / 6) * half * 0.72, 0.9);
    }
    ctx.restore();
  });
}

/** The peacock's feather: its outline twice, barbs fanning from the shaft, and its eye. */
function paintFeather(ctx: Ctx) {
  const path = new Path2D(FEATHER);
  ctx.save();
  ctx.clip(path);
  line(ctx, 0.75);
  ctx.beginPath();
  // The shaft from the base to the eye, and a barb either side every few units.
  for (let t = 0.06; t < 0.86; t += 0.045) {
    const x = 150 + (FEATHER_EYE.x - 150) * t + Math.sin(t * Math.PI) * -4;
    const y = 236 + (FEATHER_EYE.y - 236) * t;
    ctx.moveTo(x, y);
    ctx.lineTo(x - 26, y - 10);
    ctx.moveTo(x, y);
    ctx.lineTo(x + 24, y - 14);
  }
  ctx.stroke();
  ctx.restore();
  line(ctx, 1.6);
  ctx.stroke(path);
  // A second outline round the first, a little out (the album's feather has a double edge).
  ctx.save();
  ctx.translate(FEATHER_EYE.x, FEATHER_EYE.y);
  ctx.scale(1.12, 1.07);
  ctx.translate(-FEATHER_EYE.x, -FEATHER_EYE.y);
  line(ctx, 0.9);
  ctx.stroke(new Path2D("M146 224 C130 208 104 194 106 166 C108 138 140 136 146 162"));
  ctx.restore();
  line(ctx, 1.6);
  ctx.beginPath();
  ctx.moveTo(150, 236);
  ctx.quadraticCurveTo(138, 204, FEATHER_EYE.x, FEATHER_EYE.y + 9);
  ctx.stroke();
  // The eye: a ring, a filled heart, a fleck of skin in it.
  ctx.beginPath();
  ctx.ellipse(FEATHER_EYE.x, FEATHER_EYE.y, 11, 14, -0.25, 0, TAU);
  line(ctx, 1.4);
  ctx.stroke();
  ctx.beginPath();
  ctx.ellipse(FEATHER_EYE.x, FEATHER_EYE.y + 1, 6.5, 8.5, -0.25, 0, TAU);
  ctx.fill();
}

/** The central vine, with leaves either side and dots at its turns. */
function paintVine(ctx: Ctx, intricate: boolean) {
  const vine = new Path2D(VINE);
  line(ctx, 2.2);
  ctx.stroke(vine);
  const leaves: readonly [number, number, number][] = [
    [152, 256, -0.4], [140, 270, Math.PI + 0.5], [134, 290, Math.PI - 0.2], [144, 312, -0.3], [136, 338, Math.PI + 0.3], [134, 360, -0.2],
  ];
  for (const [x, y, angle] of leaves) leaf(ctx, x, y, angle, 13, 3.6);
  trail(ctx, [[158, 286], [161, 292], [163, 298]], 1.4, 0.8);
  trail(ctx, [[122, 312], [119, 318], [117, 324]], 1.4, 0.8);
  if (intricate) {
    line(ctx, 1.3);
    ctx.stroke(new Path2D(INTRICATE));
  }
}

/** The spiral round the thumb's base: three turns of a vine, leaves off its tail, dots by it. */
function paintSpiral(ctx: Ctx) {
  const place = MEHNDI_PLACES.thumb;
  line(ctx, 1.5);
  ctx.beginPath();
  for (let step = 0; step <= 96; step++) {
    const angle = (step / 96) * TAU * 3;
    const radius = 2.5 + (17 * step) / 96;
    const x = place.x + radius * Math.cos(angle);
    const y = place.y - 6 + radius * Math.sin(angle);
    if (step) ctx.lineTo(x, y);
    else ctx.moveTo(x, y);
  }
  ctx.stroke();
  dot(ctx, place.x, place.y - 6, 1.8);
  leaf(ctx, place.x + 19, place.y - 14, -1.2, 11, 3.2);
  leaf(ctx, place.x - 18, place.y - 12, Math.PI + 1.0, 11, 3.2);
  trail(ctx, [[234, 284], [236, 292], [236, 300]], 1.3, 0.8);
  trail(ctx, [[194, 284], [192, 292]], 1.3, 0.9);
}

/** Little triangles of dots between the palm's motifs. */
const TRIADS = [[118, 236], [214, 252], [92, 330], [118, 372], [190, 352], [176, 292], [106, 280]] as const;
/** The palm's motifs: the arches along the fingers' roots, the flower by the little finger, a vine down its edge, dots. */
function paintPalm(ctx: Ctx) {
  ctx.save();
  ctx.clip(new Path2D(PALM_OUTLINE));
  arches(ctx, 100, 236, 214, 8, 4);
  // Down the little finger's edge of the palm: a leafy vine and a trail of dots.
  line(ctx, 1.2);
  ctx.beginPath();
  ctx.moveTo(72, 232);
  ctx.bezierCurveTo(66, 280, 72, 330, 96, 372);
  ctx.stroke();
  for (const [x, y, angle] of [[70, 262, -0.2], [70, 290, 0.1], [74, 318, 0.3], [84, 346, 0.6]] as const) leaf(ctx, x, y, angle, 10, 3);
  // The heel of the palm above the wrist: half a flower of arches.
  ctx.beginPath();
  for (const radius of [16, 24]) {
    ctx.moveTo(150 - radius, 384);
    ctx.arc(150, 384, radius, Math.PI, 0);
  }
  line(ctx, 1.3);
  ctx.stroke();
  for (let ray = 1; ray < 8; ray++) {
    const angle = Math.PI + (ray * Math.PI) / 8;
    leaf(ctx, 150 + Math.cos(angle) * 24, 384 + Math.sin(angle) * 24, angle, 7, 2.4);
  }
  dot(ctx, 150, 380, 3);
  for (const [x, y] of TRIADS) triad(ctx, x, y);
  ctx.restore();
}

/** The wrist: bands of lines and dots, a lattice between them, and a fringe hanging below. */
function paintWrist(ctx: Ctx) {
  ctx.save();
  ctx.clip(new Path2D(PALM_WRIST));
  band(ctx, 90, 210, 386, 5);
  ctx.save();
  ctx.beginPath();
  ctx.rect(90, 395, 120, 9);
  ctx.clip();
  lattice(ctx, 90, 395, 210, 404, 5);
  ctx.restore();
  line(ctx, 1.1);
  ctx.beginPath();
  ctx.moveTo(90, 395);
  ctx.lineTo(210, 395);
  ctx.moveTo(90, 404);
  ctx.lineTo(210, 404);
  ctx.stroke();
  for (let x = 98; x <= 202; x += 8) {
    ctx.beginPath();
    ctx.moveTo(x - 4, 404);
    ctx.quadraticCurveTo(x, 413, x + 4, 404);
    ctx.fill();
    dot(ctx, x, 416, 0.9);
  }
  ctx.restore();
}

/** A clearing of skin round a motif, so that it stands out of the net behind it. */
function clearing(ctx: Ctx, draw: () => void) {
  ctx.save();
  ctx.globalCompositeOperation = "destination-out";
  ctx.fillStyle = "#000";
  ctx.strokeStyle = "#000";
  draw();
  ctx.restore();
}
const disc = (ctx: Ctx, x: number, y: number, r: number) => dot(ctx, x, y, r);

/**
 * Every motif of the henna (the clear patches are cut out after): the fingers in the fresh orange; the palm's net of fine
 * diamonds with a dot in each (the album's palm is full: nothing of it bare but the blanks the artist leaves), cleared
 * round each motif, then the motifs in the darker line with their leaves and dots in the orange.
 */
function paintHenna(ctx: Ctx, params: MehndiParams, colours: PalmColours) {
  ctx.fillStyle = colours.henna;
  ctx.strokeStyle = colours.henna;
  PALM_FINGERS.forEach((finger, index) => paintFinger(ctx, finger, index));
  // The net over the palm (not the fingers: its top under their roots).
  ctx.save();
  ctx.clip(new Path2D(PALM_OUTLINE));
  ctx.beginPath();
  ctx.rect(60, 222, 190, 170);
  ctx.clip();
  ctx.globalAlpha = 0.8;
  lattice(ctx, 60, 222, 250, 392, 11);
  for (let row = 0; row * 5.5 < 170; row++) {
    for (let column = 0; column * 11 < 190; column++) dot(ctx, 60 + column * 11 + (row % 2 ? 5.5 : 0), 222 + row * 5.5 + 2.75, row % 2 ? 0.75 : 0);
  }
  ctx.restore();
  const thumb = MEHNDI_PLACES.thumb;
  clearing(ctx, () => {
    ctx.fillRect(60, 204, 180, 22);
    line(ctx, 12);
    ctx.beginPath();
    ctx.moveTo(72, 232);
    ctx.bezierCurveTo(66, 280, 72, 330, 96, 372);
    ctx.stroke();
    disc(ctx, 150, 384, 31);
    ctx.lineWidth = 8;
    ctx.stroke(new Path2D(FEATHER));
    ctx.fill(new Path2D(FEATHER));
    ctx.lineWidth = 14;
    ctx.stroke(new Path2D(VINE));
    disc(ctx, thumb.x, thumb.y - 6, 25);
    disc(ctx, MEHNDI_PLACES.pinky.x, MEHNDI_PLACES.pinky.y + 4, 21);
    for (const [x, y] of TRIADS) disc(ctx, x, y, 5.5);
  });
  ctx.fillStyle = colours.henna;
  ctx.strokeStyle = colours.line;
  paintPalm(ctx);
  paintFeather(ctx);
  paintVine(ctx, params.target === "vine");
  paintSpiral(ctx);
  flower(ctx, MEHNDI_PLACES.index.x, MEHNDI_PLACES.index.y, 8);
  ctx.save();
  ctx.clip(new Path2D(PALM_OUTLINE));
  flower(ctx, MEHNDI_PLACES.pinky.x, MEHNDI_PLACES.pinky.y + 4, 9);
  ctx.restore();
  line(ctx, 1);
  ctx.beginPath();
  ctx.arc(MEHNDI_PLACES.index.x, MEHNDI_PLACES.index.y, 15, 0, TAU);
  ctx.stroke();
  paintWrist(ctx);
}

/** A thing's clear patch of skin: its box, grown, in its own frame. */
const CLEAR_AIR = 3;
function cutPatch(ctx: Ctx, mark: MehndiMark) {
  const { left, right, top, bottom } = mark.box;
  ctx.save();
  ctx.translate(mark.x, mark.y);
  ctx.rotate((mark.rotate * Math.PI) / 180);
  ctx.beginPath();
  ctx.roundRect(left - CLEAR_AIR, top - CLEAR_AIR, right - left + 2 * CLEAR_AIR, bottom - top + 2 * CLEAR_AIR, 4);
  ctx.fill();
  ctx.restore();
}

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
  // The letters on a sheet of their own, each run and the writing on its clear patch of skin: they come out only in the
  // lamp's light (in the dark, too fine to make out; and the dark shows no patch to give a place away).
  const letters = sheet();
  letters.ctx.fillStyle = colours.skin;
  for (const mark of mehndiMarks(params, latin)) cutPatch(letters.ctx, mark);
  const size = mehndiDecoySize(params, latin);
  letters.ctx.fillStyle = colours.writing;
  letters.ctx.strokeStyle = colours.writing;
  for (const decoy of mehndiDecoysFor(params.target)) paintDecoy(letters.ctx, decoy, size, fonts.lettering);
  paintWriting(letters.ctx, params, latin, fonts);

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
