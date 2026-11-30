import type { z } from "zod";
import wordData from "./generated/content/learning/word-meanings.json";
import { type wordMeaningsSchema } from "./word-meanings";
import detailsData from "./generated/content/learning/details.json";
import { type learningDetailsSchema } from "./learning-details";
import type { Translation } from "./learning-schema";
import localWordData from "./generated/content/learning/local-words.json";
import { type localWordsCatalogSchema, type LocalWord } from "./local-words";
import battleData from "./generated/content/battles/catalog.json";
import journeyData from "./generated/content/progression/journey.json";
import { type journeySchema } from "./journey-schemas";
import tourismData from "./generated/content/tourism/catalog.json";
import type { TourismCatalog } from "./tourism-schemas";
import type { travelCatalogSchema, travelSettingsSchema } from "./travel-schemas";
import sharedPartData from "./generated/shared-part.json";
import { bundledParts, partLoaders } from "./journey-part-files";
import { inEnglish } from "../i18n";
import generatedTours from "./generated/tours.json";
import { type tourCatalogSchema, type Tour } from "./tour-schemas";
import shopData from "./generated/content/shop/catalog.json";
import { type shopCatalogSchema, type Outfit, type Shop } from "./shop";
import progressionData from "./generated/content/romance/progression.json";
import dateData from "./generated/content/romance/date_catalog.json";
import destinationData from "./generated/content/romance/date_destinations.json";
import { type dateDestinationsSchema } from "./date-destinations";
import effectData from "./generated/content/romance/effect_catalog.json";
import responseProfileData from "./generated/content/romance/response_profiles.json";
import presentationData from "./generated/content/romance/presentation.json";
import dialogueExpressionData from "./generated/content/presentation/dialogue-expressions.json";
import dialogueReactionData from "./generated/content/presentation/dialogue-reactions.json";
import { type dialogueReactionCatalogSchema } from "./dialogue-reactions";
import { type dialogueExpressionCatalogSchema } from "./dialogue-expressions";
import sceneConditionData from "./generated/scene-conditions.json";
import sceneData from "./generated/scenes.json";
import storyStateData from "./generated/content/progression/story.json";
import { sceneGivenClues, type storyStateCatalogSchema, type GeneratedScenes, type SceneEntry } from "./scene-schemas";
import type { SnsData } from "./sns";
import type { AlbumImage } from "./album-images";
import miniGameArtData from "./generated/minigame-art.json";
import glossaryData from "./generated/glossary.json";
import { type glossaryListSchema, type ListedTerm } from "./glossary";
import { type miniGameArtListSchema, type MiniGameArt } from "../minigames/art";
import { type sceneConditionsSchema } from "./condition-schemas";
import {
  type battleCatalogSchema,
  type QuizDefinition,
  type progressionSchema,
  type citySchema,
  type dateCatalogSchema,
  type effectCatalogSchema,
  type responseProfileCatalogSchema,
  type presentationSchema,
} from "./schemas";

/**
 * A file content:build wrote as its schema gives it (scripts/content-outputs.ts gameForm, which also makes sure that
 * checking it again would change nothing): the game reads it without checking it again (2026-11-29: on a slow phone those
 * checks were a large part of the start). Only its type comes from the schema.
 */
const trusted = <S extends z.ZodType>(data: unknown) => data as z.output<S>;
// English play shows no Japanese for the quizzes' English (2026-11-29 user decision): no word meanings, no explanations of
// the English notes, no translations (addJourneyPart) and no Japanese words of a quiz or a post (withoutJapaneseHelp).
export const wordMeanings = inEnglish ? {} : trusted<typeof wordMeaningsSchema>(wordData).words;
export const learningDetails = inEnglish ? { schemaVersion: 1 as const, questions: {} } : trusted<typeof learningDetailsSchema>(detailsData);
/** `data` without the Japanese that helps with its English: each `vocabularyJa` emptied and each `translationJa` left out (in place). */
function withoutJapaneseHelp<T>(data: T): T {
  const walk = (node: unknown) => {
    if (Array.isArray(node)) node.forEach(walk);
    else if (node && typeof node === "object") {
      const record = node as Record<string, unknown>;
      if (Array.isArray(record.vocabularyJa)) record.vocabularyJa = [];
      delete record.translationJa;
      Object.values(record).forEach(walk);
    }
  };
  walk(data);
  return data;
}
/** The quizzes' Japanese translations, by question key: the core layer's, and each journey's once its content is loaded (loadJourneyContent). */
export const learningTranslations: Record<string, Translation> = {};
/** The words of the countries visited, of every journey (learning/local-words.json; `# local_word:` teaches one). */
export const localWords: readonly LocalWord[] = trusted<typeof localWordsCatalogSchema>(localWordData).words;
export const battles = trusted<typeof battleCatalogSchema>(battleData).battles;
export const journeyConfig = trusted<typeof journeySchema>(journeyData);
export const episodes = journeyConfig.episodes;
/**
 * The scenes content:build listed (place files, one-scene files' heads, today's encounter catalogs; scene-schemas.ts).
 * content:build checks the file against generatedScenesSchema as it writes it (scripts/content-outputs.ts), and the schema
 * fills nothing in: the game does not check it again (2026-11-29: the largest check of the title's start on a slow phone).
 */
const generatedScenes = sceneData as unknown as GeneratedScenes;
export const scenes: readonly SceneEntry[] = generatedScenes.scenes;
/** The declared story state: flags, people and named conditions (progression/story.json). */
export const storyState = trusted<typeof storyStateCatalogSchema>(storyStateData);
// The date and tourism catalogs: content:build writes them as their schemas give them (scripts/content-outputs.ts
// GAME_CHECKED_CATALOGS), so they are not checked again here.
const tourism = tourismData as unknown as TourismCatalog;
export const landmarks = tourism.landmarks;
export const tourismAssets = tourism.assets;
export const tourismClues = tourism.clues;
/**
 * The clues a scene gives (`# clue:`, `# on_done: clue`; 2026-11-18), read from the scene list each time (the unit tests
 * add scenes to it): the save check accepts them without their landmark's visit, and 手がかり帳 shows them as heard.
 */
export const sceneGivenClueIds = (): ReadonlySet<string> => sceneGivenClues(scenes);
// City files, including each unpublished prototype, are the single registration source.
// The content pipeline validates them and copies them into the generated mirror,
// so adding a city does not require a separate runtime list.
// Runtime content is imported only from ./generated/ (written by `npm run content:build`).
// No type argument on import.meta.glob: Vitest's file-system module cache leaves a
// module uncached only when its text contains "import.meta.glob(", and a cached
// copy would keep an old city list after a build adds or removes a city.
// A city's travel file (places, routes, events) comes with its journey's part (below).
const cityFiles: Record<string, unknown> = import.meta.glob("./generated/content/cities/*.json", { eager: true, import: "default" });
const settingsFiles: Record<string, unknown> = import.meta.glob("./generated/content/travel/*-settings.json", { eager: true, import: "default" });
export type CityContent = {
  city: ReturnType<typeof citySchema.parse>;
  travel: ReturnType<typeof travelCatalogSchema.parse>;
  travelSettings: ReturnType<typeof travelSettingsSchema.parse>;
};
/** The cities of the journeys whose content is loaded (loadJourneyContent below), by city ID. */
export const cityContents: Record<string, CityContent> = Object.create(null);
function registerCity(cityId: string, travelData: unknown): void {
  // The city's files in their schemas' form (scripts/game-forms.ts journeyPartForms): not checked again.
  const city = cityFiles[`./generated/content/cities/${cityId}.json`] as CityContent["city"];
  if (city?.id !== cityId || cityContents[city.id])
    throw new Error(`Invalid or duplicate city registration: ${cityId}`);
  const travel = travelData as CityContent["travel"];
  const travelSettings = settingsFiles[`./generated/content/travel/${city.id}-settings.json`] as CityContent["travelSettings"];
  if (travel.cityId !== city.id || !travel.places.some((place) => place.id === travelSettings.hotelPlaceId))
    throw new Error(`Invalid city travel registration: ${city.id}`);
  cityContents[city.id] = { city, travel, travelSettings };
}
/** The loaded cities in the order of their IDs (whichever journey's part came first). */
export function getCities(): CityContent["city"][] {
  return Object.values(cityContents).map((content) => content.city).sort((left, right) => left.id < right.id ? -1 : left.id > right.id ? 1 : 0);
}
export function getCityContent(cityId: string): CityContent {
  const content = cityContents[cityId];
  if (!content) throw new Error(`Unknown city: ${cityId}`);
  return content;
}
/**
 * The background a city's scenes start with: the city's own story background
 * (travel settings) when set, else the background of the place (or the hotel).
 */
export function getCityStoryBackground(cityId: string, placeId: string): string | undefined {
  const { travel, travelSettings } = getCityContent(cityId);
  return travelSettings.storyBackgroundId ?? (travel.places.find((place) => place.id === placeId) ??
    travel.places.find((place) => place.id === travelSettings.hotelPlaceId))?.backgroundId;
}
/** The quizzes of the journeys whose content is loaded, by quiz ID. */
export const battleQuizzes: Record<string, QuizDefinition> = Object.create(null);
/**
 * Every journey's tours (`tours/<tourId>.json`; tour design stage 2a). Fixture tours of the unit tests
 * are added here and removed again (src/dev/test-tours.ts), like the fixture cities.
 */
export const tours: Tour[] = trusted<typeof tourCatalogSchema>(generatedTours);
/** The tours of a city, in file order. */
export function getCityTours(cityId: string): Tour[] {
  return tours.filter((tour) => tour.cityId === cityId);
}
export function getTour(tourId: string): Tour | undefined {
  return tours.find((tour) => tour.id === tourId);
}
/** Free time's shops and the heroine's outfits they sell, of every journey (shop/catalog.json; src/content/shop.ts). */
export const shopCatalog = trusted<typeof shopCatalogSchema>(shopData);
/** The shop of a city (at most one), or undefined. */
export function getCityShop(cityId: string): Shop | undefined {
  return shopCatalog.shops.find((shop) => shop.cityId === cityId);
}
export function getOutfit(outfitId: string): Outfit | undefined {
  return shopCatalog.outfits.find((outfit) => outfit.id === outfitId);
}
export const progression = trusted<typeof progressionSchema>(progressionData);
export const dates = (dateData as unknown as z.output<typeof dateCatalogSchema>).dates;
export const dateDestinations = trusted<typeof dateDestinationsSchema>(destinationData).destinations;
export const effects = trusted<typeof effectCatalogSchema>(effectData).effects;
export const responseProfiles = trusted<typeof responseProfileCatalogSchema>(responseProfileData).profiles;
export { balance } from "./balance";
export const presentation = trusted<typeof presentationSchema>(presentationData);
export const dialogueReactions = trusted<typeof dialogueReactionCatalogSchema>(dialogueReactionData);
export const dialogueExpressions = trusted<typeof dialogueExpressionCatalogSchema>(dialogueExpressionData);
/** The compiled stories of the journeys whose content is loaded, by story ID. */
export const stories: Record<string, string> = Object.create(null);

/**
 * A journey's part of the content (content:build, scripts/content-outputs.ts journeyParts): the stories, quizzes and
 * cities' travel of its folder, the bulk of the content. A production build makes each part a file of its own that the
 * page loads when the journey opens (loadJourneyContent; src/app/JourneyContentGate.tsx), so the title and a journey
 * download no other journey's part. The core layer's part (normally empty) comes with the game.
 */
/**
 * The album images and the SNS of the journeys loaded (each journey's part brings its own: loadJourneyContent), filled
 * before the journey's game opens (JourneyContentGate), as the stories are.
 */
export const albumImages: AlbumImage[] = [];
/** The IDs of albumImages, kept with it (tagContext's photoIds reads them). */
const albumPhotoIds: string[] = [];
export const snsData: SnsData = { schemaVersion: 1, posts: [], images: [], photoWith: {} };
/**
 * A journey's part as content:build writes it (scripts/content-outputs.ts journeyParts): its quizzes, its cities' travel,
 * its translations, album images and SNS in their schemas' form (scripts/game-forms.ts), read without checking them again
 * (2026-11-29: on a slow phone, checking インド・ゴールデントライアングル編's part took about 0.2 s as it arrived).
 */
type JourneyPart = {
  marker: string; journeyId: string; stories: Record<string, string>; quizzes: Record<string, QuizDefinition>;
  travel: Record<string, unknown>; translations: Record<string, Translation>; albumImages: AlbumImage[];
  sns: Omit<SnsData, "schemaVersion">;
};
const loadedParts = new Set<string>();
function addJourneyPart(data: unknown, journeyId?: string): void {
  const part = data as JourneyPart;
  if (typeof part?.journeyId !== "string" || typeof part.quizzes !== "object") throw new Error(`Invalid journey content: ${journeyId ?? "shared"}`);
  if (journeyId !== undefined && part.journeyId !== journeyId) throw new Error(`Journey content mismatch: ${journeyId}`);
  if (loadedParts.has(part.journeyId)) return;
  if (inEnglish) withoutJapaneseHelp([part.quizzes, part.sns]);
  for (const [id, quiz] of Object.entries(part.quizzes)) battleQuizzes[id] = quiz;
  for (const [cityId, travel] of Object.entries(part.travel)) registerCity(cityId, travel);
  Object.assign(stories, part.stories);
  if (!inEnglish) Object.assign(learningTranslations, part.translations);
  // Each ID once across the journeys (content:build lists them so; a second load of a part returns above).
  const newImages = part.albumImages.filter((image) => !albumImages.some((known) => known.id === image.id));
  albumImages.push(...newImages);
  albumPhotoIds.push(...newImages.map((image) => image.id));
  snsData.posts.push(...part.sns.posts);
  snsData.images.push(...part.sns.images);
  Object.assign(snsData.photoWith, part.sns.photoWith);
  loadedParts.add(part.journeyId);
}
addJourneyPart(sharedPartData);
// The parts that come with the game: none in a production build, every one on the development server and in the unit
// tests (journey-part-files.ts), which then read any journey's content at once.
for (const data of Object.values(bundledParts)) addJourneyPart(data);
const partFile = (journeyId: string) => `./generated/journey-parts/${journeyId}.json`;
const pendingParts = new Map<string, Promise<void>>();
/**
 * A journey's English part (content:build, scripts/english-build.ts): its stories compiled with their English, and the
 * fingerprints of their scenes. In English play it is loaded with the journey's content and takes the Japanese stories'
 * place (a save remembers its language, so it never meets the other language's stories). A journey without English has none.
 */
type EnglishPart = { journeyId: string; stories: Record<string, string>; sceneFingerprints: Record<string, string> };
const englishLoaders: Record<string, () => Promise<unknown>> = import.meta.glob("./generated/english/*.json", { import: "default" });
const englishLoaded = new Set<string>();
const englishFile = (journeyId: string) => `./generated/english/${journeyId}.json`;
function addEnglishPart(data: unknown, journeyId: string): void {
  const part = data as EnglishPart;
  if (part?.journeyId !== journeyId || typeof part.stories !== "object") throw new Error(`Journey English mismatch: ${journeyId}`);
  Object.assign(stories, part.stories);
  for (const scene of scenes) {
    const fingerprint = part.sceneFingerprints[scene.story.knot ? `${scene.story.storyId}#${scene.story.knot}` : scene.story.storyId];
    if (fingerprint) (scene as { fingerprint: string }).fingerprint = fingerprint;
  }
  englishLoaded.add(journeyId);
}
const needsEnglish = (journeyId: string) => inEnglish && !englishLoaded.has(journeyId) && !!englishLoaders[englishFile(journeyId)];
/** Whether the journey's content is loaded: its stories, quizzes and cities can be read (in English play, in English). */
export function journeyContentLoaded(journeyId: string): boolean {
  return loadedParts.has(journeyId) && !needsEnglish(journeyId);
}
/**
 * Load the journey's content (once; a failed load can be tried again). Rejects for a journey without a part, and when
 * its file cannot be loaded (offline, or a newer version of the game replaced it on the server).
 */
export function loadJourneyContent(journeyId: string): Promise<void> {
  if (journeyContentLoaded(journeyId)) return Promise.resolve();
  const load = partLoaders[partFile(journeyId)];
  if (!load) return Promise.reject(new Error(`Unknown journey content: ${journeyId}`));
  let pending = pendingParts.get(journeyId);
  if (!pending) {
    const loadEnglish = needsEnglish(journeyId) ? englishLoaders[englishFile(journeyId)]() : Promise.resolve(undefined);
    pending = Promise.all([loadedParts.has(journeyId) ? undefined : load(), loadEnglish]).then(([data, english]) => {
      if (data !== undefined) addJourneyPart(data, journeyId);
      if (english !== undefined) addEnglishPart(english, journeyId);
    }).finally(() => pendingParts.delete(journeyId));
    pendingParts.set(journeyId, pending);
  }
  return pending;
}
/** Load the content of every journey (Debug and the asset preview, which open any journey's scenes). */
export async function loadAllJourneyContent(): Promise<void> {
  await Promise.all(Object.keys(partLoaders).map((file) => loadJourneyContent(file.slice(file.lastIndexOf("/") + 1, -".json".length))));
}

/** The album's illustrations (content:build lists each journey's public/assets/album/; album-images.ts) of the journeys loaded. */
/** The album image a line's `# photo:` or `# recall:` names, by its ID. */
export function getAlbumImage(imageId: string): AlbumImage | undefined {
  return albumImages.find((image) => image.id === imageId);
}
/**
 * The SNS (content:build reads each journey's stories/posts/<city>.ink; src/content/sns.ts) of the journeys loaded: the
 * posts in file order, the SNS pictures and the people the album's photos show (`# photo_with:`).
 */
/** The SNS's own picture (a journey's public/assets/sns/), by its ID. */
export function getSnsImage(imageId: string): SnsData["images"][number] | undefined {
  return snsData.images.find((image) => image.id === imageId);
}
/** 旅の図鑑's terms of every journey, each with its journey (content:build lists them; src/content/glossary.ts). */
export const glossaryTerms: readonly ListedTerm[] = trusted<typeof glossaryListSchema>(glossaryData);
/** The terms of a journey, in the order of its glossary/terms.json. */
export function journeyTerms(journeyId: string): ListedTerm[] {
  return glossaryTerms.filter((term) => term.journeyId === journeyId);
}
/** The scenes' `cond("…")` texts (per story) and the condition each text stands for (content:build, scripts/scene-conditions.ts). */
export const sceneConditions = trusted<typeof sceneConditionsSchema>(sceneConditionData);
/** The mini-games' pictures of every layer (content:build lists each public/assets/minigames/; src/minigames/art.ts). */
export const miniGameArt: readonly MiniGameArt[] = trusted<typeof miniGameArtListSchema>(miniGameArtData);
export const tagContext = {
  effectIds: effects.map((effect) => effect.id),
  backgroundIds: Object.keys(presentation.backgrounds),
  emotionIds: Object.keys(presentation.emotions),
  /** The images a line's `# photo:` and `# recall:` may name: the album images of the journeys loaded (filled as each loads). */
  photoIds: albumPhotoIds as readonly string[],
  localWordIds: localWords.map((word) => word.id),
  /** The terms a line's `# term:` may name (旅の図鑑, every journey's). */
  termIds: glossaryTerms.map((term) => term.id),
  /** The people a line's `# speaker: <person ID>` may name (progression/story.json people of every journey). */
  personIds: storyState.people.map((person) => person.id),
  /** The people a line's `# unnamed` may name: those with a call (callJa) until they give their name (2026-11-27). */
  calledPersonIds: storyState.people.filter((person) => person.callJa).map((person) => person.id),
  /** The pictures a # minigame:'s art.<slot> may name (ID → served path). */
  miniGameArt: Object.fromEntries(miniGameArt.map((image) => [image.id, image.path])) as Readonly<Record<string, string>>,
  /** The tourism photos a # minigame:'s backdrop slot may name (ID → served path; docs/13 2.12). */
  miniGamePhotos: Object.fromEntries(tourismAssets.map((asset) => [asset.id, asset.path])) as Readonly<Record<string, string>>,
};
export type {
  BattleDefinition,
  BattleReasoning,
  QuizDefinition,
  QuizQuestion,
  DateDefinition,
  EffectDefinition,
} from "./schemas";
export type {
  LandmarkDefinition,
  TourismAsset,
  TourismClue,
  ObservationRegion,
} from "./tourism-schemas";
export type { DateDestination } from "./date-destinations";
export type { AlbumImage } from "./album-images";
export type { LocalWord } from "./local-words";
export type { GlossaryTerm, ListedTerm } from "./glossary";
export type { Tour, TourStep, TourLeg, TourEventStep, TourOffer } from "./tour-schemas";
export type { Outfit, Shop } from "./shop";
export type {
  EpisodeDefinition,
  StoryBattle,
  JourneyConfig,
} from "./journey-schemas";

export { encounters } from "./encounters";
