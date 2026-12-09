import { afterEach, beforeEach, describe, expect, it } from "vitest";
import { effects, scenes } from "../content";
import { loadGame, saveGame, type StorageLike } from "../persistence";
import { clearCity, openLandmarkVisitAt, playMomentUntil, withEpilogueRead } from "../dev/scenario-builders";
import { readGuide } from "../../tests/fixtures/read-guide";
import { departToNextCity, getNextCity } from "./city-travel";
import { getEpisodeAvailability, startEpisode } from "./chapter";
import { advanceScene, chooseScene, sceneCanFinish, finishScene, proceedFromObservation } from "./scene";
import { meetScene } from "../../tests/fixtures/scene-moment";
import { addTestCityScene } from "../../tests/fixtures/test-city-scene";
import { createGame, getDateAvailability, startDate, validateGameState, type GameState } from "./game";
import { isSceneOpen } from "./game-state-schema";
import { installTestCity } from "../dev/test-cities";
import { encounters } from "../content/encounters";
import { itemUsableIn } from "./item-cities";
import { choiceDisplay } from "./scene-effects";
import { beginTravelEvent, waitForTravel } from "./travel-game";

class MemoryStorage implements StorageLike {
  private readonly values = new Map<string, string>();
  getItem(key: string) { return this.values.get(key) ?? null; }
  setItem(key: string, value: string) { this.values.set(key, value); }
}

/** Play the open moment through (real Ink, quiz and reasoning logic, the saved travel reservation included), back to free time. */
const finishMoment = (initial: GameState): GameState => playMomentUntil(initial, (current) => !isSceneOpen(current));

/**
 * Milan cleared and its epilogue read: a city is left only after its epilogue. Its visits are played as the map plays them (docs/17
 * stage 2), so the scenes after them run with their first choices: Nora's blue pick is received at the Duomo (duomo_string) and
 * given to Tino at the Darsena before the finale (milano_darsena_tino, 「はい、これはきみの。」).
 */
const finishMilan = () => withEpilogueRead(clearCity(createGame()));

/** Milan cleared with the pick kept: Tino's other choice (「もう少し持っておくね。」), which gives nothing away. */
function finishMilanKeepingPick(): GameState {
  const reached = finishMilan();
  expect(reached.itemUses).toEqual({ blue_pick: { sceneId: "milano_darsena_tino", optionId: "give" } });
  expect(reached.doneSceneIds).toContain("duomo_string");
  return validateGameState({ ...reached, inventory: { ...reached.inventory, blue_pick: "held" }, itemUses: {} });
}

describe("two registered cities through the real game runtime", () => {
  let cleanup: () => void;
  // Milan's IDs below (dates, encounters, items) are part of the test. The test city's encounter gives its own item.
  beforeEach(() => {
    const city = installTestCity({ templateCityId: "milano" });
    const encounter = addTestCityScene({ gives: "test_item" });
    cleanup = () => { encounter(); city(); };
  });
  afterEach(() => cleanup());

  it("keeps an item carried through the journey held in the next city, where it may be held, given and used (the item design §2)", () => {
    const pick = encounters.items.find((item) => item.id === "blue_pick")!;
    pick.carry = "journey";
    try {
      const before = finishMilanKeepingPick();
      const after = departToNextCity(before, before.revision);
      expect(after.currentCityId).toBe("test_city");
      expect(after.inventory.blue_pick).toBe("held");
      expect(validateGameState(JSON.parse(JSON.stringify(after)))).toEqual(after);
      expect(itemUsableIn(after, "blue_pick", "test_city")).toBe(true);
      // A choice that gives it away shows in the later city (it would be hidden if the item could not be given there).
      expect(choiceDisplay(after, { id: "give_pick", knot: "test", give: { item: "blue_pick", to: "heroine" } })).toEqual({ show: "open" });
      // Never left behind; and an item not carried is not held in another city.
      expect(() => validateGameState({ ...after, inventory: { ...after.inventory, blue_pick: "left_behind" } })).toThrow("場面の保存状態が一致しません。");
      delete pick.carry;
      expect(itemUsableIn(after, "blue_pick", "test_city")).toBe(false);
      expect(() => validateGameState(after)).toThrow("場面の保存状態が一致しません。");
    } finally { delete pick.carry; }
  });

  it("departs once, preserves histories and saves, then plays the second city's actual scenes", () => {
    const newGame = createGame();
    expect(newGame.currentCityId).toBe("milano");
    expect(getNextCity(newGame)).toBeUndefined();
    const reached = finishMilanKeepingPick();
    const memory = effects.find((effect) => effect.memoryId)?.memoryId ?? scenes.flatMap((scene) => scene.options.flatMap((option) => option.memory ?? []))[0];
    if (!memory) throw new Error("No existing memory fixture");
    const before = validateGameState({ ...reached, memories: [memory] });
    expect(getNextCity(before)?.city.id).toBe("test_city");
    const activeMilanDate = startDate(before, "milano_cafe_01", () => 0);
    expect(activeMilanDate.activeDate).not.toBeNull();
    expect(departToNextCity(activeMilanDate, activeMilanDate.revision)).toBe(activeMilanDate);
    const activeMilanVisit = openLandmarkVisitAt(before, "duomo_milano");
    expect(activeMilanVisit.occasion).not.toBeNull();
    expect(departToNextCity(activeMilanVisit, activeMilanVisit.revision)).toBe(activeMilanVisit);
    // (A scene Milan's play-through left: the Galleria's wish, met while observing, any number of times.)
    const activeMilanScene = meetScene(before, "galleria_fortune");
    expect(activeMilanScene.activeScene).not.toBeNull();
    expect(departToNextCity(activeMilanScene, activeMilanScene.revision)).toBe(activeMilanScene);

    const storage = new MemoryStorage();
    expect(saveGame(storage, before).ok).toBe(true);
    expect(loadGame(storage)).toEqual({ status: "loaded", state: before });
    const after = departToNextCity(before, before.revision);
    expect(after).not.toBe(before);
    expect(after.currentCityId).toBe("test_city");
    expect(after.travel).toMatchObject({ currentPlaceId: "test_hotel", hotelPlaceId: "test_hotel", day: 1, minute: 540, activeEvent: null });
    expect(after.inventory.blue_pick).toBe("left_behind");
    expect(after.doneSceneIds).toContain("duomo_string");
    expect(after.seenSceneIds).toEqual(before.seenSceneIds);
    for (const field of ["playerName", "heroineName", "travelBudget", "affection", "trust", "spark", "romanceStage", "confessionStatus", "memories", "completedEpisodeIds", "completedCityIds", "playedDateIds", "tour", "completedTourIds"] as const)
      expect(after[field], field).toEqual(before[field]);
    expect(departToNextCity(after, before.revision)).toBe(after);
    expect(getNextCity(after)).toBeUndefined();
    const concurrentStorage = new MemoryStorage();
    expect(saveGame(concurrentStorage, before).ok).toBe(true);
    const anotherTab = waitForTravel(before, 30, before.revision);
    expect(anotherTab).not.toBe(before);
    expect(saveGame(concurrentStorage, anotherTab, before).ok).toBe(true);
    expect(saveGame(concurrentStorage, after, before).ok).toBe(false);
    expect(loadGame(concurrentStorage)).toEqual({ status: "loaded", state: anotherTab });
    expect(saveGame(storage, after, before).ok).toBe(true);
    const loaded = loadGame(storage);
    expect(loaded).toEqual({ status: "loaded", state: after });

    expect(getEpisodeAvailability(after, "milano_duomo_episode").available).toBe(false);
    expect(getDateAvailability(after, "milano_cafe_01").available).toBe(false);
    expect(startEpisode(after, "milano_duomo_episode")).toBe(after);
    expect(startDate(after, "milano_cafe_01", () => 0)).toBe(after);
    expect(getEpisodeAvailability(after, "test_finale").available).toBe(false);
    const date = beginTravelEvent(after, "test_date", "walk", after.revision, () => 0);
    expect(date.activeDate?.dateId).toBe("test_date");
    const dateStorage = new MemoryStorage();
    expect(saveGame(dateStorage, date).ok).toBe(true);
    expect(loadGame(dateStorage)).toEqual({ status: "loaded", state: date });
    expect(departToNextCity(date, date.revision)).toBe(date);

    let cityState = beginTravelEvent(after, "test_episode", "walk", after.revision);
    // The landmark's scene (its guide, observation and quiz; docs/17 stage 3b).
    expect(cityState.occasion?.landmarkId).toBe("test_landmark");
    expect(cityState.activeScene?.sceneId).toBe("test_battle");
    expect(cityState.travel.currentPlaceId).toBe("test_place");
    expect(saveGame(storage, cityState, after).ok).toBe(true);
    expect(loadGame(storage)).toEqual({ status: "loaded", state: cityState });
    expect(departToNextCity(cityState, cityState.revision)).toBe(cityState);
    cityState = readGuide(cityState);
    expect(cityState.activeScene?.call).toBe("observe");
    cityState = proceedFromObservation(cityState, cityState.revision);
    expect(cityState.activeScene?.sceneId).toBe("test_encounter");
    expect(departToNextCity(cityState, cityState.revision)).toBe(cityState);
    const encounterStorage = new MemoryStorage();
    expect(saveGame(encounterStorage, cityState).ok).toBe(true);
    expect(loadGame(encounterStorage)).toEqual({ status: "loaded", state: cityState });
    for (let count = 0; cityState.activeScene?.sceneId === "test_encounter"; count++) {
      expect(count).toBeLessThan(60);
      const active = cityState.activeScene;
      if (active.frame.choices.length) cityState = chooseScene(cityState, active.frame.choices[0].index, cityState.revision);
      else if (sceneCanFinish(cityState)) cityState = finishScene(cityState, cityState.revision);
      else cityState = advanceScene(cityState, cityState.revision);
    }
    expect(cityState.doneSceneIds).toContain("test_encounter");
    expect(cityState.inventory.test_item).toBe("held");
    expect(cityState.inventory.blue_pick).toBe("left_behind");
    // Back at the scene's observation.
    expect(cityState.activeScene).toMatchObject({ sceneId: "test_battle", call: "observe" });
    expect(validateGameState(cityState)).toEqual(cityState);
    cityState = finishMoment(cityState);
    expect(cityState.completedEpisodeIds).toContain("test_episode");
    // The copied finale has no `when:` (its template's names Milan's IDs): it waits for the city's episode only, not for the
    // specials (docs/17 stage 2c-2: a finale without `when:` does not wait for them).
    expect(getEpisodeAvailability(cityState, "test_finale").available).toBe(true);
    // Both specials (the reasoning quizzes B and C, copied from Milan), each its landmark's quiz scene from its map event.
    for (const sceneId of ["test_special_b", "test_special_c"]) {
      cityState = beginTravelEvent(cityState, sceneId, "walk", cityState.revision);
      expect(cityState.occasion?.landmarkId).toBe(`${sceneId}_landmark`);
      expect(cityState.activeScene?.sceneId).toBe(sceneId);
      cityState = finishMoment(cityState);
      expect(cityState.doneSceneIds).toContain(sceneId);
    }
    cityState = beginTravelEvent(cityState, "test_finale", "walk", cityState.revision);
    expect(cityState.activeScene?.sceneId).toBe("test_final_battle");
    cityState = finishMoment(cityState);
    expect(cityState.completedCityIds).toEqual(["milano", "test_city"]);
    expect(cityState.inventory.blue_pick).toBe("left_behind");
    expect(validateGameState(cityState)).toEqual(cityState);
  }, 120_000);

  it("keeps the record of an item given away in Milan through the departure, and the next city's save still checks it", () => {
    // The pick received at the Duomo and given to Tino at the Darsena, as Milan is played through (game functions; docs/07: use
    // records stay after leaving the city).
    const milan = finishMilan();
    expect(milan.inventory.blue_pick).toBe("gifted");
    expect(milan.itemUses).toEqual({ blue_pick: { sceneId: "milano_darsena_tino", optionId: "give" } });
    expect(milan.doneSceneIds).toEqual(expect.arrayContaining(["duomo_string", "milano_darsena_tino"]));
    expect(getNextCity(milan)?.city.id).toBe("test_city");
    const after = departToNextCity(milan, milan.revision);
    expect(after.currentCityId).toBe("test_city");
    expect(after.itemUses).toEqual(milan.itemUses);
    // A given item is history, not an unused one: it is not left behind.
    expect(after.inventory).toEqual({ blue_pick: "gifted" });
    expect(after.seenSceneIds).toEqual(milan.seenSceneIds);
    expect(after.doneSceneIds).toEqual(milan.doneSceneIds);
    const storage = new MemoryStorage();
    expect(saveGame(storage, after)).toEqual({ ok: true });
    expect(loadGame(storage)).toEqual({ status: "loaded", state: after });
    // The departed city's records are still checked in the next city: Tino's 「もう少し持っておくね。」 gives nothing away.
    expect(() => validateGameState({ ...after, itemUses: {} })).toThrow("品物を渡した・使った記録が一致しません。");
    expect(() => validateGameState({ ...after, itemUses: { blue_pick: { sceneId: "milano_darsena_tino", optionId: "keep" } } }))
      .toThrow("品物を渡した・使った記録が一致しません。");
  });
});
