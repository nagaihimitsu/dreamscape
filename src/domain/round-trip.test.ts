import { afterEach, beforeEach, describe, expect, it } from "vitest";
import { cityContents } from "../content";
import { cityStart, clearCity, withEpilogueRead } from "../dev/scenario-builders";
import { installTestCity } from "../dev/test-cities";
import { departToNextCity, getPlayerDeparture, isJourneyComplete } from "./city-travel";
import { canBeginArrival } from "./epilogue";
import { createGame, validateGameState, type GameState } from "./game";
import { itemHeldIn, itemUsableIn } from "./item-cities";
import { cityReached } from "./round-trip";

// 行き来できる都市 (2026-11-29 user decision: エジプト編's Luxor from Cairo, the journey ending in Cairo). The test city copies
// Milan; Milan's next city becomes its round trip (Milan's roundTripCityId), so the journey ends in Milan.

/** The state reloaded as a save would be (the save's checks run). */
const reloaded = (state: GameState) => validateGameState(JSON.parse(JSON.stringify(state)));
/** Free time again: the arrival's conversation (when one began) set aside, as after reading it. */
const freeTime = (state: GameState): GameState => ({ ...state, activeEpilogue: null, occasion: null });
/** Read with an arrival written for both cities (only its presence is read: canBeginArrival). */
function withArrival<T>(read: () => T): T {
  const cities = [cityContents.milano.city, cityContents.test_city.city];
  for (const city of cities) city.arrivalStoryId = "arrivals/round_trip_test";
  try { return read(); } finally { for (const city of cities) delete city.arrivalStoryId; }
}
/** Leave for the round trip's other city now, and check the save. */
function travel(state: GameState): GameState {
  const moved = departToNextCity(state, state.revision);
  expect(moved.currentCityId).not.toBe(state.currentCityId);
  return reloaded(moved);
}

describe("a round trip between two cities", () => {
  let cleanup: () => void;
  beforeEach(() => {
    const restore = installTestCity({ templateCityId: "milano" });
    const milan = cityContents.milano.city;
    delete milan.nextCityId;
    milan.roundTripCityId = "test_city";
    cleanup = () => { delete milan.roundTripCityId; restore(); };
  });
  afterEach(() => cleanup());

  it("goes there at any time, keeps every item and the days, and comes back without a second arrival", () => {
    const start = freeTime(createGame());
    // Milan's pick (an item of Milan, not carried through the journey) held before leaving.
    const holding = reloaded({ ...start, inventory: { blue_pick: "held" }, completedEncounterIds: ["duomo_string"], seenEncounterIds: ["duomo_string"] });
    expect(getPlayerDeparture(holding)?.city.id).toBe("test_city");

    const there = travel(holding);
    expect(there.currentCityId).toBe("test_city");
    expect(there.leftCityIds).toEqual(["milano"]);
    expect(there.inventory.blue_pick).toBe("held");
    expect(itemHeldIn(there, "blue_pick", "test_city")).toBe(true);
    expect(itemUsableIn(there, "blue_pick", "test_city")).toBe(false);
    // The two cities count their days on: the next morning is day 2, not day 1 again.
    expect(there.travel).toMatchObject({ day: holding.travel.day + 1, minute: 540, hotelPlaceId: "test_hotel" });
    expect(cityReached(there, "milano")).toBe(true);
    // An arrival (were there one: Milan and its copy have none) begins on the first arrival only.
    expect(withArrival(() => canBeginArrival(freeTime(there)))).toBe(true);

    const away = freeTime(there);
    expect(getPlayerDeparture(away)?.city.id).toBe("milano");
    const back = travel(away);
    expect(back.currentCityId).toBe("milano");
    expect(back.leftCityIds).toEqual(["milano", "test_city"]);
    expect(withArrival(() => canBeginArrival(back))).toBe(false);
    expect(back.inventory.blue_pick).toBe("held");
    expect(itemUsableIn(back, "blue_pick", "milano")).toBe(true);
    expect(back.travel.day).toBe(holding.travel.day + 2);

    // And again: no arrival there the second time.
    const again = travel(back);
    expect(withArrival(() => canBeginArrival(freeTime(again)))).toBe(false);
    expect(again.leftCityIds).toEqual(["milano", "test_city"]);
  });

  it("never ends the journey in the city it goes to; the journey ends in the city that names it", () => {
    const away = freeTime(travel(freeTime(createGame())));
    const cleared = withEpilogueRead(clearCity(away));
    expect(cleared.currentCityId).toBe("test_city");
    expect(cleared.completedCityIds).toContain("test_city");
    expect(isJourneyComplete(cleared)).toBe(false);
    expect(getPlayerDeparture(cleared)?.city.id).toBe("milano");
    const ended = withEpilogueRead(clearCity(freeTime(createGame())));
    expect(isJourneyComplete(ended)).toBe(true);
    expect(getPlayerDeparture(ended)).toBeUndefined();
  });

  it("starts the city a round trip goes to as the game reaches it: from its hub's start, by the round trip (Debug, the walk)", () => {
    const start = cityStart("test_city");
    expect(start.currentCityId).toBe("test_city");
    expect(start.leftCityIds).toEqual(["milano"]);
    expect(start.completedCityIds).toEqual([]);
  });

  it("refuses a save whose round-trip record names a city of no round trip of the current city", () => {
    const there = freeTime(travel(freeTime(createGame())));
    expect(() => validateGameState({ ...there, leftCityIds: ["milano", "delhi"] })).toThrow("行き来した都市の記録が一致しません。");
  });
});
