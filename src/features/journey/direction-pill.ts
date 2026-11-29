/** A box on the screen (DOMRect's edges). */
export type Box = { left: number; top: number; right: number; bottom: number };

/** Where the direction pill stands over the small map: its side, and its top from the frame's top edge (px). */
export type PillPlace = { side: "left" | "right"; top: number };

const meets = (a: Box, b: Box) => a.left < b.right && b.left < a.right && a.top < b.bottom && b.top < a.bottom;

/**
 * The place for the direction pill over the small map (PlaceCard): its top-left corner unless a mark, a label or the
 * map's credit lies there. On each side the pill goes down past what it meets until it is clear; the side where it
 * stays higher wins (the left one when even). When neither side has room, the top-left corner, as before.
 * `pill` is the pill where it stands now (its distance from the frame's side is its distance from the top too),
 * `right` whether that is the right side; `marks` are what it must not cover.
 */
export function pillPlace(frame: Box, pill: Box, marks: readonly Box[], right: boolean): PillPlace {
  const inset = right ? frame.right - pill.right : pill.left - frame.left;
  const width = pill.right - pill.left;
  const height = pill.bottom - pill.top;
  const clearTop = (side: "left" | "right"): number | null => {
    const left = side === "left" ? frame.left + inset : frame.right - inset - width;
    let top = inset;
    for (let step = 0; step <= marks.length; step++) {
      const box = { left, right: left + width, top: frame.top + top, bottom: frame.top + top + height };
      if (box.bottom > frame.bottom - inset) return null;
      const met = marks.filter((mark) => meets(box, mark));
      if (met.length === 0) return top;
      top = Math.max(...met.map((mark) => mark.bottom)) - frame.top + inset / 2;
    }
    return null;
  };
  const left = clearTop("left");
  const rightTop = clearTop("right");
  if (left === null && rightTop === null) return { side: "left", top: inset };
  if (rightTop !== null && (left === null || rightTop < left)) return { side: "right", top: rightTop };
  return { side: "left", top: left! };
}
