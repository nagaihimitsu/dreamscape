import { ECONOMY_LEVELS, economyLevelLabel, type Difficulty, type EconomyLevel } from "../../domain/difficulty-levels";
import { t } from "../../i18n";

/**
 * The difficulty of a new journey at its title (2026-11-19 user decision): how tight money is. Folded under a line that
 * names its level, so the start stays in view on a short phone; the select says under it what its level does
 * (romance/balance.json `difficulty`; a journey's own words, its manifest `economyLevels`).
 */
export function DifficultyFields({ value, onChange, journeyId, initialOpen }: {
  value: Difficulty; onChange: (value: Difficulty) => void; journeyId: string;
  /** Opened at first (the title shown before the game, EarlyTitle.tsx, left it open). */
  initialOpen?: boolean;
}) {
  return <details className="difficulty-fields" open={initialOpen || undefined}>
    <summary>
      {t("難易度：お金 {economy}", { economy: economyLevelLabel(value.economy).labelJa })}
    </summary>
    <div className="difficulty-fields-body">
      <label>
        {t("お金のきびしさ")}
        <select className="ds-field is-select" name="economyLevel" value={value.economy} aria-describedby="title-economy-level"
          onChange={(event) => onChange({ ...value, economy: event.target.value as EconomyLevel })}>
          {ECONOMY_LEVELS.map((level) => <option key={level} value={level}>{economyLevelLabel(level).labelJa}</option>)}
        </select>
        <span className="fine-print difficulty-note" id="title-economy-level">
          {t("{description}旅の途中では変えられません。", { description: economyLevelLabel(value.economy, journeyId).descriptionJa })}
        </span>
      </label>
    </div>
  </details>;
}

