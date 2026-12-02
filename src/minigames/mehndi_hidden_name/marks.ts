import { MEHNDI_SPOTS, MEHNDI_TUNING, type MehndiParams, type MehndiSpot, type MehndiTarget } from "./rules";
import { WRITING_ASCENT, WRITING_BASELINE, WRITING_DESCENT, WRITING_MAX_SIZE, writingSize, writingWidth } from "./writing";
import { t } from "../../i18n";

// Where things lie on her palm, and what a point of the lamp or a finger points at (docs/13 2.2, 2.10). Pure: no React and
// no browser (the story checks read this file through the definition's load()). The six places are what the look counts
// (rules.ts), and the writing has a room at its target. The writing is pointed at on its letters (its box), not only
// near its place (at the thumb a tap on the name's first letter was nearer no place: it did nothing). Round 4's
// letter-like decorations (2026-11-17) were taken out on 2026-12-02 (the user: 「偽の名前は消していいです」). Nothing is random.

/** The places, where the eye stops in the pattern (their names say what is drawn there, never what hides in it). */
export const MEHNDI_PLACES: Record<MehndiSpot, { x: number; y: number; labelJa: string }> = {
  index: { x: 204, y: 104, labelJa: t("人差し指の花") },
  pinky: { x: 88, y: 204, labelJa: t("小指の側の花") },
  peacock: { x: 150, y: 236, labelJa: t("孔雀の羽の付け根") },
  thumb: { x: 214, y: 298, labelJa: t("親指の付け根の蔓") },
  vine: { x: 136, y: 322, labelJa: t("真ん中の蔓") },
  wrist: { x: 150, y: 392, labelJa: t("手首の模様") },
};
/** A pointer within this of a place points at it (the places are further apart than twice this). */
export const MEHNDI_HIT = 30;
/**
 * Where the writing lies at each target: its centre, its slant and the room it has. Every room, with the tall strokes and
 * the tails of the largest size, lies inside the palm's outline, and its centre within a point's reach of the place
 * (MEHNDI_HIT). No line of the pattern touches it: the writing is ringed with a thin line of skin that shows in the lamp's
 * light (pattern.ts; 2026-12-02, in place of the vine's and the feather's gaps). At the thumb, the name
 * lies level under the spiral in a room of 52: its tall strokes anywhere along the room about 2.5 clear of the spiral's
 * lines (past their half width), its tails 2 inside the palm's edge, its centre 28 from the place (2026-11-17: slanted
 * −22° in a room of 54, as measured on 2026-11-16, the tall strokes of a long name ran into the spiral's last turn, and the
 * tails of one ending in g, j, p, q or y out past the palm's edge; level, a short name keeps the largest size).
 * Measured from the shapes drawn.
 */
export const MEHNDI_WRITING: Record<MehndiTarget, { x: number; y: number; rotate: number; width: number }> = {
  thumb: { x: 201.5, y: 323, rotate: 0, width: 52 },
  peacock: { x: 150, y: 246, rotate: -8, width: 58 },
  vine: { x: 141, y: 316, rotate: -14, width: 62 },
};
/** How far a ring stays out from what it rings (units: its 2 px line and a little air). */
export const RING_CLEAR = 4;
/**
 * The white ring round the writing once found (in the hand's units): centred on the writing, not on the place pointed at
 * (at the thumb the two are apart, and a ring round the place crossed the name), and round all of its room, the tall
 * strokes and the tails of the largest size included, RING_CLEAR clear of them.
 */
export function mehndiWritingRing(target: MehndiTarget): { x: number; y: number; diameter: number } {
  const place = MEHNDI_WRITING[target];
  const reach = Math.max(WRITING_ASCENT - WRITING_BASELINE, WRITING_DESCENT + WRITING_BASELINE) * WRITING_MAX_SIZE;
  return { x: place.x, y: place.y, diameter: 2 * (Math.hypot(place.width / 2, reach) + RING_CLEAR) };
}
/**
 * The dotted ring of her hint (「このへん、かな」): centred on the place to point at, round all of the writing's room at the
 * largest size (its far corners RING_CLEAR inside it), and no wider.
 */
export function mehndiHintRing(target: MehndiTarget): { x: number; y: number; diameter: number } {
  const place = MEHNDI_PLACES[target];
  const room = MEHNDI_WRITING[target];
  const angle = (room.rotate * Math.PI) / 180;
  let reach = 0;
  for (const x of [-room.width / 2, room.width / 2]) {
    for (const y of [(WRITING_BASELINE - WRITING_ASCENT) * WRITING_MAX_SIZE, (WRITING_BASELINE + WRITING_DESCENT) * WRITING_MAX_SIZE]) {
      reach = Math.max(reach, Math.hypot(room.x + x * Math.cos(angle) - y * Math.sin(angle) - place.x, room.y + x * Math.sin(angle) + y * Math.cos(angle) - place.y));
    }
  }
  return { x: place.x, y: place.y, diameter: 2 * (reach + RING_CLEAR) };
}

/** The place a point (in the hand's units) points at: the nearest within `reach`, if any. */
export function mehndiSpotAt(x: number, y: number, reach = MEHNDI_HIT): number | null {
  const distances = MEHNDI_SPOTS.map((spot) => Math.hypot(MEHNDI_PLACES[spot].x - x, MEHNDI_PLACES[spot].y - y));
  const nearest = distances.indexOf(Math.min(...distances));
  return distances[nearest] <= reach ? nearest : null;
}

/**
 * Whether a point of the lamp (in the hand's units) is near the place to point at for the writing (her hand's hot and cold):
 * centred on the place a point finds, so it never fires nearer another place (2026-11-14 playtest: the thumb's tell fired
 * with the lamp nearer the central vine).
 */
export function mehndiNear(x: number, y: number, target: MehndiTarget, units = MEHNDI_TUNING.nearUnits): boolean {
  return Math.hypot(MEHNDI_PLACES[target].x - x, MEHNDI_PLACES[target].y - y) <= units;
}

/** A box in a frame of its own (the hand's units; y down; 0 the small letters' middle). */
export interface MehndiBox { left: number; right: number; top: number; bottom: number }
/** A point this near the writing's box is on it (the lamp's aim; a tap first). */
export const MEHNDI_MARK_PAD = 4;

/**
 * The writing's box in its own frame (MEHNDI_WRITING's): the name as wide as it may be drawn (never wider than its room)
 * from its tall strokes to its tails; FARHANA over its row of marks; the letterless mark (illegible, or a name with no
 * Latin form).
 */
export function mehndiWritingBox(params: MehndiParams, latin: string | null): MehndiBox {
  if (params.text === "player" && latin) {
    const room = MEHNDI_WRITING[params.target].width;
    const { fontSize, squeeze } = writingSize(latin, room);
    const width = squeeze ? room : Math.min(room, writingWidth(latin).high * fontSize);
    return { left: -width / 2, right: width / 2, top: (WRITING_BASELINE - WRITING_ASCENT) * fontSize, bottom: (WRITING_BASELINE + WRITING_DESCENT) * fontSize };
  }
  return params.text === "farhana" ? { left: -27, right: 27, top: -9, bottom: 9.5 } : { left: -27, right: 27, top: -8.5, bottom: 9 };
}

/** A thing on the palm that can be pointed at by itself: the writing (`id` "writing"), on its letters. */
export interface MehndiMark {
  id: string;
  /** The place pointing at it points at. */
  spot: MehndiSpot;
  x: number;
  y: number;
  rotate: number;
  box: MehndiBox;
}
export const MEHNDI_WRITING_MARK = "writing";

/**
 * The things drawn for a play that can be pointed at by themselves: the writing alone. The letter-like decorations of
 * round 4 (2026-11-17) are gone (the user's word of 2026-12-02: 「偽の名前は消していいです」).
 */
export function mehndiMarks(params: MehndiParams, latin: string | null): MehndiMark[] {
  const writing = MEHNDI_WRITING[params.target];
  return [{ id: MEHNDI_WRITING_MARK, spot: params.target, x: writing.x, y: writing.y, rotate: writing.rotate, box: mehndiWritingBox(params, latin) }];
}

/** How far a point (the hand's units) is from a thing's box: 0 inside it. */
export function mehndiMarkDistance(mark: MehndiMark, x: number, y: number): number {
  const angle = (-mark.rotate * Math.PI) / 180;
  const dx = x - mark.x;
  const dy = y - mark.y;
  const fx = dx * Math.cos(angle) - dy * Math.sin(angle);
  const fy = dx * Math.sin(angle) + dy * Math.cos(angle);
  return Math.hypot(Math.max(mark.box.left - fx, 0, fx - mark.box.right), Math.max(mark.box.top - fy, 0, fy - mark.box.bottom));
}

/** The ring round a thing pointed at: centred on it, round all of its box, RING_CLEAR clear of it. */
export function mehndiMarkRing(mark: MehndiMark): { x: number; y: number; diameter: number } {
  const { left, right, top, bottom } = mark.box;
  return { x: mark.x, y: mark.y, diameter: 2 * (Math.hypot(Math.max(Math.abs(left), Math.abs(right)), Math.max(Math.abs(top), Math.abs(bottom))) + RING_CLEAR) };
}

/** What a point points at: a place (its index in MEHNDI_SPOTS), and the thing under the point, if it was on one. */
export interface MehndiPointed { spot: number; mark: MehndiMark | null }
const nearestMark = (marks: readonly MehndiMark[], x: number, y: number, within: number): MehndiMark | null => {
  let found: MehndiMark | null = null;
  let least = Infinity;
  for (const mark of marks) {
    const distance = mehndiMarkDistance(mark, x, y);
    if (distance <= within && distance < least) {
      found = mark;
      least = distance;
    }
  }
  return found;
};
/**
 * What a point (the hand's units) points at. First a thing whose box it is on (within MEHNDI_MARK_PAD; the nearest, the
 * earlier of two as near): the thing's place. Else the place within `reach`, as before. Else, for a finger on a small
 * palm (`pad` wider than MEHNDI_MARK_PAD), the thing within `pad`. The order is safe: the writing's box (padded) lies
 * beyond every other place's reach, and the wider pad only counts where no place is within reach.
 */
export function mehndiPointAt(marks: readonly MehndiMark[], x: number, y: number, reach = MEHNDI_HIT, pad = MEHNDI_MARK_PAD): MehndiPointed | null {
  const on = nearestMark(marks, x, y, MEHNDI_MARK_PAD);
  if (on) return { spot: MEHNDI_SPOTS.indexOf(on.spot), mark: on };
  const spot = mehndiSpotAt(x, y, reach);
  if (spot !== null) return { spot, mark: null };
  const by = pad > MEHNDI_MARK_PAD ? nearestMark(marks, x, y, pad) : null;
  return by ? { spot: MEHNDI_SPOTS.indexOf(by.spot), mark: by } : null;
}

/** A wrong thing or place pointed at by hand: the place, and the thing's id (null: the place itself). */
export interface MehndiPointedAt { spot: number; markId: string | null }
/**
 * The dashed rings of the wrong places (the hand's units): one at each place pointed at itself (`diameter` null: the stylesheet's), then one at each wrong place of the look that no point
 * by hand accounts for (「おまかせ」, a record). Never one at the writing's place.
 */
export function mehndiWrongRings(target: MehndiTarget, searched: readonly number[], pointed: readonly MehndiPointedAt[], marks: readonly MehndiMark[]):
  { key: string; x: number; y: number; diameter: number | null }[] {
  const writingSpot = MEHNDI_SPOTS.indexOf(target);
  const rings: { key: string; x: number; y: number; diameter: number | null }[] = [];
  const atPlace = (spot: number) => ({ key: `place-${spot}`, x: MEHNDI_PLACES[MEHNDI_SPOTS[spot]].x, y: MEHNDI_PLACES[MEHNDI_SPOTS[spot]].y, diameter: null });
  for (const { spot, markId } of pointed) {
    if (spot === writingSpot || rings.some((ring) => ring.key === (markId ?? `place-${spot}`))) continue;
    const mark = markId === null ? undefined : marks.find((item) => item.id === markId);
    rings.push(mark ? { key: mark.id, ...mehndiMarkRing(mark) } : atPlace(spot));
  }
  for (const spot of searched) {
    if (spot !== writingSpot && !pointed.some((item) => item.spot === spot) && !rings.some((ring) => ring.key === `place-${spot}`)) rings.push(atPlace(spot));
  }
  return rings;
}

/**
 * What pointing at a thing or a place does to the look (the field does it; decided here so that it is tested):
 * - `search`: the place the look searches now (the rules count it: the writing's place is the find, another a wrong
 *   place), or null for a wrong place already searched (the look counts a place once, whatever is pointed at in it).
 * - `ring`: the wrong thing or place to remember for its dashed ring, if it is a new one (null: the writing's place, or a
 *   wrong thing or place pointed at again).
 * - `count`: the wrong things and places pointed at so far, this one among them: the dashed rings there will be. Her words
 *   follow it (lines.ts).
 */
export interface MehndiPointing { search: number | null; ring: MehndiPointedAt | null; count: number }
export function mehndiPointing(target: MehndiTarget, searched: readonly number[], pointed: readonly MehndiPointedAt[], marks: readonly MehndiMark[],
  hit: MehndiPointed): MehndiPointing {
  const rings = mehndiWrongRings(target, searched, pointed, marks);
  if (hit.spot === MEHNDI_SPOTS.indexOf(target)) return { search: hit.spot, ring: null, count: rings.length };
  const search = searched.includes(hit.spot) ? null : hit.spot;
  const markId = hit.mark?.id ?? null;
  if (rings.some((ring) => ring.key === (markId ?? `place-${hit.spot}`))) return { search, ring: null, count: rings.length };
  const ring = { spot: hit.spot, markId };
  return { search, ring, count: mehndiWrongRings(target, search === null ? searched : [...searched, search], [...pointed, ring], marks).length };
}
