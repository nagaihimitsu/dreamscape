import { readFileSync } from "node:fs";
import path from "node:path";
import { stories } from "../../src/content";
import { registerKnotFiles } from "../../src/content/story-address";
import { compileInk } from "../../scripts/ink-validation";
import { encounters } from "../../src/content/encounters";
import type { EncounterCatalog, EncounterDefinition } from "../../src/content/encounter-schemas";
import type { EncounterEntryRule } from "../../src/content/encounter-entry-rules";
import { encounterEntryRuleList } from "../../src/domain/encounter";

type EncounterItem = EncounterCatalog["items"][number];

/**
 * The Galleria's wish as a catalog encounter with its quiz and ticket lottery (tests/fixtures/catalog-encounters/): the form
 * Milan had until 2026-11-13. The game's wish is now a knot of the Galleria's place file without a quiz or lottery; the game
 * still runs a catalog encounter's quiz (quizAfterLandmarkBattle) and lottery, and these tests keep them covered with the
 * tests' own IDs. installCatalogWish() adds the encounter, its item, its entry rule and its four stories to the game's
 * content (each story the knot of its own file `encounters/<knot>`, docs/16 stage 4c-3); the returned function takes them out again. (content:build no longer reads its stories: a story of one scene
 * in its own file was removed in docs/16 stage 4c-5.)
 */
export const WISH = "test_galleria_wish";
export const WISH_TICKET = `${WISH}_ticket`;

const FIXTURE = "tests/fixtures/catalog-encounters";
const fixture = JSON.parse(readFileSync(path.join(FIXTURE, "catalog.json"), "utf8")) as {
  items: EncounterItem[]; entryRules: EncounterEntryRule[]; encounters: EncounterDefinition[];
};

export function catalogWish(): EncounterDefinition {
  return structuredClone(fixture.encounters.find((event) => event.id === WISH)!);
}

export function installCatalogWish(): () => void {
  const wish = catalogWish();
  const knots = [wish.storyId, wish.quiz!.wonStoryId, wish.quiz!.lostStoryId, wish.quiz!.alreadyStoryId];
  const storyIds = knots.map((knot) => `encounters/${knot}`);
  encounters.encounters.push(wish);
  encounters.items.push(...structuredClone(fixture.items));
  encounterEntryRuleList.push(...structuredClone(fixture.entryRules));
  for (const id of storyIds) stories[id] = compileInk(readFileSync(path.join(FIXTURE, `${id}.ink`), "utf8"), `${id}.ink`);
  registerKnotFiles(Object.fromEntries(knots.map((knot, index) => [knot, storyIds[index]])));
  return () => {
    const keep = <T>(list: T[], drop: (item: T) => boolean) => list.splice(0, list.length, ...list.filter((item) => !drop(item)));
    keep(encounters.encounters, (event) => event.id === WISH);
    keep(encounters.items, (item) => fixture.items.some((entry) => entry.id === item.id));
    keep(encounterEntryRuleList, (rule) => rule.encounterId === WISH);
    for (const id of storyIds) delete stories[id];
  };
}
