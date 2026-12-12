import shared from "./generated/credits.json";
import type { CreditsData, CreditsPart } from "./credits";
import { journeyFilesShip } from "./journey-catalog";
import { creditLoaders } from "./journey-credits";
import { journeys } from "./journeys";

/**
 * What 「出典・権利の一覧」 lists (src/app/CreditsDialog.tsx, which alone imports this file): the core layer's sources
 * (src/content/generated/credits.json) and every journey's credits (journey-credits.ts), whichever journey is open. A
 * production build fetches only those of the journeys it serves the files of (journeyFilesShip): it lists no credit of a
 * journey players cannot open yet (user decision 2026-11-16).
 */
export async function loadCreditsData(production: boolean = import.meta.env.PROD): Promise<CreditsData> {
  const listed = journeys.filter((journey) => Object.hasOwn(creditLoaders, journey.id) && (!production || journeyFilesShip(journey)));
  const parts = await Promise.all(listed.map((journey) => creditLoaders[journey.id]()));
  return {
    shared: shared as unknown as CreditsPart,
    journeys: Object.fromEntries(listed.map((journey, index) => [journey.id, parts[index] as CreditsPart])),
  };
}
