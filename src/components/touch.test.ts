import { describe, expect, it } from "vitest";
import { CONFIRM_SETTLE_MS } from "./ConfirmActionButton";
import { DOUBLE_TAP_WINDOW_MS } from "./double-tap";
import { DOUBLE_TAP_SLOP_PX } from "./scene-tap";
import { TOUCH } from "./touch";
import { ARMING_MS } from "../features/journey/travel-selection";
import { DRAG_SLOP_PX, FLICK_MIN_PX, SIDEWAYS_PX } from "../features/journey/photo-cards";
import { ALBUM_SWIPE_PX, SWIPE_FOLLOW_PX } from "../features/journey/album-pages";

// The rules of a finger (2026-11-29: three waits and three distances; docs/14 「指の操作」).
describe("the rules of a finger on the screen", () => {
  it("keeps three waits and three distances, each a step longer than the last", () => {
    expect([TOUCH.guardMs, TOUCH.doubleTapMs, TOUCH.settleMs]).toEqual([300, 350, 500]);
    expect([TOUCH.slopPx, TOUCH.flickPx, TOUCH.swipePx]).toEqual([8, 24, 48]);
  });

  it("is what every guard and gesture takes", () => {
    const waits = new Set<number>([TOUCH.guardMs, TOUCH.doubleTapMs, TOUCH.settleMs]);
    const distances = new Set<number>([TOUCH.slopPx, TOUCH.flickPx, TOUCH.swipePx]);
    for (const wait of [ARMING_MS, CONFIRM_SETTLE_MS, DOUBLE_TAP_WINDOW_MS]) expect(waits.has(wait)).toBe(true);
    for (const distance of [DRAG_SLOP_PX, FLICK_MIN_PX, SIDEWAYS_PX, ALBUM_SWIPE_PX, SWIPE_FOLLOW_PX, DOUBLE_TAP_SLOP_PX]) {
      expect(distances.has(distance)).toBe(true);
    }
  });
});
