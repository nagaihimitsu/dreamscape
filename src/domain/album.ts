import { battles, cityContents, dates, landmarks, tagContext } from "../content";
import { getJourneyForCity } from "../content/journeys";
import type { StoryPhoto } from "../content/tags";
import type { AlbumPhoto } from "./album-state";
import { activeEpilogueStoryId } from "./epilogue";
import type { GameState } from "./game-state-schema";
import { screenFor } from "./screen";

// The album (2026-11-11 user decision): a line's `# photo:` puts its image in the saved album the first time the line
// is on screen in normal play. Pure rules; the game's action (applyPlayerAction) and a new game's start record, so a
// re-read, a reload, a replayed guide or a resumed save never adds the same image again. Debug plays in its own
// memory storage (src/dev/DebugMode.tsx), so nothing it records reaches the normal save.

/** What the line on screen puts in the save the first time it shows: its album photo and its 旅の図鑑 terms. */
export type RecordedLine = { photo?: StoryPhoto; termIds?: readonly string[] };

/**
 * The line on screen and the story it is read from, in the order of the screens (screen.ts): an encounter's, an
 * arrival's (once its title card has gone) or an epilogue's or a tour leg's narration, a sightseeing guide's, a
 * battle's talk, a date's. Null when no story line shows (free time, the observation, a battle's question, 交際開始).
 * The album and 旅の図鑑 (glossary.ts) record from it.
 */
export function lineOnScreen(state: GameState): { frame: RecordedLine; storyId: string } | null {
  const screen = screenFor(state);
  // (Under an arrival's city-name logo, its scene's first line is covered: none shows yet.)
  if (screen === "scene") return state.occasion?.logo ? null : { frame: state.activeScene!.frame, storyId: state.activeScene!.storyId };
  if (screen === "epilogue") {
    const active = state.activeEpilogue!;
    const storyId = activeEpilogueStoryId(active);
    return storyId ? { frame: active.frame, storyId } : null;
  }
  if (screen === "tourism") {
    const active = state.activeTourism!;
    const storyId = landmarks.find((landmark) => landmark.id === active.landmarkId)?.guideStoryId;
    return active.phase === "guide" && active.frame && storyId ? { frame: active.frame, storyId } : null;
  }
  if (screen === "battle") {
    const active = state.activeBattle!;
    const storyId = battles.find((battle) => battle.id === active.battleId)?.storyId;
    return active.phase === "dialogue" && active.frame && storyId ? { frame: active.frame, storyId } : null;
  }
  if (screen === "date") {
    const active = state.activeDate!;
    const storyId = dates.find((date) => date.id === active.dateId)?.storyId;
    return storyId ? { frame: active.frame, storyId } : null;
  }
  return null;
}

/**
 * The state with the photo of the line on screen added to its album: the line's `# photo:` image with its caption,
 * the city, the city's day and the minute of the game clock, the place the party is at (as the header shows them) and
 * the line's story. An image already in the album is never added again (the state comes back unchanged), whether the
 * line is read again, reloaded, replayed (a guide read again, a date played again: a line not read before still takes
 * its photo) or resumed from a save; but a photo kept from an earlier journey (`earlier`) is taken again, in its place. Called on the snapshot an action leaves (no revision of its own).
 */
export function recordAlbumPhoto(state: GameState): GameState {
  const shown = lineOnScreen(state);
  const photo = shown?.frame.photo;
  const kept = photo && state.album.find((entry) => entry.imageId === photo.imageId);
  if (!shown || !photo || (kept && !kept.earlier)) return state;
  const entry: AlbumPhoto = {
    imageId: photo.imageId,
    ...(photo.caption === undefined ? {} : { caption: photo.caption }),
    cityId: state.currentCityId,
    day: state.travel.day,
    minute: state.travel.minute,
    placeId: state.travel.currentPlaceId,
    storyId: shown.storyId,
  };
  // A photo kept from an earlier journey, taken again: this journey's now (where and when), in its place in the album.
  if (kept) return { ...state, album: state.album.map((item) => item === kept ? entry : item) };
  return { ...state, album: [...state.album, entry] };
}

/**
 * The photo an action has just put in the album (the last of `next`'s, when it has more than `previous`), for the notice
 * that says so (GameApp: AlbumPhotoNotice); null when it put none. Only an action adds a photo once a game runs (a load,
 * a new game or Debug's return is no action, and recordAlbumPhoto never adds an image already there).
 */
export function photoTaken(previous: Pick<GameState, "album">, next: Pick<GameState, "album">): AlbumPhoto | null {
  return next.album.length > previous.album.length ? next.album.at(-1) ?? null : null;
}

/**
 * A saved album names only what this build knows, as the save's other references do: a photo the content still has
 * (an album image of the build, which a `# photo:` may name), a city of the save's journey and a place of that city.
 * Otherwise the save is not loaded and its data is kept (persistence loadGame).
 */
export function validateAlbum(state: GameState): void {
  const journeyId = getJourneyForCity(state.currentCityId)?.id;
  for (const photo of state.album) {
    const city = cityContents[photo.cityId];
    if (!tagContext.photoIds.includes(photo.imageId) || !city || getJourneyForCity(photo.cityId)?.id !== journeyId ||
        !city.travel.places.some((place) => place.id === photo.placeId))
      throw new Error("アルバムの写真の参照先が見つかりません。");
  }
}
