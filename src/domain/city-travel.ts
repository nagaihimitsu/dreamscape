import { getCities, getCityContent } from "../content";
import { deliverSns } from "./sns";
import { getJourneyForCity } from "../content/journeys";
import { isAuthoredEpilogueCity, startCityArrival, startCityEpilogue } from "./epilogue";
import { isSceneOpen } from "./game-state-schema";
import { isCarriedItem, itemUsableIn } from "./item-cities";
import { DAY_END, DAY_START } from "./travel";
import type { GameState } from "./game";

/** Only the explicitly registered next city is a travel destination. */
export function getNextCity(state: GameState): ReturnType<typeof getCityContent> | undefined {
  if (!state.completedCityIds.includes(state.currentCityId)) return undefined;
  const current = getCityContent(state.currentCityId).city;
  const next = current.nextCityId && getCities().find((entry) => entry.id === current.nextCityId);
  if (!next || next.productionStatus !== "complete" || state.completedCityIds.includes(next.id)) return undefined;
  return getCityContent(next.id);
}

/** Whether the current city's epilogue has been read: a city is left only after it, in either way of moving on (2026-11-29 user decision). */
const epilogueRead = (state: GameState) => state.viewedEpilogueCityIds.includes(state.currentCityId);

/**
 * The next city free time offers to leave for (「…へ出発」): none before the city's epilogue is read, none for a journey that
 * moves on by itself after the epilogue, and none while a tour is booked or running (the departure waits for its end or its cancel).
 */
export function getPlayerDeparture(state: GameState): ReturnType<typeof getCityContent> | undefined {
  return getJourneyForCity(state.currentCityId)?.cityTransition === "after_epilogue" || state.tour !== null || !epilogueRead(state)
    ? undefined : getNextCity(state);
}

/** The end of a journey: its last city cleared and that city's epilogue read, with no next city to go to. */
export function isJourneyComplete(state: GameState): boolean {
  return state.completedCityIds.includes(state.currentCityId) && state.viewedEpilogueCityIds.includes(state.currentCityId) &&
    !getNextCity(state) && !state.activeEpilogue && !state.occasion;
}

/**
 * Leave once; the caller commits the returned snapshot with the existing save guard. The departure's moment
 * (stage 4: `depart <city>` scenes before the items are left behind) and the next city's arrival open through
 * the occasion (occasion.ts registers it); without scenes there, the city changes and the arrival begins at once.
 */
export function departToNextCity(state: GameState, expectedRevision: number): GameState {
  if (state.revision !== expectedRevision || !canDepart(state)) return state;
  return openDepartureMoment(state);
}

/** Whether the city can be left now (cleared, its epilogue read, a next city, no scene open, no trip, no tour booked or running). */
export const canDepart = (state: GameState) =>
  state.completedCityIds.includes(state.currentCityId) && epilogueRead(state) && !isSceneOpen(state) && !state.travel.activeEvent && state.tour === null && !!getNextCity(state);

/** The departure itself (the departure moment's main part): the items left behind and the next city reached, its arrival not begun. */
export function leaveForNextCity(city: GameState): GameState {
  const next = getNextCity(city);
  if (!next) return city;
  // The city's last night on the SNS (src/domain/sns.ts): what arrives before the party leaves.
  const state = deliverSns(city);
  // A held item is this city's or one carried from an earlier city (a broken state is refused). Preserve the history;
  // an item carried through the journey stays held, the others are left behind (the item design §2.3).
  const inventory = { ...state.inventory };
  for (const [id, status] of Object.entries(inventory)) {
    if (status !== "held") continue;
    if (!itemUsableIn(state, id, state.currentCityId)) return city;
    if (!isCarriedItem(id)) inventory[id] = "left_behind";
  }
  // The next city starts the next morning (2026-11-13 user decision: the clock never goes back): its day 1 at 9:00 is the
  // journey's next day, so the weekday moves on by one as after a night.
  const calendar = state.travel.calendar;
  if (calendar && !Number.isSafeInteger(calendar.journeyDay + 1)) return city;
  const hotel = next.travelSettings.hotelPlaceId;
  const arrived: GameState = {
    ...state,
    revision: state.revision + 1,
    currentCityId: next.city.id,
    inventory,
    travel: { currentPlaceId: hotel, hotelPlaceId: hotel, day: 1, minute: DAY_START,
      // Rentals, ride counts, the stay's flags, today's route and headlines end here: they belong to the city where they were made.
      returnReserve: 0, returnDeadline: DAY_END, activeEvent: null, rentedModeIds: [], rideCounts: {}, temporaryFlags: [], todayPlaceIds: [], todayEpisodeIds: [],
      ...(calendar ? { calendar: { ...calendar, journeyDay: calendar.journeyDay + 1, cityStartJourneyDay: calendar.journeyDay + 1 } } : {}) },
  };
  return arrived;
}

/** The moments' entries (occasion.ts registers them: a stage-4 moment opens when scenes run there; else as before). */
type MomentOpeners = { depart: (state: GameState) => GameState; epilogue: (state: GameState) => GameState };
let openers: MomentOpeners | undefined;
export function registerMomentOpeners(next: MomentOpeners): void { openers = next; }
const openDepartureMoment = (state: GameState): GameState => {
  if (openers) return openers.depart(state);
  const arrived = leaveForNextCity(state);
  return arrived === state ? state : startCityArrival(arrived, arrived.revision);
};

/** Advance a configured journey only after the current city's result and epilogue.
 * Read the ending even in the last city; only depart to a completed successor.
 * Callers persist the returned snapshot together with the action that produced it.
 */
export function advanceCompletedJourneyCity(state: GameState, expectedRevision: number): GameState {
  if (state.revision !== expectedRevision || getJourneyForCity(state.currentCityId)?.cityTransition !== "after_epilogue" ||
      !state.completedCityIds.includes(state.currentCityId) || isSceneOpen(state) || state.travel.activeEvent) return state;
  // A city whose epilogue its author starts (3.9 (d)): never started here; it departs once cleared and read.
  if (!state.viewedEpilogueCityIds.includes(state.currentCityId))
    return isAuthoredEpilogueCity(state.currentCityId) ? state : openers ? openers.epilogue(state) : startCityEpilogue(state, state.currentCityId, expectedRevision);
  return departToNextCity(state, expectedRevision);
}
