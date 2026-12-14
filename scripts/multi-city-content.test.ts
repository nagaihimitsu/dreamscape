import { afterEach, beforeEach, describe, expect, it } from "vitest";
import { mkdir, mkdtemp, readFile, rm, writeFile } from "node:fs/promises";
import { tmpdir } from "node:os";
import path from "node:path";
import { buildContent } from "./content-pipeline";
import { validateCityLinks } from "./city-links";
import { readJourneyCatalog, readJourneyManifests } from "./content-sources";
import { citySchema } from "../src/content/schemas";
import { blocksToDataFiles, cityDataFile, placeKnot, prepareContentFixture, readCatalogPart, remakeContentFixture, readCitySection, storySourceFile, writeCatalogPart, writeCitySection } from "../src/content/test-fixtures";

let root: string;
const prefix = (id: string) => `test_${id}`;
async function read(relative: string): Promise<any> {
  return JSON.parse(await readFile(path.join(root, relative), "utf8"));
}
async function write(relative: string, value: unknown): Promise<void> {
  await writeFile(path.join(root, relative), JSON.stringify(value));
}
/** Each journey registers its cities in its own manifest. */
const manifest = (journeyId: string) => `journeys/${journeyId}/content/manifest.json`;
/** Milan's folder; the fictional cities below join Milan's journey and live there too. */
const mi = "journeys/milano/content";
/** A section of a city's data file in Milan's folder (a fictional city's file is made when written). */
const citySection = (cityId: string, section: string) => readCitySection(path.join(root, mi), cityId, section);
const setCitySection = (cityId: string, section: string, value: unknown) => writeCitySection(path.join(root, mi), cityId, section, value);
/** Milan's part of a catalog in its city's data file (a city's entries are there: docs/16 stage 4c-1). */
const catalog = (kind: Parameters<typeof readCatalogPart>[1]) => readCatalogPart(cityDataFile(path.join(root, mi), "milano"), kind);
const setCatalog = (kind: Parameters<typeof readCatalogPart>[1], value: unknown) => writeCatalogPart(cityDataFile(path.join(root, mi), "milano"), kind, value);

/**
 * Milan's transit ledger for a fictional city of Milan's journey: Milan declares its modes,
 * so every city of the journey needs one (content:build). The decisions of the copied places
 * are kept, with the places renamed.
 */
async function copyTransitLedger(cityId: string, rename: (placeId: string) => string | undefined) {
  const ledger = await citySection("milano", "transit");
  const decisions = ledger.decisions.filter((decision: any) => rename(decision.fromPlaceId) && rename(decision.toPlaceId))
    .map((decision: any) => ({ ...decision, fromPlaceId: rename(decision.fromPlaceId), toPlaceId: rename(decision.toPlaceId) }));
  await setCitySection(cityId, "transit", { ...ledger, cityId, decisions });
}

/** A fictional, isolated second city reuses fixture artwork and Ink. */
async function addSecondCity() {
  const milan = await citySection("milano", "city");
  const second = { ...milan, id: "test_city", nameJa: "試験都市", nextCityId: undefined,
    landmarkIdsPlanned: [prefix("milano_duomo")] };
  milan.nextCityId = second.id;
  await setCitySection("milano", "city", milan);
  await setCitySection(second.id, "city", second);
  const milanJourney = await read(manifest("milano"));
  milanJourney.cities.push({ id: second.id, nameJa: second.nameJa });
  await write(manifest("milano"), milanJourney);

  // The copied city's map scenes (docs/17 stage 3c-1: a map event's ID is its scene's): the Duomo's scene and the finale's.
  const mapSceneIds = ["mi_milano_duomo_01", "mi_milano_city_boss_01"];
  const MODULE_KNOTS = ["observe", "reasoning"];

  const tourism = await catalog("tourism/catalog.json");
  const landmark = tourism.landmarks.find((item: any) => item.id === "milano_duomo");
  // The observation (docs/17 stage 3c-2: it names no scene; the copied Duomo's scene opens it by its # observe:).
  tourism.landmarks.push({ ...landmark, id: prefix(landmark.id), cityId: second.id, clueIds: landmark.clueIds.map(prefix) });
  tourism.clues.push(...tourism.clues.filter((clue: any) => clue.landmarkId === landmark.id)
    .map((clue: any) => ({ ...clue, id: prefix(clue.id), landmarkId: prefix(clue.landmarkId),
      factId: prefix(clue.factId), relatedQuestionIds: clue.relatedQuestionIds.map(prefix) })));
  await setCatalog("tourism/catalog.json", tourism);

  // The copied city's scenes (docs/17 stage 2): the landmark's scene, the finale's, and the scenes their # then: goes on to
  // (the epilogue, which clears the city). Each is its knot copied, renamed, into the copied city's own place file; the quiz
  // blocks' questions are renamed, and their sources go to the copied city's data file under the new IDs. The copied finale
  // waits for the copied Duomo's scene only (its # when: names Milan's scenes).
  const milanSources = await citySection("milano", "sources");
  const sources: Record<string, unknown> = {};
  const knots: string[] = [];
  const queue: string[] = [...mapSceneIds];
  for (const knot of queue) {
    const text = placeKnot(await readFile(path.join(root, storySourceFile(knot)), "utf8"), knot).text;
    for (const [, next] of text.matchAll(/^# then: ([a-z][a-z0-9_]*)$/gmu)) if (!queue.includes(next)) queue.push(next);
    // The knots a scene calls (its guide, docs/17 stage 3b), but the game's own (modules.ink: the observation and the reasoning).
    for (const [, next] of text.matchAll(/^-> ([a-z][a-z0-9_]*) ->$/gmu)) if (!MODULE_KNOTS.includes(next) && !queue.includes(next)) queue.push(next);
    const when = knot === "mi_milano_city_boss_01" ? `# when: done ${prefix("mi_milano_duomo_01")}\n` : "";
    knots.push(text.replace(`=== ${knot} ===`, `=== ${prefix(knot)} ===`)
      .replace(/^# when: .*\n/gmu, "").replace(/^# scene\n/mu, `# scene\n${when}`)
      .replace(/^# then: ([a-z][a-z0-9_]*)$/gmu, (_, next: string) => `# then: ${prefix(next)}`)
      .replace(/^# observe: ([a-z][a-z0-9_]*)$/gmu, (_, observation: string) => `# observe: ${prefix(observation)}`)
      .replace(/^-> ([a-z][a-z0-9_]*) ->$/gmu, (call, next: string) => (MODULE_KNOTS.includes(next) ? call : `-> ${prefix(next)} ->`))
      .replace(/^(\s*::: quiz )(\S+)$/gmu, (_, open: string, id: string) => {
        sources[prefix(id)] = milanSources[id];
        return `${open}${prefix(id)}`;
      }));
  }
  await mkdir(path.join(root, mi, "cities", second.id), { recursive: true });
  await writeFile(path.join(root, mi, "cities", second.id, `${second.id}_scenes.ink`), `INCLUDE modules.ink\n-> DONE\n\n${knots.join("\n")}`);
  await setCitySection(second.id, "sources", sources);

  const originalTravel = await citySection("milano", "travel");
  const placeIds = ["milano_hotel", "milano_duomo"];
  const places = originalTravel.places.filter((place: any) => placeIds.includes(place.id)).map((place: any) => ({
    ...place, id: prefix(place.id), cityId: second.id,
    landmarkIds: place.id === "milano_duomo" ? [prefix("milano_duomo")] : [],
  }));
  const routes = originalTravel.routes.filter((route: any) => placeIds.includes(route.fromPlaceId) && placeIds.includes(route.toPlaceId))
    .map((route: any) => ({ ...route, fromPlaceId: prefix(route.fromPlaceId), toPlaceId: prefix(route.toPlaceId) }));
  const events = originalTravel.events.filter((event: any) => mapSceneIds.includes(event.id))
    .map((event: any) => ({ ...event, id: prefix(event.id), cityId: second.id, placeId: prefix("milano_duomo") }));
  await setCitySection(second.id, "travel", { cityId: second.id, places, routes, events });
  const settings = await citySection("milano", "travelSettings");
  await setCitySection(second.id, "travelSettings", { ...settings, hotelPlaceId: prefix("milano_hotel") });
  await copyTransitLedger(second.id, (placeId) => placeIds.includes(placeId) ? prefix(placeId) : undefined);
}

beforeEach(async () => {
  root = await mkdtemp(path.join(tmpdir(), "dreamscape-multicity-"));
  await prepareContentFixture(root, { journeys: ["milano"] });
  // These tests copy and change Milan's entries in its data file: its registration blocks go there first.
  await blocksToDataFiles(root, mi);
});
afterEach(async () => { await rm(root, { recursive: true, force: true }); });

describe("multi-city content build", () => {
  it("accepts a published city with an unfinished registered successor", async () => {
    const milano = await citySection("milano", "city");
    const successor = { ...milano, id: "future_city", nameJa: "準備中の都市", productionStatus: "prototype", landmarkIdsPlanned: [] };
    milano.nextCityId = successor.id;
    await setCitySection("milano", "city", milano);
    await setCitySection(successor.id, "city", successor);
    const milanJourney = await read(manifest("milano"));
    milanJourney.cities.push({ id: successor.id, nameJa: successor.nameJa });
    await write(manifest("milano"), milanJourney);
    const travel = await citySection("milano", "travel");
    travel.cityId = successor.id;
    travel.places = travel.places.map((place: any) => ({ ...place, id: `future_${place.id}`, cityId: successor.id, landmarkIds: [] }));
    travel.routes = travel.routes.map((route: any) => ({ ...route, fromPlaceId: `future_${route.fromPlaceId}`, toPlaceId: `future_${route.toPlaceId}` }));
    travel.events = [];
    await setCitySection(successor.id, "travel", travel);
    const settings = await citySection("milano", "travelSettings");
    settings.hotelPlaceId = `future_${settings.hotelPlaceId}`;
    await setCitySection(successor.id, "travelSettings", settings);
    await copyTransitLedger(successor.id, (placeId) => `future_${placeId}`);
    await expect(buildContent(root, false)).resolves.toBeDefined();
  });

  it("builds two registered cities with independent content and travel", async () => {
    await addSecondCity();
    const milanJourney = await read(manifest("milano"));
    milanJourney.cities.push({ id: "future_city", nameJa: "予定都市" });
    await write(manifest("milano"), milanJourney);
    const result = await buildContent(root, false);
    expect(result.scenes.scenes.some((scene) => scene.cityId === "test_city")).toBe(true);
    expect(result.tourism.landmarks.some((landmark) => landmark.cityId === "test_city")).toBe(true);
  });

  it("rejects an unregistered or cyclic next city", async () => {
    const city = await citySection("milano", "city");
    city.nextCityId = "unknown_city";
    await setCitySection("milano", "city", city);
    await expect(buildContent(root, false)).rejects.toThrow(/Unknown or incomplete next city/);
    city.nextCityId = "milano";
    await setCitySection("milano", "city", city);
    await expect(buildContent(root, false)).rejects.toThrow(/Cyclic city route/);
  });

  it("rejects a departure to a city belonging to another journey", async () => {
    // India's journey too (the fixture of the other tests has Milan's only).
    await remakeContentFixture(root, { journeys: ["golden_triangle", "milano"] });
    await blocksToDataFiles(root, mi);
    await addSecondCity();
    const milano = await read(manifest("milano"));
    const india = await read(manifest("golden_triangle"));
    india.cities.push(milano.cities.pop());
    await write(manifest("milano"), milano);
    await write(manifest("golden_triangle"), india);
    // The city's files stay in Milan's folder, so the ownership check stops the build first …
    await expect(buildContent(root, false)).rejects.toThrow(
      "City file outside its journey: journeys/milano/content/cities/test_city/test_city.data.json (test_city is not listed in journeys/milano/content/manifest.json)");
    // … and the city links reject the departure to another journey on their own as well.
    const cities = [await citySection("milano", "city"), await citySection("test_city", "city")].map((city) => citySchema.parse(city));
    expect(() => validateCityLinks(cities, readJourneyCatalog(root))).toThrow("Next city is outside the journey order: milano/test_city");
  });

  it("rejects a departure that skips a planned city", async () => {
    // Milan is preparing here: India's journey too, as the available one (the fixture of the other tests has Milan's only).
    await remakeContentFixture(root, { journeys: ["golden_triangle", "milano"] });
    await blocksToDataFiles(root, mi);
    await addSecondCity();
    const milanJourney = await read(manifest("milano"));
    milanJourney.cities.splice(1, 0, { id: "planned_city", nameJa: "予定都市" });
    milanJourney.status = "preparing";
    await write(manifest("milano"), milanJourney);
    await expect(buildContent(root, false)).rejects.toThrow(/Next city is outside the journey order/);
  });

  it("requires an available journey to open the title screen with", async () => {
    // Every available journey of the repository's data, whichever journey folders there are.
    const available = readJourneyManifests(root).filter((item) => item.data.status === "available");
    for (const item of available) await writeFile(item.file, JSON.stringify({ ...item.data, status: "preparing" }));
    await expect(buildContent(root, false)).rejects.toThrow(
      'No available journey: at least one journeys/<journeyId>/content/manifest.json needs "status": "available"');
  });

  it("checks the city's lodging setting against the journey plan", async () => {
    const milanJourney = await read(manifest("milano"));
    milanJourney.cityPlan = {
      lodgingCost: 0, mainTourismCount: 4, dateCount: 6,
    };
    await write(manifest("milano"), milanJourney);
    await expect(buildContent(root, false)).rejects.toThrow(/City lodging cost does not match journey plan: milano/);
  });

  it("rejects duplicate place IDs across cities", async () => {
    await addSecondCity();
    const travel = await citySection("test_city", "travel");
    travel.places.find((place: any) => place.id === "test_milano_hotel").id = "milano_hotel";
    travel.routes.forEach((route: any) => {
      if (route.fromPlaceId === "test_milano_hotel") route.fromPlaceId = "milano_hotel";
      if (route.toPlaceId === "test_milano_hotel") route.toPlaceId = "milano_hotel";
    });
    await setCitySection("test_city", "travel", travel);
    await expect(buildContent(root, false)).rejects.toThrow(/Duplicate travel place ID/);
  });

  it("rejects a landmark assigned to the wrong city", async () => {
    await addSecondCity();
    const tourism = await catalog("tourism/catalog.json");
    tourism.landmarks.find((landmark: any) => landmark.id === "test_milano_duomo").cityId = "milano";
    await setCatalog("tourism/catalog.json", tourism);
    await expect(buildContent(root, false)).rejects.toThrow(/Unknown tourism city\/landmark/);
  });
});
