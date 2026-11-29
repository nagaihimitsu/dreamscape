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
const storyBattles = allJourneyConfig.storyBattles.filter((entry) => {
  const battle = battles.find((battle) => battle.id === entry.battleId);
  return landmarks.some((landmark) => landmark.id === battle?.landmarkId && landmark.cityId === city.id);
});
const journeyConfig: JourneyConfig = { ...allJourneyConfig, episodes, storyBattles };

function check(journey: JourneyConfig) {
  validateJourney(journey, city, landmarks, battles);
}

describe("story battle references in the journey", () => {
  it("accepts the published route", () => {
    expect(() => check(journeyConfig)).not.toThrow();
  });

  it("does not accept a special battle with a landmark belonging to another city", () => {
    const journey = structuredClone(journeyConfig);
    const battle = battles.find((item) => item.id === journey.storyBattles[0].battleId)!;
    const otherCityLandmarks = landmarks.map((landmark) => landmark.id === battle.landmarkId
      ? { ...landmark, cityId: "other_city" } : landmark);
    expect(() => validateJourney(journey, city, otherCityLandmarks, battles))
      .toThrow(/Invalid story battle/);
  });

  it.each([
    ["unknown battle", "missing_battle"],
    ["normal A battle", "milano_last_supper_01"],
  ] as const)("rejects an %s", (_label, value) => {
    const journey = structuredClone(journeyConfig);
    journey.storyBattles[0].battleId = value;
    expect(() => check(journey)).toThrow(/Invalid story battle/);
  });

  it("rejects the same battle listed twice", () => {
    const journey = structuredClone(journeyConfig);
    journey.storyBattles.push({ ...journey.storyBattles[0] });
    expect(() => check(journey)).toThrow("Duplicate story battle");
  });

  it("rejects an unknown story battle prerequisite", () => {
    const journey = structuredClone(journeyConfig);
    journey.storyBattles[0].requiredEpisodeIds = ["missing_episode"];
    expect(() => check(journey)).toThrow("Unknown story battle prerequisite");
  });

  it("allows encounters listed in either order", () => {
    const journey = structuredClone(journeyConfig);
    journey.storyBattles.reverse();
    expect(() => check(journey)).not.toThrow();
  });

  it("rejects a finale as special battle prerequisite", () => {
    const journey = structuredClone(journeyConfig);
    journey.storyBattles[0].requiredEpisodeIds = ["milano_finale"];
    expect(() => check(journey)).toThrow("Unknown story battle prerequisite");
  });

});

describe("map conditions and guides (unified event design stage 2b)", () => {
  const finaleOf = (journey: JourneyConfig) => journey.episodes.find((episode) => episode.kind === "city_finale")!;
  const all = { all: [{ battlePlayed: "milano_duomo_01" }] };

  it("accepts a finale's when with empty prerequisites, and stops when both are written (check 7)", () => {
    const journey = structuredClone(journeyConfig);
    const finale = finaleOf(journey);
    finale.when = all;
    expect(() => check(journey)).toThrow(/Map condition written twice: episode milano_finale/);
    finale.requiredEpisodeIds = [];
    expect(() => check(journey)).not.toThrow();
    // Without when, the current rule still needs every sightseeing episode.
    delete finale.when;
    expect(() => check(journey)).toThrow(/City finale must require every sightseeing episode/);
  });

  it("stops a special battle with both when and prerequisites", () => {
    const journey = structuredClone(journeyConfig);
    journey.storyBattles[0].when = all;
    journey.storyBattles[0].requiredEpisodeIds = [journey.episodes[0].id];
    expect(() => check(journey)).toThrow(/Map condition written twice: story battle/);
    journey.storyBattles[0].requiredEpisodeIds = [];
    expect(() => check(journey)).not.toThrow();
  });
});
