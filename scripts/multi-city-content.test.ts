import { afterEach, beforeEach, describe, expect, it } from "vitest";
import { mkdir, mkdtemp, readFile, rm, writeFile } from "node:fs/promises";
import { tmpdir } from "node:os";
import path from "node:path";
import { buildContent } from "./content-pipeline";
import { validateCityLinks } from "./city-links";
import { readJourneyCatalog, readJourneyManifests } from "./content-sources";
import { citySchema } from "../src/content/schemas";
import { splitStoryAddress } from "../src/content/story-address";
import { oneSceneBody, placeKnot, prepareContentFixture, readCatalogPart, readCitySection, storySourceFile, writeCatalogPart, writeCitySection } from "../src/content/test-fixtures";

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
/** Milan's part of a catalog (Milan's journey.data.json). */
const catalog = (kind: Parameters<typeof readCatalogPart>[1]) => readCatalogPart(path.join(root, mi, "journey.data.json"), kind);
const setCatalog = (kind: Parameters<typeof readCatalogPart>[1], value: unknown) => writeCatalogPart(path.join(root, mi, "journey.data.json"), kind, value);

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
    landmarkIdsPlanned: [prefix("duomo_milano")] };
  milan.nextCityId = second.id;
  await setCitySection("milano", "city", milan);
  await setCitySection(second.id, "city", second);
  const milanJourney = await read(manifest("milano"));
  milanJourney.cities.push({ id: second.id, nameJa: second.nameJa });
  await write(manifest("milano"), milanJourney);

  const journey = await catalog("progression/journey.json");
  const chosenEpisodes = journey.episodes.filter((episode: any) => ["milano_duomo_episode", "milano_finale"].includes(episode.id));
  journey.episodes.push(...chosenEpisodes.map((episode: any) => ({ ...episode, id: prefix(episode.id),
    cityId: second.id, landmarkId: episode.landmarkId && prefix(episode.landmarkId),
    battleId: prefix(episode.battleId), requiredEpisodeIds: episode.kind === "city_finale" ? [prefix("milano_duomo_episode")] : [] })));
  await setCatalog("progression/journey.json", journey);

  const battles = await catalog("battles/catalog.json");
  const copied = battles.battles.filter((battle: any) => chosenEpisodes.some((episode: any) => episode.battleId === battle.id));
  battles.battles.push(...copied.map((battle: any) => ({ ...battle, id: prefix(battle.id), quizId: prefix(battle.quizId), storyId: `battles/${prefix(battle.id)}`,
    ...(battle.cityId ? { cityId: second.id } : {}), landmarkId: battle.landmarkId && prefix(battle.landmarkId) })));
  await setCatalog("battles/catalog.json", battles);
  // A place file's knot is one battle's scene: each copy gets a one-scene file with the same lines (stories/battles/, readable until stage 4c).
  await mkdir(path.join(root, mi, "stories/battles"), { recursive: true });
  for (const battle of copied) {
    const { storyId, path: knot } = splitStoryAddress(battle.storyId);
    const source = await readFile(path.join(root, storySourceFile(storyId)), "utf8");
    await writeFile(path.join(root, mi, "stories/battles", `${prefix(battle.id)}.ink`), `INCLUDE modules.ink\n${oneSceneBody(placeKnot(source, knot!).text)}`);
  }

  const learning = await catalog("learning/translations.json");
  const quizzes = [];
  for (const name of ["milano_main_duomo_quiz", "milano_finale_quiz"]) {
    const quiz = (await citySection("milano", "quizzes")).find((item: { id: string }) => item.id === name);
    const copy = { ...quiz, id: prefix(quiz.id), ...(quiz.cityId ? { cityId: second.id } : {}),
      landmarkId: quiz.landmarkId && prefix(quiz.landmarkId), questions: quiz.questions.map((question: any) => {
        // The question's translation and those of its other English levels (<question ID>@<level>).
        for (const key of Object.keys(learning.questions))
          if (key === question.id || key.startsWith(`${question.id}@`)) learning.questions[prefix(question.id) + key.slice(question.id.length)] = learning.questions[key];
        return { ...question, id: prefix(question.id) };
      }) };
    quizzes.push(copy);
  }
  await setCitySection(second.id, "quizzes", quizzes);
  await setCatalog("learning/translations.json", learning);

  const tourism = await catalog("tourism/catalog.json");
  const landmark = tourism.landmarks.find((item: any) => item.id === "duomo_milano");
  tourism.landmarks.push({ ...landmark, id: prefix(landmark.id), cityId: second.id,
    battleId: prefix(landmark.battleId), clueIds: landmark.clueIds.map(prefix) });
  tourism.clues.push(...tourism.clues.filter((clue: any) => clue.landmarkId === landmark.id)
    .map((clue: any) => ({ ...clue, id: prefix(clue.id), landmarkId: prefix(clue.landmarkId),
      factId: prefix(clue.factId), relatedQuestionIds: clue.relatedQuestionIds.map(prefix) })));
  await setCatalog("tourism/catalog.json", tourism);

  const originalTravel = await citySection("milano", "travel");
  const placeIds = ["p_hotel", "p_duomo"];
  const places = originalTravel.places.filter((place: any) => placeIds.includes(place.id)).map((place: any) => ({
    ...place, id: prefix(place.id), cityId: second.id,
    landmarkIds: place.id === "p_duomo" ? [prefix("duomo_milano")] : [], destinationIds: [],
  }));
  const routes = originalTravel.routes.filter((route: any) => placeIds.includes(route.fromPlaceId) && placeIds.includes(route.toPlaceId))
    .map((route: any) => ({ ...route, fromPlaceId: prefix(route.fromPlaceId), toPlaceId: prefix(route.toPlaceId) }));
  const events = originalTravel.events.filter((event: any) => chosenEpisodes.some((episode: any) => episode.id === event.id))
    .map((event: any) => ({ ...event, id: prefix(event.id), cityId: second.id, placeId: prefix("p_duomo") }));
  await setCitySection(second.id, "travel", { cityId: second.id, places, routes, events });
  const settings = await citySection("milano", "travelSettings");
  await setCitySection(second.id, "travelSettings", { ...settings, hotelPlaceId: prefix("p_hotel") });
  await copyTransitLedger(second.id, (placeId) => placeIds.includes(placeId) ? prefix(placeId) : undefined);
}

beforeEach(async () => {
  root = await mkdtemp(path.join(tmpdir(), "dreamscape-multicity-"));
  await prepareContentFixture(root);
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
    travel.places = travel.places.map((place: any) => ({ ...place, id: `future_${place.id}`, cityId: successor.id, landmarkIds: [], destinationIds: [] }));
    travel.routes = travel.routes.map((route: any) => ({ ...route, fromPlaceId: `future_${route.fromPlaceId}`, toPlaceId: `future_${route.toPlaceId}` }));
    travel.events = [];
    await setCitySection(successor.id, "travel", travel);
    const settings = await citySection("milano", "travelSettings");
    settings.hotelPlaceId = `future_${settings.hotelPlaceId}`;
    await setCitySection(successor.id, "travelSettings", settings);
    await copyTransitLedger(successor.id, (placeId) => `future_${placeId}`);
    await expect(buildContent(root, false)).resolves.toBeDefined();
  }, 120000);

  it("builds two registered cities with independent content and travel", async () => {
    await addSecondCity();
    const milanJourney = await read(manifest("milano"));
    milanJourney.cities.push({ id: "future_city", nameJa: "予定都市" });
    await write(manifest("milano"), milanJourney);
    const result = await buildContent(root, false);
    expect(result.journey.episodes.some((episode) => episode.cityId === "test_city")).toBe(true);
    expect(result.tourism.landmarks.some((landmark) => landmark.cityId === "test_city")).toBe(true);
  }, 120000);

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
  }, 60000);

  it("rejects a departure that skips a planned city", async () => {
    await addSecondCity();
    const milanJourney = await read(manifest("milano"));
    milanJourney.cities.splice(1, 0, { id: "planned_city", nameJa: "予定都市" });
    milanJourney.status = "preparing";
    await write(manifest("milano"), milanJourney);
    await expect(buildContent(root, false)).rejects.toThrow(/Next city is outside the journey order/);
  }, 60000);

  it("requires an available journey to open the title screen with", async () => {
    // Every available journey of the repository's data, whichever journey folders there are.
    const available = readJourneyManifests(root).filter((item) => item.data.status === "available");
    for (const item of available) await writeFile(item.file, JSON.stringify({ ...item.data, status: "preparing" }));
    await expect(buildContent(root, false)).rejects.toThrow(
      'No available journey: at least one journeys/<journeyId>/content/manifest.json needs "status": "available"');
  }, 60000);

  it("checks the city's lodging setting against the journey plan", async () => {
    const milanJourney = await read(manifest("milano"));
    milanJourney.cityPlan = {
      lodgingCost: 0, mainTourismCount: 4, dateCount: 6,
    };
    await write(manifest("milano"), milanJourney);
    await expect(buildContent(root, false)).rejects.toThrow(/City lodging cost does not match journey plan: milano/);
  }, 60000);

  it("rejects duplicate place IDs across cities", async () => {
    await addSecondCity();
    const travel = await citySection("test_city", "travel");
    travel.places.find((place: any) => place.id === "test_p_hotel").id = "p_hotel";
    travel.routes.forEach((route: any) => {
      if (route.fromPlaceId === "test_p_hotel") route.fromPlaceId = "p_hotel";
      if (route.toPlaceId === "test_p_hotel") route.toPlaceId = "p_hotel";
    });
    await setCitySection("test_city", "travel", travel);
    await expect(buildContent(root, false)).rejects.toThrow(/Duplicate travel place ID/);
  }, 60000);

  it("rejects a landmark assigned to the wrong city", async () => {
    await addSecondCity();
    const tourism = await catalog("tourism/catalog.json");
    tourism.landmarks.find((landmark: any) => landmark.id === "test_duomo_milano").cityId = "milano";
    await setCatalog("tourism/catalog.json", tourism);
    await expect(buildContent(root, false)).rejects.toThrow(/Unknown tourism city\/landmark/);
  }, 60000);

  it("rejects a main event at a place without its landmark", async () => {
    await addSecondCity();
    const travel = await citySection("test_city", "travel");
    travel.events.find((event: any) => event.id === "test_milano_duomo_episode").placeId = "test_p_hotel";
    await setCitySection("test_city", "travel", travel);
    await expect(buildContent(root, false)).rejects.toThrow(/Travel landmark place mismatch/);
  }, 60000);
});
