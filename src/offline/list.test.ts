import { describe, expect, it } from "vitest";
import {
  joinOfflineLists, JOURNEYS_LIST_FILE, listSha, OFFLINE_LIST_FILE, PAGE_FILE, readEngineList, readIndexOffline, readJourneyList, readOfflineList, UNLISTED_FILES,
  type EngineList, type OfflineList,
} from "./list";

// The list of 「オフラインで遊ぶ」 (user request 2026-11-17): the page and the worker read it strictly, so a list that
// is not one (a captive portal's page, a later format, a damaged copy) never decides what a device keeps or opens.
const sha = (letter: string) => letter.repeat(16);
const valid = (): OfflineList => ({
  schemaVersion: 1,
  build: sha("b"),
  release: 12,
  entry: "assets/index-WvJOQTlj.js",
  shared: [["assets/index-WvJOQTlj.js", 120, sha("1")], ["assets/se/ui_tap.mp3", 0, sha("2")], [PAGE_FILE, 40, sha("3")]],
  journeys: { milano: [["assets/tourism/milano/duomo.webp", 300, sha("4")]], golden_triangle: [] },
});
const changed = (change: (list: Record<string, unknown>) => void): unknown => {
  const list = JSON.parse(JSON.stringify(valid())) as Record<string, unknown>;
  change(list);
  return list;
};

describe("the offline list's reader", () => {
  it("reads a list as the build writes it, keeping the journeys' order and only the fields it knows", () => {
    expect(readOfflineList(JSON.parse(JSON.stringify(valid())))).toEqual(valid());
    const read = readOfflineList(changed((list) => { list.later = "field"; }));
    expect(read).toEqual(valid());
    expect(Object.keys((read as OfflineList).journeys)).toEqual(["milano", "golden_triangle"]);
    // A file without bytes (an empty one) and a local build's release 0 are a list.
    expect(readOfflineList(changed((list) => { list.release = 0; }))).toEqual({ ...valid(), release: 0 });
  });

  it("tells a later format from what is no list at all", () => {
    expect(readOfflineList(changed((list) => { list.schemaVersion = 2; }))).toBe("newer");
    expect(readOfflineList({ schemaVersion: 3 })).toBe("newer");
    for (const value of [null, undefined, "<!doctype html>", 1, [], {}, { schemaVersion: 0 }, { schemaVersion: "1" }, { schemaVersion: 1.5 }])
      expect(readOfflineList(value), JSON.stringify(value)).toBe("malformed");
  });

  it("refuses each shape that is not the list's", () => {
    const bad: [string, (list: Record<string, unknown>) => void][] = [
      ["a build name that is no 16 hex", (list) => { list.build = "B".repeat(16); }],
      ["a short build name", (list) => { list.build = "abc"; }],
      ["a negative release", (list) => { list.release = -1; }],
      ["a release that is no whole number", (list) => { list.release = 1.5; }],
      ["a release as text", (list) => { list.release = "3"; }],
      ["shared files that are no array", (list) => { list.shared = {}; }],
      ["journeys as an array", (list) => { list.journeys = []; }],
      ["a journey whose files are no array", (list) => { (list.journeys as Record<string, unknown>).milano = "assets"; }],
      ["a file that is no [path, bytes, sha]", (list) => { (list.shared as unknown[]).push(["assets/a.webp", 1]); }],
      ["a file as an object", (list) => { (list.shared as unknown[]).push({ path: "assets/a.webp", bytes: 1, sha: sha("5") }); }],
      ["a hash that is no 16 hex", (list) => { (list.shared as unknown[]).push(["assets/a.webp", 1, "xyz"]); }],
      ["a full SHA-256 as the hash", (list) => { (list.shared as unknown[]).push(["assets/a.webp", 1, "a".repeat(64)]); }],
      ["negative bytes", (list) => { (list.shared as unknown[]).push(["assets/a.webp", -1, sha("5")]); }],
      ["bytes that are no whole number", (list) => { (list.shared as unknown[]).push(["assets/a.webp", 1.5, sha("5")]); }],
      ["bytes as text", (list) => { (list.shared as unknown[]).push(["assets/a.webp", "1", sha("5")]); }],
      ["a path twice in one group", (list) => { (list.shared as unknown[]).push(["assets/se/ui_tap.mp3", 0, sha("2")]); }],
      ["a path in two groups", (list) => { (list.journeys as Record<string, unknown[]>).golden_triangle.push(["assets/tourism/milano/duomo.webp", 300, sha("4")]); }],
      ["an absolute path", (list) => { (list.shared as unknown[]).push(["/assets/a.webp", 1, sha("5")]); }],
      ["a path above the folder", (list) => { (list.shared as unknown[]).push(["assets/../../other/a.webp", 1, sha("5")]); }],
      ["a path that starts above the folder", (list) => { (list.shared as unknown[]).push(["../a.webp", 1, sha("5")]); }],
      ["a path with a backslash", (list) => { (list.shared as unknown[]).push(["\\\\other.example\\a.webp", 1, sha("5")]); }],
      ["an empty path", (list) => { (list.shared as unknown[]).push(["", 1, sha("5")]); }],
      ["a folder as a path", (list) => { (list.shared as unknown[]).push(["assets/", 1, sha("5")]); }],
      ["an entry script that is not listed", (list) => { list.entry = "assets/index-Other.js"; }],
      ["an entry script listed only in a journey", (list) => { list.entry = "assets/tourism/milano/duomo.webp"; }],
      ["no entry script", (list) => { delete list.entry; }],
      ["no page among the shared files", (list) => { list.shared = (list.shared as unknown[][]).filter(([path]) => path !== PAGE_FILE); }],
    ];
    for (const [name, change] of bad) expect(readOfflineList(changed(change)), name).toBe("malformed");
  });

  it("accepts file names with dots in them: only a whole `..` part leaves the folder", () => {
    expect(readOfflineList(changed((list) => { (list.shared as unknown[]).push(["assets/photo..large.webp", 1, sha("5")]); }))).not.toBe("malformed");
  });

  it("shortens a file's SHA-256 to the list's 16 hex, and never names the worker or itself", () => {
    expect(listSha("0123456789abcdef".repeat(4))).toBe("0123456789abcdef");
    expect(OFFLINE_LIST_FILE).toBe("offline-files.json");
    expect(UNLISTED_FILES).toEqual(["sw.js", "offline-files.json"]);
  });
});

// 編パック計画の段階2d: the site serves the list in parts, which the page joins into the list above.
describe("the site's parts of the list", () => {
  const engine = (): EngineList => ({ schemaVersion: 2, build: sha("e"), release: 12, entry: "assets/index-WvJOQTlj.js", files: valid().shared });
  const index = { journeys: [{ id: "milano", status: "available" }, { id: "trip_b", status: "preparing" }, { id: "golden_triangle", status: "available" }, { id: "egypt", status: "available" }],
    release: 13, engine: sha("e"), offline: { milano: `offline-${sha("a")}.json`, trip_b: `offline-${sha("d")}.json`, golden_triangle: `offline-${sha("f")}.json` } };

  it("reads the engine's list, and a whole list of before as it was", () => {
    expect(readEngineList(JSON.parse(JSON.stringify(engine())))).toEqual(engine());
    expect(readEngineList(JSON.parse(JSON.stringify(valid())))).toEqual(valid());
    expect(readEngineList({ ...engine(), schemaVersion: 3 })).toBe("newer");
    for (const change of [{ files: [] }, { entry: "assets/other.js" }, { build: "today" }, { release: -1 }, { files: [...engine().files, engine().files[0]] }])
      expect(readEngineList({ ...engine(), ...change }), JSON.stringify(change)).toBe("malformed");
  });

  it("reads a journey's list: its own files and what every device takes of it, none twice", () => {
    const list = { schemaVersion: 1, files: [["journeys/milano/pack-0123456789abcdef.json", 10, sha("9")]], shared: [["journeys/milano/credits-0123456789abcdef.json", 5, sha("c")]] };
    expect(readJourneyList(list)).toEqual(list);
    expect(readJourneyList({ ...list, schemaVersion: 2 })).toBe("newer");
    expect(readJourneyList({ ...list, shared: list.files })).toBe("malformed");
    expect(readJourneyList({ schemaVersion: 1, files: [] })).toBe("malformed");
  });

  it("reads what the list of the journeys tells: the playable journeys with a list, in the catalog's order", () => {
    expect(readIndexOffline(index)).toEqual({ release: 13, engine: sha("e"), playable: ["milano", "golden_triangle"], lists: index.offline });
    for (const change of [{ offline: undefined }, { engine: "today" }, { release: "13" }, { journeys: {} }, { offline: { milano: "list.json" } }, { offline: { "../x": `offline-${sha("a")}.json` } }])
      expect(readIndexOffline({ ...index, ...change }), JSON.stringify(change)).toBe("malformed");
  });

  it("joins them: the list of the journeys and the playable journeys' credits with the engine's files, the higher release", () => {
    const indexFile: [string, number, string] = [JOURNEYS_LIST_FILE, 900, sha("8")];
    const credits: [string, number, string] = ["journeys/milano/credits-0123456789abcdef.json", 5, sha("c")];
    const offline = readIndexOffline(index);
    if (offline === "malformed") throw new Error("unread");
    const journeys = { milano: { schemaVersion: 1 as const, files: valid().journeys.milano, shared: [credits] }, golden_triangle: { schemaVersion: 1 as const, files: [], shared: [] } };
    const joined = joinOfflineLists(engine(), { file: indexFile, offline }, journeys);
    expect(joined).toEqual({
      ...valid(), build: `${sha("e").slice(0, 8)}${sha("8").slice(0, 8)}`, release: 13,
      shared: [...valid().shared, indexFile, credits].sort((left, right) => (left[0] < right[0] ? -1 : 1)),
    });
    expect(joinOfflineLists({ ...engine(), release: 20 }, { file: indexFile, offline }, journeys)).toMatchObject({ release: 20 });
    // A playable journey's list missing, or a file in two lists: no list.
    expect(joinOfflineLists(engine(), { file: indexFile, offline }, { milano: journeys.milano })).toBe("malformed");
    expect(joinOfflineLists(engine(), { file: indexFile, offline }, { ...journeys, golden_triangle: { ...journeys.golden_triangle, shared: [credits] } })).toBe("malformed");
  });
});
