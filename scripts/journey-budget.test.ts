import { describe, expect, it } from "vitest";
import { battles, cityContents, dates, episodes, journeyConfig, landmarks, scenes, tours } from "../src/content";
import { encounters } from "../src/content/encounters";
import { insertedScenes } from "../src/domain/encounter";
import { journeys } from "../src/content/journeys";
import { isTourOnlyPlace } from "../src/content/travel-schemas";
import { ECONOMY_LEVELS, startingBudget } from "../src/domain/difficulty";
import { mainPaymentsOf, requiredCitySpend, sceneItemsOf, tourProgression, type ProgressionContent } from "./progression-check";
import { onlyJourneys } from "./journey-pack";

// AGENTS.md: 「いちばん安く回れば本筋を最後まで遊べることは、テストで守る」, at every difficulty (the tightest's budget). For every published journey of the last content:build
// (the sample too after content:build -- --with-sample), the journey's budget covers what its cities' finales require at the least,
// counted by the money warning's own function (requiredCitySpend: each required main part at its cheapest fares and admission, a
// tour-only place at its tour's cheapest offer, and the main parts' # on_done: payments). Money a scene gives is not counted.
// Running short by playing the dearest way is part of the trip and is not checked here (the balance report shows it).
// DREAMSCAPE_JOURNEYS (journey IDs, comma-separated) checks only those (`npm run journey:pack`: scripts/journey-pack.ts).

const content: ProgressionContent = {
  journeys, episodes, storyBattles: journeyConfig.storyBattles, battles, landmarks, encounters: insertedScenes(), items: encounters.items, dates,
  sceneItems: sceneItemsOf(scenes),
  travel: Object.values(cityContents).map(({ city, travel, travelSettings }) => ({ cityId: city.id, hotelPlaceId: travelSettings.hotelPlaceId,
    initialBudget: travelSettings.initialBudget, events: travel.events, routes: travel.routes,
    tourOnlyPlaceIds: travel.places.filter((place) => isTourOnlyPlace(place)).map((place) => place.id) })),
  tours: tours.map(tourProgression),
  mainPayments: mainPaymentsOf(scenes, { episodes, storyBattles: journeyConfig.storyBattles, battles }),
};

describe("journey budgets", () => {
  it("let every published journey's main story be played to the end at the cheapest fares", () => {
    const available = onlyJourneys(journeys.filter((journey) => journey.status === "available"));
    expect(available.length).toBeGreaterThan(0);
    const rows = available.map((journey) => {
      // The journey's budget, or its first city's (the same start as the progression check's), at the tightest difficulty
      // (2026-11-19: 「いちばんきびしい段階でも、いちばん安く回れば本筋を最後まで遊べる」).
      const written = journey.initialBudget ?? cityContents[journey.cities[0].id]?.travelSettings.initialBudget ?? 0;
      const budget = ECONOMY_LEVELS.map((level) => startingBudget(written, level)).reduce((low, value) => Math.min(low, value));
      const spend = journey.cities.map((city) => ({ cityId: city.id, money: requiredCitySpend(content, city.id).money }));
      return { journeyId: journey.id, budget, spend, total: spend.reduce((sum, city) => sum + city.money, 0) };
    });
    console.log(rows.map((row) => `${row.journeyId}: ${row.spend.map((city) => `${city.cityId} ${city.money}`).join(", ")}; ` +
      `total ${row.total}, budget ${row.budget}`).join("\n"));
    expect(rows.filter((row) => row.total > row.budget).map((row) =>
      `${row.journeyId}: the main story needs ${row.total} at the cheapest fares, more than the budget ${row.budget}`)).toEqual([]);
  });
});
