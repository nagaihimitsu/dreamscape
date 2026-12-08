import type { PostsSource } from "./sns-posts";
import { readScenarioBlocks, type QuizBlock } from "./quiz-blocks";
import { blockEntry, joinEntry, registrationKind, REGISTRATION_KINDS, type RegistrationKind } from "./registration-blocks";
import { knotOf } from "../src/content/story-address";
import { knotNamesOf } from "./place-files";
import { existsSync, readdirSync, readFileSync, statSync } from "node:fs";
import path from "node:path";
import { journeyCatalogSchema, type JourneyCatalog } from "../src/content/journey-catalog";
import { isObject } from "../src/content/json-object";
import { localIssuePath, mergeCatalog, sourceFileOf, type CatalogSource, type MergedCatalog } from "./catalog-merge";
import { schemaIssueLines, schemaIssues, type SchemaIssue } from "./content-validation-utils";
import {
  absentCatalog,
  CATALOG_RULES,
  CITY_DATA_SECTIONS,
  classifyContentFile,
  compareLayerFiles,
  CONTENT_DIRECTORY,
  coreLayerDirectory,
  defaultSchemaVersion,
  DATA_SECTIONS,
  JOURNEY_AUTHORING_DIRECTORY,
  JOURNEY_CATALOG_KIND,
  JOURNEY_SCENARIO_FILE,
  CITIES_DIRECTORY,
  isImageFile,
  PHOTO_FOLDERS_EN,
  PHOTO_FOLDERS_JA,
  PHOTOS_DIRECTORY,
  photoServedPath,
  scenarioStoryId,
  JOURNEY_CONTENT_DIRECTORY,
  journeyContentPath,
  JOURNEYS_DIRECTORY,
  journeysDirectory,
  MANIFEST_FILE,
  MANIFEST_ONLY_KEYS,
  toPosix,
  type CatalogKind,
  type DataSection,
  type LayerType,
} from "./content-layout";

// The single reader of the content: readContentTree reads every content file
// once (synchronously), and contentSourcesFromTree assembles the layers, the
// merged catalogs and every city, travel, quiz and Ink file from what was
// read, without touching the disk. The content pipeline validates and writes
// that view; the authoring tools look up the same view.

export type ContentLayer = { id: string; type: LayerType; directory: string };
/** A journey folder's `manifest.json` (unvalidated apart from id, order and schemaVersion). */
export type JourneyManifest = { id: string; order: number; directory: string; file: string; data: Record<string, unknown> };
/**
 * A city of a journey: its data file (`cities/<city>/<city>.data.json`) and the parsed (unvalidated) sections of it the
 * city needs: the city (`city`), its map (`travel`), its hotel and budget settings (`travelSettings`) and its transit ledger
 * (`transit`, undefined when the city has none; it never reaches the game).
 */
export type CitySource = { id: string; layer: string; file: string; data: unknown; travel: unknown; settings: unknown; transit: unknown };
/**
 * An Ink file: `text` as written, `source` the Ink of it (its blocks read out: scripts/quiz-blocks.ts), `quizBlocks`
 * the questions of its quiz blocks and `registrations` the catalog entries of its registration blocks (only the fields the
 * blocks write: scripts/registration-blocks.ts); `cityId`: the city whose folder holds it (none: the journey folder's root
 * or the core layer).
 */
export type StorySource = {
  id: string; file: string; layer: string; source: string; text: string; quizBlocks: QuizBlock[]; registrations: RegistrationEntry[]; cityId?: string;
};
/** A registration block's entry (its own fields), `line` the block's first line in the story. */
export type RegistrationEntry = { kind: RegistrationKind; id: string; line: number; entry: Record<string, unknown> };
/**
 * An English file (`<name>.en.ink`, `<name>.en.json`): the English of the layer's source file `source` beside it (a path
 * relative to the layer), as written (`text`; docs/16 stage 4d, scripts/english.ts).
 */
export type EnglishSource = { file: string; layer: string; source: string; text: string };
/**
 * A battle's quiz (docs/16 stage 4b-2), made from the quiz blocks of the battle's knot (`file`: its Ink file) and the sources
 * of its questions (the data files' `sources`): parsed, unvalidated JSON of the quiz schema.
 */
export type QuizSource = { file: string; layer: string; data: unknown };
/**
 * A scene's quiz (docs/17 stage 2): the quiz blocks of a knot no battle points at (content:build checks that it is a
 * `# scene` knot), in order, each with its sources (parsed, unvalidated JSON of the question schema).
 */
export type SceneQuizSource = { file: string; layer: string; knot: string; line: number; questions: unknown[] };
/** A tour of a city's data file (`tours`; tour design stage 2a), its ID and its parsed (unvalidated) JSON. */
export type TourSource = { file: string; layer: string; id: string; data: unknown };
/** A data file of a journey (journey.data.json or a city's), parsed: its sections (DATA_SECTIONS). */
export type DataFileSource = { file: string; layer: string; cityId?: string; data: Record<string, unknown> };

/**
 * The content files of a repository as read from disk: every file below
 * `content/` and `public/` (dot entries skipped), keyed by its posix path
 * relative to `root` (e.g. `journeys/milano/content/manifest.json`), with the
 * bytes of each data file (`.json` and `.ink` outside the journeys' `public/`
 * folders) and null for the files that are only listed (images, notes).
 */
export type ContentTree = {
  root: string;
  /**
   * Journey folder names (= journey IDs), sorted: every folder directly below
   * `journeys/` that has a `content/` folder (dot folders skipped) and every
   * extra journey folder.
   */
  journeyFolders: string[];
  /**
   * Extra journey folders outside `journeys/` (ContentLoadOptions):
   * journey ID → the folder's posix path relative to `root`.
   */
  extraJourneyFolders?: Readonly<Record<string, string>>;
  files: ReadonlyMap<string, Buffer | null>;
  /**
   * The voices recorded up to a name the player sets (2026-11-17): voice ID → what each says, from each journey's
   * journeys/<journeyId>/authoring/voice/recorded.json (`spoken`; spokenUpToName). content:build lets only such a
   * voice's `# voice:` stand on a line with a name (voice-files.ts checkVoiceTags). Read with the tree, so a check of
   * the tree (and of a tree changed in memory) has it; a copy of content/ without these files has none.
   */
  untilName?: ReadonlyMap<string, string>;
  /** The recorded.json files that exist but cannot be read (posix paths relative to `root`; voiceRecordsOf). */
  unreadableVoiceRecords?: readonly string[];
};

export type ContentLoadOptions = {
  /**
   * Journey folders outside `journeys/` that are loaded as journey
   * layers too (paths relative to `root`, or absolute, inside `root` but not
   * inside `content/` or `journeys/`; the folder name is the journey ID). Only explicit
   * callers pass them: `content:build --with-sample` passes the sample journey
   * (SAMPLE_JOURNEY_DIRECTORY); the authoring tools never do.
   */
  extraJourneyDirectories?: readonly string[];
};

export type ContentSources = {
  root: string;
  layers: ContentLayer[];
  /** Journey manifests in layer order. */
  manifests: JourneyManifest[];
  /**
   * Merged, unvalidated catalogs with provenance. A journey kind no layer
   * provides is its empty value (absentCatalog, no provenance files); a
   * missing core-layer kind is absent.
   */
  catalogs: Partial<Record<CatalogKind, MergedCatalog>>;
  cities: CitySource[];
  storyFiles: StorySource[];
  /** The SNS's posts files (`cities/<city>/posts.ink` of a journey folder; scripts/sns-posts.ts). Absent: none. */
  postFiles?: PostsSource[];
  quizFiles: QuizSource[];
  /** The scenes' quizzes (docs/17 stage 2): the quiz blocks of the knots no battle points at. */
  sceneQuizzes: SceneQuizSource[];
  /** Each knot's story ID (docs/16 stage 4c-3): a scene's address is its knot's name, one in all the stories read. */
  knotFiles: ReadonlyMap<string, string>;
  tourFiles: TourSource[];
  /** The English files (`<name>.en.ink`, `<name>.en.json` beside their source files; scripts/english.ts). Absent: none. */
  englishFiles?: EnglishSource[];
  /** The journeys' data files, in the order their parts of a catalog join (layer, then the journey's before its cities' in manifest order). */
  dataFiles: DataFileSource[];
  /**
   * Every served file: URL path (posix, e.g. `assets/items/item.svg`) → its file. The root `public/`'s first, then each
   * journey's (its `public/` and its photos folders, docs/16 stage 4c-4), in layer order; a layer's in the order of their paths.
   */
  publicFiles: ReadonlyMap<string, string>;
  /** What was read; selectJourneys assembles a part of it again. */
  tree: ContentTree;
};

type LayerFile = { layer: ContentLayer; layerIndex: number; relative: string; file: string; bytes: Buffer | null };

const CONTENT_PREFIX = `${CONTENT_DIRECTORY}/`;
const JOURNEYS_PREFIX = `${JOURNEYS_DIRECTORY}/`;
const PUBLIC_PREFIX = "public/";

function parseJson(file: string, bytes: Buffer): unknown {
  try {
    return JSON.parse(bytes.toString("utf8"));
  } catch (error) {
    throw new Error(`Cannot read JSON ${file}`, { cause: error });
  }
}

/** Files below `directory` (posix paths relative to it); dot entries are skipped. */
export function listFiles(directory: string, skipDirectory: (relative: string) => boolean = () => false, prefix = ""): string[] {
  return readdirSync(path.join(directory, prefix), { withFileTypes: true }).flatMap((entry) => {
    if (entry.name.startsWith(".")) return [];
    const relative = prefix ? `${prefix}/${entry.name}` : entry.name;
    if (!entry.isDirectory()) return [relative];
    return skipDirectory(relative) ? [] : listFiles(directory, skipDirectory, relative);
  });
}

/** The posix folder of a journey's content layer in `tree`, relative to its root (`journeys/<id>/content` or an extra folder). */
export function journeyFolderPath(tree: Pick<ContentTree, "extraJourneyFolders">, journeyId: string): string {
  return tree.extraJourneyFolders?.[journeyId] ?? journeyContentPath(journeyId);
}

/**
 * The journey whose content layer a tree path lies in (`journeys/<id>/content/…`
 * or an extra journey folder) and the path relative to that layer, if any.
 */
export function journeyFileOf(tree: Pick<ContentTree, "extraJourneyFolders">, treePath: string): { journey: string; relative: string } | undefined {
  if (treePath.startsWith(JOURNEYS_PREFIX)) {
    const rest = treePath.slice(JOURNEYS_PREFIX.length);
    const slash = rest.indexOf("/");
    const layer = `${JOURNEY_CONTENT_DIRECTORY}/`;
    return slash > 0 && rest.startsWith(layer, slash + 1) && rest.length > slash + 1 + layer.length
      ? { journey: rest.slice(0, slash), relative: rest.slice(slash + 1 + layer.length) } : undefined;
  }
  for (const [journey, folder] of Object.entries(tree.extraJourneyFolders ?? {}))
    if (treePath.startsWith(`${folder}/`)) return { journey, relative: treePath.slice(folder.length + 1) };
  return undefined;
}

/** Data files are read; a journey's served files (its `public/`, its photos) and notes are only listed. `relative` is the path inside its journey folder. */
function isDataFile(treePath: string, journey: { relative: string } | undefined): boolean {
  if (!treePath.endsWith(".json") && !treePath.endsWith(".ink")) return false;
  return !journey || (!journey.relative.startsWith(PUBLIC_PREFIX) && photoServedPath(journey.relative) === undefined);
}

/**
 * The extra journey folders of `root` (ContentLoadOptions) as journey ID →
 * posix path relative to `root`. Each must be an existing folder inside
 * `root`, outside `content/` and `journeys/`, named like no other journey folder.
 */
function resolveExtraJourneyFolders(root: string, directories: readonly string[], journeyFolders: readonly string[]): Record<string, string> {
  const folders: Record<string, string> = {};
  for (const directory of directories) {
    const absolute = path.resolve(root, directory);
    const relative = toPosix(path.relative(root, absolute));
    const id = path.basename(absolute);
    if (!relative || relative.startsWith("../") || relative === ".." || path.isAbsolute(relative) || relative === CONTENT_DIRECTORY || relative.startsWith(CONTENT_PREFIX) ||
      relative === JOURNEYS_DIRECTORY || relative.startsWith(JOURNEYS_PREFIX))
      throw new Error(`Extra journey folder must lie inside ${root} and outside content/ and journeys/: ${directory}`);
    if (!existsSync(absolute) || !statSync(absolute).isDirectory()) throw new Error(`Missing extra journey folder: ${absolute}`);
    const other = journeyFolders.includes(id) ? journeyContentPath(id) : folders[id];
    if (other) throw new Error(`Journey folder ${id} exists twice: ${other} and ${relative}`);
    folders[id] = relative;
  }
  return folders;
}

/**
 * The journey folders of `root`, by ID, sorted: the folders below `journeys/`
 * (dot folders skipped) that have a `content/` folder. One with only drafts
 * (`authoring/`) is not a journey yet.
 */
export function journeyFolderIds(root: string): string[] {
  const journeys = journeysDirectory(root);
  if (!existsSync(journeys)) return [];
  return readdirSync(journeys, { withFileTypes: true })
    .filter((entry) => entry.isDirectory() && !entry.name.startsWith(".") &&
      statSync(path.join(journeys, entry.name, JOURNEY_CONTENT_DIRECTORY), { throwIfNoEntry: false })?.isDirectory())
    .map((entry) => entry.name)
    .sort();
}

/**
 * What content:build reads below `root`, relative to it: the core layer
 * (`content`), each journey's content layer (`journeys/<journeyId>/content`)
 * and the shared `public`. The tools that build in a staging copy
 * (journey:release) copy these and fingerprint them.
 */
export function contentInputFolders(root: string): string[] {
  return [CONTENT_DIRECTORY, ...journeyFolderIds(root).map(journeyContentPath), "public"];
}

/**
 * Read the content of `root` from disk: every file below `content/`, each
 * journey's `journeys/<id>/content/` and `public/` and in the extra journey
 * folders, data files with their bytes. The journey folders are those of
 * journeyFolderIds.
 * With `scope` "manifests" only the journey folders and their manifests are
 * read (for readJourneyManifests).
 */
export function readContentTree(root: string, scope: "all" | "manifests" = "all", options: ContentLoadOptions = {}): ContentTree {
  const contentFolders = journeyFolderIds(root);
  const extra = resolveExtraJourneyFolders(root, options.extraJourneyDirectories ?? [], contentFolders);
  const tree = {
    root,
    journeyFolders: [...contentFolders, ...Object.keys(extra)].sort(),
    ...(Object.keys(extra).length ? { extraJourneyFolders: extra } : {}),
  };
  const files = new Map<string, Buffer | null>();
  if (scope === "manifests") {
    for (const id of tree.journeyFolders) {
      const treePath = `${journeyFolderPath(tree, id)}/${MANIFEST_FILE}`;
      const file = path.join(root, treePath);
      if (existsSync(file) && statSync(file).isFile()) files.set(treePath, readFileSync(file));
    }
    return { ...tree, files };
  }
  const voiceRecords = voiceRecordsOf(root, tree.journeyFolders);
  const add = (treePath: string) => files.set(treePath, isDataFile(treePath, journeyFileOf(tree, treePath)) ? readFileSync(path.join(root, treePath)) : null);
  for (const relative of listFiles(coreLayerDirectory(root))) add(`${CONTENT_PREFIX}${relative}`);
  for (const id of contentFolders) for (const relative of listFiles(path.join(root, journeyContentPath(id)))) add(`${journeyContentPath(id)}/${relative}`);
  for (const folder of Object.values(extra)) for (const relative of listFiles(path.join(root, folder))) add(`${folder}/${relative}`);
  const shared = path.join(root, "public");
  if (existsSync(shared)) for (const relative of listFiles(shared)) files.set(`${PUBLIC_PREFIX}${relative}`, null);
  return { ...tree, files, ...(voiceRecords.spoken.size ? { untilName: voiceRecords.spoken } : {}),
    ...(voiceRecords.unreadable.length ? { unreadableVoiceRecords: voiceRecords.unreadable } : {}) };
}

/** A journey's recorded.json (voice-records.ts: voiceRecordsFolder + RECORDED_FILE). */
export const recordedVoicesFile = (journeyId: string) => `${JOURNEYS_DIRECTORY}/${journeyId}/${JOURNEY_AUTHORING_DIRECTORY}/voice/recorded.json`;

/**
 * What the journeys' recorded.json files (voice-records.ts) say about the voices recorded up to a name the player sets:
 * voice ID → what each says (`spoken`), and the files that exist but cannot be read (missing ones are no problem).
 */
export function voiceRecordsOf(root: string, journeyIds: readonly string[]): { spoken: ReadonlyMap<string, string>; unreadable: string[] } {
  const spoken = new Map<string, string>();
  const unreadable: string[] = [];
  for (const journeyId of journeyIds) {
    const relative = recordedVoicesFile(journeyId);
    const file = path.join(root, relative);
    if (!existsSync(file)) continue;
    let clips: unknown;
    try {
      const data = JSON.parse(readFileSync(file, "utf8")) as { schemaVersion?: unknown; clips?: unknown };
      clips = data.schemaVersion === 1 ? data.clips : undefined;
    } catch {
      clips = undefined;
    }
    if (!clips || typeof clips !== "object" || Array.isArray(clips)) {
      unreadable.push(relative);
      continue;
    }
    for (const [id, clip] of Object.entries(clips as Record<string, unknown>)) {
      const said = (clip as { spoken?: unknown } | null)?.spoken;
      if (typeof said === "string") spoken.set(id, said);
    }
  }
  return { spoken, unreadable };
}

/**
 * The voices of the journeys recorded up to a name the player sets: voice ID → what each says (recorded.json `spoken`,
 * voice-records.ts). A recorded.json that is missing or cannot be read gives none (content:build warns about one it
 * cannot read, voice-changes.ts voiceRecordWarnings, and names it when a line with a name has a voice: checkVoiceTags).
 */
export function spokenUpToName(root: string, journeyIds: readonly string[]): ReadonlyMap<string, string> {
  return voiceRecordsOf(root, journeyIds).spoken;
}

/**
 * A ContentTree from files in memory (posix paths relative to `root` →
 * contents; null for a listed file that is not read, such as an image), for
 * tests and tools that check content without writing it to disk.
 */
export function contentTreeFromFiles(
  root: string,
  files: Readonly<Record<string, string | Buffer | null>>,
  extraJourneyFolders: Readonly<Record<string, string>> = {},
): ContentTree {
  const tree = new Map(Object.entries(files).map(([treePath, data]): [string, Buffer | null] =>
    [treePath, data === null ? null : Buffer.isBuffer(data) ? data : Buffer.from(data)]));
  const folders = Object.keys(extraJourneyFolders).length ? { extraJourneyFolders } : {};
  const journeyFolders = [...new Set([...tree.keys()].map((treePath) => journeyFileOf(folders, treePath)?.journey)
    .filter((id): id is string => !!id && !id.startsWith(".")))].sort();
  return { root, journeyFolders, ...folders, files: tree };
}

/**
 * The journey manifests of a tree, sorted by their `order`. A folder must be
 * named after its journey ID, and every folder must have a manifest with a
 * unique integer order.
 */
function manifestsFromTree(tree: ContentTree): JourneyManifest[] {
  const manifests = tree.journeyFolders.map((id): JourneyManifest => {
    const directory = path.join(tree.root, journeyFolderPath(tree, id));
    const file = path.join(directory, MANIFEST_FILE);
    const bytes = tree.files.get(`${journeyFolderPath(tree, id)}/${MANIFEST_FILE}`);
    if (!bytes) throw new Error(`Missing journey manifest: ${file}`);
    const data = parseJson(file, bytes);
    if (!isObject(data)) throw new Error(`Expected a JSON object in ${file}`);
    if (data.schemaVersion !== 1) throw new Error(`Unsupported journey manifest schemaVersion in ${file}: ${JSON.stringify(data.schemaVersion)}`);
    if (data.id !== id) throw new Error(`Journey folder name must equal the manifest id: ${file} has id ${JSON.stringify(data.id)}`);
    if (!Number.isSafeInteger(data.order)) throw new Error(`Journey manifest order must be an integer: ${file}`);
    return { id, order: data.order as number, directory, file, data };
  });
  const byOrder = new Map<number, JourneyManifest>();
  for (const manifest of manifests) {
    const previous = byOrder.get(manifest.order);
    if (previous) throw new Error(`Duplicate journey order ${manifest.order}: ${previous.file} and ${manifest.file}`);
    byOrder.set(manifest.order, manifest);
  }
  return manifests.sort((a, b) => a.order - b.order);
}

/**
 * Every journey of `journeys/` (its `content/` folder, and every extra journey
 * folder of `options`) with its `manifest.json`, sorted by the manifest
 * `order` (reads only the manifests).
 */
export function readJourneyManifests(root: string, options: ContentLoadOptions = {}): JourneyManifest[] {
  return manifestsFromTree(readContentTree(root, "manifests", options));
}

/**
 * The journey catalog generated from the manifests: every manifest without
 * its manifest-only keys (schemaVersion, order, authoring), in manifest order.
 */
export function journeyCatalogFromManifests(manifests: readonly JourneyManifest[]): MergedCatalog {
  const journeys = manifests.map((manifest) =>
    Object.fromEntries(Object.entries(manifest.data).filter(([key]) => !MANIFEST_ONLY_KEYS.includes(key))));
  const files = manifests.map((manifest) => manifest.file);
  return { value: { schemaVersion: 1, journeys }, provenance: { files, items: { journeys: files }, keys: {}, values: {} } };
}

/** Without any journey folder there is nothing to play; name the file that registers one. */
export function requireJourneyManifests(manifests: readonly JourneyManifest[]): void {
  if (!manifests.length)
    throw new Error("旅行編が登録されていません: journeys/<旅行編ID>/content/manifest.json を追加してください（No journey folder with a content/manifest.json below journeys/）。");
}

/** The validated journey catalog of loaded sources (generated from the journey manifests). */
export function journeyCatalogOf(sources: Pick<ContentSources, "manifests" | "catalogs">): JourneyCatalog {
  requireJourneyManifests(sources.manifests);
  return journeyCatalogSchema.parse(sources.catalogs[JOURNEY_CATALOG_KIND]!.value);
}

/** The validated journey catalog of `root` (reads only the journey manifests). */
export function readJourneyCatalog(root: string): JourneyCatalog {
  const manifests = readJourneyManifests(root);
  return journeyCatalogOf({ manifests, catalogs: { [JOURNEY_CATALOG_KIND]: journeyCatalogFromManifests(manifests) } });
}

/**
 * Content layers: the core layer (`content/`), then every journey's content
 * layer (`journeys/<journeyId>/content/` and the extra journey folders)
 * in manifest order.
 */
export function contentLayers(root: string, manifests = readJourneyManifests(root)): ContentLayer[] {
  return [
    { id: "core", type: "core", directory: coreLayerDirectory(root) },
    ...manifests.map(({ id, directory }): ContentLayer => ({ id, type: "journey", directory })),
  ];
}

/** Read every content layer of `root` and assemble it (readContentTree, then contentSourcesFromTree). */
export function loadContentSources(root: string, options: ContentLoadOptions = {}): ContentSources {
  return contentSourcesFromTree(readContentTree(root, "all", options));
}

/**
 * Assemble the content layers of a tree into one view, without reading the
 * disk. Throws on files outside the layout, merge conflicts, duplicate files,
 * unreadable JSON and a public file served by two folders; the merged data
 * itself is validated by the content pipeline (validateContent).
 */
export function contentSourcesFromTree(tree: ContentTree): ContentSources {
  const { root } = tree;
  const manifests = manifestsFromTree(tree);
  const layers = contentLayers(root, manifests);
  const layerIndex = new Map(layers.map((layer, index) => [layer.id, index]));
  const files: LayerFile[] = [];
  for (const [treePath, bytes] of tree.files) {
    const journey = journeyFileOf(tree, treePath);
    if (!journey && !treePath.startsWith(CONTENT_PREFIX)) continue;
    const index = journey === undefined ? 0 : layerIndex.get(journey.journey);
    if (index === undefined) continue;
    const layer = layers[index];
    const relative = journey === undefined ? treePath.slice(CONTENT_PREFIX.length) : journey.relative;
    files.push({ layer, layerIndex: index, relative, file: path.join(root, treePath), bytes });
  }
  files.sort(compareLayerFiles);
  const bytesOf = (item: LayerFile): Buffer => item.bytes ?? Buffer.alloc(0);

  const catalogFiles = new Map<CatalogKind, LayerFile[]>();
  const dataFiles: DataFileSource[] = [];
  const stories: StorySource[] = [];
  const postFiles: PostsSource[] = [];
  const storyFileById = new Map<string, string>();
  const englishFiles: EnglishSource[] = [];
  // Each journey's served files (its public/ and its photos folders) as served path → file.
  const servedByLayer = new Map<string, [string, string][]>();
  for (const item of files) {
    const type = classifyContentFile(item.relative, item.layer.type);
    if (type.type === "unknown") {
      const hint = item.layer.type === "core" && item.relative === JOURNEY_CATALOG_KIND
        ? " (journeys are registered by journeys/<journeyId>/content/manifest.json)"
        // An image has one place: the photos folders (docs/16 stage 4c-4); they hold images only.
        : item.layer.type === "journey" && photoServedPath(item.relative) !== undefined
          ? `（photos/ には画像だけを置きます。音・声・動画は public/assets/ に置いてください。Only images go in a photos folder）`
          : item.layer.type === "journey" && item.relative.startsWith("public/assets/") && isImageFile(item.relative)
            ? `（旅行編の画像は ${PHOTO_FOLDERS_JA} に置きます（docs/16_SCENARIO_FORMAT.md の段階4c-4）。` +
              `public/${item.relative.slice(PUBLIC_PREFIX.length)} なら ${PHOTOS_DIRECTORY}/${item.relative.slice("public/assets/".length)} に。` +
              `サイトのアドレスは同じです。A journey's images go in ${PHOTO_FOLDERS_EN}）`
        // A story of one scene in its own file (stories/<folder>/<name>.ink) was removed in docs/16 stage 4c-5.
        : item.layer.type === "journey" && item.relative.startsWith("stories/") && item.relative.endsWith(".ink")
          ? `（1つの場面だけのファイル（stories/<種類>/<名前>.ink）の形は、docs/16_SCENARIO_FORMAT.md の段階4c-5 でなくなりました。` +
            `場面は、その都市のフォルダの台本（cities/<都市>/*.ink）の knot に書いてください。A one-scene file is no longer read）`
          // The English lists of en/ became copies beside their source files in docs/16 stage 4d.
          : item.relative.startsWith("en/")
            ? `（英語の訳は、元のファイルの隣の英語の写し（cities/<都市>/<名前>.en.ink・<名前>.data.en.json など）に書きます` +
              `（docs/16_SCENARIO_FORMAT.md の段階4d）。en/ のフォルダは読みません。The English is a copy beside its source file）`
            : item.layer.type === "journey" ? `（旅行編のファイルの置き場は docs/16_SCENARIO_FORMAT.md の「フォルダ」。Not a file of a journey's layout）` : "";
      throw new Error(`Unknown content file: ${item.file}${hint}`);
    }
    if (type.type === "public" || type.type === "photo")
      servedByLayer.set(item.layer.id, [...(servedByLayer.get(item.layer.id) ?? []),
        [type.type === "photo" ? type.servedPath : item.relative.slice(PUBLIC_PREFIX.length), item.file]]);
    else if (type.type === "catalog") catalogFiles.set(type.kind, [...(catalogFiles.get(type.kind) ?? []), item]);
    else if (type.type === "data") dataFiles.push(readDataFile(item, type.cityId));
    else if (type.type === "english") englishFiles.push({ file: item.file, layer: item.layer.id, source: type.source, text: bytesOf(item).toString("utf8") });
    else if (type.type === "posts") postFiles.push({ cityId: type.cityId, file: item.file, layer: item.layer.id, source: bytesOf(item).toString("utf8") });
    else if (type.type === "story") {
      // The journey's scenario journey.ink: every journey may have one, so its story ID names the journey (docs/16 stage 4c-2).
      if (item.layer.type === "journey" && item.relative === JOURNEY_SCENARIO_FILE) type.id = scenarioStoryId(`${item.layer.id}_journey`);
      const previous = storyFileById.get(type.id);
      if (previous) throw new Error(`同じ名前の台本が2つあります（Duplicate story ID ${type.id}）: ${previous} と ${item.file}。台本のファイル名は旅行編の中で1つずつにしてください。`);
      storyFileById.set(type.id, item.file);
      const text = bytesOf(item).toString("utf8");
      const shown = displayPath(root, item.file);
      const { source, blocks, registrations } = readScenarioBlocks(text, shown);
      const entries = registrations.map((block): RegistrationEntry => ({ kind: registrationKind(block.kind)!, id: block.id, line: block.line,
        entry: blockEntry(block, shown, { cityId: type.cityId }) }));
      stories.push({ id: type.id, file: item.file, layer: item.layer.id, source, text, quizBlocks: blocks, registrations: entries,
        ...(type.cityId ? { cityId: type.cityId } : {}) });
    }
  }
  // A layer's data files: the journey's first, then its cities' in its manifest's order (the order their parts of a catalog join in).
  const cityOrder = new Map(manifests.flatMap((manifest) =>
    (Array.isArray(manifest.data.cities) ? manifest.data.cities as { id?: unknown }[] : []).map((city, index) => [`${manifest.id}:${String(city.id)}`, index] as const)));
  const dataOrder = (item: DataFileSource) => item.cityId === undefined ? -1 : cityOrder.get(`${item.layer}:${item.cityId}`) ?? Number.MAX_SAFE_INTEGER;
  dataFiles.sort((a, b) => layerIndex.get(a.layer)! - layerIndex.get(b.layer)! || dataOrder(a) - dataOrder(b) ||
    (a.cityId ?? "").localeCompare(b.cityId ?? ""));

  const catalogs: Partial<Record<CatalogKind, MergedCatalog>> = { [JOURNEY_CATALOG_KIND]: journeyCatalogFromManifests(manifests) };
  const blocks = registrationsByLayer(root, stories);
  for (const rule of CATALOG_RULES) {
    // Layer order (core first), not path order, decides the merge order. A journey's registration blocks join its data
    // files' entries of the same ID; the others follow the data file of their city (the journey's for journey.ink's), story by story.
    const kinds = REGISTRATION_KINDS.filter((kind) => kind.catalog === rule.kind);
    const sources: CatalogSource[] = [
      ...(catalogFiles.get(rule.kind) ?? []).sort((a, b) => a.layerIndex - b.layerIndex)
        .map((item) => ({ file: item.file, core: item.layer.type === "core", layer: item.layer.id, data: parseJson(item.file, bytesOf(item)) })),
      ...dataFiles.flatMap((item, index) => {
        const part = (item.data.catalogs as Record<string, unknown> | undefined)?.[rule.kind];
        const own = part === undefined ? [] : [{ file: item.file, core: false, layer: item.layer, data: joinBlocks(part, kinds, blocks.get(item.layer), item.file) }];
        // The stories after this data file: those of its city (of the journey's root for the journey's file), and after
        // the layer's last data file, those of the cities without one.
        const last = dataFiles[index + 1]?.layer !== item.layer;
        return [...own, ...storyParts(kinds, item.layer, blocks.get(item.layer), (cityId) => cityId === item.cityId || (last && !dataFiles.some((other) =>
          other.layer === item.layer && other.cityId === cityId)))];
      }),
      ...[...blocks.keys()].filter((layer) => !dataFiles.some((item) => item.layer === layer))
        .flatMap((layer) => storyParts(kinds, layer, blocks.get(layer), () => true)),
    ];
    const absent = sources.length ? undefined : absentCatalog(rule.kind);
    const merged = absent ? { value: absent, provenance: { files: [], items: {}, keys: {}, values: {} } } : mergeCatalog(rule, sources);
    if (merged && kinds.length && isObject(merged.value) && merged.value.schemaVersion === undefined)
      merged.value = { schemaVersion: defaultSchemaVersion(rule.kind), ...merged.value };
    // A catalog made of blocks only has its other lists empty.
    if (merged && kinds.length && isObject(merged.value))
      for (const [key, value] of Object.entries(absentCatalog(rule.kind) ?? {})) if (!(key in merged.value)) merged.value[key] = value;
    if (merged) catalogs[rule.kind] = merged;
  }
  for (const layerBlocks of blocks.values()) for (const block of layerBlocks) if (!block.used)
    throw new Error(`Registration block not joined: ${block.kind.name} ${block.id}`);

  const cities: CitySource[] = [];
  const tourFiles: TourSource[] = [];
  for (const item of dataFiles) {
    const { cityId, data, file, layer } = item;
    if (cityId === undefined) continue;
    cities.push({ id: cityId, layer, file, data: data.city, travel: data.travel, settings: data.travelSettings, transit: data.transit });
    for (const tour of (data.tours as unknown[] | undefined) ?? []) {
      const id = isObject(tour) && typeof tour.id === "string" ? tour.id : undefined;
      if (!id) throw new Error(`ツアーに id がありません（Tour without an id）: ${file} の tours`);
      tourFiles.push({ file, layer, id, data: tour });
    }
  }
  // Each knot's story: a knot's name is its scene's address (docs/16 stage 4c-3), so it is one in all the stories read.
  const knotFiles = new Map<string, string>();
  const knotFile = new Map<string, string>();
  for (const story of stories)
    for (const knot of knotNamesOf(story.source)) {
      const previous = knotFile.get(knot);
      if (previous !== undefined)
        throw new Error(`同じ名前の knot が2つあります（Duplicate knot ${knot}）: ${displayPath(root, previous)}${previous === story.file ? "" : ` と ${displayPath(root, story.file)}`}。` +
          "knot の名前は場面のIDなので、旅行編をまたいでも1つずつにしてください。");
      knotFile.set(knot, story.file);
      knotFiles.set(knot, story.id);
    }
  const { quizzes: quizFiles, sceneQuizzes } = battleQuizzes(root, catalogs, stories, dataFiles, knotFiles);
  // Whichever file holds them, the stories, cities, quizzes and tours are listed by ID (then layer).
  const byId = <T,>(idOf: (item: T) => string, layerOf: (item: T) => string) => (a: T, b: T) =>
    idOf(a) < idOf(b) ? -1 : idOf(a) > idOf(b) ? 1 : layerIndex.get(layerOf(a))! - layerIndex.get(layerOf(b))!;
  stories.sort(byId((item) => item.id, (item) => item.layer));
  cities.sort(byId((item) => item.id, (item) => item.layer));
  for (const [index, city] of cities.entries()) if (index && cities[index - 1].id === city.id)
    throw new Error(`同じ都市の都市フォルダが2つあります（Duplicate city ${city.id}）: ${cities[index - 1].file} と ${city.file}。都市は1つの旅行編にだけ置いてください。`);
  tourFiles.sort(byId((item) => item.id, (item) => item.layer));
  const quizId = (item: QuizSource) => isObject(item.data) && typeof item.data.id === "string" ? item.data.id : "";
  quizFiles.sort(byId(quizId, (item) => item.layer));

  // The served files: the root public/'s, then each journey's, a layer's in the order of their served paths.
  const rootServed = [...tree.files.keys()].filter((treePath) => treePath.startsWith(PUBLIC_PREFIX))
    .map((treePath): [string, string] => [treePath.slice(PUBLIC_PREFIX.length), path.join(root, treePath)]);
  const publicFiles = new Map<string, string>();
  for (const served of [rootServed, ...layers.map((layer) => servedByLayer.get(layer.id) ?? [])])
    for (const [assetPath, file] of served.sort(([a], [b]) => (a < b ? -1 : a > b ? 1 : 0))) {
      const previous = publicFiles.get(assetPath);
      if (previous) throw duplicatePublicFileError(root, assetPath, [previous, file]);
      publicFiles.set(assetPath, file);
    }

  return { root, layers, manifests, catalogs, cities, storyFiles: stories, postFiles, quizFiles, sceneQuizzes, knotFiles, tourFiles, englishFiles, dataFiles, publicFiles, tree };
}

/**
 * The battles' and the scenes' quizzes (docs/16 stage 4b-2, docs/17 stage 2). A battle's knot (its `storyId`) gives its quiz's
 * questions, its quiz blocks in order, each with the sources a data file of its journey gives under the question's ID
 * (`sources`). The quiz's ID is the battle's `quizId`, its landmark, scope and city the battle's. The quiz blocks of another
 * knot are its scene's quiz (content:build checks that the knot is a `# scene`). Stops at a quiz block before the file's
 * first knot, a question without sources, sources of no question and a question's sources given twice.
 */
function battleQuizzes(root: string, catalogs: Partial<Record<CatalogKind, MergedCatalog>>, stories: readonly StorySource[],
  dataFiles: readonly DataFileSource[], knotFiles: ReadonlyMap<string, string>): { quizzes: QuizSource[]; sceneQuizzes: SceneQuizSource[] } {
  const sources = new Map<string, { file: string; questionId: string; list: unknown }>();
  for (const item of dataFiles)
    for (const [questionId, list] of Object.entries((item.data.sources as Record<string, unknown> | undefined) ?? {})) {
      const key = `${item.layer}:${questionId}`;
      const previous = sources.get(key);
      if (previous) throw new Error(`問題 ${questionId} の出典が2か所にあります（Duplicate sources）: ${displayPath(root, previous.file)} と ${displayPath(root, item.file)} の "sources"`);
      sources.set(key, { file: item.file, questionId, list });
    }
  const battles = (catalogs["battles/catalog.json"]?.value as { battles?: unknown } | undefined)?.battles;
  const storyById = new Map(stories.map((story) => [story.id, story]));
  const asked = new Set<QuizBlock>();
  const sourced = new Set<string>();
  const quizzes: QuizSource[] = [];
  const sceneQuizzes: SceneQuizSource[] = [];
  const sourcedQuestions = (story: StorySource, blocks: readonly QuizBlock[]) => blocks.map((block) => {
    const { question, line } = block;
    asked.add(block);
    const key = `${story.layer}:${question.id}`;
    const found = sources.get(key);
    if (!found) throw new Error(`問題 ${question.id} の出典がありません。旅行編か都市のデータファイルの "sources" に、問題IDで書いてください` +
      `（Missing sources）: ${displayPath(root, story.file)}:${line}`);
    sourced.add(key);
    return { ...question, sources: found.list };
  });
  for (const battle of Array.isArray(battles) ? battles : []) {
    if (!isObject(battle) || typeof battle.storyId !== "string") continue;
    const knot = knotOf(battle.storyId);
    const story = storyById.get(knotFiles.get(knot) ?? "");
    const blocks = story?.quizBlocks.filter((block) => block.knot === knot) ?? [];
    if (!story || !blocks.length) continue;
    const questions = sourcedQuestions(story, blocks);
    quizzes.push({ file: story.file, layer: story.layer, data: {
      schemaVersion: 1, id: battle.quizId, landmarkId: battle.landmarkId,
      ...(battle.scope !== undefined ? { scope: battle.scope } : {}), ...(battle.cityId !== undefined ? { cityId: battle.cityId } : {}), questions,
    } });
  }
  // The other knots' blocks: their scenes' quizzes.
  for (const story of stories) {
    const block = story.quizBlocks.find((item) => !asked.has(item) && !item.knot);
    if (block) throw new Error(`クイズの欄は、場面（# scene）かクイズの相手（battles）の knot の中に書きます。この欄は台本の頭（最初の knot の前）にあります` +
      `（Quiz block outside a knot）: ${displayPath(root, story.file)}:${block.line}`);
    for (const knot of new Set(story.quizBlocks.filter((item) => !asked.has(item)).map((item) => item.knot!))) {
      const blocks = story.quizBlocks.filter((item) => item.knot === knot);
      sceneQuizzes.push({ file: story.file, layer: story.layer, knot, line: blocks[0].line, questions: sourcedQuestions(story, blocks) });
    }
  }
  for (const [key, found] of sources) if (!sourced.has(key))
    throw new Error(`"sources" の ${found.questionId} に当たるクイズの問題（::: quiz ${found.questionId}）がありません（Sources of no question）: ${displayPath(root, found.file)}`);
  return { quizzes, sceneQuizzes };
}

const SECTION_LABELS: Readonly<Record<string, string>> = { city: "都市", travel: "地点・経路・地図のイベント", travelSettings: "宿の地点・宿泊費・再挑戦の間隔" };
const CATALOG_KINDS: ReadonlySet<string> = new Set(CATALOG_RULES.map((rule) => rule.kind));

/** Read a data file (docs/16_SCENARIO_FORMAT.md): its sections are checked for their kind (object, list); their contents by the content pipeline. */
/** A registration block of a layer: its entry, its story's file and city, and whether a catalog part has taken it yet. */
type LayerBlock = RegistrationEntry & { file: string; cityId?: string; used: boolean };

/**
 * A file of registration blocks and comments only (cities/<city>/<city>.ink, journey.ink; docs/16 stage 4c-2): it has no
 * scene, and the game gets no story of it.
 */
export const isBlocksOnly = (story: Pick<StorySource, "registrations" | "source">): boolean =>
  story.registrations.length > 0 && story.source.split("\n").every((line) => !line.trim() || /^\s*\/\//u.test(line));

/** The registration blocks of each journey layer, in story order; stops at an ID written in two blocks of a kind. */
function registrationsByLayer(root: string, stories: readonly StorySource[]): Map<string, LayerBlock[]> {
  const found = new Map<string, LayerBlock[]>();
  const seen = new Map<string, string>();
  for (const story of stories) for (const item of story.registrations) {
    const where = `${displayPath(root, story.file)}:${item.line}`;
    const key = `${story.layer}:${item.kind.name}:${item.id}`;
    const previous = seen.get(key);
    if (previous) throw new Error(`同じIDの ${item.kind.name} の欄が2つあります（${item.id}）: ${previous} と ${where}`);
    seen.set(key, where);
    found.set(story.layer, [...(found.get(story.layer) ?? []), { ...item, file: story.file, ...(story.cityId ? { cityId: story.cityId } : {}), used: false }]);
  }
  return found;
}

/** A data file's part of a catalog, each entry of a registration kind joined with the block of its ID (if any). */
function joinBlocks(part: unknown, kinds: readonly RegistrationKind[], blocks: readonly LayerBlock[] | undefined, file: string): unknown {
  if (!kinds.length || !blocks?.length || !isObject(part)) return part;
  const joined: Record<string, unknown> = { ...part };
  for (const kind of kinds) {
    const value = part[kind.list];
    const blockOf = (id: string) => {
      const block = blocks.find((item) => item.kind === kind && item.id === id && !item.used);
      if (block) block.used = true;
      return block;
    };
    const where = (block: LayerBlock) => `${file} / ${block.file}:${block.line}`;
    if (kind.record && isObject(value))
      joined[kind.list] = Object.fromEntries(Object.entries(value).map(([id, entry]) => {
        const block = blockOf(id);
        return [id, block ? joinEntry(kind, id, block.entry, isObject(entry) ? entry : {}, where(block)) : entry];
      }));
    else if (Array.isArray(value))
      joined[kind.list] = value.map((entry) => {
        const id = isObject(entry) ? entry[kind.idKey ?? "id"] : undefined;
        const block = typeof id === "string" ? blockOf(id) : undefined;
        return block && isObject(entry) ? joinEntry(kind, block.id, block.entry, entry, where(block)) : entry;
      });
  }
  return joined;
}

/** The catalog parts of the blocks not joined yet whose story's city `takes` (a story at the journey's root: undefined), one per story. */
function storyParts(kinds: readonly RegistrationKind[], layer: string, blocks: readonly LayerBlock[] | undefined,
  takes: (cityId: string | undefined) => boolean): CatalogSource[] {
  const parts: CatalogSource[] = [];
  for (const block of blocks ?? []) {
    if (block.used || !kinds.includes(block.kind) || !takes(block.cityId)) continue;
    block.used = true;
    let part = parts.at(-1);
    if (!part || part.file !== block.file) parts.push(part = { file: block.file, core: false, layer, data: {} });
    const data = part.data as Record<string, unknown>;
    const entry = joinEntry(block.kind, block.id, block.entry, undefined, block.file);
    if (block.kind.record) data[block.kind.list] = { ...(data[block.kind.list] as Record<string, unknown> | undefined), [block.id]: entry };
    else data[block.kind.list] = [...((data[block.kind.list] as unknown[] | undefined) ?? []), entry];
  }
  return parts;
}

function readDataFile(item: LayerFile, cityId: string | undefined): DataFileSource {
  const data = parseJson(item.file, item.bytes ?? Buffer.alloc(0));
  const where = `${item.file}${cityId ? `（都市 ${cityId} のデータファイル）` : "（旅行編のデータファイル）"}`;
  if (!isObject(data)) throw new Error(`Expected a JSON object in ${item.file}`);
  if (data.schemaVersion !== 1) throw new Error(`データファイルの schemaVersion は 1 にしてください（Unsupported data file schemaVersion）: ${where}`);
  for (const [key, value] of Object.entries(data)) {
    if (!(DATA_SECTIONS as readonly string[]).includes(key))
      throw new Error(`データファイルに知らない欄 "${key}" があります（Unknown data file section）: ${where}。欄は ${DATA_SECTIONS.join("・")} です。`);
    if (!cityId && CITY_DATA_SECTIONS.has(key as DataSection))
      throw new Error(`"${key}" は都市のデータファイル（cities/<都市>/<都市>.data.json）に書いてください（City section in the journey's data file）: ${where}`);
    if (key === "tours" && !Array.isArray(value))
      throw new Error(`データファイルの "${key}" は一覧（[…]）にしてください（Expected a list）: ${where}`);
    if (key === "sources" && (!isObject(value) || Object.values(value).some((list) => !Array.isArray(list))))
      throw new Error(`データファイルの "sources" は、問題IDごとの出典の一覧（{ "<問題ID>": [ … ] }）にしてください（Expected sources by question ID）: ${where}`);
    if (key === "catalogs") {
      if (!isObject(value)) throw new Error(`データファイルの "catalogs" はオブジェクトにしてください（Expected an object）: ${where}`);
      for (const kind of Object.keys(value))
        if (!CATALOG_KINDS.has(kind)) throw new Error(`データファイルの catalogs に知らない種類 "${kind}" があります（Unknown catalog kind）: ${where}`);
    }
  }
  if (cityId) for (const section of ["city", "travel", "travelSettings"] as const)
    if (!isObject(data[section]))
      throw new Error(`都市 ${cityId} のデータファイル ${item.file} に "${section}"（${SECTION_LABELS[section]}）がありません` +
        `（Missing ${section} in the city's data file）。`);
  return { file: item.file, layer: item.layer.id, ...(cityId ? { cityId } : {}), data };
}

/**
 * The sources of the core layer and the given journey folders only: what
 * content:build reads when the other journey folders are removed. Lets a
 * test or tool validate one journey layer (with the core layer) in memory.
 */
export function selectJourneys(sources: ContentSources, journeyIds: readonly string[]): ContentSources {
  const { tree } = sources;
  for (const id of journeyIds)
    if (!tree.journeyFolders.includes(id)) throw new Error(`Unknown journey folder: ${id}`);
  const keep = (treePath: string) => {
    const journey = journeyFileOf(tree, treePath)?.journey;
    return journey === undefined || !tree.journeyFolders.includes(journey) || journeyIds.includes(journey);
  };
  const extra = Object.entries(tree.extraJourneyFolders ?? {}).filter(([id]) => journeyIds.includes(id));
  return contentSourcesFromTree({
    root: tree.root,
    journeyFolders: tree.journeyFolders.filter((id) => journeyIds.includes(id)),
    ...(extra.length ? { extraJourneyFolders: Object.fromEntries(extra) } : {}),
    files: new Map([...tree.files].filter(([treePath]) => keep(treePath))),
    ...(tree.untilName ? { untilName: tree.untilName } : {}),
    ...(tree.unreadableVoiceRecords ? { unreadableVoiceRecords: tree.unreadableVoiceRecords } : {}),
  });
}

/** Two files are served at the same URL path (two public or photos folders): the game would serve only one of them. */
export function duplicatePublicFileError(root: string, assetPath: string, files: readonly string[]): Error {
  return new Error(`同じアドレス ${assetPath} で出すファイルが2つあります：${files.map((file) => displayPath(root, file)).join(" と ")}。` +
    `どちらかの名前か置き場を変えてください（Public file ${assetPath} is served by more than one file）。`);
}

/**
 * A folder the game serves: its file `<directory>/<x>` at `<prefix><x>` (the root `public/` and a journey's `public/`:
 * no prefix; a journey's photos folders, docs/16 stage 4c-4: `assets/`).
 */
export type ServedFolder = { directory: string; prefix: string };

/**
 * The folders the game serves, on disk: the root `public/`, then each journey layer's existing `public/`, `photos/` and
 * `cities/<city>/photos/` (for the tools that look a file up on disk; content:build lists the served files: publicFiles).
 */
export function servedFolders(root: string, layers: readonly ContentLayer[] = contentLayers(root)): ServedFolder[] {
  return [{ directory: path.join(root, "public"), prefix: "" }, ...layers.filter((layer) => layer.type === "journey").flatMap((layer) => {
    const cities = path.join(layer.directory, CITIES_DIRECTORY);
    const cityIds = existsSync(cities)
      ? readdirSync(cities, { withFileTypes: true }).filter((entry) => entry.isDirectory() && !entry.name.startsWith(".")).map((entry) => entry.name).sort()
      : [];
    return [{ directory: path.join(layer.directory, "public"), prefix: "" },
      ...[layer.directory, ...cityIds.map((cityId) => path.join(cities, cityId))]
        .map((folder) => ({ directory: path.join(folder, PHOTOS_DIRECTORY), prefix: "assets/" }))]
      .filter((folder) => existsSync(folder.directory));
  })];
}

/** The journey layer that serves `file` (an absolute path from publicFiles: its `public/` or a photos folder); undefined for the root `public/`. */
export function servingJourney(sources: Pick<ContentSources, "layers">, file: string): ContentLayer | undefined {
  return sources.layers.find((layer) => layer.type === "journey" && file.startsWith(layer.directory + path.sep));
}

/**
 * Parse the merged `kind` with its schema. Errors name the layer file each
 * failing entry comes from (provenance), with the issue paths as positions
 * inside that file (localIssuePath); the cause keeps the merged positions.
 * Issues without a single source file (e.g. a rule over the whole merged
 * list) name every file of the catalog with the merged positions.
 */
export function parseCatalog<T>(sources: Pick<ContentSources, "catalogs" | "root">, schema: { parse(value: unknown): T }, kind: CatalogKind): T {
  const merged = sources.catalogs[kind];
  if (!merged) throw new Error(`Missing content file: ${kind} (no content layer provides it)`);
  try {
    return schema.parse(merged.value);
  } catch (error) {
    const issues = schemaIssues(error);
    const located = issues.map((issue) => ({ issue, file: sourceFileOf(merged.provenance, issue.path ?? []) }));
    if (located.length && located.every((item) => item.file)) {
      const byFile = new Map<string, SchemaIssue[]>();
      for (const { issue, file } of located)
        byFile.set(file!, [...(byFile.get(file!) ?? []), { ...issue, path: localIssuePath(merged.provenance, issue.path ?? []) }]);
      throw new Error([...byFile].map(([file, fileIssues]) => invalidContent(displayPath(sources.root, file), fileIssues, error)).join("\n"),
        { cause: error });
    }
    const label = merged.provenance.files.map((file) => displayPath(sources.root, file)).join(", ") || `${kind} (no content layer provides it)`;
    throw new Error(invalidContent(label, issues, error), { cause: error });
  }
}

/** Parse one loaded file's JSON with its schema; errors name the file (`file`: as the message shows it, e.g. a displayPath). */
export function parseSourceFile<T>(schema: { parse(value: unknown): T }, file: string, data: unknown): T {
  try {
    return schema.parse(data);
  } catch (error) {
    throw new Error(invalidContent(file, schemaIssues(error), error), { cause: error });
  }
}

/** The schema error of a file: a heading, then one short line per problem. An error without problems keeps its own message. */
function invalidContent(label: string, issues: readonly SchemaIssue[], error: unknown): string {
  return issues.length ? `Invalid content in ${label}:\n${schemaIssueLines(issues)}`
    : `Invalid content in ${label}: ${error instanceof Error ? error.message : String(error)}`;
}

/**
 * The part of the catalog `kind` that `file` gives (a file of the merged catalog's provenance): the core layer's catalog
 * file, or the `catalogs` part of a journey's data file. Undefined when the file gives none.
 */
export function catalogPartOf(sources: Pick<ContentSources, "root" | "tree" | "dataFiles">, kind: CatalogKind, file: string): unknown {
  const dataFile = sources.dataFiles.find((item) => item.file === file);
  if (dataFile) return (dataFile.data.catalogs as Record<string, unknown> | undefined)?.[kind];
  const bytes = sources.tree.files.get(toPosix(path.relative(sources.root, file)));
  return bytes ? JSON.parse(bytes.toString("utf8")) as unknown : undefined;
}

/** The city's data file, or a clear error when no journey has it. */
export function requireCity(sources: ContentSources, cityId: string): CitySource {
  const city = sources.cities.find((item) => item.id === cityId);
  if (!city) throw new Error(`都市 ${cityId} のデータファイル cities/${cityId}/${cityId}.data.json がありません（Missing city data file; no journey provides it）。`);
  return city;
}

/** The Ink file of a story ID in whichever layer provides it. */
export function storyFile(sources: ContentSources, storyId: string): string | undefined {
  return sources.storyFiles.find((story) => story.id === storyId)?.file;
}

/**
 * The layer that holds (or will hold) a journey's city files: the one layer
 * where its existing cities live, else the journey's own folder.
 */
export function journeyLayer(sources: ContentSources, journeyId: string): ContentLayer {
  const manifest = sources.manifests.find((item) => item.id === journeyId);
  if (!manifest) throw new Error(`Unknown journey: ${journeyId}`);
  const planned = Array.isArray(manifest.data.cities) ? manifest.data.cities as { id?: unknown }[] : [];
  const layerIds = new Set(sources.cities.filter((city) => planned.some((item) => item.id === city.id)).map((city) => city.layer));
  if (layerIds.size > 1) throw new Error(`Journey cities must live in one content layer: ${journeyId} (${[...layerIds].join(", ")})`);
  const layerId = [...layerIds][0] ?? journeyId;
  return sources.layers.find((layer) => layer.id === layerId)!;
}

/** The layer that owns a city: the one with its city file, else the layer of its journey's cities. */
export function cityLayer(sources: ContentSources, cityId: string): ContentLayer {
  const city = sources.cities.find((item) => item.id === cityId);
  if (city) return sources.layers.find((layer) => layer.id === city.layer)!;
  const journeys = sources.manifests.filter((manifest) =>
    Array.isArray(manifest.data.cities) && (manifest.data.cities as { id?: unknown }[]).some((item) => item.id === cityId));
  if (journeys.length !== 1) throw new Error(`Register city ${cityId} in exactly one journey`);
  return journeyLayer(sources, journeys[0].id);
}

/** Root-relative posix path for messages, e.g. `journeys/milano/content/cities/milano/milano_darsena.ink`. */
export function displayPath(root: string, file: string): string {
  return toPosix(path.relative(root, file));
}
