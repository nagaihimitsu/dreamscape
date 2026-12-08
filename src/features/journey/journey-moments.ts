import { cityContents, dates, encounters, episodes, getAlbumImage, landmarks, scenes, tourismAssets, type DateDefinition, type EpisodeDefinition } from "../../content";
import { derivedImagePath } from "../../content/derived-images";
import { getJourneyForCity } from "../../content/journeys";
import { getPlacePhoto } from "../../content/place-photo";
import type { TourismAsset } from "../../content/tourism-schemas";
import type { TravelPlace } from "../../content/travel-schemas";
import type { AlbumPhoto } from "../../domain/album-state";
import { isJourneyComplete } from "../../domain/city-travel";
import { isCarriedItem } from "../../domain/item-cities";
import { itemLines } from "../../domain/item-lines";
import type { GameState } from "../../domain/game";
import { eventPlace, storyScene } from "../../domain/moments";
import type { SceneEntry } from "../../content/scene-schemas";
import { withNames } from "../romance/names";
import { albumPages, type AlbumContent, type AlbumPhotoView } from "./album-pages";
import { formatTravelTime } from "./travel-time";
import { t } from "../../i18n";

// The journey's moments (2026-11-11 user decision) as pure rules, apart from their screens: the title card when an
// episode begins, the recap when a saved game is resumed, the packing when the party leaves a city and the credit roll
// at the end of a journey. Each reads the game (and the generated content) only; none writes anything or shows a
// relationship value.

/** The journey's cities in order and the album images' served paths, from the generated content (the album, the recap and the credit roll). */
export function journeyAlbumContent(currentCityId: string): AlbumContent {
  const cityIds = getJourneyForCity(currentCityId)?.cities.map((city) => city.id) ?? [currentCityId];
  return {
    cities: cityIds.flatMap((id) => {
      const content = cityContents[id];
      return content ? [{ id, nameJa: content.city.nameJa, hotelPlaceId: content.travelSettings.hotelPlaceId, places: content.travel.places }] : [];
    }),
    imagePathOf: (imageId) => getAlbumImage(imageId)?.path ?? null,
  };
}

const cityNameJa = (cityId: string) => cityContents[cityId]?.city.nameJa ?? cityId;

// ── 話の始まりの題名の札 ─────────────────────────────────────────────────────────────

/** The parts of a visit or a finale that are the episode itself (its guide, observation and quiz scene; a finale's scene). */
const EPISODE_PARTS: readonly string[] = ["guide", "observe", "scene"];

/** Whether the occasion has run or started one of its main parts (a visit's guide, observation or quiz scene, a finale's scene). */
const mainPartBegun = (occasion: NonNullable<GameState["occasion"]>) =>
  occasion.ran.some((part) => EPISODE_PARTS.includes(part)) || !!occasion.at?.startsWith("main:") || occasion.at === "left:observe";

/**
 * Whether the episode's own part has begun in this state: its occasion (the map's visit or finale) has run or started
 * one of its main parts, or (an episode started without an occasion) its guide, observation, quiz scene or finale scene is open.
 */
function episodeBegun(state: GameState, episode: EpisodeDefinition): boolean {
  const occasion = state.occasion;
  if (occasion?.eventId === episode.id && mainPartBegun(occasion)) return true;
  const quizSceneId = episode.sceneId ?? landmarks.find((item) => item.id === episode.landmarkId)?.sceneId;
  return (!!quizSceneId && state.activeScene?.sceneId === quizSceneId) ||
    (episode.landmarkId !== null && state.activeTourism?.landmarkId === episode.landmarkId);
}

/**
 * Whether a 話's own scene has begun (docs/17 stage 2b): its occasion from the map has started or run its scene; a special's (a
 * landmark's quiz scene that is its map event; docs/17 stage 2c-2), its landmark's visit one of its parts.
 */
function storySceneBegun(state: GameState, sceneId: string): boolean {
  const occasion = state.occasion;
  if (occasion?.eventId !== sceneId) return false;
  if (occasion.kind === "visit") return mainPartBegun(occasion);
  return occasion.kind === "scene" && occasion.sceneId === sceneId && (occasion.ran.includes("scene") || occasion.at === "main:scene");
}

/**
 * The episode (a landmark's main episode or a city finale) or the 話 (a titled scene the map starts, storyScene; docs/17 stage
 * 2b) whose first part began with this change (`previous` to `next`): its guide, observation, battle or scene opened, before
 * which only the trip's, the ticket counter's and the inserted scenes ran. Only one not completed yet: a replay or a retry of a
 * completed one shows no title. A load or a resumed save is no change, so a scene the save brings back shows none either.
 */
export function openingStoryId(previous: GameState, next: GameState): string | null {
  const sceneId = next.occasion?.kind === "scene" ? next.occasion.sceneId : next.occasion?.kind === "visit" ? next.occasion.eventId ?? undefined : undefined;
  if (sceneId && storyScene(sceneId) && !next.doneSceneIds.includes(sceneId) && storySceneBegun(next, sceneId) &&
    !storySceneBegun(previous, sceneId)) return sceneId;
  return episodes.find((episode) => episode.cityId === next.currentCityId && !next.completedEpisodeIds.includes(episode.id) &&
    episodeBegun(next, episode) && !episodeBegun(previous, episode))?.id ?? null;
}

/** The title card of an episode or a 話: its title (the names filled in), where it is (the landmark, the place, or the city of a finale) and its photo. */
export type StoryTitleCard = { id: string; titleJa: string; placeJa: string; finale: boolean; photo?: TourismAsset };

/** A 話's map place (its map event's place in its city). */
function storyScenePlace(scene: SceneEntry): { cityId: string; place: TravelPlace } | null {
  const cityId = scene.cityId!;
  const placeId = eventPlace(cityId, scene.id);
  const place = cityContents[cityId]?.travel.places.find((item) => item.id === placeId);
  return place ? { cityId, place } : null;
}

export function storyTitleCard(game: GameState, id: string): StoryTitleCard | null {
  const scene = storyScene(id);
  if (scene) {
    const found = storyScenePlace(scene);
    const photo = found ? getPlacePhoto(found.cityId, found.place.id) : null;
    return { id, titleJa: withNames(scene.title!, game), placeJa: found?.place.nameJa ?? cityNameJa(scene.cityId!), finale: false,
      ...(photo ? { photo } : {}) };
  }
  const episode = episodes.find((item) => item.id === id);
  if (!episode) return null;
  const landmark = landmarks.find((item) => item.id === episode.landmarkId);
  // The photo of the episode's place: the landmark's, or (a finale; docs/17 stage 2c-3a) its map event's place's.
  const placeId = landmark ? undefined : eventPlace(episode.cityId, episode.id);
  const photo = landmark ? tourismAssets.find((asset) => asset.id === landmark.imageAssetId)
    : placeId ? getPlacePhoto(episode.cityId, placeId) ?? undefined : undefined;
  return {
    id, titleJa: withNames(episode.titleJa, game), placeJa: landmark?.nameJa ?? cityNameJa(episode.cityId),
    finale: episode.kind === "city_finale", ...(photo ? { photo } : {}),
  };
}

// ── 話の終わりの「完」の判 ───────────────────────────────────────────────────────────

/**
 * The episode this change completed (`previous` to `next`; the last one when several were, as a finale recorded with the
 * stop before it), or null. completedEpisodeIds only grows as episodes are completed (chapter.ts recordEpisodes): a replay
 * or a retry of a completed episode completes nothing, and a load or a new game is no change.
 */
export function completedEpisodeId(previous: Pick<GameState, "completedEpisodeIds">, next: Pick<GameState, "completedEpisodeIds">): string | null {
  return next.completedEpisodeIds.filter((id) => !previous.completedEpisodeIds.includes(id) && episodes.some((episode) => episode.id === id)).at(-1) ?? null;
}

/**
 * The date this change finished for the first time (2026-11-20 user decision: a date is stamped as an episode is), or null:
 * a date with a destination, as 旅の記録 keeps (travel-log.ts). playedDateIds only grows on a date's first finish
 * (game.ts), so a replay finishes nothing new.
 */
export function completedDateId(previous: Pick<GameState, "playedDateIds">, next: Pick<GameState, "playedDateIds">): string | null {
  return next.playedDateIds.filter((id) => !previous.playedDateIds.includes(id) && stampedDate(id)).at(-1) ?? null;
}

/**
 * The 話 (docs/17 stage 2b) this change first finished, or null: doneSceneIds only grows on a scene's first finish (scene.ts), so a
 * repeat finishes nothing new.
 */
export function completedStorySceneId(previous: Pick<GameState, "doneSceneIds">, next: Pick<GameState, "doneSceneIds">): string | null {
  return next.doneSceneIds.filter((id) => !previous.doneSceneIds.includes(id) && storyScene(id)).at(-1) ?? null;
}

function stampedDate(id: string): DateDefinition | undefined {
  return dates.find((date) => date.id === id && date.destinationId);
}

/** The stamp of a completed episode, a finished date or a done 話 (`id`): its title (the names filled in), stamped with 「完」. */
/** `finale`: a city finale's (its city is cleared: city_clear sounds as it lands, in place of the stamp's sound). */
export type ChapterStampCard = { id: string; titleJa: string; finale?: true };

export function chapterStampOf(game: Pick<GameState, "playerName" | "heroineName">, id: string): ChapterStampCard | null {
  const episode = episodes.find((item) => item.id === id);
  const titleJa = episode?.titleJa ?? stampedDate(id)?.titleJa ?? storyScene(id)?.title;
  return titleJa === undefined ? null : { id, titleJa: withNames(titleJa, game), ...(episode?.kind === "city_finale" ? { finale: true as const } : {}) };
}

// ── 前回までのあらすじ ───────────────────────────────────────────────────────────────

/** A photo as the credit roll shows it: the album's view and the city it was taken in. */
export type MomentPhoto = AlbumPhotoView & { cityId: string; cityJa: string };

function photoViews(album: readonly AlbumPhoto[], currentCityId: string): MomentPhoto[] {
  return albumPages(album, journeyAlbumContent(currentCityId)).flatMap((page) => page.photos.map((photo) => ({ ...photo, cityId: page.cityId, cityJa: page.cityJa })));
}

/**
 * The recap's picture (2026-11-13 user decision: it belongs to the same story as the text): an album photo of the episode
 * (the author's illustration with its caption, else its place's name; no credit), or the photo of the episode's place with
 * the place's name, as its reduced and cropped `recap` copy (840×560, sharp at 3×; content:build makes one for each
 * episode's place), and the photo's credit (`credit`).
 */
export type RecapPicture = { path: string; altJa: string; captionJa: string; credit?: TourismAsset };

/**
 * The stories an episode's own parts are read from, as the album records a photo's story (album.ts lineOnScreen): its
 * landmark's guide (the observation has no line), its landmark's quiz scene (docs/17 stage 2c-2), a city finale's scene (2c-3a) and the epilogue its `# then:` opens (2c-3b). A date's, an
 * encounter's or an inserted scene's story is never one, even at the same place or in the same place file (the Red Fort's
 * file holds both its own battle and Delhi's finale).
 */
function episodeStoryIds(episode: EpisodeDefinition): string[] {
  const landmark = landmarks.find((item) => item.id === episode.landmarkId);
  const quiz = scenes.find((scene) => scene.id === (episode.sceneId ?? landmark?.sceneId));
  const then = quiz?.then && "scene" in quiz.then ? quiz.then.scene : undefined;
  const epilogue = episode.kind === "city_finale" ? scenes.find((scene) => scene.id === then) : undefined;
  return [landmark?.guideStoryId, ...[quiz, epilogue].map((scene) => scene && (scene.story.knot ?? scene.story.storyId))].filter((id) => id !== undefined);
}

/**
 * What the recap looks back on (2026-11-19 user decision: dates too; docs/17 stage 2b: 話 too): the thing finished last, a
 * normal date with a destination or a 話 finished after the last episode (save `recapId`), else the last episode completed;
 * with the place it happened at (a date's destination's place, or the episode's or the 話's place on the map; content:build
 * checks that each episode has its map event) and that place's city.
 */
export type RecapSubject = { kind: "episode"; episode: EpisodeDefinition } | { kind: "date"; date: DateDefinition } | { kind: "scene"; scene: SceneEntry };

function recapSubject(game: Pick<GameState, "recapId" | "completedEpisodeIds">): RecapSubject | null {
  const date = dates.find((item) => item.id === game.recapId && item.destinationId);
  if (date) return { kind: "date", date };
  const scene = storyScene(game.recapId);
  if (scene) return { kind: "scene", scene };
  const episode = episodes.find((item) => item.id === game.completedEpisodeIds.at(-1));
  return episode ? { kind: "episode", episode } : null;
}

function subjectPlace(subject: RecapSubject): { cityId: string; place: TravelPlace } | null {
  const places = Object.values(cityContents).flatMap((city) => city.travel.places.map((place) => ({ cityId: city.travel.cityId, place })));
  if (subject.kind === "date") return places.find(({ place }) => place.destinationIds?.includes(subject.date.destinationId!)) ?? null;
  if (subject.kind === "scene") return storyScenePlace(subject.scene);
  const { episode } = subject;
  return places.find(({ cityId, place }) => cityId === episode.cityId && place.id === eventPlace(episode.cityId, episode.id)) ?? null;
}

/**
 * The picture of the recap's subject: the latest album photo taken in its own story (an episode's parts, episodeStoryIds;
 * a date's story); else the photo free time's card shows for its place (getPlacePhoto) in its larger `recap` copy, with
 * its credit; else none (a place without a photo, or with only a placeholder).
 */
/** The stories a recap subject's own photos are taken in: an episode's parts (episodeStoryIds), a date's story, a 話's knot. */
export function subjectStoryIds(subject: RecapSubject): string[] {
  if (subject.kind === "scene") return [subject.scene.story.knot ?? subject.scene.story.storyId];
  return subject.kind === "date" ? [subject.date.storyId] : episodeStoryIds(subject.episode);
}

/** The photo of a recap subject's place (free time's card photo, its larger `recap` copy, with its credit), or null. */
export function subjectPlacePicture(subject: RecapSubject): RecapPicture | null {
  const found = subjectPlace(subject);
  const asset = found ? getPlacePhoto(found.cityId, found.place.id) : null;
  return found && asset ? { path: derivedImagePath(asset, "recap"), altJa: asset.altJa, captionJa: found.place.nameJa, credit: asset } : null;
}

function subjectPicture(game: Pick<GameState, "album" | "currentCityId">, subject: RecapSubject): RecapPicture | null {
  const own = subjectStoryIds(subject);
  const photo = photoViews(game.album.filter((item) => own.includes(item.storyId)), game.currentCityId).at(-1);
  if (photo) return { path: photo.path, altJa: photo.altJa, captionJa: photo.caption ?? photo.placeJa };
  return subjectPlacePicture(subject);
}

/** The picture of an episode in the recap (subjectPicture). */
export function recapPicture(game: Pick<GameState, "album" | "currentCityId">, episode: EpisodeDefinition): RecapPicture | null {
  return subjectPicture(game, { kind: "episode", episode });
}

/**
 * The recap of a resumed game: where and when the party is, the thing finished last (recapSubject: an episode's clear
 * title and record, or a date's (its clear title and record, else its title and description); the names filled in; the city it was in when that is not the city
 * now), its picture (subjectPicture) and her line looking back on its place (the first of the place's `recapLinesJa` that
 * holds now). Null before anything is finished: there is nothing to recap yet (the header shows the place and time).
 */
export type ResumeRecap = {
  cityJa: string;
  whenJa: string;
  /** A 話 has no record under its title (docs/17 stage 2b: its scene has a title only). */
  chapter: { titleJa: string; descriptionJa?: string; cityJa?: string };
  photo?: RecapPicture;
  /** Her few words looking back, with the city of the place for her face's costume. */
  heroine?: { textJa: string; cityId: string };
};

/**
 * A thing finished, looked back on (前回までのあらすじ): its clear title and record (an
 * episode's, or a date's, else the date's title and description; the names filled in), the city it was in, its place's
 * name, its picture (subjectPicture) and her line looking back on its place (the first of the place's `recapLinesJa` that
 * holds now).
 */
export type LookBack = {
  titleJa: string;
  descriptionJa?: string;
  cityId?: string;
  placeJa?: string;
  photo?: RecapPicture;
  heroine?: { textJa: string; cityId: string };
};

export function lookBackOf(game: GameState, subject: RecapSubject): LookBack {
  const found = subjectPlace(subject);
  const cityId = subject.kind === "episode" ? subject.episode.cityId : subject.kind === "scene" ? subject.scene.cityId : found?.cityId;
  const [titleJa, descriptionJa]: [string, string | undefined] = subject.kind === "episode"
    ? [subject.episode.clearTitleJa, subject.episode.clearDescriptionJa]
    : subject.kind === "scene" ? [subject.scene.title!, undefined]
    : [subject.date.clearTitleJa ?? subject.date.titleJa, subject.date.clearDescriptionJa ?? subject.date.descriptionJa];
  const photo = subjectPicture(game, subject);
  const line = found ? itemLines(game, found.place.recapLinesJa)?.[0] : undefined;
  return {
    titleJa: withNames(titleJa, game), ...(descriptionJa !== undefined ? { descriptionJa: withNames(descriptionJa, game) } : {}),
    ...(cityId ? { cityId } : {}),
    ...(found ? { placeJa: found.place.nameJa } : {}),
    ...(photo ? { photo } : {}),
    ...(found && line !== undefined ? { heroine: { textJa: withNames(line, game), cityId: found.cityId } } : {}),
  };
}

export function resumeRecap(game: GameState): ResumeRecap | null {
  const subject = recapSubject(game);
  if (!subject) return null;
  const look = lookBackOf(game, subject);
  return {
    cityJa: cityNameJa(game.currentCityId),
    whenJa: t("{day}日目 {time}", { day: game.travel.day, time: formatTravelTime(game.travel.minute) }),
    chapter: {
      titleJa: look.titleJa, ...(look.descriptionJa !== undefined ? { descriptionJa: look.descriptionJa } : {}),
      ...(look.cityId && look.cityId !== game.currentCityId ? { cityJa: cityNameJa(look.cityId) } : {}),
    },
    ...(look.photo ? { photo: look.photo } : {}),
    ...(look.heroine ? { heroine: look.heroine } : {}),
  };
}

// ── 荷造りの場面 ─────────────────────────────────────────────────────────────────────

export type PackedItem = { id: string; nameJa: string; iconPath?: string };
/** The packing of a departure: the held items that go along (carried through the journey) and those left in the city left. */
export type Packing = { fromCityJa: string; toCityJa: string; carried: PackedItem[]; left: PackedItem[] };

const packedView = (item: (typeof encounters.items)[number]): PackedItem =>
  ({ id: item.id, nameJa: item.nameJa, ...(item.iconPath ? { iconPath: item.iconPath } : {}) });

/**
 * What a departure would take and leave now (the departure's dialog 「{都市}へ出発」, 2026-11-13): the held items that go on
 * to the next city (registered to be carried through the journey: isCarriedItem, as leaveForNextCity keeps them; on a round
 * trip, `roundTrip`, every held item) and those that stay in this city, in the catalog's order. Both empty when nothing is held.
 */
export function departureLuggage(state: Pick<GameState, "inventory">, roundTrip = false): { carried: PackedItem[]; left: PackedItem[] } {
  const held = encounters.items.filter((item) => state.inventory[item.id] === "held");
  const goes = (itemId: string) => roundTrip || isCarriedItem(itemId);
  return { carried: held.filter((item) => goes(item.id)).map(packedView), left: held.filter((item) => !goes(item.id)).map(packedView) };
}

/**
 * The packing of the departure this change made (`previous` in the city left, `next` in the next city: the departure's
 * scenes ran before, as leaveForNextCity leaves the items behind after them): the items held on arriving (an item
 * carried through the journey keeps its status) and the items the departure left behind, in the catalog's order.
 * Null when the change departed nowhere or no item was held.
 */
export function packingOf(previous: GameState, next: GameState): Packing | null {
  if (previous.currentCityId === next.currentCityId) return null;
  const view = packedView;
  const carried = encounters.items.filter((item) => next.inventory[item.id] === "held").map(view);
  const left = encounters.items.filter((item) => next.inventory[item.id] === "left_behind" && previous.inventory[item.id] !== "left_behind").map(view);
  if (!carried.length && !left.length) return null;
  return { fromCityJa: cityNameJa(previous.currentCityId), toCityJa: cityNameJa(next.currentCityId), carried, left };
}

// ── 旅の終わりのエンドロール ─────────────────────────────────────────────────────────

/** This change ended the journey: its last city cleared (its epilogue's `# on_done: clear`; isJourneyComplete turned true). */
export const journeyEnded = (previous: GameState, next: GameState) => !isJourneyComplete(previous) && isJourneyComplete(next);

/** A city of the credit roll: its name and the album's photos taken there (2026-11-20 user decision: no clear titles or people met). */
export type EndRollCity = { id: string; nameJa: string; photos: MomentPhoto[] };
export type EndRoll = { journeyJa: string; cities: EndRollCity[] };

/**
 * The credit roll of the journey: each city of the journey in its order with the album's photos taken there (no names
 * of the two: 2026-11-21 user decision). Never a relationship value.
 */
export function endRollOf(game: GameState): EndRoll {
  const journey = getJourneyForCity(game.currentCityId);
  const photos = photoViews(game.album, game.currentCityId);
  const cityIds = journey?.cities.map((city) => city.id) ?? [game.currentCityId];
  return {
    journeyJa: journey?.nameJa ?? "",
    cities: cityIds.map((id) => ({
      id,
      nameJa: cityNameJa(id),
      photos: photos.filter((photo) => photo.cityId === id),
    })),
  };
}
