import path from "node:path";
import { readCatalogPart, writeCatalogPart } from "../../src/content/test-fixtures";

/**
 * Add `words` to journey `journeyId`'s own word meanings in a content fixture (prepareContentFixture): the
 * learning/word-meanings.json part of its data file (journey.data.json), created when the journey has none. A journey's
 * quizzes and encounters may use only the meanings of the core dictionary and of their own journey
 * (content-ownership.ts), so English that a test adds to a journey brings the meanings only another journey defines. A
 * word another dictionary also defines keeps its meaning.
 */
export async function addJourneyWordMeanings(fixtureRoot: string, journeyId: string, words: Record<string, string>): Promise<void> {
  const file = path.join(fixtureRoot, "journeys", journeyId, "content", "journey.data.json");
  const part = await readCatalogPart(file, "learning/word-meanings.json") as { schemaVersion?: number; words?: Record<string, string> };
  await writeCatalogPart(file, "learning/word-meanings.json", { schemaVersion: part.schemaVersion ?? 1, words: { ...part.words, ...words } });
}
