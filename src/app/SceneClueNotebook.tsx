import type { GameState } from "../domain/game";
import { openTourism, discoverClue, getReadableDocumentIds } from "../domain/tourism";
import { selectReasoningClue, canToggleReasoningClue, reasoningEvidenceCount } from "../domain/battle";
import { ClueNotebook } from "../features/tourism/ClueNotebook";
import type { GameChange } from "./useGameSession";
import type { sceneOnScreen } from "./scene-on-screen";

/**
 * 手がかり帳 over the scene on screen (GameApp, while it is open): a visit's clues, a city finale's whole city, and a
 * reasoning quiz's case file whose clues are chosen here; its documents read and the observation it opens are saved
 * actions (`commit`). `onClose` also follows the observation it opens.
 */
export function SceneClueNotebook({ game, scene, commit, onClose }: {
  game: GameState;
  scene: ReturnType<typeof sceneOnScreen>;
  commit: (change: GameChange) => boolean;
  onClose: () => void;
}) {
  const { activeBattleContent, reasoningRule, reasoningContext, currentLandmarkId, observationLandmarkId, caseClueIds } = scene;
  return (
    <ClueNotebook
      landmarkId={currentLandmarkId ?? undefined}
      cityId={scene.notebookCityId}
      discoveredIds={game.discoveredClueIds}
      readableDocumentIds={getReadableDocumentIds(game)}
      onDiscoverDocument={(id) => commit((state) => discoverClue(state, id, game.revision))}
      onClose={onClose}
      reasoning={
        caseClueIds &&
        reasoningRule &&
        game.activeBattle &&
        reasoningContext
          ? {
              caseClueIds,
              clues: activeBattleContent!.clues,
              claimText: reasoningContext.claimText,
              selectedIds:
                game.activeBattle.reasoning?.selectedClueIds ?? [],
              maxSelections: reasoningEvidenceCount(reasoningRule) as 1 | 2,
              selectionEnabled: game.activeBattle.phase === "reasoning",
              canToggle: (id) => canToggleReasoningClue(game, id),
              onSelect: (id) =>
                commit((state) =>
                  selectReasoningClue(state, id, game.revision),
                ),
            }
          : undefined
      }
      onObserve={
        observationLandmarkId
          ? () => {
              if (commit((state) => openTourism(state, observationLandmarkId)))
                onClose();
            }
          : undefined
      }
    />
  );
}
