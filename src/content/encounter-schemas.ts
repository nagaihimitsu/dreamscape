import { z } from "zod";
import { contentId as id } from "./content-id";
import { japaneseText } from "./schemas";
import { conditionSchema } from "./condition-schemas";

/**
 * The item catalog (`encounters/catalog.json`: the items registered in Ink's `::: item` blocks). Its encounters are no longer
 * listed: an encounter is an inserted scene of the scene table (scenes.json; docs/17 stage 1-2), which the game reads directly.
 */
export const encounterCatalogSchema = z.object({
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
}).strict();
export type EncounterCatalog = z.infer<typeof encounterCatalogSchema>;
