import { landmarks } from "../content";
import { isJourneyComplete } from "../domain/city-travel";
import { runningTour } from "../domain/tour";
import { getCurrentEpisode } from "../domain/chapter";
import type { GameState } from "../domain/game";

/**
 * The line under the header that says where the journey is (旅の進行): the episode, visit or quiz on screen, and what kind
 * of moment it is. `reasoning`: a reasoning quiz is on screen, at `landmarkId`; `idle`: no scene is open (free time), where
 * the next story battle (getNextStoryBattle) names it; `cityJa`: the city the party is in.
 */
export function JourneyStage({ game, cityJa, reasoning, landmarkId, idle, nextStoryBattle }: {
  game: GameState;
  cityJa: string;
  reasoning: boolean;
  landmarkId: string | null | undefined;
  idle: boolean;
  nextStoryBattle: { titleJa: string } | null;
}) {
  return (
    <div className="journey-stage" aria-label="旅の進行">
      <span>
        {game.activeEpilogue?.kind === "arrival" ? `${cityJa}に到着`
          : game.activeEpilogue?.kind === "tour_leg" ? runningTour(game)?.titleJa ?? "ツアー" : reasoning
          ? `${landmarks.find((item) => item.id === landmarkId)?.nameJa} · 推理クイズ`
          : idle && nextStoryBattle
            ? nextStoryBattle.titleJa
          : game.completedCityIds.includes(game.currentCityId) &&
              !game.activeBattle &&
              !game.activeTourism &&
              !game.activeEpilogue
            ? `${cityJa} · 都市クリア`
            : getCurrentEpisode(game).titleJa}
      </span>
      <span>
        {game.activeEpilogue
          ? game.activeEpilogue.kind === "arrival" ? "旅のはじまり" : game.activeEpilogue.kind === "tour_leg" ? "ツアーの移動" : "都市エピローグ"
          : game.activeTourism
            ? game.activeTourism.phase === "guide"
              ? "観光案内"
              : "自由な観察"
            : game.activeBattle
              ? game.activeBattle.phase === "result"
                ? reasoning
                  ? "推理の結果"
                  : "旅の一区切り"
                : reasoning
                  ? "証拠で考える"
                  : "クイズ"
              : isJourneyComplete(game) ? "旅の思い出" : "ふたりの街歩き"}
      </span>
    </div>
  );
}
