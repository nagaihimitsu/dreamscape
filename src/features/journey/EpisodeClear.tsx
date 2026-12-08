import { episodes } from "../../content";
import type { GameState } from "../../domain/game";
import { FitText } from "../../components/FitText";

/** The episode the open quiz's result has just completed, if any (its clear title and record show on the result card). */
export function clearedEpisodeOf(game: GameState) {
  const battleId = game.activeBattle?.battleId;
  const episode = battleId === undefined ? undefined : episodes.find((item) => item.battleId === battleId);
  return episode && game.completedEpisodeIds.includes(episode.id) ? episode : undefined;
}

/** A quiz's result: the trip's milestone it completed (the card's only part since AP was removed, 2026-11-29 user decision). */
export function EpisodeClear({ episode }: { episode: NonNullable<ReturnType<typeof clearedEpisodeOf>> }) {
  return (
    <section className="episode-clear" data-testid="episode-clear">
      {/* No 「旅の一区切り」「都市クリア」 over it (2026-11-28 user decision: words the scene does not need); its
          title, the author's, tells it. */}
      <h2><FitText text={episode.clearTitleJa} /></h2>
      {/* Shown open, not folded under 「旅の記録を読む」 (user decision 2026-11-11). */}
      <p>{episode.clearDescriptionJa}</p>
    </section>
  );
}
