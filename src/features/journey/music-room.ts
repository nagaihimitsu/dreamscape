import { readLineId } from "../../components/read-skip";
import type { MusicPlay } from "../../content/music";
import type { SceneAudio } from "../../content/scene-audio";
import type { SceneAt } from "../../content/scene-schemas";
import { knotAddress } from "../../content/story-address";
import type { RoomScene } from "../../domain/scene-completed";
import { t } from "../../i18n";

// 旅の音楽室 (2026-11-13 user decision): the tracks and the heroine's voiced lines the player has already heard, derived
// from what the game and this device keep (no new saved data): the tracks of the places visited and the `# bgm:` of the
// scenes completed, and, of those scenes' `# voice:` lines (content:build's index, scene-audio.json), only the ones this
// device has read (read-skip's record, src/components/read-skip.ts), so the branch not taken is never shown. It opens once
// the journey is over (a reward after clearing it, 2026-11-25; GameApp's isJourneyComplete). Pure: MusicRoom.tsx gives it the content and plays what is chosen through the game's own
// players. Nothing here reads a relationship value.

export { sceneCompleted, type RoomGame, type RoomScene } from "../../domain/scene-completed";

/** The story addresses a scene's lines come from: its knot and the knots it calls (a place file), or its story (a catalog encounter). */
export function sceneAddresses(scene: Pick<RoomScene, "story" | "knots">): string[] {
  const { storyId, knot } = scene.story;
  if (knot === undefined) return [storyId];
  return [...new Set([knot, ...scene.knots])].map((name) => `${storyId}.${name}`);
}

/** A track of the room: its ID and what it is for (the credits' words). */
export type RoomTrack = { id: string; labelJa: string };
/** A voiced line of the room: its recording and its text (the names filled in). */
export type RoomVoice = { id: string; textJa: string };
/** The voiced lines of one completed scene, or of the untitled scenes of one moment, under its name. */
export type RoomVoiceGroup = { key: string; labelJa: string; voices: RoomVoice[] };
/** Where the room's voice list puts a scene: the group's key and its name. */
export type SceneGroup = { key: string; labelJa: string };

/** The names the room gives the content a scene refers to (each falls back to the ID). */
export type SceneNames = {
  city: (cityId: string) => string;
  landmark: (landmarkId: string) => string;
  place: (cityId: string, placeId: string) => string;
  battle: (battleId: string) => string;
  date: (dateId: string) => string;
  tour: (tourId: string) => string;
};

/**
 * Where and when a moment of `# at:` happens, in words (an untitled scene's group name). A scene of the journey's scenario
 * (journey.ink: no city; docs/16 stage 4a-2) runs in any city: its `visit any`, hotel and trip name none.
 */
function momentLabelJa(at: SceneAt, cityId: string | undefined, names: SceneNames): string {
  if (cityId === undefined && "visit" in at && at.visit === "any") return t("観光地で");
  if (cityId === undefined && "hotel" in at) return t("ホテルで");
  if (cityId === undefined && "trip" in at) return t("移動中に");
  cityId ??= "";
  if ("visit" in at) return at.visit === "any" ? t("{city}の観光地で", { city: names.city(cityId) }) : t("{place}で", { place: names.landmark(at.visit) });
  if ("place" in at) return t("{place}で", { place: names.place(cityId, at.place) });
  if ("date" in at) return t("デート「{date}」で", { date: names.date(at.date) });
  if ("finale" in at) return t("{city}のフィナーレで", { city: names.city(at.finale) });
  if ("epilogue" in at) return t("{city}のエピローグで", { city: names.city(at.epilogue) });
  if ("depart" in at) return t("{city}を発つ日", { city: names.city(at.depart) });
  if ("arrive" in at) return t("{city}に着いた日", { city: names.city(at.arrive) });
  if ("hotel" in at) return t("{city}のホテルで", { city: names.city(cityId) });
  if ("trip" in at) return t("{city}の移動中に", { city: names.city(cityId) });
  if ("ticket" in at) return t("{place}の窓口で", { place: names.place(cityId, at.ticket) });
  if ("shop" in at) return t("{city}の店で", { city: names.city(cityId) });
  return t("{place}で", { place: names.tour(at.tour) });
}

/**
 * Where the room's voice list puts a completed scene (2026-11-13 user decision): a main part on its own, named by what it
 * is (a guide, a battle's or a date's title, a city's epilogue or arrival); another scene with a title on its own under
 * it; an untitled scene (a talk at the hotel, before a departure, a tour leg …) together with the untitled scenes of the
 * same moment, named by where and when they happen (its first `# at:`: 「デリーの宿で」, 「デリーを発つ日」), from the
 * content alone. The scene table titles a main part by its place or city only, so that title is not used for one.
 */
export function sceneGroup(scene: Pick<RoomScene, "id" | "main" | "at" | "cityId" | "title">, names: SceneNames): SceneGroup {
  const main = scene.main;
  if (main) {
    const labelJa = "guide" in main ? t("{place}の案内", { place: names.landmark(main.guide) })
      : "battle" in main ? names.battle(main.battle)
      : "date" in main ? names.date(main.date)
      : "epilogue" in main ? t("{city}のエピローグ", { city: names.city(main.epilogue) })
      : t("{city}に到着", { city: names.city(main.arrival) });
    return { key: scene.id, labelJa };
  }
  if (scene.title) return { key: scene.id, labelJa: scene.title };
  const at = scene.at[0];
  // The name says the city and the place or moment, so the scenes it names together are one group (a tour's legs and steps too).
  const labelJa = at ? momentLabelJa(at, scene.cityId, names) : t("{city}で", { city: names.city(scene.cityId ?? "") });
  return { key: `at:${labelJa}`, labelJa };
}

/** How many places or scenes a track's name lists before 「など」. */
export const TRACK_LABEL_USES = 3;

/**
 * The tracks heard: each visited place's own track (else the journey's usual place track), in the order of
 * `visitedPlaceIds`, then the `# bgm:` tracks of the completed scenes in their order, each once; only tracks the build
 * has (`labelOf` knows them). A place's track (one the journey's music plays at a place) is named by the visited places
 * that play it (`placeName`; its words in the credits list every place, later cities' too: 2026-11-13 user decision),
 * else by the completed scenes that play it (`sceneLabel`), each name once, the first TRACK_LABEL_USES and 「など」 after
 * more. Another track keeps its words (`labelOf`), which say the kind of scene it is for.
 */
export function heardTracks<S extends RoomScene>({ play, visitedPlaceIds, scenes, audio, labelOf, placeName, sceneLabel }: {
  play: MusicPlay | null;
  visitedPlaceIds: readonly string[];
  scenes: readonly S[];
  audio: SceneAudio;
  labelOf: (trackId: string) => string | undefined;
  placeName: (placeId: string) => string;
  sceneLabel: (scene: S) => string;
}): RoomTrack[] {
  // Where each track was heard: at visited places, in completed scenes; in the order first heard.
  const places = new Map<string, string[]>();
  const inScenes = new Map<string, string[]>();
  const order: string[] = [];
  const add = (uses: Map<string, string[]>, trackId: string, where: string) => {
    if (!order.includes(trackId)) order.push(trackId);
    const names = uses.get(trackId) ?? [];
    if (!names.includes(where)) names.push(where);
    uses.set(trackId, names);
  };
  if (play) for (const placeId of visitedPlaceIds) add(places, Object.hasOwn(play.places, placeId) ? play.places[placeId] : play.place, placeName(placeId));
  for (const scene of scenes)
    for (const address of sceneAddresses(scene))
      for (const trackId of audio.stories[address]?.bgm ?? []) add(inScenes, trackId, sceneLabel(scene));
  const placeTracks = new Set(play ? [play.place, ...Object.values(play.places)] : []);
  const listed = (names: readonly string[]) => {
    const shown = names.slice(0, TRACK_LABEL_USES).join(t("、"));
    return names.length > TRACK_LABEL_USES ? t("{names}など", { names: shown }) : shown;
  };
  const tracks = order.flatMap((id) => {
    const words = labelOf(id);
    if (words === undefined) return [];
    return [{ id, labelJa: placeTracks.has(id) ? listed(places.get(id) ?? inScenes.get(id) ?? []) : words }];
  });
  // Two tracks heard in the same scenes only would read alike: 「（その1）」「（その2）」 tell them apart.
  const count = (labelJa: string) => tracks.filter((track) => track.labelJa === labelJa).length;
  return tracks.map((track, index) => count(track.labelJa) < 2 ? track
    : { ...track, labelJa: t("{label}（その{number}）", { label: track.labelJa, number: tracks.slice(0, index + 1).filter((other) => other.labelJa === track.labelJa).length }) });
}

/**
 * The story a scene's lines are read under in read-skip's record (readLineId's first part): the one its screen gives
 * them, the lines of the knots it calls included. A date's ID (RomanceScene), a battle's ID (BattleScreen), an inserted
 * scene's ID (EncounterScreen); else its story address: a guide (TourismScreen: the landmark's guideStoryId), an
 * epilogue, an arrival, a tour's leg (EpilogueScreen: activeEpilogueStoryId).
 */
export function readStoryKey(scene: Pick<RoomScene, "id" | "kind" | "main" | "story">): string {
  if (scene.kind === "talk" || scene.kind === "encounter") return scene.id;
  const main = scene.main;
  if (main && "date" in main) return main.date;
  if (main && "battle" in main) return main.battle;
  const { storyId, knot } = scene.story;
  return knot === undefined ? storyId : knotAddress(storyId, knot);
}

/**
 * The voiced lines heard, by completed scene (in `scenes`' order; a scene without one is left out), each line once in
 * the whole room: only the lines this device has read (`isRead`, read-skip's record: the line's story key and its text
 * as shown, the names filled in), so a branch not taken stays unheard. `names` fills in {player_name} and
 * {heroine_name}, as the story does; `group` puts each scene in its group (sceneGroup): the scenes of one group share it,
 * where its first scene stands. A voiced line whose text has Ink's own logic (a `{…}` other than the names, glue) shows
 * other words than written and is not found (no voiced line has any today).
 */
export function heardVoices<S extends RoomScene>({ scenes, audio, names, group, isRead }: {
  scenes: readonly S[];
  audio: SceneAudio;
  names: (text: string) => string;
  group: (scene: S) => SceneGroup;
  isRead: (lineId: string) => boolean;
}): RoomVoiceGroup[] {
  const seen = new Set<string>();
  const groups = new Map<string, RoomVoiceGroup>();
  for (const scene of scenes) {
    const key = readStoryKey(scene);
    const voices: RoomVoice[] = [];
    for (const address of sceneAddresses(scene))
      for (const voice of audio.stories[address]?.voices ?? []) {
        const textJa = names(voice.textJa);
        if (seen.has(voice.id) || !isRead(readLineId(key, textJa))) continue;
        seen.add(voice.id);
        voices.push({ id: voice.id, textJa });
      }
    if (!voices.length) continue;
    const { key: groupKey, labelJa } = group(scene);
    const shared = groups.get(groupKey);
    if (shared) shared.voices.push(...voices);
    else groups.set(groupKey, { key: groupKey, labelJa, voices });
  }
  return [...groups.values()];
}
