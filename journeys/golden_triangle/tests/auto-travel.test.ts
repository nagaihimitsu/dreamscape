import { afterEach, beforeEach, describe, expect, it } from "vitest";
import { effects, getCityContent, scenes } from "../../../src/content";
import { loadGame, saveGame, type StorageLike } from "../../../src/persistence";
import { journeyStorage } from "../../../src/persistence/journey-storage";
import { clearCity, wrongAnswer } from "../../../src/dev/scenario-builders";
import { advanceCompletedJourneyCity } from "../../../src/domain/city-travel";
import { createGame, validateGameState, type GameState } from "../../../src/domain/game";
import { applyPlayerAction } from "../../../src/domain/player-action";
import { installTestGoldenTriangle } from "./test-journey";
import { addTestCityScene } from "../../../tests/fixtures/test-city-scene";

class MemoryStorage implements StorageLike {
  private readonly values = new Map<string, string>();
  getItem(key: string) { return this.values.get(key) ?? null; }
  setItem(key: string, value: string) { this.values.set(key, value); }
  removeItem(key: string) { this.values.delete(key); }
}

function fixtureStart(cityId: "test_delhi" | "test_jaipur"): GameState {
  const base = createGame();
  const hotel = getCityContent(cityId).travelSettings.hotelPlaceId;
  return validateGameState({ ...base, currentCityId: cityId, travelBudget: 123,
    travel: { ...base.travel, currentPlaceId: hotel, hotelPlaceId: hotel } });
}

// The automatic move after the epilogue (cityTransition after_epilogue; the Uzbekistan journey's), on the Golden Triangle's
// three-city chain copied with it (the Golden Triangle itself is left by choice since 2026-11-29).
describe("automatic city transition after the epilogue on the three-city chain, with development-only content", () => {
  let cleanup: () => void;
  beforeEach(() => { cleanup = installTestGoldenTriangle({ cityTransition: "after_epilogue" }); });
  afterEach(() => cleanup());

  it("reads the epilogue before changing maps, preserving the journey and saving only once", () => {
    // A done scene of Delhi that gave an item, left behind at the departure (the test cities have no scene of their own).
    const removeScene = addTestCityScene({ id: "test_delhi_encounter", cityId: "test_delhi", gives: "test_delhi_item" });
    const removeJourney = cleanup;
    cleanup = () => { removeScene(); removeJourney(); };
    let test_delhi = clearCity(fixtureStart("test_delhi"));
    const memory = effects.find((effect) => effect.memoryId)?.memoryId ?? scenes.flatMap((scene) => scene.options.flatMap((option) => option.memory ?? []))[0];
    if (!memory) throw new Error("Expected a memory fixture");
    test_delhi = validateGameState({ ...test_delhi, playerName: "主人公", heroineName: "ヒロイン", affection: 3, trust: 2, spark: 1,
      memories: [memory], doneSceneIds: [...test_delhi.doneSceneIds, "test_delhi_encounter"],
      seenSceneIds: [...test_delhi.seenSceneIds, "test_delhi_encounter"], inventory: { test_delhi_item: "held" },
      travel: { ...test_delhi.travel, day: 4, calendar: { journeyDay: 4, cityStartJourneyDay: 1, startWeekday: 0 } } });
    // The epilogue is an ordinary scene now: the city is cleared when it has been read (clearCity), so the move is the next action.
    expect(test_delhi.completedCityIds).toContain("test_delhi");
    expect(test_delhi.activeScene).toBeNull();
    const started = test_delhi;
    const storage = journeyStorage(new MemoryStorage(), "test_golden_triangle");
    expect(saveGame(storage, started).ok).toBe(true);
    expect(loadGame(storage)).toEqual({ status: "loaded", state: started });

    const epilogue = started;
    // The app's single save operation (applyPlayerAction, as GameApp's commit): the automatic departure is one resulting snapshot.
    const lastStep = epilogue;
    const test_agra = applyPlayerAction(epilogue, (state) => advanceCompletedJourneyCity(state, state.revision));
    expect(test_agra.currentCityId).toBe("test_agra");
    expect(test_agra.completedCityIds).toContain("test_delhi");
    expect(test_agra.travel).toMatchObject({ hotelPlaceId: "test_agra_hotel", currentPlaceId: "test_agra_hotel", day: 1, minute: 540 });
    // The next city starts the next morning (2026-11-13 user decision): Delhi's journey day 4, then Agra's day 1 on day 5.
    expect(test_agra.travel.calendar).toEqual({ journeyDay: 5, cityStartJourneyDay: 5, startWeekday: 0 });
    expect(test_agra.inventory.test_delhi_item).toBe("left_behind");
    // The departure keeps the journey as the epilogue left it.
    for (const field of ["playerName", "heroineName", "travelBudget", "affection", "trust", "spark", "romanceStage", "confessionStatus", "memories", "completedEpisodeIds", "completedCityIds", "battleRecords", "playedDateIds", "doneSceneIds", "seenSceneIds", "itemUses"] as const)
      expect(test_agra[field], field).toEqual(epilogue[field]);
    expect(validateGameState(test_agra)).toEqual(test_agra);
    expect(advanceCompletedJourneyCity(test_agra, lastStep.revision)).toBe(test_agra);
    expect(advanceCompletedJourneyCity(test_agra, test_agra.revision)).toBe(test_agra);
    expect(saveGame(storage, test_agra, started).ok).toBe(true);
    expect(loadGame(storage)).toEqual({ status: "loaded", state: test_agra });

    const test_agraComplete = clearCity(test_agra);
    expect(test_agraComplete.completedCityIds).toContain("test_agra");
    const test_agraLastStep = test_agraComplete;
    const test_jaipur = advanceCompletedJourneyCity(test_agraLastStep, test_agraLastStep.revision);
    expect(test_jaipur.currentCityId).toBe("test_jaipur");
    expect(test_jaipur.completedCityIds).toEqual(["test_delhi", "test_agra"]);
        expect(test_jaipur.travel).toMatchObject({ hotelPlaceId: "test_jaipur_hotel", currentPlaceId: "test_jaipur_hotel", day: 1, minute: 540 });
    expect(test_jaipur.travelBudget).toBe(test_agra.travelBudget);
    expect(test_jaipur.inventory.test_delhi_item).toBe("left_behind");
    expect(saveGame(storage, test_jaipur, test_agra).ok).toBe(true);
    expect(loadGame(storage)).toEqual({ status: "loaded", state: test_jaipur });
  }, 120_000);

  it("does not switch to an unfinished next city or leave the final city once its epilogue is read", () => {
    const test_delhi = clearCity(fixtureStart("test_delhi"));
    getCityContent("test_agra").city.productionStatus = "prototype";
    expect(advanceCompletedJourneyCity(test_delhi, test_delhi.revision)).toBe(test_delhi);
    const test_jaipur = clearCity(fixtureStart("test_jaipur"));
    expect(advanceCompletedJourneyCity(test_jaipur, test_jaipur.revision - 1)).toBe(test_jaipur);
    for (const completed of [test_delhi, test_jaipur]) {
      const state = advanceCompletedJourneyCity(completed, completed.revision);
      expect(state.currentCityId).toBe(completed.currentCityId);
      expect(state.completedCityIds).toContain(completed.currentCityId);
      const storage = journeyStorage(new MemoryStorage(), "test_golden_triangle");
      expect(saveGame(storage, state).ok).toBe(true);
      expect(loadGame(storage)).toEqual({ status: "loaded", state });
      expect(validateGameState(state)).toEqual(state);
    }
  }, 120_000);

  it("does not change Milan's completed-city behavior", () => {
    const milan = clearCity(createGame());
    expect(milan.currentCityId).toBe("milano");
    expect(advanceCompletedJourneyCity(milan, milan.revision)).toBe(milan);
  }, 120_000);

  it("still clears the city after a zero-score finale", () => {
    const completed = clearCity(fixtureStart("test_jaipur"), { answer: wrongAnswer });
    expect(completed.battleRecords.find((record) => record.battleId === "test_jaipur_final_battle")?.bestScore).toBe(0);
    expect(completed.completedCityIds).toContain("test_jaipur");
    expect(completed.activeScene).toBeNull();
  }, 120_000);
});
