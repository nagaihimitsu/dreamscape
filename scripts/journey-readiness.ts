import { STORY_ADDRESS_PATTERN, storyFileOf } from "../src/content/story-address";
import { z } from "zod";
import { citySchema, dateCatalogSchema, presentationSchema } from "../src/content/schemas";
import { dateDestinationsSchema } from "../src/content/date-destinations";
import { plannedCityCounts, type Journey } from "../src/content/journey-catalog";
import { observationPhotoIds, tourismCatalogSchema } from "../src/content/tourism-schemas";
import { travelCatalogSchema, travelSettingsSchema } from "../src/content/travel-schemas";
import { existsSync, readFileSync } from "node:fs";
import path from "node:path";
import { SAMPLE_JOURNEY_ID } from "./content-layout";
import { journeyCatalogOf, journeyFolderPath, loadContentSources, parseCatalog, requireCity, type ContentSources } from "./content-sources";
import { servedFile } from "./public-assets";
import { cityTransitPath, cityTransitPlan } from "./journey-transit";
import { inspectCityTransit } from "./transit-ledger";
import { describeSampleLeftovers, SAMPLE_SETTINGS, sampleLeftovers, type SampleLeftover } from "./sample-journey";
import { mapScenes } from "./place-files";
import { sceneDataCatalogSchema } from "../src/content/scene-schemas";

/** Report from real catalog entries; no additional hand-maintained content list. */
export type JourneyReadinessInput = {
  trip: Journey;
  cities: Array<{
    city: z.infer<typeof citySchema>;
    travel: z.infer<typeof travelCatalogSchema>;
    settings: z.infer<typeof travelSettingsSchema>;
    /** Decisions of the city's transit ledger still `inconclusive` (0 without a ledger; content:build checks the rest). */
    inconclusiveTransit?: number;
  }>;
  tourism: z.infer<typeof tourismCatalogSchema>;
  backgrounds: z.infer<typeof presentationSchema>["backgrounds"];
  dates: z.output<typeof dateCatalogSchema>["dates"];
  destinations: z.infer<typeof dateDestinationsSchema>["destinations"];
  storyExists: (id: string) => boolean;
  assetExists: (assetPath: string) => boolean;
  /** Sample content left in the journey's folder (`folder` relative to the repository, the files inside it); none for the sample itself. */
  sampleLeftovers: { folder: string; leftovers: SampleLeftover[] };
  /**
   * The map events that start a scene (docs/17 stage 2b), with the observation each opens (`# observe:`): a landmark's scene is the
   * plan's main tourism (docs/17 stage 3c-1), another is neither the plan's main tourism nor its dates.
   */
  mapScenes?: readonly { id: string; observe?: string }[];
  /** The scenes with a reasoning quiz (the data files' `scenes`): a landmark's is a special (B, C), not the plan's main tourism. */
  reasoningSceneIds?: readonly string[];
};

export type JourneyReadinessIssue = { code: string; detail: string };
export type JourneyEventReadiness = { id: string; cityId: string; category: "main" | "date"; placeId: string; issues: JourneyReadinessIssue[] };
export type JourneyCityReadiness = { cityId: string; events: JourneyEventReadiness[]; issues: JourneyReadinessIssue[] };
/** `notes`: the sample's settings a journey:new copy still has (sampleSettingNotes); they never make it unready. */
export type JourneyReadinessReport = {
  journeyId: string; ready: boolean; readyForPromotion: boolean; issues: JourneyReadinessIssue[]; notes: JourneyReadinessIssue[]; cities: JourneyCityReadiness[];
};

/** Check actual authored references and binaries, not a manually maintained ready flag. */
export function inspectJourneyReadiness(input: JourneyReadinessInput): JourneyReadinessReport {
  const issues: JourneyReadinessIssue[] = [];
  const problem = (list: JourneyReadinessIssue[], code: string, detail: string) => { list.push({ code, detail }); };
  const { trip } = input;
  if (!trip.cityPlan) throw new Error(`旅行編「${trip.id}」の manifest.json に都市の計画（cityPlan）がないため、準備を確かめられません（journey:readiness は cityPlan を持つ旅行編を確かめます）。`);
  if (trip.status !== "available") problem(issues, "journey_unavailable", "旅行編は準備中です。");
  // A journey copied from the sample (journey:new) keeps its fictional sources, images and texts until they are replaced.
  for (const line of describeSampleLeftovers(input.sampleLeftovers.folder, input.sampleLeftovers.leftovers)) problem(issues, "sample_content_left", line);
  const seenEventIds = new Set<string>();
  const seenPlaceIds = new Set<string>();
  const checkImage = (backgroundId: string, list: JourneyReadinessIssue[], allowNeutral = false) => {
    const background = input.backgrounds[backgroundId];
    if (!background) return problem(list, "background_missing", `背景が未登録: ${backgroundId}`);
    // The hotel is fictional: a neutral background avoids implying a real
    // building or falsely attributing a public landmark photo to it.
    if (allowNeutral && background.fallback === "neutral" && !background.imageAssetId && !background.imagePath) return;
    const asset = input.tourism.assets.find((entry) => entry.id === background.imageAssetId);
    if (!asset || asset.isPlaceholder || !input.assetExists(asset.path))
      problem(list, "image_missing", `画像・出典台帳・実ファイルが未完成: ${backgroundId}`);
  };
  const cities = trip.cities.map(({ id: cityId }) => {
    const cityIssues: JourneyReadinessIssue[] = [];
    const content = input.cities.find((item) => item.city.id === cityId);
    if (!content) {
      problem(cityIssues, "city_missing", `都市データが未登録: ${cityId}`);
      return { cityId, issues: cityIssues, events: [] };
    }
    const { city, travel, settings } = content;
    if (city.productionStatus !== "complete") problem(cityIssues, "city_incomplete", `都市は制作中: ${cityId}`);
    if (content.inconclusiveTransit)
      problem(cityIssues, "transit_inconclusive", `交通判断台帳に「特定できず」の判断が${content.inconclusiveTransit}件あります: ${cityId}（調べて available・not_suitable・not_applicable に決めてください）`);
    if (city.id !== travel.cityId || !travel.places.some((place) => place.id === settings.hotelPlaceId))
      problem(cityIssues, "travel_owner_mismatch", `都市・滞在先が不一致: ${cityId}`);
    if (settings.lodgingCost !== trip.cityPlan!.lodgingCost) problem(cityIssues, "lodging_mismatch", `宿泊費が旅行編の設定と不一致: ${cityId}`);
    for (const place of travel.places) {
      if (place.cityId !== cityId || seenPlaceIds.has(place.id)) problem(cityIssues, "place_mismatch", `地点の都市・IDが不正: ${place.id}`);
      seenPlaceIds.add(place.id);
      if (place.id === settings.hotelPlaceId) checkImage(place.backgroundId, cityIssues, true);
    }
    const mapScene = (eventId: string) => input.mapScenes?.find((item) => item.id === eventId);
    // A landmark's scene (docs/17 stage 3c-2: no landmark names it): of the scenes the map starts at the landmark's place, the one
    // that opens its observation (`# observe:`), else the first in the map's order (src/dev/fixture-template.ts landmarkMapScene).
    const landmarkScene = (landmarkId: string) => {
      const places = new Set(travel.places.filter((place) => place.landmarkIds?.includes(landmarkId)).map((place) => place.id));
      const atPlace = travel.events.filter((event) => places.has(event.placeId)).flatMap((event) => mapScene(event.id) ?? []);
      return (atPlace.find((scene) => scene.observe === landmarkId) ?? atPlace[0])?.id;
    };
    const cityLandmarks = input.tourism.landmarks.filter((landmark) => landmark.cityId === cityId);
    const landmarkOf = (eventId: string) => cityLandmarks.find((landmark) => landmarkScene(landmark.id) === eventId);
    // A landmark's scene with a reasoning quiz is a special (B, C).
    const specialIds = new Set(cityLandmarks.flatMap((landmark) => landmarkScene(landmark.id) ?? [])
      .filter((sceneId) => input.reasoningSceneIds?.includes(sceneId)));
    // The plan's main tourism: the landmarks' scenes but the specials, and a main event still to be written (no scene yet).
    const mainEvents = travel.events.filter((event) => event.category === "main" && !specialIds.has(event.id) &&
      (!!landmarkOf(event.id) || !mapScene(event.id)));
    // The plan's dateCount counts the dates at a destination (normal dates); a special date (confession, reassurance…)
    // has no destination and runs at a place of its city, beside them (Milan's at the canal, India's on the hotel roof).
    const specialDate = (eventId: string) => {
      const date = input.dates.find((item) => item.id === eventId);
      return !!date && date.kind !== "normal" && !date.destinationId;
    };
    for (const category of ["main", "date"] as const) {
      const planned = plannedCityCounts(trip, cityId)!;
      const expected = category === "main" ? planned.mainTourismCount : planned.dateCount;
      const actual = category === "main" ? mainEvents.length
        : travel.events.filter((event) => event.category === "date" && !specialDate(event.id) && !mapScene(event.id)).length;
      if (actual !== expected)
        problem(cityIssues, "event_count_mismatch", `${cityId} の ${category} は${expected}件必要です（今は${actual}件。数は manifest.json の cityPlan か、cities のその都市の行の mainTourismCount・dateCount で決めます）。`);
    }
    const events = travel.events.map((event): JourneyEventReadiness => {
      const eventIssues: JourneyReadinessIssue[] = [];
      if (event.contentStatus === "pending_content") problem(eventIssues, "event_pending", `イベントは制作中: ${event.id}`);
      if (event.cityId !== cityId || seenEventIds.has(event.id)) problem(eventIssues, "event_mismatch", `イベントの都市・IDが不正: ${event.id}`);
      seenEventIds.add(event.id);
      const place = travel.places.find((item) => item.id === event.placeId);
      if (!place) problem(eventIssues, "place_missing", `地点が未登録: ${event.placeId}`);
      else checkImage(place.backgroundId, eventIssues);
      if (event.category === "main" && specialIds.has(event.id)) {
        const special = landmarkOf(event.id);
        if (!special || !place?.landmarkIds?.includes(special.id))
          problem(eventIssues, "special_place_mismatch", `特殊戦の観光地・地点が不一致: ${event.id}`);
        if (!input.storyExists(event.id)) problem(eventIssues, "quiz_scene_missing", `観光地のクイズの場面が未登録: ${event.id}`);
      } else if (mapScene(event.id) && !landmarkOf(event.id)) {
        // A scene the map starts (docs/17 stage 2b; a city's finale): no landmark nor date; its knot is the event's own (mapScenes
        // read it), and content:build checks the scene and the city's clear.
      } else if (event.category === "main") {
        // The landmark whose scene the event is (docs/17 stage 3c-2).
        const landmark = landmarkOf(event.id);
        if (!landmark) problem(eventIssues, "landmark_scene_missing", `観光地の場面が未登録: ${event.id}（観光地の地点の台本に、このIDの場面（# scene）を書きます）`);
        else {
          if (landmark.id !== event.placeId || !place?.landmarkIds?.includes(landmark.id))
            problem(eventIssues, "landmark_owner_mismatch", `観光地・地点の参照が不一致: ${event.placeId}`);
          if (!input.storyExists(event.id))
            problem(eventIssues, "quiz_scene_missing", `観光地の場面が未登録: ${event.id}`);
          const asset = input.tourism.assets.find((item) => item.id === landmark.imageAssetId);
          if (!asset || asset.isPlaceholder || !input.assetExists(asset.path)) problem(eventIssues, "observation_image_missing", `観察用画像が未完成: ${event.placeId}`);
          // The observation's further photos (observationImageAssetIds; 2026-11-30), each named.
          for (const assetId of observationPhotoIds(landmark).slice(1)) {
            const more = input.tourism.assets.find((item) => item.id === assetId);
            if (!more || more.isPlaceholder || !input.assetExists(more.path))
              problem(eventIssues, "observation_image_missing", `観察用画像が未完成: ${event.placeId}（${assetId}）`);
          }
          // An observation no scene the map starts opens (`# observe:`, the author's choice per place) needs no clues.
          if (input.mapScenes?.some((scene) => scene.observe === landmark.id) && !landmark.clueIds.length)
            problem(eventIssues, "observations_missing", `観察ポイント・資料が未登録: ${event.placeId}`);
          for (const clueId of landmark.clueIds) if (!input.tourism.clues.some((clue) => clue.id === clueId && clue.landmarkId === landmark.id))
            problem(eventIssues, "observation_mismatch", `観察ポイントの参照が不一致: ${clueId}`);
        }
      } else {
        const date = input.dates.find((item) => item.id === event.id);
        if (!date) problem(eventIssues, "date_missing", `デート定義が未登録: ${event.id}`);
        else if (specialDate(event.id)) {
          if (date.chapterId !== cityId || !place) problem(eventIssues, "destination_mismatch", `デートの都市・地点が不一致: ${event.id}`);
          if (date.backgroundId !== place?.backgroundId) checkImage(date.backgroundId, eventIssues);
          if (!input.storyExists(date.storyId)) problem(eventIssues, "date_story_missing", `デート脚本が未登録: ${date.storyId}`);
        } else {
          const destination = input.destinations.find((item) => item.id === date.destinationId);
          if (!destination || destination.cityId !== cityId || date.chapterId !== cityId || !place?.destinationIds?.includes(destination.id))
            problem(eventIssues, "destination_mismatch", `デート行き先・都市が未登録または不一致: ${event.id}`);
          else if (destination.backgroundId !== date.backgroundId) problem(eventIssues, "date_background_mismatch", `デート背景が不一致: ${event.id}`);
          if (date.backgroundId !== place?.backgroundId) checkImage(date.backgroundId, eventIssues);
          if (!input.storyExists(date.storyId)) problem(eventIssues, "date_story_missing", `デート脚本が未登録: ${date.storyId}`);
        }
      }
      return { id: event.id, cityId, category: event.category, placeId: event.placeId, issues: eventIssues };
    });
    // The city's clear (its epilogue's # on_done: clear, and the scenes that lead to it) is content:build's (progression-check.ts).
    return { cityId, issues: cityIssues, events };
  });
  const readyForPromotion = issues.every((issue) => issue.code === "journey_unavailable") &&
    cities.every((city) => city.issues.every((issue) => issue.code === "city_incomplete") && city.events.every((event) => event.issues.every((issue) => issue.code === "event_pending")));
  return { journeyId: trip.id, readyForPromotion, ready: readyForPromotion && issues.length === 0 && cities.every((city) => city.issues.length === 0 && city.events.every((event) => event.issues.length === 0)),
    issues, notes: sampleSettingNotes(input), cities };
}

/**
 * The sample's settings left in a journey (SAMPLE_SETTINGS; a journey:new copy
 * starts with them): a city's country code XX, places at sea near 0,0, the
 * sample's currency and budget. Notes, not issues: the files' texts and images
 * are the sample leftovers that stop a release.
 */
function sampleSettingNotes(input: JourneyReadinessInput): JourneyReadinessIssue[] {
  const notes: JourneyReadinessIssue[] = [];
  const nearZero = (value: number) => Math.abs(value) < SAMPLE_SETTINGS.maxCoordinate;
  for (const { city, travel } of input.cities) {
    if (city.countryCode === SAMPLE_SETTINGS.countryCode)
      notes.push({ code: "sample_country_code", detail: `国コードが見本のまま（${SAMPLE_SETTINGS.countryCode}）です: 都市 ${city.id} の cities/${city.id}/${city.id}.data.json の city の countryCode` });
    const atSea = travel.places.filter((place) => nearZero(place.latitude) && nearZero(place.longitude)).length;
    if (atSea)
      notes.push({ code: "sample_coordinates", detail: `座標が見本のまま（海上の 0,0 付近）です: 都市 ${city.id} の${atSea}地点（cities/${city.id}/${city.id}.data.json の travel の latitude・longitude）` });
  }
  if (input.trip.currency.code === SAMPLE_SETTINGS.currencyCode && input.trip.initialBudget === SAMPLE_SETTINGS.initialBudget)
    notes.push({ code: "sample_money", detail: `通貨と開始資金が見本のまま（${SAMPLE_SETTINGS.currencyCode}・${SAMPLE_SETTINGS.initialBudget}）です: ` +
      "manifest.json の currency・initialBudget（この旅に合わせて決めた値なら、そのままでかまいません）" });
  return notes;
}

export function loadJourneyReadiness(root: string, journeyId: string): JourneyReadinessInput {
  return journeyReadinessInput(loadContentSources(root), journeyId);
}

/** The readiness input of a journey of loaded sources (e.g. sources with the sample journey). */
export function journeyReadinessInput(sources: ContentSources, journeyId: string): JourneyReadinessInput {
  const catalog = journeyCatalogOf(sources);
  const trip = catalog.journeys.find((item) => item.id === journeyId);
  if (!trip) throw new Error(`旅行編「${journeyId}」は登録されていません（journeys/<旅行編ID>/content/manifest.json）。` +
    `登録されている旅行編: ${catalog.journeys.map((item) => item.id).join(", ") || "なし"}（Unknown journey）。`);
  const cities = trip.cities.map(({ id }) => {
    const files = requireCity(sources, id);
    const travel = travelCatalogSchema.parse(files.travel);
    const { modes } = cityTransitPlan(sources, id);
    const transit = files.transit === undefined || !modes.length ? undefined : inspectCityTransit(travel, files.transit, modes, cityTransitPath(sources, id));
    return { city: citySchema.parse(files.data), travel, settings: travelSettingsSchema.parse(files.settings),
      inconclusiveTransit: transit ? Object.values(transit.counts).reduce((sum, byStatus) => sum + byStatus.inconclusive, 0) : 0 };
  });
  const storyIds = new Set(sources.storyFiles.map((story) => story.id));
  return { trip, cities, sampleLeftovers: journeySampleLeftovers(sources, journeyId),
    reasoningSceneIds: parseCatalog(sources, sceneDataCatalogSchema, "scenes/catalog.json").scenes.flatMap((scene) => (scene.reasoning ? [scene.id] : [])),
    mapScenes: mapScenes(cities.flatMap(({ travel }) => travel.events.map((event) => event.id)),
      (storyId) => sources.storyFiles.find((story) => story.id === storyId)?.source, sources.knotFiles),
    tourism: parseCatalog(sources, tourismCatalogSchema, "tourism/catalog.json"),
    backgrounds: parseCatalog(sources, presentationSchema, "romance/presentation.json").backgrounds,
    dates: parseCatalog(sources, dateCatalogSchema, "romance/date_catalog.json").dates,
    destinations: parseCatalog(sources, dateDestinationsSchema, "romance/date_destinations.json").destinations,
    // A scene's knot (docs/16 stage 4c-3): a story of the content has a knot of that name (=== name ===).
    storyExists: (id) => STORY_ADDRESS_PATTERN.test(id) && storyIds.has(storyFileOf(id, sources.knotFiles) ?? ""),
    assetExists: (assetPath) => servedFile(sources.publicFiles, assetPath) !== undefined };
}

/**
 * The sample content left in a journey's own folder (sample-journey.ts): the
 * data files as loaded, the images (only listed by the loader) read from disk.
 */
function journeySampleLeftovers(sources: ContentSources, journeyId: string): JourneyReadinessInput["sampleLeftovers"] {
  const folder = journeyFolderPath(sources.tree, journeyId);
  if (journeyId === SAMPLE_JOURNEY_ID) return { folder, leftovers: [] };
  const files = new Map([...sources.tree.files].filter(([treePath]) => treePath.startsWith(`${folder}/`)).map(([treePath, bytes]) => {
    const file = path.join(sources.root, treePath);
    return [treePath.slice(folder.length + 1), bytes ?? (existsSync(file) ? readFileSync(file) : null)];
  }));
  return { folder, leftovers: sampleLeftovers(files) };
}
