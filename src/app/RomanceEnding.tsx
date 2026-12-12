import { presentation } from "../content";
import type { GameState } from "../domain/game";
import { resultExitLabel } from "../domain/screen";
import { CanalScene } from "../components/CanalScene";
import { FitText } from "../components/FitText";
import { withNames } from "../features/romance/names";

import { t } from "../i18n";
/**
 * The 「交際開始」 screen (GameApp): a step of the date's occasion (stage 3b, 3.9 (c)), saved, so a reload shows it again.
 * Over the place's own background (`backgroundId`); its arrow goes on (`onClose`).
 */
export function RomanceEnding({ game, backgroundId, onClose }: {
  game: GameState;
  backgroundId: string | undefined;
  onClose: () => void;
}) {
  return (
    <>
      <CanalScene backgroundId={backgroundId} />
      <section className="paper ending ds-glass ds-card" data-testid="romance-ending">
        <p className="eyebrow">{t("交際開始")}</p>
        <h1 tabIndex={-1}><FitText text={presentation.ending.titleJa} /></h1>
        <p className="ending-names">
          {game.playerName}
          <span> & </span>
          {game.heroineName}
        </p>
        <p className="lead">
          {withNames(presentation.ending.descriptionJa, game)}
        </p>
        <button className="primary arrow-only" aria-label={resultExitLabel(game) ?? t("街歩きへ")}
          onClick={onClose}>
          <span aria-hidden="true">→</span>
        </button>
      </section>
    </>
  );
}
