/**
 * Where a production build serves the journeys (編パック計画の段階2b; scripts/journey-parts-build.ts writes them): the list
 * of the journeys, which the page reads first (src/content/journey-index.ts), and each journey's part of the content (its
 * pack, a plain file named after its content, read when the journey opens: src/content/journey-part-files.ts). Paths
 * are under the game's folder (beside index.html).
 */
export const JOURNEY_INDEX_FILE = "journeys/index.json";

/** The served path of a journey's pack (`journeys/<journeyId>/pack-<hash>.json`). */
export function packPath(journeyId: string, file: string): string {
  return `journeys/${journeyId}/${file}`;
}

/** A pack's served path: never changes once written, as its name follows its content. */
export const PACK_PATH = /^journeys\/[a-z][a-z0-9_]*\/pack-[0-9a-f]{16}\.json$/u;
