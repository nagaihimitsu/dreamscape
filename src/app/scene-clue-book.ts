import type { GameState } from "../domain/game";
import { discoverClue, getReadableDocumentIds } from "../domain/tourism";
import { canToggleSceneClue, sceneCaseClues, sceneEvidenceCount, selectSceneClue } from "../domain/scene-quiz";
import type { ClueBookProps } from "../features/tourism/ClueNotebook";
import type { GameChange } from "./useGameSession";
import type { sceneOnScreen } from "./scene-on-screen";

/**
 * 手がかり帳's page of 「ノート」 over the scene on screen (GameApp, while the scene offers it: clueBookOffered): an observation's
 * clues, and a reasoning quiz's case file whose clues are chosen there; its documents read are saved actions (`commit`).
 */
export function sceneClueBook(game: GameState, scene: ReturnType<typeof sceneOnScreen>, commit: (change: GameChange) => boolean): ClueBookProps {
  const { currentLandmarkId, sceneReasoning } = scene;
  // A scene's reasoning quiz (docs/17 stage 2): its case file, its clues chosen there while it waits at its stop.
  const sceneCase = sceneReasoning && game.activeScene?.reasoning ? {
    caseClueIds: sceneReasoning.rule.caseClueIds,
    clues: sceneCaseClues(sceneReasoning.rule),
    claimText: sceneReasoning.claimText,
    selectedIds: game.activeScene.reasoning.selectedClueIds,
    maxSelections: sceneEvidenceCount(sceneReasoning.rule) as 1 | 2,
    selectionEnabled: game.activeScene.call === "reasoning",
    canToggle: (id: string) => canToggleSceneClue(game, id),
    onSelect: (id: string) => commit((state) => selectSceneClue(state, id, game.revision)),
  } : undefined;
  return {
    landmarkId: currentLandmarkId ?? undefined,
    discoveredIds: game.discoveredClueIds,
    readableDocumentIds: getReadableDocumentIds(game),
    onDiscoverDocument: (id) => commit((state) => discoverClue(state, id, game.revision)),
    reasoning: sceneCase,
  };
}
