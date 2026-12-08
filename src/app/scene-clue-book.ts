import type { GameState } from "../domain/game";
import { openTourism, discoverClue, getReadableDocumentIds } from "../domain/tourism";
import { selectReasoningClue, canToggleReasoningClue, reasoningEvidenceCount } from "../domain/battle";
import { canToggleSceneClue, sceneCaseClues, sceneEvidenceCount, selectSceneClue } from "../domain/scene-quiz";
import type { ClueBookProps } from "../features/tourism/ClueNotebook";
import type { GameChange } from "./useGameSession";
import type { sceneOnScreen } from "./scene-on-screen";

/**
 * 手がかり帳's page of 「ノート」 over the scene on screen (GameApp, while the scene offers it: clueBookOffered): a visit's
 * clues, a city finale's whole city, and a reasoning quiz's case file whose clues are chosen there; its documents read and
 * the observation it opens are saved actions (`commit`). `closeNote` follows the observation it opens.
 */
export function sceneClueBook(game: GameState, scene: ReturnType<typeof sceneOnScreen>, commit: (change: GameChange) => boolean,
  closeNote: () => void): ClueBookProps {
  const { activeBattleContent, reasoningRule, reasoningContext, currentLandmarkId, observationLandmarkId, caseClueIds, sceneReasoning } = scene;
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
    cityId: scene.notebookCityId,
    discoveredIds: game.discoveredClueIds,
    readableDocumentIds: getReadableDocumentIds(game),
    onDiscoverDocument: (id) => commit((state) => discoverClue(state, id, game.revision)),
    reasoning: sceneCase ?? (caseClueIds && reasoningRule && game.activeBattle && reasoningContext ? {
      caseClueIds,
      clues: activeBattleContent!.clues,
      claimText: reasoningContext.claimText,
      selectedIds: game.activeBattle.reasoning?.selectedClueIds ?? [],
      maxSelections: reasoningEvidenceCount(reasoningRule) as 1 | 2,
      selectionEnabled: game.activeBattle.phase === "reasoning",
      canToggle: (id) => canToggleReasoningClue(game, id),
      onSelect: (id) => commit((state) => selectReasoningClue(state, id, game.revision)),
    } : undefined),
    onObserve: observationLandmarkId ? () => {
      if (commit((state) => openTourism(state, observationLandmarkId))) closeNote();
    } : undefined,
  };
}
