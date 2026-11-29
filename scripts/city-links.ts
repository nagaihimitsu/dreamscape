import type { journeyCatalogSchema } from "../src/content/journey-catalog";
import type { citySchema } from "../src/content/schemas";

/** Validate authored city links separately from content completion. */
export function validateCityLinks(cities: Array<ReturnType<typeof citySchema.parse>>, journeyCatalog: ReturnType<typeof journeyCatalogSchema.parse>) {
  for (const current of cities) {
    const seen = new Set<string>();
    let next: typeof current | undefined = current;
    while (next) {
      if (seen.has(next.id)) throw new Error(`Cyclic city route: ${next.id}`);
      seen.add(next.id);
      if (!next.nextCityId) break;
      const following = cities.find((item) => item.id === next!.nextCityId);
      const owner = journeyCatalog.journeys.find((item) => item.cities.some((planned) => planned.id === next!.id));
      const index = owner?.cities.findIndex((planned) => planned.id === next!.id) ?? -1;
      const plannedNext = following?.productionStatus === "prototype" && owner?.cities[index + 1]?.id === following.id;
      if (!following || (following.productionStatus !== "complete" && !plannedNext)) throw new Error(`Unknown or incomplete next city: ${next.nextCityId}`);
      next = following;
    }
  }
  for (const current of cities) {
    const owner = journeyCatalog.journeys.find((item) => item.cities.some((planned) => planned.id === current.id));
    if (!owner) throw new Error(`City has no journey: ${current.id}`);
    validateRoundTrip(current, cities, owner);
    if (current.nextCityId) {
      const index = owner.cities.findIndex((planned) => planned.id === current.id);
      if (owner.cities[index + 1]?.id !== current.nextCityId)
        throw new Error(`Next city is outside the journey order: ${current.id}/${current.nextCityId}`);
    }
  }
}

type City = ReturnType<typeof citySchema.parse>;
type JourneyEntry = ReturnType<typeof journeyCatalogSchema.parse>["journeys"][number];
/**
 * A round trip (roundTripCityId, 行き来できる都市): to another city of the same journey that no other city goes to,
 * between two cities with no next city (a city is left one way only: the round trip, or the departure to the next city).
 */
function validateRoundTrip(current: City, cities: City[], owner: JourneyEntry) {
  const sideId = current.roundTripCityId;
  if (!sideId) return;
  const where = `${current.id}/${sideId}`;
  const side = cities.find((item) => item.id === sideId);
  if (sideId === current.id || !owner.cities.some((planned) => planned.id === sideId) || !side)
    throw new Error(`行き来できる都市（roundTripCityId）は、同じ旅行編のほかの都市にします: ${where}`);
  if (current.nextCityId || side.nextCityId)
    throw new Error(`行き来する2つの都市には、次の都市（nextCityId）を書けません（行き来と次の都市への出発を両方持つ都市は、まだ作れません）: ${where}`);
  if (side.roundTripCityId)
    throw new Error(`行き来できる都市（roundTripCityId）に書いた都市が、自分でも roundTripCityId を持っています（戻る都市にだけ書きます）: ${where}`);
  const others = cities.filter((item) => item.id !== current.id && (item.roundTripCityId === sideId || item.nextCityId === sideId));
  if (others.length) throw new Error(`行き来できる都市へは、ほかの都市から行けません: ${where}（${others.map((item) => item.id).join(", ")}）`);
}
