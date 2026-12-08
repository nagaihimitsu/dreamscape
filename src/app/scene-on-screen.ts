import { landmarks, presentation, storyState, tourismAssets, getCityContent } from "../content";
import { scenePerson } from "../domain/scene-person";
import { isMomentQuiz } from "../domain/moments";
import { activeSceneEntry, cityOfScene, sceneLandmarkId } from "../domain/scene";
import { getReadableDocumentIds } from "../domain/tourism";
import {
  getReasoningContext,
  getActiveBattleContent,
  getBattleObservationLandmarkId,
  battleBackgroundId,
  battleChrome,
} from "../domain/battle";
import type { GameState } from "../domain/game";
import { sceneCaseClues, sceneReasoningContext } from "../domain/scene-quiz";
import { placeDisplayName, sceneBackdropPhoto } from "../features/journey/travel-labels";
import { shownNotebookClues } from "../features/tourism/notebook-clues";
import type { ScreenAnswer, ShownPhoto } from "../features/journey/PhotoCredits";
import { clueImageAssetId, observationPhotoIds } from "../content/tourism-schemas";

/**
 * Whether the scene on screen offers 手がかり帳 (2026-11-29 user decision: a page of 「ノート」, no mark of its own in the
 * header): a sightseeing visit's (its guide and observation) and a battle's at a landmark or a city finale, except a
 * rebuttal's lines (battleChrome). Read from the game alone, before the screen's other parts (useNote).
 */
export function clueBookOffered(game: GameState | null): boolean {
  // A scene's reasoning quiz (docs/17 stage 2): its case file, from its stop on.
  if (game?.activeScene) return !!game.activeScene.reasoning;
  if (!game || game.activeEpilogue) return false;
  const battle = game.activeBattle ? getActiveBattleContent(game.activeBattle).battle : undefined;
  const landmarkId = game.activeTourism?.landmarkId ?? battle?.landmarkId;
  if (!landmarks.some((landmark) => landmark.id === landmarkId) && battle?.scope !== "city_finale") return false;
  return !!game.activeTourism || (!!game.activeBattle && !!battle && battleChrome(game.activeBattle, battle).notebookTab);
}

/** The encounter on screen (GameApp shows SceneScreen for it): its run, its definition and where it is drawn. */
export type ActiveSceneOnScreen = NonNullable<ReturnType<typeof activeSceneOnScreen>>;

function activeSceneOnScreen(game: GameState | null) {
  const activeScene = game?.activeScene;
  const currentScene = activeScene ? activeSceneEntry(activeScene) : undefined;
  if (!game || !activeScene || !currentScene) return undefined;
  // The scene's person with a portrait (# person:): stands opposite the heroine and names the enemy lines.
  const person = scenePerson(storyState.people, currentScene.people);
  const landmarkId = sceneLandmarkId(currentScene);
  const landmark = landmarks.find((item) => item.id === landmarkId);
  // The place the party is at, as the screens name it (the hotel is 「ホテル」, never its data name).
  const here = getCityContent(cityOfScene(currentScene, game)).travel.places.find((place) => place.id === game.travel.currentPlaceId);
  const hereJa = here ? placeDisplayName(game, here) : undefined;
  const image = tourismAssets.find((asset) => asset.id === landmark?.imageAssetId);
  const backdrop = !landmark ? sceneBackdropPhoto(activeScene.frame.background, presentation.backgrounds, tourismAssets) : undefined;
  return { active: activeScene, definition: currentScene, person, landmark, hereJa, image, backdrop };
}

/**
 * What the story scene on screen is, for GameApp's screens and ≡メニュー's 「画面の出典」 (pure: read from the game at each
 * render): the encounter, the battle's content and reasoning, the clue book it opens, and the photo and background it draws.
 * `packing`: the departure's packing shows in place of the screen.
 */
export function sceneOnScreen(game: GameState | null, packing: boolean) {
  const active = game?.activeDate;
  const encounter = activeSceneOnScreen(game);
  const activeBattleContent = game?.activeBattle ? getActiveBattleContent(game.activeBattle) : undefined;
  const currentBattle = activeBattleContent?.battle;
  const reasoningRule = currentBattle?.reasoning;
  const reasoningContext =
    game && reasoningRule ? getReasoningContext(game) : null;
  const currentLandmarkId =
    game?.activeTourism?.landmarkId ?? currentBattle?.landmarkId;
  const canObserve = landmarks.some(
    (landmark) => landmark.id === currentLandmarkId,
  );
  const cityNotebook = currentBattle?.scope === "city_finale";
  // The city whose finale's clue book shows its whole city (a city finale's battle).
  const notebookCityId = cityNotebook ? currentBattle.cityId : undefined;
  const observationLandmarkId = game ? getBattleObservationLandmarkId(game) : null;
  // A scene's quiz and reasoning quiz (docs/17 stage 2): the explanation on screen, and the case file from the stop on.
  const sceneQuestion = encounter?.active.call === "feedback" ? encounter.definition.quiz?.[(encounter.active.answers?.length ?? 0) - 1] : undefined;
  const sceneAnswer = sceneQuestion && encounter?.active.answers?.at(-1);
  const sceneReasoning = game && encounter?.active.reasoning ? sceneReasoningContext(game) : null;
  // The registered photo behind the story scene on screen (in the order of the screens GameApp shows), whose credits
  // ≡メニュー's 「画面の出典」 opens: a scene shows no 出典 of its own (user decision 2026-11-11).
  const photoOf = (id: string | undefined) => (id ? tourismAssets.find((asset) => asset.id === id) : undefined);
  const landmarkPhoto = (id: string | null | undefined) => photoOf(landmarks.find((landmark) => landmark.id === id)?.imageAssetId);
  const backdropPhoto = (backgroundId: string) => photoOf(presentation.backgrounds[backgroundId]?.imageAssetId);
  // The sources of the quiz explanation on screen, listed there too (2026-11-20: the explanation shows none of its own).
  const explanationSources = sceneQuestion ? sceneQuestion.sources : game?.activeBattle?.phase === "feedback" && activeBattleContent
    ? activeBattleContent.quiz.questions[game.activeBattle.roundIndex]?.sources : undefined;
  const scenePhoto = !game ? undefined
    : encounter ? encounter.image ?? encounter.backdrop?.asset
    : game.activeEpilogue ? undefined
    : game.activeTourism ? (game.activeTourism.phase === "guide" ? landmarkPhoto(game.activeTourism.landmarkId) : undefined)
    : game.activeBattle && currentBattle
      ? landmarkPhoto(currentBattle.landmarkId) ?? backdropPhoto(battleBackgroundId(game.activeBattle, currentBattle))
    : active ? backdropPhoto(active.frame.background) : undefined;
  // The background the story scene on screen draws its picture from (in the order of the screens): the header's
  // place plate names where it is, if it says (hudPlaceName). None where a landmark's photo shows: the party is there.
  // A battle's quiz, reasoning and result keep its last line's (battleBackgroundId), so the plate stays where the story is.
  // A moment quiz (2026-11-18) is not where the map took the party: its background, else its landmark, names the plate.
  const momentQuiz = !!game?.activeBattle && !game.activeScene && !game.activeEpilogue && !game.activeTourism && isMomentQuiz(game.activeBattle.battleId);
  const sceneBackgroundId = !game || packing ? undefined
    : encounter ? (encounter.image ? undefined : encounter.active.frame.background)
    : game.activeEpilogue ? game.activeEpilogue.frame.background
    : game.activeTourism ? (landmarkPhoto(game.activeTourism.landmarkId) ? undefined : game.activeTourism.frame?.background)
    : game.activeBattle && currentBattle
      ? (landmarkPhoto(currentBattle.landmarkId) && !momentQuiz ? undefined : battleBackgroundId(game.activeBattle, currentBattle))
    : active?.frame.background;
  const scenePlaceJa = momentQuiz && currentBattle ? landmarks.find((landmark) => landmark.id === currentBattle.landmarkId)?.nameJa : undefined;
  // A reasoning quiz's case file in the clue book (not while a visit's observation opened from it shows).
  const caseClueIds = sceneReasoning ? sceneReasoning.rule.caseClueIds
    : game?.activeBattle && reasoningRule && reasoningContext && !game.activeTourism ? reasoningRule.caseClueIds : undefined;
  // ≡メニュー's 「画面の出典」 (2026-11-20 user decision): the sources of what the screen's clue book shows, where it opens (a
  // visit, a reasoning quiz; 「根拠と解釈を確認する」 is off the clue book).
  const screenClues = game && (sceneReasoning || (!game.activeScene && (canObserve || cityNotebook) && (game.activeTourism || caseClueIds)))
    ? shownNotebookClues({ landmarkId: currentLandmarkId ?? undefined, cityId: notebookCityId,
      discoveredIds: game.discoveredClueIds, readableDocumentIds: getReadableDocumentIds(game), caseClueIds,
      clues: sceneReasoning ? sceneCaseClues(sceneReasoning.rule) : caseClueIds ? activeBattleContent?.clues : undefined })
    : [];
  // The answer of the explanation on screen, said over its sources there (2026-11-20: a right one shows no mark of its own).
  const explainedQuestion = sceneQuestion ?? (explanationSources && game?.activeBattle ? activeBattleContent?.quiz.questions[game.activeBattle.roundIndex] : undefined);
  const explainedAnswer = sceneQuestion ? sceneAnswer : explainedQuestion && game?.activeBattle?.answers[game.activeBattle.roundIndex];
  const screenAnswer: ScreenAnswer | undefined = explainedQuestion && explainedAnswer
    ? { optionId: explainedAnswer.optionId, correctOptionId: explainedQuestion.correctOptionId } : undefined;
  // A landmark's further observation photos the screen shows (2026-11-30; observationImageAssetIds): the reveal of the answer on
  // screen on one, and the clue book's clues on one. Listed in 「画面の出典」 after the scene's photo, the photo itself.
  const revealAssetId = explainedQuestion?.revealRegion ? explainedQuestion.revealImageAssetId : undefined;
  // A scene's reveal is on a photo it names (reveal_photo:): one of a landmark's.
  const revealLandmarkId = sceneQuestion ? landmarks.find((landmark) => revealAssetId && observationPhotoIds(landmark).includes(revealAssetId))?.id
    : currentBattle?.landmarkId;
  const furtherPhotos = [
    ...(revealAssetId && revealLandmarkId ? [{ landmarkId: revealLandmarkId, assetId: revealAssetId }] : []),
    ...screenClues.map((clue) => ({ landmarkId: clue.landmarkId, assetId: clue.imageAssetId })),
  ].flatMap(({ landmarkId, assetId }): ShownPhoto[] => {
    const landmark = landmarks.find((item) => item.id === landmarkId);
    if (!landmark || !assetId) return [];
    const photoId = clueImageAssetId({ imageAssetId: assetId }, landmark);
    const photos = observationPhotoIds(landmark);
    const asset = photoOf(photoId);
    return asset && photoId !== landmark.imageAssetId && photos.includes(photoId)
      ? [{ key: `photo:${photoId}`, labelJa: `${landmark.nameJa}（写真 ${photos.indexOf(photoId) + 1} / ${photos.length}）`, asset, kind: "photo" }] : [];
  });
  const screenPhotos = furtherPhotos.filter((photo, index) => furtherPhotos.findIndex((other) => other.key === photo.key) === index);
  return {
    encounter, activeBattleContent, reasoningRule, reasoningContext, currentLandmarkId, canObserve, cityNotebook, notebookCityId,
    observationLandmarkId, explanationSources, scenePhoto, sceneBackgroundId, scenePlaceJa, caseClueIds, screenClues, screenAnswer,
    screenPhotos, sceneReasoning,
  };
}
