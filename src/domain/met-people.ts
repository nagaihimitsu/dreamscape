import { cityContents, scenes, storyState } from "../content";
import { getJourneyForCity } from "../content/journeys";
import { INSERTED_KINDS } from "../content/scene-schemas";
import type { GameState } from "./game-state-schema";
import type { MetTime } from "./met-times";
import { sceneCompleted } from "./scene-completed";

// The people met on the journey (2026-11-11 user decision; widened 2026-11-13), from the records the game keeps, never a
// relationship value; 旅の記録's 「出会った人」 (src/features/journey/met-people.ts) lists them. And the record of when and
// where each was first met (met-times.ts): the action that first lists a person records it (applyPlayerAction).

/** One person met: the entry's ID (a person of progression/story.json). */
export type MetEntry = { id: string; cityId: string; nameJa: string; descriptionJa?: string; characterId?: string };

/** The current journey's cities in travel order (the current city alone when it is in no journey). */
export function journeyCityIds(game: Pick<GameState, "currentCityId">): string[] {
  return getJourneyForCity(game.currentCityId)?.cities.map((city) => city.id) ?? [game.currentCityId];
}

/**
 * The people met so far, in the order 旅の記録 meets them (not yet grouped by city):
 * - the people of progression/story.json named in the `# person:` of a scene the player has completed (sceneCompleted):
 *   a city's arrival once past it, a bare `# scene` seen (the `met` rule of conditions.ts; a quiz's partner is its scene's
 *   `# person:`; a landmark's guide is in its scene), a date played.
 * In a city's order: the arrival's people, then those of the talks and encounters in the order seen and the other scenes'. One
 * entry a person (the same name in the same city is the same person). Each has the writer's few words: the person's
 * description, else their role (the names set not yet filled in).
 */
export function metPeople(game: Readonly<GameState>): MetEntry[] {
  const cityIds = journeyCityIds(game);
  const met: MetEntry[] = [];
  const add = (entry: MetEntry) => {
    const same = met.find((item) => item.id === entry.id || (item.cityId === entry.cityId && item.nameJa === entry.nameJa));
    if (!same) met.push(entry);
    else {
      if (!same.descriptionJa && entry.descriptionJa) same.descriptionJa = entry.descriptionJa;
      if (!same.characterId && entry.characterId) same.characterId = entry.characterId;
    }
  };
  const words = (...texts: (string | undefined)[]) => {
    const text = texts.find((item) => item);
    return text ? { descriptionJa: text } : {};
  };
  const portrait = (characterId: string | undefined) => (characterId ? { characterId } : {});
  const addPeopleOf = (sceneList: readonly (typeof scenes)[number][]) => {
    for (const scene of sceneList)
      for (const person of scene.people.flatMap((id) => storyState.people.filter((item) => item.id === id)))
        add({ id: person.id, cityId: person.cityId, nameJa: person.nameJa, ...words(person.descriptionJa, person.titleJa), ...portrait(person.characterId) });
  };
  addPeopleOf(game.seenSceneIds.flatMap((sceneId) => scenes.filter((scene) => scene.id === sceneId && INSERTED_KINDS.includes(scene.kind))));
  const other = scenes.filter((scene) => !INSERTED_KINDS.includes(scene.kind) && sceneCompleted(scene, game));
  addPeopleOf(other);
  // Debug's (GameState.debugMetIds), last, in the order Debug recorded them.
  if (game.debugMetIds?.length) {
    const meetable = meetableEntries(cityIds);
    for (const id of game.debugMetIds) {
      const entry = meetable.find((item) => item.id === id);
      if (entry) add({ ...entry });
    }
  }
  return met;
}

/**
 * Everyone a journey declares to meet, as the people met's entries: in each city of `cityIds` (in that order), the people of
 * progression/story.json of the city (in the order declared; also those no scene's `# person:` names yet, whom play does not
 * meet). One entry a person (the same ID, or the same name in the same city). What Debug offers to record as met (src/dev/debug-edits.ts) and what GameState.debugMetIds may name.
 */
export function meetableEntries(cityIds: readonly string[]): MetEntry[] {
  const entries: MetEntry[] = [];
  const add = (entry: MetEntry) => {
    if (!entries.some((item) => item.id === entry.id || (item.cityId === entry.cityId && item.nameJa === entry.nameJa))) entries.push(entry);
  };
  for (const cityId of cityIds) {
    for (const person of storyState.people)
      if (person.cityId === cityId) {
        const text = person.descriptionJa ?? person.titleJa;
        add({ id: person.id, cityId, nameJa: person.nameJa, ...(text ? { descriptionJa: text } : {}),
          ...(person.characterId ? { characterId: person.characterId } : {}) });
      }
  }
  return entries;
}

/** The IDs of the people met so far (metPeople). */
export const metPersonIds = (game: Readonly<GameState>): Set<string> => new Set(metPeople(game).map((entry) => entry.id));

/**
 * The state with the city, day, minute and place it is at now recorded for each person met in it who was not met in the
 * state the action began from (`before`: metPersonIds of it) and has no record yet. The people a save had met before it
 * kept times are in `before`, so they never take the time of a later action. Unchanged when no one is new. Called on the
 * snapshot an action leaves (no revision of its own).
 */
export function recordMetTimes(state: GameState, before: ReadonlySet<string>): GameState {
  const known = new Set((state.metTimes ?? []).map((item) => item.id));
  const added = [...metPersonIds(state)].filter((id) => !before.has(id) && !known.has(id)).map((id): MetTime =>
    ({ id, cityId: state.currentCityId, day: state.travel.day, minute: state.travel.minute, placeId: state.travel.currentPlaceId }));
  return added.length ? { ...state, metTimes: [...(state.metTimes ?? []), ...added] } : state;
}

/**
 * A record names only what this build knows, as the save's other references do: a declared person, a city of the
 * save's journey and a place of that city. Otherwise the save is not loaded and its data is kept (persistence loadGame).
 */
export function validateMetTimes(state: GameState): void {
  const journeyId = getJourneyForCity(state.currentCityId)?.id;
  for (const item of state.metTimes ?? []) {
    const city = cityContents[item.cityId];
    const known = storyState.people.some((person) => person.id === item.id);
    if (!known || !city || getJourneyForCity(item.cityId)?.id !== journeyId || !city.travel.places.some((place) => place.id === item.placeId))
      throw new Error("出会った人の記録の参照先が見つかりません。");
  }
}

/** Debug's people met (GameState.debugMetIds) name only people the save's journey can meet (meetableEntries). */
export function validateDebugMet(state: GameState): void {
  if (!state.debugMetIds?.length) return;
  const meetable = new Set(meetableEntries(journeyCityIds(state)).map((entry) => entry.id));
  if (state.debugMetIds.some((id) => !meetable.has(id))) throw new Error("Debugで出会ったことにした人の参照先が見つかりません。");
}
