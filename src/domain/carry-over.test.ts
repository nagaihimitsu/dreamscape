import { describe, expect, it } from "vitest";
import { createGame, type GameState } from "./game";
import { carryOver } from "./carry-over";

const fresh = () => createGame("ハル", "ミナ", { journeyId: "sample_trip" });
const cityOf = (state: GameState) => state.currentCityId;

describe("「もう一度この旅を」 keeps what was collected (carry-over.ts)", () => {
  it("keeps the album and 旅の図鑑, and nothing else", () => {
    const base = fresh();
    const photo = { imageId: "x", caption: undefined, cityId: cityOf(base), day: 3, minute: 600, placeId: "p", storyId: "s" };
    const finished = {
      ...base, revision: 80, completedCityIds: [cityOf(base)], album: [photo], glossary: ["a", "b"],
      battleRecords: [{ battleId: "b" } as GameState["battleRecords"][number]],
    } as GameState;
    const start = { ...fresh(), album: [{ ...photo, day: 1 }, { ...photo, imageId: "y" }], glossary: ["b", "c"] };
    const next = carryOver(finished, start);
    expect(next.album.map((item) => [item.imageId, item.day, item.earlier])).toEqual([["x", 3, true], ["y", 3, undefined]]);
    expect(next.glossary).toEqual(["a", "b", "c"]);
    expect(next).toMatchObject({ revision: start.revision, completedCityIds: [], battleRecords: [] });
  });

  it("adds nothing to a journey that collected nothing", () => {
    const start = fresh();
    expect(carryOver(fresh(), start)).toEqual(start);
  });
});
