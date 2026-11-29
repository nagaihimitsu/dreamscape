import data from "./generated/content/journeys/catalog.json";
import { journeyCatalogSchema } from "./journey-catalog";

export const journeys = journeyCatalogSchema.parse(data).journeys;
/**
 * The journey the title screen opens on a device that remembers none: the first available journey in manifest
 * order (content:build requires one). The title lists the journeys in that order (2026-11-29: インド編 first).
 */
export const firstJourneyId = journeys.find((journey) => journey.status === "available")!.id;
/**
 * The journey the code's defaults use when they name none: a new game without a journey (createGame), Debug's start and
 * its scenarios, and the tests. ミラノ編, which has every kind of scene (special battles B and C, the observation), when
 * it is available; else the title's first. The title's order does not move it (the E2E helpers also default to milano).
 */
export const defaultJourneyId = journeys.find((journey) => journey.id === "milano" && journey.status === "available")?.id ?? firstJourneyId;
export function getJourney(id: string) {
  return journeys.find((journey) => journey.id === id);
}
export function getJourneyForCity(cityId: string) {
  return journeys.find((journey) => journey.cities.some((city) => city.id === cityId));
}
export type { Journey } from "./journey-catalog";
