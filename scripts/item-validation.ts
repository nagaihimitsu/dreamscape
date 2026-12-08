import type { EncounterCatalog } from "../src/content/encounter-schemas";
import type { JourneyConfig } from "../src/content/journey-schemas";
import { unique } from "./content-validation-utils";

/**
 * The items of a city (encounters/catalog.json `items`): stable IDs, a known city, a source (a scene's `# on_done: item` or a
 * choice's `# item:`) and, for an item that may be left behind, a use in its city. Called for one city at a time
 * (content-validation.ts); the journey's episodes also name the cities a test adds.
 */
export function validateItemContent({ items, cityId, journey, sceneItems, hasNextCity = false }: {
  items: EncounterCatalog["items"];
  cityId: string;
  journey: JourneyConfig;
  /** The items the tagged scenes use (# give:, # use:, # on_done: use) and give (# on_done: item, # item:; stage 3a). */
  sceneItems: { uses: readonly string[]; sources: readonly string[] };
  /** The city has a next city: its own items that are not carried need a use in it (else they are left behind unused). */
  hasNextCity?: boolean;
}): void {
  unique(items.map((item) => item.id), "item ID");
  const knownCities = new Set([cityId, ...journey.episodes.map((episode) => episode.cityId)]);
  for (const item of items) {
    if (!knownCities.has(item.cityId)) throw new Error(`Unknown item city: ${item.id}/${item.cityId}`);
    // Only an item that may be left behind needs a use: one not carried, in a city with a next city (a keepsake may just be held).
    if (hasNextCity && item.carry !== "journey" && !sceneItems.uses.includes(item.id))
      throw new Error(`Item has no use in its city: ${item.id}/${item.cityId}`);
    // Without a source the item can never be held, so its uses (and conditions reading it) never happen.
    if (!sceneItems.sources.includes(item.id))
      throw new Error(`Item has no source: ${item.id} (give it by a scene's # on_done: item or a choice's # item:)`);
  }
}
