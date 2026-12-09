import { describe, expect, it } from "vitest";
import { landmarks } from "../content";
import { finishMapScene, landmarkSceneId } from "../dev/scenario-builders";
import { createGame, type GameState } from "../domain/game";
import { loadGame, saveGame, SAVE_KEY, type StorageLike } from "./index";

class MemoryStorage implements StorageLike {
  values = new Map<string, string>();
  getItem(key: string) { return this.values.get(key) ?? null; }
  setItem(key: string, value: string) { this.values.set(key, value); }
}

/** The city's first landmark's scene played through. */
function currentResult(): GameState {
  const start = createGame();
  const sceneId = landmarks.flatMap((landmark) => (landmark.cityId === start.currentCityId ? landmarkSceneId(landmark.id) ?? [] : []))[0]!;
  const state = finishMapScene(start, sceneId);
  expect(state.doneSceneIds.length).toBeGreaterThan(0);
  return state;
}

describe("journey saves protect inconsistent input", () => {
  it.each(["city", "scene", "version"])(
    "preserves raw %s data without overwriting it", (kind) => {
      const state = currentResult();
      const corrupted = { ...structuredClone(state), schemaVersion: Number(state.schemaVersion) };
      if (kind === "city") corrupted.completedCityIds = ["milano"];
      if (kind === "scene") corrupted.seenSceneIds = [];
      if (kind === "version") corrupted.schemaVersion = 999;
      const raw = JSON.stringify(corrupted);
      const storage = new MemoryStorage();
      storage.setItem(SAVE_KEY, raw);
      storage.setItem("another-game", "keep");
      expect(loadGame(storage)).toMatchObject({ status: "invalid", raw });
      expect(saveGame(storage, createGame()).ok).toBe(false);
      expect(storage.getItem(SAVE_KEY)).toBe(raw);
      expect(storage.getItem("another-game")).toBe("keep");
    },
  );
});
