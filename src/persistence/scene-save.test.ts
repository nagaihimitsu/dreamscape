import { describe, expect, it } from "vitest";
import { createDebugState, openDebugScene, type DebugSettings } from "../dev/debug-state";
import { advanceScene, chooseScene } from "../domain/scene";
import { setNames } from "../domain/game";
import { beginTravelEvent } from "../domain/travel-game";
import { landmarkSceneId, startMapScene } from "../dev/scenario-builders";
import { loadGame, saveGame, type StorageLike } from ".";

class MemoryStorage implements StorageLike {
  values = new Map<string, string>();
  getItem(key: string) { return this.values.get(key) ?? null; }
  setItem(key: string, value: string) { this.values.set(key, value); }
}
// An encounter Debug opens in its landmark's observation (the Galleria's wish; Nora and Tino come after their quiz scenes).
const initial: DebugSettings = {
  scene: "encounter", id: "mi_milano_galleria_fortune", progress: "completed",
  affection: 0, trust: 0, spark: 0, roll: "positive",
};

describe("encounter save protection", () => {
  it("persists the chosen reply and rejects a stale competing choice", () => {
    let state = createDebugState(initial);
    for (let count = 0; !state.activeScene!.frame.choices.length && count < 100; count++)
      state = advanceScene(state, state.revision);
    expect(state.activeScene!.frame.choices.length).toBeGreaterThan(1);
    const storage = new MemoryStorage();
    expect(saveGame(storage, state).ok).toBe(true);
    const first = chooseScene(state, 0, state.revision);
    const other = chooseScene(state, 1, state.revision);
    expect(saveGame(storage, first, state).ok).toBe(true);
    expect(saveGame(storage, other, state).ok).toBe(false);
    const loaded = loadGame(storage);
    expect(loaded.status).toBe("loaded");
    if (loaded.status === "loaded") expect(loaded.state.activeScene).toEqual(first.activeScene);
  });

  it("blocks other activity while an encounter is active", () => {
    const state = createDebugState(initial);
    expect(startMapScene(state, landmarkSceneId("milano_galleria_vittorio_emanuele_ii")!)).toBe(state);
    expect(beginTravelEvent(state, "mi_milano_cafe_01", "walk", state.revision, () => 0)).toBe(state);
    expect(setNames(state, "name", "name")).toBe(state);
  });
});

describe("Debug's 場面の確認 of a scene the cleared city has played (openDebugScene)", () => {
  it("opens it from the city's start with its stories played, and shows those settings", () => {
    // The castle's pick talk comes after its landmark's quiz scene, which Debug's cleared city plays (docs/17 stage 2c-2).
    const chosen: DebugSettings = { ...initial, id: "mi_milano_castello_pick" };
    expect(() => createDebugState(chosen)).toThrow();
    const opened = openDebugScene(chosen);
    expect(opened.state.activeScene?.sceneId).toBe("mi_milano_castello_pick");
    expect(opened.settings).toMatchObject({ id: "mi_milano_castello_pick", progress: "initial" });
    const storage = new MemoryStorage();
    expect(saveGame(storage, opened.state).ok).toBe(true);
  });

  it("opens a scene that starts as chosen with the chosen settings", () => {
    const opened = openDebugScene(initial);
    expect(opened.settings).toBe(initial);
    expect(opened.state.activeScene?.sceneId).toBe("mi_milano_galleria_fortune");
  });
});
