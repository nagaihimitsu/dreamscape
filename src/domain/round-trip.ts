import { getCities } from "../content";
import { getJourneyForCity } from "../content/journeys";
import type { GameState } from "./game-state-schema";

// 行き来できる都市 (2026-11-29 user decision: エジプト編's Luxor from Cairo). A city's roundTripCityId names the city the party may
// go to from it at any time and come back from at any time; the journey ends in the city that names it (scripts/city-links.ts
// checks that neither has a next city and that no other city goes there).

/** The other city of the city's round trip: from the city that names it, the one named; from that one, the one naming it. */
export function roundTripPartnerId(cityId: string): string | undefined {
  const cities = getCities();
  return cities.find((city) => city.id === cityId)?.roundTripCityId ?? cities.find((city) => city.roundTripCityId === cityId)?.id;
}

/** Whether the city is the one a round trip goes to (it comes back from it to the city that names it). */
export const isRoundTripDestination = (cityId: string) => getCities().some((city) => city.roundTripCityId === cityId);

/** The cities a round trip has left (empty in a journey without one). */
export const leftCityIds = (state: Pick<GameState, "leftCityIds">): readonly string[] => state.leftCityIds ?? [];

/**
 * Whether the party has been in the city in this journey: the current city, one before it in the journey's order (left on the
 * way to the next city), one cleared, or one a round trip has left.
 */
export function cityReached(state: Pick<GameState, "currentCityId" | "completedCityIds" | "leftCityIds">, cityId: string): boolean {
  if (cityId === state.currentCityId || state.completedCityIds.includes(cityId) || leftCityIds(state).includes(cityId)) return true;
  const order = getJourneyForCity(state.currentCityId)?.cities.map((city) => city.id) ?? [];
  const at = order.indexOf(cityId);
  return at >= 0 && at < order.indexOf(state.currentCityId);
}

/** The round trip's record of a loaded save: only the current city's round trip's two cities. */
export function validateRoundTripState(state: GameState): void {
  const partner = roundTripPartnerId(state.currentCityId);
  if (leftCityIds(state).some((id) => id !== state.currentCityId && id !== partner))
    throw new Error("行き来した都市の記録が一致しません。元のデータは保管されています。");
}
