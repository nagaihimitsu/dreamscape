/**
 * The rules of a finger on the screen (2026-11-29 user decision: few patterns, as the design's numbers; docs/14
 * 「指の操作」): three waits and three distances. Every guard against a mistaken tap, every tap, drag, flick and swipe
 * takes its values from here.
 */
export const TOUCH = {
  /** A press counts only this long after the press that selected or revealed it; the click a drag leaves is taken away this long. */
  guardMs: 300,
  /** The second tap of a double tap comes within this long of the first. */
  doubleTapMs: 350,
  /** What has just appeared and must be read first (a confirmation's action, the movie's 「スキップ」) takes a press this long later. */
  settleMs: 500,
  /** A finger that moves less than this is a tap; past it a drag goes its way, and a page follows the finger. */
  slopPx: 8,
  /** A flick's least way; a double tap's second press lands within this of the first. */
  flickPx: 24,
  /** A swipe's way: a page turns, and a lifted card dragged this far sideways comes back. */
  swipePx: 48,
} as const;
