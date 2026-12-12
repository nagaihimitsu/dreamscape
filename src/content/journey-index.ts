import { addEnglishText, localizeContent } from "../i18n";
import { readableJourneys, type JourneyIndex } from "./journey-catalog";
import { JOURNEY_INDEX_FILE } from "./pack-paths";

declare global {
  interface Window {
    /** The list's fetch that index.html's own script started (scripts/journey-parts-build.ts journeyPackPreloadScript). */
    __dreamscapeJourneyIndex?: Promise<unknown>;
  }
}

/**
 * The list of the journeys, read as the page opens (編パック計画の段階2b): every module that reads the journeys
 * (src/content/journeys.ts) waits for it. A production build serves it beside its packs (src/content/pack-paths.ts), so
 * a journey can be added without building the game again; index.html's own script has already started fetching it.
 * In English play its texts are read in English (src/i18n localizeContent), as the game's imported files are, with the
 * English it brings of them (`englishText`). The
 * development server and the unit tests read the catalog from the game instead (journey-index.all.ts; vite.config.ts).
 */
async function readJourneyIndex(): Promise<JourneyIndex> {
  const fetchIndex = async () => {
    const response = await fetch(`./${JOURNEY_INDEX_FILE}`);
    if (!response.ok) throw new Error(`${JOURNEY_INDEX_FILE}: ${response.status}`);
    return response.json() as Promise<unknown>;
  };
  let data: unknown;
  try {
    data = await (window.__dreamscapeJourneyIndex ?? fetchIndex());
  } catch {
    // index.html's fetch did not come (a connection lost as the page opened): once more.
    data = await fetchIndex();
  }
  const index = readableJourneys(data as JourneyIndex);
  addEnglishText(index.englishText);
  return localizeContent(index);
}

export const journeyIndex: JourneyIndex = await readJourneyIndex();
