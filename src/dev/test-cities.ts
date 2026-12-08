/** In-memory fixtures used only by tests and the development-only Debug entry. */
import {
  battleQuizzes, battles, cityContents, dateDestinations, dates,
  episodes, landmarks, scenes, tourismClues,
  type BattleDefinition, type LandmarkDefinition,
} from "../content";
import type { SceneEntry } from "../content/scene-schemas";
import { getJourney, getJourneyForCity, journeys } from "../content/journeys";
import { findDebugTemplate, type DebugTemplate, type DebugTemplateContent } from "./fixture-template";

/** The runtime catalogs, as findDebugTemplate reads them. */
function runtimeContent(): DebugTemplateContent {
  return { journeys, cityContents, episodes, battles, landmarks, tourismClues, scenes, dates, dateDestinations };
}

/** The city the fictional test cities copy (see fixture-template.ts); throws a message for the person. */
export function debugTemplate(templateCityId?: string): DebugTemplate {
  return findDebugTemplate(runtimeContent(), templateCityId);
}

/** For the Debug screen: which city 仮の場面 copy and which scenes they lack, or why there are none. */
export function debugTemplateDescription(): { text: string; note: string } {
  try {
    const template = debugTemplate();
    return { text: `仮の場面は、${template.journey.nameJa}の${template.city.city.nameJa}を元にしたテストデータで、その都市の物語ではありません。`,
      note: template.note };
  } catch (error) {
    return { text: error instanceof Error ? error.message : "仮の場面の元になる都市を選べませんでした。", note: "" };
  }
}

/**
 * Install a fictional city that copies the template city's roles: real
 * executable scripts and quizzes under IDs of its own (`<prefix>_episode`, its landmark's scene `<prefix>_battle`,
 * `<prefix>_special_b` (a scene and its map event), `<cityId>/guide`, …; prefix `test` for test_city). A copied scene
 * runs the template's knot.
 * Optional roles the template lacks are left out. The shared catalogs are
 * changed in place; the returned function restores them.
 */
export function installTestCity(options: {
  cityId?: string;
  nameJa?: string;
  /** The city whose nextCityId becomes this one; default the template city, null for none. */
  previousCityId?: string | null;
  nextCityId?: string;
  /** Copy this city instead of the automatic choice (tests that use its IDs say so). */
  templateCityId?: string;
} = {}): () => void {
  const template = debugTemplate(options.templateCityId);
  const templateCityId = template.city.city.id;
  const cityId = options.cityId ?? "test_city";
  // Real prototype cities may already be registered. Preserve the exact
  // original content object when installing a temporary debug fixture.
  const originalCity = cityContents[cityId];
  const prefix = cityId === "test_city" ? "test" : cityId;
  const id = (suffix: string) => `${prefix}_${suffix}`;
  const previous = options.previousCityId === null ? undefined : cityContents[options.previousCityId ?? templateCityId];
  const previousNext = previous?.city.nextCityId;
  // Ad-hoc test cities inherit their predecessor's journey currency. Planned
  // cities of a preparing journey are already registered in the journey catalog.
  const owner = getJourneyForCity(cityId) ?? getJourneyForCity(previous?.city.id ?? templateCityId);
  const addedCity = !getJourneyForCity(cityId) && owner ? { id: cityId, nameJa: options.nameJa ?? "試験都市" } : null;
  if (addedCity) owner!.cities.push(addedCity);
  const sizes = {
    episodes: episodes.length, battles: battles.length, landmarks: landmarks.length,
    dates: dates.length, destinations: dateDestinations.length, clues: tourismClues.length,
    scenes: scenes.length,
  };
  // The scene table is read-only for the game; only these fixtures add to it (and take their copies back).
  const sceneTable = scenes as SceneEntry[];
  const clone = <T>(value: T): T => structuredClone(value);
  const addedQuizzes: string[] = [];
  /** A battle with its own quiz (question IDs prefixed) and story, at a landmark or (finale) of the city. */
  const copyBattle = (source: BattleDefinition, battleId: string, landmarkId: string | null): BattleDefinition => {
    const quizId = `${prefix}_${source.quizId}`;
    const quiz = clone(battleQuizzes[source.quizId]);
    quiz.id = quizId;
    quiz.landmarkId = landmarkId;
    if ("cityId" in quiz) quiz.cityId = cityId;
    quiz.questions = quiz.questions.map((question) => ({ ...question, id: `${prefix}_${question.id}` }));
    battleQuizzes[quizId] = quiz;
    addedQuizzes.push(quizId);
    // A battle keeps its story: its helper knots (<battle>_claim, _press) are named after it.
    const battle = { ...clone(source), id: battleId, quizId, ...(landmarkId ? { landmarkId } : { cityId }) };
    battles.push(battle);
    return battle;
  };
  /** A landmark's quiz scene: the template's knot under its own ID, of this city, open from the start (its `# when:` and
   * `then:` name the template's IDs); its reasoning reads the landmark's copied clues. */
  const copyScene = (source: SceneEntry, sceneId: string, clueIds: ReadonlyMap<string, string>) => {
    const { when: _when, then: _then, ...copied } = clone(source);
    const reasoning = copied.reasoning && { ...copied.reasoning,
      caseClueIds: copied.reasoning.caseClueIds.map((clueId) => clueIds.get(clueId)!),
      correctClueIds: copied.reasoning.correctClueIds.map((clueId) => clueIds.get(clueId)!) };
    sceneTable.push({ ...copied, id: sceneId, cityId, ...(reasoning ? { reasoning } : {}) });
  };
  /** A landmark with its guide (a scene shares its knot: its fingerprint belongs to its address), its quiz scene and its
   * own copies of its clues. */
  const copyLandmark = (source: LandmarkDefinition, landmarkId: string, scene: SceneEntry, sceneId: string) => {
    const clueIds = new Map<string, string>();
    const landmark = { ...clone(source), id: landmarkId, cityId, sceneId,
      clueIds: source.clueIds.map((clueId) => {
        const clue = clone(tourismClues.find((item) => item.id === clueId && item.landmarkId === source.id)!);
        const copyId = `${prefix}_${clueId}`;
        clueIds.set(clueId, copyId);
        tourismClues.push({ ...clue, id: copyId, landmarkId });
        return copyId;
      }) };
    landmarks.push(landmark);
    copyScene(scene, sceneId, clueIds);
    return landmark;
  };
  // Required roles: a normal episode at its landmark and the city finale. A map condition (`when`)
  // names the template's own IDs, so the copies keep the current rule (requiredEpisodeIds) instead.
  const withoutWhen = <T extends { when?: unknown }>(value: T): Omit<T, "when"> => {
    const { when: _when, ...rest } = value;
    return rest;
  };
  const normal = { ...withoutWhen(clone(template.normal.episode)), id: id("episode"), cityId, landmarkId: id("landmark"),
    requiredEpisodeIds: [] };
  const finale = { ...withoutWhen(clone(template.finale.episode)), id: id("finale"), cityId, battleId: id("final_battle"),
    epilogueStoryId: template.finale.episode.epilogueStoryId!, requiredEpisodeIds: [normal.id] };
  episodes.push(normal, finale);
  const normalLandmark = copyLandmark(template.normal.landmark, normal.landmarkId, template.normal.scene, id("battle"));

  // Optional roles: reasoning quizzes B and C, each the scene of a landmark of its own and its map event (stage 2c-2).
  const specials = (["b", "c"] as const).flatMap((kind) => {
    const role = template[`special_${kind}`];
    if (!role) return [];
    const sceneId = id(`special_${kind}`);
    const landmark = copyLandmark(role.landmark, id(`special_${kind}_landmark`), role.scene, sceneId);
    return [{ sceneId, landmark }];
  });
  copyBattle(template.finale.battle, finale.battleId, null);

  // Optional: a normal date at the city's place, open from the start (its conditions are not copied).
  const date = template.date && (() => {
    const destination = { ...clone(template.date.destination), id: id("date_destination"), cityId };
    dateDestinations.push(destination);
    const { when: _when, until: _until, ...copied } = clone(template.date.date);
    const entry = { ...copied, id: id("date"), chapterId: cityId, destinationId: destination.id,
      storyId: template.date.date.storyId };
    dates.push(entry);
    return entry;
  })();

  // Travel: a hotel and one place hosting every event, both copies of the normal episode's place.
  const hotel = { ...clone(template.normal.place), id: id("hotel"), cityId, landmarkIds: [], destinationIds: [] };
  const place = { ...clone(template.normal.place), id: id("place"), cityId,
    landmarkIds: [normalLandmark.id, ...specials.map((item) => item.landmark.id)], destinationIds: date ? [date.destinationId] : [] };
  const routes = [[hotel.id, hotel.id, 0], [hotel.id, place.id, 5], [place.id, hotel.id, 5], [place.id, place.id, 0]].map(([fromPlaceId, toPlaceId, minutes]) => ({
    ...clone(template.walkRoute), fromPlaceId: String(fromPlaceId), toPlaceId: String(toPlaceId), minutes: Number(minutes), cost: 0,
  }));
  const event = (eventId: string, category: "main" | "date") => ({ ...clone(template.normal.event), id: eventId, cityId,
    placeId: place.id, category, activityMinutes: 15 });
  const events = [event(normal.id, "main"), ...specials.map((item) => event(item.sceneId, "main")), event(finale.id, "main"),
    ...(date ? [event(date.id, "date")] : [])];
  const city = { ...clone(template.city.city), id: cityId, nextCityId: options.nextCityId, nameJa: options.nameJa ?? "試験都市",
    landmarkIdsPlanned: place.landmarkIds };
  // Scenes of a test city start with its own place's background, not the template's story background.
  const travelSettings = { ...clone(template.city.travelSettings), hotelPlaceId: hotel.id };
  delete travelSettings.storyBackgroundId;
  cityContents[cityId] = { city, travel: { cityId, places: [hotel, place], routes, events }, travelSettings };
  if (previous) previous.city.nextCityId = city.id;

  return () => {
    if (addedCity && owner) owner.cities.splice(owner.cities.indexOf(addedCity), 1);
    if (previous) {
      if (previousNext === undefined) delete previous.city.nextCityId;
      else previous.city.nextCityId = previousNext;
    }
    if (originalCity) cityContents[cityId] = originalCity;
    else delete cityContents[cityId];
    episodes.splice(sizes.episodes); battles.splice(sizes.battles); landmarks.splice(sizes.landmarks);
    dates.splice(sizes.dates); dateDestinations.splice(sizes.destinations); tourismClues.splice(sizes.clues);
    sceneTable.splice(sizes.scenes);
    for (const id of addedQuizzes) delete battleQuizzes[id];
  };
}

/** Development/tests only. These are fictional copies, never real city data. */
export function installJourneyTestCities(journeyId: string): () => void {
  const journey = getJourney(journeyId);
  if (!journey || journey.status !== "preparing")
    throw new Error(`制作中の旅行編ではありません: ${journeyId}`);
  const fixtures = journey.cities.map((city, index) => ({ cityId: city.id,
    nameJa: `${city.nameJa}（仮データ）`, nextCityId: journey.cities[index + 1]?.id }));
  // Never merge fictional scenes into real authored story content. The
  // temporary replacement is limited to empty prototypes and test fixtures.
  for (const fixture of fixtures) {
    if (episodes.some((episode) => episode.cityId === fixture.cityId))
      throw new Error(`実際のシナリオがある都市を仮データで置換できません: ${fixture.cityId}`);
  }
  const cleanups = fixtures.map((fixture) => installTestCity({ ...fixture, previousCityId: null }));
  return () => { for (const cleanup of cleanups.reverse()) cleanup(); };
}

/**
 * Debug "仮の場面": fictional cities for every preparing journey that has no
 * authored episode yet. A preparing journey whose cities already have real
 * scenes is left as it is (installJourneyTestCities refuses to replace it).
 */
export function installPreparingJourneyTestCities(): () => void {
  const cleanups: Array<() => void> = [];
  const cleanup = () => { for (const item of cleanups.reverse()) item(); };
  try {
    for (const journey of journeys.filter((item) => item.status === "preparing" &&
      !item.cities.some((city) => episodes.some((episode) => episode.cityId === city.id))))
      cleanups.push(installJourneyTestCities(journey.id));
  } catch (error) {
    cleanup();
    throw error;
  }
  return cleanup;
}
