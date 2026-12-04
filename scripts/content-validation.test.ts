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
const city = (id: string) => json({
  schemaVersion: 1, id, countryCode: "IT", nameJa: "テスト市", themeJa: "旅の練習",
  landmarkIdsPlanned: [], productionStatus: "prototype",
});
/**
 * Two journeys, `trip_a` (available) and `trip_b` (preparing), with one
 * prototype city each, a background and a progression; the core layer holds
 * the shared default background. Just enough for the layer checks and the first catalogs.
 */
function files(): Record<string, string | null> {
  const journeys: Record<string, string | null> = {};
  for (const [id, order, status, cityId] of [["trip_a", 10, "available", "a_city"], ["trip_b", 20, "preparing", "b_city"]] as const) {
    const folder = journeyFolder(id);
    journeys[`${folder}/manifest.json`] = manifest(id, order, status, cityId);
    journeys[`${folder}/cities/${cityId}.json`] = city(cityId);
    journeys[`${folder}/travel/${cityId}.json`] = json({ cityId, places: [], routes: [], events: [] });
    journeys[`${folder}/travel/${cityId}-settings.json`] = json({});
    journeys[`${folder}/romance/presentation.json`] = json({ schemaVersion: 1, backgrounds: { [`${id}_bg`]: {} } });
    journeys[`${folder}/progression/journey.json`] = json({ schemaVersion: 1,
      episodes: [{ id: `${id}_episode`, kind: "episode", cityId, landmarkId: `${id}_landmark`, requiredEpisodeIds: [], battleId: `${id}_battle`,
        titleJa: "見学", descriptionJa: "見学する。", clearTitleJa: "見学完了", clearDescriptionJa: "見学した。" }] });
  }
  return {
    "content/romance/presentation.json": json({ schemaVersion: 1, backgrounds: { default_scene: {} }, memories: {} }),
    "public/assets/items/item.svg": null,
    ...journeys,
  };
}
const load = (tree: Record<string, string | null>) => contentSourcesFromTree(contentTreeFromFiles(root, tree));

/** The error after the layer checks and the first catalogs: this minimal content has no tourism catalog. */
const NO_TOURISM = "Invalid content in tourism/catalog.json (no content layer provides it)";
/** trip_a's progression with an episode that has no title. */
const badProgression = (tree: Record<string, string | null>) => {
  const file = `${journeyFolder("trip_a")}/progression/journey.json`;
  const data = JSON.parse(tree[file]!);
  delete data.episodes[0].titleJa;
  return { ...tree, [file]: json(data) };
};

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
      .toThrow(`Invalid content in ${journeyFolder("trip_a")}/progression/journey.json:\n  - `);
  });

  it("rejects a reference to another journey's content, naming both files", () => {
    const tree = { ...files(), [`${journeyFolder("trip_b")}/travel/b_city-settings.json`]: json({ storyBackgroundId: "trip_a_bg" }) };
    expect(() => validateContent(load(tree))).toThrow(
      'Reference to another layer: journeys/trip_b/content/travel/b_city-settings.json storyBackgroundId "trip_a_bg" is the background defined in journeys/trip_a/content/romance/presentation.json; a journey folder may only refer to its own content and the core layer.',
    );
  });

  it("rejects a city backdrop that is another journey's photo", () => {
    const cityFile = `${journeyFolder("trip_b")}/cities/b_city.json`;
    const tree = {
      ...files(),
      [`${journeyFolder("trip_a")}/tourism/catalog.json`]: json({ schemaVersion: 1, assets: [{ id: "trip_a_photo" }], landmarks: [], clues: [] }),
      [cityFile]: json({ ...JSON.parse(city("b_city")), backdropAssetId: "trip_a_photo" }),
    };
    expect(() => validateContent(load(tree))).toThrow(
      'Reference to another layer: journeys/trip_b/content/cities/b_city.json backdropAssetId "trip_a_photo" is the asset defined in journeys/trip_a/content/tourism/catalog.json',
    );
  });

  it("rejects an observation photo or a clue's photo that is another journey's (2026-11-30)", () => {
    const trip = (catalog: object) => ({
      ...files(),
      [`${journeyFolder("trip_a")}/tourism/catalog.json`]: json({ schemaVersion: 1, assets: [{ id: "trip_a_photo" }], landmarks: [], clues: [] }),
      [`${journeyFolder("trip_b")}/tourism/catalog.json`]: json({ schemaVersion: 1, assets: [{ id: "trip_b_photo" }], landmarks: [], clues: [], ...catalog }),
    });
    expect(() => validateContent(load(trip({ landmarks: [{ id: "trip_b_landmark", cityId: "b_city", imageAssetId: "trip_b_photo",
      observationImageAssetIds: ["trip_a_photo"] }] })))).toThrow(
      'Reference to another layer: journeys/trip_b/content/tourism/catalog.json landmarks["trip_b_landmark"] observationImageAssetIds "trip_a_photo" is the asset defined in journeys/trip_a/content/tourism/catalog.json',
    );
    expect(() => validateContent(load(trip({ clues: [{ id: "trip_b_clue", imageAssetId: "trip_a_photo" }] })))).toThrow(
      'Reference to another layer: journeys/trip_b/content/tourism/catalog.json clues["trip_b_clue"] imageAssetId "trip_a_photo" is the asset defined in journeys/trip_a/content/tourism/catalog.json',
    );
  });

  it("requires the shared default background from the core layer", () => {
    const missing = "Missing default background: content/romance/presentation.json must define backgrounds.default_scene";
    const withoutDefault = { ...files(), "content/romance/presentation.json": json({ schemaVersion: 1, backgrounds: {}, memories: {} }) };
    expect(() => validateContent(load(withoutDefault))).toThrow(missing);
    // A journey's copy would leave every other journey without it.
    const inJourney = { ...withoutDefault,
      [`${journeyFolder("trip_a")}/romance/presentation.json`]: json({ schemaVersion: 1, backgrounds: { trip_a_bg: {}, default_scene: {} } }) };
    expect(() => validateContent(load(inJourney))).toThrow(missing);
  });

  it("rejects a city file the journey's manifest does not list", () => {
    const tree = { ...files(), [`${journeyFolder("trip_b")}/cities/c_city.json`]: city("c_city"),
      [`${journeyFolder("trip_b")}/travel/c_city.json`]: json({ cityId: "c_city" }), [`${journeyFolder("trip_b")}/travel/c_city-settings.json`]: json({}) };
    expect(() => validateContent(load(tree)))
      .toThrow("City file outside its journey: journeys/trip_b/content/cities/c_city.json (c_city is not listed in journeys/trip_b/content/manifest.json)");
  });

  it("requires the manifest's city name to equal the city file's", () => {
    const file = `${journeyFolder("trip_b")}/cities/b_city.json`;
    const tree = { ...files(), [file]: json({ ...JSON.parse(city("b_city")), nameJa: "別の市" }) };
    expect(() => validateContent(load(tree))).toThrow(
      'City name differs from the manifest: journeys/trip_b/content/manifest.json cities[0] has nameJa "テスト市", ' +
      'journeys/trip_b/content/cities/b_city.json has "別の市"; use the same name in both files',
    );
  });

  it("requires a city finale for every complete city", () => {
    const file = `${journeyFolder("trip_a")}/cities/a_city.json`;
    const complete = { ...files(), [file]: json({ ...JSON.parse(city("a_city")), productionStatus: "complete" }) };
    expect(() => validateContent(load(complete))).toThrow(
      'Complete city has no city finale: journeys/trip_a/content/cities/a_city.json is "complete", but no episode of ' +
      'progression/journey.json has "kind": "city_finale" and "cityId": "a_city"; add the finale or keep the city "prototype"',
    );
    // A finale of another city does not count; the city's own one does.
    const progressionFile = `${journeyFolder("trip_a")}/progression/journey.json`;
    const withFinale = (cityId: string) => {
      const progression = JSON.parse(complete[progressionFile]!);
      progression.episodes.push({ ...progression.episodes[0], id: "trip_a_finale", kind: "city_finale", cityId, landmarkId: null,
        epilogueStoryId: "epilogues/a_city" });
      return { ...complete, [progressionFile]: json(progression) };
    };
    expect(() => validateContent(load(withFinale("unknown_city")))).toThrow("Complete city has no city finale");
    expect(() => validateContent(load(withFinale("a_city")))).toThrow(NO_TOURISM);
  });

  it("refuses a published journey that keeps the sample's sources (example.com), not a preparing one", () => {
    // The sample journey itself (sample_trip, available) is exempt: every unit test run builds with it.
    const withSources = (id: string, cityId: string) => ({ ...files(), [`${journeyFolder(id)}/travel/${cityId}-settings.json`]:
      json({ sources: [{ url: "https://example.com/dreamscape-sample" }, { url: "https://www.example.com/a" }, { url: "https://example.com.evil.jp/" }] }) });
    expect(() => validateContent(load(withSources("trip_a", "a_city")))).toThrow(
      '見本の出典が残っている旅行編は公開（status "available"）にできません: journeys/trip_a/content/travel/a_city-settings.json に' +
      '見本の出典（example.com のURL）が2件あります（Available journey with sample sources）。実際に確認した出典に置き換えるか、' +
      'manifest.json の status を "preparing" に戻し、npm run journey:readiness -- --journey trip_a で残っている見本の内容を確かめてください。',
    );
    expect(() => validateContent(load(withSources("trip_b", "b_city")))).toThrow(NO_TOURISM);
  });

  it("requires a quiz file to be named after its quiz ID (<id>.json, an example quiz <id>.example.json)", () => {
    const quizzes = (entries: Record<string, unknown>) => ({ ...files(),
      ...Object.fromEntries(Object.entries(entries).map(([file, data]) => [`${journeyFolder("trip_b")}/quizzes/${file}`, json(data)])) });
    expect(() => validateContent(load(quizzes({ "tb_main_tower_B1.json": { id: "tb_main_tower_quiz" } })))).toThrow(
      'クイズのファイル名がクイズIDと違います（Quiz file name differs from its id）: journeys/trip_b/content/quizzes/tb_main_tower_B1.json のIDは ' +
      '"tb_main_tower_quiz" です。ファイル名を tb_main_tower_quiz.json にしてください（クイズのファイル名は <ID>.json）。',
    );
    expect(() => validateContent(load(quizzes({ "tb_tower.example.json": { id: "tb_tower_example_quiz" } })))).toThrow(
      'クイズのファイル名がクイズIDと違います（Quiz file name differs from its id）: journeys/trip_b/content/quizzes/tb_tower.example.json のIDは ' +
      '"tb_tower_example_quiz" です。ファイル名を tb_tower_example_quiz.example.json にしてください（例のクイズは <ID>.example.json）。',
    );
    // Named after their IDs, the quizzes pass this check (and stop at the missing tourism catalog); an ID that is not a string is left to the schema.
    expect(() => validateContent(load(quizzes({ "tb_main_tower_quiz.json": { id: "tb_main_tower_quiz" },
      "tb_tower_example_quiz.example.json": { id: "tb_tower_example_quiz" }, "broken.json": { id: 7 } })))).toThrow(NO_TOURISM);
  });

  it("rejects a city file whose travel file is missing, when the content is loaded", () => {
    const tree = files();
    delete tree[`${journeyFolder("trip_b")}/travel/b_city.json`];
    expect(() => load(tree)).toThrow(`移動データ ${path.join(root, journeyFolder("trip_b"), "travel/b_city.json")} がありません。都市 b_city`);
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
    expect(() => validateContent(selectJourneys(sources, ["trip_a"]))).toThrow("trip_a/content/progression/journey.json");
    expect(() => validateContent(selectJourneys(sources, ["trip_b"]))).toThrow(NO_TOURISM);
  });

  it("drops a cross-journey reference together with the journey it points to", () => {
    const tree = { ...files(), [`${journeyFolder("trip_b")}/travel/b_city-settings.json`]: json({ storyBackgroundId: "trip_a_bg" }) };
    expect(() => validateContent(load(tree))).toThrow("Reference to another layer");
    // trip_b alone: the background is just unknown, which the later checks report.
    expect(() => validateContent(selectJourneys(load(tree), ["trip_b"]))).toThrow(NO_TOURISM);
  });
});

// AGENTS.md 「出典や確認日を捏造しない」 (2026-11-30): a source is never checked on a day still to come; a writer a day
// ahead of the build's UTC day passes.
describe("source dates", () => {
  const files = (checkedAt: string) => new Map([["journeys/trip/content/tourism/catalog.json",
    Buffer.from(json({ assets: [{ id: "photo", checkedAt }] }))]]);
  it("stops a checkedAt after tomorrow, and lets today and tomorrow pass", () => {
    expect(() => checkSourceDates(files("2026-11-30"), "2026-11-30")).not.toThrow();
    expect(() => checkSourceDates(files("2026-12-01"), "2026-11-30")).not.toThrow();
    expect(() => checkSourceDates(files("2026-12-02"), "2026-11-30")).toThrow("Source checked in the future");
    expect(() => checkSourceDates(files("2099-12-31"), "2026-11-30")).toThrow("journeys/trip/content/tourism/catalog.json");
  });
});
