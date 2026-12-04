/**
 * How the service worker (service-worker.ts) answers a request for the game's own files, so that later visits read
 * them from the browser instead of the network (2026-11-13). Pure: the unit test checks it, and the build
 * (scripts/service-worker-build.ts) sorts the built files with the same rule to version the caches.
 *
 * What 「オフラインで遊ぶ」 keeps on a device is answered before these rules (offline-rules.ts); a device that keeps
 * nothing is answered by these rules alone.
 */
// With its extension: vite.config.ts loads this module through scripts/service-worker-build.ts (Vite's native config loader asks for it).
import { DOWNLOAD_PARAM } from "../offline/state.ts";
import { PACK_PATH } from "../content/pack-paths.ts";

export type CacheRule =
  /**
   * Left to the browser as if there were no worker: another site, another page or folder of this one, not a GET, a range (video, streamed audio), a movie,
   * and the page's own requests for the files 「オフラインで遊ぶ」 keeps (DOWNLOAD_PARAM: always the network, never kept here).
   */
  | "pass"
  /** The page (index.html, any query), the manifest, the licence list, the icons, the list of the journeys: the network first, so a new version shows; the last copy when offline. */
  | "network-first"
  /**
   * A built file named after its content (`assets/<name>-<hash>.<ext>`, Vite's output; a journey's pack,
   * `journeys/<journeyId>/pack-<hash>.json`): it never changes, so the cache first.
   */
  | "code"
  /** A served picture, sound or font (`assets/…`): the cache first, until a build changes any of them (the media cache's version). */
  | "media";

/** Vite's output: `assets/<name>-<hash>.<ext>` directly in assets/ (the served files of public/ are in its subfolders). */
const BUILT_FILE = /^assets\/[^/]+-[\w-]{8,}\.[a-z0-9]+$/u;
const MEDIA_FILE = /^assets\/.+\.(?:webp|png|jpe?g|gif|svg|avif|mp3|m4a|ogg|wav|woff2?)$/iu;
const MOVIE_FILE = /\.(?:mp4|webm|mov)$/iu;

/** The rule of a file of the site, by its path under the worker's scope (`assets/x.webp`, `index.html`, `""` for the page). */
export function fileRule(path: string): CacheRule {
  if (path === "" || path === "index.html") return "network-first";
  if (MOVIE_FILE.test(path)) return "pass";
  if (BUILT_FILE.test(path) || PACK_PATH.test(path)) return "code";
  if (MEDIA_FILE.test(path)) return "media";
  return "network-first";
}

/**
 * Whether a path under the scope is one of the game's own: a file beside index.html (the page, the manifest, the
 * icons, the lists), one under assets/ or one under journeys/ (the journeys' list and packs, src/content/pack-paths.ts).
 * The game may share its folder with the other pages of a site (placed at the site's root, 2026-11-29): their pages
 * and their files in other folders are none of the worker's.
 */
export function ownPath(path: string): boolean {
  return !path.includes("/") || path.startsWith("assets/") || path.startsWith("journeys/");
}

/** What the worker needs to know of a request. */
export type RequestFacts = { url: string; method: string; mode?: string; range?: boolean };

/**
 * The rule of a request under `scope` (the worker's scope: the folder of index.html, e.g. `https://host/dreamscape/`).
 * Saves never come here: the game keeps them in localStorage.
 */
export function cacheRule(request: RequestFacts, scope: string): CacheRule {
  if (request.method !== "GET" || request.range) return "pass";
  const url = new URL(request.url);
  const base = new URL(scope);
  if (url.origin !== base.origin || !url.pathname.startsWith(base.pathname) || url.searchParams.has(DOWNLOAD_PARAM)) return "pass";
  const path = decodeURIComponent(url.pathname.slice(base.pathname.length));
  // Only the page is kept as a page (under the scope): a navigation to any other address is left to the browser.
  if (request.mode === "navigate") return path === "" || path === "index.html" ? "network-first" : "pass";
  return ownPath(path) ? fileRule(path) : "pass";
}

/**
 * The cache key of a request kept by its rule: a page is kept once under the scope (every query opens the same
 * index.html), any other file under its own address without its query.
 */
export function cacheKey(request: RequestFacts, scope: string): string {
  if (request.mode === "navigate") return new URL(scope).href;
  const url = new URL(request.url);
  url.search = "";
  url.hash = "";
  return url.href;
}

/**
 * The caches of a version of the game's files: the pages', the built files' and the media's. Each version is a hash:
 * the code's and the engine's media (`code`, `media`) are the worker's own (the build writes them into sw.js); the
 * journeys' media (`journeysMedia`) is the list of the journeys' (journeysMediaOf), which a journey published alone
 * changes without a new worker (編パック計画の段階2d): null until the worker has read it.
 */
export function cacheNames(versions: { code: string; media: string; journeysMedia: string | null }): Record<Exclude<CacheRule, "pass">, string> {
  return {
    "network-first": "dreamscape-pages",
    code: `dreamscape-code-${versions.code}`,
    media: `dreamscape-media-${versions.media}-${versions.journeysMedia ?? "none"}`,
  };
}

const VERSION = /^[0-9a-f]{16}$/u;

/** The version of the journeys' media a list of the journeys (parsed JSON) names (its `media`), or null. */
export function journeysMediaOf(value: unknown): string | null {
  const media = typeof value === "object" && value !== null ? (value as { media?: unknown }).media : undefined;
  return typeof media === "string" && VERSION.test(media) ? media : null;
}

/** Whether a cache is the worker's own but not one of `current` (an older version's, removed when a new worker starts). */
export function staleCache(name: string, current: readonly string[]): boolean {
  return name.startsWith("dreamscape-") && !current.includes(name);
}
