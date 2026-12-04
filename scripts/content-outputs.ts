import { copyFileSync, existsSync, mkdirSync, readdirSync, readFileSync, rmdirSync, rmSync, statSync, utimesSync, writeFileSync } from "node:fs";
import path from "node:path";
import { generatedPublicDirectory, mirrorDirectory, type CatalogKind } from "./content-layout";
import type { MergedCatalog } from "./catalog-merge";
import { journeyCatalogOf, listFiles, type ContentSources } from "./content-sources";
import { imageJourneyIndex, servingLayer } from "./image-rights";
import { JOURNEY_PART_MARKER } from "./dist-guard";
import { JOURNEY_FILES_FILE, type JourneyFiles } from "./journey-files";
import { WITHHELD_FILES_FILE, type WithheldFiles } from "./withheld-files";
import { derivedImageDirectory } from "../src/content/code-images";
import { DEFAULT_BACKGROUND_ID } from "../src/content/default-background";
import { generatedScenesSchema } from "../src/content/scene-schemas";
import { tourCatalogSchema } from "../src/content/tour-schemas";
import { glossaryListSchema } from "../src/content/glossary";
import { miniGameArtListSchema } from "../src/minigames/art";
import { sceneConditionsSchema } from "../src/content/condition-schemas";
import { gameForm, type CityForm } from "./game-forms";
import { journeyFilesShip, type Journey } from "../src/content/journey-catalog";
import { catalogFields, partRule, type MergedKind } from "../src/content/catalog-rules";
import { CORE_LAYER, provenanceOwners, splitValue, type Owners } from "./catalog-split";
import { normalizeEncounterCatalog, encounterCatalogSchema } from "../src/content/encounter-schemas";
import { encounterEntryRulesSchema } from "../src/content/encounter-entry-rules";
import { characterCatalogSchema } from "../src/content/character-assets";
import { soundCatalogSchema } from "../src/content/sounds";
import { storyFileOf } from "../src/content/story-address";
import { miniGameUseListSchema } from "../src/minigames/uses";
import { sceneAudioSchema } from "../src/content/scene-audio";
import { musicDataSchema } from "../src/content/music";
import { ambienceDataSchema } from "../src/content/ambience";
import { audioLayersSchema } from "../src/content/audio-layers";
import type { GENERATED_FILE_RULES } from "../src/content/catalog-rules";

// The outputs of content:build, written after the content was validated:
// the compiled stories and quizzes, the generated mirror of the merged
// catalogs (src/content/generated/content/) and the served static files
// (src/content/generated/public/, with the reduced photo copies of derived-images.ts), the list of the served files
// by the journey they belong to (journey-files.ts) and the list of those a production build leaves out (withheld-files.ts).

export const GENERATED_DIRECTORY = "src/content/generated";
/** How the outputs were built: `{ extraJourneyFolders: { <journeyId>: <folder> } }`, empty without extra journey folders. */
export const BUILD_INFO_FILE = `${GENERATED_DIRECTORY}/build-info.json`;
/** Which journey provides each tourism image, for the credits list (image-rights.ts imageJourneyIndex). */
export const IMAGE_JOURNEYS_FILE = `${GENERATED_DIRECTORY}/image-journeys.json`;
/** The shared default background alone (src/content/title-backdrop.ts: the title reads it before the game's files). */
export const TITLE_BACKDROP_FILE = `${GENERATED_DIRECTORY}/title-backdrop.json`;
/** Every journey's album images (album-images.ts albumImagesOf; the game reads each journey's from its journey part). */
export const ALBUM_IMAGES_FILE = `${GENERATED_DIRECTORY}/album-images.json`;
/** The SNS of every journey (sns-posts.ts validateSns; the game reads each journey's from its journey part). */
export const SNS_FILE = `${GENERATED_DIRECTORY}/sns.json`;
/** The SNS file of a build without posts. */
const NO_SNS = { schemaVersion: 1, posts: [], images: [], photoWith: {} };
/** 旅の図鑑's terms of every journey, with their journeys (glossary-terms.ts glossaryTermsOf; read by src/content/index.ts). */
export const GLOSSARY_FILE = `${GENERATED_DIRECTORY}/glossary.json`;
/** Every layer's mini-game pictures (minigame-art.ts miniGameArtOf; read by src/content/index.ts). */
export const MINI_GAME_ART_FILE = `${GENERATED_DIRECTORY}/minigame-art.json`;
/** Where the stories use the mini-games (scene-walk.ts; read by the tests and Debug's 「ミニゲームの見本」). */
export const MINI_GAME_USES_FILE = `${GENERATED_DIRECTORY}/minigame-uses.json`;
/** Every registered sound's volume by ID (sound-files.ts soundVolumesOf; read by src/audio/sound-effects.ts). */
export const SOUND_VOLUMES_FILE = `${GENERATED_DIRECTORY}/sound-volumes.json`;
/** The music: every track's volume and credit, and where each journey plays them (music-files.ts musicDataOf; src/audio/bgm.ts). */
export const MUSIC_FILE = `${GENERATED_DIRECTORY}/music.json`;
/** The music file of a build without music: nothing plays. */
const NO_MUSIC = { schemaVersion: 1, sources: [], tracks: [], root: null, journeys: {} };
/** The ambience: every track's volume and credit, and each journey's places' own (ambience-files.ts ambienceDataOf; src/audio/ambience.ts). */
export const AMBIENCE_FILE = `${GENERATED_DIRECTORY}/ambience.json`;
/** The ambience file of a build without ambience: nothing plays. */
const NO_AMBIENCE = { schemaVersion: 1, sources: [], tracks: [], journeys: {} };
/** Which layer gives each sound, track and ambience track, and each journey's voices (audio-layers.ts audioLayersOf; Debug's 音と演出の見本). */
export const AUDIO_LAYERS_FILE = `${GENERATED_DIRECTORY}/audio-layers.json`;
/** Each scene's voiced lines and # bgm: tracks (scene-audio.ts sceneAudioOf; the music room, src/features/journey/music-room.ts). */
export const SCENE_AUDIO_FILE = `${GENERATED_DIRECTORY}/scene-audio.json`;
/**
 * What 「出典・権利の一覧」 lists of the core layer (creditsData; src/content/credits.ts CreditsPart): the sound effects',
 * the music's and the ambience's sources it gives. Only src/content/credits-data.ts imports it.
 */
export const CREDITS_FILE = `${GENERATED_DIRECTORY}/credits.json`;
/**
 * What the list shows of each journey, one file per journey (creditsData): its photos, the names of the places they
 * show, and its sounds', music's and ambience's sources. A production build serves each as a file of the journey's pack
 * (scripts/journey-parts-build.ts), fetched when the list opens.
 */
export const JOURNEY_CREDITS_DIRECTORY = `${GENERATED_DIRECTORY}/journey-credits`;

/**
 * Write every output of a validated build into `root`. `derivedFiles` (served
 * path → file) are the reduced photo copies of derived-images.ts, served with
 * the public files.
 */
export function writeContentOutputs(
  root: string,
  sources: ContentSources,
  validated: { stories: Record<string, string>; quizzes: Record<string, unknown>; tours?: readonly unknown[];
    catalogOverrides?: Partial<Record<CatalogKind, unknown>>;
    sceneConditions?: { conditions: Record<string, unknown>; stories: Record<string, string[]> };
    scenes?: { scenes: unknown[] }; albumImages?: readonly unknown[]; sns?: unknown; glossaryTerms?: readonly unknown[]; miniGameArt?: readonly unknown[]; miniGameUses?: readonly unknown[]; soundVolumes?: Readonly<Record<string, number>>;
    music?: unknown; ambience?: unknown; audioLayers?: unknown; sceneAudio?: unknown;
    /** Each city's files as the game reads them (game-forms.ts journeyPartForms; absent: as the sources give them). */
    cityForms?: Readonly<Record<string, CityForm>> },
  derivedFiles: ReadonlyMap<string, string> = new Map(),
): void {
  const directory = path.join(root, GENERATED_DIRECTORY);
  mkdirSync(directory, { recursive: true });
  // Records whether development-only journey folders (the sample journey) are part of these outputs.
  const buildInfo = { extraJourneyFolders: sources.tree.extraJourneyFolders ?? {} };
  writeFileSync(path.join(root, BUILD_INFO_FILE), `${JSON.stringify(buildInfo, null, 2)}\n`);
  writeFileSync(path.join(directory, "quizzes.json"), `${JSON.stringify(validated.quizzes, null, 2)}\n`);
  // The files the game reads through the parts (PART_FILES), as the game reads them (in their schemas' form): each is also
  // written whole below, every journey together, for the tools and the tests.
  const partFiles: Record<PartFile, unknown> = {
    // Every journey's tours (tour design stage 2a).
    "tours.json": gameForm(tourCatalogSchema, validated.tours ?? [], "tours.json"),
    // The scenes' cond("…") texts and their conditions (scripts/scene-conditions.ts; read by src/domain/scene-conditions.ts).
    "scene-conditions.json": gameForm(sceneConditionsSchema, validated.sceneConditions ?? { conditions: {}, stories: {} }, "scene-conditions.json"),
    // The scene list (scripts/scene-table.ts; the schema only checks, it fills nothing in).
    "scenes.json": gameForm(generatedScenesSchema, validated.scenes ?? { scenes: [] }, "scenes.json"),
    // Which journey gives each tourism photo (the reduced copies' folders, the credits list).
    "image-journeys.json": imageJourneyIndex(sources),
    // 旅の図鑑's terms.
    "glossary.json": gameForm(glossaryListSchema, validated.glossaryTerms ?? [], "glossary.json"),
    // The mini-games' pictures.
    "minigame-art.json": gameForm(miniGameArtListSchema, validated.miniGameArt ?? [], "minigame-art.json"),
    // Where the stories play the mini-games (旅の記録's ミニゲーム集).
    "minigame-uses.json": gameForm(miniGameUseListSchema, validated.miniGameUses ?? [], "minigame-uses.json"),
    // What each scene lets the player hear (旅の音楽室).
    "scene-audio.json": gameForm(sceneAudioSchema, validated.sceneAudio ?? { schemaVersion: 1, stories: {} }, "scene-audio.json"),
    // The sounds the game may play and their volumes (src/audio/sound-effects.ts).
    "sound-volumes.json": validated.soundVolumes ?? {},
    // The music: every track's volume and credit, and where each journey plays them (src/audio/bgm.ts).
    "music.json": gameForm(musicDataSchema, validated.music ?? NO_MUSIC, "music.json"),
    // The ambience: every track's volume and credit, and each journey's places' own (src/audio/ambience.ts).
    "ambience.json": gameForm(ambienceDataSchema, validated.ambience ?? NO_AMBIENCE, "ambience.json"),
    // Which layer gives each sound, track and ambience track, and each journey's voices (Debug's 音と演出の見本 only): each
    // journey's pack brings its own, so that the game's files name no journey (編パック計画の段階2e).
    "audio-layers.json": gameForm(audioLayersSchema, validated.audioLayers ?? { schemaVersion: 1, layers: [] }, "audio-layers.json"),
  };
  writeFileSync(path.join(directory, "tours.json"), `${JSON.stringify(partFiles["tours.json"], null, 2)}\n`);
  writeFileSync(path.join(directory, "stories.json"), `${JSON.stringify(validated.stories, null, 2)}\n`);
  // The game reads the stories, quizzes, cities, quiz translations, album images, SNS, catalogs and the files above per
  // journey (src/content/index.ts, loadJourneyContent): the other files keep every journey together for the tools and the tests.
  const catalogs = partCatalogValues(sources, validated.catalogOverrides ?? {});
  writeJourneyParts(root, journeyParts(sources, validated.stories, validated.quizzes, { albumImages: validated.albumImages, sns: validated.sns,
    cityForms: validated.cityForms, translations: validated.catalogOverrides?.["learning/translations.json"], catalogs, files: partFiles }));
  writeFileSync(path.join(directory, "scene-conditions.json"), `${JSON.stringify(partFiles["scene-conditions.json"], null, 2)}\n`);
  writeFileSync(path.join(directory, "scenes.json"), `${JSON.stringify(partFiles["scenes.json"], null, 2)}\n`);
  writeFileSync(path.join(root, IMAGE_JOURNEYS_FILE), `${JSON.stringify(partFiles["image-journeys.json"], null, 2)}\n`);
  // The album's illustrations of every journey, for the tools and the tests (the game reads each journey's from its part).
  writeFileSync(path.join(root, ALBUM_IMAGES_FILE), `${JSON.stringify(validated.albumImages ?? [], null, 2)}\n`);
  // The SNS of every journey, for the tools and the tests (the game reads each journey's from its part).
  writeFileSync(path.join(root, SNS_FILE), `${JSON.stringify(validated.sns ?? NO_SNS, null, 2)}\n`);
  writeFileSync(path.join(root, GLOSSARY_FILE), `${JSON.stringify(partFiles["glossary.json"], null, 2)}\n`);
  writeFileSync(path.join(root, MINI_GAME_ART_FILE), `${JSON.stringify(partFiles["minigame-art.json"], null, 2)}\n`);
  // The mini-game uses (Debug's room imports the file, so it is written even with none: `[]`).
  writeFileSync(path.join(root, MINI_GAME_USES_FILE), `${JSON.stringify(validated.miniGameUses ?? [], null, 2)}\n`);
  writeFileSync(path.join(root, SOUND_VOLUMES_FILE), `${JSON.stringify(partFiles["sound-volumes.json"], null, 2)}\n`);
  // The music and the ambience of every journey, for the tools, the tests and Debug's 音と演出の見本 (the game reads each journey's from its part).
  writeFileSync(path.join(root, MUSIC_FILE), `${JSON.stringify(partFiles["music.json"], null, 2)}\n`);
  writeFileSync(path.join(root, AMBIENCE_FILE), `${JSON.stringify(partFiles["ambience.json"], null, 2)}\n`);
  // The audio by layer, every journey together, for the tools and the tests (Debug reads each journey's from its part).
  writeFileSync(path.join(root, AUDIO_LAYERS_FILE), `${JSON.stringify(partFiles["audio-layers.json"], null, 2)}\n`);
  writeFileSync(path.join(root, SCENE_AUDIO_FILE), `${JSON.stringify(validated.sceneAudio ?? { schemaVersion: 1, stories: {} }, null, 2)}\n`);
  // The game imports the validated, merged catalogs only from this mirror.
  // The catalogs the game reads at its start come in their schemas' form (content-validation.ts, game-forms.ts).
  writeContentMirror(sources, mirrorDirectory(root), validated.catalogOverrides, validated.cityForms);
  const presentation = JSON.parse(readFileSync(path.join(mirrorDirectory(root), "romance/presentation.json"), "utf8")) as
    { backgrounds?: Record<string, unknown> };
  writeFileSync(path.join(root, TITLE_BACKDROP_FILE), `${JSON.stringify(presentation.backgrounds?.[DEFAULT_BACKGROUND_ID] ?? {}, null, 2)}\n`);
  // Vite serves and builds the game's images from this folder (publicDir in vite.config.ts).
  assemblePublicDirectory(new Map([...sources.publicFiles, ...derivedFiles]), generatedPublicDirectory(root));
  // Which journey each served file belongs to (the production build sorts its files by it for 「オフラインで遊ぶ」), and
  // of those the files of the journeys players cannot open yet: the production build leaves them out.
  const providers = new Map([...sources.publicFiles].map(([served, file]): [string, string | null] => {
    const layer = servingLayer(sources, file);
    return [served, layer.type === "journey" ? layer.id : null];
  }));
  const journeys = journeyCatalogOf(sources).journeys;
  const owned = journeyFiles(journeys, providers, derivedFiles.keys());
  writeFileSync(path.join(root, JOURNEY_FILES_FILE), `${JSON.stringify(owned, null, 2)}\n`);
  writeFileSync(path.join(root, WITHHELD_FILES_FILE), `${JSON.stringify(withheldOf(journeys, owned), null, 2)}\n`);
}

/**
 * The served files of each journey (journey-files.ts): every file it serves from its public/ folder (`publicFiles`:
 * served path → the journey whose folder gives it, null for the root public/), and the reduced copies of its photos
 * (`derivedPaths`, in its derivedImageDirectory). Each journey is a key, in catalog order, even with no file; the
 * paths are sorted. A served file in no journey's list belongs to every journey (the root public/).
 */
export function journeyFiles(
  journeys: readonly Pick<Journey, "id">[],
  publicFiles: ReadonlyMap<string, string | null>,
  derivedPaths: Iterable<string>,
): JourneyFiles {
  const derived = [...derivedPaths];
  return { schemaVersion: 1, journeys: Object.fromEntries(journeys.map((journey) => [journey.id, [
    ...[...publicFiles].filter(([, journeyId]) => journeyId === journey.id).map(([served]) => served),
    ...derived.filter((served) => served.startsWith(derivedImageDirectory(journey.id))),
  ].sort()])) };
}

/** Of the journeys' files (journeyFiles), those of the journeys whose files do not ship (journeyFilesShip). */
function withheldOf(journeys: readonly Pick<Journey, "id" | "status">[], owned: JourneyFiles): WithheldFiles {
  return { schemaVersion: 1, journeys: Object.fromEntries(journeys.filter((journey) => !journeyFilesShip(journey))
    .map((journey) => [journey.id, owned.journeys[journey.id]])) };
}

/**
 * The served files a production build leaves out (withheld-files.ts): the files (journeyFiles) of every journey whose
 * files do not ship (journeyFilesShip: one players cannot open yet). Each such journey is a key, in catalog order, even
 * with no file; the paths are sorted.
 */
export function withheldFiles(
  journeys: readonly Pick<Journey, "id" | "status">[],
  publicFiles: ReadonlyMap<string, string | null>,
  derivedPaths: Iterable<string>,
): WithheldFiles {
  return withheldOf(journeys, journeyFiles(journeys, publicFiles, derivedPaths));
}

/** A journey's part of the game's content (src/content/index.ts reads it, through journey-part-files.ts). */
export type JourneyPart = {
  /** JOURNEY_PART_MARKER (scripts/dist-guard.ts) and the journey ID: the production build check finds each part's file by it. */
  marker: string;
  journeyId: string;
  /** The compiled stories of the journey's folder, by story ID. */
  stories: Record<string, string>;
  /** The quizzes of the journey's folder (not the examples), by quiz ID. */
  quizzes: Record<string, unknown>;
  /** The travel file (places, routes, events) of each city of the journey's folder, by city ID. */
  travel: Record<string, unknown>;
  /** The quizzes' Japanese translations the journey's folder gives (learning/translations.json), by question key. */
  translations: Record<string, unknown>;
  /** The journey's album images (generated/album-images.json's of this journey). */
  albumImages: unknown[];
  /** The journey's SNS: its posts and pictures, and who the album's photos of this journey show (generated/sns.json's). */
  sns: { posts: unknown[]; images: unknown[]; photoWith: Record<string, unknown> };
  /** Each city of the journey's folder (its data file's city) and its travel settings (travelSettings), by city ID. */
  cities: Record<string, unknown>;
  settings: Record<string, unknown>;
  /**
   * The journey's part of each catalog of PART_CATALOGS and each generated file of PART_FILES (scripts/catalog-split.ts),
   * by catalog kind or file name: the game adds it to the shared part's when the journey opens (src/content/game-catalogs.ts).
   * The shared part holds each whole but for the journeys' parts (every list and record, empty when the core layer gives none of it).
   */
  catalogs: Record<string, unknown>;
};
/** Where the game's journey parts are: `<journeyId>.json` each (production builds load each when its journey opens). */
export const JOURNEY_PARTS_DIRECTORY = `${GENERATED_DIRECTORY}/journey-parts`;
/** The part of the core layer (content/ outside the journeys), loaded with the game; normally empty. */
export const SHARED_PART_FILE = `${GENERATED_DIRECTORY}/shared-part.json`;

/**
 * Split the validated stories and quizzes and the cities' travel files by the layer that provides them: one part per
 * journey folder (an empty one for a journey without any), and the core layer's (`shared`, whose marker is not a
 * journey's: it comes with the game).
 */
export function journeyParts(
  sources: Pick<ContentSources, "layers" | "storyFiles" | "quizFiles" | "cities"> & Partial<Pick<ContentSources, "catalogs" | "tourFiles">>,
  stories: Readonly<Record<string, string>>, quizzes: Readonly<Record<string, unknown>>,
  extras: { albumImages?: readonly unknown[]; sns?: unknown; cityForms?: Readonly<Record<string, CityForm>>; translations?: unknown;
    /** The catalogs to split (partCatalogValues), by catalog. */
    catalogs?: Partial<Record<MergedKind, unknown>>;
    /** The generated files to split (PART_FILES), by name. */
    files?: Partial<Record<PartFile, unknown>> } = {},
): { shared: JourneyPart; journeys: JourneyPart[] } {
  const part = (journeyId: string, marker = `${JOURNEY_PART_MARKER}${journeyId}`): JourneyPart =>
    ({ marker, journeyId, stories: {}, quizzes: {}, travel: {}, translations: {}, albumImages: [], sns: { posts: [], images: [], photoWith: {} },
      cities: {}, settings: {}, catalogs: {} });
  const shared = part(CORE_LAYER, "dreamscape-core-part");
  const journeys = new Map(sources.layers.filter((layer) => layer.type === "journey").map((layer) => [layer.id, part(layer.id)]));
  const of = (layer: string) => journeys.get(layer) ?? shared;
  const storyLayer = new Map(sources.storyFiles.map((story) => [story.id, story.layer]));
  for (const [id, compiled] of Object.entries(stories)) of(storyLayer.get(id) ?? CORE_LAYER).stories[id] = compiled;
  const quizLayer = new Map(sources.quizFiles.filter((quiz) => !quiz.example)
    .map((quiz) => [(quiz.data as { id?: unknown } | null)?.id, quiz.layer] as const));
  for (const [id, quiz] of Object.entries(quizzes)) of(quizLayer.get(id) ?? CORE_LAYER).quizzes[id] = quiz;
  for (const city of sources.cities) {
    const form = extras.cityForms?.[city.id];
    of(city.layer).travel[city.id] = form?.travel ?? city.travel;
    of(city.layer).cities[city.id] = form?.city ?? city.data;
    of(city.layer).settings[city.id] = form?.settings ?? city.settings;
  }
  // A translation goes with the layer of the file that gives it (the merged catalog's provenance).
  const translations = sources.catalogs?.["learning/translations.json"];
  const translationFiles = translations?.provenance.keys.questions ?? {};
  const layerOfFile = (file: string) => sources.layers.find((layer) => layer.type === "journey" &&
    path.resolve(file).startsWith(`${path.resolve(layer.directory)}${path.sep}`))?.id ?? CORE_LAYER;
  for (const [key, entry] of Object.entries(((extras.translations ?? translations?.value) as { questions?: Record<string, unknown> } | undefined)?.questions ?? {}))
    of(translationFiles[key] ? layerOfFile(translationFiles[key]) : "core").translations[key] = entry;
  // The album images and the SNS carry their journey.
  const journeyOf = (item: unknown) => of(String((item as { journeyId?: unknown }).journeyId ?? "core"));
  for (const image of extras.albumImages ?? []) journeyOf(image).albumImages.push(image);
  const sns = extras.sns as { posts?: unknown[]; images?: unknown[]; photoWith?: Record<string, unknown> } | undefined;
  for (const post of sns?.posts ?? []) journeyOf(post).sns.posts.push(post);
  for (const image of sns?.images ?? []) journeyOf(image).sns.images.push(image);
  const albumJourney = new Map((extras.albumImages ?? []).map((image) => [(image as { id: string }).id, image]));
  for (const [imageId, people] of Object.entries(sns?.photoWith ?? {})) {
    const image = albumJourney.get(imageId);
    (image ? journeyOf(image) : shared).sns.photoWith[imageId] = people;
  }
  // The catalogs, each split by the layers that give its items and keys.
  const layerOf = (layer: string) => {
    if (layer !== CORE_LAYER && !journeys.has(layer)) throw new Error(`A catalog's part of an unknown layer: ${layer}`);
    return of(layer);
  };
  const encounterLayers = new Map<string, string>();
  const storyLayerOf = (address: unknown) => storyLayer.get(storyFileOf(String(address))) ?? CORE_LAYER;
  // What a check adds to a catalog after its merged items: the encounters a place file inserts (with their stories), and
  // their entry rules and those of the encounters' head tags (with their encounters).
  const added: Partial<Record<MergedKind, Partial<Owners>>> = {
    "encounters/catalog.json": { item: (name, _index, item) => {
      if (name !== "encounters") throw new Error(`encounters/catalog.json: cannot tell which layer gives ${name}`);
      return storyLayerOf((item as { storyId?: unknown }).storyId);
    } },
    "encounters/entry-rules.json": { item: (_name, _index, item) => {
      const encounterId = String((item as { encounterId?: unknown }).encounterId);
      const layer = encounterLayers.get(encounterId);
      if (layer === undefined) throw new Error(`encounters/entry-rules.json: an entry rule of an unknown encounter ${encounterId}`);
      return layer;
    } },
  };
  for (const [kind, value] of Object.entries(extras.catalogs ?? {}) as [MergedKind, unknown][]) {
    const fields = catalogFields(kind);
    const merged = sources.catalogs?.[kind];
    if (!fields || !merged) throw new Error(`${kind}: no merged catalog to split for the journeys' parts`);
    const owners = provenanceOwners(kind, merged, layerOfFile, added[kind]);
    if (kind === "encounters/catalog.json")
      ((value as { encounters?: { id: string }[] }).encounters ?? []).forEach((item, index) => encounterLayers.set(item.id, owners.item("encounters", index, item)));
    const split = splitValue(value, { mode: "nested", fields }, owners);
    shared.catalogs[kind] = split.shared;
    for (const [layer, fragment] of split.journeys) layerOf(layer).catalogs[kind] = fragment;
  }
  // The generated files, each item and key with the layer of what it comes from.
  const cityLayer = new Map(sources.cities.map((city) => [city.id, city.layer]));
  const tourLayer = new Map((sources.tourFiles ?? []).map((tour) => [tour.id, tour.layer]));
  const field = (item: unknown, key: string) => (item as Record<string, unknown>)[key];
  const journeyField = (item: unknown) => (typeof field(item, "journeyId") === "string" ? String(field(item, "journeyId")) : CORE_LAYER);
  const soundCatalog = sources.catalogs?.["presentation/sounds.json"];
  const soundLayers = new Map(((soundCatalog?.value as { sounds?: { id: string }[] } | undefined)?.sounds ?? [])
    .map((sound, index) => [sound.id, layerOfFile(soundCatalog!.provenance.items.sounds[index])]));
  const conditionTexts = (extras.files?.["scene-conditions.json"] as { stories?: Record<string, string[]> } | undefined)?.stories ?? {};
  const conditionLayers = new Map<string, Set<string>>();
  for (const [storyId, texts] of Object.entries(conditionTexts))
    for (const text of texts) conditionLayers.set(text, (conditionLayers.get(text) ?? new Set()).add(storyLayerOf(storyId)));
  const unplaced = (file: string, at: string): never => { throw new Error(`${file}: cannot tell which layer gives ${at}`); };
  // The music's and the ambience's sources (the merged catalog's, in its order) and tracks (by ID) with their layers.
  const audioOwners = (file: PartFile, kind: MergedKind): Owners => {
    const catalog = sources.catalogs?.[kind];
    const listed = (name: string) => catalog?.provenance.items[name] ?? [];
    const tracks = ((catalog?.value as { tracks?: { id: string }[] } | undefined)?.tracks ?? []);
    const trackLayers = new Map(tracks.map((track, index) => [track.id, layerOfFile(listed("tracks")[index])]));
    return {
      item: (name, index, item) => {
        if (name === "sources" && listed("sources")[index] !== undefined) return layerOfFile(listed("sources")[index]);
        return (name === "tracks" ? trackLayers.get(String(field(item, "id"))) : undefined) ?? unplaced(file, `${name}[${index}]`);
      },
      key: (name, key) => (name === "journeys" ? [key] : unplaced(file, `${name}.${key}`)),
    };
  };
  const fileOwners: Record<PartFile, Owners> = {
    "tours.json": { item: (_name, _index, item) => tourLayer.get(String(field(item, "id"))) ?? cityLayer.get(String(field(item, "cityId"))) ??
      unplaced("tours.json", String(field(item, "id"))), key: () => unplaced("tours.json", "a key") },
    "scene-conditions.json": { item: () => unplaced("scene-conditions.json", "an item"), key: (name, key) =>
      name === "stories" ? [storyLayerOf(key)] : [...(conditionLayers.get(key) ?? [CORE_LAYER])] },
    "scenes.json": { item: (_name, _index, item) => storyLayerOf((field(item, "story") as { storyId: string }).storyId), key: () => unplaced("scenes.json", "a key") },
    "image-journeys.json": { item: () => unplaced("image-journeys.json", "an item"), key: (_name, key) => [key] },
    "glossary.json": { item: (_name, _index, item) => journeyField(item), key: () => unplaced("glossary.json", "a key") },
    "minigame-art.json": { item: (_name, _index, item) => journeyField(item), key: () => unplaced("minigame-art.json", "a key") },
    "minigame-uses.json": { item: (_name, _index, item) => storyLayerOf(field(item, "storyId")), key: () => unplaced("minigame-uses.json", "a key") },
    "scene-audio.json": { item: () => unplaced("scene-audio.json", "an item"), key: (_name, key) => [storyLayerOf(key)] },
    "sound-volumes.json": { item: () => unplaced("sound-volumes.json", "an item"), key: (_name, key) => [soundLayers.get(key) ?? unplaced("sound-volumes.json", key)] },
    "music.json": audioOwners("music.json", "presentation/music.json"),
    "ambience.json": audioOwners("ambience.json", "presentation/ambience.json"),
    "audio-layers.json": { item: (_name, _index, item) => String(field(item, "id")), key: () => unplaced("audio-layers.json", "a key") },
  };
  for (const [name, value] of Object.entries(extras.files ?? {}) as [PartFile, unknown][]) {
    const split = splitValue(value, partRule(name)!, fileOwners[name]);
    shared.catalogs[name] = split.shared;
    for (const [layer, fragment] of split.journeys) layerOf(layer).catalogs[name] = fragment;
  }
  return { shared, journeys: [...journeys.values()] };
}

/**
 * The generated files the game reads through the parts, by name in src/content/generated/ (src/content/catalog-rules.ts
 * GENERATED_FILE_RULES): split by journey as the catalogs are (journeyParts). The title plays its journey's own track
 * before the journey's part comes: the list of the journeys gives it (scripts/journey-parts-build.ts titleMusicOf).
 */
export type PartFile = keyof typeof GENERATED_FILE_RULES;

/**
 * The catalogs the game reads through the parts (src/content/game-catalogs.ts): the shared part holds each from the
 * game's start, and a journey's part its share of each (journeyParts). The catalogs the core layer gives whole
 * (romance/balance.json, romance/response_profiles.json) and the journeys' list (journeys/catalog.json) are read whole.
 */
export const PART_CATALOGS = [
  "battles/catalog.json",
  "encounters/catalog.json",
  "encounters/entry-rules.json",
  "learning/details.json",
  "learning/local-words.json",
  "learning/word-meanings.json",
  "presentation/characters.json",
  "presentation/dialogue-expressions.json",
  "presentation/dialogue-reactions.json",
  "presentation/sounds.json",
  "progression/journey.json",
  "progression/story.json",
  "romance/date_catalog.json",
  "romance/date_destinations.json",
  "romance/effect_catalog.json",
  "romance/presentation.json",
  "romance/progression.json",
  "shop/catalog.json",
  "tourism/catalog.json",
] as const satisfies readonly MergedKind[];

/**
 * Each catalog of PART_CATALOGS as the game reads it, from the generated mirror's (the catalog overrides, else the merged
 * sources): the mirror holds most in their schemas' form already (game-forms.ts GAME_CHECKED_CATALOGS); the others are
 * put in it here, so that the game reads none of them checking it again: the encounters with their shorthands written
 * out (normalizeEncounterCatalog), their entry rules, the characters and the sounds.
 */
export function partCatalogValues(sources: Pick<ContentSources, "catalogs">, overrides: Partial<Record<CatalogKind, unknown>>): Partial<Record<MergedKind, unknown>> {
  const value = (kind: MergedKind) => overrides[kind] ?? sources.catalogs[kind]?.value;
  const landmarks = (value("tourism/catalog.json") as { landmarks?: { id: string; cityId: string }[] } | undefined)?.landmarks ?? [];
  const forms: Partial<Record<MergedKind, (data: unknown) => unknown>> = {
    "encounters/catalog.json": (data) => gameForm(encounterCatalogSchema, normalizeEncounterCatalog(data, landmarks), "encounters/catalog.json"),
    "encounters/entry-rules.json": (data) => gameForm(encounterEntryRulesSchema, data, "encounters/entry-rules.json"),
    "presentation/characters.json": (data) => gameForm(characterCatalogSchema, data, "presentation/characters.json"),
    "presentation/sounds.json": (data) => gameForm(soundCatalogSchema, data, "presentation/sounds.json"),
  };
  return Object.fromEntries(PART_CATALOGS.flatMap((kind) => {
    const data = value(kind);
    return data === undefined ? [] : [[kind, forms[kind]?.(data) ?? data]];
  }));
}

/**
 * What the credits list reads of one part (CREDITS_FILE, JOURNEY_CREDITS_DIRECTORY), from its catalogs as the game reads
 * them: the photos and the journey that gives them, the names of the landmarks and backgrounds they show, the sound
 * effects' sources with what their sounds are for, and the music's and the ambience's with what their tracks are for.
 */
export function creditsData(catalogs: Readonly<Partial<Record<string, unknown>>>): unknown {
  type Landmark = { nameJa: string; imageAssetId: string; observationImageAssetIds?: string[] };
  type Uses = { sources?: unknown[]; useJa?: string };
  const tourism = (catalogs["tourism/catalog.json"] ?? {}) as { assets?: unknown[]; landmarks?: Landmark[] };
  const backgrounds = ((catalogs["romance/presentation.json"] ?? {}) as { backgrounds?: Record<string, { nameJa: string; imageAssetId?: string }> }).backgrounds ?? {};
  const imageJourneys = ((catalogs["image-journeys.json"] ?? {}) as { journeys?: Record<string, string[]> }).journeys ?? {};
  // The sources, and what the sounds or tracks made from them are for.
  const uses = (file: unknown, list: "sounds" | "tracks") => {
    const value = (file ?? {}) as { sources?: unknown[] } & Partial<Record<typeof list, Uses[]>>;
    return { sources: value.sources ?? [], sounds: (value[list] ?? []).map(({ useJa, sources }) => ({ useJa, sources })) };
  };
  return {
    assets: tourism.assets ?? [],
    landmarks: (tourism.landmarks ?? []).map(({ nameJa, imageAssetId, observationImageAssetIds }) => ({ nameJa, imageAssetId, observationImageAssetIds })),
    backgrounds: Object.fromEntries(Object.entries(backgrounds).map(([id, { nameJa, imageAssetId }]) => [id, { nameJa, imageAssetId }])),
    imageJourneys,
    sounds: uses(catalogs["presentation/sounds.json"], "sounds"),
    music: uses(catalogs["music.json"], "tracks"),
    ambience: uses(catalogs["ambience.json"], "tracks"),
  };
}

/**
 * Write the parts (journeyParts) and what the credits list reads of them (creditsData): each journey's in
 * JOURNEY_PARTS_DIRECTORY and JOURNEY_CREDITS_DIRECTORY (removing a journey's that is gone), the core layer's to
 * SHARED_PART_FILE and CREDITS_FILE.
 */
function writeJourneyParts(root: string, parts: ReturnType<typeof journeyParts>): void {
  const write = (directory: string, value: (part: JourneyPart) => unknown) => {
    mkdirSync(path.join(root, directory), { recursive: true });
    const files = new Map(parts.journeys.map((part) => [`${part.journeyId}.json`, part]));
    for (const file of readdirSync(path.join(root, directory))) if (!files.has(file)) rmSync(path.join(root, directory, file), { recursive: true, force: true });
    for (const [file, part] of files) writeFileSync(path.join(root, directory, file), `${JSON.stringify(value(part))}\n`);
  };
  write(JOURNEY_PARTS_DIRECTORY, (part) => part);
  write(JOURNEY_CREDITS_DIRECTORY, (part) => creditsData(part.catalogs));
  writeFileSync(path.join(root, SHARED_PART_FILE), `${JSON.stringify(parts.shared)}\n`);
  writeFileSync(path.join(root, CREDITS_FILE), `${JSON.stringify(creditsData(parts.shared.catalogs))}\n`);
}

/**
 * Write the validated merged view to `directory` (the generated mirror) with
 * the old `content/` relative paths: catalogs as formatted JSON, city and
 * travel files byte for byte. `overrides` replaces (or adds) whole catalogs
 * the validation derived (the encounters' head tags). Files are written in
 * place, unchanged files are left untouched and files no longer produced are removed.
 */
export function writeContentMirror(sources: ContentSources, directory: string, overrides: Partial<Record<CatalogKind, unknown>> = {},
  cityForms: Readonly<Record<string, CityForm>> = {}): void {
  const outputs = new Map<string, Buffer>();
  for (const [kind, merged] of Object.entries(sources.catalogs) as [CatalogKind, MergedCatalog][])
    outputs.set(kind, Buffer.from(`${JSON.stringify(merged.value, null, 2)}\n`));
  for (const [kind, value] of Object.entries(overrides))
    outputs.set(kind, Buffer.from(`${JSON.stringify(value, null, 2)}\n`));
  const json = (value: unknown) => Buffer.from(`${JSON.stringify(value, null, 2)}\n`);
  // Each city's sections of its data file, at the paths the game reads them from.
  for (const city of sources.cities) {
    const form = cityForms[city.id];
    outputs.set(`cities/${city.id}.json`, json(form ? form.city : city.data));
    outputs.set(`travel/${city.id}.json`, json(city.travel));
    outputs.set(`travel/${city.id}-settings.json`, json(form ? form.settings : city.settings));
  }
  const existing = existsSync(directory) ? listFiles(directory) : [];
  for (const relative of existing)
    if (!outputs.has(relative)) rmSync(path.join(directory, relative), { force: true });
  for (const [relative, data] of outputs) {
    const file = path.join(directory, relative);
    if (existsSync(file) && readFileSync(file).equals(data)) continue;
    mkdirSync(path.dirname(file), { recursive: true });
    writeFileSync(file, data);
  }
  removeEmptyDirectories(directory);
}

/**
 * Make `directory` hold exactly `files` (URL path → source file): remove the
 * files no source provides any more, and copy a file when its copy is missing
 * or differs in size or modification time (copies keep the source's time;
 * times within a millisecond count as equal). Returns the number of files
 * copied and removed.
 */
export function assemblePublicDirectory(files: ReadonlyMap<string, string>, directory: string): { copied: number; removed: number } {
  let removed = 0;
  for (const relative of existsSync(directory) ? listFiles(directory) : []) {
    if (files.has(relative)) continue;
    rmSync(path.join(directory, relative), { recursive: true, force: true });
    removed += 1;
  }
  removeEmptyDirectories(directory);
  let copied = 0;
  for (const [relative, source] of files) {
    const target = path.join(directory, relative);
    const from = statSync(source);
    const to = existsSync(target) ? statSync(target) : undefined;
    if (to?.isFile() && to.size === from.size && Math.abs(to.mtimeMs - from.mtimeMs) < 1) continue;
    if (to && !to.isFile()) rmSync(target, { recursive: true, force: true });
    mkdirSync(path.dirname(target), { recursive: true });
    copyFileSync(source, target);
    // Seconds as numbers keep sub-millisecond precision (a Date would round).
    utimesSync(target, from.atimeMs / 1000, from.mtimeMs / 1000);
    copied += 1;
  }
  return { copied, removed };
}

/** Remove empty directories below and including `directory`; true when it was removed. */
export function removeEmptyDirectories(directory: string): boolean {
  if (!existsSync(directory)) return false;
  let empty = true;
  for (const entry of readdirSync(directory, { withFileTypes: true })) {
    const removed = entry.isDirectory() && removeEmptyDirectories(path.join(directory, entry.name));
    if (!removed) empty = false;
  }
  if (empty) rmdirSync(directory);
  return empty;
}
