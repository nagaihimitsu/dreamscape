import { z } from "zod";
import { storyFrameSchema } from "../story/runtime";

/**
 * An inserted scene of a place file in progress (`# scene: talk` / `encounter`; scene-effects.ts). Where it goes on from is
 * the moment record (state.occasion; stage 3b), not the scene.
 */
export const activeEncounterSchema = z.object({
  encounterId: z.string().min(1),
  runId: z.string().min(1),
  contentHash: z.string().min(1),
  storyId: z.string().min(1),
  storyHash: z.string().min(1),
  storyState: z.string().min(1),
  frame: storyFrameSchema,
  /** The choices made so far, in order, with the result of each `# profile:` choice (its roll drawn when it was chosen; decision 39). */
  chosen: z.array(z.object({ optionId: z.string().min(1), result: z.enum(["positive", "negative"]).optional(),
    roll: z.number().int().min(0).max(9999).optional() }).strict()),
}).strict();

export type ActiveEncounter = z.infer<typeof activeEncounterSchema>;
