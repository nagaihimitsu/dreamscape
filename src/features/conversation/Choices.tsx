import { useId, type ReactNode, type Ref } from "react";
import { playSe } from "../../audio/sound-effects";
import { useChoiceGuard } from "../../components/useChoiceGuard";
import { t } from "../../i18n";
import "./conversation-choices.css";

/**
 * A choice as a conversation shows it (decision 43: hidden ones are not passed here): its words, its price where the
 * choice point has one, and why it cannot be chosen (it shows greyed out, the reason under it). Display only: the
 * domain decides.
 */
export type ChoiceView = { index: number; text: string; price?: string; reason?: string };

/** The internal mark of the choice at `ordinal` (0-based): A, B, C, … Z, then 27, 28, … (decision 41; tests press by it). */
const choiceMark = (ordinal: number): string => (ordinal < 26 ? String.fromCharCode(65 + ordinal) : String(ordinal + 1));

/** What a row sets on itself beside its class: its state for a stylesheet (`data-*`), and whether it is leaving. */
export type ChoiceRowAttributes = { [attribute: `data-${string}`]: string | boolean | undefined; "aria-hidden"?: boolean; inert?: boolean };

/**
 * One choice of a conversation (2026-12-07 user decision 「可能な限り統一したい」; conversation-choices.css): a pane of
 * smoked glass floating above the window, the whole pane its press, with no number or letter on it; its words, what
 * follows them (`children`: a quiz option's mark), its price on a line of its own under them; why it cannot be chosen
 * under the pane. `mark`: its internal mark (`data-choice`). `row`, `rowRef`: the row's own state and element (a quiz
 * option's answer and its leaving).
 */
export function ChoiceRow({ text, price, reason, disabled, onPress, testId, mark, row, rowClassName, rowRef, children }: {
  text: string;
  price?: string;
  reason?: string;
  disabled?: boolean;
  onPress: () => void;
  testId?: string;
  mark?: string;
  row?: ChoiceRowAttributes;
  rowClassName?: string;
  rowRef?: Ref<HTMLDivElement>;
  children?: ReactNode;
}) {
  const reasonId = useId();
  return <div ref={rowRef} {...row} className={rowClassName ? `choice-row ${rowClassName}` : "choice-row"} data-unavailable={reason ? true : undefined}>
    <button type="button" className="choice" data-testid={testId} data-choice={mark} disabled={disabled || !!reason}
      aria-describedby={reason ? reasonId : undefined} onClick={onPress}>
      <span className="choice-words">{text}{children}</span>
      {price && <span className="choice-price">{price}</span>}
    </button>
    {reason && <p id={reasonId} className="choice-reason">{reason}</p>}
  </div>;
}

/** The rows of a choice point (ChoiceRow), named for screen readers. */
export function ChoiceList({ label, className, children }: { label: string; className?: string; children: ReactNode }) {
  return <div className={className ? `choices ${className}` : "choices"} aria-label={label}>{children}</div>;
}

/**
 * A conversation's choices, in any number (a date's replies, an encounter's and its quiz's, a guide's, an arrival's, an
 * epilogue's, a quiz's talk's): a row each (ChoiceRow). The choice point (`point`: a new one waits again) takes a press
 * only a moment after it opens (`open`: the line it answers is shown; useChoiceGuard), and one press: `onChoose` says
 * whether the game took it, and one it refused leaves the choices as they were. A choice taken sounds ui_confirm and is
 * handed to `onTaken` (the words that leave the scene: the conversation's choice.leave; a quiz's answers do not leave).
 */
export function Choices({ point, open, choices, label = t("選択肢"), onChoose, onTaken, testId }: {
  point: string;
  open: boolean;
  choices: readonly ChoiceView[];
  label?: string;
  onChoose: (index: number) => boolean;
  onTaken?: (text: string) => void;
  testId?: string;
}) {
  const guard = useChoiceGuard(point, open);
  return <ChoiceList label={label}>
    {choices.map((choice, ordinal) => <ChoiceRow key={choice.index} text={choice.text} price={choice.price} reason={choice.reason}
      disabled={!guard.armed} testId={testId} mark={choiceMark(ordinal)} onPress={() => {
        guard.take(() => {
          if (!onChoose(choice.index)) return false;
          playSe("ui_confirm");
          onTaken?.(choice.text);
          return true;
        });
      }} />)}
  </ChoiceList>;
}

