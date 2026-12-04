import { mkdtempSync, readFileSync, rmSync } from "node:fs";
import { tmpdir } from "node:os";
import path from "node:path";
import { describe, expect, it } from "vitest";
import { writeContentOutputs } from "./content-outputs";
import { contentSourcesFromTree, contentTreeFromFiles } from "./content-sources";
import { parseTourFiles } from "./tour-validation";

// Tours in the content pipeline (tour design stage 2a): the `tours` of a city's data file (cities/<city>/<city>.data.json)
// are read with the quizzes, parsed by their schema and written to src/content/generated/tours.json, which the game
// imports, so the file is written even when no journey has a tour.

const root = path.join(path.sep, "virtual", "dreamscape");
const json = (value: unknown) => JSON.stringify(value);
const manifest = json({ schemaVersion: 1, order: 10, id: "trip_a", nameJa: "テスト編", status: "available", cities: [{ id: "a_city", nameJa: "テスト市" }],
  currency: { code: "EUR", symbol: "€", unitJa: "ユーロ", unit: "whole" }, initialBudget: 100, intercityModes: [], transportModes: [] });
const source = { publisher: "Example", title: "Trip", url: "https://example.org/trip", checkedAt: "2026-11-10", claimType: "hypothesis", claimJa: "ゲーム用の推定。" };
const tour = (id: string) => ({ schemaVersion: 1, id, cityId: "a_city", titleJa: "日帰りツアー", summaryJa: "車で行きます。",
  steps: [{ id: "visit", kind: "event", eventId: "a_episode" }],
  offers: [{ id: "web", channel: "web", sellerJa: "予約サイト", price: 10, sources: [source] }] });
const DATA_FILE = "journeys/trip_a/content/cities/a_city/a_city.data.json";
/** A Trip A city data file with these tours. */
const cityData = (...tours: unknown[]) => ({ [DATA_FILE]: json({ schemaVersion: 1, city: { id: "a_city" }, travel: { cityId: "a_city" },
  travelSettings: { hotelPlaceId: "hotel" }, tours }) });
const tree = (extra: Record<string, string | null> = {}) => contentSourcesFromTree(contentTreeFromFiles(root, {
  "content/romance/presentation.json": json({ schemaVersion: 1, backgrounds: { default_scene: {} }, memories: {} }),
  "journeys/trip_a/content/manifest.json": manifest,
  ...extra,
}));

describe("tours in the content pipeline", () => {
  it("reads the tours of the cities' data files with their layer", () => {
    const sources = tree(cityData(tour("trip_a_tour_fort")));
    expect(sources.tourFiles).toEqual([{ file: path.join(root, DATA_FILE), layer: "trip_a", id: "trip_a_tour_fort", data: tour("trip_a_tour_fort") }]);
    expect(parseTourFiles(sources).map((item) => item.tour)).toEqual([tour("trip_a_tour_fort")]);
    // Only a city's data file has tours.
    expect(() => tree({ "journeys/trip_a/content/journey.data.json": json({ schemaVersion: 1, tours: [] }) }))
      .toThrow(`"tours" は都市のデータファイル（cities/<都市>/<都市>.data.json）に書いてください`);
  });

  it("refuses a tour without an ID, a tour that breaks its schema and an ID used twice", () => {
    const { id: _id, ...withoutId } = tour("trip_a_tour_fort");
    expect(() => tree(cityData(withoutId))).toThrow(`ツアーに id がありません（Tour without an id）: ${path.join(root, DATA_FILE)} の tours`);
    expect(() => parseTourFiles(tree(cityData({ ...tour("trip_a_tour_fort"), steps: [] }))))
      .toThrow(`Invalid tour trip_a_tour_fort in ${DATA_FILE}`);
    expect(() => parseTourFiles(tree(cityData(tour("trip_a_tour_fort"), tour("trip_a_tour_fort")))))
      .toThrow(`Duplicate tour ID trip_a_tour_fort: ${DATA_FILE} and ${DATA_FILE}`);
  });

  it("writes generated/tours.json, an empty list when no journey has a tour", () => {
    const output = mkdtempSync(path.join(tmpdir(), "dreamscape-tours-"));
    try {
      const sources = tree();
      writeContentOutputs(output, sources, { stories: {}, quizzes: {} });
      expect(JSON.parse(readFileSync(path.join(output, "src/content/generated/tours.json"), "utf8"))).toEqual([]);
      writeContentOutputs(output, tree(cityData(tour("trip_a_tour_fort"))),
        { stories: {}, quizzes: {}, tours: [tour("trip_a_tour_fort")] });
      expect(JSON.parse(readFileSync(path.join(output, "src/content/generated/tours.json"), "utf8"))).toEqual([tour("trip_a_tour_fort")]);
    } finally {
      rmSync(output, { recursive: true, force: true });
    }
  });
});
