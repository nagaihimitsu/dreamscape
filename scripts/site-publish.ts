import { parseEnv } from "node:util";
import { OFFLINE_LIST_FILE, PAGE_FILE, listSha, type OfflineList } from "../src/offline/list.ts";
import type { BuiltFile } from "./offline-list-build.ts";
import { JOURNEY_INDEX_FILE } from "../src/content/pack-paths.ts";

// Publishing the built game to a rental server (2026-12-04 user decision: the site moves from GitHub Pages to a rental
// server; docs/15_JOURNEY_PACKS.md stage 3). `npm run site:publish` (scripts/site-publish-cli.ts) builds the game and
// uploads only what changed. This module holds its rules, without the network: the settings, the deploy's number and
// which files to upload and remove.
//
// What the server holds is read from its own offline-files.json (every file of the last published build, with its size
// and hash; src/offline/list.ts): nothing is recorded on the publishing computer. That list goes up after every other
// file, so a publish that stops halfway leaves the old list, and the next publish uploads what still differs from it.

/** The settings file beside package.json (not in Git: .gitignore). site-publish.example.env shows its keys. */
export const PUBLISH_SETTINGS_FILE = "site-publish.env";
/** The server's settings file for this folder (MIME types and caching, scripts/site.htaccess), uploaded first on every publish. */
export const SERVER_SETTINGS_FILE = ".htaccess";
/** The first line of the game's server settings file (scripts/site.htaccess): a .htaccess without it is the site's own. */
const SERVER_SETTINGS_MARK = "# Dreamscape:";

/** Whether a .htaccess on the server is the game's (and may be replaced): one the site had before is never overwritten. */
export function ownServerSettings(text: string): boolean {
  return text.replace(/^\uFEFF/u, "").startsWith(SERVER_SETTINGS_MARK);
}

/** The service worker: uploaded last, so that a browser that finds it new finds every file of its build in place. */
export const WORKER_FILE = "sw.js";
/**
 * The files that go up after all others, in this order: the list of the journeys (after the packs it names), the page,
 * the list of the build, the worker.
 */
export const LAST_FILES: readonly string[] = [JOURNEY_INDEX_FILE, PAGE_FILE, OFFLINE_LIST_FILE, WORKER_FILE];
/** Of LAST_FILES, those that go up only when they changed (the lists of the build and the worker always go up). */
const LAST_WHEN_CHANGED: readonly string[] = [JOURNEY_INDEX_FILE, PAGE_FILE];

export type PublishSettings = {
  host: string;
  port: number;
  user: string;
  password: string;
  /** FTPS with explicit TLS (true; the default), implicit TLS ("implicit"), or plain FTP (false: the password travels unencrypted). */
  secure: boolean | "implicit";
  /** The server's folder that holds index.html (e.g. /example.com/public_html/dreamscape). */
  directory: string;
  /** The game's address (https://…/), to check the published site; optional. */
  siteUrl?: string;
  /** Whether SERVER_SETTINGS_FILE goes up (SITE_HTACCESS=off for a server that refuses it). */
  serverSettings: boolean;
};

const REQUIRED = ["SITE_FTP_HOST", "SITE_FTP_USER", "SITE_FTP_PASSWORD", "SITE_FTP_DIR"] as const;

/**
 * The settings from the settings file's text (`fileText`, KEY=VALUE lines; undefined without the file) and the
 * environment (`env`, which wins). Throws a message for the person that names every missing or wrong key.
 */
export function publishSettings(fileText: string | undefined, env: Readonly<Record<string, string | undefined>>): PublishSettings {
  const values: Record<string, string | undefined> = { ...(fileText === undefined ? {} : parseEnv(fileText)) };
  for (const [key, value] of Object.entries(env)) if (key.startsWith("SITE_") && value !== undefined && value !== "") values[key] = value;
  const value = (key: string) => values[key]?.trim() || undefined;
  const problems: string[] = [];
  const missing = REQUIRED.filter((key) => !value(key));
  if (missing.length) problems.push(`${missing.join("・")} がありません。`);
  const portText = value("SITE_FTP_PORT");
  const port = portText === undefined ? 21 : Number(portText);
  if (!Number.isInteger(port) || port < 1 || port > 65535) problems.push(`SITE_FTP_PORT（${portText}）は1から65535の整数にしてください。`);
  const tls = value("SITE_FTP_TLS") ?? "explicit";
  const secure = ({ explicit: true, implicit: "implicit", off: false } as const)[tls as "explicit" | "implicit" | "off"];
  if (secure === undefined) problems.push(`SITE_FTP_TLS（${tls}）は explicit・implicit・off のどれかにしてください。`);
  const directory = value("SITE_FTP_DIR");
  if (directory !== undefined && (!directory.startsWith("/") || directory.split("/").some((part) => part === "..")))
    problems.push(`SITE_FTP_DIR（${directory}）は / から始まるサーバーのフォルダにしてください（.. は使えません）。`);
  const htaccess = value("SITE_HTACCESS") ?? "on";
  if (htaccess !== "on" && htaccess !== "off") problems.push(`SITE_HTACCESS（${htaccess}）は on か off にしてください。`);
  const siteUrl = value("SITE_URL");
  if (siteUrl !== undefined && !/^https:\/\/[^/\s]+(\/\S*)?$/u.test(siteUrl))
    problems.push(`SITE_URL（${siteUrl}）は https:// から始まるアドレスにしてください（サービスワーカーと「オフラインで遊ぶ」は HTTPS でだけ動きます）。`);
  if (problems.length)
    throw new Error(`公開の設定が足りません（${PUBLISH_SETTINGS_FILE} か環境変数。site-publish.example.env が見本です）:\n${problems.map((line) => `  - ${line}`).join("\n")}`);
  return {
    host: value("SITE_FTP_HOST")!,
    port,
    user: value("SITE_FTP_USER")!,
    password: value("SITE_FTP_PASSWORD")!,
    secure: secure!,
    directory: directory!.replace(/\/+$/u, "") || "/",
    serverSettings: htaccess !== "off",
    ...(siteUrl === undefined ? {} : { siteUrl: siteUrl.endsWith("/") ? siteUrl : `${siteUrl}/` }),
  };
}

/**
 * The deploy's number (DREAMSCAPE_RELEASE) for a publish at `now`: the time in UTC as YYYYMMDDHHmm (e.g. 202612151230),
 * so that it rises with every publish from any computer, and always above the number the server already has
 * (`previous`; two publishes in one minute, or a computer whose clock is behind). A device that keeps a journey for
 * 「オフラインで遊ぶ」 never takes a lower number (scripts/offline-list-build.ts).
 */
export function publishRelease(now: Date, previous: number): number {
  const two = (value: number) => String(value).padStart(2, "0");
  const stamp = Number(`${now.getUTCFullYear()}${two(now.getUTCMonth() + 1)}${two(now.getUTCDate())}${two(now.getUTCHours())}${two(now.getUTCMinutes())}`);
  return Math.max(stamp, previous + 1);
}

export type PublishPlan = {
  /** New and changed files (paths under index.html's folder), uploaded first, sorted by folder. */
  upload: BuiltFile[];
  /** LAST_FILES of the build, uploaded after `upload` in that order (the page only when it changed). */
  last: BuiltFile[];
  /** Files of the server's build that the new build no longer has, removed after everything is up. */
  remove: string[];
  /** Files the server already has with the same bytes. */
  unchanged: number;
};

/** Every file of an OfflineList by path, with its hash (listSha). */
function listedFiles(list: OfflineList): Map<string, string> {
  return new Map([...list.shared, ...Object.values(list.journeys).flat()].map(([path, , sha]) => [path, sha]));
}

/**
 * What a publish does: `built` is every file of the new build (dist/), `server` the list of the build on the server
 * (undefined when it has none: everything goes up). With `all`, every file goes up whatever the server has. A file the
 * server list does not name (the worker, the list itself) always goes up; files on the server that its list does not
 * name (other pages of the site) are never touched.
 */
export function publishPlan(built: readonly BuiltFile[], server: OfflineList | undefined, all = false): PublishPlan {
  const known = server === undefined ? new Map<string, string>() : listedFiles(server);
  const same = (file: BuiltFile) => !all && known.get(file.path) === listSha(file.sha256);
  const byPath = new Map(built.map((file) => [file.path, file]));
  const upload = built.filter((file) => !LAST_FILES.includes(file.path) && !same(file))
    .sort((left, right) => (folderKey(left.path) < folderKey(right.path) ? -1 : folderKey(left.path) > folderKey(right.path) ? 1 : 0));
  const last = LAST_FILES.map((path) => byPath.get(path))
    .filter((file): file is BuiltFile => file !== undefined && !(LAST_WHEN_CHANGED.includes(file.path) && same(file)));
  const remove = [...known.keys()].filter((path) => !byPath.has(path)).sort();
  return { upload, last, remove, unchanged: built.length - upload.length - last.length };
}

/** Sorts a path by its folder first, so that one folder's files go up together (one change of folder on the server). */
function folderKey(path: string): string {
  const slash = path.lastIndexOf("/");
  return slash < 0 ? `\0${path}` : `${path.slice(0, slash)}\0${path.slice(slash + 1)}`;
}

/** A size in decimal megabytes. */
export function megabytes(bytes: number): string {
  return `${(bytes / 1_000_000).toFixed(1)} MB`;
}

/** The plan in a few lines for the person: how many files and how much goes up, how many are removed and kept. */
export function describePlan(plan: PublishPlan): string {
  const sent = [...plan.upload, ...plan.last];
  return [
    `上げるファイル: ${sent.length}（${megabytes(sent.reduce((sum, file) => sum + file.bytes, 0))}）`,
    `消すファイル: ${plan.remove.length}`,
    `そのままのファイル: ${plan.unchanged}`,
  ].join("\n");
}

/**
 * The Content-Type a file kind must be served with for the game to work everywhere (the published site's check):
 * module scripts need a JavaScript type, the worker too, pictures and sounds their own.
 */
export const EXPECTED_TYPES: Readonly<Record<string, RegExp>> = {
  ".html": /^text\/html\b/u,
  ".js": /^(text|application)\/javascript\b/u,
  ".css": /^text\/css\b/u,
  ".json": /^application\/json\b/u,
  ".webmanifest": /^application\/(manifest\+json|json)\b/u,
  ".webp": /^image\/webp\b/u,
  ".png": /^image\/png\b/u,
  ".svg": /^image\/svg\+xml\b/u,
  ".mp3": /^audio\/mpeg\b/u,
  ".mp4": /^video\/mp4\b/u,
  ".otf": /^(font\/(otf|sfnt)|application\/(x-font-otf|vnd\.ms-opentype|font-sfnt|octet-stream))\b/u,
};

/** One file of each kind in EXPECTED_TYPES that the build has (the first by path), for the published site's check. */
export function typeSamples(paths: readonly string[]): string[] {
  const samples = new Map<string, string>();
  for (const path of [...paths].sort()) {
    const kind = Object.keys(EXPECTED_TYPES).find((extension) => path.endsWith(extension));
    if (kind && !samples.has(kind)) samples.set(kind, path);
  }
  return [...samples.values()];
}
