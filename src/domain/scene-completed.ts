import type { SceneEntry } from "../content/scene-schemas";
import type { GameState } from "./game-state-schema";

// Whether the player has completed a scene, from what the save keeps (no saved data of its own). 旅の音楽室
// (src/features/journey/music-room.ts) and the people met (met-people.ts) read it.

/** A scene as the room and the people met read it (the scene table's entry). */
export type RoomScene = Pick<SceneEntry, "id" | "kind" | "main" | "at" | "story" | "knots" | "cityId" | "title">;
/** The parts of the game it reads. */
export type RoomGame = Pick<GameState, "seenSceneIds" | "completedTourIds" | "playedDateIds">;

/**
 * Whether the player has completed `scene`: a scene seen to its end (any choice), a date played (a city's arrival, a tour's leg, a
 * quiz, an epilogue and a landmark's scene with its guide are scenes: seen).
 */
export function sceneCompleted(scene: RoomScene, game: RoomGame): boolean {
  if (scene.kind === "scene") return game.seenSceneIds.includes(scene.id);
  return !!scene.main && game.playedDateIds.includes(scene.main.date);
}

