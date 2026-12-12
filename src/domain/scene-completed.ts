import type { SceneEntry } from "../content/scene-schemas";
import type { GameState } from "./game-state-schema";

// Whether the player has completed a scene, from what the save keeps (no saved data of its own). 旅の音楽室
// (src/features/journey/music-room.ts) reads it; the people met (met-people.ts) read the same record.

/** A scene as the room reads it (the scene table's entry). */
export type RoomScene = Pick<SceneEntry, "id" | "kind" | "at" | "story" | "knots" | "cityId" | "title">;
/** The parts of the game it reads. */
export type RoomGame = Pick<GameState, "seenSceneIds">;

/** Whether the player has completed `scene`: seen to its end (any choice). */
export function sceneCompleted(scene: RoomScene, game: RoomGame): boolean {
  return game.seenSceneIds.includes(scene.id);
}

