import { describe, expect, it } from "vitest";
import { getCityContent } from "../../../src/content";
import { getJourney } from "../../../src/content/journeys";
import { requiredCitySpend } from "../../../scripts/progression-check";
import { runtimeProgressionContent } from "../../../tests/fixtures/progression-content";

// エジプト編's budget (a game value of the city data, 2026-11-29; the balance pass may change it) covers what both cities' finales
// require at the least (each required main part at its cheapest fares and admission, the tour's Dahshur at its cheapest offer when it is among them), and the
// sleeper train both ways at its cheapest paid fare (the night seats, chosen in the departure scenes; a free seat comes only
// when no fare can be paid). Cairo's finale waits for Luxor's clear, so both cities are required.

const journey = getJourney("egypt")!;
const content = runtimeProgressionContent();

/** The night seats for two, one way (the cheapest fare of eg_cairo_depart.ink and eg_luxor_depart.ink; research B3). */
const NIGHT_SEATS = 8080;

describe("エジプト編 budget", () => {
  it("covers both cities' required main parts and the train both ways at the night seats", () => {
    expect(getCityContent("cairo").city.roundTripCityId).toBe("luxor");
    const spend = Object.fromEntries(journey.cities.map((city) => [city.id, requiredCitySpend(content, city.id)]));
    // Cairo's finale needs the Sphinx and three more of its main parts (its when), the cheapest of them counted.
    expect(spend.cairo.eventIds).toContain("eg_cairo_main_great_sphinx_battle");
    const total = Object.values(spend).reduce((sum, city) => sum + city.money, 0) + 2 * NIGHT_SEATS;
    expect(journey.initialBudget!).toBeGreaterThanOrEqual(total);
    console.log(`エジプト編 required spend: ${journey.cities.map((city) => `${city.id} EGP ${spend[city.id].money}`).join(", ")}; ` +
      `train EGP ${2 * NIGHT_SEATS}; total EGP ${total}; budget EGP ${journey.initialBudget}`);
  });
});
