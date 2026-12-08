import { describe, expect, it } from "vitest";
import {
  battles,
  getCityContent,
  journeyConfig as allJourneyConfig,
  landmarks,
  type JourneyConfig,
} from "../src/content";
import { validateJourney } from "./journey-validation";

// The validator receives one city at a time, as it does in content-pipeline.
const city = getCityContent("milano").city;
const episodes = allJourneyConfig.episodes.filter((episode) => episode.cityId === city.id);
const journeyConfig: JourneyConfig = { ...allJourneyConfig, episodes };

function check(journey: JourneyConfig, cityLandmarks = landmarks) {
  validateJourney(journey, city, cityLandmarks, battles);
}

describe("episodes in the journey", () => {
  it("accepts the published route", () => {
    expect(() => check(journeyConfig)).not.toThrow();
  });

  it("needs a landmark of the city with its quiz scene for every sightseeing episode", () => {
    const episode = journeyConfig.episodes.find((item) => item.kind === "episode")!;
    const otherCity = landmarks.map((landmark) => landmark.id === episode.landmarkId
      ? { ...landmark, cityId: "other_city" } : landmark);
    expect(() => check(journeyConfig, otherCity)).toThrow(/needs its quiz scene/);
    const noScene = landmarks.map((landmark) => landmark.id === episode.landmarkId
      ? { ...landmark, sceneId: undefined } : landmark);
    expect(() => check(journeyConfig, noScene)).toThrow(/needs its quiz scene/);
  });

  it("rejects the same episode listed twice", () => {
    const journey = structuredClone(journeyConfig);
    journey.episodes.push({ ...journey.episodes[0] });
    expect(() => check(journey)).toThrow(/Duplicate episode ID/);
  });

  it("allows episodes listed in either order", () => {
    const journey = structuredClone(journeyConfig);
    journey.episodes.reverse();
    expect(() => check(journey)).not.toThrow();
  });
});

describe("map conditions and guides (unified event design stage 2b)", () => {
  const finaleOf = (journey: JourneyConfig) => journey.episodes.find((episode) => episode.kind === "city_finale")!;
  const all = { all: [{ sceneDone: "milano_duomo_01" }] };

  it("accepts a finale's when with empty prerequisites, and stops when both are written (check 7)", () => {
    const journey = structuredClone(journeyConfig);
    const finale = finaleOf(journey);
    finale.when = all;
    finale.requiredEpisodeIds = journey.episodes.filter((episode) => episode.kind === "episode").map((episode) => episode.id);
    expect(() => check(journey)).toThrow(/Map condition written twice: episode milano_finale/);
    finale.requiredEpisodeIds = [];
    expect(() => check(journey)).not.toThrow();
    // Without when, the current rule still needs every sightseeing episode.
    delete finale.when;
    expect(() => check(journey)).toThrow(/City finale must require every sightseeing episode/);
  });
});
