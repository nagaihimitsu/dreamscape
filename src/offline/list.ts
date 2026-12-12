/**
 * The list of a production build's files that 「オフラインで遊ぶ」 keeps on a device (user request 2026-11-17: a journey
 * the player chooses is loaded whole, so it plays without a network; never by default). The page loads the files it
 * names and the service worker answers from the copies (src/offline/state.ts, src/sw/offline-rules.ts). Pure and
 * without imports: the build, the page and the worker share it.
 *
 * The site serves it in parts (編パック計画の段階2d, so that a journey can be published alone): the engine's files
 * (`offline-files.json` beside index.html, an EngineList), the list of the journeys (`journeys/index.json`, which names
 * each journey's list: IndexOffline) and each journey's own (`journeys/<journeyId>/offline-<hash>.json`, a JourneyList).
 * The build writes them (scripts/offline-list-build.ts) and the dist check reads them back (scripts/dist-guard.ts
 * checkOfflineList); the page and the publishing script join them (joinOfflineLists) into one OfflineList, the form the
 * store and the worker keep.
 */

/** The engine's list in the build, beside index.html. Its name never changes: the page asks for it to learn of a new build. */
export const OFFLINE_LIST_FILE = "offline-files.json";
/** The list of the journeys (src/content/pack-paths.ts JOURNEY_INDEX_FILE), which names each journey's list. */
export const JOURNEYS_LIST_FILE = "journeys/index.json";
/** The page: every start of a device that keeps a journey opens the kept copy of it. */
export const PAGE_FILE = "index.html";
/** The files of a build that no list names: the service worker (the browser itself keeps it) and the engine's list. */
export const UNLISTED_FILES: readonly string[] = ["sw.js", OFFLINE_LIST_FILE];

/** The served path of a journey's list (named after its content; the list of the journeys names it). */
export function journeyListPath(journeyId: string, file: string): string {
  return `journeys/${journeyId}/${file}`;
}

/** The name of a journey's list: `offline-<first 16 hex of its SHA-256>.json`. */
export const JOURNEY_LIST_NAME = /^offline-[0-9a-f]{16}\.json$/u;

/** A listed file: its path under index.html's folder, its size in bytes and the hash of its bytes (listSha). */
export type OfflineFile = [path: string, bytes: number, sha: string];

/** The whole list of a build: the form the store and the worker keep (joinOfflineLists makes it of the site's parts). */
export type OfflineList = {
  schemaVersion: 1;
  /**
   * The build's name: 16 hex, the first 8 of the engine's (EngineList build) and the first 8 of the hash of the list of
   * the journeys, which names every journey's list. Two builds with the same files share it.
   */
  build: string;
  /**
   * The deploy's number (the build's DREAMSCAPE_RELEASE: the publish's time or the CI run number, 0 for a local build;
   * the higher of the engine's and the list of the journeys'). A device never goes back to a lower one.
   */
  release: number;
  /** The page's entry script (index.html's module script), one of `shared`. */
  entry: string;
  /**
   * What every journey needs: the page, all the code, the served files of no journey, the list of the journeys and each
   * playable journey's credits (the credits list shows every journey's). Sorted by path.
   */
  shared: OfflineFile[];
  /** Each playable journey's own files (in the catalog's order), sorted by path. */
  journeys: Record<string, OfflineFile[]>;
};

/** The engine's list (OFFLINE_LIST_FILE): the files of the build that are not the journeys'. */
export type EngineList = {
  schemaVersion: 2;
  /** 16 hex of the SHA-256 over every listed file's path and hash. */
  build: string;
  release: number;
  /** The page's entry script, one of `files`. */
  entry: string;
  /** The page, all the code and the served files of no journey. Sorted by path. */
  files: OfflineFile[];
};

/** A journey's list (`journeys/<journeyId>/offline-<hash>.json`). */
export type JourneyList = {
  schemaVersion: 1;
  /** Its own files: its pack, its English and its served pictures and sounds. Sorted by path. */
  files: OfflineFile[];
  /** What a device that keeps any journey takes of it: its credits (the credits list shows every journey's). Sorted by path. */
  shared: OfflineFile[];
};

/** What the list of the journeys (JOURNEYS_LIST_FILE) tells of the build. */
export type IndexOffline = {
  /** The deploy that last changed it. */
  release: number;
  /** The engine's build it goes with (EngineList build): a page that reads the two of different publishes waits for both. */
  engine: string;
  /** The journeys players can open that have a list, in the catalog's order. */
  playable: string[];
  /** Each journey's list (its file name), a journey players cannot open yet included (Debug opens its pack). */
  lists: Record<string, string>;
};

/** A listed file's hash: the first 16 hex of the SHA-256 of its bytes. */
export function listSha(sha256: string): string {
  return sha256.slice(0, 16);
}

const SHA = /^[0-9a-f]{16}$/u;

/** Whether `value` is a file's path under index.html's folder: no folder above it, no address of its own. */
function listedPath(value: unknown): value is string {
  return typeof value === "string" && !value.includes("\\") && value.split("/").every((part) => part !== "" && part !== "." && part !== "..");
}

/** Whether `value` is a non-negative safe integer (a size, a deploy's number). */
function count(value: unknown): value is number {
  return Number.isSafeInteger(value) && (value as number) >= 0;
}

function record(value: unknown): Record<string, unknown> | null {
  return typeof value === "object" && value !== null && !Array.isArray(value) ? value as Record<string, unknown> : null;
}

/** "newer" for a later schemaVersion than `version` (a build after this code), else "malformed". */
function otherVersion(data: Record<string, unknown>, version: number): "newer" | "malformed" {
  return Number.isSafeInteger(data.schemaVersion) && (data.schemaVersion as number) > version ? "newer" : "malformed";
}

function listedFiles(value: unknown, seen: Set<string>): OfflineFile[] | null {
  if (!Array.isArray(value)) return null;
  const files: OfflineFile[] = [];
  for (const item of value) {
    if (!Array.isArray(item) || item.length !== 3) return null;
    const [path, bytes, sha] = item as unknown[];
    if (!listedPath(path) || seen.has(path) || !count(bytes) || typeof sha !== "string" || !SHA.test(sha)) return null;
    seen.add(path);
    files.push([path, bytes as number, sha]);
  }
  return files;
}

/**
 * Read a list (parsed JSON), strictly: "newer" for a later schemaVersion (a build after this code), "malformed" for
 * anything else that is not a list — a file listed twice (in one group or in two), a path that leaves index.html's
 * folder, a size or hash of another shape, or a list without the page or its entry script among the shared files.
 */
export function readOfflineList(value: unknown): OfflineList | "newer" | "malformed" {
  const data = record(value);
  if (!data) return "malformed";
  if (data.schemaVersion !== 1) return otherVersion(data, 1);
  if (typeof data.build !== "string" || !SHA.test(data.build)) return "malformed";
  if (!count(data.release)) return "malformed";
  const seen = new Set<string>();
  const shared = listedFiles(data.shared, seen);
  const groups = record(data.journeys);
  if (!shared || !groups) return "malformed";
  const journeys: Record<string, OfflineFile[]> = {};
  for (const [journeyId, files] of Object.entries(groups)) {
    const own = listedFiles(files, seen);
    if (!own) return "malformed";
    journeys[journeyId] = own;
  }
  const kept = new Set(shared.map(([path]) => path));
  if (typeof data.entry !== "string" || !kept.has(data.entry) || !kept.has(PAGE_FILE)) return "malformed";
  return { schemaVersion: 1, build: data.build, release: data.release as number, entry: data.entry, shared, journeys };
}

/**
 * Read what the site serves as OFFLINE_LIST_FILE: the engine's list (schemaVersion 2), or the whole list of a build of
 * before 編パック計画の段階2d (schemaVersion 1, as readOfflineList reads it), which needs no other part. "newer" and
 * "malformed" as readOfflineList.
 */
export function readEngineList(value: unknown): EngineList | OfflineList | "newer" | "malformed" {
  const data = record(value);
  if (!data) return "malformed";
  if (data.schemaVersion === 1) return readOfflineList(data);
  if (data.schemaVersion !== 2) return otherVersion(data, 2);
  if (typeof data.build !== "string" || !SHA.test(data.build) || !count(data.release)) return "malformed";
  const files = listedFiles(data.files, new Set());
  if (!files || typeof data.entry !== "string" || !files.some(([path]) => path === data.entry) || !files.some(([path]) => path === PAGE_FILE)) return "malformed";
  return { schemaVersion: 2, build: data.build, release: data.release, entry: data.entry, files };
}

/** Read a journey's list (parsed JSON), strictly; "newer" and "malformed" as readOfflineList. */
export function readJourneyList(value: unknown): JourneyList | "newer" | "malformed" {
  const data = record(value);
  if (!data) return "malformed";
  if (data.schemaVersion !== 1) return otherVersion(data, 1);
  const seen = new Set<string>();
  const files = listedFiles(data.files, seen);
  const shared = listedFiles(data.shared, seen);
  return files && shared ? { schemaVersion: 1, files, shared } : "malformed";
}

const JOURNEY_ID = /^[a-z][a-z0-9_]*$/u;

/**
 * Read what the list of the journeys (parsed JSON) tells of the build: its `release`, `engine` and `offline` (each
 * journey's list), and from its catalog (`journeys`) the playable ones (status "available") that have a list.
 * "malformed" without them (a list of the journeys of before 編パック計画の段階2d has none).
 */
export function readIndexOffline(value: unknown): IndexOffline | "malformed" {
  const data = record(value);
  const offline = record(data?.offline);
  if (!data || !offline || !count(data.release) || typeof data.engine !== "string" || !SHA.test(data.engine) || !Array.isArray(data.journeys)) return "malformed";
  const lists: Record<string, string> = {};
  for (const [journeyId, file] of Object.entries(offline)) {
    if (!JOURNEY_ID.test(journeyId) || typeof file !== "string" || !JOURNEY_LIST_NAME.test(file)) return "malformed";
    lists[journeyId] = file;
  }
  const playable: string[] = [];
  for (const journey of data.journeys) {
    const entry = record(journey);
    if (typeof entry?.id !== "string") return "malformed";
    if (entry.status === "available" && Object.hasOwn(lists, entry.id) && !playable.includes(entry.id)) playable.push(entry.id);
  }
  return { release: data.release, engine: data.engine, playable, lists };
}

const byPath = (left: OfflineFile, right: OfflineFile) => (left[0] < right[0] ? -1 : left[0] > right[0] ? 1 : 0);

/**
 * The whole list of a build from the site's parts: the engine's list, the list of the journeys (`index`: its own entry
 * in the list, `[JOURNEYS_LIST_FILE, bytes, hash]`, and what it tells) and the lists of its playable journeys
 * (`journeys`, by journey). "malformed" when they do not make one list: a playable journey's list is missing, or a file
 * is listed twice. (Whether the list of the journeys goes with this engine is the caller's to check: readSiteLists.)
 */
export function joinOfflineLists(engine: EngineList, index: { file: OfflineFile; offline: IndexOffline }, journeys: Readonly<Record<string, JourneyList>>): OfflineList | "malformed" {
  if (index.file[0] !== JOURNEYS_LIST_FILE) return "malformed";
  if (!index.offline.playable.every((journeyId) => Object.hasOwn(journeys, journeyId))) return "malformed";
  const joined = readOfflineList({
    schemaVersion: 1,
    build: `${engine.build.slice(0, 8)}${index.file[2].slice(0, 8)}`,
    release: Math.max(engine.release, index.offline.release),
    entry: engine.entry,
    shared: [...engine.files, index.file, ...index.offline.playable.flatMap((journeyId) => journeys[journeyId].shared)].sort(byPath),
    journeys: Object.fromEntries(index.offline.playable.map((journeyId) => [journeyId, journeys[journeyId].files])),
  });
  return typeof joined === "string" ? "malformed" : joined;
}

/** How a build's parts are read: a file's bytes by its path under index.html's folder (undefined when the site has none; throws when it cannot say), and the SHA-256 of bytes in hex. */
export type ListReader = {
  read(path: string): Promise<Uint8Array<ArrayBuffer> | undefined>;
  digest(bytes: Uint8Array<ArrayBuffer>): Promise<string>;
};

/** A build's lists as read from its parts (readSiteLists). */
export type SiteLists = {
  /** The whole list a device keeps. */
  list: OfflineList;
  /** The engine's build (EngineList build; a build of before 編パック計画の段階2d: the list's). */
  engine: string;
  /** Every file the lists name, once: the whole list's, the lists of the journeys and, when read with `all`, the files of the journeys players cannot open yet. */
  files: OfflineFile[];
  /**
   * The parts the whole list is made of (a build of 編パック計画の段階2d and later; none before): the engine's files, and
   * each journey's list read (its served path and what it names), by journey.
   */
  parts?: { engine: OfflineFile[]; journeys: Record<string, { path: string; list: JourneyList }> };
};

/** Why a build's parts do not make a list: which part, and what is wrong with it. */
export type ListProblem = {
  path: string;
  /**
   * - "missing": the site has no such file (a list names it);
   * - "unreadable": not a list of this form;
   * - "hash": a journey's list whose bytes are not those its name says;
   * - "other-engine": the list of the journeys goes with another engine's build (a publish half done);
   * - "twice": `path` is listed twice;
   * - "join": the parts make no list for another reason (a playable journey's list missing from them).
   */
  reason: "missing" | "unreadable" | "hash" | "other-engine" | "twice" | "join";
};

export type SiteListsRead = { kind: "lists"; lists: SiteLists } | { kind: "none" } | { kind: "newer" } | { kind: "malformed"; problem: ListProblem };

function parsed(bytes: Uint8Array<ArrayBuffer>): unknown {
  try {
    return JSON.parse(new TextDecoder("utf-8", { fatal: true }).decode(bytes));
  } catch {
    return undefined;
  }
}

/**
 * Read a build's lists from the site (or a folder) by `reader`: the engine's list (OFFLINE_LIST_FILE; "none" without
 * one, "newer" for one of a later form), the list of the journeys and the lists it names — of the playable journeys,
 * or with `all` of every journey (the publishing script and the dist check: every file of the build) — joined into the
 * whole list (joinOfflineLists). A whole list of before 編パック計画の段階2d needs no other part. The list of the
 * journeys must go with the engine's list (a publish puts it up before the engine's: a page that reads them halfway
 * asks again later), but with `mixed` (the publishing script: what a publish that stopped halfway left on the server).
 */
export async function readSiteLists(reader: ListReader, { all = false, mixed = false }: { all?: boolean; mixed?: boolean } = {}): Promise<SiteListsRead> {
  const engineBytes = await reader.read(OFFLINE_LIST_FILE);
  if (engineBytes === undefined) return { kind: "none" };
  const engine = readEngineList(parsed(engineBytes));
  if (engine === "newer") return { kind: "newer" };
  const malformed = (path: string, reason: ListProblem["reason"]): SiteListsRead => ({ kind: "malformed", problem: { path, reason } });
  if (engine === "malformed") return malformed(OFFLINE_LIST_FILE, "unreadable");
  if (engine.schemaVersion === 1) return { kind: "lists", lists: { list: engine, engine: engine.build, files: [...engine.shared, ...Object.values(engine.journeys).flat()] } };
  const indexBytes = await reader.read(JOURNEYS_LIST_FILE);
  if (indexBytes === undefined) return malformed(JOURNEYS_LIST_FILE, "missing");
  const offline = readIndexOffline(parsed(indexBytes));
  if (offline === "malformed") return malformed(JOURNEYS_LIST_FILE, "unreadable");
  if (offline.engine !== engine.build && !mixed) return malformed(JOURNEYS_LIST_FILE, "other-engine");
  const indexFile: OfflineFile = [JOURNEYS_LIST_FILE, indexBytes.byteLength, listSha(await reader.digest(indexBytes))];
  const journeys: Record<string, JourneyList> = {};
  const parts: NonNullable<SiteLists["parts"]> = { engine: engine.files, journeys: {} };
  const files: OfflineFile[] = [...engine.files, indexFile];
  for (const [journeyId, file] of Object.entries(offline.lists)) {
    if (!all && !offline.playable.includes(journeyId)) continue;
    const path = journeyListPath(journeyId, file);
    const bytes = await reader.read(path);
    if (bytes === undefined) return malformed(path, "missing");
    const sha = listSha(await reader.digest(bytes));
    if (file !== `offline-${sha}.json`) return malformed(path, "hash");
    const list = readJourneyList(parsed(bytes));
    if (typeof list === "string") return malformed(path, "unreadable");
    journeys[journeyId] = list;
    parts.journeys[journeyId] = { path, list };
    files.push([path, bytes.byteLength, sha], ...list.files, ...list.shared);
  }
  const seen = new Set<string>();
  for (const [path] of files) {
    if (seen.has(path)) return malformed(path, "twice");
    seen.add(path);
  }
  const list = joinOfflineLists(engine, { file: indexFile, offline }, journeys);
  if (list === "malformed") return malformed(OFFLINE_LIST_FILE, "join");
  return { kind: "lists", lists: { list, engine: engine.build, files, parts } };
}
