import type { z } from "zod";
import type { CatalogKind } from "./content-layout";
import type { ContentSources } from "./content-sources";
import { storyStateCatalogSchema } from "../src/content/scene-schemas";
import {
  balanceSchema, battleCatalogSchema, citySchema, dateCatalogSchema, effectCatalogSchema, presentationSchema, progressionSchema,
  quizSchema, responseProfileCatalogSchema,
} from "../src/content/schemas";
import { travelCatalogSchema, travelSettingsSchema } from "../src/content/travel-schemas";
import { learningCatalogSchema } from "../src/content/learning-schema";
import { albumImageSchema } from "../src/content/album-images";
import { snsDataSchema } from "../src/content/sns";
import { tourismCatalogSchema } from "../src/content/tourism-schemas";
import { wordMeaningsSchema } from "../src/content/word-meanings";
import { learningDetailsSchema } from "../src/content/learning-details";
import { localWordsCatalogSchema } from "../src/content/local-words";
import { journeySchema } from "../src/content/journey-schemas";
import { shopCatalogSchema } from "../src/content/shop";
import { dateDestinationsSchema } from "../src/content/date-destinations";
import { dialogueReactionCatalogSchema } from "../src/content/dialogue-reactions";
import { dialogueExpressionCatalogSchema } from "../src/content/dialogue-expressions";

/**
 * The catalogs the game reads at its start (src/content/index.ts), which the generated mirror holds as their schemas give
 * them, so the game reads them without checking them again (2026-11-29: on a slow phone those checks were a large part of
 * the title's start).
 */
export const GAME_CHECKED_CATALOGS = {
  "learning/word-meanings.json": wordMeaningsSchema,
  "learning/details.json": learningDetailsSchema,
  "learning/local-words.json": localWordsCatalogSchema,
  // In the journeys' parts (journeyParts), each question's translation with its journey.
  "learning/translations.json": learningCatalogSchema,
  "battles/catalog.json": battleCatalogSchema,
  "progression/journey.json": journeySchema,
  "progression/story.json": storyStateCatalogSchema,
  "tourism/catalog.json": tourismCatalogSchema,
  "shop/catalog.json": shopCatalogSchema,
  "romance/progression.json": progressionSchema,
  "romance/date_catalog.json": dateCatalogSchema,
  "romance/date_destinations.json": dateDestinationsSchema,
  "romance/effect_catalog.json": effectCatalogSchema,
  "romance/response_profiles.json": responseProfileCatalogSchema,
  "romance/balance.json": balanceSchema,
  "romance/presentation.json": presentationSchema,
  "presentation/dialogue-expressions.json": dialogueExpressionCatalogSchema,
  "presentation/dialogue-reactions.json": dialogueReactionCatalogSchema,
} as const satisfies Partial<Record<CatalogKind, z.ZodType>>;

/** JSON with each object's keys in order (the same value whatever order a schema gives its keys in). */
function canonicalJson(value: unknown): string {
  return JSON.stringify(value, (_key, item: unknown) => item && typeof item === "object" && !Array.isArray(item)
    ? Object.fromEntries(Object.entries(item).sort(([left], [right]) => (left < right ? -1 : left > right ? 1 : 0)))
    : item);
}

/**
 * `value` as `schema` gives it (its defaults filled in), for a file the game reads without checking it again
 * (src/content/index.ts `trusted`): the build fails when checking that form again would change its content (a schema whose output
 * it does not take back unchanged cannot be trusted this way).
 */
export function gameForm<S extends z.ZodType>(schema: S, value: unknown, name: string): z.output<S> {
  const once = schema.parse(value);
  const written = canonicalJson(once);
  const again = canonicalJson(schema.parse(JSON.parse(JSON.stringify(once))));
  if (again !== written) {
    let at = 0;
    while (at < written.length && written[at] === again[at]) at += 1;
    throw new Error(`${name}: checking the written form again changes it (at …${written.slice(Math.max(0, at - 80), at + 40)}… → …${again.slice(Math.max(0, at - 80), at + 40)}…); the game cannot read it without checking it.`);
  }
  return once;
}

/**
 * The mirror's overrides with each catalog of GAME_CHECKED_CATALOGS in its schema's form (gameForm), from the override
 * when there is one, else the merged sources. A catalog the sources do not have is left out, as from the mirror.
 */
export function withGameForms(sources: ContentSources, overrides: Partial<Record<CatalogKind, unknown>>): Partial<Record<CatalogKind, unknown>> {
  const forms = Object.entries(GAME_CHECKED_CATALOGS).flatMap(([kind, schema]) => {
    const value = overrides[kind as CatalogKind] ?? sources.catalogs[kind as CatalogKind]?.value;
    return value === undefined ? [] : [[kind, gameForm(schema, value, kind)] as const];
  });
  return { ...overrides, ...Object.fromEntries(forms) };
}

/** A city's files as the game reads them: the city (generated/content/cities), its travel (its journey's part) and its settings. */
export type CityForm = { city: unknown; travel: unknown; settings: unknown };

/**
 * What the journeys' parts and the cities' files hold, as their schemas give them (gameForm), so the game reads a journey's
 * part without checking it again when it arrives (src/content/index.ts addJourneyPart, registerCity): the quizzes, the
 * album images, the SNS and each city's three files.
 */
export function journeyPartForms(input: {
  quizzes: Readonly<Record<string, unknown>>; albumImages: readonly unknown[]; sns: unknown;
  cities: readonly { city: { id: string }; travel: unknown; settings: unknown }[];
}) {
  return {
    quizzes: Object.fromEntries(Object.entries(input.quizzes).map(([id, quiz]) => [id, gameForm(quizSchema, quiz, `quiz ${id}`)])),
    albumImages: gameForm(albumImageSchema.array(), input.albumImages, "album images"),
    sns: gameForm(snsDataSchema, input.sns, "sns"),
    cities: Object.fromEntries(input.cities.map(({ city, travel, settings }): [string, CityForm] => [city.id, {
      city: gameForm(citySchema, city, `city ${city.id}`),
      travel: gameForm(travelCatalogSchema, travel, `travel ${city.id}`),
      settings: gameForm(travelSettingsSchema, settings, `travel settings ${city.id}`),
    }])),
  };
}
