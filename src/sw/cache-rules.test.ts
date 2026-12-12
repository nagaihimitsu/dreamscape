import { describe, expect, it } from "vitest";
import { cacheKey, cacheNames, cacheRule, fileRule, journeysMediaOf, ownPath, staleCache } from "./cache-rules";

// The service worker's rules (2026-11-13): which request it answers how, on GitHub Pages' sub-path.
const scope = "https://example.github.io/dreamscape/";
const get = (path: string, extra: { mode?: string; range?: boolean; method?: string } = {}) =>
  cacheRule({ url: new URL(path, scope).href, method: extra.method ?? "GET", mode: extra.mode, range: extra.range }, scope);

describe("service worker cache rules", () => {
  it("takes the page from the network first, whatever its query", () => {
    expect(get("./", { mode: "navigate" })).toBe("network-first");
    expect(get("./?debug&city=milano", { mode: "navigate" })).toBe("network-first");
    expect(get("./index.html")).toBe("network-first");
    // Every query opens the same page: one copy, kept under the scope.
    expect(cacheKey({ url: `${scope}?debug`, method: "GET", mode: "navigate" }, scope)).toBe(scope);
  });

  it("keeps Vite's content-named files and the served pictures and sounds, cache first", () => {
    expect(get("./assets/index-WvJOQTlj.js")).toBe("code");
    expect(get("./assets/leaflet-library-9SJOxb-Y.js")).toBe("code");
    expect(get("./assets/index-iQZgONSX.css")).toBe("code");
    expect(get("./assets/milano-CIROYwq3.js")).toBe("code");
    // A journey's pack, its credits and its English (編パック計画の段階2b・2c): named after their content.
    expect(get("./journeys/milano/pack-0123456789abcdef.json")).toBe("code");
    expect(get("./journeys/milano/credits-0123456789abcdef.json")).toBe("code");
    expect(get("./journeys/milano/english-0123456789abcdef.json")).toBe("code");
    expect(get("./assets/derived/milano/mi_milano_duomo_photo.card.webp")).toBe("media");
    expect(get("./assets/tourism/india/agra_taj_mahal.webp")).toBe("media");
    expect(get("./assets/voice/golden_triangle/gt_line_001.mp3")).toBe("media");
    expect(get("./assets/se/ui_confirm.mp3")).toBe("media");
    // A served file directly in assets/ without Vite's hash is a picture like the others.
    expect(fileRule("assets/title.webp")).toBe("media");
    expect(cacheKey({ url: `${scope}assets/se/ui_tap.mp3?v=2`, method: "GET" }, scope)).toBe(`${scope}assets/se/ui_tap.mp3`);
  });

  it("asks the network first for the other files of the site (an update shows at once)", () => {
    for (const file of ["manifest.webmanifest", "third-party-licenses.json", "favicon-32.png", "icon-192.png", "sw.js", "journeys/index.json"])
      expect(get(`./${file}`), file).toBe("network-first");
    // A file of a journey's folder that is not a pack named after its content.
    expect(get("./journeys/milano/pack.json")).toBe("network-first");
  });

  it("leaves to the browser what it must not keep: other sites, other paths, writes, ranges and movies", () => {
    expect(cacheRule({ url: "https://fonts.googleapis.com/css2?family=Noto+Sans+JP", method: "GET" }, scope)).toBe("pass");
    expect(cacheRule({ url: "https://tile.openstreetmap.org/16/1/2.png", method: "GET" }, scope)).toBe("pass");
    // Another project on the same GitHub Pages host is outside the scope.
    expect(cacheRule({ url: "https://example.github.io/other/assets/index-WvJOQTlj.js", method: "GET" }, scope)).toBe("pass");
    expect(get("./assets/index-WvJOQTlj.js", { method: "POST" })).toBe("pass");
    expect(get("./assets/voice/golden_triangle/gt_line_001.mp3", { range: true })).toBe("pass");
    expect(get("./assets/movies/gt_opening.mp4")).toBe("pass");
  });

  it("keeps nothing of the other pages and folders of a site the game shares its folder with (placed at its root)", () => {
    const root = "https://example.com/";
    const at = (path: string, mode?: string) => cacheRule({ url: new URL(path, root).href, method: "GET", mode }, root);
    expect(at("/", "navigate")).toBe("network-first");
    expect(at("/?debug", "navigate")).toBe("network-first");
    expect(at("/assets/index-WvJOQTlj.js")).toBe("code");
    expect(at("/manifest.webmanifest")).toBe("network-first");
    // Another page of the site, in a folder or beside index.html, and the files of its folders.
    expect(at("/blog/", "navigate")).toBe("pass");
    expect(at("/about.html", "navigate")).toBe("pass");
    expect(at("/blog/style.css")).toBe("pass");
    expect(at("/images/top.webp")).toBe("pass");
    // Opening one of the game's files itself is no page of the game: never kept as the page.
    expect(get("./manifest.webmanifest", { mode: "navigate" })).toBe("pass");
    expect(ownPath("assets/se/ui_tap.mp3")).toBe(true);
    expect(ownPath("icon-192.png")).toBe(true);
    expect(ownPath("journeys/index.json")).toBe(true);
    expect(ownPath("blog/index.html")).toBe(false);
  });

  it("leaves the page's own requests for the files 「オフラインで遊ぶ」 keeps to the network: never kept twice", () => {
    // The page loads each file it keeps from its address with the hash, and asks for the list the same way (2026-11-17).
    expect(get("./assets/tourism/india/agra_taj_mahal.webp?dreamscape-offline=0123456789abcdef")).toBe("pass");
    expect(get("./assets/index-WvJOQTlj.js?dreamscape-offline=0123456789abcdef")).toBe("pass");
    expect(get("./index.html?dreamscape-offline=0123456789abcdef")).toBe("pass");
    expect(get("./offline-files.json?dreamscape-offline=list")).toBe("pass");
    // The list itself is no kept kind of file: without the parameter, the network first.
    expect(get("./offline-files.json")).toBe("network-first");
    // Any other query changes nothing.
    expect(get("./assets/se/ui_tap.mp3?v=2")).toBe("media");
  });

  it("names its caches by version and removes only its own older ones", () => {
    const names = cacheNames({ code: "c1", media: "m1", journeysMedia: "j1" });
    expect(names).toEqual({ "network-first": "dreamscape-pages", code: "dreamscape-code-c1", media: "dreamscape-media-m1-j1" });
    // Before the worker has read the journeys' media version.
    expect(cacheNames({ code: "c1", media: "m1", journeysMedia: null }).media).toBe("dreamscape-media-m1-none");
    const current = Object.values(names);
    expect(staleCache("dreamscape-code-c0", current)).toBe(true);
    expect(staleCache("dreamscape-code-c1", current)).toBe(false);
    expect(staleCache("dreamscape-media-m0-j1", current)).toBe(true);
    expect(staleCache("dreamscape-media-m1-j0", current)).toBe(true);
    expect(staleCache("dreamscape-media-m1", current)).toBe(true);
    expect(staleCache("dreamscape-pages", current)).toBe(false);
    expect(staleCache("another-app-cache", current)).toBe(false);
    // What 「オフラインで遊ぶ」 keeps is in a cache of its own, which no version's start removes.
    expect(staleCache("dreamscape.offline", current)).toBe(false);
  });

  it("reads the journeys' media version from the list of the journeys (編パック計画の段階2d)", () => {
    expect(journeysMediaOf({ journeys: [], media: "0123456789abcdef" })).toBe("0123456789abcdef");
    for (const value of [{ journeys: [] }, { media: "today" }, { media: 1 }, null, "0123456789abcdef", []]) expect(journeysMediaOf(value), JSON.stringify(value)).toBeNull();
  });
});
