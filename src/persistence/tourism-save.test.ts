import { describe, expect, it } from "vitest";
import { landmarks, sceneGivenClueIds, tourismClues } from "../content";
import { createGame } from "../domain/game";
import { discoverClue } from "../domain/tourism";
import { landmarkSceneId, openLandmarkAt } from "../dev/scenario-builders";
import { loadGame, SAVE_KEY, saveGame, type StorageLike } from "./index";
import { readGuide } from "../../tests/fixtures/read-guide";

class MemoryStorage implements StorageLike {
  values = new Map<string, string>();
  getItem(key: string) { return this.values.get(key) ?? null; }
  setItem(key: string, value: string) { this.values.set(key, value); }
}

describe("tourism saves protect inconsistent input", () => {
  it.each([
    "unknown-clue",
    "duplicate-clue",
    "unopened-clue",
    "unknown-scene",
    "hash",
    "snapshot",
    "frame",
    "unknown-version",
  ])("retains raw %s data without deleting or overwriting it", (kind) => {
    const landmark = landmarks.find((item) => item.id === "duomo_milano")!;
    // The landmark's map scene, its guide and observation in it (docs/17 stages 3b, 3c-2).
    let state = openLandmarkAt(createGame(), landmark.id);
    expect(state.activeScene?.sceneId).toBe(landmarkSceneId(landmark.id));
    if (kind.includes("clue")) {
      state = readGuide(state);
      const clue = tourismClues.find((item) => item.landmarkId === landmark.id)!;
      state = discoverClue(state, clue.id, state.revision);
    }
    const corrupted = {
      ...structuredClone(state),
      schemaVersion: Number(state.schemaVersion),
    };
    const active = corrupted.activeScene!;
    if (kind === "unknown-clue") corrupted.discoveredClueIds = ["missing"];
    if (kind === "duplicate-clue")
      corrupted.discoveredClueIds.push(corrupted.discoveredClueIds[0]);
    // A clue of another observation, which no started scene opens and no scene gives.
    if (kind === "unopened-clue") corrupted.discoveredClueIds = [tourismClues.find((item) => item.landmarkId !== landmark.id &&
      !sceneGivenClueIds().has(item.id))!.id];
    if (kind === "unknown-scene") active.sceneId = "missing";
    if (kind === "hash") active.contentHash = "outdated";
    if (kind === "snapshot") active.storyState = "{}";
    if (kind === "frame") active.frame.text = "保存されていない台詞";
    if (kind === "unknown-version") corrupted.schemaVersion = 99;
    const raw = JSON.stringify(corrupted);
    const storage = new MemoryStorage();
    storage.setItem(SAVE_KEY, raw);
    storage.setItem("another-game", "keep");
    expect(loadGame(storage)).toMatchObject({ status: "invalid", raw });
    expect(saveGame(storage, state).ok).toBe(false);
    expect(storage.getItem(SAVE_KEY)).toBe(raw);
    expect(storage.getItem("another-game")).toBe("keep");
  });
});
