/**
 * Where a production build serves the journeys (編パック計画の段階2b; scripts/journey-parts-build.ts writes them): the list
 * of the journeys, which the page reads first (src/content/journey-index.ts), and each journey's pack: its part of the
 * content (`pack-<hash>.json`, read when the journey opens: src/content/journey-part-files.ts), its English
 * (`english-<hash>.json`, read with it in English play) and what the credits list shows of it (`credits-<hash>.json`, read
 * when the list opens: src/content/journey-credits.ts), plain files named after their content. Paths are under the game's folder (beside index.html).
 */
export const JOURNEY_INDEX_FILE = "journeys/index.json";

/** The served path of a file of a journey's pack (`journeys/<journeyId>/pack-<hash>.json`, `…/english-<hash>.json`, `…/credits-<hash>.json`). */
export function packPath(journeyId: string, file: string): string {
  return `journeys/${journeyId}/${file}`;
}

/** The served path of a file of a pack: it never changes once written, as its name follows its content. */
export const PACK_PATH = /^journeys\/[a-z][a-z0-9_]*\/(?:pack|english|credits)-[0-9a-f]{16}\.json$/u;
