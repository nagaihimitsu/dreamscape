import { mkdirSync, mkdtempSync, rmSync, writeFileSync } from "node:fs";
import { tmpdir } from "node:os";
import path from "node:path";
import { runInNewContext } from "node:vm";
import { describe, expect, it } from "vitest";
import { LAST_JOURNEY_KEY, readLastJourney, readRecentJourneys, RECENT_JOURNEYS_KEY, titleJourneyId } from "../src/app/last-journey";
import { KEPT_JOURNEYS_KEY, readKeptJourneys } from "../src/offline/kept-journeys";
import { journeyPackFiles, journeyPackPreloadScript, journeySaveKeys, packFileName } from "./journey-parts-build";
import { JOURNEY_INDEX_FILE, PACK_FORMAT, PACK_PATH, packPath } from "../src/content/pack-paths";
import { readableJourneys, type JourneyIndex } from "../src/content/journey-catalog";
import { SAVE_KEY } from "../src/persistence/keys";
import { fnvHash } from "../src/content/fingerprint";
import { journeyPhysicalKey } from "../src/persistence/journey-storage";

// The page script of index.html that reads the list of the journeys and starts loading the opening journey's pack
// (scripts/journey-parts-build.ts): run in a small page of its own, it must pick the journey the title opens
// (titleJourneyId), with a network and without one (user decision 2026-11-17, 「A」: a kept journey), on the same storage.
const journeys = [
  { id: "milano", status: "available" },
  { id: "golden_triangle", status: "available" },
  { id: "uzbekistan", status: "preparing" },
  { id: "jaipur", status: "available" },
];
// Every journey has a pack, the preparing one too (Debug opens it); only the playable ones are fetched ahead.
const packs = { milano: "pack-1111111111111111.json", golden_triangle: "pack-2222222222222222.json", uzbekistan: "pack-3333333333333333.json", jaipur: "pack-4444444444444444.json" };
const playable = ["milano", "golden_triangle", "jaipur"];
/** The form of each of `files`' packs: this game's (src/content/pack-paths.ts PACK_FORMAT). */
const formatsOf = (files: Readonly<Record<string, string>>) => Object.fromEntries(Object.keys(files).map((id) => [id, PACK_FORMAT]));
const packHref = (journeyId: string) => `./${packPath(journeyId, packs[journeyId as keyof typeof packs])}`;

type Stored = Partial<Record<string, string | null>>;
const storageOf = (stored: Stored | "refusing") => ({
  getItem: (key: string) => {
    if (stored === "refusing") throw new Error("blocked");
    return stored[key] ?? null;
  },
});

type Link = { rel: string; as: string; href: string; crossOrigin: string | null };
/** The links the script adds for this storage and network, once the list (`index`, else a failed fetch) is in; and what it fetched. */
async function preloads(stored: Stored | "refusing", online: boolean, index: unknown = { schemaVersion: 1, journeys, packs, formats: formatsOf(packs) }): Promise<Link[]> {
  const added: Link[] = [];
  const fetched: string[] = [];
  const page = {
    localStorage: storageOf(stored),
    navigator: { onLine: online },
    window: {} as { __dreamscapeJourneyIndex?: Promise<unknown> },
    fetch: (url: string) => {
      fetched.push(url);
      return Promise.resolve(index === null ? { ok: false, status: 404 } : { ok: true, json: () => Promise.resolve(index) });
    },
    document: {
      createElement: () => ({ rel: "", as: "", href: "", crossOrigin: null }),
      head: { appendChild: (link: Link) => added.push(link) },
    },
  };
  runInNewContext(journeyPackPreloadScript(), page);
  // The game takes the same fetch of the list.
  expect(fetched).toEqual([`./${JOURNEY_INDEX_FILE}`]);
  await page.window.__dreamscapeJourneyIndex?.catch(() => undefined);
  await new Promise((resolve) => setTimeout(resolve, 0));
  return added;
}
/** A save in slot `slot` of each journey. */
const savesOf = (ids: readonly string[], slot: 1 | 2 | 3): Stored => Object.fromEntries(ids.map((id) => [journeyPhysicalKey(id, SAVE_KEY, slot), "{}"]));
/** The journey the title opens for this storage and network (App.tsx reads it the same way). */
function titleOpens(stored: Stored | "refusing", online: boolean): string {
  const storage = storageOf(stored);
  return titleJourneyId({ remembered: readLastJourney(storage), recent: readRecentJourneys(storage), kept: readKeptJourneys(storage), online }, journeys, "milano");
}

describe("journey part preload", () => {
  const remembered = [null, "milano", "golden_triangle", "uzbekistan", "jaipur", "gone_journey", "__proto__", "toString"];
  const recents = [null, '["jaipur","milano"]', '["golden_triangle","jaipur"]', '["uzbekistan",3,"__proto__"]', "jaipur", "{}"];
  const kepts = [null, "[]", '["milano"]', '["jaipur"]', '["jaipur","golden_triangle"]', '["uzbekistan"]', '["toString",1]', "milano", "{]"];

  it("preloads the pack of the journey the title opens, for every remembered journey, recent list, kept list and network", async () => {
    let offlineOtherThanRemembered = 0;
    for (const online of [true, false]) {
      for (const last of remembered) {
        for (const recent of recents) {
          for (const kept of kepts) {
            // A save of every journey (in slot 2): the part of the journey the title opens is fetched.
            const stored = { [LAST_JOURNEY_KEY]: last, [RECENT_JOURNEYS_KEY]: recent, [KEPT_JOURNEYS_KEY]: kept, ...savesOf(playable, 2) };
            const opening = titleOpens(stored, online);
            if (!online && opening !== titleOpens(stored, true)) offlineOtherThanRemembered += 1;
            expect(await preloads(stored, online), JSON.stringify({ online, ...stored })).toEqual([{ rel: "preload", as: "fetch", href: packHref(opening), crossOrigin: "anonymous" }]);
          }
        }
      }
    }
    // The grid reaches the offline rule (a kept journey other than the one a network would open), not only the fallback.
    expect(offlineOtherThanRemembered).toBeGreaterThan(50);
  });

  it("fetches no pack for a journey this device has no save of (its title shows without it)", async () => {
    expect(await preloads({}, true)).toEqual([]);
    expect(await preloads({ [LAST_JOURNEY_KEY]: "jaipur", ...savesOf(["milano"], 1) }, true)).toEqual([]);
    expect((await preloads({ [LAST_JOURNEY_KEY]: "jaipur", ...savesOf(["jaipur"], 3) }, true)).map((link) => link.href)).toEqual([packHref("jaipur")]);
  });

  it("knows the save keys the game writes, for every slot", () => {
    expect(journeySaveKeys("milano")).toEqual([1, 2, 3].map((slot) => journeyPhysicalKey("milano", SAVE_KEY, slot as 1 | 2 | 3)));
  });

  it("falls back to the default journey when the storage cannot be read", async () => {
    for (const online of [true, false]) {
      expect((await preloads("refusing", online)).map((link) => link.href)).toEqual([packHref("milano")]);
      expect(titleOpens("refusing", online)).toBe("milano");
    }
  });

  it("fetches nothing more when the list does not come or names no playable journey with a pack", async () => {
    const saved = { [LAST_JOURNEY_KEY]: "milano", ...savesOf(playable, 1) };
    expect(await preloads(saved, true, null)).toEqual([]);
    expect(await preloads(saved, true, { schemaVersion: 1, journeys, packs: { uzbekistan: packs.uzbekistan }, formats: formatsOf(packs) })).toEqual([]);
    // The first playable journey with a pack stands in for one without.
    const jaipurOnly = { jaipur: packs.jaipur };
    expect((await preloads({ [LAST_JOURNEY_KEY]: "milano", ...savesOf(playable, 1) }, true, { schemaVersion: 1, journeys, packs: jaipurOnly, formats: formatsOf(jaipurOnly) }))
      .map((link) => link.href)).toEqual([packHref("jaipur")]);
  });

  it("takes a pack of another form than the game reads for none, as the game does (readableJourneys)", async () => {
    const saved = { [LAST_JOURNEY_KEY]: "milano", ...savesOf(playable, 1) };
    const index = { schemaVersion: 1, journeys, packs, formats: { ...formatsOf(packs), milano: PACK_FORMAT + 1 } };
    expect((await preloads(saved, true, index)).map((link) => link.href)).toEqual([packHref("golden_triangle")]);
    expect((await preloads(saved, true, { schemaVersion: 1, journeys, packs })).map((link) => link.href)).toEqual([]);
    // The game: that journey counts as one players cannot open yet, and none of its files is named.
    const read = readableJourneys({ ...index, english: { milano: "english-1111111111111111.json" }, credits: { milano: "credits-1111111111111111.json", jaipur: "credits-4444444444444444.json" },
      titleMusic: { milano: { id: "title", volume: 1 } } } as unknown as JourneyIndex);
    expect(read.journeys.map((journey) => [journey.id, journey.status])).toEqual([["milano", "preparing"], ["golden_triangle", "available"], ["uzbekistan", "preparing"], ["jaipur", "available"]]);
    expect([Object.keys(read.packs), read.english, Object.keys(read.credits!), read.titleMusic]).toEqual([["golden_triangle", "uzbekistan", "jaipur"], {}, ["jaipur"], {}]);
    const same = { ...index, formats: formatsOf(packs) } as unknown as JourneyIndex;
    expect(readableJourneys(same)).toBe(same);
  });

  it("names a pack after its content, as the service worker's rule for a file that never changes reads it", () => {
    const name = packFileName('{"journeyId":"milano"}');
    expect(name).toMatch(/^pack-[0-9a-f]{16}\.json$/u);
    expect(packFileName('{"journeyId":"milano"}')).toBe(name);
    expect(packFileName('{"journeyId":"milano "}')).not.toBe(name);
    expect(PACK_PATH.test(packPath("milano", name))).toBe(true);
    expect(PACK_PATH.test(packPath("milano", packFileName("{}", "credits")))).toBe(true);
    expect(PACK_PATH.test(packPath("milano", packFileName("{}", "english")))).toBe(true);
    expect(PACK_PATH.test("journeys/milano/notes-0123456789abcdef.json")).toBe(false);
  });

  it("writes each journey's pack, English and credits, and the list of the journeys with their files, title tracks and English", () => {
    const root = mkdtempSync(path.join(tmpdir(), "dreamscape-packs-"));
    const write = (file: string, value: unknown) => {
      mkdirSync(path.dirname(path.join(root, file)), { recursive: true });
      writeFileSync(path.join(root, file), JSON.stringify(value));
    };
    try {
      write("src/content/generated/content/journeys/catalog.json", { schemaVersion: 1, journeys: [
        { id: "milano", status: "available", nameJa: "ミラノ編" }, { id: "jaipur", status: "preparing", nameJa: "ジャイプール編" }, { id: "kyoto", status: "available", nameJa: "京都編" }] });
      write("src/content/generated/journey-parts/milano.json", { journeyId: "milano", place: "ドゥオーモ" });
      write("src/content/generated/journey-parts/jaipur.json", { journeyId: "jaipur" });
      write("src/content/generated/journey-credits/milano.json", { assets: [], landmarks: [{ nameJa: "ドゥオーモ" }] });
      write("src/content/generated/journey-credits/jaipur.json", { assets: [] });
      write("src/content/generated/english/milano.json", { journeyId: "milano", stories: {}, sceneFingerprints: {} });
      write("src/content/generated/english-text.json", { schemaVersion: 1, text: { [fnvHash("ミラノ編")]: "Milan", [fnvHash("ドゥオーモ")]: "Duomo",
        [fnvHash("京都編")]: "Kyoto", [fnvHash("運河")]: "Canal" } });
      write("src/content/generated/music.json", { tracks: [{ id: "shared_title", volume: 0.5 }, { id: "jaipur_title", volume: 0.8 }],
        root: { title: "shared_title" }, journeys: { jaipur: { title: "jaipur_title" } } });
      const files = new Map(journeyPackFiles(root).map((file) => [file.fileName, file.source]));
      const index = JSON.parse(files.get(JOURNEY_INDEX_FILE)!) as { packs: Record<string, string>; formats: unknown; english: Record<string, string>;
        credits: Record<string, string>; titleMusic: unknown; englishText: unknown };
      const read = (journeyId: string, file: string) => JSON.parse(files.get(packPath(journeyId, file))!) as unknown;
      // The catalog's order; a journey without a part (kyoto) has no pack.
      expect(Object.keys(index.packs)).toEqual(["milano", "jaipur"]);
      expect(index.formats).toEqual({ milano: PACK_FORMAT, jaipur: PACK_FORMAT });
      expect(read("milano", index.packs.milano)).toEqual({ journeyId: "milano", place: "ドゥオーモ" });
      expect(index.packs.milano).toBe(packFileName(files.get(packPath("milano", index.packs.milano))!));
      // Only a journey with English has its English: its stories, and the English of its pack's texts.
      expect(Object.keys(index.english)).toEqual(["milano"]);
      expect(read("milano", index.english.milano)).toEqual({ journeyId: "milano", stories: {}, sceneFingerprints: {}, text: { [fnvHash("ドゥオーモ")]: "Duomo" } });
      // Each journey's credits, with the English of their texts; the list, with the English of its own.
      expect(Object.keys(index.credits)).toEqual(["milano", "jaipur"]);
      expect(read("milano", index.credits.milano)).toEqual({ assets: [], landmarks: [{ nameJa: "ドゥオーモ" }], englishText: { [fnvHash("ドゥオーモ")]: "Duomo" } });
      expect(read("jaipur", index.credits.jaipur)).toEqual({ assets: [], englishText: {} });
      expect(index.englishText).toEqual({ [fnvHash("ミラノ編")]: "Milan", [fnvHash("京都編")]: "Kyoto" });
      expect(index.titleMusic).toEqual({ milano: { id: "shared_title", volume: 0.5 }, jaipur: { id: "jaipur_title", volume: 0.8 } });
      expect(files.size).toBe(6);
    } finally {
      rmSync(root, { recursive: true, force: true });
    }
  });
});
