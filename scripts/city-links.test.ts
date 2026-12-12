import { readFileSync } from "node:fs";
import { describe, expect, it } from "vitest";
import { journeyCatalogSchema } from "../src/content/journey-catalog";
import { citySchema } from "../src/content/schemas";
import { validateCityLinks } from "./city-links";

// The round trip's links (roundTripCityId, 行き来できる都市, 2026-11-29), on copies of Milan's city file in a fictional journey.

const milan = citySchema.parse(JSON.parse(readFileSync("journeys/milano/content/cities/milano/milano.data.json", "utf8")).city);
const city = (id: string, extra: Partial<typeof milan> = {}) => ({ ...milan, id, nextCityId: undefined, ...extra });
const catalog = (ids: string[]) => journeyCatalogSchema.parse({ schemaVersion: 1, journeys: [{
  id: "trip", nameJa: "旅", status: "preparing", cities: ids.map((id) => ({ id, nameJa: id })),
  currency: { code: "EUR", symbol: "€", unitJa: "ユーロ", unit: "whole" }, intercityModes: [], transportModes: [] }] });

describe("round-trip links", () => {
  it("accept a round trip to another city of the journey, and refuse the links it cannot have", () => {
    const ids = ["hub", "side", "other"];
    const check = (...cities: ReturnType<typeof city>[]) => () => validateCityLinks(cities, catalog(ids));
    expect(check(city("hub", { roundTripCityId: "side" }), city("side"), city("other"))).not.toThrow();
    expect(check(city("hub", { roundTripCityId: "hub" }), city("side"))).toThrow("同じ旅行編のほかの都市にします: hub/hub");
    expect(check(city("hub", { roundTripCityId: "far" }), city("side"))).toThrow("同じ旅行編のほかの都市にします: hub/far");
    expect(check(city("hub", { roundTripCityId: "side", nextCityId: "side" }), city("side"))).toThrow("次の都市（nextCityId）を書けません");
    expect(check(city("hub", { roundTripCityId: "side" }), city("side", { nextCityId: "other" }), city("other"))).toThrow("次の都市（nextCityId）を書けません");
    expect(check(city("hub", { roundTripCityId: "side" }), city("side", { roundTripCityId: "other" }), city("other"))).toThrow("自分でも roundTripCityId を持っています");
    expect(check(city("hub", { roundTripCityId: "side" }), city("side"), city("other", { roundTripCityId: "side" }))).toThrow("ほかの都市から行けません: hub/side（other）");
  });
});
