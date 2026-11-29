import path from "node:path";
import { beforeAll, describe, expect, it } from "vitest";
import { plannedCityCounts } from "../../../src/content/journey-catalog";
import { SAMPLE_JOURNEY_DIRECTORY, SAMPLE_JOURNEY_ID } from "../../../scripts/content-layout";
import { loadContentSources, selectJourneys } from "../../../scripts/content-sources";
import { inspectJourneyReadiness, journeyReadinessInput, type JourneyReadinessInput } from "../../../scripts/journey-readiness";

// A city may set its own planned counts in the manifest's cities (2026-11-29 user decision: エジプト編 plans fewer
// places in Luxor than in Cairo); the journey's cityPlan stays the count of the cities that set none.

let input: JourneyReadinessInput;
beforeAll(() => {
  const sample = selectJourneys(loadContentSources(path.resolve("."), { extraJourneyDirectories: [SAMPLE_JOURNEY_DIRECTORY] }), [SAMPLE_JOURNEY_ID]);
  input = journeyReadinessInput(sample, SAMPLE_JOURNEY_ID);
});

const countIssues = (trip: JourneyReadinessInput["trip"]) => inspectJourneyReadiness({ ...input, trip }).cities
  .flatMap((city) => city.issues).filter((issue) => issue.code === "event_count_mismatch");

describe("planned counts by city", () => {
  it("a city's own count replaces the journey's, each count alone", () => {
    const plan = { lodgingCost: 0, mainTourismCount: 8, dateCount: 6 };
    const cities = [{ id: "cairo", nameJa: "カイロ" }, { id: "luxor", nameJa: "ルクソール", mainTourismCount: 2 }];
    expect(plannedCityCounts({ cityPlan: plan, cities }, "cairo")).toEqual({ mainTourismCount: 8, dateCount: 6 });
    expect(plannedCityCounts({ cityPlan: plan, cities }, "luxor")).toEqual({ mainTourismCount: 2, dateCount: 6 });
    expect(plannedCityCounts({ cityPlan: undefined, cities }, "luxor")).toBeNull();
  });

  it("journey:readiness checks each city against its own count", () => {
    expect(countIssues(input.trip)).toEqual([]);
    const cityId = input.trip.cities[0].id;
    const plan = input.trip.cityPlan!;
    const withCity = (counts: { mainTourismCount?: number; dateCount?: number }, cityPlan = plan) =>
      ({ ...input.trip, cityPlan, cities: input.trip.cities.map((city, index) => (index ? city : { ...city, ...counts })) });
    // The journey's plan differs, the city's own count matches: ready.
    expect(countIssues(withCity({ mainTourismCount: plan.mainTourismCount, dateCount: plan.dateCount },
      { ...plan, mainTourismCount: plan.mainTourismCount + 3, dateCount: plan.dateCount + 3 }))).toEqual([]);
    // The city's own count differs from its events: stops, naming the counts.
    expect(countIssues(withCity({ mainTourismCount: plan.mainTourismCount + 1 })).map((issue) => issue.detail)).toEqual([
      `${cityId} の main は${plan.mainTourismCount + 1}件必要です（今は${plan.mainTourismCount}件。数は manifest.json の cityPlan か、cities のその都市の行の mainTourismCount・dateCount で決めます）。`]);
  });
});
