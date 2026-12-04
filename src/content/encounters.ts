import { gameCatalog } from "./game-catalogs";
import type { EncounterCatalog } from "./encounter-schemas";

/**
 * The encounter catalog of the journeys loaded (src/content/game-catalogs.ts), with the author's shorthands written out
 * (content:build wrote it so: scripts/content-outputs.ts partCatalogValues, normalizeEncounterCatalog).
 */
export const encounters = gameCatalog<EncounterCatalog>("encounters/catalog.json");
