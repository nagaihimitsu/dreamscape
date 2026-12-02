import { describe, expect, it, vi } from "vitest";

// The line on screen is an encounter's line with a # photo: (screen.ts is mocked to say so).
vi.mock("./screen", () => ({ screenFor: () => "encounter" }));

const { recordAlbumPhoto } = await import("./album");
const { cityStart } = await import("../dev/scenario-builders");
type GameState = import("./game").GameState;

const PHOTO = "smp_album_market";
const onScreen = (state: GameState, album: GameState["album"]) => ({
  ...state, album, activeEncounter: { frame: { photo: { imageId: PHOTO } }, storyId: "places/smp_mihon_market.smp_mihon_market_guide" },
} as unknown as GameState);
const kept = { imageId: PHOTO, cityId: "mihon", day: 3, minute: 600, placeId: "mihon_market", storyId: "places/smp_mihon_market.x", earlier: true as const };

describe("the album (album.ts recordAlbumPhoto)", () => {
  it("takes a photo once in a journey, and again in its place when it was kept from an earlier journey", () => {
    const start = cityStart("mihon");
    const taken = recordAlbumPhoto(onScreen(start, []));
    expect(taken.album.map((photo) => [photo.imageId, photo.earlier])).toEqual([[PHOTO, undefined]]);
    expect(recordAlbumPhoto(taken)).toBe(taken);
    // Kept by 「もう一度この旅を」 (2026-12-02): taken again, it is this journey's (where and when now), not a second copy.
    const other = { ...kept, imageId: "smp_album_clock_tower" };
    const again = recordAlbumPhoto(onScreen(start, [kept, other]));
    expect(again.album.map((photo) => [photo.imageId, photo.day, photo.earlier])).toEqual([[PHOTO, start.travel.day, undefined], [other.imageId, 3, true]]);
    expect(recordAlbumPhoto(again)).toBe(again);
  });
});
