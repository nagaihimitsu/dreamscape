import { isJourneyComplete } from "../domain/city-travel";
import { runningTour } from "../domain/tour";
import { storyScene } from "../domain/moments";
import type { GameState } from "../domain/game";
import { withNames } from "../features/romance/names";

import { t } from "../i18n";
/**
 * The line under the header that says where the journey is (旅の進行): the 話 on screen (a titled scene the map starts; docs/17
 * stage 2b), else the city, and what kind of moment it is. `cityJa`: the city the party is in.
 */
export function JourneyStage({ game, cityJa }: {
  game: GameState;
  cityJa: string;
}) {
  const story = storyScene(game.occasion?.kind === "scene" ? game.occasion.sceneId : game.occasion?.eventId) ?? storyScene(game.activeScene?.sceneId);
  return (
    <div className="journey-stage" aria-label={t("旅の進行")}>
      <span>
        {game.occasion?.kind === "arrive" && game.activeScene ? t("{city}に到着", { city: cityJa })
          : game.occasion?.kind === "tour" && game.activeScene ? runningTour(game)?.titleJa ?? t("ツアー")
          : game.completedCityIds.includes(game.currentCityId)
            ? t("{city} · 都市クリア", { city: cityJa })
            : story ? withNames(story.title!, game) : cityJa}
      </span>
      <span className="ds-chip is-dark">
        {game.occasion?.kind === "arrive" && game.activeScene ? t("旅のはじまり")
          : game.occasion?.kind === "tour" && game.activeScene ? t("ツアーの移動")
          : isJourneyComplete(game) ? t("旅の思い出") : t("ふたりの街歩き")}
      </span>
    </div>
  );
}
