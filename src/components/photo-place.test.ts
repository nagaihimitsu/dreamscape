import { describe, expect, it } from "vitest";
import { printPlace } from "./photo-place";

describe("printPlace", () => {
  const at = { printTop: 100, gap: 8 };

  it("leaves the talk where it is when the print fits above it", () => {
    expect(printPlace({ ...at, printHeight: 150, talkTop: 300, roomBelow: 98 })).toEqual({ drop: 0, over: 0 });
    expect(printPlace({ ...at, printHeight: 192, talkTop: 300, roomBelow: 98 })).toEqual({ drop: 0, over: 0 });
  });

  it("takes the talk down by as much as the print needs, within the room under its window", () => {
    // The Chandni Chowk line on a 430 × 775 phone: the print as over a line without choices, three choices under it.
    expect(printPlace({ printTop: 116, printHeight: 243, talkTop: 288, roomBelow: 98, gap: 8 })).toEqual({ drop: 79, over: 0 });
    expect(printPlace({ ...at, printHeight: 290, talkTop: 300, roomBelow: 98 })).toEqual({ drop: 98, over: 0 });
  });

  it("says how much of the print is still over the talk once it is as low as it goes", () => {
    expect(printPlace({ ...at, printHeight: 330, talkTop: 300, roomBelow: 98 })).toEqual({ drop: 98, over: 40 });
    // A talk with no room under its window (a wide screen, a line's card hanging there) does not go down.
    expect(printPlace({ ...at, printHeight: 230, talkTop: 300, roomBelow: 0 })).toEqual({ drop: 0, over: 38 });
    expect(printPlace({ ...at, printHeight: 230, talkTop: 300, roomBelow: -5 })).toEqual({ drop: 0, over: 38 });
  });

  it("rounds to whole pixels, the print never left a fraction over the talk", () => {
    expect(printPlace({ ...at, printHeight: 192.4, talkTop: 300, roomBelow: 97.6 })).toEqual({ drop: 1, over: 0 });
    expect(printPlace({ ...at, printHeight: 290.2, talkTop: 300, roomBelow: 97.6 })).toEqual({ drop: 97, over: 2 });
  });
});
