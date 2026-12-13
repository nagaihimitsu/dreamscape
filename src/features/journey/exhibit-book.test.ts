import { describe, expect, it } from "vitest";
import type { ListedExhibit } from "../../content/exhibits";
import { exhibitBook, exhibitProgress, exhibitProgressSpoken } from "./exhibit-book";
import { focusBox } from "./ExhibitEntryDialog";

// 旅の展示室 (2026-12-13 user decision): the note's page of a journey's exhibits, and the outline of a line's focus over the
// picture as it is zoomed.

const exhibit = (id: string): ListedExhibit =>
  ({ id, nameJa: id, placeJa: "見本の時計塔", descriptionJa: ["説明。"], imageId: "smp_img_stone", journeyId: "sample_trip" });
const exhibits = [exhibit("smp_exhibit_a"), exhibit("smp_exhibit_b"), exhibit("smp_exhibit_c")];

describe("旅の展示室 of a journey", () => {
  it("keeps the catalog's order, met or not, and counts the met ones of the journey only", () => {
    const book = exhibitBook(exhibits, ["smp_exhibit_c", "smp_exhibit_a", "other_exhibit"], ["smp_exhibit_c", "smp_exhibit_b"]);
    expect(book.cards.map((card) => [card.exhibit.id, card.met, card.isNew])).toEqual([
      ["smp_exhibit_a", true, false],
      ["smp_exhibit_b", false, false],
      ["smp_exhibit_c", true, true],
    ]);
    expect(exhibitProgress(book)).toBe("2 / 3");
    expect(exhibitProgressSpoken(book)).toBe("3点の展示のうち2点に出会いました");
    expect(exhibitProgress(exhibitBook([], []))).toBe("0 / 0");
  });
});

describe("the outline of a focus over the picture to look at closely", () => {
  // A picture of 3:2 in a 4:3 viewport: fitted to its width, with room above and under it.
  const image = { width: 960, height: 640 };
  const viewport = { width: 400, height: 300 };
  const focus = { x: 0.5, y: 0.5, width: 0.25, height: 0.25 };

  it("is on the part of the fitted picture", () => {
    const box = focusBox(focus, { scale: 1, x: 0, y: 0 }, image, viewport);
    expect(box.left).toBeCloseTo(200);
    expect(box.top).toBeCloseTo(150);
    expect(box.width).toBeCloseTo(100);
    expect(box.height).toBeCloseTo(400 / 6);
  });

  it("moves and grows with the zoom and the pan", () => {
    const box = focusBox({ ...focus, x: 0, y: 0 }, { scale: 2, x: 10, y: -20 }, image, viewport);
    expect(box.left).toBeCloseTo(200 + 10 - 400);
    expect(box.top).toBeCloseTo(150 - 20 - 800 / 3);
    expect(box.width).toBeCloseTo(200);
  });
});
