import { describe, expect, it } from "vitest";
import { parseDebugQuery } from "./debug-query";
import { createDebugState, debugSceneRoute, resolveDebugLaunch } from "./debug-state";

// Debug starts a scene by its ID (2026-12-13, the owner's decision 「場面のidで始める作りに変える」): `?debug&scene=<場面のID>`.

const launch = (search: string) => {
  const parsed = parseDebugQuery(search);
  if (parsed.kind !== "launch") throw new Error(parsed.kind === "error" ? parsed.message : "panel");
  return resolveDebugLaunch(parsed.query);
};

describe("Debug's scene by its ID", () => {
  it("opens a map scene by its ID, in the city the scene runs in", () => {
    const opened = launch("?debug&scene=mi_milano_brera_date_01");
    if (opened.kind !== "scene") throw new Error(opened.kind);
    expect(opened.settings).toMatchObject({ cityId: "milano", scene: "mi_milano_brera_date_01", progress: "completed" });
    expect(createDebugState(opened.settings).activeScene?.sceneId).toBe("mi_milano_brera_date_01");
  });

  it("opens an arrival scene of a city reached from the city before it", () => {
    expect(debugSceneRoute("gt_agra_arrival", "agra").via).toBe("arrive");
    const opened = launch("?debug&scene=gt_agra_arrival");
    if (opened.kind !== "scene") throw new Error(opened.kind);
    expect(createDebugState(opened.settings).activeScene?.sceneId).toBe("gt_agra_arrival");
  });

  it("refuses the old kinds and a scene with a free-time place", () => {
    expect(() => launch("?debug&scene=date")).toThrow();
    expect(parseDebugQuery("?debug&scene=mi_milano_brera_date_01&place=milano_duomo").kind).toBe("error");
    expect(parseDebugQuery("?debug&city=milano&target=milano_duomo").kind).toBe("error");
  });

  it("opens free time at a place with no scene", () => {
    const opened = launch("?debug&city=milano&place=milano_duomo");
    if (opened.kind !== "scene") throw new Error(opened.kind);
    const state = createDebugState(opened.settings);
    expect(state.activeScene).toBeNull();
    expect(state.travel.currentPlaceId).toBe("milano_duomo");
  });
});
