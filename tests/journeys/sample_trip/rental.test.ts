// Rentals on the sample journey's optional part 「乗り物（貸し自転車）」: the
// rental bicycle is declared with `"rental": true`, rented at the hotel
// (travel/mihon-settings.json rentals) and ridden until the party leaves
// the city. Without it every place is reached on foot.
import { describe, expect, it } from "vitest";
import { cityContents, getCityContent } from "../../../src/content";
import { departToNextCity } from "../../../src/domain/city-travel";
import { createGame, validateGameState, type GameState } from "../../../src/domain/game";
import { applyPlayerAction, listPlayerActions, playerActionChange } from "../../../src/domain/player-action";
import { getRentalOffers, getUsableRoutes, isTransportModeUsable, rentalReason, rentTransport } from "../../../src/domain/transport";
import { DAY_END } from "../../../src/domain/travel";
import { getTravelDestinations } from "../../../src/domain/travel-destinations";
import { beginTravelEvent, getTravelEventAvailability, getTravelHomeRoutes, getTravelSleepOptions, sleepAtHotel } from "../../../src/domain/travel-game";
import { minimumHomeFare } from "../../../src/domain/travel-routes";
import { completedCity, withEpilogueRead } from "../../../src/dev/scenario-builders";
import { loadGame, saveGame, type StorageLike } from "../../../src/persistence";
import { zodIssues } from "../../fixtures/zod-issues";

const BIKE = "rental_bicycle";
const EPISODE = "smp_mihon_main_clock_tower";
const TOWER = "mihon_clock_tower";
const HOTEL = "mihon_hotel";

class MemoryStorage implements StorageLike {
  private readonly values = new Map<string, string>();
  getItem(key: string) { return this.values.get(key) ?? null; }
  setItem(key: string, value: string) { this.values.set(key, value); }
  removeItem(key: string) { this.values.delete(key); }
}
const start = () => createGame("旅人", "相手", { journeyId: "sample_trip" });
const offer = () => getCityContent("mihon").travelSettings.rentals!.find((item) => item.modeId === BIKE)!;

/**
 * The first bicycle ride's scene (stage 4: the trip's moment, at the place it leaves): the party is still at the hotel and has
 * not ridden yet; keeping the saddle as it is (nothing to pay) finishes it, and the move follows.
 */
function rideOn(state: GameState): GameState {
  expect(state.activeEncounter?.encounterId).toBe("smp_mihon_first_bicycle");
  expect(state.travel).toMatchObject({ currentPlaceId: HOTEL, rideCounts: {} });
  expect(validateGameState(JSON.parse(JSON.stringify(state)))).toEqual(state);
  let next = state;
  for (let step = 0; next.activeEncounter?.encounterId === "smp_mihon_first_bicycle"; step++) {
    expect(step).toBeLessThan(20);
    const keep = next.activeEncounter.frame.choices.find((choice) => choice.optionId === "as_is");
    next = applyPlayerAction(next, playerActionChange(keep ? { kind: "encounter_choose", index: keep.index } : listPlayerActions(next)[0], () => 0), () => 0);
  }
  return next;
}

describe("rental transport (sample journey)", () => {
  it("lists the bicycle route before renting, with the reason, and keeps it out of the ways home and the reserve", () => {
    const state = start();
    expect(state.travel.rentedModeIds).toEqual([]);
    expect(isTransportModeUsable(state, "walk")).toBe(true);
    expect(isTransportModeUsable(state, BIKE)).toBe(false);
    expect(isTransportModeUsable(state, "no_such_mode")).toBe(false);
    expect(getUsableRoutes(state).some((route) => route.mode === BIKE)).toBe(false);
    expect(rentalReason("mihon", BIKE)).toBe("貸し自転車はホテルで借りると乗れます。");
    expect(getTravelEventAvailability(state, EPISODE, BIKE)).toEqual({ available: false, reason: "貸し自転車はホテルで借りると乗れます。" });
    expect(beginTravelEvent(state, EPISODE, BIKE, state.revision)).toBe(state);
    const tower = { ...state, travel: { ...state.travel, currentPlaceId: TOWER } };
    expect(getTravelHomeRoutes(tower, TOWER).map((route) => route.mode)).toEqual(["walk"]);
    expect(minimumHomeFare(getUsableRoutes(tower), TOWER, HOTEL, tower.travel.minute)).toBe(0);
    // The menu still shows the route (with its reason); only walking is offered as an action.
    const event = getTravelDestinations(state).candidates.find((item) => item.id === EPISODE)!;
    expect(event.routes.map((route) => route.mode).sort()).toEqual([BIKE, "walk"]);
    // The destination line describes what can be ridden now: walking until the bicycle is rented.
    expect(event.describedRoutes.map((route) => route.mode)).toEqual(["walk"]);
    expect(event.available).toBe(true);
    expect(listPlayerActions(state).filter((action) => action.kind === "travel" && action.eventId === EPISODE))
      .toEqual([{ kind: "travel", eventId: EPISODE, mode: "walk" }]);
  });

  it("takes the event's reason from a usable route, never the rental reason, when the event is closed", () => {
    const late = { ...start(), travel: { ...start().travel, minute: DAY_END - 1 } };
    const closedReason = getTravelEventAvailability(late, EPISODE, "walk").reason;
    expect(closedReason).toBeTruthy();
    expect(closedReason).not.toBe(rentalReason("mihon", BIKE));
    const reasonOf = () => getTravelDestinations(late).candidates.find((item) => item.id === EPISODE)!;
    expect(reasonOf()).toMatchObject({ available: false, unavailableReason: closedReason });
    // The sample lists walking first. With the not-rented bicycle route listed first, the
    // reason must still come from the usable route (design: transport-design §3.3, §11).
    const content = getCityContent("mihon");
    const bikeFirst = [...content.travel.routes].sort((a, b) => Number(b.mode === BIKE) - Number(a.mode === BIKE));
    cityContents.mihon = { ...content, travel: { ...content.travel, routes: bikeFirst } };
    try {
      const event = reasonOf();
      expect(event.routes.map((route) => route.mode)).toEqual([BIKE, "walk"]);
      expect(event).toMatchObject({ available: false, unavailableReason: closedReason });
    } finally {
      cityContents.mihon = content;
    }
  });

  it("offers the rental at the hotel only, and refuses a stale revision, a scene, the end of the day and money kept for the way back", () => {
    const state = start();
    expect(getRentalOffers(state)).toEqual([{ offer: offer(), mode: expect.objectContaining({ id: BIKE, nameJa: "貸し自転車", rental: true }), available: true, reason: "" }]);
    expect(listPlayerActions(state)).toContainEqual({ kind: "rent", modeId: BIKE });
    expect(rentTransport(state, BIKE, state.revision - 1)).toBe(state);
    expect(rentTransport(state, "walk", state.revision)).toBe(state);
    const atTower = { ...state, travel: { ...state.travel, currentPlaceId: TOWER } };
    expect(getRentalOffers(atTower)).toEqual([]);
    expect(rentTransport(atTower, BIKE, atTower.revision)).toBe(atTower);
    const late = { ...state, travel: { ...state.travel, minute: DAY_END } };
    expect(getRentalOffers(late)[0]).toMatchObject({ available: false, reason: "今日はもう借りられません。" });
    expect(rentTransport(late, BIKE, late.revision)).toBe(late);
    const poor = { ...state, travelBudget: offer().cost - 1 };
    expect(getRentalOffers(poor)[0]).toMatchObject({ available: false, reason: "旅行予算が足りません。" });
    const reserved = { ...state, travelBudget: offer().cost + 2, travel: { ...state.travel, returnReserve: 3 } };
    expect(getRentalOffers(reserved)[0]).toMatchObject({ available: false, reason: "帰りの交通費（€3）を確保しているため、今は借りられません。" });
    expect(rentTransport(reserved, BIKE, reserved.revision)).toBe(reserved);
    const busy = beginTravelEvent(state, EPISODE, "walk", state.revision);
    const back = { ...busy, travel: { ...busy.travel, currentPlaceId: HOTEL } };
    expect(getRentalOffers(back)[0]).toMatchObject({ available: false, reason: "途中の場面を終えてから借りられます。" });
  });

  it("charges once, then the bicycle is ridden like any mode and stays rented after sleeping", () => {
    const state = start();
    const rented = playerActionChange({ kind: "rent", modeId: BIKE }, () => 0)(state);
    expect(rented.travelBudget).toBe(state.travelBudget - offer().cost);
    expect(rented.travel.rentedModeIds).toEqual([BIKE]);
    expect(rented.revision).toBe(state.revision + 1);
    expect(rented.travel.minute).toBe(state.travel.minute);
    expect(validateGameState(JSON.parse(JSON.stringify(rented)))).toEqual(rented);
    // Rented already: no second offer, no second charge.
    expect(getRentalOffers(rented)).toEqual([]);
    expect(rentTransport(rented, BIKE, rented.revision)).toBe(rented);
    expect(listPlayerActions(rented)).not.toContainEqual({ kind: "rent", modeId: BIKE });
    expect(listPlayerActions(rented)).toContainEqual({ kind: "travel", eventId: EPISODE, mode: BIKE });
    expect(getTravelDestinations(rented).candidates.find((item) => item.id === EPISODE)!.describedRoutes.map((route) => route.mode).sort())
      .toEqual([BIKE, "walk"]);
    const bike = getCityContent("mihon").travel.routes.find((route) => route.fromPlaceId === HOTEL && route.toPlaceId === TOWER && route.mode === BIKE)!;
    const moved = rideOn(beginTravelEvent(rented, EPISODE, BIKE, rented.revision, () => 0));
    expect(moved.travel).toMatchObject({ currentPlaceId: TOWER, minute: rented.travel.minute + bike.minutes, rentedModeIds: [BIKE] });
    const tower = { ...rented, travel: { ...rented.travel, currentPlaceId: TOWER } };
    expect(getTravelHomeRoutes(tower, TOWER).map((route) => route.mode).sort()).toEqual([BIKE, "walk"]);
    const slept = sleepAtHotel(tower, BIKE, tower.revision, null);
    expect(slept.travel).toMatchObject({ currentPlaceId: HOTEL, day: 2, rentedModeIds: [BIKE] });
    expect(getTravelSleepOptions(slept).map(({ route }) => route.mode)).toEqual(["walk"]);
  });

  it("saves and resumes a rental in the v14 save, and refuses a tampered record", () => {
    const rented = rentTransport(start(), BIKE, 0);
    const storage = new MemoryStorage();
    expect(saveGame(storage, rented).ok).toBe(true);
    expect(loadGame(storage)).toEqual({ status: "loaded", state: rented });
    const tampered = (rentedModeIds: string[]) => ({ ...rented, travel: { ...rented.travel, rentedModeIds } });
    expect(() => validateGameState(tampered(["walk"]))).toThrow("借りた乗り物の記録が一致しません。");
    expect(() => validateGameState(tampered(["no_such_mode"]))).toThrow("借りた乗り物の記録が一致しません。");
    expect(() => validateGameState(tampered([BIKE, BIKE]))).toThrow(zodIssues({ code: "custom", path: ["travel", "rentedModeIds"] }));
    const { rentedModeIds: _rented, ...travelWithout } = rented.travel;
    expect(() => validateGameState({ ...rented, travel: travelWithout } as unknown as GameState))
      .toThrow(zodIssues({ code: "invalid_type", path: ["travel", "rentedModeIds"] }));
  });

  it("returns every rental when the party leaves for the next city", () => {
    // No journey has both a rental and a next city yet, so the rental is planted in a cleared Delhi:
    // such a save would not load (nothing is rented out there), but departing must still return it.
    const cleared = withEpilogueRead(completedCity("delhi"));
    const before = { ...cleared, travel: { ...cleared.travel, rentedModeIds: [BIKE] } };
    expect(() => validateGameState(before)).toThrow("借りた乗り物の記録が一致しません。");
    // Delhi's departure has its own scenes (GT-4): they play in Delhi with the first actions, then the party leaves.
    let after = departToNextCity(before, before.revision);
    expect(after.occasion?.kind).toBe("depart");
    for (let step = 0; after.currentCityId === "delhi"; step++) {
      expect(step).toBeLessThan(200);
      after = applyPlayerAction(after, playerActionChange(listPlayerActions(after)[0], () => 0), () => 0);
    }
    expect(after.currentCityId).not.toBe("delhi");
    expect(after.travel.rentedModeIds).toEqual([]);
    expect(validateGameState(JSON.parse(JSON.stringify(after)))).toEqual(after);
  });

  it("counts the bicycle rides once rented (never walking or the ride home), keeps them overnight and refuses tampered counts", () => {
    const state = start();
    expect(beginTravelEvent(state, EPISODE, "walk", state.revision).travel.rideCounts).toEqual({});
    const rented = rentTransport(state, BIKE, state.revision);
    expect(rented.travel.rideCounts).toEqual({});
    const moved = rideOn(beginTravelEvent(rented, EPISODE, BIKE, rented.revision, () => 0));
    expect(moved.travel).toMatchObject({ currentPlaceId: TOWER });
    expect(moved.travel.rideCounts).toEqual({ [BIKE]: 1 });
    const storage = new MemoryStorage();
    expect(saveGame(storage, moved).ok).toBe(true);
    expect(loadGame(storage)).toEqual({ status: "loaded", state: moved });
    const tower = { ...rented, travel: { ...rented.travel, currentPlaceId: TOWER, rideCounts: { [BIKE]: 1 } } };
    expect(sleepAtHotel(tower, BIKE, tower.revision, null).travel).toMatchObject({ currentPlaceId: HOTEL, day: 2 });
    expect(sleepAtHotel(tower, BIKE, tower.revision, null).travel.rideCounts).toEqual({ [BIKE]: 1 });
    const tampered = (base: GameState, rideCounts: Record<string, number>) => ({ ...base, travel: { ...base.travel, rideCounts } });
    // Not rented yet, walking, or a mode the sample does not declare.
    for (const counts of [{ [BIKE]: 1 }, { walk: 1 }, { bicycle: 1 }] as Record<string, number>[])
      expect(() => validateGameState(tampered(state, counts)), JSON.stringify(counts)).toThrow("乗り物に乗った回数の記録が一致しません。");
    expect(validateGameState(tampered(rented, { [BIKE]: 4 })).travel.rideCounts).toEqual({ [BIKE]: 4 });
    expect(() => validateGameState(tampered(rented, { [BIKE]: 0 }))).toThrow(zodIssues({ code: "too_small", path: ["travel", "rideCounts", BIKE] }));
  });
});
