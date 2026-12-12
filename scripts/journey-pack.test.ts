import { describe, expect, it } from "vitest";
import { onlyJourneys, packProblems } from "./journey-pack";

// npm run journey:pack (編パック計画の段階2e): which journeys can become a pack, and which journeys its tests take.

describe("what stops a pack", () => {
  const ready = { nameJa: "京都編", status: "available", authoring: { eventPrefix: "ky" } };

  it("lets a journey players can open, with its ID prefix and no ID without it, become a pack", () => {
    expect(packProblems({ journeyId: "kyoto", manifest: ready, unprefixed: [] })).toEqual([]);
  });

  it("stops a journey that does not exist or that players cannot open yet", () => {
    expect(packProblems({ journeyId: "kyoto", unprefixed: [] })).toEqual(["旅行編「kyoto」がありません（journeys/kyoto/content/manifest.json）。"]);
    expect(packProblems({ journeyId: "kyoto", manifest: { ...ready, status: "preparing" }, unprefixed: [] })).toEqual([expect.stringContaining("「京都編」は準備中です")]);
  });

  it("asks every journey for its prefix, and its IDs to carry it", () => {
    expect(packProblems({ journeyId: "kyoto", manifest: { nameJa: "京都編", status: "available" }, unprefixed: [] }))
      .toEqual([expect.stringContaining("authoring.eventPrefix")]);
    // Milan has had its prefix (mi) since 2026-12-11; no journey goes without one.
    expect(packProblems({ journeyId: "milano", manifest: { nameJa: "ミラノ編", status: "available" }, unprefixed: [] }))
      .toEqual([expect.stringContaining("authoring.eventPrefix")]);
    const ids = Array.from({ length: 12 }, (_, index) => `ID without the journey prefix: id_${index}`);
    const [problem] = packProblems({ journeyId: "kyoto", manifest: ready, unprefixed: ids });
    expect(problem).toContain("12 件");
    expect(problem).toContain("id_9");
    expect(problem).not.toContain("id_10");
    expect(problem).toContain("ほか 2 件");
  });
});

describe("the journeys the pack's tests take (DREAMSCAPE_JOURNEYS)", () => {
  const journeys = [{ id: "milano" }, { id: "egypt" }, { id: "kyoto" }];

  it("takes the journeys it names, in their order, and every journey without it", () => {
    expect(onlyJourneys(journeys, "kyoto, milano")).toEqual([{ id: "milano" }, { id: "kyoto" }]);
    expect(onlyJourneys(journeys, "")).toEqual(journeys);
    expect(onlyJourneys(journeys, undefined)).toEqual(journeys);
    expect(onlyJourneys(journeys, "gone")).toEqual([]);
  });
});
