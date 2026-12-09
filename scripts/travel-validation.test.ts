import { describe, expect, it } from "vitest";
import travelData from "../src/content/generated/content/travel/milano.json";
import settingsData from "../src/content/generated/content/travel/milano-settings.json";
import presentationData from "../src/content/generated/content/romance/presentation.json";
import tourismData from "../src/content/generated/content/tourism/catalog.json";
import { travelCatalogSchema, travelSettingsSchema } from "../src/content/travel-schemas";
import { presentationSchema } from "../src/content/schemas";
import { tourismCatalogSchema } from "../src/content/tourism-schemas";
import { validateTravelContent } from "./travel-validation";
import { planTravelEvent } from "../src/domain/travel";
import { scenes } from "../src/content";

const travel = travelCatalogSchema.parse(travelData);
const settings = travelSettingsSchema.parse(settingsData);
// The city's scenes the map starts (docs/17 stage 2b; the landmarks' scenes, docs/17 stages 2c-2, 3c-1; the dates, stage 4b): plain
// scenes without # at:, as content:build reads them.
const sceneIds = scenes.filter((scene) => scene.kind === "scene" && scene.cityId === travel.cityId && !scene.at?.length).map((scene) => scene.id);
const backgrounds = presentationSchema.parse(presentationData).backgrounds;
const landmarks = tourismCatalogSchema.parse(tourismData).landmarks;
const validate = (data = travel, hotel = settings.hotelPlaceId) =>
  validateTravelContent(data, { hotelPlaceId: hotel }, "milano", landmarks, backgrounds, { sceneIds });

describe("Milan travel data references", () => {
  it("covers the existing events, backgrounds and all directed walking pairs", () => {
    expect(() => validate()).not.toThrow();
  });

  it("requires a city's story background to be a registered background", () => {
    const check = (storyBackgroundId: string) => validateTravelContent(travel, { hotelPlaceId: settings.hotelPlaceId, storyBackgroundId },
      "milano", landmarks, backgrounds, { sceneIds });
    expect(() => check(settings.storyBackgroundId!)).not.toThrow();
    expect(() => check("missing_background")).toThrow("Unknown travel story background: milano/missing_background");
  });

  it("offers every event a feasible time starting at the hotel", () => {
    for (const event of travel.events) {
      const place = travel.places.find((candidate) => candidate.id === event.placeId)!;
      const outbound = travel.routes.find((route) => route.fromPlaceId === settings.hotelPlaceId && route.toPlaceId === event.placeId && route.mode === "walk")!;
      const home = travel.routes.find((route) => route.fromPlaceId === event.placeId && route.toPlaceId === settings.hotelPlaceId && route.mode === "walk")!;
      const possible = Array.from({ length: 21 * 60 - 9 * 60 }, (_, offset) => 9 * 60 + offset).some((minute) =>
        planTravelEvent({ day: 1, minute, currentPlaceId: settings.hotelPlaceId, hotelPlaceId: settings.hotelPlaceId, travelBudget: 0 }, event, outbound, home, place).ok);
      expect(possible, event.id).toBe(true);
    }
  });

  it("accepts a paid return in place of a missing walk and reserves its fare", () => {
    const original = travel.routes.find((route) => route.fromPlaceId === "p_duomo" && route.toPlaceId === "p_hotel" && route.mode === "walk")!;
    const taxi = { ...original, mode: "taxi" as const, cost: 10 };
    const routes = travel.routes.filter((route) => route !== original).concat(taxi);
    expect(() => validate({ ...travel, routes })).not.toThrow();
    const event = travel.events.find((candidate) => candidate.placeId === "p_duomo")!;
    const place = travel.places.find((candidate) => candidate.id === event.placeId)!;
    const outbound = routes.find((route) => route.fromPlaceId === "p_hotel" && route.toPlaceId === "p_duomo" && route.mode === "walk")!;
    const state = { day: 1, minute: 9 * 60, currentPlaceId: "p_hotel", hotelPlaceId: "p_hotel", travelBudget: 9 };
    expect(planTravelEvent(state, event, outbound, taxi, place)).toEqual({ ok: false, reason: "budget" });
    expect(planTravelEvent({ ...state, travelBudget: 10 }, event, outbound, taxi, place).ok).toBe(true);
  });

  it("requires a usable route in each direction without inventing a reverse route", () => {
    const routes = travel.routes.filter((route) => !(route.fromPlaceId === "p_duomo" && route.toPlaceId === "p_hotel" && route.mode === "walk"));
    expect(() => validate({ ...travel, routes })).toThrow(/Missing usable directed route: p_duomo\/p_hotel/);
    const walk = travel.routes.find((route) => route.fromPlaceId === "p_duomo" && route.toPlaceId === "p_hotel" && route.mode === "walk")!;
    expect(() => validate({ ...travel, routes: [...routes, { ...walk, mode: "taxi", cost: 10, minutes: 12 * 60 }] }))
      .toThrow(/Missing usable directed route: p_duomo\/p_hotel/);
    // A rental mode is an extra way: a pair reached only by it is missing for a party that has not rented.
    const rentalOnly = [...routes, { ...walk, mode: "rental_bicycle", minutes: 5 }];
    expect(() => validateTravelContent({ ...travel, routes: rentalOnly }, { hotelPlaceId: settings.hotelPlaceId }, "milano",
      landmarks, backgrounds, { rentalModeIds: ["rental_bicycle"], sceneIds })).toThrow(/Missing usable directed route: p_duomo\/p_hotel/);
    expect(() => validateTravelContent({ ...travel, routes: rentalOnly }, { hotelPlaceId: settings.hotelPlaceId }, "milano",
      landmarks, backgrounds, { sceneIds })).not.toThrow();
  });

  it("requires the free zero-time route for events at the current place", () => {
    const routes = travel.routes.filter((route) => !(route.fromPlaceId === "p_hotel" && route.toPlaceId === "p_hotel"));
    expect(() => validate({ ...travel, routes })).toThrow(/Missing same-place route: p_hotel/);
  });

  it("allows explicitly pending city content only in an unpublished prototype", () => {
    const original = travel.events.find((event) => event.category === "main")!;
    const pending = { ...original, id: "prototype_pending_main", contentStatus: "pending_content" as const };
    const candidate = { ...travel, events: [...travel.events, pending] };
    expect(() => validate(candidate)).toThrow(/Pending travel event in playable city/);
    const runPrototype = (placeIds: string[]) => validateTravelContent(candidate, settings, "milano",
      landmarks, backgrounds, { allowPendingContent: true, plannedLandmarkIds: placeIds, sceneIds });
    expect(() => runPrototype([original.placeId])).not.toThrow();
    expect(() => runPrototype(["wrong_place"])).toThrow(/Invalid pending main/);
    // A planned date only holds its place (docs/17 stage 4c: no destination).
    const date = travel.events.find((event) => event.category === "date")!;
    const pendingDate = { ...date, id: "prototype_pending_date", contentStatus: "pending_content" as const };
    expect(() => validateTravelContent({ ...travel, events: [...travel.events, pendingDate] }, settings, "milano",
      landmarks, backgrounds, { allowPendingContent: true, sceneIds })).not.toThrow();
    expect(() => validate({ ...candidate, events: [...travel.events, { ...pending, contentStatus: undefined }] }))
      .toThrow("Travel event without its scene (a # scene knot of its ID with no # at:): prototype_pending_main");
  });

  it("rejects a map event without its scene (a date's too: stage 4b), wrong background or hotel", () => {
    const date = travel.events.find((event) => event.category === "date")!;
    expect(sceneIds).toContain(date.id);
    expect(() => validateTravelContent(travel, { hotelPlaceId: settings.hotelPlaceId }, "milano", landmarks, backgrounds,
      { sceneIds: sceneIds.filter((id) => id !== date.id) })).toThrow(`Travel event without its scene (a # scene knot of its ID with no # at:): ${date.id}`);
    const places = travel.places.map((place, index) => index === 0 ? { ...place, backgroundId: "missing" } : place);
    expect(() => validate({ ...travel, places })).toThrow(/Unknown travel background/);
    expect(() => validate(travel, "missing")).toThrow(/Unknown travel hotel/);
  });

  it("keeps a tour-only place out of the map's routes (tour stage 2a): only its same-place walk, and never the hotel", () => {
    const [first, second] = travel.places;
    const tourOnly = { ...travel, places: travel.places.map((place) => (place.id === second.id ? { ...place, access: "tour" as const } : place)) };
    // Its routes to and from the other places are refused; without them every other pair is still checked.
    expect(() => validate(tourOnly)).toThrow(`Route of a tour-only place: milano/${second.id}`);
    const without = { ...tourOnly, routes: tourOnly.routes.filter((route) => (route.fromPlaceId !== second.id && route.toPlaceId !== second.id) ||
      (route.fromPlaceId === route.toPlaceId && route.mode === "walk")) };
    expect(() => validate(without)).not.toThrow();
    expect(() => validate({ ...without, routes: without.routes.filter((route) => !(route.fromPlaceId === second.id && route.toPlaceId === second.id)) }))
      .toThrow(`Missing same-place route: ${second.id}`);
    const tourHotel = { ...travel, places: travel.places.map((place) => (place.id === first.id ? { ...place, access: "tour" as const } : place)) };
    expect(() => validate(tourHotel, first.id)).toThrow("Tour-only hotel: milano");
  });
});
