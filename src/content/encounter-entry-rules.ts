import { z } from "zod";
import { contentId as id } from "./content-id";
import { conditionSchema } from "./condition-schemas";

/**
 * The encounter's place at its landmark's visit (the unified event design, stage 1): a negative
 * number before the main part (guide, observation, battle), a positive one after it (from the
 * battle result's 「街歩きへ」), "after observe" while observing (as an encounter without it);
 * smaller numbers first, the same priority in the order of the story files' names.
 */
export const visitPrioritySchema = z.union([
  z.number().int().safe().refine((value) => value !== 0, "Priority 0 is the main part itself: write a negative or positive number"),
  z.literal("after observe"),
  // After the visit's guide or battle (stage 3b): only when that part ran in this visit.
  z.literal("after guide"),
  z.literal("after battle"),
  // After a date (before the 「交際開始」 screen) and after an arrival's logo (stage 4).
  z.literal("after date"),
  z.literal("after logo"),
  // After a tour leg's narration, before the leg moves the party (the in-car encounter; tour stage 3).
  z.literal("after leg"),
]);
export type VisitPriority = z.infer<typeof visitPrioritySchema>;
/**
 * When an inserted scene of a place file runs (content:build writes one rule for each, from its head tags `# priority:` and
 * `# when:`/`# until:`; scripts/scene-table.ts insertedSceneEncounter). An author writes none (the JSON form with its own moment
 * and a quiz after the landmark's battle was removed on 2026-12-07, docs/17 stage 1).
 */
const ruleSchema = z.object({
  encounterId: id,
  priority: visitPrioritySchema.optional(),
  /** When the encounter can be met (src/content/condition-schemas.ts); without it, always. */
  when: conditionSchema.optional(),
}).strict();

export const encounterEntryRulesSchema = z.object({
  schemaVersion: z.literal(2),
  entries: z.array(ruleSchema),
}).strict().superRefine(({ entries }, context) => {
  const ids = entries.map((entry) => entry.encounterId);
  if (new Set(ids).size !== ids.length)
    context.addIssue({ code: "custom", message: "Duplicate encounter entry rule" });
});

export type EncounterEntryRules = z.infer<typeof encounterEntryRulesSchema>;
export type EncounterEntryRule = EncounterEntryRules["entries"][number];
