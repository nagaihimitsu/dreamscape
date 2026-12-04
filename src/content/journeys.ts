import type { JourneyCatalog } from "./journey-catalog";
import { journeyIndex } from "./journey-index";
import { englishPreview, inEnglish } from "../i18n";

/**
 * The journeys (each journey's manifest.json, in manifest order), from the list of the journeys the page reads first
 * (src/content/journey-index.ts). content:build checks the catalog against journeyCatalogSchema as it writes it
 * (scripts/content-outputs.ts journeyCatalogOf), and the schema fills nothing in: the game does not check it again
 * (2026-11-29: the title's first file then does without the schemas' code before it shows).
 */
const catalog = journeyIndex.journeys;
/**
 * Whether a journey can be played in English (its manifest's `english`): "available" for everyone, "preparing" only on
 * the development server and while Debug mode is on (2026-11-29 user decision; docs/02 「英語版」).
 */
export function englishOpen(journey: Pick<JourneyCatalog["journeys"][number], "english">): boolean {
  return journey.english === "available" || (journey.english === "preparing" && englishPreview);
}
/** Whether any journey can be played in English (the title and the settings then offer the language). */
export const englishOffered = catalog.some(englishOpen);
/**
 * The journeys in manifest order, as this play sees them: in English play, a journey that cannot be played in English
 * reads as preparing (the title lists it, nothing starts it; its saves stay as they are, kept for Japanese play).
 */
export const journeys = inEnglish ? catalog.map((journey) => (englishOpen(journey) ? journey : { ...journey, status: "preparing" as const })) : catalog;
/**
 * The journey the title screen opens on a device that remembers none: the first available journey in manifest
 * order (content:build requires one). The title lists the journeys in that order (2026-11-29: インド編 first).
 */
export const firstJourneyId = (journeys.find((journey) => journey.status === "available") ?? catalog.find((journey) => journey.status === "available"))!.id;
/**
 * The journey the code's defaults use when they name none: a new game without a journey (createGame), Debug's start and
 * its scenarios, and the tests. ミラノ編, which has every kind of scene (special battles B and C, the observation), when
 * it is available; else the title's first. The title's order does not move it (the E2E helpers also default to milano).
 */
export const defaultJourneyId = journeys.find((journey) => journey.id === "milano" && journey.status === "available")?.id ?? firstJourneyId;
/** The track the title plays for the journey before its part is in, from the list of the journeys (JourneyIndex titleMusic). */
export function journeyTitleMusic(id: string): { id: string; volume: number } | undefined {
  return journeyIndex.titleMusic?.[id];
}
/** Every title track of the list of the journeys (JourneyIndex titleMusic), with its volume. */
export const titleTracks: readonly { id: string; volume: number }[] = Object.values(journeyIndex.titleMusic ?? {});
export function getJourney(id: string) {
  return journeys.find((journey) => journey.id === id);
}
export function getJourneyForCity(cityId: string) {
  return journeys.find((journey) => journey.cities.some((city) => city.id === cityId));
}
/**
 * Whether a scene (or the encounter of an inserted scene) runs in the city: a city's scene in its own city, a scene of the
 * journey's scenario (journey.ink, `journeyId`; docs/16 stage 4a-2) in every city of its journey.
 */
export function sceneRunsIn(entry: { cityId?: string; journeyId?: string }, cityId: string): boolean {
  return entry.cityId !== undefined ? entry.cityId === cityId : entry.journeyId !== undefined && getJourneyForCity(cityId)?.id === entry.journeyId;
}
/** The first city a scene runs in (Debug opens it there, the lists place it there): its own, or its journey's first (a journey's scene). */
export function sceneFirstCity(entry: { cityId?: string; journeyId?: string }): string {
  return entry.cityId ?? (entry.journeyId !== undefined ? getJourney(entry.journeyId)?.cities[0]?.id : undefined) ?? "";
}
export type { Journey } from "./journey-catalog";
