import type { z } from "zod";
import { type wordMeaningsSchema } from "./word-meanings";
import { type learningDetailsSchema } from "./learning-details";
import type { Translation } from "./learning-schema";
import { type localWordsCatalogSchema, type LocalWord } from "./local-words";
import { type journeySchema } from "./journey-schemas";
import type { TourismCatalog } from "./tourism-schemas";
import type { travelCatalogSchema, travelSettingsSchema } from "./travel-schemas";
import { bundledParts, englishLoaders, partLoaders } from "./journey-part-files";
import { journeyIndex } from "./journey-index";
import { addCatalogParts, gameCatalog, sharedPart } from "./game-catalogs";
import { addEnglishText, inEnglish, localizeContent } from "../i18n";
import { type tourCatalogSchema, type Tour } from "./tour-schemas";
import { type shopCatalogSchema, type Outfit, type Shop } from "./shop";
import { type dateDestinationsSchema } from "./date-destinations";
import responseProfileData from "./generated/content/romance/response_profiles.json";
import { type dialogueReactionCatalogSchema } from "./dialogue-reactions";
import { type dialogueExpressionCatalogSchema } from "./dialogue-expressions";
import { sceneGivenClues, type storyStateCatalogSchema, type GeneratedScenes, type SceneEntry } from "./scene-schemas";
import type { SnsData } from "./sns";
import type { AlbumImage } from "./album-images";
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
 * A catalog as the game holds it (src/content/game-catalogs.ts: the shared part's, with each opened journey's part added
 * in place), which content:build wrote as its schema gives it (scripts/game-forms.ts gameForm, which also makes sure that
 * checking it again would change nothing): the game reads it without checking it again (2026-11-29: on a slow phone those
 * checks were a large part of the start). Only its type comes from the schema.
 */
const trusted = <S extends z.ZodType>(kind: string) => gameCatalog<z.output<S>>(kind);
// English play shows no Japanese for the quizzes' English (2026-11-29 user decision): no word meanings, no explanations of
// the English notes, no translations (addJourneyPart) and no Japanese words of a quiz or a post (withoutJapaneseHelp).
export const wordMeanings = inEnglish ? {} : trusted<typeof wordMeaningsSchema>("learning/word-meanings.json").words;
export const learningDetails = inEnglish ? { schemaVersion: 1 as const, questions: {} } : trusted<typeof learningDetailsSchema>("learning/details.json");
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
// The catalogs below hold the shared part's entries and those of each journey opened so far (loadJourneyContent; the
// development server and the unit tests open every journey at once). Each is the same array or object throughout.
/** The words of the countries visited, of the journeys loaded (learning/local-words.json; `# local_word:` teaches one). */
export const localWords: readonly LocalWord[] = trusted<typeof localWordsCatalogSchema>("learning/local-words.json").words;
export const battles = trusted<typeof battleCatalogSchema>("battles/catalog.json").battles;
export const journeyConfig = trusted<typeof journeySchema>("progression/journey.json");
export const episodes = journeyConfig.episodes;
/**
 * The scenes content:build listed (place files, one-scene files' heads, today's encounter catalogs; scene-schemas.ts).
 * content:build checks the file against generatedScenesSchema as it writes it (scripts/content-outputs.ts), and the schema
 * fills nothing in: the game does not check it again (2026-11-29: the largest check of the title's start on a slow phone).
 */
const generatedScenes = gameCatalog<GeneratedScenes>("scenes.json");
export const scenes: readonly SceneEntry[] = generatedScenes.scenes;
/** The declared story state: flags, people and named conditions (progression/story.json). */
export const storyState = trusted<typeof storyStateCatalogSchema>("progression/story.json");
const tourism = gameCatalog<TourismCatalog>("tourism/catalog.json");
export const landmarks = tourism.landmarks;
export const tourismAssets = tourism.assets;
export const tourismClues = tourism.clues;
/**
 * The clues a scene gives (`# clue:`, `# on_done: clue`; 2026-11-18), read from the scene list each time (the unit tests
 * add scenes to it): the save check accepts them without their landmark's visit, and 手がかり帳 shows them as heard.
 */
export const sceneGivenClueIds = (): ReadonlySet<string> => sceneGivenClues(scenes);
// City files, including each unpublished prototype, are the single registration source: a city, its travel file (places,
// routes, events) and its travel settings come with its journey's part (below), so adding a city does not require a
// separate runtime list.
export type CityContent = {
  city: ReturnType<typeof citySchema.parse>;
  travel: ReturnType<typeof travelCatalogSchema.parse>;
  travelSettings: ReturnType<typeof travelSettingsSchema.parse>;
};
/** The cities of the journeys whose content is loaded (loadJourneyContent below), by city ID. */
export const cityContents: Record<string, CityContent> = Object.create(null);
function registerCity(cityId: string, cityData: unknown, travelData: unknown, settingsData: unknown): void {
  // The city's files in their schemas' form (scripts/game-forms.ts journeyPartForms): not checked again.
  const city = cityData as CityContent["city"] | undefined;
  if (city?.id !== cityId || cityContents[city.id])
    throw new Error(`Invalid or duplicate city registration: ${cityId}`);
  const travel = travelData as CityContent["travel"];
  const travelSettings = settingsData as CityContent["travelSettings"];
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
export const tours: Tour[] = trusted<typeof tourCatalogSchema>("tours.json");
/** The tours of a city, in file order. */
export function getCityTours(cityId: string): Tour[] {
  return tours.filter((tour) => tour.cityId === cityId);
}
export function getTour(tourId: string): Tour | undefined {
  return tours.find((tour) => tour.id === tourId);
}
/** Free time's shops and the heroine's outfits they sell, of the journeys loaded (shop/catalog.json; src/content/shop.ts). */
export const shopCatalog = trusted<typeof shopCatalogSchema>("shop/catalog.json");
/** The shop of a city (at most one), or undefined. */
export function getCityShop(cityId: string): Shop | undefined {
  return shopCatalog.shops.find((shop) => shop.cityId === cityId);
}
export function getOutfit(outfitId: string): Outfit | undefined {
  return shopCatalog.outfits.find((outfit) => outfit.id === outfitId);
}
export const progression = trusted<typeof progressionSchema>("romance/progression.json");
export const dates = trusted<typeof dateCatalogSchema>("romance/date_catalog.json").dates;
export const dateDestinations = trusted<typeof dateDestinationsSchema>("romance/date_destinations.json").destinations;
export const effects = trusted<typeof effectCatalogSchema>("romance/effect_catalog.json").effects;
// The core layer gives this catalog whole (no journey has a part of it): read from the generated mirror.
export const responseProfiles = (responseProfileData as unknown as z.output<typeof responseProfileCatalogSchema>).profiles;
export { balance } from "./balance";
export const presentation = trusted<typeof presentationSchema>("romance/presentation.json");
export const dialogueReactions = trusted<typeof dialogueReactionCatalogSchema>("presentation/dialogue-reactions.json");
export const dialogueExpressions = trusted<typeof dialogueExpressionCatalogSchema>("presentation/dialogue-expressions.json");
/** The compiled stories of the journeys whose content is loaded, by story ID. */
export const stories: Record<string, string> = Object.create(null);

/**
 * A journey's part of the content (content:build, scripts/content-outputs.ts journeyParts): the stories, quizzes and
 * cities' travel of its folder, the bulk of the content. A production build serves each part as a plain file, its pack
 * (journeys/<journeyId>/pack-<hash>.json, src/content/journey-part-files.ts), that the page reads when the journey opens
 * (loadJourneyContent; src/app/JourneyContentGate.tsx), so the title and a journey download no other journey's part.
 * The core layer's part (normally empty) comes with the game.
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
  travel: Record<string, unknown>; cities: Record<string, unknown>; settings: Record<string, unknown>;
  translations: Record<string, Translation>; albumImages: AlbumImage[];
  sns: Omit<SnsData, "schemaVersion">;
  /** The journey's part of each catalog the game reads through the parts (src/content/game-catalogs.ts), by catalog. */
  catalogs: Record<string, unknown>;
};
const loadedParts = new Set<string>();
function addJourneyPart(data: unknown, journeyId?: string): void {
  const part = data as JourneyPart;
  if (typeof part?.journeyId !== "string" || typeof part.quizzes !== "object") throw new Error(`Invalid journey content: ${journeyId ?? "shared"}`);
  if (journeyId !== undefined && part.journeyId !== journeyId) throw new Error(`Journey content mismatch: ${journeyId}`);
  if (loadedParts.has(part.journeyId)) return;
  // A journey's part comes as content:build wrote it (scripts/localized-content-plugin.ts leaves it): in English play, its
  // texts are put in English here, once its journey's English is in (loadJourneyContent).
  if (data !== sharedPart) localizeContent(part);
  if (inEnglish) withoutJapaneseHelp([part.quizzes, part.sns]);
  // The shared part's catalogs are the catalogs the game holds: a journey's part is added to them.
  if (data !== sharedPart) addCatalogParts(part.catalogs);
  for (const [id, quiz] of Object.entries(part.quizzes)) battleQuizzes[id] = quiz;
  for (const [cityId, travel] of Object.entries(part.travel)) registerCity(cityId, part.cities[cityId], travel, part.settings[cityId]);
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
  refreshTagContext();
}
// The parts that come with the game: none in a production build, every one on the development server and in the unit
// tests (journey-part-files.ts), which then read any journey's content at once (in the journeys' order, as content:build
// merged them: the catalog's, which is the manifests' order).
function addBundledParts(): void {
  addJourneyPart(sharedPart);
  const order = journeyIndex.journeys.map((journey) => journey.id);
  const ordered = [...order.filter((journeyId) => Object.hasOwn(bundledParts, journeyId)),
    ...Object.keys(bundledParts).filter((journeyId) => !order.includes(journeyId))];
  for (const journeyId of ordered) addJourneyPart(bundledParts[journeyId]);
}
const pendingParts = new Map<string, Promise<void>>();
/**
 * A journey's English part (content:build, scripts/english-build.ts; journey-part-files.ts englishLoaders): its stories
 * compiled with their English, the fingerprints of their scenes and, in a production build, the English of its part's
 * texts (`text`, scripts/journey-parts-build.ts). In English play it is loaded with the journey's content and takes the
 * Japanese stories' place (a save remembers its language, so it never meets the other language's stories). A journey
 * without English has none.
 */
type EnglishPart = { journeyId: string; stories: Record<string, string>; sceneFingerprints: Record<string, string>; text?: Record<string, string> };
const englishLoaded = new Set<string>();
/** The checked English part of `journeyId` in `data`. */
function englishPartOf(data: unknown, journeyId: string): EnglishPart {
  const part = data as EnglishPart;
  if (part?.journeyId !== journeyId || typeof part.stories !== "object") throw new Error(`Journey English mismatch: ${journeyId}`);
  return part;
}
/** Take the English stories and fingerprints of the journey (its part is in: the scenes come with it). */
function addEnglishPart(part: EnglishPart, journeyId: string): void {
  Object.assign(stories, part.stories);
  for (const scene of scenes) {
    const fingerprint = part.sceneFingerprints[scene.story.knot ? `${scene.story.storyId}#${scene.story.knot}` : scene.story.storyId];
    if (fingerprint) (scene as { fingerprint: string }).fingerprint = fingerprint;
  }
  englishLoaded.add(journeyId);
}
const needsEnglish = (journeyId: string) => inEnglish && !englishLoaded.has(journeyId) && Object.hasOwn(englishLoaders, journeyId);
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
  const load = partLoaders[journeyId];
  if (!load) return Promise.reject(new Error(`Unknown journey content: ${journeyId}`));
  let pending = pendingParts.get(journeyId);
  if (!pending) {
    const loadEnglish = needsEnglish(journeyId) ? englishLoaders[journeyId]() : Promise.resolve(undefined);
    pending = Promise.all([loadedParts.has(journeyId) ? undefined : load(), loadEnglish]).then(([data, english]) => {
      const englishPart = english === undefined ? undefined : englishPartOf(english, journeyId);
      // The English of the part's texts first: the part is put in English as it is added.
      addEnglishText(englishPart?.text);
      if (data !== undefined) addJourneyPart(data, journeyId);
      if (englishPart !== undefined) addEnglishPart(englishPart, journeyId);
    }).finally(() => pendingParts.delete(journeyId));
    pendingParts.set(journeyId, pending);
  }
  return pending;
}
/** Load the content of every journey (Debug and the asset preview, which open any journey's scenes). */
export async function loadAllJourneyContent(): Promise<void> {
  await Promise.all(Object.keys(partLoaders).map((journeyId) => loadJourneyContent(journeyId)));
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
export const glossaryTerms: readonly ListedTerm[] = trusted<typeof glossaryListSchema>("glossary.json");
/** The terms of a journey, in the order of its glossary/terms.json. */
export function journeyTerms(journeyId: string): ListedTerm[] {
  return glossaryTerms.filter((term) => term.journeyId === journeyId);
}
/** The scenes' `cond("…")` texts (per story) and the condition each text stands for (content:build, scripts/scene-conditions.ts). */
export const sceneConditions = trusted<typeof sceneConditionsSchema>("scene-conditions.json");
/** The mini-games' pictures of every layer (content:build lists each public/assets/minigames/; src/minigames/art.ts). */
export const miniGameArt: readonly MiniGameArt[] = trusted<typeof miniGameArtListSchema>("minigame-art.json");
/**
 * What a line's tags may name, of the content loaded: worked out again each time a journey's part is added
 * (refreshTagContext), so read it from this object when a tag is read (never kept from before).
 */
export const tagContext = {
  effectIds: [] as string[],
  backgroundIds: [] as string[],
  emotionIds: [] as string[],
  /** The images a line's `# photo:` and `# recall:` may name: the album images of the journeys loaded (filled as each loads). */
  photoIds: albumPhotoIds as readonly string[],
  localWordIds: [] as string[],
  /** The terms a line's `# term:` may name (旅の図鑑, every journey's). */
  termIds: [] as string[],
  /** The people a line's `# speaker: <person ID>` may name (progression/story.json people of the journeys loaded). */
  personIds: [] as string[],
  /** The people a line's `# unnamed` may name: those with a call (callJa) until they give their name (2026-11-27). */
  calledPersonIds: [] as string[],
  /** The pictures a # minigame:'s art.<slot> may name (ID → served path). */
  miniGameArt: {} as Record<string, string>,
  /** The tourism photos a # minigame:'s backdrop slot may name (ID → served path; docs/13 2.12). */
  miniGamePhotos: {} as Record<string, string>,
};
function refreshTagContext(): void {
  Object.assign(tagContext, {
    effectIds: effects.map((effect) => effect.id),
    backgroundIds: Object.keys(presentation.backgrounds),
    emotionIds: Object.keys(presentation.emotions),
    localWordIds: localWords.map((word) => word.id),
    termIds: glossaryTerms.map((term) => term.id),
    personIds: storyState.people.map((person) => person.id),
    calledPersonIds: storyState.people.filter((person) => person.callJa).map((person) => person.id),
    miniGameArt: Object.fromEntries(miniGameArt.map((image) => [image.id, image.path])),
    miniGamePhotos: Object.fromEntries(tourismAssets.map((asset) => [asset.id, asset.path])),
  });
}
addBundledParts();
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
