import { z } from "zod";
import { contentId as id } from "./content-id";
import { japaneseText, quizQuestionSchema } from "./schemas";
import { storyAddressSchema } from "./story-address";
import { conditionSchema } from "./condition-schemas";

const storyId = storyAddressSchema;
/**
 * An inserted scene's choice as content:build writes it (scripts/scene-table.ts insertedSceneEncounter): its `# give:`/`# use:`
 * items and its 「また今度」 (`# later`), for the checks that read them; the game applies its effects from the scene table.
 */
const optionSchema = z.object({
  id,
  requiresItemId: id.optional(),
  consumeItemId: id.optional(),
  giftItemId: id.optional(),
  deferCompletion: z.boolean().optional(),
}).strict();
const encounterSchema = z.object({
  id,
  /** The encounter's city; none for the encounter of a journey's scene (`journeyId`; scene-schemas.ts, docs/16 stage 4a-2). */
  cityId: id.optional(),
  /** The journey of a scene of the journey's own scenario (journey.ink): it runs in every city of the journey. */
  journeyId: id.optional(),
  /** The landmark whose visit it is met at (a place file's scene at another moment, stage 4: none). */
  landmarkId: id.optional(),
  titleJa: japaneseText,
  descriptionJa: japaneseText,
  storyId,
  // One option per choice of the story, in any number (decision 41); a place file's talk may have none (stage 3a).
  options: z.array(optionSchema),
  repeatable: z.boolean().optional(),
  /** The item its `# on_done: item` gives, when it gives one. */
  completionItemId: id.optional(),
  sources: z.array(quizQuestionSchema.shape.sources.element),
}).strict();
const encounterCatalogObject = z.object({
  schemaVersion: z.literal(1),
  items: z.array(z.object({
    id, cityId: id, nameJa: japaneseText, descriptionJa: japaneseText,
    /**
     * `"journey"`: an item carried through the journey (the item design §2.2): obtained in its city, kept on
     * departing, and held, given and used in the journey's later cities too. Without it, the item stays in its city.
     * Not changed after publishing (a save holding it may then be refused).
     */
    carry: z.literal("journey").optional(),
    /**
     * What is written on the item (a note's lines), shown in order under its description when the item is opened.
     * A line written as `{ textJa, when }` shows only while its condition holds (a line added later in the story).
     */
    linesJa: z.array(z.union([japaneseText, z.object({ textJa: japaneseText, when: conditionSchema }).strict()])).min(1).optional(),
    /** Icon among the held items (a served file such as assets/items/x.svg); a generic icon otherwise. */
    iconPath: z.string().regex(/^assets\/(?!.*(?:^|\/)\.\.(?:\/|$))[a-zA-Z0-9_./-]+\.(?:png|webp|svg)$/).optional(),
  }).strict()),
  encounters: z.array(encounterSchema),
}).strict();
/** The encounter catalog the game reads: each encounter has its city or (a journey's scene) its journey, never both. */
export const encounterCatalogSchema = encounterCatalogObject.superRefine((catalog, context) => {
  catalog.encounters.forEach((event, index) => {
    if ((event.cityId === undefined) === (event.journeyId === undefined))
      context.addIssue({ code: "custom", message: "An encounter has its city (cityId, or its landmark's) or, a journey's scene, its journey", path: ["encounters", index, "cityId"] });
  });
});
const encounterInputSchema = encounterSchema.extend({
  cityId: id.optional(),
  descriptionJa: japaneseText.optional(),
  sources: quizQuestionSchema.shape.sources.optional(),
  options: z.array(optionSchema).optional(),
});
/**
 * The catalog an author writes: its items. Its `encounters` stay empty (an encounter is a scene of a place file: content:build
 * adds one for each; the catalog form with a quiz and a lottery was removed on 2026-12-07, docs/17 stage 1).
 */
export const encounterCatalogInputSchema = encounterCatalogObject.extend({
  encounters: z.array(encounterInputSchema),
});
export function normalizeEncounterCatalog(
  value: unknown,
  landmarks: readonly { id: string; cityId: string }[],
): EncounterCatalog {
  const input = encounterCatalogInputSchema.parse(value);
  return encounterCatalogSchema.parse({ ...input, encounters: input.encounters.map((event) => ({
    ...event,
    cityId: event.cityId ?? landmarks.find((landmark) => landmark.id === event.landmarkId)?.cityId,
    descriptionJa: event.descriptionJa ?? event.titleJa,
    sources: event.sources ?? [],
    options: event.options ?? [1, 2, 3].map((index) => ({ id: `choice_${index}` })),
  })) });
}
export type EncounterCatalog = z.infer<typeof encounterCatalogSchema>;
export type EncounterDefinition = z.infer<typeof encounterSchema>;
