import { isJourneyComplete } from "../domain/city-travel";
import { runningTour } from "../domain/tour";
import { getCurrentEpisode } from "../domain/chapter";
import type { GameState } from "../domain/game";

import { t } from "../i18n";
/**
 * The line under the header that says where the journey is (旅の進行): the episode or visit on screen, and what kind
 * of moment it is. `cityJa`: the city the party is in.
 */
export function JourneyStage({ game, cityJa }: {
  game: GameState;
  cityJa: string;
}) {
  return (
    <div className="journey-stage" aria-label={t("旅の進行")}>
      <span>
        {game.occasion?.kind === "arrive" && game.activeScene ? t("{city}に到着", { city: cityJa })
          : game.occasion?.kind === "tour" && game.activeScene ? runningTour(game)?.titleJa ?? t("ツアー")
          : game.completedCityIds.includes(game.currentCityId) &&
              !game.activeTourism
            ? t("{city} · 都市クリア", { city: cityJa })
            : getCurrentEpisode(game).titleJa}
      </span>
      <span>
        {game.occasion?.kind === "arrive" && game.activeScene ? t("旅のはじまり")
          : game.occasion?.kind === "tour" && game.activeScene ? t("ツアーの移動")
          : game.activeTourism
            ? game.activeTourism.phase === "guide"
              ? t("観光案内")
              : t("自由な観察")
            : isJourneyComplete(game) ? t("旅の思い出") : t("ふたりの街歩き")}
      </span>
    </div>
  );
}
