import { mkdirSync, mkdtempSync, readFileSync, rmSync, statSync, utimesSync, writeFileSync, existsSync } from "node:fs";
import { tmpdir } from "node:os";
import path from "node:path";
import { afterEach, beforeEach, describe, expect, it } from "vitest";
import { journeyDirectory } from "./content-layout";
import { z } from "zod";
import { catalogPartOf, cityLayer, contentLayers, displayPath, journeyLayer, loadContentSources, parseCatalog, readJourneyCatalog,
  readJourneyManifests, requireCity, selectJourneys, storyFile } from "./content-sources";
import { writeContentMirror } from "./content-outputs";

let root: string;
const write = (relative: string, data: unknown) => {
  const file = path.join(root, relative);
  mkdirSync(path.dirname(file), { recursive: true });
  writeFileSync(file, typeof data === "string" ? data : JSON.stringify(data));
  return file;
};
/** Register a journey folder with a manifest (extra keys follow the required ones). */
const manifest = (id: string, order: number, extra: Record<string, unknown> = {}) =>
  write(`journeys/${id}/content/manifest.json`, { schemaVersion: 1, order, id, ...extra });
/** A city's data file in a journey's content layer (`journeys/<journey>/content`), with its required sections and `extra`. */
const city = (layer: string, id: string, extra: Record<string, unknown> = {}) =>
  write(`${layer}/cities/${id}/${id}.data.json`, { schemaVersion: 1, city: { id }, travel: { cityId: id }, travelSettings: { hotelPlaceId: "hotel" }, ...extra });
/** A journey's data file with these parts of catalogs. */
const journeyData = (layer: string, catalogs: Record<string, unknown>) => write(`${layer}/journey.data.json`, { schemaVersion: 1, catalogs });
const MILANO = "journeys/milano/content";
const GT = "journeys/golden_triangle/content";
/** A scene's knot with one quiz block (question `questionId`), and that question as the build reads it (its sources: `[source]`). */
const quizKnot = (knot: string, questionId: string) =>
  `=== ${knot} ===\n::: quiz ${questionId}\ndifficulty: easy\nquestion: 問い\nanswer: 一\nanswer: 二\nanswer: 三\ncorrect: 2\n` +
  "hint: ヒント\nright: 正しい\nwrong: 違う\n:::\n-> END\n";
const source = { title: "出典" };
const question = (id: string) => ({ id, questionJa: "問い", options: [{ id: "A", textJa: "一" }, { id: "B", textJa: "二" }, { id: "C", textJa: "三" }],
  correctOptionId: "B", hintJa: "ヒント", correctExplanationJa: "正しい", incorrectExplanationJa: "違う", difficulty: "easy", sources: [source] });

beforeEach(() => {
  root = mkdtempSync(path.join(tmpdir(), "dreamscape-sources-"));
  write("content/encounters/catalog.json", { schemaVersion: 1, items: [{ id: "core_item" }] });
  write("journeys/README.md", "notes");
  write("content/research/ROUTES.csv", "a,b");
});
afterEach(() => rmSync(root, { recursive: true, force: true }));

describe("content layers", () => {
  it("finds the core layer and every journey folder in manifest order, skipping dot folders and folders without content/", () => {
    manifest("uzbekistan", 10);
    manifest("golden_triangle", 20);
    mkdirSync(journeyDirectory(root, ".draft"), { recursive: true });
    // A journey being prepared: its drafts only, no content yet.
    write("journeys/kyoto/authoring/drafts/PLAN.md", "plan");
    expect(contentLayers(root).map(({ id, type, directory }) => [id, type, displayPath(root, directory)])).toEqual([
      ["core", "core", "content"],
      ["uzbekistan", "journey", "journeys/uzbekistan/content"],
      ["golden_triangle", "journey", "journeys/golden_triangle/content"],
    ]);
  });

  it("requires a manifest named after its folder with a unique integer order", () => {
    mkdirSync(journeyDirectory(root, "uzbekistan"), { recursive: true });
    expect(() => contentLayers(root)).toThrow(`Missing journey manifest: ${path.join(journeyDirectory(root, "uzbekistan"), "manifest.json")}`);
    manifest("uzbekistan", 10, { id: "samarkand" });
    expect(() => contentLayers(root)).toThrow(/Journey folder name must equal the manifest id: .*uzbekistan\/content\/manifest\.json has id "samarkand"/);
    manifest("uzbekistan", 1.5);
    expect(() => contentLayers(root)).toThrow(/Journey manifest order must be an integer: .*uzbekistan/);
    manifest("uzbekistan", 10, { schemaVersion: 2 });
    expect(() => contentLayers(root)).toThrow(/Unsupported journey manifest schemaVersion in .*uzbekistan\/content\/manifest\.json: 2/);
    manifest("uzbekistan", 10);
    manifest("golden_triangle", 10);
    expect(() => contentLayers(root)).toThrow(/Duplicate journey order 10: .*golden_triangle\/content\/manifest\.json and .*uzbekistan\/content\/manifest\.json/);
  });

  it("generates the journey catalog from the manifests without manifest-only keys", () => {
    manifest("uzbekistan", 30, { nameJa: "ウズベキスタン編", status: "preparing", authoring: { eventPrefix: "uz" } });
    manifest("milano", 10, { nameJa: "ミラノ編", status: "available" });
    const sources = loadContentSources(root);
    expect(sources.manifests.map((item) => [item.id, item.order])).toEqual([["milano", 10], ["uzbekistan", 30]]);
    const catalog = sources.catalogs["journeys/catalog.json"]!;
    expect(JSON.stringify(catalog.value)).toBe(JSON.stringify({ schemaVersion: 1, journeys: [
      { id: "milano", nameJa: "ミラノ編", status: "available" },
      { id: "uzbekistan", nameJa: "ウズベキスタン編", status: "preparing" },
    ] }));
    expect(catalog.provenance.items.journeys.map((file) => displayPath(root, file)))
      .toEqual(["journeys/milano/content/manifest.json", "journeys/uzbekistan/content/manifest.json"]);
    expect(readJourneyManifests(root).map((item) => item.id)).toEqual(["milano", "uzbekistan"]);
    // The generated catalog is validated like the former central file.
    expect(() => readJourneyCatalog(root)).toThrow(/"cities"[\s\S]*Invalid input: expected array, received undefined/);
  });

  it("explains how to register a journey when there is none", () => {
    expect(() => readJourneyCatalog(root)).toThrow("旅行編が登録されていません: journeys/<旅行編ID>/content/manifest.json を追加してください");
    expect(loadContentSources(root).manifests).toEqual([]);
  });

  it("rejects a leftover central journey catalog", () => {
    write("content/journeys/catalog.json", { schemaVersion: 1, journeys: [] });
    expect(() => loadContentSources(root)).toThrow(/Unknown content file: .*content\/journeys\/catalog\.json \(journeys are registered by journeys\/<journeyId>\/content\/manifest\.json\)/);
  });

  it("reads the core layer's catalogs only", () => {
    const sources = loadContentSources(root);
    expect(sources.layers.map((layer) => layer.id)).toEqual(["core"]);
    // Provided by a file: encounters; generated: journeys; every other journey kind is empty, core-layer kinds are absent.
    const provided = Object.entries(sources.catalogs).filter(([, merged]) => merged.provenance.files.length).map(([kind]) => kind);
    expect(provided.sort()).toEqual(["encounters/catalog.json"]);
    expect(Object.keys(sources.catalogs)).toContain("journeys/catalog.json");
    expect(Object.keys(sources.catalogs)).not.toContain("romance/balance.json");
    expect(sources.catalogs["encounters/catalog.json"]!.value).toEqual({ schemaVersion: 1, items: [{ id: "core_item" }] });
    expect([sources.cities, sources.storyFiles, sources.sceneQuizzes, sources.dataFiles]).toEqual([[], [], [], []]);
    // The core layer has no cities or scenarios.
    write("content/cities/milano/milano.data.json", {});
    expect(() => loadContentSources(root)).toThrow(/Unknown content file: .*content\/cities\/milano\/milano\.data\.json/);
  });
});

describe("loadContentSources with journey layers", () => {
  beforeEach(() => {
    // Manifest order (not folder name) decides the layer order.
    manifest("golden_triangle", 20, { cities: [{ id: "jaipur" }, { id: "delhi" }] });
    manifest("milano", 30, { cities: [{ id: "milano" }] });
    journeyData(GT, { "encounters/catalog.json": { schemaVersion: 1, items: [{ id: "gt_item" }] } });
    // The cities' data files join after the journey's, in the manifest's city order (jaipur before delhi).
    city(GT, "delhi", { catalogs: { "encounters/catalog.json": { schemaVersion: 1, items: [DELHI_ITEM] } },
      sources: { gt_q_b_1: [source] }, tours: [{ id: "gt_tour" }] });
    city(GT, "jaipur", { catalogs: { "encounters/catalog.json": { schemaVersion: 1, items: [JAIPUR_ITEM] } }, sources: { gt_q_j_1: [source] } });
    write(`${GT}/cities/jaipur/gt_jaipur_palace.ink`, quizKnot("gt_jaipur_finale_battle", "gt_q_j_1"));
    write(`${GT}/cities/delhi/gt_delhi_fort.ink`, `fort\n${quizKnot("gt_delhi_fort_battle", "gt_q_b_1")}`);
    write(`${GT}/cities/delhi/posts.ink`, "posts");
    write(`${GT}/cities/delhi/notes.md`, "notes");
    write(`${GT}/gt_opening.ink`, "opening");
    write(`${GT}/photos/tourism/india/a.webp`, "image");
    write(`${GT}/cities/delhi/photos/album/gt_fort.webp`, "image");
    write(`${GT}/cities/delhi/photos/notes.md`, "notes");
    write(`${GT}/public/assets/se/gt_bell.mp3`, "sound");
    write(`${GT}/README.md`, "notes");
    city(MILANO, "milano");
    write(`${MILANO}/cities/milano/mi_milano_cafe.ink`, "cafe");
  });
  const JAIPUR_ITEM = { id: "jaipur_item", cityId: "jaipur" };
  const DELHI_ITEM = { id: "delhi_item", cityId: "delhi" };

  it("merges catalogs in layer order, a journey's data file before its cities' in the manifest's order, with the file of every entry", () => {
    const sources = loadContentSources(root);
    expect(sources.layers.map((layer) => layer.id)).toEqual(["core", "golden_triangle", "milano"]);
    const items = sources.catalogs["encounters/catalog.json"]!;
    expect(items.value).toEqual({ schemaVersion: 1, items: [{ id: "core_item" }, { id: "gt_item" }, JAIPUR_ITEM, DELHI_ITEM] });
    expect(items.provenance.items.items.map((file) => displayPath(root, file))).toEqual([
      "content/encounters/catalog.json", `${GT}/journey.data.json`, `${GT}/cities/jaipur/jaipur.data.json`, `${GT}/cities/delhi/delhi.data.json`,
    ]);
    expect(sources.catalogs["journeys/catalog.json"]!.value).toEqual({ schemaVersion: 1, journeys: [
      { id: "golden_triangle", cities: [{ id: "jaipur" }, { id: "delhi" }] }, { id: "milano", cities: [{ id: "milano" }] },
    ] });
    // A file's own part of a catalog: a core file's JSON, a data file's catalogs[kind].
    expect(catalogPartOf(sources, "encounters/catalog.json", path.join(root, `${GT}/cities/jaipur/jaipur.data.json`)))
      .toEqual({ schemaVersion: 1, items: [JAIPUR_ITEM] });
    expect(catalogPartOf(sources, "encounters/catalog.json", path.join(root, "content/encounters/catalog.json")))
      .toEqual({ schemaVersion: 1, items: [{ id: "core_item" }] });
    expect(catalogPartOf(sources, "encounters/catalog.json", path.join(root, `${MILANO}/cities/milano/milano.data.json`))).toBeUndefined();
  });

  it("reads the cities and tours of the data files, the scenarios with their city folder and the scenes' quizzes of their quiz blocks", () => {
    const sources = loadContentSources(root);
    expect(sources.cities.map((item) => [item.id, item.layer, displayPath(root, item.file)])).toEqual([
      ["delhi", "golden_triangle", `${GT}/cities/delhi/delhi.data.json`],
      ["jaipur", "golden_triangle", `${GT}/cities/jaipur/jaipur.data.json`],
      ["milano", "milano", `${MILANO}/cities/milano/milano.data.json`],
    ]);
    const delhi = requireCity(sources, "delhi");
    expect([delhi.data, delhi.travel, delhi.settings, delhi.transit]).toEqual([{ id: "delhi" }, { cityId: "delhi" }, { hotelPlaceId: "hotel" }, undefined]);
    expect(() => requireCity(sources, "rome")).toThrow("都市 rome のデータファイル cities/rome/rome.data.json がありません");
    // A scene's quiz: the quiz blocks of its knot with their sources.
    expect(sources.sceneQuizzes.map((quiz) => [quiz.knot, quiz.questions, displayPath(root, quiz.file)])
      .sort(([a], [b]) => String(a).localeCompare(String(b)))).toEqual([
      ["gt_delhi_fort_battle", [question("gt_q_b_1")], `${GT}/cities/delhi/gt_delhi_fort.ink`],
      ["gt_jaipur_finale_battle", [question("gt_q_j_1")], `${GT}/cities/jaipur/gt_jaipur_palace.ink`],
    ]);
    // The Ink of a story calls the quiz where its block stood; its lines keep their numbers.
    const fort = sources.storyFiles.find((story) => story.id === "places/gt_delhi_fort")!;
    expect(fort.source.split("\n")).toEqual(["fort", "=== gt_delhi_fort_battle ===", "-> quiz(1) ->", ...Array(10).fill(""), "-> END", ""]);
    expect(fort.text.split("\n")).toHaveLength(fort.source.split("\n").length);
    expect(sources.tourFiles.map((tour) => [tour.id, tour.layer])).toEqual([["gt_tour", "golden_triangle"]]);
    // A scenario's story ID is places/<file name>; a city folder's scenario knows its city, the journey's root scenario none.
    expect(sources.storyFiles.map((story) => [story.id, story.layer, story.cityId])).toEqual([
      ["places/gt_delhi_fort", "golden_triangle", "delhi"],
      ["places/gt_jaipur_palace", "golden_triangle", "jaipur"],
      ["places/gt_opening", "golden_triangle", undefined],
      ["places/mi_milano_cafe", "milano", "milano"],
    ]);
    expect(storyFile(sources, "places/mi_milano_cafe")).toBe(path.join(root, `${MILANO}/cities/milano/mi_milano_cafe.ink`));
    expect(storyFile(sources, "places/missing")).toBeUndefined();
    expect(sources.postFiles!.map((posts) => [posts.cityId, posts.source])).toEqual([["delhi", "posts"]]);
    // A journey's images are served from its photos folders at assets/<path inside>, its sounds from its public/ (docs/16 stage 4c-4).
    expect([...sources.publicFiles].map(([assetPath, file]) => [assetPath, displayPath(root, file)])).toEqual([
      ["assets/album/gt_fort.webp", `${GT}/cities/delhi/photos/album/gt_fort.webp`],
      ["assets/se/gt_bell.mp3", `${GT}/public/assets/se/gt_bell.mp3`],
      ["assets/tourism/india/a.webp", `${GT}/photos/tourism/india/a.webp`],
    ]);
  });

  it("puts the city folder's name in as cityId where the data file leaves it out, and stops a cityId of another city", () => {
    city(MILANO, "milano", { travel: { places: [{ id: "duomo", nameJa: "ドゥオモ" }], events: [{ id: "mi_visit", placeId: "duomo" }], routes: [] },
      transit: { schemaVersion: 2, sourceRefs: {} }, tours: [{ id: "mi_tour", titleJa: "ツアー" }] });
    const sources = loadContentSources(root);
    const milano = requireCity(sources, "milano");
    const travel = milano.travel as { places: object[]; events: object[] };
    expect(travel).toEqual({ cityId: "milano", places: [{ id: "duomo", cityId: "milano", nameJa: "ドゥオモ" }],
      events: [{ id: "mi_visit", cityId: "milano", placeId: "duomo" }], routes: [] });
    // In the place it was written in before (the key order of the generated files stays).
    expect([travel, travel.places[0], travel.events[0], milano.transit as object].map((value) => Object.keys(value))).toEqual([
      ["cityId", "places", "events", "routes"], ["id", "cityId", "nameJa"], ["id", "cityId", "placeId"], ["schemaVersion", "cityId", "sourceRefs"]]);
    expect(sources.tourFiles.find((tour) => tour.id === "mi_tour")!.data).toEqual({ id: "mi_tour", cityId: "milano", titleJa: "ツアー" });
    // The data file as read stays as written.
    expect((sources.dataFiles.find((item) => item.cityId === "milano")!.data.travel as { places: object[] }).places).toEqual([{ id: "duomo", nameJa: "ドゥオモ" }]);
    city(MILANO, "milano", { travel: { cityId: "milano", places: [{ id: "duomo", cityId: "delhi" }], events: [] } });
    expect(() => loadContentSources(root)).toThrow(`${path.join(root, `${MILANO}/cities/milano/milano.data.json`)} の travel.places の cityId「delhi」が、` +
      "都市のフォルダの名前「milano」と違います");
  });

  it("stops an image in a journey's public/ and anything but an image in a photos folder, and one served path given twice", () => {
    write(`${MILANO}/public/assets/tourism/milano/duomo.webp`, "image");
    expect(() => loadContentSources(root)).toThrow(`Unknown content file: ${path.join(root, `${MILANO}/public/assets/tourism/milano/duomo.webp`)}` +
      "（旅行編の画像は 旅行編の photos/ か、その都市だけの写真なら cities/<都市>/photos/ に置きます（docs/16_SCENARIO_FORMAT.md の段階4c-4）。" +
      "public/assets/tourism/milano/duomo.webp なら photos/tourism/milano/duomo.webp に。");
    rmSync(path.join(root, `${MILANO}/public`), { recursive: true });
    write(`${MILANO}/cities/milano/photos/bgm/theme.mp3`, "sound");
    expect(() => loadContentSources(root)).toThrow("（photos/ には画像だけを置きます。音・声・動画は public/assets/ に置いてください。Only images go in a photos folder）");
    rmSync(path.join(root, `${MILANO}/cities/milano/photos/bgm`), { recursive: true });
    write(`${MILANO}/cities/milano/photos/tourism/a.webp`, "image");
    write(`${MILANO}/photos/tourism/a.webp`, "image");
    expect(() => loadContentSources(root)).toThrow(`同じアドレス assets/tourism/a.webp で出すファイルが2つあります：${MILANO}/cities/milano/photos/tourism/a.webp と ` +
      `${MILANO}/photos/tourism/a.webp。`);
  });

  it("parses a merged catalog naming the data file of a bad entry", () => {
    const sources = loadContentSources(root);
    const schema = z.object({ schemaVersion: z.literal(1), items: z.array(z.object({ id: z.string().regex(/^[a-z_]+$/) })) });
    expect(parseCatalog(sources, schema, "encounters/catalog.json").items).toHaveLength(4);
    // The last (Delhi's) entry becomes invalid.
    sources.catalogs["encounters/catalog.json"]!.value = { schemaVersion: 1, items: [{ id: "core_item" }, { id: "gt_item" }, { id: "jaipur_item" }, { id: "Bad ID" }] };
    expect(() => parseCatalog(sources, schema, "encounters/catalog.json"))
      .toThrow(`Invalid content in ${GT}/cities/delhi/delhi.data.json:\n  - items[0].id: `);
    // A core-layer kind no layer provides is missing; a journey kind is empty (see absentCatalog).
    expect(() => parseCatalog(sources, schema, "romance/balance.json")).toThrow("Missing content file: romance/balance.json (no content layer provides it)");
    expect(sources.catalogs["tourism/catalog.json"]).toEqual({
      value: { schemaVersion: 1, assets: [], landmarks: [], clues: [] }, provenance: { files: [], items: {}, keys: {}, values: {} },
    });
    expect(sources.catalogs["learning/local-words.json"]!.value).toEqual({ schemaVersion: 1, words: [] });
  });

  it("finds the layer that owns a city, or that will hold a journey's new city", () => {
    manifest("uzbekistan", 40, { cities: [{ id: "tashkent" }] });
    const sources = loadContentSources(root);
    expect(cityLayer(sources, "delhi").id).toBe("golden_triangle");
    expect(journeyLayer(sources, "milano").id).toBe("milano");
    // A new city goes into its journey's folder.
    expect(cityLayer(sources, "tashkent")).toEqual({ id: "uzbekistan", type: "journey", directory: journeyDirectory(root, "uzbekistan") });
    expect(() => cityLayer(sources, "rome")).toThrow("Register city rome in exactly one journey");
    expect(() => journeyLayer(sources, "unknown")).toThrow("Unknown journey: unknown");
  });

  it("rejects a scenario file name or a city used twice", () => {
    write(`${MILANO}/cities/milano/gt_delhi_fort.ink`, "again");
    expect(() => loadContentSources(root)).toThrow(
      `同じ名前の台本が2つあります（Duplicate story ID places/gt_delhi_fort）: ${path.join(root, `${GT}/cities/delhi/gt_delhi_fort.ink`)} と ${path.join(root, `${MILANO}/cities/milano/gt_delhi_fort.ink`)}`,
    );
    rmSync(path.join(root, `${MILANO}/cities/milano/gt_delhi_fort.ink`));
    // The journey's root scenario and a city's share the story IDs.
    write(`${GT}/gt_delhi_fort.ink`, "again");
    expect(() => loadContentSources(root)).toThrow(/Duplicate story ID places\/gt_delhi_fort/);
    rmSync(path.join(root, `${GT}/gt_delhi_fort.ink`));
    city(MILANO, "delhi");
    expect(() => loadContentSources(root)).toThrow(/同じ都市の都市フォルダが2つあります（Duplicate city delhi）: .*golden_triangle\/content\/cities\/delhi\/delhi\.data\.json と .*milano\/content\/cities\/delhi\/delhi\.data\.json/);
  });

  it("checks the sections of a data file", () => {
    const file = path.join(root, `${MILANO}/journey.data.json`);
    const journeyWhere = `${file}（旅行編のデータファイル）`;
    write(`${MILANO}/journey.data.json`, { schemaVersion: 2 });
    expect(() => loadContentSources(root)).toThrow(`データファイルの schemaVersion は 1 にしてください（Unsupported data file schemaVersion）: ${journeyWhere}`);
    journeyData(MILANO, {});
    write(`${MILANO}/journey.data.json`, { schemaVersion: 1, catalog: {} });
    expect(() => loadContentSources(root)).toThrow(`データファイルに知らない欄 "catalog" があります（Unknown data file section）: ${journeyWhere}`);
    write(`${MILANO}/journey.data.json`, { schemaVersion: 1, tours: [] });
    expect(() => loadContentSources(root)).toThrow(`"tours" は都市のデータファイル（cities/<都市>/<都市>.data.json）に書いてください（City section in the journey's data file）: ${journeyWhere}`);
    write(`${MILANO}/journey.data.json`, { schemaVersion: 1, sources: [] });
    expect(() => loadContentSources(root)).toThrow(`データファイルの "sources" は、問題IDごとの出典の一覧（{ "<問題ID>": [ … ] }）にしてください（Expected sources by question ID）: ${journeyWhere}`);
    // A question's sources in the journey's data file and its city's: given twice.
    write(`${MILANO}/journey.data.json`, { schemaVersion: 1, sources: { milano_q_1: [source] } });
    city(MILANO, "milano", { sources: { milano_q_1: [source] } });
    expect(() => loadContentSources(root)).toThrow(`問題 milano_q_1 の出典が2か所にあります（Duplicate sources）: ${MILANO}/journey.data.json と ${MILANO}/cities/milano/milano.data.json の "sources"`);
    city(MILANO, "milano");
    write(`${MILANO}/journey.data.json`, { schemaVersion: 1, catalogs: [] });
    expect(() => loadContentSources(root)).toThrow(`データファイルの "catalogs" はオブジェクトにしてください（Expected an object）: ${journeyWhere}`);
    journeyData(MILANO, { "battles/list.json": {} });
    expect(() => loadContentSources(root)).toThrow(`データファイルの catalogs に知らない種類 "battles/list.json" があります（Unknown catalog kind）: ${journeyWhere}`);
    rmSync(file);
    const cityFile = path.join(root, `${MILANO}/cities/milano/milano.data.json`);
    city(MILANO, "milano", { tours: {} });
    expect(() => loadContentSources(root)).toThrow(`データファイルの "tours" は一覧（[…]）にしてください（Expected a list）: ${cityFile}（都市 milano のデータファイル）`);
    city(MILANO, "milano", { travelSettings: undefined });
    expect(() => loadContentSources(root)).toThrow(
      `都市 milano のデータファイル ${cityFile} に "travelSettings"（宿の地点・宿泊費・再挑戦の間隔）がありません（Missing travelSettings in the city's data file）。`,
    );
    city(MILANO, "milano", { tours: [{ titleJa: "ツアー" }] });
    expect(() => loadContentSources(root)).toThrow(`ツアーに id がありません（Tour without an id）: ${cityFile} の tours`);
  });

  it("rejects files outside the layout and images outside public/assets", () => {
    for (const relative of ["stories/places/milano_cafe_2.ink", "stories/posts/milano.ink", "cities/milano.json", "travel/milano.json",
      "quizzes/milano_q.json", "encounters/catalog.json", "cities/milano/extra/scene.ink", "cities/milano/rome.data.json", "public/logo.svg"]) {
      write(`${MILANO}/${relative}`, relative.endsWith(".ink") ? "text" : {});
      expect(() => loadContentSources(root), relative).toThrow(`Unknown content file: ${path.join(root, MILANO, relative)}`);
      rmSync(path.join(root, MILANO, relative));
    }
  });

  it("reports merge conflicts and unreadable JSON with the file", () => {
    journeyData(MILANO, { "encounters/catalog.json": { schemaVersion: 2, items: [] } });
    expect(() => loadContentSources(root)).toThrow(/Mismatched "schemaVersion" in encounters\/catalog\.json/);
    write(`${MILANO}/journey.data.json`, '{"catalogs":');
    expect(() => loadContentSources(root)).toThrow(`Cannot read JSON ${path.join(root, `${MILANO}/journey.data.json`)}`);
    journeyData(MILANO, { "romance/balance.json": {} });
    expect(() => loadContentSources(root)).toThrow(/Only the core layer may provide romance\/balance\.json/);
  });
});

describe("writeContentMirror", () => {
  it("writes catalogs and the cities' sections formatted, and removes stale files", () => {
    manifest("milano", 10, { cities: [{ id: "milano" }] });
    city(MILANO, "milano");
    const mirror = path.join(root, "src/content/generated/content");
    write("src/content/generated/content/old/stale.json", {});
    write("src/content/generated/content/cities/rome.json", {});
    writeContentMirror(loadContentSources(root), mirror);
    expect(readFileSync(path.join(mirror, "encounters/catalog.json"), "utf8"))
      .toBe(`${JSON.stringify({ schemaVersion: 1, items: [{ id: "core_item" }] }, null, 2)}\n`);
    // The game's former city files, from the data file's sections.
    expect(JSON.parse(readFileSync(path.join(mirror, "cities/milano.json"), "utf8"))).toEqual({ id: "milano" });
    expect(JSON.parse(readFileSync(path.join(mirror, "travel/milano.json"), "utf8"))).toEqual({ cityId: "milano" });
    expect(JSON.parse(readFileSync(path.join(mirror, "travel/milano-settings.json"), "utf8"))).toEqual({ hotelPlaceId: "hotel" });
    expect(existsSync(path.join(mirror, "old"))).toBe(false);
    expect(existsSync(path.join(mirror, "cities/rome.json"))).toBe(false);
    expect(existsSync(path.join(mirror, "quizzes"))).toBe(false);
    expect(JSON.parse(readFileSync(path.join(mirror, "journeys/catalog.json"), "utf8"))).toEqual({ schemaVersion: 1, journeys: [{ id: "milano", cities: [{ id: "milano" }] }] });

    // Unchanged files are not rewritten (no needless reloads of a running dev server).
    const unchanged = path.join(mirror, "cities/milano.json");
    utimesSync(unchanged, new Date(2000, 0, 1), new Date(2000, 0, 1));
    write("content/encounters/catalog.json", { schemaVersion: 1, items: [] });
    writeContentMirror(loadContentSources(root), mirror);
    expect(statSync(unchanged).mtime.getFullYear()).toBe(2000);
    expect(JSON.parse(readFileSync(path.join(mirror, "encounters/catalog.json"), "utf8"))).toEqual({ schemaVersion: 1, items: [] });
  });
});

describe("extra journey folders", () => {
  /** A journey folder outside journeys/, like the sample journey. */
  const extra = (id: string, order: number) => {
    write(`authoring/templates/${id}/manifest.json`, { schemaVersion: 1, order, id });
    journeyData(`authoring/templates/${id}`, { "encounters/catalog.json": { schemaVersion: 1, items: [{ id: `${id}_item` }] } });
    write(`authoring/templates/${id}/${id}_opening.ink`, "story");
    write(`authoring/templates/${id}/photos/tourism/${id}/spot.png`, "png");
    write(`authoring/templates/${id}/README.md`, "notes");
  };

  it("loads a folder outside journeys/ as one more journey layer, only when asked", () => {
    manifest("milan", 10);
    extra("sample", 9000);
    const options = { extraJourneyDirectories: ["authoring/templates/sample"] };
    expect(loadContentSources(root).manifests.map((item) => item.id)).toEqual(["milan"]);
    expect(readJourneyManifests(root, options).map((item) => item.id)).toEqual(["milan", "sample"]);
    const sources = loadContentSources(root, options);
    expect(sources.tree.extraJourneyFolders).toEqual({ sample: "authoring/templates/sample" });
    expect(sources.layers.map(({ id, directory }) => [id, displayPath(root, directory)])).toEqual([
      ["core", "content"], ["milan", "journeys/milan/content"], ["sample", "authoring/templates/sample"],
    ]);
    expect(sources.catalogs["encounters/catalog.json"]!.provenance.items.items.map((file) => displayPath(root, file)))
      .toEqual(["content/encounters/catalog.json", "authoring/templates/sample/journey.data.json"]);
    expect(storyFile(sources, "places/sample_opening")).toBe(path.join(root, "authoring/templates/sample/sample_opening.ink"));
    expect(sources.publicFiles.get("assets/tourism/sample/spot.png"))
      .toBe(path.join(root, "authoring/templates/sample/photos/tourism/sample/spot.png"));
    // An absolute path inside the root names the same folder.
    expect(loadContentSources(root, { extraJourneyDirectories: [path.join(root, "authoring/templates/sample")] }).tree.extraJourneyFolders)
      .toEqual({ sample: "authoring/templates/sample" });
    // selectJourneys keeps the extra folder only when it is selected.
    expect(selectJourneys(sources, ["sample"]).layers.map((layer) => layer.id)).toEqual(["core", "sample"]);
    expect(selectJourneys(sources, ["milan"]).tree.extraJourneyFolders).toBeUndefined();
    expect(selectJourneys(sources, ["milan"]).publicFiles.has("assets/tourism/sample/spot.png")).toBe(false);
  });

  it("rejects a folder that is missing, outside the root, inside content/ or named like another journey", () => {
    manifest("sample", 10);
    extra("sample", 9000);
    expect(() => loadContentSources(root, { extraJourneyDirectories: ["authoring/templates/sample"] }))
      .toThrow("Journey folder sample exists twice: journeys/sample/content and authoring/templates/sample");
    expect(() => readJourneyManifests(root, { extraJourneyDirectories: ["authoring/templates/missing"] })).toThrow("Missing extra journey folder");
    expect(() => loadContentSources(root, { extraJourneyDirectories: ["content/extra"] })).toThrow("outside content/");
    expect(() => loadContentSources(root, { extraJourneyDirectories: ["../elsewhere"] })).toThrow("must lie inside");
  });
});
