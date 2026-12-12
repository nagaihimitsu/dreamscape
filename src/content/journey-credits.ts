import { addEnglishText, localizeContent } from "../i18n";
import { journeyIndex } from "./journey-index";
import { packPath } from "./pack-paths";

/**
 * What 「出典・権利の一覧」 shows of each journey (src/content/generated/journey-credits/, read by credits-data.ts), by
 * journey. In a production build each one is a plain file of the journey's pack (scripts/journey-parts-build.ts), fetched
 * when the list opens and read in English in English play (src/i18n localizeContent), as the game's imported files are,
 * with the English it brings of its texts (`englishText`).
 * The development server and the unit tests use journey-credits.all.ts instead (vite.config.ts), which brings every
 * journey's with the game.
 */
export const creditLoaders: Record<string, () => Promise<unknown>> = Object.fromEntries(Object.entries(journeyIndex.credits ?? {})
  .map(([journeyId, file]) => [journeyId, async () => {
    const path = packPath(journeyId, file);
    const response = await fetch(`./${path}`);
    if (!response.ok) throw new Error(`${path}: ${response.status}`);
    const credits = await response.json() as { englishText?: Record<string, string> };
    addEnglishText(credits.englishText);
    return localizeContent(credits);
  }]));
