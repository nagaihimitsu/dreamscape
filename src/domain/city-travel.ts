import { getCities, getCityContent } from "../content";
import { deliverSns } from "./sns";
import { getJourneyForCity } from "../content/journeys";
import { isAuthoredEpilogueCity, startCityArrival, startCityEpilogue } from "./epilogue";
import { isSceneOpen } from "./game-state-schema";
import { isCarriedItem, itemUsableIn } from "./item-cities";
import { isRoundTripDestination, leftCityIds, roundTripPartnerId } from "./round-trip";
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
 * The city of the current city's round trip (行き来できる都市, 2026-11-29 user decision) the party may go to now, at any time:
 * none to a city still being made, none while the city's epilogue waits to be read (cleared: it is read before leaving, as
 * before the next city), and none from the city the journey ends in once it is cleared (its epilogue read, the journey is over).
 */
export function getRoundTripCity(state: GameState): ReturnType<typeof getCityContent> | undefined {
  const partnerId = roundTripPartnerId(state.currentCityId);
  const partner = partnerId && getCities().find((entry) => entry.id === partnerId);
  if (!partner || partner.productionStatus !== "complete") return undefined;
  if (state.completedCityIds.includes(state.currentCityId) && (!epilogueRead(state) || !isRoundTripDestination(state.currentCityId))) return undefined;
  return getCityContent(partner.id);
}

/** Where the party may leave for now: the round trip's other city, or (the city cleared and its epilogue read) the next city. */
export function getDepartureCity(state: GameState): ReturnType<typeof getCityContent> | undefined {
  return getRoundTripCity(state) ?? (epilogueRead(state) ? getNextCity(state) : undefined);
}

/**
 * The city free time offers to leave for (「…へ出発」): the round trip's other city at any time; else the next city, none
 * before the city's epilogue is read and none for a journey that moves on by itself after the epilogue. None while a tour is
 * booked or running (the departure waits for its end or its cancel).
 */
export function getPlayerDeparture(state: GameState): ReturnType<typeof getCityContent> | undefined {
  if (state.tour !== null) return undefined;
  return getRoundTripCity(state) ??
    (getJourneyForCity(state.currentCityId)?.cityTransition === "after_epilogue" || !epilogueRead(state) ? undefined : getNextCity(state));
}

/**
 * The end of a journey: its last city cleared and that city's epilogue read, with no next city to go to (never in the city a
 * round trip goes to: the party comes back from it to the city the journey ends in).
 */
export function isJourneyComplete(state: GameState): boolean {
  return state.completedCityIds.includes(state.currentCityId) && state.viewedEpilogueCityIds.includes(state.currentCityId) &&
    !getNextCity(state) && !isRoundTripDestination(state.currentCityId) && !state.activeEpilogue && !state.occasion;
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

/**
 * Whether the city can be left now (a city to go to: getDepartureCity; no scene open, no trip, no tour booked or running).
 */
export const canDepart = (state: GameState) =>
  !isSceneOpen(state) && !state.travel.activeEvent && state.tour === null && !!getDepartureCity(state);

/**
 * The departure itself (the departure moment's main part): the next city reached, its arrival not begun. To the next city
 * the items are left behind; on a round trip they all go along (each usable again in its own city), and the city left is
 * recorded (leftCityIds: no arrival there again).
 */
export function leaveForNextCity(city: GameState): GameState {
  const roundTrip = getRoundTripCity(city);
  const next = roundTrip ?? getNextCity(city);
  if (!next) return city;
  // The city's last night on the SNS (src/domain/sns.ts): what arrives before the party leaves.
  const state = deliverSns(city);
  // A held item is this city's or one carried from an earlier city (a broken state is refused). Preserve the history;
  // an item carried through the journey stays held, the others are left behind (the item design §2.3).
  const inventory = { ...state.inventory };
  for (const [id, status] of Object.entries(inventory)) {
    if (status !== "held" || roundTrip) continue;
    if (!itemUsableIn(state, id, state.currentCityId)) return city;
    if (!isCarriedItem(id)) inventory[id] = "left_behind";
  }
  // The next city starts the next morning (2026-11-13 user decision: the clock never goes back): its day 1 at 9:00 is the
  // journey's next day, so the weekday moves on by one as after a night. A round trip's two cities count their days on as one
  // stay (the next day, never day 1 again: a day of a city stays one day, for the SNS's nights, the album and the records).
  const calendar = state.travel.calendar;
  const day = roundTrip ? state.travel.day + 1 : 1;
  if ((calendar && !Number.isSafeInteger(calendar.journeyDay + 1)) || !Number.isSafeInteger(day)) return city;
  const hotel = next.travelSettings.hotelPlaceId;
  const arrived: GameState = {
    ...state,
    revision: state.revision + 1,
    currentCityId: next.city.id,
    inventory,
    ...(roundTrip && !leftCityIds(state).includes(state.currentCityId) ? { leftCityIds: [...leftCityIds(state), state.currentCityId] } : {}),
    travel: { currentPlaceId: hotel, hotelPlaceId: hotel, day, minute: DAY_START,
      // Rentals, ride counts, the stay's flags, today's route and headlines end here: they belong to the city where they were made.
      returnReserve: 0, returnDeadline: DAY_END, activeEvent: null, rentedModeIds: [], rideCounts: {}, temporaryFlags: [], todayPlaceIds: [], todayEpisodeIds: [],
      ...(calendar ? { calendar: { ...calendar, journeyDay: calendar.journeyDay + 1,
        cityStartJourneyDay: roundTrip ? calendar.cityStartJourneyDay : calendar.journeyDay + 1 } } : {}) },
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
  // Only to the next city: a round trip is the player's to start (getPlayerDeparture).
  return getNextCity(state) ? departToNextCity(state, expectedRevision) : state;
}
