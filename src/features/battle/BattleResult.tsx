import { t } from "../../i18n";
import { useState } from "react";
import { createPortal } from "react-dom";
import type { BattleOutcome } from "../../domain/battle";
import { reducedMotionNow, NIGHT_TAP_HINT_JA, useTapToEnd } from "../journey/NightRest";
import { clearedEpisodeOf, EpisodeClear } from "../journey/EpisodeClear";
import { OutcomeHeading } from "./OutcomeHeading";
import "../journey/night-rest.css";

/** A way on from the result: its words (also its name for screen readers), what it does, its test id. */
export type ResultWay = { labelJa: string; onPress: () => void; testId?: string; note?: string };

/**
 * A quiz's result (2026-11-29 user decision: as 「ホテルで休みました。」 and 前回までのあらすじ, a night card over the place
 * under the header): the outcome, the score and the trip's milestone it completed, in white words in the middle. With one
 * way on it stays until a tap anywhere on it or Enter, Space or Esc, which takes that way (no button and no words to tap:
 * 2026-11-27); with several (a city finale's 「エピローグへ進む」 beside 「街歩きへ戻る」), they are the night screen's panes of
 * glass under it, and only they are pressed. The place's photo shows on, dimmed, behind it (its credit: ≡メニュー's
 * 「画面の出典」).
 */
export function BattleResult({ outcome, score, total, clearedEpisode, ways, reduceMotion }: {
  outcome: BattleOutcome;
  score: number;
  total: number;
  clearedEpisode?: ReturnType<typeof clearedEpisodeOf>;
  ways: readonly ResultWay[];
  reduceMotion: boolean;
}) {
  const [reduced] = useState(() => reducedMotionNow(reduceMotion));
  const only = ways.length === 1 ? ways[0] : undefined;
  const end = useTapToEnd({ onEnd: () => only?.onPress(), enabled: !!only });
  const notes = ways.flatMap((way) => (way.note ? [way.note] : []));
  return createPortal(<section className={`night-card battle-result${reduced ? " is-reduced" : ""}${only ? "" : " has-actions"}`}
    aria-labelledby="battle-result-title" data-testid="battle-result" data-outcome={outcome} onClick={end}>
    <div className="night-card-content">
      <h2 id="battle-result-title" className="sr-only">{t("結果")}</h2>
      <OutcomeHeading outcome={outcome} />
      <p className="battle-score">
        <strong>{score}</strong>
        <span> / {t("{total}問正解", { total })}</span>
      </p>
      {clearedEpisode && <EpisodeClear episode={clearedEpisode} />}
      {notes.map((note) => <p key={note} className="next-story-battle-note">{note}</p>)}
      {only ? <p className="sr-only">{t("{label}。{hint}", { label: only.labelJa, hint: NIGHT_TAP_HINT_JA })}</p>
        : ways.length > 0 && <div className="night-screen-actions battle-result-actions">
          {ways.map((way) => <button key={way.labelJa} type="button" className="secondary" data-testid={way.testId} onClick={way.onPress}>
            {way.labelJa}
          </button>)}
        </div>}
    </div>
  </section>, document.body);
}
