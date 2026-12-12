import { describe, expect, it } from "vitest";
import { installRepeatableDate } from "../../tests/fixtures/date-scene";
import { createGame } from "./game";
import { beginTravelEvent, getTravelEventAvailability, isCompletedTravelEvent, isTravelEventUnlocked, isUnplayedTravelEvent, getTravelSleepOptions, sleepAtHotel } from "./travel-game";
import { getTravelDestinations, getTravelWaitOptions, nearestDestinationId } from "./travel-destinations";
import { groupDestinationEvents, selectNearbyDestinations } from "./travel";

describe("nearest destination", () => {
  it("marks the nearest walkable place, skipping the current place and the recommended one", () => {
    const places = [{ id: "here", walkMinutes: 0 }, { id: "near", walkMinutes: 3 }, { id: "far", walkMinutes: 9 }];
    expect(nearestDestinationId(places, "here", null)).toBe("near");
    expect(nearestDestinationId(places, "here", "near")).toBe("far");
    expect(nearestDestinationId([{ id: "bus", walkMinutes: null }], undefined, null)).toBeNull();
  });
});

/** Milan's six landmarks' scenes, which its finale's # when: names. */
const mainScenes = ["milano_duomo_01", "milano_galleria_01", "milano_last_supper_01", "milano_castello_01", "milano_la_scala_b01", "milano_brera_c01"];

describe("map event completion", () => {
  it("does not offer or restart done landmarks' scenes, specials or ordinary dates", () => {
    const initial = createGame();
    expect(isUnplayedTravelEvent(initial, "milano_duomo_01")).toBe(true);
    expect(isUnplayedTravelEvent(initial, "milano_la_scala_b01")).toBe(true);
    // A date's scene is unplayed alike: the map tells no kind of event apart (docs/17 stage 5).
    expect(isUnplayedTravelEvent(initial, "milano_walk_01")).toBe(true);
    // A date is a scene the map starts (docs/17 stage 4b): done as its scene is.
    const completed = {
      ...initial,
      doneSceneIds: ["milano_duomo_01", "milano_la_scala_b01", "milano_cafe_01"], seenSceneIds: ["milano_duomo_01", "milano_la_scala_b01", "milano_cafe_01"],
    };
    expect(isUnplayedTravelEvent(completed, "milano_duomo_01")).toBe(false);
    expect(isUnplayedTravelEvent(completed, "milano_la_scala_b01")).toBe(false);
    expect(isUnplayedTravelEvent(completed, "milano_cafe_01")).toBe(false);
    for (const id of ["milano_duomo_01", "milano_la_scala_b01", "milano_cafe_01"]) {
      expect(isCompletedTravelEvent(completed, id)).toBe(true);
      expect(getTravelEventAvailability(completed, id, "walk").available).toBe(false);
      expect(beginTravelEvent(completed, id, "walk", completed.revision)).toBe(completed);
    }
    // The confession is played once, like the other dates (2026-11-13); a repeatable date (the recovery) stays offered.
    const played = { ...initial, doneSceneIds: ["milano_confession_01", "milano_recovery_01"], seenSceneIds: ["milano_confession_01", "milano_recovery_01"] };
    expect(isCompletedTravelEvent(played, "milano_confession_01")).toBe(true);
    expect(isCompletedTravelEvent(played, "milano_recovery_01")).toBe(false);
    // A confession its writer made repeatable stays offered too.
    const restore = installRepeatableDate("milano_confession_01");
    try {
      expect(isCompletedTravelEvent(played, "milano_confession_01")).toBe(false);
    } finally {
      restore();
    }
  });

  it("counts an unlocked, uncompleted finale as the guaranteed main event", () => {
    const initial = createGame();
    expect(isTravelEventUnlocked(initial, "milano_city_boss_01")).toBe(false);
    const ready = {
      ...initial,
      doneSceneIds: [...mainScenes], seenSceneIds: [...mainScenes],
    };
    expect(isTravelEventUnlocked(ready, "milano_city_boss_01")).toBe(true);
    expect(isUnplayedTravelEvent(ready, "milano_city_boss_01")).toBe(true);
    expect(getTravelEventAvailability(ready, "milano_city_boss_01", "walk").available).toBe(true);
    const dates = Array.from({ length: 5 }, (_, i) => ({ id: `date_${i}`, placeId: `place_${i}`, walkMinutes: i + 1, available: true, unplayed: false }));
    const finale = { id: "milano_city_boss_01", placeId: "p_darsena", walkMinutes: 30, available: true, unplayed: isUnplayedTravelEvent(ready, "milano_city_boss_01") };
    const result = selectNearbyDestinations(groupDestinationEvents([...dates, finale]));
    expect(result.nearby[4].id).toBe("p_darsena");
    expect(result.recommendedId).toBe("p_darsena");
    expect(isUnplayedTravelEvent({ ...ready, doneSceneIds: [...ready.doneSceneIds, "milano_city_boss_01"] }, "milano_city_boss_01")).toBe(false);
  });
});


describe("travel menu planning", () => {
  it("keeps an unvisited destination and its route while hiding a completed event", () => {
    const initial = createGame();
    const state = { ...initial, doneSceneIds: ["milano_galleria_01"], seenSceneIds: ["milano_galleria_01"] };
    const before = structuredClone(state);
    const menu = getTravelDestinations(state);
    expect(menu.current?.id).toBe("p_hotel");
    expect(menu.candidates.some((event) => event.id === "milano_galleria_01")).toBe(false);
    const duomo = menu.candidates.find((event) => event.id === "milano_duomo_01");
    expect(duomo).toMatchObject({ placeId: "p_duomo", walkMinutes: 7, available: true });
    expect(duomo?.routes).toContainEqual(expect.objectContaining({ fromPlaceId: "p_hotel", toPlaceId: "p_duomo", mode: "walk", minutes: 7, cost: 0 }));
    expect(menu.places.find((place) => place.id === "p_duomo")?.events).toContain(duomo);
    expect(state).toEqual(before);
  });

  it("offers 30 minutes and the night's start, never the next opening time", () => {
    const initial = createGame();
    const at = (minute: number) => getTravelWaitOptions({ ...initial, travel: { ...initial.travel, minute } }).map(({ minutes, until }) => ({ minutes, until }));
    expect(at(9 * 60)).toEqual([{ minutes: 30, until: null }, { minutes: 9 * 60, until: 18 * 60 }]);
    expect(at(18 * 60 - 1)).toEqual([{ minutes: 30, until: null }, { minutes: 1, until: 18 * 60 }]);
    // The same 30 minutes twice is offered once; at night there is only 「30分待つ」.
    expect(at(18 * 60 - 30)).toEqual([{ minutes: 30, until: null }]);
    expect(at(18 * 60)).toEqual([{ minutes: 30, until: null }]);
  });

  it("uses the displayed overnight plan when returning too late for ordinary travel", () => {
    const initial = createGame();
    const state = { ...initial, travel: { ...initial.travel, currentPlaceId: "p_duomo", minute: 21 * 60 - 1 } };
    const option = getTravelSleepOptions(state).find(({ route }) => route.mode === "walk" && !route.viaPlaceId)!;
    expect(option.plan.ok).toBe(true);
    if (!option.plan.ok) throw new Error("Expected an emergency return plan");
    const rested = sleepAtHotel(state, option.route.mode, state.revision, null);
    expect(rested.travelBudget).toBe(option.plan.remainingBudget);
    expect(rested.travel).toMatchObject({ currentPlaceId: "p_hotel", day: option.plan.nextDay, minute: option.plan.nextMinute });
    expect(rested.revision).toBe(state.revision + 1);
  });
});
