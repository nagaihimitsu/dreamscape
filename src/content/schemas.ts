import { ECONOMY_LEVELS, type EconomyLevel } from "./difficulty-names";
import { z } from "zod";
import { contentId as id } from "./content-id";
import { confessionThresholdsSchema } from "./journey-catalog";
import { conditionSchema } from "./condition-schemas";
import { storyAddressSchema } from "./story-address";
import { imageRegionSchema } from "./tourism-schemas";

const text = z.string().trim().min(1);
const version = z.literal(1);
/** The fields and values of a date validation context, whatever their order. */
const validationContextKey = (context: object) =>
  JSON.stringify(Object.entries(context).sort(([a], [b]) => a.localeCompare(b)));

export const dateSchema = z
  .object({
    id,
    /**
     * `answer` (2026-11-13): her answer to a deferred confession, where she speaks first (needsDeferred). Like a
     * confession, its outcome is fixed when it starts from the relationship state (decidesConfession), but never a deferral.
     */
    kind: z.enum(["normal", "special", "confession", "reassurance", "answer"]).default("normal"),
    chapterId: id,
    titleJa: text,
    descriptionJa: text.default("ふたりで旅先を訪ねます。"),
    /**
     * After the date (2026-11-19 user decision), like an episode's clear title and record: 前回までのあらすじ shows them
     * when this date was the thing finished last (save `recapId`). `{player_name}`・`{heroine_name}` take the names
     * set. Optional: without them the recap shows `titleJa` and `descriptionJa`.
     */
    clearTitleJa: text.optional(),
    clearDescriptionJa: text.optional(),
    minRomanceStage: z.number().int().min(1).max(4).default(1),
    storyId: storyAddressSchema,
    /** When the date opens (src/content/condition-schemas.ts); without it the date has no progress condition. */
    when: conditionSchema.optional(),
    /** When the date is over for good, even if it was unlocked: a true `until` closes it. */
    until: conditionSchema.optional(),
    /**
     * The writer's hint (2026-11-13; also a date knot's head `# hint:`): while `when` does
     * not hold yet and Debug mode is on, free time's row shows the date as a locked card with these words (date-rules.ts
     * hintedLockedDates; players never see it: the date joins the row once it opens).
     */
    hintJa: text.optional(),
    destinationId: id.optional(),
    allowAfterEnding: z.boolean().optional(),
    rewardOnlyOnce: z.boolean().default(true),
    backgroundId: id,
    minAffection: z.number().int().nonnegative().default(0),
    repeatable: z.boolean().default(false),
    recovery: z.boolean().optional(),
    needsDeferred: z.boolean().default(false),
    choiceCount: z.number().int().min(0).default(2),
    effectCount: z.number().int().min(0).default(2),
    validationContexts: z
      .array(
        z
          .object({
            romanceStage: z.number().int().min(1).max(4),
            confessionReady: z.boolean(),
            confessionResult: z.enum(["accepted", "deferred", "rejected"]).optional(),
            memoryId: id.optional(),
            memoryIds: z.array(id).optional(),
            endingReached: z.boolean().optional(),
          })
          .strict(),
      )
      .min(1)
      // Each context is validated in full; a repeated one only costs build time.
      .refine(
        (contexts) => new Set(contexts.map(validationContextKey)).size === contexts.length,
        "Duplicate validation context",
      )
      .default([{ romanceStage: 1, confessionReady: false }]),
  })
  .strict()
  .transform((date) => ({
    ...date,
    allowAfterEnding: date.allowAfterEnding ?? (date.kind === "normal"),
  }))
  .refine(
    (date) => date.kind === "normal" || !date.destinationId,
    "Destinations are for normal dates",
  )
  .refine(
    (date) => date.kind !== "answer" || date.needsDeferred,
    "Her answer (kind answer) answers a deferral: it needs needsDeferred: true",
  );

/**
 * The dates whose outcome is the confession status, fixed when they start from the relationship state (never random, no
 * `# profile:`, the 「交際開始」 screen after an acceptance): a confession, and her answer to a deferred one (`answer`).
 */
export const decidesConfession = (date: { kind: string }): boolean => date.kind === "confession" || date.kind === "answer";

export const dateCatalogSchema = z
  .object({ schemaVersion: version, dates: z.array(dateSchema).min(1) })
  .strict();
export const effectSchema = z
  .object({
    id,
    affectionDelta: z.number().int(),
    trustDelta: z.number().int().optional(),
    sparkDelta: z.number().int().optional(),
    responseProfileId: id.optional(),
    memoryId: id.optional(),
    outcome: z.enum(["accepted", "deferred", "rejected"]).optional(),
  })
  .strict();
export const effectCatalogSchema = z
  .object({ schemaVersion: version, effects: z.array(effectSchema).min(1) })
  .strict();

const deltaRangeSchema = z.tuple([z.number().int(), z.number().int()])
  .refine(([min, max]) => min <= max, "Delta range minimum exceeds maximum");
const deltaRangesSchema = z.object({
  affection: deltaRangeSchema,
  trust: deltaRangeSchema,
  spark: deltaRangeSchema,
}).strict();
export const responseProfileSchema = z.object({
  id,
  baseChance: z.number().min(0).max(100),
  minChance: z.number().min(0).max(100),
  maxChance: z.number().min(0).max(100),
  relationshipWeights: z.object({
    affection: z.number().min(0).max(1),
    trust: z.number().min(0).max(1),
    spark: z.number().min(0).max(1),
  }).strict(),
  chancePerRelationshipPoint: z.number().nonnegative(),
  positive: deltaRangesSchema,
  negative: deltaRangesSchema,
}).strict().refine(({ minChance, baseChance, maxChance }) =>
  minChance <= baseChance && baseChance <= maxChance,
  "Expected minChance <= baseChance <= maxChance");
export const responseProfileCatalogSchema = z.object({
  schemaVersion: version,
  profiles: z.array(responseProfileSchema).min(1),
}).strict();
export const citySchema = z
  .object({
    schemaVersion: version,
    id,
    nextCityId: id.optional(),
    /**
     * The city of the same journey the party may go to from here at any time and come back from at any time (行き来できる
     * 都市, 2026-11-29 user decision: エジプト編's Luxor from Cairo). Written on the city they come back to; neither city has
     * a nextCityId (scripts/city-links.ts). The items stay held both ways; the journey ends in this city.
     */
    roundTripCityId: id.optional(),
    countryCode: z.string().length(2),
    nameJa: text,
    themeJa: text,
    landmarkIdsPlanned: z.array(id),
    productionStatus: z.enum(["prototype", "complete"]),
    /**
     * The free-time backdrop: a tourism asset of the same journey (content:build
     * checks it). Absent, or a placeholder asset, shows the plain background
     * (src/content/city-backdrop.ts).
     */
    backdropAssetId: id.optional(),
    /**
     * Or the free-time backdrop as artwork made for Dreamscape: the served path
     * of an image of the same journey (its photos folders) that its
     * presentation/own-artwork.json lists (content:build checks both, and that a
     * city names backdropAssetId or backdropImagePath, not both). Shown as it is.
     */
    backdropImagePath: z.string()
      .regex(/^assets\/(?:[a-zA-Z0-9_-][a-zA-Z0-9_.-]*\/)*[a-zA-Z0-9_-][a-zA-Z0-9_.-]*\.(?:webp|png|jpe?g)$/)
      .optional(),
    /**
     * A moving version of that artwork (2026-11-25 user decision): the served path of a silent MP4 in the same
     * journey's public/ folder, played muted in a loop behind free time over backdropImagePath (its first frame,
     * shown while it loads and instead of it under reduced motion or データセーバー). content:build checks that the
     * file is served by the city's own journey and that the city has backdropImagePath.
     */
    backdropVideoPath: z.string()
      .regex(/^assets\/(?:[a-zA-Z0-9_-][a-zA-Z0-9_.-]*\/)*[a-zA-Z0-9_-][a-zA-Z0-9_.-]*\.mp4$/)
      .optional(),
  })
  .strict();
/**
 * The levels of the difficulty (2026-11-19): how tight money is. In their own file (difficulty-names.ts), which the title
 * reads before the game's files. (The quizzes' English levels went with the Japanese-only quizzes: docs/16 stage 4b.)
 */
export { ECONOMY_LEVELS, type EconomyLevel };
const difficultyLabel = z.object({ labelJa: text, descriptionJa: text }).strict();
const economyLevel = difficultyLabel.extend({
  /** The share of the journey's starting budget (rounded down); the tightest level still covers the main story at its cheapest. */
  budgetPercent: z.number().int().min(1).max(1000),
}).strict();
export const balanceSchema = z
  .object({
    schemaVersion: version,
    defaultPlayerName: text,
    defaultHeroineName: text,
    maxNameLength: z.number().int().min(1).max(100),
    /** The difficulty (2026-11-19 user decision; src/domain/difficulty.ts): how tight money is, chosen when a journey starts. */
    difficulty: z.object({
      economy: z.object({ relaxed: economyLevel, standard: economyLevel, tight: economyLevel }).strict(),
    }).strict(),
  })
  .strict();
export const presentationSchema = z
  .object({
    schemaVersion: version,
    ending: z
      .object({ titleJa: text, descriptionJa: text, buttonJa: text })
      .strict(),
    backgrounds: z.record(
      id,
      z
        .object({
          nameJa: text,
          captionJa: text,
          fallback: z.enum(["canal", "neutral"]).optional(),
          imagePath: z.string().regex(/^assets\/(?!.*\.\.)[a-zA-Z0-9_./-]+\.(?:png|webp|svg)$/).nullable().optional(),
          // Reuse the tourism image ledger, including its source and licence.
          imageAssetId: id.optional(),
          imagePosition: z.object({
            x: z.number().min(0).max(100),
            y: z.number().min(0).max(100),
          }).strict().optional(),
          /**
           * Where the background is (optional, 2026-11-13): a place on a city map of the same journey (`placeId`; named as
           * the screens name it, the hotel 「ホテル」) or a place not on the map (`placeJa`). While a story scene
           * shows the background, the header's place plate names it (src/features/journey/travel-labels.ts hudPlaceName).
           */
          placeId: id.optional(),
          placeJa: text.optional(),
        })
        .strict()
        .refine((background) => !(background.placeId && background.placeJa), "A background names its place by placeId or placeJa, not both"),
    ),
    emotions: z.record(id, text),
    memories: z.record(
      id,
      z.object({ titleJa: text, descriptionJa: text }).strict(),
    ),
  })
  .strict();

export type DateDefinition = z.infer<typeof dateSchema>;
export type EffectDefinition = z.infer<typeof effectSchema>;
export type Presentation = z.infer<typeof presentationSchema>;

export const progressionSchema = z
  .object({
    schemaVersion: version,
    stages: z
      .array(
        z
          .object({
            stage: z.number().int().min(1).max(4),
            minAffection: z.number().int().nonnegative(),
            minTrust: z.number().int(),
            minSpark: z.number().int(),
            minCompletedDates: z.number().int().nonnegative(),
            playerSuffix: z.string(),
          })
          .strict(),
      )
      .length(4),
    /** The confession's thresholds; a journey may set its own at a level of money (manifest `economyLevels`). */
    confession: confessionThresholdsSchema,
    // May be empty: a date without a matching callback uses fallbackMemoryCallbackJa.
    memoryCallbacks: z.array(z.object({ memoryId: id, textJa: text }).strict()),
    fallbackMemoryCallbackJa: text,
  })
  .strict();

// The language of these fields is a content:build warning, not a schema rule (text-language.ts).
export { japaneseText } from "./text-language";
import { japaneseText } from "./text-language";

/**
 * A quiz's question (docs/16 stage 4b, 2026-12-04 user decision): in Japanese only. The English version shows its English
 * (the journey's English table, en/; a question without it shows in Japanese).
 */
/** A source of a quiz question's explanation (a data file's `sources` lists a question's under its ID; docs/16 stage 4b-2). */
export const quizSourceSchema = z
  .object({
    publisher: text,
    title: text,
    url: z.url({ protocol: /^https$/ }),
    checkedAt: z.iso.date(),
    claimType: z.enum(["documented_fact", "interpretation", "legend"]),
    claimJa: japaneseText,
  })
  .strict();
/** A question's sources: one or more. */
export const quizSourcesSchema = z.array(quizSourceSchema).min(1);

export const quizQuestionSchema = z
  .object({
    id,
    questionJa: japaneseText,
    options: z
      .array(
        z
          .object({
            id: z.enum(["A", "B", "C"]),
            textJa: japaneseText,
          })
          .strict(),
      )
      .length(3),
    correctOptionId: z.enum(["A", "B", "C"]),
    hintJa: japaneseText,
    correctExplanationJa: japaneseText,
    incorrectExplanationJa: japaneseText,
    sources: quizSourcesSchema,
    difficulty: z.enum(["easy", "medium", "hard"]),
  })
  .strict();

/**
 * A scene quiz's question (a `::: quiz` block; docs/17 stage 2): the heroine's optional lines by its quiz card and the optional
 * reveal on the landmark photo under its explanation.
 */
export const sceneQuestionSchema = quizQuestionSchema.extend({
  /** The hint in her own words, shown in place of hintJa as her whisper. */
  hintHeroineJa: japaneseText.optional(),
  /** Her short line beside the explanation of a right answer. */
  heroineCorrectJa: japaneseText.optional(),
  /**
   * A part of a landmark photo that the answer's feedback zooms toward and outlines (fractions of the photo, as an
   * observation hotspot's region; the photo is reveal_photo:'s, else the landmark's). content:build checks the photo.
   */
  revealRegion: imageRegionSchema(
    "写真の種明かしの範囲（クイズの欄の reveal: x y 幅 高さ）が写真の外にはみ出しています。x + 幅 と y + 高さ を1以下にしてください" +
    "（Reveal region exceeds image bounds）",
  ).optional(),
  /**
   * The photo of the reveal (2026-11-30): one of a landmark's observation photos (its imageAssetId and
   * observationImageAssetIds; content:build checks it), only with a revealRegion. Without it, the landmark's imageAssetId.
   */
  revealImageAssetId: id.optional(),
  /** A one-line caption under the reveal (shown only with a revealRegion). */
  revealCaptionJa: japaneseText.optional(),
});

export type QuizQuestion = z.infer<typeof quizQuestionSchema>;
export type SceneQuestion = z.infer<typeof sceneQuestionSchema>;
