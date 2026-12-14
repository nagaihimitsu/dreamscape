import { createHash } from "node:crypto";
import { existsSync, readdirSync, readFileSync } from "node:fs";
import path from "node:path";
import type { Plugin } from "vite";
// With their extensions: vite.config.ts imports this module (Vite's native config loader asks for them).
import { LAST_JOURNEY_KEY, RECENT_JOURNEYS_KEY } from "../src/app/last-journey.ts";
import { KEPT_JOURNEYS_KEY } from "../src/offline/kept-journeys.ts";
import { JOURNEY_INDEX_FILE, PACK_FORMAT, packPath } from "../src/content/pack-paths.ts";
import { englishTextOf } from "../src/i18n/english-text.ts";
import { SAVE_KEY } from "../src/persistence/keys.ts";
import { journeyPhysicalKey, SAVE_SLOTS } from "../src/persistence/journey-storage.ts";

/** The parts content:build writes, one per journey (scripts/content-outputs.ts JOURNEY_PARTS_DIRECTORY). */
const PARTS_DIRECTORY = "src/content/generated/journey-parts";
/** What the credits list shows of each journey, one file per journey (scripts/content-outputs.ts JOURNEY_CREDITS_DIRECTORY). */
const CREDITS_DIRECTORY = "src/content/generated/journey-credits";
/** Each journey's English stories, one file per journey with English (scripts/english-build.ts ENGLISH_PARTS_DIRECTORY). */
const ENGLISH_DIRECTORY = "src/content/generated/english";
/** The whole table of English (scripts/english-build.ts ENGLISH_TEXT_FILE). */
const ENGLISH_TEXT_FILE = "src/content/generated/english-text.json";
/** The generated catalog of the journeys (scripts/content-outputs.ts journeyCatalogOf). */
const CATALOG_FILE = "src/content/generated/content/journeys/catalog.json";
/** The music of every journey (scripts/content-outputs.ts MUSIC_FILE). */
const MUSIC_FILE = "src/content/generated/music.json";

/**
 * The page script that starts reading the list of the journeys (src/content/pack-paths.ts JOURNEY_INDEX_FILE; the game
 * takes the same fetch: src/content/journey-index.ts) and, once it is in, the opening journey's pack
 * (`<link rel="preload" as="fetch">`, which the game's fetch then takes: src/content/journey-part-files.ts), from
 * index.html beside the game's own files: otherwise both would start only once the game's script had run. It picks the
 * journey as the title does (src/app/last-journey.ts titleJourneyId; the unit test runs both on the same storage): the
 * one this device opened last while it can be played, else the first playable one (in the list's order, with a pack);
 * without a network on a device that keeps journeys for 「オフラインで遊ぶ」 (the mirror src/offline/kept-journeys.ts),
 * that one when it is kept, else the kept one opened most recently, else the first kept one. A storage that cannot be
 * read counts as nothing remembered and nothing known to be kept.
 * It fetches the pack only when this device has a save of that journey (in any slot: `saveKeys`, the keys of a journey
 * `\0` stands for), or its storage cannot be read: a journey without one shows its title without it (JourneyContentGate).
 */
export function journeyPackPreloadScript(saveKeys: readonly string[] = journeySaveKeys("\0")): string {
  const key = (name: string) => `localStorage.getItem(${JSON.stringify(name)})`;
  const keyParts = saveKeys.map((saveKey) => saveKey.split("\0"));
  return `(function(){var o=Object.prototype.hasOwnProperty,x=fetch(${JSON.stringify(`./${JOURNEY_INDEX_FILE}`)})` +
    `.then(function(r){if(!r.ok)throw new Error(r.status);return r.json()});window.__dreamscapeJourneyIndex=x;` +
    `x.then(function(d){var p={},f=null,j=null,r=[],k=[],w=true,i,s;` +
    // The playable journeys and their packs, in the list's order.
    // (A pack of another form than the game reads counts as none: src/content/journey-index.ts readableJourneys.)
    `for(i=0;i<d.journeys.length;i++){s=d.journeys[i];if(s.status==="available"&&o.call(d.packs,s.id)&&d.formats&&d.formats[s.id]===${PACK_FORMAT})` +
    `{p[s.id]=d.packs[s.id];if(f===null)f=s.id}}` +
    `if(f===null)return;` +
    // A stored list: the playable journeys it names (anything else counts as none).
    `function a(v){try{v=JSON.parse(v)}catch(e){return[]}return Array.isArray(v)?v.filter(function(x){return typeof x==="string"&&o.call(p,x)}):[]}` +
    `try{j=${key(LAST_JOURNEY_KEY)};w=navigator.onLine!==false;if(!w){k=a(${key(KEPT_JOURNEYS_KEY)});r=a(${key(RECENT_JOURNEYS_KEY)})}}catch(e){k=[]}` +
    `var h=o.call(p,j)?j:f;` +
    `if(!w&&k.length&&k.indexOf(h)<0){var n=null;s=Object.keys(p);for(i=0;i<r.length&&!n;i++)if(k.indexOf(r[i])>=0)n=r[i];` +
    `for(i=0;i<s.length&&!n;i++)if(k.indexOf(s[i])>=0)n=s[i];h=n}` +
    `if(!h)return;` +
    // Only for a journey this device has a save of (or whose storage cannot be read): its title waits for the pack
    // (JourneyContentGate). A journey without one shows its title without it, sooner when the pack is not fetched and
    // read meanwhile (on a slow phone, the first screen 1.9 s rather than 3.0 s, the first scene 4.1 s rather than 7.9 s).
    `var q=${JSON.stringify(keyParts)},y=false;try{for(i=0;i<q.length&&!y;i++)y=localStorage.getItem(q[i].join(h))!==null}catch(e){y=true}` +
    `if(!y)return;` +
    `var l=document.createElement("link");l.rel="preload";l.as="fetch";l.crossOrigin="anonymous";l.href="./journeys/"+h+"/"+p[h];document.head.appendChild(l)` +
    `}).catch(function(){})})();`;
}

/** The browser keys of a journey's game saves, one per slot (src/persistence/journey-storage.ts journeyPhysicalKey). */
export function journeySaveKeys(journeyId: string): string[] {
  return SAVE_SLOTS.map((slot) => journeyPhysicalKey(journeyId, SAVE_KEY, slot));
}

/** The generated catalog of the journeys (in the manifests' order). */
function readCatalog(root: string): { journeys: { id: string; status: string }[] } {
  return JSON.parse(readFileSync(path.join(root, CATALOG_FILE), "utf8")) as { journeys: { id: string; status: string }[] };
}

/** The journeys of the generated catalog (their IDs), in its order. */
export function catalogJourneys(root: string): string[] {
  return readCatalog(root).journeys.map((journey) => journey.id);
}

/** The playable journeys of the generated catalog, in its order (the first is the default). */
export function playableJourneys(root: string): string[] {
  return readCatalog(root).journeys.filter((journey) => journey.status === "available").map((journey) => journey.id);
}

/** The files of a journey's pack (src/content/pack-paths.ts): its part of the content, its English and its credits. */
type PackFileKind = "pack" | "english" | "credits";

/**
 * The name of a file of a pack, after its content (src/content/pack-paths.ts PACK_PATH): `<kind>-<first 16 hex digits of
 * its SHA-256>.json`.
 */
export function packFileName(content: string | Uint8Array, kind: PackFileKind = "pack"): string {
  return `${kind}-${createHash("sha256").update(content).digest("hex").slice(0, 16)}.json`;
}

/**
 * The served files of the journeys in a production build (編パック計画の段階2b・2c): each journey's pack
 * (src/content/pack-paths.ts): its part of the content (`journeys/<journeyId>/pack-<hash>.json`), its English
 * (`…/english-<hash>.json`, a journey with English only: its stories, and the English of its part's texts) and what the
 * credits list shows of it (`…/credits-<hash>.json`, with the English of its texts); and the list of the journeys
 * (JOURNEY_INDEX_FILE): the catalog with each journey's files and title track (titleMusicOf), and the English of its texts.
 * The game reads only the core layer's English as the page opens (src/content/english-text.ts): each file brings the
 * English of its own texts (englishTextOf over the whole table, so each reads in English as it did with the whole
 * table). Every journey of the catalog with a part gets its files, a journey players cannot open yet included (Debug opens
 * it in a production build too); the list's order is the catalog's.
 */
export function journeyPackFiles(root: string): { fileName: string; source: string }[] {
  const catalog = readCatalog(root);
  const textFile = path.join(root, ENGLISH_TEXT_FILE);
  const englishTable = existsSync(textFile) ? (JSON.parse(readFileSync(textFile, "utf8")) as { text: Record<string, string> }).text : {};
  const files: { fileName: string; source: string }[] = [];
  /** Each journey's file of `directory` (in catalog order), as `serve` gives it from the file's value and the journey's pack. */
  const emit = (directory: string, kind: PackFileKind, serve: (value: Record<string, unknown>, id: string) => unknown = (value) => value) => {
    const absolute = path.join(root, directory);
    const present = new Set(existsSync(absolute) ? readdirSync(absolute).filter((file) => file.endsWith(".json")) : []);
    const names: Record<string, string> = {};
    for (const { id } of catalog.journeys) {
      if (!present.has(`${id}.json`)) continue;
      const source = `${JSON.stringify(serve(JSON.parse(readFileSync(path.join(absolute, `${id}.json`), "utf8")) as Record<string, unknown>, id))}\n`;
      names[id] = packFileName(source, kind);
      files.push({ fileName: packPath(id, names[id]), source });
    }
    return names;
  };
  const partValues = new Map<string, unknown>();
  const packs = emit(PARTS_DIRECTORY, "pack", (part, id) => {
    partValues.set(id, part);
    return part;
  });
  const english = emit(ENGLISH_DIRECTORY, "english", (part, id) => ({ ...part, text: englishTextOf(partValues.get(id), englishTable) }));
  const credits = emit(CREDITS_DIRECTORY, "credits", (part) => ({ ...part, englishText: englishTextOf(part, englishTable) }));
  const formats = Object.fromEntries(Object.keys(packs).map((id) => [id, PACK_FORMAT]));
  const index = { ...catalog, packs, formats, english, credits, titleMusic: titleMusicOf(root, Object.keys(packs)) };
  files.push({ fileName: JOURNEY_INDEX_FILE, source: `${JSON.stringify({ ...index, englishText: englishTextOf(index, englishTable) })}\n` });
  return files;
}

/**
 * Each journey's title track and its volume (src/content/journey-catalog.ts JourneyIndex titleMusic): its music's
 * `play.title`, else the shared one's; none without music.
 */
export function titleMusicOf(root: string, journeyIds: readonly string[]): Record<string, { id: string; volume: number }> {
  const file = path.join(root, MUSIC_FILE);
  if (!existsSync(file)) return {};
  const music = JSON.parse(readFileSync(file, "utf8")) as {
    tracks: { id: string; volume: number }[]; root: { title: string } | null; journeys: Record<string, { title: string }>;
  };
  const titles: Record<string, { id: string; volume: number }> = {};
  for (const journeyId of journeyIds) {
    const id = (Object.hasOwn(music.journeys, journeyId) ? music.journeys[journeyId] : music.root)?.title;
    if (id) titles[journeyId] = { id, volume: music.tracks.find((track) => track.id === id)?.volume ?? 1 };
  }
  return titles;
}

/**
 * Vite plugin (the development server and the unit tests, Vite's "serve"): the game gets the catalog of the journeys and
 * every journey's part, English and credits with it, and the whole table of English (src/content/journey-index.all.ts,
 * journey-part-files.all.ts, journey-credits.all.ts and english-text.all.ts in place of journey-index.ts,
 * journey-part-files.ts, journey-credits.ts and english-text.ts), so Debug's scenes and the tests' states of any journey
 * read their content at once. A production build reads the list and the core layer's English as the page opens, each
 * pack (and in English play its English) when its journey opens and the credits when the list of them opens.
 */
export function allJourneyPartsPlugin(): Plugin {
  const swapped: Readonly<Record<string, string>> = {
    "./journey-part-files": "./journey-part-files.all.ts", "./journey-index": "./journey-index.all.ts", "./journey-credits": "./journey-credits.all.ts",
    // From src/i18n/page-language.ts.
    "../content/english-text": "../content/english-text.all.ts",
  };
  return {
    name: "dreamscape-all-journey-parts",
    apply: "serve",
    enforce: "pre",
    resolveId(source, importer, options) {
      if (!Object.hasOwn(swapped, source) || !importer || !/[\\/]src[\\/](?:content|i18n)[\\/][^\\/]+\.ts$/u.test(importer)) return null;
      return this.resolve(swapped[source], importer, { ...options, skipSelf: true });
    },
  };
}

/**
 * Vite plugin (production builds): the journeys' packs and their list (journeyPackFiles) in the build, and
 * journeyPackPreloadScript first in index.html's head.
 */
export function journeyPacksPlugin(): Plugin {
  let root = "";
  return {
    name: "dreamscape-journey-packs",
    apply: "build",
    configResolved(config) {
      root = config.root;
    },
    generateBundle() {
      for (const { fileName, source } of journeyPackFiles(root)) this.emitFile({ type: "asset", fileName, source });
    },
    transformIndexHtml: {
      order: "post",
      handler(html) {
        // Right after the charset, before any stylesheet: an inline script waits for the stylesheets above it.
        const charset = /<meta charset="UTF-8" \/>/u;
        if (!charset.test(html)) throw new Error('index.html has no <meta charset="UTF-8" /> to put the journey pack preload after.');
        return html.replace(charset, (tag) => `${tag}\n    <script>${journeyPackPreloadScript()}</script>`);
      },
    },
  };
}
