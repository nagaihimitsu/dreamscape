import { readFile } from "node:fs/promises";
import path from "node:path";
import { fileURLToPath } from "node:url";
import { dateDestinationSchema, dateDestinationsSchema } from "../src/content/date-destinations";
import {
  balanceSchema,
  battleCatalogSchema,
  battleSchema,
  citySchema,
  dateCatalogSchema,
  dateSchema,
  effectCatalogSchema,
  effectSchema,
  responseProfileSchema,
  responseProfileCatalogSchema,
  presentationSchema,
  progressionSchema,
  quizSchema,
  quizExampleSchema,
} from "../src/content/schemas";
import {
  landmarkSchema,
  tourismAssetSchema,
  tourismCatalogSchema,
  tourismClueSchema,
} from "../src/content/tourism-schemas";
import {
  episodeSchema,
  journeySchema,
} from "../src/content/journey-schemas";
import { tourSchema } from "../src/content/tour-schemas";
import { travelCatalogSchema, travelSettingsSchema } from "../src/content/travel-schemas";
import { buildContent } from "./content-pipeline";
import { compileInk } from "./ink-validation";
import { includesModules } from "./place-files";
import { MODULES_FILE, MODULES_INK } from "./modules-ink";
import { validateQuizEntries } from "./quiz-validation";
import { toPosix, type MergedKind } from "./content-layout";
import { loadContentSources, parseCatalog } from "./content-sources";
import { errorText } from "./cli-error";

const schemas = {
  quiz: quizSchema,
  "quiz-example": quizExampleSchema,
  battle: battleSchema,
  "battle-catalog": battleCatalogSchema,
  date: dateSchema,
  "date-catalog": dateCatalogSchema,
  "date-destination": dateDestinationSchema,
  "date-destinations": dateDestinationsSchema,
  effect: effectSchema,
  "effect-catalog": effectCatalogSchema,
  "response-profile": responseProfileSchema,
  "response-profiles": responseProfileCatalogSchema,
  landmark: landmarkSchema,
  clue: tourismClueSchema,
  asset: tourismAssetSchema,
  "tourism-catalog": tourismCatalogSchema,
  episode: episodeSchema,
  journey: journeySchema,
  city: citySchema,
  balance: balanceSchema,
  presentation: presentationSchema,
  progression: progressionSchema,
} as const;
export type ContentType = keyof typeof schemas | "ink" | "data";

/** The schema type of each catalog kind a data file's `catalogs` may give and this tool knows. */
const CATALOG_TYPES: Partial<Record<MergedKind, keyof typeof schemas>> = {
  "tourism/catalog.json": "tourism-catalog",
  "battles/catalog.json": "battle-catalog",
  "progression/journey.json": "journey",
  "romance/date_catalog.json": "date-catalog",
  "romance/date_destinations.json": "date-destinations",
  "romance/effect_catalog.json": "effect-catalog",
  "romance/response_profiles.json": "response-profiles",
  "romance/balance.json": "balance",
  "romance/presentation.json": "presentation",
  "romance/progression.json": "progression",
};

/** Infer only unambiguous production locations; drafts can explicitly specify --type. */
export function inferContentType(file: string): ContentType | undefined {
  const name = file.replaceAll("\\", "/");
  if (name.endsWith(".ink")) return "ink";
  // A journey's or a city's data file (journey.data.json, cities/<city>/<city>.data.json): every section is checked.
  if (name.endsWith(".data.json")) return "data";
  // The core layer's catalogs (content/<kind>).
  const suffixes = Object.fromEntries(Object.entries(CATALOG_TYPES).map(([kind, type]) => [`/${kind}`, type])) as Record<string, ContentType>;
  return Object.entries(suffixes).find(([suffix]) =>
    name.endsWith(suffix),
  )?.[1];
}

/**
 * The sources of a data file's journey: of its repository (`<root>/journeys/<journeyId>/content/…`) or, for a journey
 * folder outside journeys/ (`<root>/authoring/templates/<journeyId>/…`, the sample journey), with that folder. Undefined
 * elsewhere: its parts of catalogs are then checked alone.
 */
function journeySources(file: string): ReturnType<typeof loadContentSources> | undefined {
  const posix = toPosix(file);
  const inJourneys = /^(.*)\/journeys\/[^/]+\/content\/.+$/u.exec(posix);
  if (inJourneys) return loadContentSources(inJourneys[1]);
  const extra = /^(.*)\/(authoring\/templates\/[^/]+)\/.+$/u.exec(posix);
  return extra ? loadContentSources(extra[1], { extraJourneyDirectories: [extra[2]] }) : undefined;
}

/** Check a data file's sections with their schemas; its parts of catalogs as parts of the merged catalogs where it has a repository. */
function inspectDataFile(file: string, data: unknown): void {
  const sections = (data ?? {}) as Record<string, unknown>;
  const list = (value: unknown): unknown[] => (Array.isArray(value) ? value : []);
  if (sections.city !== undefined) citySchema.parse(sections.city);
  if (sections.travel !== undefined) travelCatalogSchema.parse(sections.travel);
  if (sections.travelSettings !== undefined) travelSettingsSchema.parse(sections.travelSettings);
  for (const tour of list(sections.tours)) tourSchema.parse(tour);
  for (const quiz of list(sections.quizzes)) validateQuizEntries(quizSchema.parse(quiz));
  for (const quiz of list(sections.exampleQuizzes)) validateQuizEntries(quizExampleSchema.parse(quiz));
  const sources = journeySources(file);
  for (const [kind, part] of Object.entries((sections.catalogs ?? {}) as Record<string, unknown>)) {
    const type = CATALOG_TYPES[kind as MergedKind];
    if (!type) continue;
    const schema: { parse(value: unknown): unknown } = schemas[type];
    if (sources) parseCatalog(sources, schema, kind as MergedKind);
    else schema.parse(part);
  }
}

export async function inspectFile(
  file: string,
  type?: string,
): Promise<ContentType> {
  const resolved = path.resolve(file);
  const selected = type ?? inferContentType(resolved);
  if (!selected || (selected !== "ink" && selected !== "data" && !Object.hasOwn(schemas, selected))) {
    throw new Error(
      `種類を判定できません: ${file}。--type を指定してください。使用可能: ink, data, ${Object.keys(schemas).join(", ")}`,
    );
  }
  try {
    const raw = await readFile(resolved, "utf8");
    // A place file (or a one-scene battle) includes the game's modules.ink: compiled with it, as content:build does.
    if (selected === "ink") compileInk(raw, resolved, includesModules(raw) ? { [MODULES_FILE]: MODULES_INK } : {});
    else if (selected === "data") inspectDataFile(resolved, JSON.parse(raw));
    else {
      const data: unknown = JSON.parse(raw);
      const schema: { parse(value: unknown): unknown } = schemas[selected as keyof typeof schemas];
      const parsed = schema.parse(data);
      if (selected === "quiz" || selected === "quiz-example") {
        validateQuizEntries(
          parsed as Parameters<typeof validateQuizEntries>[0],
        );
      }
    }
    return selected as ContentType;
  } catch (error) {
    throw new Error(`検証失敗: ${file}`, { cause: error });
  }
}

export async function run(args: string[]): Promise<void> {
  if (args.length === 1 && args[0] === "--all") {
    await buildContent(process.cwd(), false);
    console.log("全コンテンツの構造と参照を検証しました（ファイル出力なし）。");
    return;
  }
  let type: string | undefined;
  if (args[0] === "--type") {
    type = args[1];
    args = args.slice(2);
    if (!type) throw new Error("--type の後に種類を指定してください。");
  }
  if (args.length !== 1)
    throw new Error(
      "使い方: npm run content:inspect -- [--type 種類] ファイル名 または --all",
    );
  const selected = await inspectFile(args[0], type);
  console.log(
    `${args[0]}: ${selected} の単体検証に成功しました。参照・Inkタグ・全文脈は --all で検証してください。`,
  );
}

if (
  process.argv[1] &&
  path.resolve(process.argv[1]) === fileURLToPath(import.meta.url)
) {
  run(process.argv.slice(2)).catch((error: unknown) => {
    // The message and what caused it, without a stack trace that would bury them.
    console.error(errorText(error));
    process.exitCode = 1;
  });
}
