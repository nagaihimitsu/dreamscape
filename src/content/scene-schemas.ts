import { z } from "zod";
import { contentId as id } from "./content-id";
import { conditionSchema, RELATIONSHIP_AXES } from "./condition-schemas";
import { battleQuestionSchema, quizQuestionSchema } from "./schemas";
import { STORY_FILE_PATTERN } from "./story-address";
import { japaneseText } from "./text-language";

/**
 * The scene list content:build writes (`generated/scenes.json`; the unified event design,
 * stage 3a, 3.3): every scene the head tags of the place files describe. Each scene keeps its choices' effects by
 * option ID (the game applies them before passing the choice to Ink) and what it does when it
 * is done.
 * Light module (zod only): the runtime parses the generated file with it.
 */

const signed = z.number().int().safe();
export const SCENE_KINDS = ["scene", "guide", "battle", "date", "epilogue"] as const;
export type SceneKind = (typeof SCENE_KINDS)[number];
/** Kinds the game places at a moment (差し込み); the others are main parts (a catalog points at them, or a tour leg's narration). */
export const INSERTED_KINDS: readonly SceneKind[] = ["scene"];
/**
 * The moments a reasoning quiz can be placed at (時点のクイズ, 2026-11-18: a battle knot's `# at:`): its city's departure and its
 * epilogue, both after the finale. The others stay closed until a quiz open there is shown to save and resume (content:build stops them).
 */
export const MOMENT_QUIZ_MOMENTS = ["depart", "epilogue"] as const;

/**
 * Whether the scene runs as a turn of its moment: an inserted scene, or a battle whose knot says `# at:` (a moment quiz, 時点のクイズ;
 * 2026-11-18). INSERTED_KINDS keeps its meaning (the scenes a bare `# scene` writes).
 */
export const runsAtMoment = (scene: Pick<SceneEntry, "kind" | "at">): boolean =>
  INSERTED_KINDS.includes(scene.kind) || (scene.kind === "battle" && scene.at.length > 0);

/** The battle a moment quiz plays (the battle its catalog points at it as), if the scene is one. */
export const momentQuizBattle = (scene: Pick<SceneEntry, "kind" | "at" | "main">): string | undefined =>
  scene.kind === "battle" && scene.at.length > 0 && scene.main && "battle" in scene.main ? scene.main.battle : undefined;

/** Fixed relationship changes (`# rel: affection +1, trust -1`): whole numbers, any size (rev. 5). */
export const relationshipDeltaSchema = z.object(Object.fromEntries(RELATIONSHIP_AXES.map((axis) => [axis, signed.optional()])) as
  Record<(typeof RELATIONSHIP_AXES)[number], z.ZodOptional<typeof signed>>).strict();
export type RelationshipDelta = z.infer<typeof relationshipDeltaSchema>;

/**
 * A moment of `# at:` (2.3). Stage 3: `visit <landmark>`, `visit any` (any landmark of the scene's city) and
 * `place <place>` (the visits of the landmarks at that transport place, and from stage 4 its dates and finale too).
 * Stage 4: `date <date>`, `finale <city>`, `epilogue <city>`, `depart <city>` (opens only when the city has a next
 * city), `arrive <city>` (the first city's is the opening), `hotel` (`any`: the scene's city's hotel) or `hotel <place>`,
 * `trip <mode>` (`walk` for walking; `from <place>`, `to <place>` narrow it) and `ticket <place>` (the ticket counter
 * of an admission there). Tour stages 2b and 3: `tour <tour> <step>`, a step of a tour (a leg: the scenes before its move,
 * the narration and the in-car talk among them, and after it; an event step: before and after its visit). 2026-11-26: `shop <shop>`, a city's shop
 * (shop/catalog.json): its scenes run, in priority order, when the party goes in from free time (no main part).
 */
export const sceneAtSchema = z.union([
  z.object({ visit: id }).strict(),
  z.object({ place: id }).strict(),
  z.object({ date: id }).strict(),
  z.object({ finale: id }).strict(),
  z.object({ epilogue: id }).strict(),
  z.object({ depart: id }).strict(),
  z.object({ arrive: id }).strict(),
  z.object({ hotel: id }).strict(),
  z.object({ trip: id, from: id.optional(), to: id.optional() }).strict(),
  z.object({ ticket: id }).strict(),
  z.object({ tour: id, step: id }).strict(),
  z.object({ shop: id }).strict(),
  /**
   * `scene <scene>` (docs/17 stage 2b): around a scene the map or a `# then: <scene>` starts (a scene without `# at:`), before it
   * by a negative priority and after it by a positive one.
   */
  z.object({ scene: id }).strict(),
]);
export type SceneAt = z.infer<typeof sceneAtSchema>;
/**
 * The main parts an inserted scene may follow (`# priority: after <part>`): a visit's guide, observation and battle, a finale's battle
 * and a date. (An arrival's city-name logo is passed by number: its negative scenes come before it, the positive after; docs/17 1-3.)
 */
export const AFTER_PARTS = ["guide", "observe", "battle", "date"] as const;
export type AfterPart = (typeof AFTER_PARTS)[number];

/**
 * `# then: move <place> [by <mode>]` / `# then: epilogue` / `# then: <scene>`: where the game goes right after the scene ends
 * (stage 3b; docs/17 stage 2b: on to another scene of the city, one without `# at:`, with its own `# at: scene` scenes around it).
 */
export const sceneThenSchema = z.union([
  z.object({ move: id, by: id.optional() }).strict(),
  z.object({ epilogue: z.literal(true) }).strict(),
  z.object({ scene: id }).strict(),
]);
export type SceneThen = z.infer<typeof sceneThenSchema>;

/** One choice's tags (3.1 「選択肢の札」), by its `# option:` ID. */
export const sceneOptionSchema = z.object({
  id,
  /** The knot the choice is written in: the scene's own knot, or a helper knot it calls. */
  knot: id,
  /** `# requires:` (all must hold; the choice is hidden otherwise, decision 43). */
  requires: z.array(conditionSchema).optional(),
  give: z.object({ item: id, to: id }).strict().optional(),
  use: id.optional(),
  rel: relationshipDeltaSchema.optional(),
  /** `# money: -300` / `+500`: the sum of the choice's lines. */
  money: signed.optional(),
  set: z.array(id).optional(),
  /** `# clue: <clue ID>` (2026-11-18): the clues of tourism/catalog.json the choice records in 手がかり帳 (heard in conversation). */
  clues: z.array(id).optional(),
  /** `# outfit: <outfit ID>` (2026-11-26): the party gets that outfit (bought with the choice's `# money:`, or given); hidden once owned. */
  outfit: id.optional(),
  /** `# item: <item ID>` (2026-11-27): the items the choice gives (held from then on; one recorded already stays as it is). */
  items: z.array(id).optional(),
  memory: z.array(id).optional(),
  /** `# profile:` (docs/03 「噛み合い」): the reaction profile the choice resolves with. */
  profile: id.optional(),
  /** Today's date effect (`# effect:`), for the dates not moved to tags. */
  effect: id.optional(),
  /** `# later` (「また今度」): the scene ends seen, not done. */
  later: z.literal(true).optional(),
  /**
   * `# withhold` (告白を見送る; 2026-11-20 user decision): a choice of a confession date's own knot that does not confess.
   * The date ends played (a memory like any date; a confession date is not played twice) but decides nothing: the
   * confession status stays as it was. Only a confession date (kind confession) takes it (content:build).
   */
  withhold: z.literal(true).optional(),
  /** `# clear` (docs/17 stage 2b): choosing it clears the scene's city (as `# on_done: clear`, but only on this choice). */
  clear: z.literal(true).optional(),
  then: sceneThenSchema.optional(),
}).strict();
export type SceneOption = z.infer<typeof sceneOptionSchema>;

/** What the scene does when it is done (`# on_done:`; a main part: the first time it is finished). */
export const sceneDoneSchema = z.object({
  items: z.array(id).optional(),
  use: z.array(id).optional(),
  set: z.array(id).optional(),
  /** `# on_done: clue <clue ID>` (2026-11-18): the clues the scene records in 手がかり帳 when it is done. */
  clues: z.array(id).optional(),
  rel: relationshipDeltaSchema.optional(),
  money: signed.optional(),
  /** `# on_done: count <name>` (docs/17 stage 2b): adds one to the count of that name each time the scene is done; `count <name> >= N` reads it. */
  counts: z.array(id).optional(),
  /** `# on_done: clear` (docs/17 stage 2b): the scene's city is cleared when it is done (the party may depart from it). */
  clear: z.literal(true).optional(),
}).strict();
export type SceneDone = z.infer<typeof sceneDoneSchema>;

/** Which main part a main scene is (a catalog points at it). */
export const sceneMainSchema = z.union([
  z.object({ guide: id }).strict(),
  z.object({ battle: id }).strict(),
  z.object({ date: id }).strict(),
  z.object({ epilogue: id }).strict(),
]);
export type SceneMain = z.infer<typeof sceneMainSchema>;

const uniqueClueIds = z.array(id).refine((ids) => new Set(ids).size === ids.length, "A clue is named once");
/**
 * A scene's reasoning quiz (推理クイズ; docs/17 stage 2): its `-> reasoning ->` stop, the data file's `reasoning` of the scene
 * (`scenes`, by its ID): B (`contradiction`) shows one clue against the claim, C (`connection`) joins two. The claim is the
 * helper knot `<scene>_claim` (the press `<scene>_press`); `roundIndex` is how many of its quizzes come before the stop (the
 * build reads it from the knot: its quiz blocks before `-> reasoning ->`).
 */
export const sceneReasoningDataSchema = z.discriminatedUnion("kind", [
  z.object({ kind: z.literal("contradiction"), caseClueIds: uniqueClueIds.min(3).max(5), correctClueIds: uniqueClueIds.length(1) }).strict(),
  z.object({ kind: z.literal("connection"), caseClueIds: uniqueClueIds.min(3).max(5), correctClueIds: uniqueClueIds.length(2) }).strict(),
]).refine((reasoning) => reasoning.correctClueIds.every((clueId) => reasoning.caseClueIds.includes(clueId)),
  "Correct evidence must be available in the case materials (correctClueIds in caseClueIds)");
export type SceneReasoningData = z.infer<typeof sceneReasoningDataSchema>;
export const sceneReasoningSchema = z.intersection(sceneReasoningDataSchema, z.object({ roundIndex: z.number().int().nonnegative() }));
export type SceneReasoning = z.infer<typeof sceneReasoningSchema>;

export const sceneEntrySchema = z.object({
  /** The knot's name. */
  id,
  kind: z.enum(SCENE_KINDS),
  title: z.string().min(1).optional(),
  /** The scene's city: the city its head names, or of the folder it is written in. None for a scene of the journey (`journeyId`). */
  cityId: id.optional(),
  /**
   * A scene of the journey's own scenario (journey.ink at its content folder's root) that names no city (`visit any`, `hotel any`,
   * a `trip` that names no place): it runs in every city of this journey, as a scene of the city the party is in
   * (docs/16_SCENARIO_FORMAT.md, stage 4a-2). A scene has a city or a journey, never both.
   */
  journeyId: id.optional(),
  /** Where the scene starts: its story file and, in a place file, its knot. */
  story: z.object({ storyId: z.string().regex(STORY_FILE_PATTERN), knot: id.optional() }).strict(),
  main: sceneMainSchema.optional(),
  /**
   * `# at:` (2.3): the moments the scene runs at (several are allowed: it runs at any of them); a
   * moment quiz (a battle's knot with `# at:`, 2026-11-18): its departure or epilogue.
   */
  at: z.array(sceneAtSchema),
  /** `# priority:` (an inserted scene, a moment quiz): a whole number, or after one main part of its moment. */
  priority: z.union([signed, z.literal("after guide"), z.literal("after observe"), z.literal("after battle"), z.literal("after date")]).optional(),
  /** The scene's place in its file (the same priority runs in written order, then by file name). */
  order: z.number().int().nonnegative(),
  repeat: z.enum(["once", "always"]),
  people: z.array(id),
  /** Every `# when:` and none of the `# until:` (an inserted scene's and a moment quiz's: read when its turn comes). */
  when: conditionSchema.optional(),
  options: z.array(sceneOptionSchema),
  done: sceneDoneSchema,
  then: sceneThenSchema.optional(),
  /** `# sources: none` (B4: a production journey's scene says it states no real fact, or lists sources in its scene JSON). */
  sources: z.enum(["none", "listed"]).optional(),
  /**
   * The scene's quiz (docs/17 stage 2): its `::: quiz` blocks in order (each `-> quiz(n) ->` asks the n-th), each with the
   * sources a data file gives under the question's ID. Asked in the scene's talk; `quiz_score` reads the right answers.
   */
  quiz: z.array(battleQuestionSchema).min(1).optional(),
  /** Its reasoning quiz (`-> reasoning ->`; sceneReasoningSchema). */
  reasoning: sceneReasoningSchema.optional(),
  /** The `cond("…")` texts the scene and its helper knots read. */
  conds: z.array(z.string()),
  /** The scene's knot and every knot it calls (helper knots), for the fingerprint. */
  knots: z.array(id),
  /** Changes when the scene's knots, the declarations or its data change (a save inside it is then refused). */
  fingerprint: z.string().min(1),
}).strict().refine((scene) => (scene.cityId === undefined) !== (scene.journeyId === undefined),
  { message: "A scene has its city (cityId) or, a scene of the journey's scenario, its journey (journeyId)", path: ["cityId"] });
export type SceneEntry = z.infer<typeof sceneEntrySchema>;

export const generatedScenesSchema = z.object({
  scenes: z.array(sceneEntrySchema),
}).strict();
export type GeneratedScenes = z.infer<typeof generatedScenesSchema>;

/**
 * The clues some scene gives (2026-11-18): a choice's `# clue:` or a head's `# on_done: clue`. One set for every reader:
 * the save check accepts such a clue without its landmark's visit (tourism.ts clueRecordAllowed), and 手がかり帳 shows it as
 * heard in conversation (「会話で聞いた」) rather than observed. A clue's `kind` stays its form (a hotspot or a document card).
 */
export function sceneGivenClues(list: readonly Pick<SceneEntry, "options" | "done">[]): Set<string> {
  return new Set(list.flatMap((scene) => [...(scene.done.clues ?? []), ...scene.options.flatMap((option) => option.clues ?? [])]));
}

/**
 * The story state an author declares (`progression/story.json`, 3a): flags (物語の状態; set by
 * `# set:` in any city's scene, read by `flag <id>`), people (`# person:`, read by `met <id>`;
 * the given-to of `# give:`) and named conditions (`condition <name>`: or, at least, nesting). A person's optional
 * `descriptionJa` is shown under the name in 旅の記録's 「出会った人」 once the person is met (2026-11-11 user decision).
 */
const text = z.string().trim().min(1);
/** A self-introduction on the SNS: one to three lines in the person's own voice (the names set as `{heroine_name}`). */
const snsIntroSchema = z.array(japaneseText).min(1).max(3);
/**
 * A person on the SNS (2026-11-26 user decisions; authoring/SNS_PLAN.md): `introJa`, their own self-introduction (without
 * it, the page shows their name and the heroine's note only); `hidden`, never on the SNS (a voice on the phone, an
 * immigration officer: everyone else with a portrait is); `iconCostume`, the outfit of their portrait (characters.json
 * `costumes`) their icon shows, else the basic one. A person without a portrait (`characterId`) is never on the SNS.
 */
export const snsProfileSchema = z.object({
  introJa: snsIntroSchema.optional(),
  hidden: z.literal(true).optional(),
  iconCostume: id.optional(),
}).strict();
export const storyStateCatalogSchema = z.object({
  schemaVersion: z.literal(1),
  flags: z.array(z.object({ id, noteJa: text.optional() }).strict()).default([]),
  /**
   * `descriptionJa`: a line about the person in 旅の記録's 出会った人; `characterId`: the portrait
   * (presentation/characters.json) that stands for the person in a scene with their `# person:`,
   * and from their own lines (`# speaker: <person ID>`) in any scene (speakingPerson); `titleJa`: their role, shown with
   * the name on the name plate of a `# cutin: name` line (nameCutIn); `callJa`: what the lines call them until they give
   * their name (老人, 宿の娘; 2026-11-27), shown on the plate of their lines with `# unnamed` (speakerPlate). One person, one
   * ID, before and after the name.
   */
  people: z.array(z.object({
    id, cityId: id, nameJa: text, callJa: japaneseText.optional(), titleJa: japaneseText.optional(), descriptionJa: japaneseText.optional(),
    characterId: id.optional(),
    /** The person on the SNS (2026-11-26; authoring/SNS_PLAN.md): see snsProfileSchema. */
    sns: snsProfileSchema.optional(),
  }).strict()).default([]),
  conditions: z.record(id, conditionSchema).default({}),
  /**
   * The heroine on the SNS, by journey ID (2026-11-26): her self-introduction and icon outfit on her own page, as a person's
   * `sns` (`hidden` is not hers). A journey folder writes only its own key.
   */
  heroineSns: z.record(id, z.object({ introJa: snsIntroSchema.optional(), iconCostume: id.optional() }).strict()).default({}),
}).strict();
export type StoryStateCatalog = z.infer<typeof storyStateCatalogSchema>;

/**
 * The scene JSON (`scenes/catalog.json`, 3.7): what tags cannot say, by scene ID. Stage 3a
 * reads `sources` (B4); an encounter's quiz stays a catalog encounter's (encounters/catalog.json).
 */
export const sceneDataCatalogSchema = z.object({
  schemaVersion: z.literal(1),
  scenes: z.array(z.object({ id, sources: z.array(quizQuestionSchema.shape.sources.element).min(1).optional(),
    /** The scene's reasoning quiz: its case file and answer (sceneReasoningDataSchema; docs/17 stage 2). */
    reasoning: sceneReasoningDataSchema.optional() }).strict()
    .refine((item) => item.sources !== undefined || item.reasoning !== undefined, "A scene's item gives its sources or its reasoning")).default([]),
}).strict();
