import "./encounter.css";
import { t } from "../../i18n";

/** The mark of the choice at `ordinal` (0-based): A, B, C, D, … Z, then 27, 28, … (encounter choices continue after C, decision 41). */
const choiceMark = (ordinal: number): string => (ordinal < 26 ? String.fromCharCode(65 + ordinal) : String(ordinal + 1));

/** Display-only information; eligibility and payment are decided by the domain. */
export type EncounterChoiceView = {
  index: number;
  /** The words shown: in the game's language (a reply written in English with its translation shows the translation: encounter-view.ts). */
  text: string;
  cost?: number;
  unavailableReason?: string;
};

/**
 * An encounter's replies, laid out as a quiz's three options (2026-11-14, the phone UI audit): a row per reply with its
 * words, 44 px high. The whole row is its press (2026-11-26 user decision: no A·B·C letter): the select button lies under
 * the row. The letter stays as the reply's internal mark (`data-choice`).
 */
export function EncounterChoices({
  id,
  choices,
  formatMoney,
  disabled,
  onChoose,
}: {
  id: string;
  choices: EncounterChoiceView[];
  /** The journey's money format (formatMoneyForCity). */
  formatMoney: (amount: number) => string;
  disabled?: boolean;
  onChoose: (index: number) => void;
}) {
  const hasPrices = choices.some((choice) => (choice.cost ?? 0) > 0);
  return (
    <div className="encounter-choices" aria-label={t("返答を選ぶ")}>
      {choices.map((choice, ordinal) => {
        const part = choiceMark(ordinal);
        return (
          <div className="encounter-choice" key={choice.index} data-unavailable={choice.unavailableReason ? true : undefined}>
            <button
              type="button"
              className="encounter-choice-select"
              data-choice={part}
              aria-label={choice.text}
              aria-describedby={choice.unavailableReason ? `${id}-${part}-reason` : undefined}
              disabled={disabled || !!choice.unavailableReason}
              onClick={() => onChoose(choice.index)}
            />
            <div className="encounter-choice-content">
              <span>{choice.text}</span>
              {hasPrices && <div className="encounter-choice-meta">
                <span>{choice.cost ? formatMoney(choice.cost) : t("無料")}</span>
              </div>}
            </div>
            {choice.unavailableReason && <p id={`${id}-${part}-reason`} className="encounter-choice-reason">{choice.unavailableReason}</p>}
          </div>
        );
      })}
    </div>
  );
}
