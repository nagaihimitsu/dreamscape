import { readFileSync } from "node:fs";
import { describe, expect, it } from "vitest";
import { builtFile, journeysMediaVersion } from "./offline-list-build";
import { journeyPublishPlan, ownServerSettings, publishPlan, publishRelease, publishSettings, typeSamples } from "./site-publish";
import { listSha, type SiteLists } from "../src/offline/list";

const SETTINGS = [
  "SITE_FTP_HOST=sv1.example.ne.jp",
  "SITE_FTP_USER=me",
  "SITE_FTP_PASSWORD=secret",
  "SITE_FTP_DIR=/example.com/public_html/dreamscape/",
].join("\n");

describe("the publish settings (site-publish.env and the environment)", () => {
  it("reads the file, with FTPS and the server settings file by default", () => {
    expect(publishSettings(SETTINGS, {})).toMatchObject({
      host: "sv1.example.ne.jp", port: 21, user: "me", secure: true, directory: "/example.com/public_html/dreamscape", serverSettings: true,
    });
  });

  it("lets the environment win over the file", () => {
    expect(publishSettings(SETTINGS, { SITE_FTP_HOST: "other.example.ne.jp", SITE_FTP_TLS: "implicit", SITE_FTP_PORT: "990", HOME: "/x" }))
      .toMatchObject({ host: "other.example.ne.jp", secure: "implicit", port: 990 });
  });

  it("reads plain FTP, the site address and a server without .htaccess", () => {
    expect(publishSettings(SETTINGS, { SITE_FTP_TLS: "off", SITE_URL: "https://example.com/dreamscape", SITE_HTACCESS: "off" }))
      .toMatchObject({ secure: false, siteUrl: "https://example.com/dreamscape/", serverSettings: false });
  });

  it("names every missing or wrong key at once", () => {
    const run = () => publishSettings("SITE_FTP_HOST=h\nSITE_FTP_DIR=public_html\nSITE_FTP_PORT=0\nSITE_FTP_TLS=yes\nSITE_URL=http://example.com/", {});
    expect(run).toThrow("SITE_FTP_USER・SITE_FTP_PASSWORD がありません");
    expect(run).toThrow("SITE_FTP_PORT（0）");
    expect(run).toThrow("SITE_FTP_TLS（yes）");
    expect(run).toThrow("SITE_FTP_DIR（public_html）");
    expect(run).toThrow("SITE_URL（http://example.com/）");
    expect(() => publishSettings(undefined, {})).toThrow("SITE_FTP_HOST・SITE_FTP_USER・SITE_FTP_PASSWORD・SITE_FTP_DIR がありません");
    expect(() => publishSettings(SETTINGS, { SITE_FTP_DIR: "/a/../b" })).toThrow("SITE_FTP_DIR（/a/../b）");
  });
});

describe("the deploy's number (DREAMSCAPE_RELEASE)", () => {
  it("is the time in UTC as YYYYMMDDHHmm, above the server's number", () => {
    const now = new Date("2026-12-15T03:30:59Z");
    expect(publishRelease(now, 0)).toBe(202612150330);
    // GitHub Pages numbered its deploys by run (a few hundred): the time is above them.
    expect(publishRelease(now, 572)).toBe(202612150330);
    // A second publish in the same minute, or a computer whose clock is behind the last publisher's.
    expect(publishRelease(now, 202612150330)).toBe(202612150331);
    expect(publishRelease(now, 202612160000)).toBe(202612160001);
  });
});

const file = (path: string, text: string) => builtFile(path, new TextEncoder().encode(text));
const listed = (path: string, text: string): [string, number, string] => {
  const built = file(path, text);
  return [built.path, built.bytes, listSha(built.sha256)];
};
/** The server's lists, as readSiteLists reads them: every file they name (the journeys' lists included). */
const server = (shared: [string, number, string][], journeys: Record<string, [string, number, string][]> = {}): SiteLists => ({
  list: { schemaVersion: 1, build: "0123456789abcdef", release: 1, entry: "assets/index.js", shared, journeys },
  engine: "0123456789abcdef",
  files: [...shared, ...Object.values(journeys).flat()],
});

describe("what a publish uploads and removes", () => {
  const built = [
    file("sw.js", "worker 2"),
    file("offline-files.json", "list 2"),
    file("index.html", "page"),
    file("journeys/index.json", "journeys 2"),
    file("journeys/milano/pack-2222222222222222.json", "pack 2"),
    file("journeys/milano/offline-2222222222222222.json", "milano's list 2"),
    file("assets/index-new.js", "code 2"),
    file("assets/journeys/milano/a.webp", "picture"),
    file("assets/journeys/milano/b.webp", "picture b 2"),
    file("favicon.svg", "icon"),
  ];

  it("uploads everything to a server without a build, the list of the journeys, the page, the list and the worker last", () => {
    const plan = publishPlan(built, undefined);
    expect(plan.upload.map((item) => item.path)).toEqual(["favicon.svg", "assets/index-new.js", "assets/journeys/milano/a.webp", "assets/journeys/milano/b.webp",
      "journeys/milano/offline-2222222222222222.json", "journeys/milano/pack-2222222222222222.json"]);
    expect(plan.last.map((item) => item.path)).toEqual(["journeys/index.json", "index.html", "offline-files.json", "sw.js"]);
    expect(plan).toMatchObject({ remove: [], unchanged: 0 });
  });

  it("uploads only new and changed files, and removes those the new build no longer has", () => {
    const plan = publishPlan(built, server(
      [listed("index.html", "page"), listed("journeys/index.json", "journeys 1"), listed("journeys/milano/pack-1111111111111111.json", "pack 1"),
        listed("journeys/milano/offline-1111111111111111.json", "milano's list 1"), listed("assets/index-old.js", "code 1"), listed("favicon.svg", "icon")],
      { milano: [listed("assets/journeys/milano/a.webp", "picture"), listed("assets/journeys/milano/b.webp", "picture b 1")] },
    ));
    expect(plan.upload.map((item) => item.path)).toEqual(["assets/index-new.js", "assets/journeys/milano/b.webp", "journeys/milano/offline-2222222222222222.json",
      "journeys/milano/pack-2222222222222222.json"]);
    // The page has not changed; the list of the journeys has (after its new pack and list); the engine's list and the worker (in no list) always go up.
    expect(plan.last.map((item) => item.path)).toEqual(["journeys/index.json", "offline-files.json", "sw.js"]);
    // The journeys' lists of the server's build are among its files: the old one goes with its pack.
    expect(plan.remove).toEqual(["assets/index-old.js", "journeys/milano/offline-1111111111111111.json", "journeys/milano/pack-1111111111111111.json"]);
    expect(plan.unchanged).toBe(3);
  });

  it("uploads every file with --all, and never removes a file the server's lists do not name", () => {
    const plan = publishPlan(built, server([listed("index.html", "page"), listed("favicon.svg", "icon")]), true);
    expect(plan.upload.length + plan.last.length).toBe(built.length);
    expect(plan.remove).toEqual([]);
  });
});

describe("what a publish of one journey uploads and removes (--journey)", () => {
  type Listed = [string, number, string];
  type Part = { path: string; files: Listed[]; shared?: Listed[] };
  /** A build's lists as readSiteLists reads them, with their parts: the engine's files and each journey's list. */
  const site = (engine: string, engineFiles: Listed[], journeys: Record<string, Part>): SiteLists => ({
    list: { schemaVersion: 1, build: engine, release: 1, entry: "index.js", shared: engineFiles, journeys: {} },
    engine,
    files: [...engineFiles, ...Object.values(journeys).flatMap((part) => [listed(part.path, part.path), ...part.files, ...(part.shared ?? [])])],
    parts: { engine: engineFiles, journeys: Object.fromEntries(Object.entries(journeys).map(([id, part]) =>
      [id, { path: part.path, list: { schemaVersion: 1 as const, files: part.files, shared: part.shared ?? [] } }])) },
  });
  const ENGINE = "e000000000000000";
  const engineFiles = [listed("index.html", "page"), listed("index.js", "code")];
  const egypt = { path: "journeys/egypt/offline-3333333333333333.json", files: [listed("journeys/egypt/pack-3333333333333333.json", "egypt"), listed("assets/derived/egypt/c.webp", "c")] };
  const luang = { path: "journeys/luang/offline-5555555555555555.json", files: [listed("journeys/luang/pack-5555555555555555.json", "luang")] };
  const server = site(ENGINE, engineFiles, {
    milano: { path: "journeys/milano/offline-1111111111111111.json", files: [listed("journeys/milano/pack-1111111111111111.json", "pack 1"),
      listed("assets/derived/milano/a.webp", "a"), listed("assets/derived/milano/b.webp", "b 1")], shared: [listed("journeys/milano/credits-1111111111111111.json", "credits")] },
    egypt, luang,
  });
  const serverIndex = {
    schemaVersion: 1,
    journeys: [{ id: "milano", status: "available", nameJa: "ミラノ編" }, { id: "egypt", status: "available", nameJa: "エジプト編" }, { id: "luang", status: "available", nameJa: "ルアンパバーン編" }],
    packs: { milano: "pack-1111111111111111.json", egypt: "pack-3333333333333333.json", luang: "pack-5555555555555555.json" },
    formats: { milano: 1, egypt: 1, luang: 1 }, credits: { milano: "credits-1111111111111111.json" }, titleMusic: { egypt: { id: "egypt_title", volume: 1 } },
    englishText: { e: "Egypt" }, release: 202612100000, engine: ENGINE, media: "0000000000000000",
    offline: { milano: "offline-1111111111111111.json", egypt: "offline-3333333333333333.json", luang: "offline-5555555555555555.json" },
  };
  // The build: Milano's new pack and a changed and a new picture; Egypt changed too (not published); Kyoto is new (not published).
  const built = [file("index.html", "page"), file("index.js", "code"), file("journeys/milano/offline-2222222222222222.json", "milano's list 2"),
    file("journeys/milano/pack-2222222222222222.json", "pack 2"), file("assets/derived/milano/a.webp", "a"), file("assets/derived/milano/b.webp", "b 2"),
    file("assets/derived/milano/d.webp", "d"), file("journeys/milano/credits-1111111111111111.json", "credits"),
    file("journeys/egypt/pack-4444444444444444.json", "egypt 2"), file("journeys/kyoto/pack-6666666666666666.json", "kyoto")];
  /** A file of the build as its list names it. */
  const own = (path: string): Listed => {
    const item = built.find((entry) => entry.path === path)!;
    return [item.path, item.bytes, listSha(item.sha256)];
  };
  const milano = { path: "journeys/milano/offline-2222222222222222.json", files: ["journeys/milano/pack-2222222222222222.json", "assets/derived/milano/a.webp",
    "assets/derived/milano/b.webp", "assets/derived/milano/d.webp"].map(own), shared: [own("journeys/milano/credits-1111111111111111.json")] };
  const local = site(ENGINE, engineFiles, { milano, egypt: { path: "journeys/egypt/offline-4444444444444444.json", files: [own("journeys/egypt/pack-4444444444444444.json")] },
    kyoto: { path: "journeys/kyoto/offline-6666666666666666.json", files: [own("journeys/kyoto/pack-6666666666666666.json")] } });
  const localIndex = {
    schemaVersion: 1,
    journeys: [{ id: "kyoto", status: "available", nameJa: "京都編" }, { id: "milano", status: "available", nameJa: "ミラノ編（新）" }, { id: "egypt", status: "available", nameJa: "エジプト編（新）" }],
    packs: { kyoto: "pack-6666666666666666.json", milano: "pack-2222222222222222.json", egypt: "pack-4444444444444444.json" },
    formats: { kyoto: 1, milano: 1, egypt: 1 }, credits: { milano: "credits-1111111111111111.json" }, titleMusic: { milano: { id: "milano_title", volume: 0.5 } },
    englishText: { m: "Milan" }, release: 0, engine: ENGINE, media: "1111111111111111",
    offline: { kyoto: "offline-6666666666666666.json", milano: "offline-2222222222222222.json", egypt: "offline-4444444444444444.json" },
  };
  const plan = (changes: { local?: SiteLists; server?: SiteLists; serverIndex?: Record<string, unknown>; all?: boolean } = {}) => journeyPublishPlan({
    journeyId: "milano", built, local: changes.local ?? local, localIndex, server: changes.server ?? server, serverIndex: changes.serverIndex ?? serverIndex,
    release: 202612150330, all: changes.all,
  });

  it("uploads the journey's new and changed files, then names them in the server's list of the journeys, and removes its old files", () => {
    const result = plan();
    expect(result.upload.map((item) => item.path)).toEqual(["assets/derived/milano/b.webp", "assets/derived/milano/d.webp",
      "journeys/milano/offline-2222222222222222.json", "journeys/milano/pack-2222222222222222.json"]);
    expect(result.unchanged).toBe(2);
    expect(result.remove).toEqual(["journeys/milano/offline-1111111111111111.json", "journeys/milano/pack-1111111111111111.json"]);
    const index = JSON.parse(result.index) as typeof serverIndex;
    // This journey's entry from the build, the others' as the server has them; a journey only the build has (kyoto) is not published.
    expect(index.journeys).toEqual([localIndex.journeys[1], serverIndex.journeys[1], serverIndex.journeys[2]]);
    expect(index.packs).toEqual({ milano: "pack-2222222222222222.json", egypt: "pack-3333333333333333.json", luang: "pack-5555555555555555.json" });
    expect(index.offline).toEqual({ milano: "offline-2222222222222222.json", egypt: "offline-3333333333333333.json", luang: "offline-5555555555555555.json" });
    expect(index.titleMusic).toEqual({ milano: { id: "milano_title", volume: 0.5 }, egypt: { id: "egypt_title", volume: 1 } });
    expect(index.englishText).toEqual({ e: "Egypt", m: "Milan" });
    // The server's game, a new deploy's number, and the media version a whole build of the same journeys' files would name.
    expect(index).toMatchObject({ release: 202612150330, engine: ENGINE, media: journeysMediaVersion([...milano.files, ...milano.shared, ...egypt.files, ...luang.files]) });
  });

  it("uploads every file of the journey with --all", () => {
    expect(plan({ all: true }).upload).toHaveLength(6);
  });

  it("goes up only beside the game the pack was made with, from a whole publish of the split lists", () => {
    expect(() => plan({ local: { ...local, engine: "e111111111111111" } })).toThrow("ゲームの本体");
    expect(() => plan({ serverIndex: { ...serverIndex, engine: "e111111111111111" } })).toThrow("途中で止まっています");
    expect(() => plan({ server: { ...server, parts: undefined } })).toThrow("前の形");
  });
});

describe("the files the published site's check asks for", () => {
  it("takes one file of each kind, the first by path", () => {
    expect(typeSamples(["b.webp", "a.webp", "index.html", "assets/x.js", "assets/y.js", "notes.txt", "sw.js"]))
      .toEqual(["a.webp", "assets/x.js", "index.html"]);
  });
});

describe("the server settings file (.htaccess)", () => {
  it("replaces only the game's own: a site's .htaccess from before stays", () => {
    expect(ownServerSettings(readFileSync("scripts/site.htaccess", "utf8"))).toBe(true);
    expect(ownServerSettings("\uFEFF# Dreamscape: older version")).toBe(true);
    expect(ownServerSettings("RewriteEngine On\nRewriteCond %{HTTPS} off\n")).toBe(false);
  });
});
