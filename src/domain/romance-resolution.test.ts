import { describe, expect, it } from "vitest";
import { playDate, startDate } from "../../tests/fixtures/date-scene";
import { createDebugState } from "../dev/debug-state";
import { loadGame, saveGame, SAVE_KEY, type StorageLike } from "../persistence";
import { createGame, validateGameState, type GameState } from "./game";
import { advanceScene, chooseScene } from "./scene";
import { sceneById, sceneTicketIndex } from "./scene-effects";

class Storage implements StorageLike {
  value: string | null = null;
  getItem(key: string) { return key === SAVE_KEY ? this.value : null; }
  setItem(key: string, value: string) { if (key === SAVE_KEY) this.value = value; }
}
function currentFreeTime(): GameState {
  // Debug's free time at the Duomo after Milan's clear (a map event opens its scene now, docs/17 stage 3c-2: no running scene to strip).
  return validateGameState(createDebugState({ scene: "free", id: "milano_duomo", progress: "completed", affection: 0, trust: 0, spark: 0, roll: "positive" }));
}
function choice(state: GameState): GameState {
  for (let n = 0; n < 100 && state.activeScene && !state.activeScene.frame.choices.length && !state.activeScene.frame.ended; n++)
    state = advanceScene(state, state.revision);
  return state;
}
/** Choose the open choice at `index` among those shown. */
const choose = (state: GameState, index: number, revision = state.revision) =>
  chooseScene(state, state.activeScene!.frame.choices[index].index, revision);

const CAFE = "mi_milano_cafe_01";
/** The cafe's reaction choices (`# profile:`): the date draws one ticket of four numbers for each as it starts (docs/17 stage 4a). */
const cafeProfiles = sceneById(CAFE)!.options.filter((option) => option.profile).length;

describe("persisted romance choice resolutions", () => {
  it("draws exactly at successful start and never redraws on save, reload, or duplicate selection", () => {
    let calls = 0;
    const roll = () => { calls++; return 0; };
    const unavailable = createGame();
    expect(startDate(unavailable, CAFE, roll)).toBe(unavailable);
    expect(calls).toBe(0);
    const initial = currentFreeTime();
    const begun = startDate(initial, CAFE, roll);
    expect(begun.activeScene?.sceneId).toBe(CAFE);
    expect(cafeProfiles).toBeGreaterThan(0);
    expect(calls).toBe(4 * cafeProfiles);
    expect(begun.activeScene?.tickets).toHaveLength(cafeProfiles);
    const ready = choice(begun);
    const storage = new Storage();
    expect(saveGame(storage, ready).ok).toBe(true);
    const restored = loadGame(storage);
    expect(restored.status).toBe("loaded");
    if (restored.status !== "loaded") throw new Error("load failed");
    const first = choose(ready, 0);
    const again = choose(restored.state, 0);
    expect(again).toEqual(first);
    expect(chooseScene(first, ready.activeScene!.frame.choices[0].index, ready.revision)).toBe(first);
    expect(calls).toBe(4 * cafeProfiles);
    expect(first.activeScene?.chosen).toHaveLength(1);
    expect(first.activeScene?.chosen[0].result).toBe("positive");
    expect(first.memories).toEqual(ready.memories); // This first-choice effect does not award a memory.
    const completed = playDate(validateGameState(JSON.parse(JSON.stringify(first))), CAFE);
    expect(completed.memories).toEqual(["mi_milano_memory_cafe_01"]);
    expect(calls).toBe(4 * cafeProfiles);
    expect(validateGameState(JSON.parse(JSON.stringify(first)))).toEqual(first);
  });

  it("uses pre-saved rolls for a different reaction and prevents a stale tab from overwriting it", () => {
    const begun = startDate(currentFreeTime(), CAFE, () => 9999);
    const ready = choice(begun);
    const negative = choose(ready, 0);
    expect(negative.activeScene?.chosen[0].result).toBe("negative");
    expect(negative.activeScene?.frame.text).not.toBe("");
    const storage = new Storage();
    expect(saveGame(storage, ready).ok).toBe(true);
    expect(saveGame(storage, negative, ready).ok).toBe(true);
    // The ticket the chosen option reads, altered in another tab's copy: it reacts otherwise, and cannot overwrite the save.
    const altered = structuredClone(ready);
    const optionId = negative.activeScene!.chosen[0].optionId;
    altered.activeScene!.tickets![sceneTicketIndex(sceneById(CAFE)!, optionId)].reaction = 0;
    const stale = choose(altered, 0);
    expect(stale.activeScene?.chosen[0].result).toBe("positive");
    expect(saveGame(storage, stale, ready).ok).toBe(false);
    expect(loadGame(storage)).toMatchObject({ status: "loaded", state: negative });
  });

  it("uses the first response's new relationship values for the second chance", () => {
    // The first choice's ticket reacts as given; every other ticket alike (a middle reaction, the lowest deltas).
    const source = (first: number) => {
      let n = 0;
      return () => (n++ === 0 ? first : n % 4 === 1 ? 5000 : 0);
    };
    const positive = choice(startDate(currentFreeTime(), CAFE, source(0)));
    const negative = choice(startDate(currentFreeTime(), CAFE, source(9999)));
    // The first choice reads the first ticket (the cafe's first # profile: option).
    expect(sceneTicketIndex(sceneById(CAFE)!, sceneById(CAFE)!.options[0].id)).toBe(0);
    const p1 = choose(positive, 0);
    const n1 = choose(negative, 0);
    expect(p1.activeScene!.chosen[0].result).toBe("positive");
    expect(n1.activeScene!.chosen[0].result).toBe("negative");
    expect(p1.activeScene!.frame.text).not.toBe(n1.activeScene!.frame.text);
    const p2 = choice(p1), n2 = choice(n1);
    const afterPositive = choose(p2, 0);
    const afterNegative = choose(n2, 0);
    expect(afterPositive.activeScene!.chosen[1].chance)
      .toBeGreaterThan(afterNegative.activeScene!.chosen[1].chance!);
  });

  it("does not draw for confession even when a caller supplies a source", () => {
    const initial = { ...currentFreeTime(), affection: 10, trust: 10, spark: 10 };
    const eligible = playDate(initial, CAFE);
    let calls = 0;
    const started = startDate(eligible, "mi_milano_confession_01", () => { calls++; return 0; });
    expect(started.activeScene?.sceneId).toBe("mi_milano_confession_01");
    expect(started.activeScene?.tickets).toBeUndefined();
    expect(calls).toBe(0);
  });
});
