import type { ChoiceDisplay } from "../domain/scene-effects";
import type { SceneChoiceView } from "../components/SceneChoices";

/**
 * The shown choices of a scene's choice point (hidden ones left out; decision 43), with a greyed-out one's reason. A choice
 * written in English with its translation (`# translation:`) shows the translation, in the game's language (docs/16 stage
 * 4b; English play has no translations).
 */
export function shownSceneChoices(choices: readonly { index: number; text: string; translationJa?: string }[], display: (index: number) => ChoiceDisplay): SceneChoiceView[] {
  return choices.flatMap((choice) => {
    const shown = display(choice.index);
    if (shown.show === "hidden") return [];
    return [{ index: choice.index, text: choice.translationJa ?? choice.text, ...(shown.show === "grey" ? { reason: shown.reason } : {}) }];
  });
}
