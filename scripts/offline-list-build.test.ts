import { createHash } from "node:crypto";
import { readFileSync } from "node:fs";
import path from "node:path";
import { describe, expect, it } from "vitest";
import type { JourneyFiles } from "./journey-files";
import { builtFile, describeOfflineSizes, offlineLists, releaseNumber, sha256Hex, withOfflineLists, type BuildLists, type BuiltFile } from "./offline-list-build";
import { SERVICE_WORKER_FILE } from "./service-worker-build";
import { JOURNEYS_LIST_FILE, OFFLINE_LIST_FILE, readEngineList, readJourneyList, readSiteLists, UNLISTED_FILES, type OfflineList } from "../src/offline/list";

// The build's lists for 「オフラインで遊ぶ」 (user request 2026-11-17; 編パック計画の段階2d), over a small fictional build:
// every file of it in exactly one list, the engine's or a journey's.
const file = (path: string, text: string): BuiltFile => builtFile(path, Buffer.from(text));
const indexHtml = '<script type="module" crossorigin src="./assets/index-WvJOQTlj.js"></script><link rel="stylesheet" href="./assets/index-iQZgONSX.css">';
const journeysText = `${JSON.stringify({ journeys: [{ id: "trip", status: "available" }, { id: "trip_b", status: "preparing" }, { id: "trip_two", status: "available" }] })}\n`;
const dist: BuiltFile[] = [
  file("index.html", indexHtml),
  file("manifest.webmanifest", "{}"),
  file("third-party-licenses.json", "[]"),
  file("favicon-32.png", "icon"),
  file("assets/index-WvJOQTlj.js", "console.log(1)"),
  file("assets/index-iQZgONSX.css", "body{}"),
  // Debug's chunk: a page of the kept build may ask for any built script.
  file("assets/DebugMode-x1y2z3a4.js", "debug"),
  file("assets/Fasol-Regular-f1f2f3f4.otf", "font"),
  file("assets/se/ui_tap.mp3", "tap"),
  file("assets/movies/opening.mp4", "movie of the root"),
  file("assets/tourism/trip/tower.webp", "tower"),
  file("assets/derived/trip/tower.card.webp", "tower, small"),
  file("assets/voice/trip_two/line_001.mp3", "voice"),
  file("assets/movies/trip_two_opening.mp4", "movie"),
  // The journeys' packs: a preparing journey's ships too (Debug opens it).
  file(JOURNEYS_LIST_FILE, journeysText),
  file("journeys/trip/pack-0123456789abcdef.json", "part of trip"),
  file("journeys/trip/english-0123456789abcdef.json", "English of trip"),
  file("journeys/trip/credits-0123456789abcdef.json", "credits of trip"),
  file("journeys/trip_two/pack-0123456789abcdef.json", "part of trip_two"),
  file("journeys/trip_b/pack-0123456789abcdef.json", "part of trip_b"),
  file("journeys/trip_b/credits-0123456789abcdef.json", "credits of trip_b"),
];
const owners: JourneyFiles = { schemaVersion: 1, journeys: {
  trip: ["assets/derived/trip/tower.card.webp", "assets/tourism/trip/tower.webp"],
  trip_two: ["assets/movies/trip_two_opening.mp4", "assets/voice/trip_two/line_001.mp3"],
  trip_b: ["assets/tourism/b/harbour.webp"],
} };
const catalog = ["trip", "trip_b", "trip_two"];
const playable = ["trip", "trip_two"];
const lists = (change: Partial<Parameters<typeof offlineLists>[0]> = {}) => offlineLists({ files: dist, indexHtml, owners, catalog, playable, release: 7, ...change });
const sha16 = (text: string) => createHash("sha256").update(text).digest("hex").slice(0, 16);
/** The version of the journeys' media the build gives the list of the journeys (scripts/service-worker-build.ts). */
const MEDIA = "0123456789abcdef";

/** The files of a build as the service worker's plugin writes them: the journeys' lists, the list of the journeys with them, the engine's list. */
function written(built: BuildLists, files: readonly BuiltFile[] = dist): Map<string, string> {
  const texts = new Map(files.map((item) => [item.path, item.path === JOURNEYS_LIST_FILE ? journeysText : ""]));
  for (const { path: listPath, text } of Object.values(built.journeys)) texts.set(listPath, text);
  texts.set(JOURNEYS_LIST_FILE, withOfflineLists(journeysText, built, MEDIA));
  texts.set(OFFLINE_LIST_FILE, `${JSON.stringify(built.engine)}\n`);
  return texts;
}

/** The whole list a page joins of the written lists. */
async function joined(built: BuildLists): Promise<OfflineList> {
  const texts = written(built);
  const read = await readSiteLists({ read: async (item) => (texts.has(item) ? new Uint8Array(Buffer.from(texts.get(item)!)) : undefined), digest: sha256Hex });
  if (read.kind !== "lists") throw new Error(JSON.stringify(read));
  return read.lists.list;
}

describe("the offline lists of a build", () => {
  it("puts each journey's own files and its pack in its list, its credits among what every device takes, and everything else in the engine's, sorted by path", () => {
    const built = lists();
    const own = (journeyId: string) => built.journeys[journeyId].list;
    expect(own("trip")).toEqual({
      schemaVersion: 1,
      files: [["assets/derived/trip/tower.card.webp", 12, sha16("tower, small")], ["assets/tourism/trip/tower.webp", 5, sha16("tower")],
        ["journeys/trip/english-0123456789abcdef.json", 15, sha16("English of trip")], ["journeys/trip/pack-0123456789abcdef.json", 12, sha16("part of trip")]],
      shared: [["journeys/trip/credits-0123456789abcdef.json", 15, sha16("credits of trip")]],
    });
    expect(own("trip_two").files.map(([item]) => item)).toEqual(["assets/movies/trip_two_opening.mp4", "assets/voice/trip_two/line_001.mp3", "journeys/trip_two/pack-0123456789abcdef.json"]);
    // A journey players cannot open yet has its pack's list (Debug opens it), in the catalog's order.
    expect(own("trip_b")).toEqual({ schemaVersion: 1, files: [["journeys/trip_b/pack-0123456789abcdef.json", 14, sha16("part of trip_b")]],
      shared: [["journeys/trip_b/credits-0123456789abcdef.json", 17, sha16("credits of trip_b")]] });
    expect(Object.keys(built.journeys)).toEqual(["trip", "trip_b", "trip_two"]);
    // Each list is named after its text, beside the journey's pack, and reads back.
    for (const [journeyId, { list, path: listPath, text }] of Object.entries(built.journeys)) {
      expect(listPath).toBe(`journeys/${journeyId}/offline-${sha16(text)}.json`);
      expect(readJourneyList(JSON.parse(text))).toEqual(list);
    }
    expect(built.engine.files.map(([item]) => item)).toEqual([
      "assets/DebugMode-x1y2z3a4.js", "assets/Fasol-Regular-f1f2f3f4.otf", "assets/index-WvJOQTlj.js", "assets/index-iQZgONSX.css",
      "assets/movies/opening.mp4", "assets/se/ui_tap.mp3", "favicon-32.png", "index.html", "manifest.webmanifest", "third-party-licenses.json",
    ]);
    expect(built.engine.files.find(([item]) => item === "index.html")).toEqual(["index.html", Buffer.byteLength(indexHtml), sha16(indexHtml)]);
    expect({ schemaVersion: built.engine.schemaVersion, release: built.engine.release, entry: built.engine.entry }).toEqual({ schemaVersion: 2, release: 7, entry: "assets/index-WvJOQTlj.js" });
    expect(readEngineList(JSON.parse(JSON.stringify(built.engine)))).toEqual(built.engine);
    // Every file of the build is in exactly one list but the list of the journeys, which names the journeys' lists.
    const all = [...built.engine.files, ...Object.values(built.journeys).flatMap(({ list }) => [...list.files, ...list.shared])].map(([item]) => item);
    expect(all.sort()).toEqual(dist.map((item) => item.path).filter((item) => item !== JOURNEYS_LIST_FILE).sort());
  });

  it("writes into the list of the journeys the deploy's number, the engine's build, the journeys' media version and each journey's list", () => {
    const built = lists();
    const index = JSON.parse(withOfflineLists(journeysText, built, MEDIA)) as Record<string, unknown>;
    expect(index.journeys).toEqual(JSON.parse(journeysText).journeys);
    expect({ release: index.release, engine: index.engine, media: index.media }).toEqual({ release: 7, engine: built.engine.build, media: MEDIA });
    expect(index.offline).toEqual(Object.fromEntries(Object.entries(built.journeys).map(([journeyId, { path: listPath }]) => [journeyId, listPath.split("/").pop()])));
  });

  it("joins into the whole list a page keeps: the playable journeys' files, their credits and the list of the journeys with the engine's", async () => {
    const built = lists();
    const list = await joined(built);
    expect(Object.keys(list.journeys)).toEqual(["trip", "trip_two"]);
    expect(list.journeys.trip).toEqual(built.journeys.trip.list.files);
    const index = withOfflineLists(journeysText, built, MEDIA);
    expect(list.shared.map(([item]) => item)).toEqual([...built.engine.files.map(([item]) => item), "journeys/index.json", "journeys/trip/credits-0123456789abcdef.json"].sort());
    expect(list.shared.find(([item]) => item === JOURNEYS_LIST_FILE)).toEqual([JOURNEYS_LIST_FILE, Buffer.byteLength(index), sha16(index)]);
    expect(list.build).toBe(`${built.engine.build.slice(0, 8)}${sha16(index).slice(0, 8)}`);
    expect({ release: list.release, entry: list.entry }).toEqual({ release: 7, entry: built.engine.entry });
  });

  it("leaves out the service worker and the lists", () => {
    expect(UNLISTED_FILES).toContain(SERVICE_WORKER_FILE);
    const withThem = lists({ files: [...dist, file(SERVICE_WORKER_FILE, "worker"), file(OFFLINE_LIST_FILE, "an older list")] });
    expect(withThem).toEqual(lists());
    // A new worker alone is no new build for a device that keeps a journey.
    expect(lists({ files: [...dist, file(SERVICE_WORKER_FILE, "worker, changed")] }).engine.build).toBe(lists().engine.build);
  });

  it("names the engine's build by its files, and a journey's list by its own: a change of a journey leaves the engine's as it was", () => {
    const build = lists().engine.build;
    expect(build).toMatch(/^[0-9a-f]{16}$/u);
    expect(lists({ files: [...dist].reverse() })).toEqual(lists());
    const withText = (item: string, text: string) => dist.map((each) => each.path === item ? file(item, text) : each);
    const towerChanged = lists({ files: withText("assets/tourism/trip/tower.webp", "tower!") });
    expect(towerChanged.engine.build).toBe(build);
    expect(towerChanged.journeys.trip.path).not.toBe(lists().journeys.trip.path);
    expect(towerChanged.journeys.trip_two).toEqual(lists().journeys.trip_two);
    expect(lists({ files: withText("assets/se/ui_tap.mp3", "tap!") }).engine.build).not.toBe(build);
    expect(lists({ files: [...dist, file("assets/se/ui_back.mp3", "back")] }).engine.build).not.toBe(build);
    // The deploy's number is passed through and is no part of the name: the same files are the same build.
    expect(lists({ release: 8 }).engine).toEqual({ ...lists().engine, release: 8 });
  });

  it("stops the build on a file of a journey players cannot open besides its pack, a missing file of one they can, and a journey the content's list lacks", () => {
    expect(() => lists({ files: [...dist, file("assets/tourism/b/harbour.webp", "harbour")] }))
      .toThrow("公開していない旅行編のファイルが本番ビルドにあります: assets/tourism/b/harbour.webp（trip_b）");
    expect(() => lists({ files: [...dist, file("journeys/trip_c/pack-0123456789abcdef.json", "?")] }))
      .toThrow("旅行編の一覧にない旅行編のファイルが本番ビルドにあります: journeys/trip_c/pack-0123456789abcdef.json");
    expect(() => lists({ files: [...dist, file("journeys/trip/notes.json", "?")] })).toThrow("journeys/ に、旅行編のパックではないファイルがあります: journeys/trip/notes.json");
    expect(() => lists({ files: dist.filter((item) => item.path !== "assets/voice/trip_two/line_001.mp3") }))
      .toThrow("trip_two の配信ファイルが本番ビルドにありません（1 件）: assets/voice/trip_two/line_001.mp3");
    expect(() => lists({ playable: ["trip", "trip_two", "trip_new"] }))
      .toThrow("旅行編ごとの配信ファイルの一覧に trip_new がありません。npm run content:build で生成し直してから、ビルドしてください。");
    // A playable journey without files of its own has an empty list.
    expect(lists({ owners: { schemaVersion: 1, journeys: { ...owners.journeys, trip_new: [] } }, catalog: [...catalog, "trip_new"], playable: ["trip", "trip_two", "trip_new"] })
      .journeys.trip_new.list).toEqual({ schemaVersion: 1, files: [], shared: [] });
  });

  it("stops the build when the page or its entry script is not in it", () => {
    expect(() => lists({ files: dist.filter((item) => item.path !== "assets/index-WvJOQTlj.js") })).toThrow("offline-files.json を作れません");
    expect(() => lists({ files: dist.filter((item) => item.path !== "index.html") })).toThrow("offline-files.json を作れません");
    expect(() => lists({ indexHtml: "<p>no script</p>" })).toThrow("index.html has no module script");
  });

  it("reads the deploy's number from DREAMSCAPE_RELEASE: 0 without one, and no silent 0 for a value that is no number", () => {
    expect(releaseNumber(undefined)).toBe(0);
    expect(releaseNumber("")).toBe(0);
    expect(releaseNumber("0")).toBe(0);
    expect(releaseNumber("412")).toBe(412);
    for (const value of ["v12", "-1", "1.5", " 3", "1e3", "99999999999999999999"])
      expect(() => releaseNumber(value), value).toThrow(`DREAMSCAPE_RELEASE（${value}）は0以上の整数にしてください`);
  });

  // Without it every deploy would be release 0: a device could then take an older list (a stale copy of the site, a
  // re-run of an old deploy) for a newer build.
  it("the Pages workflow numbers each deploy: its build step sets DREAMSCAPE_RELEASE to the run number", () => {
    const workflow = readFileSync(path.join(import.meta.dirname, "../.github/workflows/pages.yml"), "utf8");
    expect(workflow).toMatch(/\n {8}run: npm run build\n {8}env:\n(?: {10}.*\n)*? {10}DREAMSCAPE_RELEASE: \$\{\{ github\.run_number \}\}\n/u);
  });

  it("prints what a device takes in: the shared files, each journey's own, and both for a first journey", () => {
    const list = (shared: number, trip: number, tripTwo: number): OfflineList => ({
      schemaVersion: 1, build: "0".repeat(16), release: 0, entry: "assets/index-WvJOQTlj.js",
      shared: [["index.html", 600_000, "a".repeat(16)], ["assets/index-WvJOQTlj.js", shared - 600_000, "a".repeat(16)]],
      journeys: { trip: [["assets/tourism/trip/tower.webp", trip - 10_000, "a".repeat(16)], ["journeys/trip/pack-0123456789abcdef.json", 10_000, "a".repeat(16)]],
        trip_two: [["assets/voice/trip_two/line_001.mp3", tripTwo - 49_999, "a".repeat(16)], ["assets/movies/trip_two_opening.mp4", 49_999, "a".repeat(16)]] },
    });
    expect(describeOfflineSizes(list(37_600_000, 7_310_000, 132_249_999))).toBe([
      "端末に入れる大きさ（オフラインで遊ぶ）: 共通 37.6 MB（2 ファイル）",
      "- trip: 7.3 MB（2 ファイル）。最初の旅行編なら共通と合わせて 44.9 MB",
      "- trip_two: 132.2 MB（2 ファイル）。最初の旅行編なら共通と合わせて 169.8 MB",
    ].join("\n"));
  });
});
