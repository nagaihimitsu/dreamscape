import { gameCatalog } from "./game-catalogs";
import type { EncounterCatalog } from "./encounter-schemas";

/** The items of the journeys loaded (src/content/game-catalogs.ts; content:build checked them: scripts/content-outputs.ts partCatalogValues). */
export const encounters = gameCatalog<EncounterCatalog>("encounters/catalog.json");
