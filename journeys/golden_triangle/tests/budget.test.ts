import { describe, expect, it } from "vitest";
import { tours } from "../../../src/content";
import { getJourney } from "../../../src/content/journeys";
import { requiredCitySpend } from "../../../scripts/progression-check";
import { runtimeProgressionContent } from "../../../tests/fixtures/progression-content";
import { journeyBalance } from "../../../scripts/journey-balance";
import { balanceInputs } from "../../../scripts/journey-balance-input";

// The Golden Triangle's budget covers what its cities' finales require at the least (tour decision 10), counted by the money
// warning's own function (requiredCitySpend: each required main part at its cheapest fares and admission, the main parts'
// # on_done: payments, and Fatehpur Sikri at its tour's cheapest offer without a condition, admission included).

const journey = getJourney("golden_triangle")!;
const content = runtimeProgressionContent();

describe("Golden Triangle budget", () => {
  it("covers every city's required main parts, Fatehpur Sikri at its tour's shared-car price", () => {
    const spend = Object.fromEntries(journey.cities.map((city) => [city.id, requiredCitySpend(content, city.id)]));
    expect(spend.agra.eventIds).toContain("gt_agra_main_fatehpur_sikri_battle");
    // The tour's cheapest offer without a condition is the booking website's shared car (₹2,400 for two, the admission included;
    // 2026-11-26: the inn's desk adds a guide, Vinod's own car needs meeting him first).
    const shared = tours.find((tour) => tour.id === "gt_agra_tour_fatehpur_sikri")!.offers.find((offer) => offer.id === "web")!;
    // The same check with the tour's offers free: the difference is what the tour is counted at (a check without the tour would
    // never show Fatehpur Sikri, a tour-only place, and so find no way to clear Agra).
    const freeTour = content.tours!.map((tour) => tour.id === "gt_agra_tour_fatehpur_sikri"
      ? { ...tour, offers: tour.offers.map((offer) => ({ ...offer, price: 0 })) } : tour);
    const withoutTour = requiredCitySpend({ ...content, tours: freeTour }, "agra");
    expect(withoutTour.eventIds).toEqual(spend.agra.eventIds);
    expect(spend.agra.money - withoutTour.money).toBe(shared.price);
    // The battles' # on_done: payments are counted (Jama Masjid ₹300, Amber Fort ₹900 and ₹300).
    expect(content.mainPayments).toMatchObject({ gt_delhi_main_jama_masjid_battle: 300, gt_jaipur_main_amber_fort_battle: 1200 });
    const total = Object.values(spend).reduce((sum, city) => sum + city.money, 0);
    expect(journey.initialBudget!).toBeGreaterThanOrEqual(total);
    console.log(`Golden Triangle required spend: ${journey.cities.map((city) => `${city.id} ₹${spend[city.id].money}`).join(", ")}; total ₹${total}; ` +
      `budget ₹${journey.initialBudget}`);
  });

  // Clearing does not depend on money (user decision 2026-12-03, ₹60,000 ≈ ¥100,000): even the dearest way (an
  // auto-rickshaw wherever one runs, every optional payment) fits the standard budget. The balance report counts it
  // (npm run balance:report; a second admission to a place is not counted).
  it("lets everything be played even at the dearest fares within the budget", () => {
    const [input] = balanceInputs(process.cwd(), "golden_triangle");
    const report = journeyBalance(input);
    expect(report.budget).toBe(journey.initialBudget);
    expect(report.spend.min).toBeLessThanOrEqual(journey.initialBudget!);
    expect(report.spend.max).toBeLessThanOrEqual(journey.initialBudget!);
    console.log(`Golden Triangle full play: ₹${report.spend.min}–₹${report.spend.max}; budget ₹${journey.initialBudget}`);
  });
});
