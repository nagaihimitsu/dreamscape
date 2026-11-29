import type { ChoiceDisplay } from "../domain/scene-effects";
import type { SceneChoiceView } from "../components/SceneChoices";

/**
 * The shown choices of a scene's choice point (hidden ones left out; decision 43), with a greyed-out one's reason; a
 * translation starts open under ゲームの設定's 「常に日本語訳を表示する」 (`alwaysTranslate`), as a quiz's and an encounter's do.
 */
export function shownSceneChoices(choices: readonly { index: number; text: string; translationJa?: string }[], display: (index: number) => ChoiceDisplay,
  alwaysTranslate = false): SceneChoiceView[] {
  return choices.flatMap((choice) => {
    const shown = display(choice.index);
    if (shown.show === "hidden") return [];
    return [{ index: choice.index, text: choice.text,
      ...(choice.translationJa ? { translationJa: choice.translationJa, ...(alwaysTranslate ? { translationOpen: true as const } : {}) } : {}),
      ...(shown.show === "grey" ? { reason: shown.reason } : {}) }];
  });
}
