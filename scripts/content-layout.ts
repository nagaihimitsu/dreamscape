import path from "node:path";
import { isDeepStrictEqual } from "node:util";

// Layout of the content layers and the rules that merge them.
//
// Layers: the core layer is `content/`; the `content/` folder of every journey
// folder `journeys/<journeyId>/` (2026-12-04: one folder holds all of a journey's
// files) is a journey layer with the same relative layout, registered by its
// `manifest.json`.
// Catalog files of all layers are merged key by key (see CATALOG_RULES) and
// written, validated, to the generated mirror `src/content/generated/content/`
// which the game imports. The journey catalog is generated from the manifests.
// Static files (images) of the root `public/` and of every journey's `public/`
// are assembled into `src/content/generated/public/`, which Vite serves.

export const CONTENT_DIRECTORY = "content";
/**
 * The journeys, at the repository's root: one folder per journey, `journeys/<journeyId>/`, that holds all of its files
 * (2026-12-04 user decision: what the game reads in `content/`, the drafts and records in `authoring/`, the journey's own
 * tools in `scripts/` and tests in `tests/`). Copying, handing over or removing a journey is this one folder.
 */
export const JOURNEYS_DIRECTORY = "journeys";
/** Inside a journey's folder: what the game reads (its content layer). The other folders are the authors' and the tools'. */
export const JOURNEY_CONTENT_DIRECTORY = "content";
/** Inside a journey's folder: its drafts, research, ledgers and records (the game never reads them). */
export const JOURNEY_AUTHORING_DIRECTORY = "authoring";
export const MIRROR_DIRECTORY = "src/content/generated/content";
/** The served static files, assembled by content:build (`publicDir` in vite.config.ts). */
export const GENERATED_PUBLIC_DIRECTORY = "src/content/generated/public";
/** Registration of a journey layer: its former journey catalog entry plus the keys below. */
export const MANIFEST_FILE = "manifest.json";
/** Manifest keys that are not part of the generated journey catalog entry. */
export const MANIFEST_ONLY_KEYS: readonly string[] = ["schemaVersion", "order", "authoring"];
/** Generated from the journey manifests; no layer provides this file. */
export const JOURNEY_CATALOG_KIND = "journeys/catalog.json";
/**
 * The sample journey ("見本の旅"): a playable minimal journey folder for
 * development and tests only. It lives outside journeys/, so the game
 * and production builds never contain it; `npm run content:build -- --with-sample`
 * (used by the unit tests and `npm run dev:sample`) loads it as an extra journey folder.
 */
export const SAMPLE_JOURNEY_ID = "sample_trip";
export const SAMPLE_JOURNEY_DIRECTORY = `authoring/templates/${SAMPLE_JOURNEY_ID}`;

// The rules live with the game (src/content/catalog-rules.ts): the game adds each journey's part of the catalogs to the
// shared part with the same rules as content:build merges the layers (docs/15_JOURNEY_PACKS.md stage 2a).
export { CATALOG_RULES, type CatalogRule, type FieldRule, type FieldTable } from "../src/content/catalog-rules";
import { CATALOG_RULES, type CatalogRule, type FieldTable, type MergedKind } from "../src/content/catalog-rules";

export type { MergedKind } from "../src/content/catalog-rules";

/**
 * The catalogs the core layer may hold: the base system shared by every
 * journey (balance, response profiles, the common date effects, global
 * presentation, romance stages, the shared dictionary, the characters and the
 * list of artwork made for Dreamscape that the root public/ serves, the
 * shared sound effects, the shared background music and the shared ambience).
 * Every other catalog, and every city, travel, story and quiz file, belongs
 * to a journey folder.
 */
export const CORE_LAYER_KINDS: ReadonlySet<MergedKind> = new Set<MergedKind>([
  "learning/word-meanings.json",
  "presentation/ambience.json",
  "presentation/characters.json",
  "presentation/music.json",
  "presentation/own-artwork.json",
  "presentation/sounds.json",
  "romance/balance.json",
  "romance/effect_catalog.json",
  "romance/presentation.json",
  "romance/progression.json",
  "romance/response_profiles.json",
]);
/** Every catalog of the merged view (and of the generated mirror). */
export type CatalogKind = MergedKind | typeof JOURNEY_CATALOG_KIND;

const catalogRules = new Map<string, CatalogRule>(CATALOG_RULES.map((rule) => [rule.kind, rule]));

export function catalogRule(kind: MergedKind): CatalogRule {
  return catalogRules.get(kind)!;
}

/**
 * The merged value of a catalog that no layer provides, so any journey folder
 * can be left out: journey catalogs are empty (the schemas decide whether
 * empty is valid). Core-layer kinds, including every whole-file kind, have
 * none: the base system must provide them.
 */
export function absentCatalog(kind: MergedKind): Record<string, unknown> | undefined {
  return CORE_LAYER_KINDS.has(kind) ? undefined : emptyCatalog(kind);
}

/** The schemaVersion an absent or new catalog of the kind gets: its rule's, else 1. */
export function defaultSchemaVersion(kind: MergedKind): number {
  const rule: CatalogRule = catalogRule(kind);
  return "fields" in rule ? rule.schemaVersion ?? 1 : 1;
}

/**
 * An empty fragment of a merged catalog, for a layer that does not have the
 * file yet: schemaVersion plus every mergeable key, empty. Core-only keys are
 * left out (a journey layer may not set them).
 */
export function emptyCatalog(kind: MergedKind, schemaVersion: unknown = defaultSchemaVersion(kind)): Record<string, unknown> {
  const rule = catalogRule(kind);
  if ("file" in rule) throw new Error(`${kind} is provided as a whole file and has no empty fragment`);
  const empty = (table: FieldTable): Record<string, unknown> => Object.fromEntries(Object.entries(table).flatMap(([key, field]) => {
    if (field.mode === "same") return [[key, schemaVersion]];
    if (field.mode === "concat") return [[key, []]];
    if (field.mode === "record") return [[key, {}]];
    if (field.mode === "nested") return [[key, empty(field.fields)]];
    return [];
  }));
  return empty(rule.fields);
}

/**
 * Give a layer's existing fragment the top-level keys of emptyCatalog that it
 * leaves out (the merge accepts such a fragment: the layer contributes nothing
 * there), so authoring tools can edit every key. Missing keys are appended,
 * empty; present keys keep their values and order. Returns the added keys with
 * their empty values, for trimFragment.
 */
export function completeFragment(kind: MergedKind, data: Record<string, unknown>, schemaVersion?: unknown): Map<string, unknown> {
  const added = new Map<string, unknown>();
  for (const [key, empty] of Object.entries(emptyCatalog(kind, schemaVersion))) {
    if (Object.hasOwn(data, key)) continue;
    data[key] = empty;
    added.set(key, structuredClone(empty));
  }
  return added;
}

/** Remove the keys completeFragment added that are still empty, before the fragment is written back. */
export function trimFragment<T extends Record<string, unknown>>(data: T, added: ReadonlyMap<string, unknown>): T {
  for (const [key, empty] of added) if (isDeepStrictEqual(data[key], empty)) delete data[key];
  return data;
}

export type LayerType = "core" | "journey";

export type ContentFileType =
  | { type: "catalog"; kind: MergedKind }
  | { type: "manifest" }
  | { type: "city"; id: string }
  /** `travel/<city>.json` (routes), `-settings.json` (settings) or `-transit.json` (the per-city transit ledger). */
  | { type: "travel"; cityId: string; part: "routes" | "settings" | "transit" }
  | { type: "story"; id: string }
  /** `stories/posts/<city>.ink`: the SNS's posts of a city (a journey layer only; 2026-11-26, scripts/sns-posts.ts). */
  | { type: "posts"; cityId: string }
  | { type: "quiz"; example: boolean }
  /** `tours/<tourId>.json` (a journey layer only; tour design stage 2a). */
  | { type: "tour"; id: string }
  /**
   * `en/<path>.json`: the English of a source file of the same layer (`en/stories/<storyId>.json` for a story or posts
   * file, `en/<file>.json` for a data file; the English version, scripts/english.ts). `source` is the path it translates.
   */
  | { type: "english"; source: string }
  | { type: "public" }
  | { type: "other" }
  | { type: "unknown" };

/**
 * Classify a file by its path relative to its layer (posix separators).
 * Only `.json` and `.ink` files are data; notes such as `*.md` or research
 * tables are ignored. A data file outside the known layout is `unknown`.
 * Journey layers keep their images under `public/assets/` and are registered
 * by `manifest.json` at their root.
 */
export function classifyContentFile(relative: string, layer: LayerType): ContentFileType {
  if (relative.split("/").some((segment) => segment.startsWith("."))) return { type: "other" };
  if (layer === "journey" && relative.startsWith("public/"))
    return relative.startsWith("public/assets/") ? { type: "public" } : { type: "unknown" };
  if (!relative.endsWith(".json") && !relative.endsWith(".ink")) return { type: "other" };
  if (layer === "journey" && relative === MANIFEST_FILE) return { type: "manifest" };
  const english = /^en\/(.+\.json)$/u.exec(relative);
  if (english) return { type: "english", source: english[1] };
  const rule = catalogRules.get(relative);
  if (rule) return { type: "catalog", kind: rule.kind as MergedKind };
  const city = /^cities\/([^/]+)\.json$/u.exec(relative);
  if (city) return { type: "city", id: city[1] };
  const travel = /^travel\/([^/]+?)(?:-(settings|transit))?\.json$/u.exec(relative);
  if (travel) return { type: "travel", cityId: travel[1], part: travel[2] === "settings" ? "settings" : travel[2] === "transit" ? "transit" : "routes" };
  // A copy of the game's modules.ink next to a place file is for Inky's preview only (content:build uses src/story/modules.ink).
  if (relative === "stories/places/modules.ink" || relative === "stories/posts/modules.ink") return { type: "other" };
  // The SNS's posts are read apart from the stories: never played as scenes.
  const posts = /^stories\/posts\/([^/]+)\.ink$/u.exec(relative);
  if (posts) return layer === "journey" ? { type: "posts", cityId: posts[1] } : { type: "unknown" };
  const story = storyIdFromPath(relative);
  if (story !== undefined) return { type: "story", id: story };
  if (/^quizzes\/.+\.json$/u.test(relative)) return { type: "quiz", example: relative.endsWith(".example.json") };
  // A tour belongs to a journey's city (the core layer describes no city).
  const tour = /^tours\/([^/]+)\.json$/u.exec(relative);
  if (tour && layer === "journey") return { type: "tour", id: tour[1] };
  return { type: "unknown" };
}

/** `stories/dates/milano_date_confession.ink` (relative to its layer) → `dates/milano_date_confession`. */
export function storyIdFromPath(relative: string): string | undefined {
  return /^stories\/(.+)\.ink$/u.exec(relative)?.[1];
}

export function coreLayerDirectory(root: string): string {
  return path.join(root, CONTENT_DIRECTORY);
}

/** `journeys/`: every journey's folder. */
export function journeysDirectory(root: string): string {
  return path.join(root, JOURNEYS_DIRECTORY);
}

/** `journeys/<journeyId>/`: all of a journey's files. */
export function journeyFolder(root: string, journeyId: string): string {
  return path.join(journeysDirectory(root), journeyId);
}

/** `journeys/<journeyId>/content/`: what the game reads of a journey (its content layer). */
export function journeyDirectory(root: string, journeyId: string): string {
  return path.join(journeyFolder(root, journeyId), JOURNEY_CONTENT_DIRECTORY);
}

/** Root-relative posix path of a journey's content layer, e.g. `journeys/milano/content`. */
export function journeyContentPath(journeyId: string): string {
  return `${JOURNEYS_DIRECTORY}/${journeyId}/${JOURNEY_CONTENT_DIRECTORY}`;
}

/** Root-relative posix path of a journey's manifest, e.g. `journeys/milano/content/manifest.json`. */
export function journeyManifestPath(journeyId: string): string {
  return `${journeyContentPath(journeyId)}/${MANIFEST_FILE}`;
}

export function mirrorDirectory(root: string): string {
  return path.join(root, MIRROR_DIRECTORY);
}

export function generatedPublicDirectory(root: string): string {
  return path.join(root, GENERATED_PUBLIC_DIRECTORY);
}

export const toPosix = (file: string) => file.split(path.sep).join("/");

/** Sort key used for files of every layer: relative path (with extension), then layer order. */
export function compareLayerFiles(
  a: { relative: string; layerIndex: number },
  b: { relative: string; layerIndex: number },
): number {
  if (a.relative !== b.relative) return a.relative < b.relative ? -1 : 1;
  return a.layerIndex - b.layerIndex;
}
