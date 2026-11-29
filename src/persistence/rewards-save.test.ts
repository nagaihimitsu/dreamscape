import { describe, expect, it } from "vitest";
import { playBattleToResult } from "../dev/scenario-builders";
import { createGame, type GameState } from "../domain/game";
import { startEpisode } from "../domain/chapter";
import { startTourismBattle } from "../domain/tourism";
import { loadGame, saveGame, SAVE_KEY, type StorageLike } from "./index";

class MemoryStorage implements StorageLike {
  values = new Map<string, string>();
  getItem(key: string) { return this.values.get(key) ?? null; }
  setItem(key: string, value: string) { this.values.set(key, value); }
}

function currentResult(): GameState {
  let state = startEpisode(createGame());
  state = playBattleToResult(startTourismBattle(state, state.revision));
  expect(state.activeBattle?.phase).toBe("result");
  return state;
}

describe("journey saves protect inconsistent input", () => {
  it.each(["city", "episode", "version"])(
    "preserves raw %s data without overwriting it", (kind) => {
      const state = currentResult();
      const corrupted = { ...structuredClone(state), schemaVersion: Number(state.schemaVersion) };
      if (kind === "city") corrupted.completedCityIds = ["milano"];
      if (kind === "episode") corrupted.completedEpisodeIds = [];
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
