import { z } from "zod";
import { storyFrameSchema } from "../story/runtime";

const roll = z.number().int().min(0).max(9999);
/** A reaction ticket (romance-random.ts RomanceRollTicket): the roll of the reaction and of each axis' change. */
export const romanceTicketSchema = z.object({ reaction: roll, affection: roll, trust: roll, spark: roll }).strict();

/** A scene's quiz answer (its `::: quiz` blocks, in order; docs/17 stage 2). */
export const sceneAnswerSchema = z.object({
  questionId: z.string().min(1),
  optionId: z.string().min(1),
  correct: z.boolean(),
}).strict();
export type SceneAnswer = z.infer<typeof sceneAnswerSchema>;

/** A scene's reasoning quiz (`-> reasoning ->`), from its first stop on: the clues chosen, shown, and whether the claim was pressed. */
export const sceneReasoningStateSchema = z.object({
  selectedClueIds: z.array(z.string().min(1)).max(2),
  submittedClueIds: z.array(z.string().min(1)).max(2),
  pressed: z.boolean(),
  status: z.enum(["selecting", "incorrect", "accepted"]),
}).strict();
export type SceneReasoningState = z.infer<typeof sceneReasoningStateSchema>;

/**
 * An inserted scene of a place file in progress (a bare `# scene`; scene-effects.ts). Where it goes on from is
 * the moment record (state.occasion; stage 3b), not the scene.
 */
export const activeSceneSchema = z.object({
  sceneId: z.string().min(1),
  runId: z.string().min(1),
  contentHash: z.string().min(1),
  storyId: z.string().min(1),
  storyHash: z.string().min(1),
  storyState: z.string().min(1),
  frame: storyFrameSchema,
  /**
   * The choices made so far, in order, with the result of each `# profile:` choice and its chance in percent (Debug shows it; decision
   * 39). A free choice is `_<index>`; each return from a quiz's, the reasoning's or the observation's call is `_call` (Ink counts it as
   * a choice).
   */
  chosen: z.array(z.object({ optionId: z.string().min(1), result: z.enum(["positive", "negative"]).optional(),
    chance: z.number().min(0).max(100).optional() }).strict()),
  /**
   * The reaction tickets of the scene's `# profile:` choices (docs/17 stage 4a), drawn as it starts, one for each such option in the
   * order the scene table lists them: a choice reads its option's, so reading the scene again draws nothing anew.
   */
  tickets: z.array(romanceTicketSchema).optional(),
  /**
   * The outcome of a `# confession` scene (docs/17 stage 4a), fixed from the relationship as it starts (never random) and passed to
   * Ink as `confession_result`; recorded as the scene ends unless a `# withhold` choice was chosen.
   */
  confession: z.enum(["accepted", "deferred", "rejected"]).optional(),
  /** The scene's quiz answers so far (docs/17 stage 2; scene-quiz.ts). */
  answers: z.array(sceneAnswerSchema).optional(),
  /**
   * Where the scene waits at a call of its frame (scene-quiz.ts): a quiz's question, its answer's explanation (the answer is
   * passed to Ink as the player goes on), the reasoning quiz's evidence, or its landmark's observation (`-> observe ->`; docs/17
   * stage 3a).
   */
  call: z.enum(["question", "feedback", "reasoning", "observe"]).optional(),
  /** The reasoning quiz's evidence, from its first stop on. */
  reasoning: sceneReasoningStateSchema.optional(),
}).strict();

export type ActiveScene = z.infer<typeof activeSceneSchema>;
