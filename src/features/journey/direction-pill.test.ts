import { describe, expect, it } from "vitest";
import { pillPlace } from "./direction-pill";

const frame = { left: 0, top: 0, right: 250, bottom: 136 };
const leftPill = { left: 8, top: 8, right: 108, bottom: 28 };
const rightPill = { left: 142, top: 8, right: 242, bottom: 28 };

describe("pillPlace", () => {
  it("keeps the top-left corner while nothing lies there", () => {
    expect(pillPlace(frame, leftPill, [{ left: 180, top: 10, right: 240, bottom: 30 }], false)).toEqual({ side: "left", top: 8 });
  });
  it("takes the top-right corner when a label lies under the left one and the right is clear", () => {
    expect(pillPlace(frame, leftPill, [{ left: 10, top: 12, right: 90, bottom: 32 }], false)).toEqual({ side: "right", top: 8 });
  });
  it("measures from where the pill stands now, on the right too", () => {
    expect(pillPlace(frame, rightPill, [{ left: 10, top: 12, right: 90, bottom: 32 }], true)).toEqual({ side: "right", top: 8 });
    expect(pillPlace(frame, rightPill, [{ left: 160, top: 12, right: 240, bottom: 32 }], true)).toEqual({ side: "left", top: 8 });
  });
  it("goes down past a wide label over both corners, on the side where it stays higher", () => {
    // A long name across the top, and the disc under it on the right (Delhi's 「ジャーマー・マスジド」 to the north-east).
    const name = { left: 69, top: 0, right: 207, bottom: 19 };
    const disc = { left: 111, top: 22, right: 166, bottom: 77 };
    expect(pillPlace(frame, leftPill, [name, disc], false)).toEqual({ side: "left", top: 23 });
  });
  it("stays in the top-left corner when no place on either side is clear", () => {
    const all = { left: 0, top: 0, right: 250, bottom: 136 };
    expect(pillPlace(frame, leftPill, [all], false)).toEqual({ side: "left", top: 8 });
  });
});
