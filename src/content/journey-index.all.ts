import data from "./generated/content/journeys/catalog.json";
import type { JourneyCatalog, JourneyIndex } from "./journey-catalog";

/**
 * journey-index.ts on the development server and in the unit tests (vite.config.ts resolves it to this file there): the
 * catalog comes with the game, and so does every journey's part (journey-part-files.all.ts), so no journey has a pack.
 * A production build never uses this file.
 */
export const journeyIndex: JourneyIndex = { ...(data as unknown as JourneyCatalog), packs: {} };
