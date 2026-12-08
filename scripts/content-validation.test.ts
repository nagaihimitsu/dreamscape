import path from "node:path";
import { describe, expect, it } from "vitest";
import { contentSourcesFromTree, contentTreeFromFiles, selectJourneys } from "./content-sources";
import { checkSourceDates, validateContent } from "./content-validation";

// validateContent works on loaded sources only: these tests build small
// content trees in memory (nothing below `root` exists) and check rejections
// without copying a fixture or running content:build.

const root = path.join(path.sep, "virtual", "dreamscape");
const json = (value: unknown) => JSON.stringify(value);
const journeyFolder = (id: string) => `journeys/${id}/content`;
const manifest = (id: string, order: number, status: "available" | "preparing", cityId: string) => json({
  schemaVersion: 1, order, id, nameJa: "テスト編", status, cities: [{ id: cityId, nameJa: "テスト市" }],
  currency: { code: "EUR", symbol: "€", unitJa: "ユーロ", unit: "whole" }, initialBudget: 100, intercityModes: [], transportModes: [],
});
const city = (id: string) => ({
  schemaVersion: 1, id, countryCode: "IT", nameJa: "テスト市", themeJa: "旅の練習",
  landmarkIdsPlanned: [], productionStatus: "prototype",
});
/** A city's data file (`cities/<city>/<city>.data.json`) and a journey's (`journey.data.json`). */
const cityFile = (journeyId: string, cityId: string) => `${journeyFolder(journeyId)}/cities/${cityId}/${cityId}.data.json`;
const journeyFile = (journeyId: string) => `${journeyFolder(journeyId)}/journey.data.json`;
type Tree = Record<string, string | null>;
/** The tree with one section of a data file set (`undefined` removes it). */
const withSection = (tree: Tree, file: string, section: string, value: unknown): Tree =>
  ({ ...tree, [file]: json({ ...JSON.parse(tree[file] ?? json({ schemaVersion: 1 })), [section]: value }) });
/** The tree with a journey's part of a catalog set (in its journey.data.json). */
const withCatalog = (tree: Tree, journeyId: string, kind: string, value: unknown): Tree => {
  const data = JSON.parse(tree[journeyFile(journeyId)]!);
  return { ...tree, [journeyFile(journeyId)]: json({ ...data, catalogs: { ...data.catalogs, [kind]: value } }) };
};
/**
 * Two journeys, `trip_a` (available) and `trip_b` (preparing), with one
 * prototype city each, a background and a progression; the core layer holds
 * the shared default background. Just enough for the layer checks and the first catalogs.
 */
function files(): Tree {
  const journeys: Tree = {};
  for (const [id, order, status, cityId] of [["trip_a", 10, "available", "a_city"], ["trip_b", 20, "preparing", "b_city"]] as const) {
    journeys[`${journeyFolder(id)}/manifest.json`] = manifest(id, order, status, cityId);
    journeys[cityFile(id, cityId)] = json({ schemaVersion: 1, city: city(cityId), travel: { cityId, places: [], routes: [], events: [] }, travelSettings: {} });
    journeys[journeyFile(id)] = json({ schemaVersion: 1, catalogs: {
      "romance/presentation.json": { schemaVersion: 1, backgrounds: { [`${id}_bg`]: {} } },
      "progression/journey.json": { schemaVersion: 1,
        episodes: [{ id: `${id}_episode`, kind: "episode", cityId, landmarkId: `${id}_landmark`, requiredEpisodeIds: [],
          titleJa: "見学", descriptionJa: "見学する。", clearTitleJa: "見学完了", clearDescriptionJa: "見学した。" }] },
    } });
  }
  return {
    "content/romance/presentation.json": json({ schemaVersion: 1, backgrounds: { default_scene: {} }, memories: {} }),
    "public/assets/items/item.svg": null,
    ...journeys,
  };
}
const load = (tree: Tree) => contentSourcesFromTree(contentTreeFromFiles(root, tree));

/** The error after the layer checks and the first catalogs: this minimal content has no tourism catalog. */
const NO_TOURISM = "Invalid content in tourism/catalog.json (no content layer provides it)";
/** trip_a's progression with an episode that has no title. */
const badProgression = (tree: Tree) => {
  const progression = JSON.parse(tree[journeyFile("trip_a")]!).catalogs["progression/journey.json"];
  delete progression.episodes[0].titleJa;
  return withCatalog(tree, "trip_a", "progression/journey.json", progression);
};
/** trip_b's city settings naming trip_a's background. */
const borrowedBackground = (tree: Tree) => withSection(tree, cityFile("trip_b", "b_city"), "travelSettings", { storyBackgroundId: "trip_a_bg" });

describe("validateContent on sources in memory", () => {
  it("asks for a journey folder when there is none", () => {
    const core = Object.fromEntries(Object.entries(files()).filter(([file]) => !file.startsWith("journeys/")));
    expect(() => validateContent(load(core))).toThrow("旅行編が登録されていません");
  });

  it("checks the layers, then parses the merged catalogs", () => {
    expect(() => validateContent(load(files()))).toThrow(NO_TOURISM);
  });

  it("names the layer file of an invalid catalog entry", () => {
    expect(() => validateContent(load(badProgression(files()))))
      .toThrow(`Invalid content in ${journeyFile("trip_a")}:\n  - `);
  });

  it("rejects a reference to another journey's content, naming both files", () => {
    expect(() => validateContent(load(borrowedBackground(files())))).toThrow(
      'Reference to another layer: journeys/trip_b/content/cities/b_city/b_city.data.json travelSettings storyBackgroundId "trip_a_bg" is the background defined in journeys/trip_a/content/journey.data.json; a journey folder may only refer to its own content and the core layer.',
    );
  });

  it("rejects a city backdrop that is another journey's photo", () => {
    const tree = withSection(withCatalog(files(), "trip_a", "tourism/catalog.json", { schemaVersion: 1, assets: [{ id: "trip_a_photo" }], landmarks: [], clues: [] }),
      cityFile("trip_b", "b_city"), "city", { ...city("b_city"), backdropAssetId: "trip_a_photo" });
    expect(() => validateContent(load(tree))).toThrow(
      'Reference to another layer: journeys/trip_b/content/cities/b_city/b_city.data.json city backdropAssetId "trip_a_photo" is the asset defined in journeys/trip_a/content/journey.data.json',
    );
  });

  it("rejects an observation photo or a clue's photo that is another journey's (2026-11-30)", () => {
    const trip = (catalog: object) => withCatalog(
      withCatalog(files(), "trip_a", "tourism/catalog.json", { schemaVersion: 1, assets: [{ id: "trip_a_photo" }], landmarks: [], clues: [] }),
      "trip_b", "tourism/catalog.json", { schemaVersion: 1, assets: [{ id: "trip_b_photo" }], landmarks: [], clues: [], ...catalog });
    expect(() => validateContent(load(trip({ landmarks: [{ id: "trip_b_landmark", cityId: "b_city", imageAssetId: "trip_b_photo",
      observationImageAssetIds: ["trip_a_photo"] }] })))).toThrow(
      'Reference to another layer: journeys/trip_b/content/journey.data.json landmarks["trip_b_landmark"] observationImageAssetIds "trip_a_photo" is the asset defined in journeys/trip_a/content/journey.data.json',
    );
    expect(() => validateContent(load(trip({ clues: [{ id: "trip_b_clue", imageAssetId: "trip_a_photo" }] })))).toThrow(
      'Reference to another layer: journeys/trip_b/content/journey.data.json clues["trip_b_clue"] imageAssetId "trip_a_photo" is the asset defined in journeys/trip_a/content/journey.data.json',
    );
  });

  it("requires the shared default background from the core layer", () => {
    const missing = "Missing default background: content/romance/presentation.json must define backgrounds.default_scene";
    const withoutDefault = { ...files(), "content/romance/presentation.json": json({ schemaVersion: 1, backgrounds: {}, memories: {} }) };
    expect(() => validateContent(load(withoutDefault))).toThrow(missing);
    // A journey's copy would leave every other journey without it.
    const inJourney = withCatalog(withoutDefault, "trip_a", "romance/presentation.json", { schemaVersion: 1, backgrounds: { trip_a_bg: {}, default_scene: {} } });
    expect(() => validateContent(load(inJourney))).toThrow(missing);
  });

  it("rejects a city file the journey's manifest does not list", () => {
    const tree = { ...files(), [cityFile("trip_b", "c_city")]: json({ schemaVersion: 1, city: city("c_city"), travel: { cityId: "c_city" }, travelSettings: {} }) };
    expect(() => validateContent(load(tree)))
      .toThrow("City file outside its journey: journeys/trip_b/content/cities/c_city/c_city.data.json (c_city is not listed in journeys/trip_b/content/manifest.json)");
  });

  it("requires the manifest's city name to equal the city file's", () => {
    const tree = withSection(files(), cityFile("trip_b", "b_city"), "city", { ...city("b_city"), nameJa: "別の市" });
    expect(() => validateContent(load(tree))).toThrow(
      'City name differs from the manifest: journeys/trip_b/content/manifest.json cities[0] has nameJa "テスト市", ' +
      'journeys/trip_b/content/cities/b_city/b_city.data.json has "別の市"; use the same name in both files',
    );
  });

  it("requires a city finale for every complete city", () => {
    const complete = withSection(files(), cityFile("trip_a", "a_city"), "city", { ...city("a_city"), productionStatus: "complete" });
    expect(() => validateContent(load(complete))).toThrow(
      'Complete city has no city finale: journeys/trip_a/content/cities/a_city/a_city.data.json is "complete", but no episode of ' +
      'progression/journey.json has "kind": "city_finale" and "cityId": "a_city"; add the finale or keep the city "prototype"',
    );
    // A finale of another city does not count; the city's own one does.
    const withFinale = (cityId: string) => {
      const progression = JSON.parse(complete[journeyFile("trip_a")]!).catalogs["progression/journey.json"];
      // docs/17 stage 2c-3a: a city finale names its scene instead of a landmark.
      progression.episodes.push({ ...progression.episodes[0], id: "trip_a_finale", kind: "city_finale", cityId, landmarkId: null, sceneId: "trip_a_finale_scene" });
      return withCatalog(complete, "trip_a", "progression/journey.json", progression);
    };
    expect(() => validateContent(load(withFinale("unknown_city")))).toThrow("Complete city has no city finale");
    expect(() => validateContent(load(withFinale("a_city")))).toThrow(NO_TOURISM);
  });

  it("refuses a published journey that keeps the sample's sources (example.com), not a preparing one", () => {
    // The sample journey itself (sample_trip, available) is exempt: every unit test run builds with it.
    const withSources = (id: string, cityId: string) => withSection(files(), cityFile(id, cityId), "travelSettings",
      { sources: [{ url: "https://example.com/dreamscape-sample" }, { url: "https://www.example.com/a" }, { url: "https://example.com.evil.jp/" }] });
    expect(() => validateContent(load(withSources("trip_a", "a_city")))).toThrow(
      '見本の出典が残っている旅行編は公開（status "available"）にできません: journeys/trip_a/content/cities/a_city/a_city.data.json に' +
      '見本の出典（example.com のURL）が2件あります（Available journey with sample sources）。実際に確認した出典に置き換えるか、' +
      'manifest.json の status を "preparing" に戻し、npm run journey:readiness -- --journey trip_a で残っている見本の内容を確かめてください。',
    );
    expect(() => validateContent(load(withSources("trip_b", "b_city")))).toThrow(NO_TOURISM);
  });

  it("rejects a city data file without its travel, when the content is loaded", () => {
    const tree = withSection(files(), cityFile("trip_b", "b_city"), "travel", undefined);
    expect(() => load(tree)).toThrow(`都市 b_city のデータファイル ${path.join(root, cityFile("trip_b", "b_city"))} に "travel"（地点・経路・地図のイベント）がありません`);
  });
});

describe("one journey layer with the core layer (selectJourneys)", () => {
  it("is the content without the other journey folders", () => {
    const tree = files();
    const withoutA = Object.fromEntries(Object.entries(tree).filter(([file]) => !file.startsWith(`${journeyFolder("trip_a")}/`)));
    expect(selectJourneys(load(tree), ["trip_b"])).toEqual(load(withoutA));
    expect(() => selectJourneys(load(tree), ["trip_c"])).toThrow("Unknown journey folder: trip_c");
  });

  it("reports only the selected layers' problems", () => {
    const sources = load(badProgression(files()));
    expect(() => validateContent(selectJourneys(sources, ["trip_a"]))).toThrow("trip_a/content/journey.data.json");
    expect(() => validateContent(selectJourneys(sources, ["trip_b"]))).toThrow(NO_TOURISM);
  });

  it("drops a cross-journey reference together with the journey it points to", () => {
    const tree = borrowedBackground(files());
    expect(() => validateContent(load(tree))).toThrow("Reference to another layer");
    // trip_b alone: the background is just unknown, which the later checks report.
    expect(() => validateContent(selectJourneys(load(tree), ["trip_b"]))).toThrow(NO_TOURISM);
  });
});

// AGENTS.md 「出典や確認日を捏造しない」 (2026-11-30): a source is never checked on a day still to come; a writer a day
// ahead of the build's UTC day passes.
describe("source dates", () => {
  const files = (checkedAt: string) => new Map([["journeys/trip/content/journey.data.json",
    Buffer.from(json({ catalogs: { "tourism/catalog.json": { assets: [{ id: "photo", checkedAt }] } } }))]]);
  it("stops a checkedAt after tomorrow, and lets today and tomorrow pass", () => {
    expect(() => checkSourceDates(files("2026-11-30"), "2026-11-30")).not.toThrow();
    expect(() => checkSourceDates(files("2026-12-01"), "2026-11-30")).not.toThrow();
    expect(() => checkSourceDates(files("2026-12-02"), "2026-11-30")).toThrow("Source checked in the future");
    expect(() => checkSourceDates(files("2099-12-31"), "2026-11-30")).toThrow("journeys/trip/content/journey.data.json");
  });
});
