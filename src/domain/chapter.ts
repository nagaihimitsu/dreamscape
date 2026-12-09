import { cityContents, landmarks, scenes } from "../content";
import type { GameState } from "./game";

/** A landmark's scene (its sceneId; docs/17 stage 2c-2): its quiz, which its map event (of the scene's ID) starts. */
export const landmarkScene = (landmarkId: string | null | undefined): string | undefined =>
  landmarks.find((item) => item.id === landmarkId)?.sceneId;

export function canAccessFreeTime(_state: GameState): boolean {
  // The initial destination is a choice too; no sightseeing stop is mandatory first.
  return true;
}

/**
 * Whether a scene's clear tag (`# on_done: clear`, a choice's `# clear`; docs/17 stage 2b) may have cleared the city: such a scene
 * of the city (or of the journey's scenario) was seen, or is running with a `# clear` choice made (applied with the choice).
 */
function clearedByScene(state: GameState, cityId: string): boolean {
  return scenes.some((scene) => (scene.cityId === cityId || scene.cityId === undefined) && (
    ((scene.done.clear || scene.options.some((option) => option.clear)) && state.seenSceneIds.includes(scene.id)) ||
    (state.activeScene?.sceneId === scene.id && state.activeScene.chosen.some((item) =>
      scene.options.some((option) => option.id === item.optionId && option.clear)))));
}

export function validateJourneyState(state: GameState): void {
  // A city is cleared by a scene's clear tag (docs/17 stage 2b; the epilogue's `# on_done: clear` from stage 2c-3b).
  for (const id of state.completedCityIds) {
    if (!cityContents[id]) throw new Error("都市の記録が見つかりません。");
    if (!clearedByScene(state, id)) throw new Error("都市クリアの記録が一致しません。");
  }
}
