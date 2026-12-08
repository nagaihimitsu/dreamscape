import { landmarks } from "../content";
import { isJourneyComplete } from "../domain/city-travel";
import { runningTour } from "../domain/tour";
import { getCurrentEpisode } from "../domain/chapter";
import type { GameState } from "../domain/game";

import { t } from "../i18n";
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
    <div className="journey-stage" aria-label={t("旅の進行")}>
      <span>
        {game.occasion?.kind === "arrive" && game.activeScene ? t("{city}に到着", { city: cityJa })
          : game.occasion?.kind === "tour" && game.activeScene ? runningTour(game)?.titleJa ?? t("ツアー") : reasoning
          ? t("{place} · 推理クイズ", { place: landmarks.find((item) => item.id === landmarkId)?.nameJa ?? "" })
          : idle && nextStoryBattle
            ? nextStoryBattle.titleJa
          : game.completedCityIds.includes(game.currentCityId) &&
              !game.activeBattle &&
              !game.activeTourism &&
              !game.activeEpilogue
            ? t("{city} · 都市クリア", { city: cityJa })
            : getCurrentEpisode(game).titleJa}
      </span>
      <span>
        {game.activeEpilogue ? t("都市エピローグ")
          : game.occasion?.kind === "arrive" && game.activeScene ? t("旅のはじまり")
          : game.occasion?.kind === "tour" && game.activeScene ? t("ツアーの移動")
          : game.activeTourism
            ? game.activeTourism.phase === "guide"
              ? t("観光案内")
              : t("自由な観察")
            : game.activeBattle
              ? game.activeBattle.phase === "result"
                ? reasoning
                  ? t("推理の結果")
                  : t("旅の一区切り")
                : reasoning
                  ? t("証拠で考える")
                  : t("クイズ")
              : isJourneyComplete(game) ? t("旅の思い出") : t("ふたりの街歩き")}
      </span>
    </div>
  );
}
