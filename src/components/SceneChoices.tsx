import { useEffect, useState } from "react";
import { playSe } from "../audio/sound-effects";
import { TOUCH } from "./touch";

import { t } from "../i18n";
/** A choice of a scene's choice point, as the domain shows it (decision 43: hidden choices are not passed here). */
export type SceneChoiceView = { index: number; text: string; reason?: string; costLabel?: string };

/**
 * The Japanese choices of a guide, an arrival or an epilogue (the unified event design, stage 3a): one
 * button per shown choice, in any number, and a greyed-out one with the reason it cannot be paid. Display only: the
 * domain decides.
 */
export function SceneChoices({ choices, disabled, onChoose, testId = "scene-choice" }: {
  choices: SceneChoiceView[];
  disabled?: boolean;
  onChoose: (index: number) => void;
  testId?: string;
}) {
  // A choice point takes a press only a moment after it can (TOUCH.guardMs), as a date's and an encounter's do: the tap that
  // revealed the line, or the second of a double tap on the scene, must not choose unread (2026-11-30: a guide, an epilogue
  // and a quiz's talk took it at once). Disabled buttons also hold keyboard and assistive input.
  const shown = choices.map((choice) => `${choice.index}:${choice.text}`).join("\n");
  const [armed, setArmed] = useState<string | null>(null);
  useEffect(() => {
    if (disabled) return;
    const timer = window.setTimeout(() => setArmed(shown), TOUCH.guardMs);
    return () => window.clearTimeout(timer);
  }, [shown, disabled]);
  const waiting = armed !== shown;
  return (
    <div className="choices" aria-label={t("選択肢")}>
      {choices.map((choice, ordinal) => {
        return <div key={choice.index}>
          <button type="button" className="choice" data-testid={testId} disabled={disabled || waiting || !!choice.reason}
            aria-describedby={choice.reason ? `scene-choice-reason-${choice.index}` : undefined} onClick={() => {
              playSe("ui_confirm");
              onChoose(choice.index);
            }}>
            <span className="choice-number">{String(ordinal + 1).padStart(2, "0")}</span>
            <span>{choice.text}{choice.costLabel ? t("（{cost}）", { cost: choice.costLabel }) : ""}</span>
          </button>
          {choice.reason && <p id={`scene-choice-reason-${choice.index}`} className="encounter-choice-reason">{choice.reason}</p>}
        </div>;
      })}
    </div>
  );
}
