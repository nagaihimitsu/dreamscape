import { encounters } from "../content/encounters";
import type { GameState } from "./game-state-schema";
import { roundTripPartnerId } from "./round-trip";

/**
 * Where an item may be held, given, used and required (the item design §2.4–2.5): its own city, and for an item
 * carried through the journey (`"carry": "journey"`) a later city once its own city is done. Obtaining it stays in
 * its own city (the callers that give items check that themselves).
 */
export const itemDefinition = (itemId: string) => encounters.items.find((item) => item.id === itemId);
export const isCarriedItem = (itemId: string) => itemDefinition(itemId)?.carry === "journey";
export function itemUsableIn(state: Pick<GameState, "completedCityIds">, itemId: string, cityId: string): boolean {
  const item = itemDefinition(itemId);
  return !!item && (item.cityId === cityId || (item.carry === "journey" && state.completedCityIds.includes(item.cityId)));
}

/**
 * Where an item may be held (not only used): where it is usable, and in the other city of its city's round trip (行き来
 * できる都市: the items go back and forth with the party, usable again in their own city).
 */
export function itemHeldIn(state: Pick<GameState, "completedCityIds">, itemId: string, cityId: string): boolean {
  const item = itemDefinition(itemId);
  return itemUsableIn(state, itemId, cityId) || (!!item && roundTripPartnerId(cityId) === item.cityId);
}
