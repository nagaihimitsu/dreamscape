import path from "node:path";
import { isDeepStrictEqual } from "node:util";

// Layout of the content layers and the rules that merge them.
//
// Layers: the core layer is `content/`; the `content/` folder of every journey
// folder `journeys/<journeyId>/` (2026-12-04: one folder holds all of a journey's
// files) is a journey layer, registered by its `manifest.json`, with its scenarios
// and data files by city (`cities/<city>/`) and for the whole journey (its root;
// docs/16_SCENARIO_FORMAT.md). The core layer keeps its catalogs at their kinds' paths.
// Catalogs of all layers (the core layer's files, the journeys' data files' parts)
// are merged key by key (see CATALOG_RULES) and
// written, validated, to the generated mirror `src/content/generated/content/`
// which the game imports. The journey catalog is generated from the manifests.
// Static files of the root `public/`, of every journey's `public/` (its sounds, voices and videos) and of its photos
// folders (its images: `photos/` and each city's `cities/<city>/photos/`, served at `assets/…`; docs/16 stage 4c-4)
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
import { IMAGE_EXTENSIONS } from "../src/content/own-artwork-schema";

export type { MergedKind } from "../src/content/catalog-rules";

/**
 * The catalogs the core layer may hold: the base system shared by every
 * journey (balance, response profiles, the common date effects, global
 * presentation, romance stages, the characters and the
 * list of artwork made for Dreamscape that the root public/ serves, the
 * shared sound effects, the shared background music and the shared ambience).
 * Every other catalog, and every city, travel, story and quiz file, belongs
 * to a journey folder.
 */
export const CORE_LAYER_KINDS: ReadonlySet<MergedKind> = new Set<MergedKind>([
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
  /**
   * A data file of a journey (docs/16_SCENARIO_FORMAT.md): `journey.data.json` (no `cityId`) or a city's
   * `cities/<city>/<city>.data.json`. It holds the journey's or the city's numbers and records by section (DATA_SECTIONS).
   */
  | { type: "data"; cityId?: string }
  /**
   * A scenario file: any `.ink` of a city's folder `cities/<city>/` (`cityId`) or of the journey folder's root (the
   * journey's scenario `journey.ink`). Its story ID is `places/<file name>`, wherever it lies (`journey.ink`'s:
   * `places/<journeyId>_journey`, given by content-sources.ts).
   */
  | { type: "story"; id: string; cityId?: string }
  /** `cities/<city>/posts.ink`: the SNS's posts of a city (2026-11-26, scripts/sns-posts.ts). */
  | { type: "posts"; cityId: string }
  /**
   * `<name>.en.ink`, `<name>.en.json`: the English of the source file beside it (`<name>.ink`, `<name>.json`; the English
   * version, docs/16 stage 4d, scripts/english.ts). `source` is the path it translates.
   */
  | { type: "english"; source: string }
  /** A sound, voice or video of a journey's `public/assets/` (no image: those are in the photos folders). Served at its path below `public/`. */
  | { type: "public" }
  /** An image of a journey's photos folder (`photos/<x>` or `cities/<city>/photos/<x>`, docs/16 stage 4c-4), served at `assets/<x>`. */
  | { type: "photo"; servedPath: string; cityId?: string }
  | { type: "other" }
  | { type: "unknown" };

/** A journey's data file (the journey's numbers and records that are not in its scenarios; docs/16_SCENARIO_FORMAT.md). */
export const JOURNEY_DATA_FILE = "journey.data.json";
/** The folder of a journey's cities: one folder per city, `cities/<city>/`, with its scenarios and its data file. */
export const CITIES_DIRECTORY = "cities";
/** The SNS's posts of a city, in the city's folder. */
export const POSTS_FILE = "posts.ink";
/** A copy of the game's modules.ink next to the scenarios is for Inky's preview only (content:build uses src/story/modules.ink). */
const MODULES_COPY = "modules.ink";

/**
 * The images of a journey (docs/16 stage 4c-4): `photos/` holds those of the whole journey (its characters, its title art…),
 * `cities/<city>/photos/` a city's. A file `photos/<x>` (in either) is served at `assets/<x>`: its address on the site does
 * not say which folder holds it, so two folders of the journeys may not hold the same `<x>`. The sounds, voices and videos
 * stay in `public/assets/`.
 */
export const PHOTOS_DIRECTORY = "photos";
/** The served path of a journey's file (posix, relative to its layer) in a photos folder (`assets/<x>`), else undefined. */
export function photoServedPath(relative: string): string | undefined {
  const photo = /^(?:cities\/[^/]+\/)?photos\/(.+)$/u.exec(relative);
  return photo ? `assets/${photo[1]}` : undefined;
}
/** Where a served image of a journey lies, as messages say it: `photos/<x>` for `assets/<x>` (the journey's or a city's). */
export const photoPlaceOf = (assetPath: string) => `${PHOTOS_DIRECTORY}/${assetPath.replace(/^assets\//u, "")}`;
/** A journey's photos folders as messages say them. */
export const PHOTO_FOLDERS_JA = "旅行編の photos/ か、その都市だけの写真なら cities/<都市>/photos/";
export const PHOTO_FOLDERS_EN = "the journey's photos/ or a city's cities/<city>/photos/";
/** Whether a file (by its extension, any letter case) is an image (IMAGE_EXTENSIONS). */
export const isImageFile = (file: string) => IMAGE_EXTENSIONS.includes(path.posix.extname(file).toLowerCase());
/** Whether a journey's file (posix, relative to its layer) is served as it is: a file of its `public/` or of a photos folder. */
export const isServedJourneyFile = (relative: string) => relative.startsWith("public/") || photoServedPath(relative) !== undefined;

/** The English file of a source file (a path): its name with `.en` before its extension (`cairo.ink` → `cairo.en.ink`; docs/16 stage 4d). */
export const englishFilePath = (file: string) => file.replace(/\.(ink|json)$/u, ".en.$1");
/** The source file an English file translates (`cairo.en.ink` → `cairo.ink`); undefined for any other file. */
export function englishSourcePath(file: string): string | undefined {
  const match = /^(.+)\.en\.(ink|json)$/u.exec(file);
  return match ? `${match[1]}.${match[2]}` : undefined;
}

/** `cities/<city>`: a city's folder, relative to its journey's content layer. */
export const cityFolderPath = (cityId: string) => `${CITIES_DIRECTORY}/${cityId}`;
/** `cities/<city>/<city>.data.json`: a city's data file, relative to its journey's content layer. */
export const cityDataPath = (cityId: string) => `${cityFolderPath(cityId)}/${cityId}.data.json`;
/** `cities/<city>/posts.ink`: a city's SNS posts, relative to its journey's content layer. */
export const cityPostsPath = (cityId: string) => `${cityFolderPath(cityId)}/${POSTS_FILE}`;
/** A scenario file's story ID: `places/<file name>` (`cities/cairo/eg_cairo_citadel.ink` → `places/eg_cairo_citadel`). */
export const scenarioStoryId = (fileName: string) => `places/${fileName}`;
/** The journey's scenario at its folder's root: its story ID is `places/<journeyId>_journey` (every journey may have one). */
export const JOURNEY_SCENARIO_FILE = "journey.ink";

/**
 * The sections of a data file (DataFile). A city's data file has the city (`city`, the former `cities/<city>.json`), its
 * map (`travel`), its hotel and budget settings (`travelSettings`) and, in a journey with vehicles, its transit ledger
 * (`transit`) and its tours. Either file may give the sources of quiz questions (`sources`, by the question's ID; the
 * questions are the scenario's quiz blocks, docs/16 stage 4b-2) and parts of catalogs (`catalogs`, by the catalog's kind,
 * merged like the layers: the journey's data file first, then the cities' in the manifest's order).
 */
export const DATA_SECTIONS = ["schemaVersion", "city", "travel", "travelSettings", "transit", "tours", "sources", "catalogs"] as const;
export type DataSection = (typeof DATA_SECTIONS)[number];
/** The sections only a city's data file has. */
export const CITY_DATA_SECTIONS: ReadonlySet<DataSection> = new Set<DataSection>(["city", "travel", "travelSettings", "transit", "tours"]);

/**
 * Classify a file by its path relative to its layer (posix separators).
 * Only `.json` and `.ink` files are data; notes such as `*.md` or research
 * tables are ignored. A data file outside the known layout is `unknown`.
 * The core layer (`content/`) keeps its catalogs at their kinds' paths. A journey layer has its manifest, its scenario and
 * data file at its root, a folder per city in `cities/`, its images in photos folders (`photos/`, `cities/<city>/photos/`)
 * and its sounds, voices and videos in `public/assets/` (docs/16_SCENARIO_FORMAT.md). An image in `public/` and anything
 * but an image (or a `.md` note) in a photos folder is `unknown`: an image has one place.
 */
export function classifyContentFile(relative: string, layer: LayerType): ContentFileType {
  if (relative.split("/").some((segment) => segment.startsWith("."))) return { type: "other" };
  if (layer === "journey") {
    const servedPath = photoServedPath(relative);
    if (servedPath !== undefined) {
      if (relative.endsWith(".md")) return { type: "other" };
      const cityId = /^cities\/([^/]+)\//u.exec(relative)?.[1];
      return isImageFile(relative) ? { type: "photo", servedPath, ...(cityId ? { cityId } : {}) } : { type: "unknown" };
    }
    if (relative.startsWith("public/"))
      return relative.startsWith("public/assets/") && !isImageFile(relative) ? { type: "public" } : { type: "unknown" };
  }
  if (!relative.endsWith(".json") && !relative.endsWith(".ink")) return { type: "other" };
  const english = englishSourcePath(relative);
  if (english) return { type: "english", source: english };
  if (layer === "core") {
    const rule = catalogRules.get(relative);
    return rule ? { type: "catalog", kind: rule.kind as MergedKind } : { type: "unknown" };
  }
  if (relative === MANIFEST_FILE) return { type: "manifest" };
  if (relative === JOURNEY_DATA_FILE) return { type: "data" };
  if (relative === MODULES_COPY) return { type: "other" };
  const root = /^([^/.]+)\.ink$/u.exec(relative);
  if (root) return { type: "story", id: scenarioStoryId(root[1]) };
  const inCity = /^cities\/([^/]+)\/([^/]+)$/u.exec(relative);
  if (inCity) {
    const [, cityId, name] = inCity;
    if (name === `${cityId}.data.json`) return { type: "data", cityId };
    // The SNS's posts are read apart from the stories: never played as scenes.
    if (name === POSTS_FILE) return { type: "posts", cityId };
    if (name === MODULES_COPY) return { type: "other" };
    const story = /^([^/.]+)\.ink$/u.exec(name);
    if (story) return { type: "story", id: scenarioStoryId(story[1]), cityId };
  }
  // A journey's scenarios are only in cities/ and at the layer's root (a story of one scene in its own file,
  // stories/<folder>/<name>.ink, was removed in docs/16 stage 4c-5: content-sources.ts names it).
  return { type: "unknown" };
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
