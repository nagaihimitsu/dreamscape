import { cityContents, dates, landmarks, scenes, tourismClues, tours } from "../../src/content";
import { encounters } from "../../src/content/encounters";
import { journeys } from "../../src/content/journeys";
import { isTourOnlyPlace } from "../../src/content/travel-schemas";
import { insertedScenes } from "../../src/domain/scene";
import {
  clearStartersOf, mainPaymentsOf, mapScenesOf, sceneCountsOf, sceneItemsOf, tourProgression, type ProgressionContent,
} from "../../scripts/progression-check";

/**
 * The content the progression check reads, from the runtime catalogs of every registered city: the same check as content:build's
 * (scripts/content-validation.ts), for the budget tests and the exploration walk. The map scenes (docs/17 stage 3c-1) and where each
 * city's clear comes from are read from the scene list as the build reads them (a journey's scene neither clears nor goes on to a
 * scene that clears, so only the cities' scenes can start a clear).
 */
export function runtimeProgressionContent(): ProgressionContent {
  const cities = Object.values(cityContents);
  const travel = cities.map(({ city, travel: catalog, travelSettings }) => ({ cityId: city.id, hotelPlaceId: travelSettings.hotelPlaceId,
    initialBudget: travelSettings.initialBudget, events: catalog.events, routes: catalog.routes,
    tourOnlyPlaceIds: catalog.places.filter((place) => isTourOnlyPlace(place)).map((place) => place.id) }));
  const mapScenes = mapScenesOf(scenes, travel);
  const cityScenes = scenes.flatMap((scene) => (scene.cityId !== undefined ? [{ ...scene, cityId: scene.cityId }] : []));
  const clearScenes = scenes.filter((scene) => scene.done.clear || scene.options.some((option) => option.clear));
  return {
    // An observation is opened when a scene opens it (`# observe:`; docs/17 stage 3c-2).
    journeys, mapScenes, landmarks: landmarks.map((landmark) => ({ id: landmark.id, cityId: landmark.cityId,
      ...(scenes.some((scene) => scene.observe === landmark.id) ? { opened: true } : {}) })), sceneCounts: sceneCountsOf(scenes),
    roundTrips: cities.flatMap(({ city }) => (city.roundTripCityId ? [{ cityId: city.id, roundTripCityId: city.roundTripCityId }] : [])),
    encounters: insertedScenes(), items: encounters.items, dates,
    travel, tours: tours.map(tourProgression), mainPayments: mainPaymentsOf(scenes, mapScenes),
    clearSceneIds: clearScenes.map((scene) => scene.id),
    clearStarters: clearStartersOf(cityScenes, mapScenes, { travel, dateIds: dates.map((date) => date.id) }),
    sceneItems: sceneItemsOf(scenes), clues: tourismClues,
  };
}
