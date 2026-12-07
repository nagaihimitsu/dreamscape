import type { ChoiceDisplay } from "../domain/scene-effects";
import type { ChoiceView } from "../features/conversation/Choices";

/** The shown choices of a scene's choice point (hidden ones left out; decision 43), with a greyed-out one's reason. */
export function shownSceneChoices(choices: readonly { index: number; text: string }[], display: (index: number) => ChoiceDisplay): ChoiceView[] {
  return choices.flatMap((choice) => {
    const shown = display(choice.index);
    if (shown.show === "hidden") return [];
    return [{ index: choice.index, text: choice.text, ...(shown.show === "grey" ? { reason: shown.reason } : {}) }];
  });
}
