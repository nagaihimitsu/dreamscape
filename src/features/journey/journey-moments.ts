import { cityContents, dates, encounters, getAlbumImage, type DateDefinition } from "../../content";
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

// The journey's moments (2026-11-11 user decision) as pure rules, apart from their screens: the title card when a
// 話 begins, the recap when a saved game is resumed, the packing when the party leaves a city and the credit roll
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

/** Whether the occasion has run or started its main part: its scene (a visit's: its landmark's scene, with its guide and observation; docs/17 stage 3b). */
const mainPartBegun = (occasion: NonNullable<GameState["occasion"]>) =>
  occasion.ran.includes("scene") || occasion.at === "main:scene";

/**
 * Whether a 話's own scene has begun (docs/17 stage 2b): its occasion from the map has started or run its scene; a landmark's scene
 * (its map event has the scene's ID; docs/17 stages 2c-2, 3c-1), its landmark's visit one of its parts.
 */
function storySceneBegun(state: GameState, sceneId: string): boolean {
  const occasion = state.occasion;
  if (occasion?.eventId !== sceneId) return false;
  if (occasion.kind === "visit") return mainPartBegun(occasion);
  return occasion.kind === "scene" && occasion.sceneId === sceneId && mainPartBegun(occasion);
}

/**
 * The 話 (a titled scene the map starts, storyScene; docs/17 stage 2b) whose first part began with this change (`previous` to
 * `next`): its scene opened, before which only the trip's, the ticket counter's and the inserted scenes ran. Only one not done
 * yet: a replay of a done one shows no title. A load or a resumed save is no change, so a scene the save brings back shows none either.
 */
export function openingStoryId(previous: GameState, next: GameState): string | null {
  const sceneId = next.occasion?.kind === "scene" ? next.occasion.sceneId : next.occasion?.kind === "visit" ? next.occasion.eventId ?? undefined : undefined;
  return sceneId && storyScene(sceneId) && !next.doneSceneIds.includes(sceneId) && storySceneBegun(next, sceneId) &&
    !storySceneBegun(previous, sceneId) ? sceneId : null;
}

/** The title card of a 話: its title (the names filled in), its map place's name (else its city's) and its photo. */
export type StoryTitleCard = { id: string; titleJa: string; placeJa: string; photo?: TourismAsset };

/** A 話's map place (its map event's place in its city). */
function storyScenePlace(scene: SceneEntry): { cityId: string; place: TravelPlace } | null {
  const cityId = scene.cityId!;
  const placeId = eventPlace(cityId, scene.id);
  const place = cityContents[cityId]?.travel.places.find((item) => item.id === placeId);
  return place ? { cityId, place } : null;
}

export function storyTitleCard(game: GameState, id: string): StoryTitleCard | null {
  const scene = storyScene(id);
  if (!scene) return null;
  const found = storyScenePlace(scene);
  const photo = found ? getPlacePhoto(found.cityId, found.place.id) : null;
  return { id, titleJa: withNames(scene.title!, game), placeJa: found?.place.nameJa ?? cityNameJa(scene.cityId!), ...(photo ? { photo } : {}) };
}

// ── 話の終わりの「完」の判 ───────────────────────────────────────────────────────────

/**
 * The date this change finished for the first time (2026-11-20 user decision: a date is stamped as a 話 is), or null:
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

/** The stamp of a finished date or a done 話 (`id`): its title (the names filled in), stamped with 「完」. */
export type ChapterStampCard = { id: string; titleJa: string };

export function chapterStampOf(game: Pick<GameState, "playerName" | "heroineName">, id: string): ChapterStampCard | null {
  const titleJa = stampedDate(id)?.titleJa ?? storyScene(id)?.title;
  return titleJa === undefined ? null : { id, titleJa: withNames(titleJa, game) };
}

/**
 * The city this change cleared (completedCityIds only grows, as a scene's clear tag applies: docs/17 stage 2b), or null:
 * city_clear sounds then (docs/17 stage 3c-1: no finale of its own).
 */
export function clearedCityId(previous: Pick<GameState, "completedCityIds">, next: Pick<GameState, "completedCityIds">): string | null {
  return next.completedCityIds.find((id) => !previous.completedCityIds.includes(id)) ?? null;
}

// ── 前回までのあらすじ ───────────────────────────────────────────────────────────────

/** A photo as the credit roll shows it: the album's view and the city it was taken in. */
export type MomentPhoto = AlbumPhotoView & { cityId: string; cityJa: string };

function photoViews(album: readonly AlbumPhoto[], currentCityId: string): MomentPhoto[] {
  return albumPages(album, journeyAlbumContent(currentCityId)).flatMap((page) => page.photos.map((photo) => ({ ...photo, cityId: page.cityId, cityJa: page.cityJa })));
}

/**
 * The recap's picture (2026-11-13 user decision: it belongs to the same story as the text): an album photo of the 話 or date
 * (the author's illustration with its caption, else its place's name; no credit), or the photo of its place with
 * the place's name, as its reduced and cropped `recap` copy (840×560, sharp at 3×; content:build makes one for each
 * 話's place and each date destination's), and the photo's credit (`credit`).
 */
export type RecapPicture = { path: string; altJa: string; captionJa: string; credit?: TourismAsset };

/**
 * What the recap looks back on (2026-11-19 user decision: dates too; docs/17 stage 2b: 話): the thing finished last, a normal
 * date with a destination or a 話 (save `recapId`), with the place it happened at (a date's destination's place, or the 話's
 * place on the map) and that place's city. None before either is finished.
 */
export type RecapSubject = { kind: "date"; date: DateDefinition } | { kind: "scene"; scene: SceneEntry };

function recapSubject(game: Pick<GameState, "recapId">): RecapSubject | null {
  const date = dates.find((item) => item.id === game.recapId && item.destinationId);
  if (date) return { kind: "date", date };
  const scene = storyScene(game.recapId);
  return scene ? { kind: "scene", scene } : null;
}

function subjectPlace(subject: RecapSubject): { cityId: string; place: TravelPlace } | null {
  if (subject.kind === "scene") return storyScenePlace(subject.scene);
  const places = Object.values(cityContents).flatMap((city) => city.travel.places.map((place) => ({ cityId: city.travel.cityId, place })));
  return places.find(({ place }) => place.destinationIds?.includes(subject.date.destinationId!)) ?? null;
}

/**
 * The picture of the recap's subject: the latest album photo taken in its own story (subjectStoryIds); else the photo free
 * time's card shows for its place (getPlacePhoto) in its larger `recap` copy, with its credit; else none (a place without a
 * photo, or with only a placeholder).
 */
/** The stories a recap subject's own photos are taken in: a 話's knot, a date's story. */
export function subjectStoryIds(subject: RecapSubject): string[] {
  return subject.kind === "scene" ? [subject.scene.story.knot ?? subject.scene.story.storyId] : [subject.date.storyId];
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

/**
 * The recap of a resumed game: where and when the party is, the thing finished last (recapSubject: a 話's title, or a date's
 * clear title and record, else its title and description; the names filled in; the city it was in when that is not the city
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
 * A thing finished, looked back on (前回までのあらすじ): a 話's title (docs/17 stage 3c-1: its title only), or a date's clear title
 * and record, else the date's title and description (the names filled in); the city it was in, its place's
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
  const cityId = subject.kind === "scene" ? subject.scene.cityId : found?.cityId;
  const [titleJa, descriptionJa]: [string, string | undefined] = subject.kind === "scene" ? [subject.scene.title!, undefined]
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
