import sharedPartData from "./generated/shared-part.json";
import { addCatalogPart, partRule } from "./catalog-rules";

/**
 * The shared part of the content (content:build, scripts/content-outputs.ts journeyParts; the core layer's), which comes
 * with the game: its stories and quizzes (normally none), the catalogs the game reads through the parts, and the
 * journeys' order.
 */
export const sharedPart = sharedPartData as unknown as {
  journeyId: string;
  /** Each catalog and generated file of scripts/content-outputs.ts PART_CATALOGS and PART_FILES, whole but for the journeys' parts, in its schema's form. */
  catalogs: Record<string, unknown>;
  /** The journeys' IDs in the order of their layers (the development server and the unit tests add every part in it). */
  journeyOrder: string[];
};

/**
 * A catalog (by its kind, e.g. `battles/catalog.json`) or a generated file (by its name, e.g. `scenes.json`) the game
 * reads through the parts (scripts/content-outputs.ts PART_CATALOGS, PART_FILES) as the game holds it: the shared
 * part's, with the part of each journey opened so far added in place (addCatalogParts). content:build wrote it in its
 * schema's form (scripts/game-forms.ts gameForm), so it is read without checking it again; only its type is given here.
 * What reads it keeps the same object: its lists and records grow as journeys open, and are never replaced.
 */
export function gameCatalog<T>(kind: string): T {
  const catalog = sharedPart.catalogs[kind];
  if (catalog === undefined) throw new Error(`The shared part has no catalog ${kind}`);
  return catalog as T;
}

/** Add a journey's part of the catalogs (by catalog or generated file) to those the game holds, by their rules (src/content/catalog-rules.ts partRule). */
export function addCatalogParts(parts: Readonly<Record<string, unknown>>): void {
  for (const [kind, part] of Object.entries(parts)) {
    const rule = partRule(kind);
    if (!rule) throw new Error(`A journey's part of an unknown catalog: ${kind}`);
    addCatalogPart(gameCatalog(kind), part, rule);
  }
}
