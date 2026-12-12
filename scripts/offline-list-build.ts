import { createHash } from "node:crypto";
// With their extensions: vite.config.ts loads this module through scripts/service-worker-build.ts (Vite's native config loader asks for them).
import { entryScript } from "./dist-guard.ts";
import type { JourneyFiles } from "./journey-files.ts";
import { fileRule } from "../src/sw/cache-rules.ts";
import {
  JOURNEYS_LIST_FILE, journeyListPath, listSha, OFFLINE_LIST_FILE, readEngineList, UNLISTED_FILES, type EngineList, type JourneyList, type OfflineFile, type OfflineList,
} from "../src/offline/list.ts";

// The production build's lists for 「オフラインで遊ぶ」 (src/offline/list.ts; user request 2026-11-17): every file of the
// build, by the journey it belongs to, with its size and hash — the engine's list and each journey's (編パック計画の段階2d).
// The service worker's build plugin writes them once the build is complete (scripts/service-worker-build.ts) and the
// dist check reads them back (scripts/dist-guard.ts checkOfflineList). Nothing downloads by them unless a player asks.

/** A file of the build as the list and the cache versions read it: its path, its size and the SHA-256 of its bytes (hex), computed once. */
export type BuiltFile = { path: string; bytes: number; sha256: string };

/** A built file's facts from its bytes. */
export function builtFile(path: string, data: Uint8Array): BuiltFile {
  return { path, bytes: data.byteLength, sha256: createHash("sha256").update(data).digest("hex") };
}

/**
 * The deploy's number from the build's `DREAMSCAPE_RELEASE` (the Pages workflow gives its run number, which rises with
 * every deploy, a redeploy of an older commit included): 0 without one (a local or test build, whose address shares no
 * storage with the published game). A device that keeps a journey never goes back to a lower number, so a value that
 * is no number stops the build instead of counting as 0.
 */
export function releaseNumber(value: string | undefined): number {
  if (value === undefined || value === "") return 0;
  if (!/^\d+$/u.test(value) || !Number.isSafeInteger(Number(value)))
    throw new Error(`DREAMSCAPE_RELEASE（${value}）は0以上の整数にしてください（公開のたびに増える番号。「オフラインで遊ぶ」の端末は、番号が下がった版を使いません）。`);
  return Number(value);
}

/** A journey's list as the build writes it: its served path (named after its text) and its text. */
export type BuiltJourneyList = { list: JourneyList; path: string; text: string };

/** The lists of a build (offlineLists). */
export type BuildLists = {
  /** The engine's list (OFFLINE_LIST_FILE). */
  engine: EngineList;
  /** Each journey's list, by journey, in the catalog's order. */
  journeys: Record<string, BuiltJourneyList>;
};

const PACK_FILE = /^journeys\/([a-z][a-z0-9_]*)\/(pack|english|credits)-[0-9a-f]{16}\.json$/u;
const byPath = (left: { path: string }, right: { path: string }) => (left.path < right.path ? -1 : left.path > right.path ? 1 : 0);

/**
 * The lists of a build (`files`: every file of it; the worker and the lists themselves are left out; src/offline/list.ts).
 * Each file is in exactly one list:
 * - a journey's: its pack's files (`journeys/<journeyId>/…`, its credits among what every device takes of it), and the
 *   served files `owners` (content:build's journey-files.json) gives it; every journey of the `catalog` (its IDs, in
 *   order) with a file in the build gets one, a journey players cannot open yet included (only its pack ships: Debug
 *   opens it), and every `playable` one;
 * - the engine's: the page, every built script and stylesheet (Debug's too: a page of the kept build may ask for any of
 *   them), the root public/ files.
 * The list of the journeys (JOURNEYS_LIST_FILE) is in none: it names the journeys' lists (withOfflineLists). Throws when
 * the build holds a file of a journey players cannot open yet besides its pack, or of no journey of the catalog, or
 * lacks a file of a playable one.
 */
export function offlineLists(input: {
  files: readonly BuiltFile[];
  indexHtml: string;
  owners: JourneyFiles;
  catalog: readonly string[];
  playable: readonly string[];
  release: number;
}): BuildLists {
  const owner = new Map<string, string>();
  for (const [journeyId, paths] of Object.entries(input.owners.journeys)) for (const item of paths) owner.set(item, journeyId);
  for (const journeyId of input.playable)
    if (!Object.hasOwn(input.owners.journeys, journeyId))
      throw new Error(`旅行編ごとの配信ファイルの一覧に ${journeyId} がありません。npm run content:build で生成し直してから、ビルドしてください。`);
  const own: Record<string, { files: OfflineFile[]; shared: OfflineFile[] }> = {};
  const group = (journeyId: string) => (own[journeyId] ??= { files: [], shared: [] });
  for (const journeyId of input.playable) group(journeyId);
  const engineFiles: OfflineFile[] = [];
  const build = createHash("sha256");
  for (const file of [...input.files].sort(byPath)) {
    if (UNLISTED_FILES.includes(file.path) || file.path === JOURNEYS_LIST_FILE) continue;
    const entry: OfflineFile = [file.path, file.bytes, listSha(file.sha256)];
    const pack = PACK_FILE.exec(file.path);
    if (pack) {
      if (!input.catalog.includes(pack[1])) throw new Error(`旅行編の一覧にない旅行編のファイルが本番ビルドにあります: ${file.path}`);
      group(pack[1])[pack[2] === "credits" ? "shared" : "files"].push(entry);
      continue;
    }
    if (file.path.startsWith("journeys/")) throw new Error(`journeys/ に、旅行編のパックではないファイルがあります: ${file.path}`);
    const journeyId = owner.get(file.path);
    if (journeyId === undefined) {
      engineFiles.push(entry);
      build.update(`${file.path}\0${entry[2]}\n`);
    } else if (!input.playable.includes(journeyId)) throw new Error(`公開していない旅行編のファイルが本番ビルドにあります: ${file.path}（${journeyId}）`);
    else group(journeyId).files.push(entry);
  }
  const present = new Set(input.files.map((file) => file.path));
  for (const journeyId of input.playable) {
    const missing = input.owners.journeys[journeyId].filter((item) => !present.has(item));
    if (missing.length) throw new Error(`${journeyId} の配信ファイルが本番ビルドにありません（${missing.length} 件）: ${missing.slice(0, 5).join("、")}`);
  }
  const engine: EngineList = { schemaVersion: 2, build: build.digest("hex").slice(0, 16), release: input.release, entry: entryScript(input.indexHtml), files: engineFiles };
  // What the page and the worker will read: a list they would refuse must not leave the build.
  if (typeof readEngineList(JSON.parse(JSON.stringify(engine))) === "string")
    throw new Error(`${OFFLINE_LIST_FILE} を作れません: index.html かその最初のスクリプト（${engine.entry}）がビルドにないか、扱えない名前のファイルがあります。`);
  const journeys: Record<string, BuiltJourneyList> = {};
  for (const journeyId of input.catalog) {
    if (!Object.hasOwn(own, journeyId)) continue;
    const list: JourneyList = { schemaVersion: 1, ...own[journeyId] };
    const text = `${JSON.stringify(list)}\n`;
    journeys[journeyId] = { list, path: journeyListPath(journeyId, `offline-${listSha(createHash("sha256").update(text).digest("hex"))}.json`), text };
  }
  return { engine, journeys };
}

/**
 * The version of the journeys' pictures and sounds, which the list of the journeys names (`media`; the worker's media
 * cache, src/sw/cache-rules.ts cacheNames): a hash of each media file's path and listed hash in the journeys' lists. It
 * is read from the lists alone, so that a publish of one journey (scripts/site-publish.ts journeyPublish) names the
 * version a whole build of the same files would.
 */
export function journeysMediaVersion(files: readonly OfflineFile[]): string {
  const hash = createHash("sha256");
  const media = new Map(files.filter(([file]) => fileRule(file) === "media").map(([file, , sha]) => [file, sha]));
  for (const file of [...media.keys()].sort()) hash.update(`${file}\0${media.get(file)}\n`);
  return hash.digest("hex").slice(0, 16);
}

/**
 * The list of the journeys (`indexText`, as journeyPacksPlugin wrote it) with what it tells of the build's lists
 * (src/offline/list.ts IndexOffline): the deploy's number, the engine's build and each journey's list; and the version
 * of the journeys' media (`media`, scripts/service-worker-build.ts cacheVersions), which the service worker caches them by.
 */
export function withOfflineLists(indexText: string, lists: BuildLists, media: string): string {
  const index = JSON.parse(indexText) as Record<string, unknown>;
  const offline = Object.fromEntries(Object.entries(lists.journeys).map(([journeyId, { path }]) => [journeyId, path.slice(path.lastIndexOf("/") + 1)]));
  return `${JSON.stringify({ ...index, release: lists.engine.release, engine: lists.engine.build, media, offline })}\n`;
}

/** The SHA-256 of bytes, in hex (src/offline/list.ts ListReader digest, in Node). */
export async function sha256Hex(bytes: Uint8Array): Promise<string> {
  return createHash("sha256").update(bytes).digest("hex");
}

/** A size in decimal megabytes, as phones show it. */
function megabytes(files: readonly OfflineFile[]): string {
  return `${(files.reduce((sum, [, bytes]) => sum + bytes, 0) / 1_000_000).toFixed(1)} MB`;
}

/** The sizes a device takes in, for the dist check's printout: what every journey shares, each journey's own files, and both for a first journey. */
export function describeOfflineSizes(list: OfflineList): string {
  return [
    `端末に入れる大きさ（オフラインで遊ぶ）: 共通 ${megabytes(list.shared)}（${list.shared.length} ファイル）`,
    ...Object.entries(list.journeys).map(([journeyId, files]) =>
      `- ${journeyId}: ${megabytes(files)}（${files.length} ファイル）。最初の旅行編なら共通と合わせて ${megabytes([...list.shared, ...files])}`),
  ].join("\n");
}
