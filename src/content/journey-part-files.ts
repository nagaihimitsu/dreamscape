import { localizeContent } from "../i18n";
import { journeyIndex } from "./journey-index";
import { packPath } from "./pack-paths";

/**
 * The journeys' parts of the content (src/content/generated/journey-parts/, read by src/content/index.ts), by journey.
 * In a production build each one is a plain file, its pack (scripts/journey-parts-build.ts), fetched when its journey
 * opens (loadJourneyContent) and read in English in English play (src/i18n localizeContent), as the game's imported
 * files are; none comes with the game. index.html's own script may have started fetching the opening journey's
 * (`<link rel="preload" as="fetch">`), which this fetch then takes. The development server and the unit tests use
 * journey-part-files.all.ts instead (vite.config.ts), which brings every part with the game.
 */
export const partLoaders: Record<string, () => Promise<unknown>> = Object.fromEntries(Object.entries(journeyIndex.packs)
  .map(([journeyId, file]) => [journeyId, async () => {
    const path = packPath(journeyId, file);
    const response = await fetch(`./${path}`);
    if (!response.ok) throw new Error(`${path}: ${response.status}`);
    return localizeContent(await response.json() as unknown);
  }]));
/** The parts that come with the game, by journey: none in a production build. */
export const bundledParts: Record<string, unknown> = {};
