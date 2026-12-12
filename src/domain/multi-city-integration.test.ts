import { afterEach, beforeEach, describe, expect, it } from "vitest";
import { scenes } from "../content";
import { loadGame, saveGame, type StorageLike } from "../persistence";
import { clearCity, openLandmarkAt, playMomentUntil, withEpilogueRead } from "../dev/scenario-builders";
import { readGuide } from "../../tests/fixtures/read-guide";
import { departToNextCity, getNextCity } from "./city-travel";
import { advanceScene, chooseScene, sceneCanFinish, finishScene, proceedFromObservation } from "./scene";
import { meetScene } from "../../tests/fixtures/scene-moment";
import { addTestCityScene } from "../../tests/fixtures/test-city-scene";
import { startDate } from "../../tests/fixtures/date-scene";
import { createGame, validateGameState, type GameState } from "./game";
import { isSceneOpen } from "./game-state-schema";
import { installTestCity } from "../dev/test-cities";
import { encounters } from "../content/encounters";
import { itemUsableIn } from "./item-cities";
import { choiceDisplay } from "./scene-effects";
import { beginTravelEvent, getTravelEventAvailability, isTravelEventUnlocked, waitForTravel } from "./travel-game";

class MemoryStorage implements StorageLike {
  private readonly values = new Map<string, string>();
  getItem(key: string) { return this.values.get(key) ?? null; }
  setItem(key: string, value: string) { this.values.set(key, value); }
}

/** Play the open moment through (real Ink, quiz and reasoning logic, the saved travel reservation included), back to free time. */
const finishMoment = (initial: GameState): GameState => playMomentUntil(initial, (current) => !isSceneOpen(current));

/**
 * Milan cleared and its epilogue read: a city is left only after its epilogue. Its map scenes are played in the map's order (docs/17
 * stage 3c-2), so the scenes around them run with their first choices: Nora's blue pick is received at the Duomo (mi_milano_duomo_string) and
 * given to Tino at the Castello (mi_milano_castello_pick, 「このピック、手に合いそう？」); the Galleria's ticket is used at Rina's press
 * (mi_milano_galleria_print).
 */
const finishMilan = () => withEpilogueRead(clearCity(createGame()));

/** The use records of Milan played through (finishMilan). */
const milanUses = {
  mi_milano_blue_pick: { sceneId: "mi_milano_castello_pick", optionId: "give" },
  mi_milano_galleria_ticket: { sceneId: "mi_milano_galleria_print", optionId: "bull" },
};

/** Milan cleared with the pick kept: Tino's other choice (「今は自分で持っておくよ。」), which gives nothing away. */
function finishMilanKeepingPick(): GameState {
  const reached = finishMilan();
  expect(reached.itemUses).toEqual(milanUses);
  expect(reached.doneSceneIds).toContain("mi_milano_duomo_string");
  const { mi_milano_blue_pick: _given, ...otherUses } = reached.itemUses;
  return validateGameState({ ...reached, inventory: { ...reached.inventory, mi_milano_blue_pick: "held" }, itemUses: otherUses });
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
    const pick = encounters.items.find((item) => item.id === "mi_milano_blue_pick")!;
    pick.carry = "journey";
    try {
      const before = finishMilanKeepingPick();
      const after = departToNextCity(before, before.revision);
      expect(after.currentCityId).toBe("test_city");
      expect(after.inventory.mi_milano_blue_pick).toBe("held");
      expect(validateGameState(JSON.parse(JSON.stringify(after)))).toEqual(after);
      expect(itemUsableIn(after, "mi_milano_blue_pick", "test_city")).toBe(true);
      // A choice that gives it away shows in the later city (it would be hidden if the item could not be given there).
      expect(choiceDisplay(after, { id: "give_pick", knot: "test", give: { item: "mi_milano_blue_pick", to: "heroine" } })).toEqual({ show: "open" });
      // Never left behind; and an item not carried is not held in another city.
      expect(() => validateGameState({ ...after, inventory: { ...after.inventory, mi_milano_blue_pick: "left_behind" } })).toThrow("場面の保存状態が一致しません。");
      delete pick.carry;
      expect(itemUsableIn(after, "mi_milano_blue_pick", "test_city")).toBe(false);
      expect(() => validateGameState(after)).toThrow("場面の保存状態が一致しません。");
    } finally { delete pick.carry; }
  });

  it("departs once, preserves histories and saves, then plays the second city's actual scenes", () => {
    const newGame = createGame();
    expect(newGame.currentCityId).toBe("milano");
    expect(getNextCity(newGame)).toBeUndefined();
    const reached = finishMilanKeepingPick();
    const memory = scenes.flatMap((scene) => scene.options.flatMap((option) => option.memory ?? []))[0];
    if (!memory) throw new Error("No existing memory fixture");
    const before = validateGameState({ ...reached, memories: [memory] });
    expect(getNextCity(before)?.city.id).toBe("test_city");
    const activeMilanDate = startDate(before, "mi_milano_cafe_01", () => 0);
    expect(activeMilanDate.activeScene?.sceneId).toBe("mi_milano_cafe_01");
    expect(departToNextCity(activeMilanDate, activeMilanDate.revision)).toBe(activeMilanDate);
    const activeMilanVisit = openLandmarkAt(before, "milano_duomo");
    expect(activeMilanVisit.occasion).not.toBeNull();
    expect(departToNextCity(activeMilanVisit, activeMilanVisit.revision)).toBe(activeMilanVisit);
    // (A scene Milan's play-through left: the Galleria's wish, met while observing, any number of times.)
    const activeMilanScene = meetScene(before, "mi_milano_galleria_fortune");
    expect(activeMilanScene.activeScene).not.toBeNull();
    expect(departToNextCity(activeMilanScene, activeMilanScene.revision)).toBe(activeMilanScene);

    const storage = new MemoryStorage();
    expect(saveGame(storage, before).ok).toBe(true);
    expect(loadGame(storage)).toEqual({ status: "loaded", state: before });
    const after = departToNextCity(before, before.revision);
    expect(after).not.toBe(before);
    expect(after.currentCityId).toBe("test_city");
    expect(after.travel).toMatchObject({ currentPlaceId: "test_hotel", hotelPlaceId: "test_hotel", day: 1, minute: 540, activeEvent: null });
    expect(after.inventory.mi_milano_blue_pick).toBe("left_behind");
    expect(after.doneSceneIds).toContain("mi_milano_duomo_string");
    expect(after.seenSceneIds).toEqual(before.seenSceneIds);
    for (const field of ["playerName", "heroineName", "travelBudget", "affection", "trust", "spark", "romanceStage", "confessionStatus", "memories", "counts", "completedCityIds", "tour", "completedTourIds"] as const)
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

    expect(isTravelEventUnlocked(after, "mi_milano_duomo_01")).toBe(false);
    // Milan's date (a scene its map starts; docs/17 stage 4b) is not on the test city's map.
    expect(getTravelEventAvailability(after, "mi_milano_cafe_01", "walk").available).toBe(false);
    expect(beginTravelEvent(after, "mi_milano_duomo_01", "walk", after.revision)).toBe(after);
    expect(beginTravelEvent(after, "mi_milano_cafe_01", "walk", after.revision, () => 0)).toBe(after);
    expect(isTravelEventUnlocked(after, "test_final_battle")).toBe(false);
    const date = beginTravelEvent(after, "test_date", "walk", after.revision, () => 0);
    expect(date.activeScene?.sceneId).toBe("test_date");
    const dateStorage = new MemoryStorage();
    expect(saveGame(dateStorage, date).ok).toBe(true);
    expect(loadGame(dateStorage)).toEqual({ status: "loaded", state: date });
    expect(departToNextCity(date, date.revision)).toBe(date);

    let cityState = beginTravelEvent(after, "test_battle", "walk", after.revision);
    // The landmark's scene (its guide, observation and quiz; docs/17 stage 3b).
    expect(cityState.occasion).toMatchObject({ kind: "scene", sceneId: "test_battle" });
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
    expect(cityState.inventory.mi_milano_blue_pick).toBe("left_behind");
    // Back at the scene's observation.
    expect(cityState.activeScene).toMatchObject({ sceneId: "test_battle", call: "observe" });
    expect(validateGameState(cityState)).toEqual(cityState);
    cityState = finishMoment(cityState);
    expect(cityState.doneSceneIds).toContain("test_battle");
    // The copied last map scene's `# when:` is the landmark's scene done (its template's names Milan's IDs): it does not wait for
    // the specials.
    expect(isTravelEventUnlocked(cityState, "test_final_battle")).toBe(true);
    // Both specials (the reasoning quizzes B and C, copied from Milan), each its landmark's quiz scene from its map event.
    for (const sceneId of ["test_special_b", "test_special_c"]) {
      cityState = beginTravelEvent(cityState, sceneId, "walk", cityState.revision);
      expect(cityState.occasion).toMatchObject({ kind: "scene", sceneId });
      expect(cityState.activeScene?.sceneId).toBe(sceneId);
      cityState = finishMoment(cityState);
      expect(cityState.doneSceneIds).toContain(sceneId);
    }
    cityState = beginTravelEvent(cityState, "test_final_battle", "walk", cityState.revision);
    expect(cityState.activeScene?.sceneId).toBe("test_final_battle");
    cityState = finishMoment(cityState);
    expect(cityState.completedCityIds).toEqual(["milano", "test_city"]);
    expect(cityState.inventory.mi_milano_blue_pick).toBe("left_behind");
    expect(validateGameState(cityState)).toEqual(cityState);
  }, 120_000);

  it("keeps the record of an item given away in Milan through the departure, and the next city's save still checks it", () => {
    // The pick received at the Duomo and given to Tino at the Castello, as Milan is played through (game functions; docs/07: use
    // records stay after leaving the city).
    const milan = finishMilan();
    expect(milan.inventory.mi_milano_blue_pick).toBe("gifted");
    expect(milan.itemUses).toEqual(milanUses);
    expect(milan.doneSceneIds).toEqual(expect.arrayContaining(["mi_milano_duomo_string", "mi_milano_castello_pick"]));
    expect(getNextCity(milan)?.city.id).toBe("test_city");
    const after = departToNextCity(milan, milan.revision);
    expect(after.currentCityId).toBe("test_city");
    expect(after.itemUses).toEqual(milan.itemUses);
    // A given item is history, not an unused one: it is not left behind.
    expect(after.inventory).toEqual({ mi_milano_blue_pick: "gifted", mi_milano_galleria_ticket: "used" });
    expect(after.seenSceneIds).toEqual(milan.seenSceneIds);
    expect(after.doneSceneIds).toEqual(milan.doneSceneIds);
    const storage = new MemoryStorage();
    expect(saveGame(storage, after)).toEqual({ ok: true });
    expect(loadGame(storage)).toEqual({ status: "loaded", state: after });
    // The departed city's records are still checked in the next city: Tino's 「今は自分で持っておくよ。」 gives nothing away.
    expect(() => validateGameState({ ...after, itemUses: {} })).toThrow("品物を渡した・使った記録が一致しません。");
    expect(() => validateGameState({ ...after, itemUses: { ...milanUses, mi_milano_blue_pick: { sceneId: "mi_milano_castello_pick", optionId: "keep" } } }))
      .toThrow("品物を渡した・使った記録が一致しません。");
  });
});
