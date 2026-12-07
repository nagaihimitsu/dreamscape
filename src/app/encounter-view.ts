import { storyState, getCityContent } from "../content";
import { tourLegUnderway, tourSceneBadge } from "../domain/tour";
import {
  encounterChoiceDisplay,
  encounterCityId,
  getEncounterQuizFeedback,
  encounterCanFinish,
  encounterLeadsOnward,
} from "../domain/encounter";
import type { GameState } from "../domain/game";
import { itemOutCard } from "../components/ItemOut";
import { sceneStageOf, stageLine } from "../components/scene-stage";
import { nameCutIn, speakerPlate } from "../components/speaker-plate";
import type { EncounterScreenView } from "../features/journey/EncounterScreen";
import type { EncounterOnScreen } from "./scene-on-screen";
import { formatMoneyForCity } from "../content/currency";
import type { ChoiceView } from "../features/conversation/Choices";

import { t } from "../i18n";

/**
 * The encounter's choices as shown (decision 43: hidden ones are left out). Where one costs money, each shows its price
 * (「無料」 on the free ones).
 */
function encounterChoices(game: GameState, choices: readonly { index: number; text: string }[], cityId: string): ChoiceView[] {
  const shown = choices.flatMap((choice) => {
    const display = encounterChoiceDisplay(game, choice.index);
    return display.show === "hidden" ? [] : [{ choice, display }];
  });
  const priced = shown.some(({ display }) => (display.cost ?? 0) > 0);
  return shown.map(({ choice, display }) => ({ index: choice.index, text: choice.text,
    ...(priced ? { price: display.cost ? formatMoneyForCity(cityId, display.cost) : t("無料") } : {}),
    ...(display.show === "grey" ? { reason: display.reason } : {}) }));
}

/** What EncounterScreen shows of the encounter on screen (pure: GameApp reads it from the game at each render). */
export function encounterScreenView(game: GameState, encounter: EncounterOnScreen): EncounterScreenView {
  const { active: activeEncounter, definition: currentEncounter, person: encounterPerson, landmark: encounterLandmark,
    hereJa: encounterHereJa, image: encounterImage, backdrop: encounterBackdrop } = encounter;
  const encounterPlate = speakerPlate(activeEncounter.frame,
    { heroine: game.heroineName, player: game.playerName, enemy: encounterPerson?.nameJa }, storyState.people);
  const encounterFeedback = getEncounterQuizFeedback(game);
  return {
    id: `${currentEncounter.id}_${activeEncounter.phase}`,
    revision: game.revision,
    sceneId: currentEncounter.id,
    cityId: encounterCityId(currentEncounter, game),
    // Who may stand on the scene's stage (scene-stage.ts): the scene's person with a figure (# person:) for
    // `# speaker: enemy`, else the generic stranger at the enemy's lines that show a feeling; the heroine from her
    // first line, her reaction or an emotion on the narration. How each of the two looks on this line.
    stage: (() => {
      const frame = activeEncounter.frame;
      const heroine = frame.reactions?.heroine;
      const enemy = frame.reactions?.enemy;
      const hasEmotion = frame.emotion !== "neutral" || !!frame.emotionExplicit;
      return {
        line: stageLine(frame, storyState.people, {
          heroine: !!heroine || (hasEmotion && frame.speaker === "narrator"),
          enemy: !!enemy || (hasEmotion && frame.speaker === "enemy"),
        }),
        scene: sceneStageOf("encounter", encounterPerson?.characterId),
        heroine: { emotion: heroine?.expression ?? (frame.speaker === "heroine" || frame.speaker === "narrator" ? frame.emotion : "neutral"), mark: heroine?.mark },
        enemy: { emotion: enemy?.expression ?? (frame.speaker === "enemy" ? frame.emotion : "neutral"), mark: enemy?.mark },
      };
    })(),
    // A scene at no landmark (a date's, the hotel's, a trip's…; stage 4): in a tour's car (its leg's narration
    // begun, the move not yet: tour stage 3) the leg, even over a road photo; else its background photo's name,
    // else the place the party is at.
    placeJa: encounterLandmark?.nameJa ?? tourLegUnderway(game)?.labelJa ?? encounterBackdrop?.nameJa ??
      encounterHereJa ??
      getCityContent(encounterCityId(currentEncounter, game)).city.nameJa,
    background: activeEncounter.frame.background,
    backgroundAsset: encounterImage,
    speaker: encounterPlate.name,
    narration: encounterPlate.narration,
    remembered: !!encounterPlate.remembered,
    cutIn: nameCutIn(activeEncounter.frame,
      encounterPerson && { nameJa: encounterPerson.nameJa, ...(encounterPerson.titleJa ? { titleJa: encounterPerson.titleJa } : {}) },
      storyState.people),
    text: activeEncounter.frame.text,
    ...(activeEncounter.frame.japanese ? { japanese: activeEncounter.frame.japanese } : {}),
    delivery: activeEncounter.frame.delivery,
    voiceId: activeEncounter.frame.voiceId,
    seId: activeEncounter.frame.seId,
    staging: activeEncounter.frame,
    itemOut: itemOutCard(game, activeEncounter.frame.itemOut),
    minute: game.travel.minute,
    phoneNames: { heroine: game.heroineName, player: game.playerName, enemy: encounterPerson?.nameJa },
    choices: encounterChoices(game, activeEncounter.frame.choices, encounterCityId(currentEncounter, game)),
    ...(activeEncounter.frame.minigame ? { minigame: activeEncounter.frame.minigame } : {}),
    ended: encounterCanFinish(game),
    // On a running tour (stage 2a) the visit's last scene leads on to the tour's next step; a leg's scenes (stage 3) lead on with
    // the tour. On a booked tour's morning (the hotel's scenes after waking) the last scene leads to the tour's start.
    finishLabel: (game.occasion?.kind === "tour" ? t("ツアーを続ける") : undefined) ??
      ({ observe: t("観光に戻る"), onward: t("先へ進む") } as const)[encounterLeadsOnward(game) || "none" as never] ??
      (game.tour?.status === "running" ? t("ツアーを続ける")
        : game.tour?.status === "booked" && game.occasion?.kind === "hotel" && game.occasion.ran.includes("sleep") ? t("ツアーに出発する") : undefined),
    badgeJa: tourSceneBadge(game),
    quiz: (activeEncounter.phase === "quiz" || activeEncounter.phase === "feedback") && currentEncounter.quiz ? {
      id: currentEncounter.quiz.question.id,
      questionJa: currentEncounter.quiz.question.questionJa,
      options: currentEncounter.quiz.question.options.map((option, index) => ({ index, text: option.textJa })),
      result: encounterFeedback ? (encounterFeedback.correct ? t("正解。{explanation}", { explanation: encounterFeedback.explanationJa }) : t("不正解。{explanation}", { explanation: encounterFeedback.explanationJa })) : undefined,
    } : undefined,
  };
}
