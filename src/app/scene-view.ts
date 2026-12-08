import { storyState, getCityContent, presentation } from "../content";
import { tourLegUnderway, tourSceneBadge } from "../domain/tour";
import {
  sceneChoiceDisplay,
  cityOfScene,
  sceneCanFinish,
  sceneLeadsOnward,
} from "../domain/scene";
import type { GameState } from "../domain/game";
import { itemOutCard } from "../components/ItemOut";
import { sceneStageOf, stageLine } from "../components/scene-stage";
import { nameCutIn, speakerPlate } from "../components/speaker-plate";
import type { SceneScreenView } from "../features/journey/SceneScreen";
import type { ActiveSceneOnScreen } from "./scene-on-screen";
import { formatMoneyForCity } from "../content/currency";
import type { ChoiceView } from "../features/conversation/Choices";

import { t } from "../i18n";

/**
 * The encounter's choices as shown (decision 43: hidden ones are left out). Where one costs money, each shows its price
 * (「無料」 on the free ones).
 */
function encounterChoices(game: GameState, choices: readonly { index: number; text: string }[], cityId: string): ChoiceView[] {
  const shown = choices.flatMap((choice) => {
    const display = sceneChoiceDisplay(game, choice.index);
    return display.show === "hidden" ? [] : [{ choice, display }];
  });
  const priced = shown.some(({ display }) => (display.cost ?? 0) > 0);
  return shown.map(({ choice, display }) => ({ index: choice.index, text: choice.text,
    ...(priced ? { price: display.cost ? formatMoneyForCity(cityId, display.cost) : t("無料") } : {}),
    ...(display.show === "grey" ? { reason: display.reason } : {}) }));
}

/** What SceneScreen shows of the encounter on screen (pure: GameApp reads it from the game at each render). */
export function sceneScreenView(game: GameState, encounter: ActiveSceneOnScreen): SceneScreenView {
  const { active: activeScene, definition: currentScene, person: encounterPerson, landmark: encounterLandmark,
    hereJa: encounterHereJa, image: encounterImage, backdrop: encounterBackdrop } = encounter;
  const encounterPlate = speakerPlate(activeScene.frame,
    { heroine: game.heroineName, player: game.playerName, enemy: encounterPerson?.nameJa }, storyState.people);
  return {
    id: currentScene.id,
    revision: game.revision,
    sceneId: currentScene.id,
    cityId: cityOfScene(currentScene, game),
    // Who may stand on the scene's stage (scene-stage.ts): the scene's person with a figure (# person:) for
    // `# speaker: enemy`, else the generic stranger at the enemy's lines that show a feeling; the heroine from her
    // first line, her reaction or an emotion on the narration. How each of the two looks on this line.
    stage: (() => {
      const frame = activeScene.frame;
      const heroine = frame.reactions?.heroine;
      const enemy = frame.reactions?.enemy;
      const hasEmotion = frame.emotion !== "neutral" || !!frame.emotionExplicit;
      return {
        line: stageLine(frame, storyState.people, {
          heroine: !!heroine || (hasEmotion && frame.speaker === "narrator"),
          enemy: !!enemy || (hasEmotion && frame.speaker === "enemy"),
        }),
        scene: sceneStageOf("scene", encounterPerson?.characterId),
        heroine: { emotion: heroine?.expression ?? (frame.speaker === "heroine" || frame.speaker === "narrator" ? frame.emotion : "neutral"), mark: heroine?.mark },
        enemy: { emotion: enemy?.expression ?? (frame.speaker === "enemy" ? frame.emotion : "neutral"), mark: enemy?.mark },
      };
    })(),
    // A scene at no landmark (a date's, the hotel's, a trip's…; stage 4): in a tour's car (its leg's scenes before the move, but
    // one whose background is a map place: tour stage 3, docs/17 stage 1-3) the leg, even over a road photo; else its background
    // photo's name, else the place the party is at.
    placeJa: encounterLandmark?.nameJa ?? (activeScene.frame.background && presentation.backgrounds[activeScene.frame.background]?.placeId
      ? undefined : tourLegUnderway(game)?.labelJa) ?? encounterBackdrop?.nameJa ??
      encounterHereJa ??
      getCityContent(cityOfScene(currentScene, game)).city.nameJa,
    background: activeScene.frame.background,
    backgroundAsset: encounterImage,
    speaker: encounterPlate.name,
    narration: encounterPlate.narration,
    remembered: !!encounterPlate.remembered,
    cutIn: nameCutIn(activeScene.frame,
      encounterPerson && { nameJa: encounterPerson.nameJa, ...(encounterPerson.titleJa ? { titleJa: encounterPerson.titleJa } : {}) },
      storyState.people),
    text: activeScene.frame.text,
    ...(activeScene.frame.japanese ? { japanese: activeScene.frame.japanese } : {}),
    delivery: activeScene.frame.delivery,
    voiceId: activeScene.frame.voiceId,
    seId: activeScene.frame.seId,
    staging: activeScene.frame,
    itemOut: itemOutCard(game, activeScene.frame.itemOut),
    minute: game.travel.minute,
    phoneNames: { heroine: game.heroineName, player: game.playerName, enemy: encounterPerson?.nameJa },
    choices: encounterChoices(game, activeScene.frame.choices, cityOfScene(currentScene, game)),
    ...(activeScene.frame.minigame ? { minigame: activeScene.frame.minigame } : {}),
    ended: sceneCanFinish(game),
    // On a running tour (stage 2a) the visit's last scene leads on to the tour's next step; a leg's scenes (stage 3) lead on with
    // the tour. On a booked tour's morning (the hotel's scenes after waking) the last scene leads to the tour's start.
    finishLabel: (game.occasion?.kind === "tour" ? t("ツアーを続ける") : undefined) ??
      ({ observe: t("観光に戻る"), onward: t("先へ進む") } as const)[sceneLeadsOnward(game) || "none" as never] ??
      (game.tour?.status === "running" ? t("ツアーを続ける")
        : game.tour?.status === "booked" && game.occasion?.kind === "hotel" && game.occasion.ran.includes("sleep") ? t("ツアーに出発する") : undefined),
    badgeJa: tourSceneBadge(game),
    ...(game.occasion?.logo ? { logo: { nameJa: getCityContent(game.currentCityId).city.nameJa } } : {}),
  };
}
