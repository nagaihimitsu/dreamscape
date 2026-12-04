import { journeyIndex } from "./journey-index";
import { packPath } from "./pack-paths";

/** The loaders of a journey's files named in the list of the journeys (`packs`, `english`): each fetches its file as it is. */
function packLoaders(files: Readonly<Record<string, string>>): Record<string, () => Promise<unknown>> {
  return Object.fromEntries(Object.entries(files).map(([journeyId, file]) => [journeyId, async () => {
    const path = packPath(journeyId, file);
    const response = await fetch(`./${path}`);
    if (!response.ok) throw new Error(`${path}: ${response.status}`);
    return await response.json() as unknown;
  }]));
}

/**
 * The journeys' parts of the content (src/content/generated/journey-parts/, read by src/content/index.ts), by journey.
 * In a production build each one is a plain file, its pack (scripts/journey-parts-build.ts), fetched when its journey
 * opens (loadJourneyContent, which puts it in English in English play); none comes with the game. index.html's own
 * script may have started fetching the opening journey's (`<link rel="preload" as="fetch">`), which this fetch then
 * takes. The development server and the unit tests use journey-part-files.all.ts instead (vite.config.ts), which brings
 * every part with the game.
 */
export const partLoaders: Record<string, () => Promise<unknown>> = packLoaders(journeyIndex.packs);
/** The parts that come with the game, by journey: none in a production build. */
export const bundledParts: Record<string, unknown> = {};
/**
 * Each journey's English (src/content/generated/english/, scripts/english-build.ts), by journey: in a production build a
 * file of its pack, with the English of the pack's texts, fetched with the pack in English play. A journey without
 * English has none.
 */
export const englishLoaders: Record<string, () => Promise<unknown>> = packLoaders(journeyIndex.english ?? {});
