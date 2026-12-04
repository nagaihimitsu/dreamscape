import { z } from "zod";
import * as content from "../src/content/schemas";
import { characterCatalogSchema } from "../src/content/character-assets";
import { dateDestinationsSchema } from "../src/content/date-destinations";
import { dialogueExpressionCatalogSchema } from "../src/content/dialogue-expressions";
import { dialogueReactionCatalogSchema } from "../src/content/dialogue-reactions";
import { encounterEntryRulesSchema } from "../src/content/encounter-entry-rules";
import { encounterCatalogInputSchema } from "../src/content/encounter-schemas";
import { journeyCatalogSchema } from "../src/content/journey-catalog";
import { journeySchema } from "../src/content/journey-schemas";
import { learningDetailsSchema } from "../src/content/learning-details";
import { learningCatalogSchema } from "../src/content/learning-schema";
import { glossaryCatalogSchema } from "../src/content/glossary";
import { localWordsCatalogSchema } from "../src/content/local-words";
import { ownArtworkCatalogSchema } from "../src/content/own-artwork-schema";
import { sceneDataCatalogSchema, storyStateCatalogSchema } from "../src/content/scene-schemas";
import { soundCatalogSchema } from "../src/content/sounds";
import { shopCatalogSchema } from "../src/content/shop";
import { musicCatalogSchema } from "../src/content/music";
import { ambienceCatalogSchema } from "../src/content/ambience";
import { tourSchema } from "../src/content/tour-schemas";
import { tourismCatalogSchema } from "../src/content/tourism-schemas";
import { travelCatalogSchema, travelSettingsSchema } from "../src/content/travel-schemas";
import { wordMeaningsSchema } from "../src/content/word-meanings";
import { CORE_LAYER_KINDS, catalogRule, type FieldTable, type MergedKind } from "./content-layout";
import { journeyAuthoringSchema } from "./journey-authoring";
import { transitLedgerSchema } from "./transit-ledger";

// Editor help for the JSON files authors write: JSON Schema files generated from the same zod schemas
// content:build uses (npm run schemas:build writes them to authoring/schemas/ and maps them to the files
// in .vscode/settings.json). They give completion, types and typos in the editor only; content:build
// stays the check (references, IDs, the rules a schema file cannot say).

/** The folder of the generated schema files and the editor settings that map them to the content files. */
export const SCHEMA_DIRECTORY = "authoring/schemas";
export const EDITOR_SETTINGS_FILE = ".vscode/settings.json";

/** A journey folder's manifest.json: its journey entry plus the keys of the manifest itself. */
const journeyEntrySchema = journeyCatalogSchema.shape.journeys.element;
export const journeyManifestSchema = z.object({
  schemaVersion: z.literal(1),
  /** The journeys' order on the title screen (unique integers). */
  order: z.number().int(),
  ...journeyEntrySchema.shape,
  authoring: journeyAuthoringSchema.optional(),
}).strict();
/** The key order of every manifest (the schema's): the tools and journey:new keep it, so manifests read alike. */
export const MANIFEST_KEY_ORDER: readonly string[] = Object.keys(journeyManifestSchema.shape);

/**
 * A schema file and where its kind of file lives: below every content layer (the core `content/`, each journey folder and
 * the sample journey). A target without patterns is a part another schema refers to (a data file's section).
 */
type Target = { file: string; titleJa: string; schema: z.ZodType | DataSchema; patterns: string[]; exclude?: string[];
  /** A catalog merged from layers: its merge table (a layer's file may leave out the keys it lists). */
  fragment?: FieldTable };
/** A data file's schema: its sections, each another schema file (by its `file`), a list of one for a list section. */
type DataSchema = { sections: Record<string, { file: string; list?: boolean }>; required: string[] };
const layers = ["content", "journeys/*/content", "authoring/templates/*"];
const inJourneys = (relative: string) => layers.slice(1).map((layer) => `/${layer}/${relative}`);

/** The catalogs merged from layers, by file (CATALOG_RULES). A layer's file may leave out keys, so no top-level key is required. */
export const CATALOG_SCHEMAS: Record<MergedKind, { titleJa: string; schema: z.ZodType }> = {
  "battles/catalog.json": { titleJa: "対決のカタログ", schema: content.battleCatalogSchema },
  "encounters/catalog.json": { titleJa: "道中交流と品物のカタログ", schema: encounterCatalogInputSchema },
  "encounters/entry-rules.json": { titleJa: "道中交流が起きる決まり", schema: encounterEntryRulesSchema },
  "glossary/terms.json": { titleJa: "旅の図鑑の言葉", schema: glossaryCatalogSchema },
  "learning/details.json": { titleJa: "クイズの解説", schema: learningDetailsSchema },
  "learning/local-words.json": { titleJa: "その国の言葉", schema: localWordsCatalogSchema },
  "learning/translations.json": { titleJa: "クイズの和訳", schema: learningCatalogSchema },
  "learning/word-meanings.json": { titleJa: "語彙の意味", schema: wordMeaningsSchema },
  "presentation/ambience.json": { titleJa: "環境音とその出典・流す地点", schema: ambienceCatalogSchema },
  "presentation/characters.json": { titleJa: "登場人物と衣装", schema: characterCatalogSchema },
  "presentation/dialogue-expressions.json": { titleJa: "台詞の表情", schema: dialogueExpressionCatalogSchema },
  "presentation/dialogue-reactions.json": { titleJa: "台詞の反応", schema: dialogueReactionCatalogSchema },
  "presentation/music.json": { titleJa: "BGM とその出典・流す場面", schema: musicCatalogSchema },
  "presentation/own-artwork.json": { titleJa: "Dreamscape のために作った絵", schema: ownArtworkCatalogSchema },
  "presentation/sounds.json": { titleJa: "効果音とその出典", schema: soundCatalogSchema },
  "progression/journey.json": { titleJa: "本筋の回・特殊戦・報酬", schema: journeySchema },
  "progression/story.json": { titleJa: "物語の状態（フラグ・人物・名前つきの条件）", schema: storyStateCatalogSchema },
  "romance/balance.json": { titleJa: "恋愛の釣り合い", schema: content.balanceSchema },
  "romance/date_catalog.json": { titleJa: "デートのカタログ", schema: content.dateCatalogSchema },
  "romance/date_destinations.json": { titleJa: "デートの行き先", schema: dateDestinationsSchema },
  "romance/effect_catalog.json": { titleJa: "デートの効果", schema: content.effectCatalogSchema },
  "romance/presentation.json": { titleJa: "背景と思い出", schema: content.presentationSchema },
  "romance/progression.json": { titleJa: "恋の段階", schema: content.progressionSchema },
  "romance/response_profiles.json": { titleJa: "言葉の特性", schema: content.responseProfileCatalogSchema },
  "scenes/catalog.json": { titleJa: "場面のデータ", schema: sceneDataCatalogSchema },
  "shop/catalog.json": { titleJa: "お店と服", schema: shopCatalogSchema },
  "tourism/catalog.json": { titleJa: "観光地・手がかり・画像", schema: tourismCatalogSchema },
};

const catalogFile = (kind: string) => kind.replace(".json", "").replace("/", "-");
/** A data file's `catalogs`: each catalog's part, by its kind (content-layout.ts DATA_SECTIONS). */
const catalogSections = { catalogs: { file: "catalogs" } };

export const SCHEMA_TARGETS: readonly Target[] = [
  { file: "manifest", titleJa: "旅行編の登録（manifest.json）", schema: journeyManifestSchema, patterns: inJourneys("manifest.json") },
  // The data files (docs/16_SCENARIO_FORMAT.md) and their sections.
  { file: "journey-data", titleJa: "旅行編のデータファイル（journey.data.json）", patterns: inJourneys("journey.data.json"),
    schema: { sections: catalogSections, required: ["schemaVersion"] } },
  { file: "city-data", titleJa: "都市のデータファイル（cities/<都市ID>/<都市ID>.data.json）", patterns: inJourneys("cities/*/*.data.json"),
    schema: { sections: { city: { file: "city" }, travel: { file: "travel" }, travelSettings: { file: "travel-settings" }, transit: { file: "transit-ledger" },
      tours: { file: "tour", list: true }, quizzes: { file: "quiz", list: true }, exampleQuizzes: { file: "quiz-example", list: true }, ...catalogSections },
    required: ["schemaVersion", "city", "travel", "travelSettings"] } },
  { file: "city", titleJa: "都市（データファイルの city）", schema: content.citySchema, patterns: [] },
  { file: "travel", titleJa: "都市の地点・経路・出来事（データファイルの travel）", schema: travelCatalogSchema, patterns: [] },
  { file: "travel-settings", titleJa: "都市の旅行設定（データファイルの travelSettings）", schema: travelSettingsSchema, patterns: [] },
  { file: "transit-ledger", titleJa: "交通判断台帳（データファイルの transit）", schema: transitLedgerSchema, patterns: [] },
  { file: "quiz", titleJa: "クイズ（データファイルの quizzes）", schema: content.quizSchema, patterns: [] },
  { file: "quiz-example", titleJa: "例のクイズ（データファイルの exampleQuizzes）", schema: content.quizExampleSchema, patterns: [] },
  { file: "tour", titleJa: "ツアー（データファイルの tours）", schema: tourSchema, patterns: [] },
  // The catalogs: a core layer's file at its kind's path, a journey's part in its data files' `catalogs`.
  ...Object.entries(CATALOG_SCHEMAS).map(([kind, { titleJa, schema }]) => ({
    file: catalogFile(kind), titleJa: `${titleJa}（${kind}）`, schema,
    patterns: CORE_LAYER_KINDS.has(kind as MergedKind) ? [`/content/${kind}`] : [], fragment: catalogFields(kind as MergedKind) })),
];

/** The merge table of a catalog kind (CATALOG_RULES): which keys, at every depth, a layer's file may leave out. */
function catalogFields(kind: MergedKind): FieldTable {
  const rule = catalogRule(kind);
  return "fields" in rule ? rule.fields : {};
}

/**
 * A layer's catalog file holds its part of the merged catalog: no key the merge table lists is required, at the top
 * and inside every nested key (e.g. a journey's characters.json writes only `wardrobe.cities`).
 */
function withoutMergedRequired(schema: Record<string, unknown>, fields: FieldTable): Record<string, unknown> {
  return Object.fromEntries(Object.entries(schema).filter(([key]) => key !== "required").map(([key, value]) => [key, key !== "properties" ? value
    : Object.fromEntries(Object.entries(value as Record<string, Record<string, unknown>>).map(([name, property]) => {
      const rule = fields[name];
      return [name, rule?.mode === "nested" ? withoutMergedRequired(property, rule.fields) : property];
    }))]));
}

/** A data file's JSON Schema: its sections refer to their schema files; `catalogs` to each catalog kind's. */
function dataJsonSchema(schema: DataSchema): Record<string, unknown> {
  const ref = (file: string) => ({ $ref: `./${file}.schema.json` });
  const catalogs = { type: "object", additionalProperties: false,
    properties: Object.fromEntries(Object.keys(CATALOG_SCHEMAS).map((kind) => [kind, ref(catalogFile(kind))])) };
  return { $schema: "https://json-schema.org/draft/2020-12/schema", type: "object", additionalProperties: false,
    properties: { schemaVersion: { const: 1 }, ...Object.fromEntries(Object.entries(schema.sections).map(([name, section]) =>
      [name, section.file === "catalogs" ? catalogs : section.list ? { type: "array", items: ref(section.file) } : ref(section.file)])) },
    required: schema.required };
}

/** The JSON Schema of a target: zod's input form; conditions and other custom parts accept any value. */
function jsonSchemaOf(target: Target): Record<string, unknown> {
  const generated = "sections" in target.schema ? dataJsonSchema(target.schema)
    : z.toJSONSchema(target.schema, { io: "input", unrepresentable: "any" }) as Record<string, unknown>;
  // A catalog of a layer may leave out the keys the merge table lists (the merged catalog has them all; content:build checks it).
  const { $schema, required, ...body } = target.fragment ? withoutMergedRequired(generated, target.fragment) : generated;
  return { $schema, title: `Dreamscape: ${target.titleJa}`,
    $comment: "npm run schemas:build が zod のスキーマから作ります。手で直さないでください。入力の補助だけで、検査は npm run content:build です。",
    ...body, ...(required === undefined ? {} : { required }) };
}

const text = (value: unknown) => `${JSON.stringify(value, null, 2)}\n`;

/**
 * The editor settings' current text as an object (its other settings stay when schemas:build writes `json.schemas`).
 * VS Code accepts comments there, but schemas:build writes the file as plain JSON: a comment stops it with this message.
 */
export function readEditorSettings(content: string): Record<string, unknown> {
  try {
    const value: unknown = JSON.parse(content);
    if (value && typeof value === "object" && !Array.isArray(value)) return value as Record<string, unknown>;
    throw new Error("JSON のオブジェクトではありません");
  } catch (error) {
    throw new Error(`${EDITOR_SETTINGS_FILE} を JSON として読めません（コメントや末尾のカンマは書けません。npm run schemas:build がこのファイルを書き直すため）: ` +
      `${error instanceof Error ? error.message : String(error)}`);
  }
}

/** Every generated file (root-relative path → text): the schema files and the editor settings' `json.schemas`. */
export function generatedSchemaFiles(currentSettings: Record<string, unknown> = {}): Map<string, string> {
  const files = new Map<string, string>();
  for (const target of SCHEMA_TARGETS) files.set(`${SCHEMA_DIRECTORY}/${target.file}.schema.json`, text(jsonSchemaOf(target)));
  const schemas = SCHEMA_TARGETS.filter((target) => target.patterns.length).map((target) => ({
    fileMatch: [...target.patterns, ...(target.exclude ?? []).map((pattern) => `!${pattern}`)], url: `./${SCHEMA_DIRECTORY}/${target.file}.schema.json` }));
  files.set(EDITOR_SETTINGS_FILE, text({ ...currentSettings, "json.schemas": schemas }));
  return files;
}

