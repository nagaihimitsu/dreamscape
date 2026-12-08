import { storyFrom } from "./ink-story";
import type { BattleDefinition, QuizDefinition } from "../src/content/schemas";
import { hasObservation, observationPhotoIds, type LandmarkDefinition, type TourismCatalog } from "../src/content/tourism-schemas";
import { checkLinesWithoutChoice, latinNameValues } from "./ink-validation";
import { forEachCondAssignment } from "./scene-conditions";
import { parseStoryTags, type TagContext } from "../src/content/tags";
import type { DialogueObserver } from "./dialogue-line-validation";
import { unique } from "./content-validation-utils";

/**
 * The problem with a landmark's further observation photos (observationImageAssetIds), if any: one not in the catalog's
 * assets, the landmark's own photo again, or photos at a landmark without an observation (observation: false).
 */
export function observationPhotoProblem(landmark: LandmarkDefinition, catalog: Pick<TourismCatalog, "assets">): string | undefined {
  const more = landmark.observationImageAssetIds;
  if (!more?.length) return undefined;
  const head = `観光地 ${landmark.id} の観察の写真（observationImageAssetIds）`;
  if (!hasObservation(landmark))
    return `${head}は、観察のない観光地（observation: false）には書けません（No observation photos without an observation: ${landmark.id}）`;
  if (more.includes(landmark.imageAssetId))
    return `${head}に、観光地の写真（imageAssetId: ${landmark.imageAssetId}）をもう一度書いています。観察の1枚目は imageAssetId なので、2枚目からを書いてください` +
      `（The landmark's own photo again in its observation photos: ${landmark.id}）`;
  const unknown = more.find((assetId) => !catalog.assets.some((asset) => asset.id === assetId));
  if (unknown)
    return `${head}の ${unknown} が、tourism/catalog.json の assets にありません（Unknown observation photo: ${landmark.id}/${unknown}）`;
  return undefined;
}

/**
 * Tourism is optional. A guide walked here grants no effects and asks no Ink choices; a guide with choices
 * (or in a place file) is walked as a scene instead (walkedAsScene).
 * The image files themselves are checked by checkTourismImages (content-images.ts).
 */
export function validateTourism(
  catalog: TourismCatalog,
  cityId: string,
  plannedLandmarkIds: string[],
  battles: BattleDefinition[],
  quizzes: Record<string, QuizDefinition>,
  stories: Record<string, string>,
  context: TagContext,
  observeForStory?: (storyId: string) => DialogueObserver,
  /** How messages name a story's Ink file (its real path). */
  storyLabel: (storyId: string) => string = (storyId) => `${storyId}.ink`,
  /** A guide content:build walks as a scene instead (a place file's knot, or a guide with choices; stage 3a): counted, not walked here. */
  walkedAsScene: (guideStoryId: string) => boolean = () => false,
  /** The questions of the city's scenes' quizzes (`::: quiz` in a `# scene`, docs/17 stage 2): a clue of the city may name them. */
  sceneQuestionIds: ReadonlySet<string> = new Set(),
): number {
  unique(
    catalog.landmarks.map((item) => item.id),
    "tourism landmark ID",
  );
  unique(
    catalog.assets.map((item) => item.id),
    "tourism asset ID",
  );
  unique(
    catalog.clues.map((item) => item.id),
    "tourism clue ID",
  );
  unique(
    catalog.clues.map((item) => item.factId),
    "tourism fact ID",
  );
  let guideCount = 0;
  for (const landmark of catalog.landmarks) {
    if (landmark.cityId !== cityId || !plannedLandmarkIds.includes(landmark.id))
      throw new Error(`Unknown tourism city/landmark: ${landmark.id}`);
    if (!catalog.assets.some((asset) => asset.id === landmark.imageAssetId))
      throw new Error(`Unknown tourism imageAssetId: ${landmark.id}`);
    const photoProblem = observationPhotoProblem(landmark, catalog);
    if (photoProblem) throw new Error(photoProblem);
    // A landmark without a quiz (one that keeps a scene's reasoning clues, docs/17 stage 2c-1) has no battle to match.
    const battle = battles.find((item) => item.id === landmark.battleId);
    if (landmark.battleId !== undefined && (!battle || battle.landmarkId !== landmark.id))
      throw new Error(`Tourism battle landmark mismatch: ${landmark.id}`);
    for (const clueId of landmark.clueIds) {
      const clue = catalog.clues.find((item) => item.id === clueId);
      if (!clue || clue.landmarkId !== landmark.id)
        throw new Error(`Unknown or mismatched tourism clue: ${clueId}`);
    }
    // A landmark without a guide (stage 2b) has no guide to check.
    const guideStoryId = landmark.guideStoryId;
    if (!guideStoryId) continue;
    if (walkedAsScene(guideStoryId)) { guideCount++; continue; }
    const compiled = stories[guideStoryId];
    if (!compiled)
      throw new Error(`Unknown tourism guideStoryId: ${guideStoryId}`);
    try {
      // Each cond assignment, and each value of the name in Latin letters the guide reads.
      for (const latin of latinNameValues(compiled)) forEachCondAssignment(compiled, (bind) => {
        const story = storyFrom(compiled);
        bind(story);
        story.onError = (message) => {
          throw new Error(message);
        };
        for (const [name, value] of Object.entries({
          player_name: "検証主人公",
          heroine_name: "検証ヒロイン",
          player_address: "検証主人公さん",
        })) {
          if (!story.variablesState.GlobalVariableExistsWithName(name))
            throw new Error(`Missing tourism guide variable: ${name}`);
          story.variablesState.$(name, value);
        }
        // The name in Latin letters: only where the story declares it (modules.ink does).
        if (story.variablesState.GlobalVariableExistsWithName("player_name_latin")) story.variablesState.$("player_name_latin", latin);
        let count = 0;
        let hasText = false;
        let speaker: string = "narrator";
        let explicitEmotion = false;
        while (story.canContinue) {
          checkLinesWithoutChoice(++count);
          const line = story.Continue()?.trim() ?? "";
          const tags = parseStoryTags(story.currentTags ?? [], context);
          if (tags.speaker) speaker = tags.speaker;
          if (tags.emotion !== undefined) explicitEmotion = true;
          if (tags.effects.length)
            throw new Error("Tourism guide cannot grant effects");
          if (line) {
            hasText = true;
            observeForStory?.(guideStoryId)(line, speaker, explicitEmotion);
            explicitEmotion = false;
          }
        }
        if (!hasText) throw new Error("Tourism guide is empty");
        if (story.currentChoices.length)
          throw new Error("Tourism guide cannot contain choices");
      });
    } catch (error) {
      throw new Error(
        `${storyLabel(guideStoryId)} (landmark ${landmark.id}): ${error instanceof Error ? error.message : String(error)}`,
        { cause: error },
      );
    }
    guideCount++;
  }
  for (const clue of catalog.clues) {
    const landmark = catalog.landmarks.find(
      (item) => item.id === clue.landmarkId,
    );
    if (!landmark?.clueIds.includes(clue.id))
      throw new Error(`Unlisted tourism clue: ${clue.id}`);
    // The photo the clue is on is one of its landmark's observation photos (its region is a fraction of that photo).
    if (clue.imageAssetId !== undefined && !observationPhotoIds(landmark).includes(clue.imageAssetId))
      throw new Error(`手がかり ${clue.id} の写真（imageAssetId: ${clue.imageAssetId}）は、観光地 ${landmark.id} の観察の写真` +
        `（imageAssetId と observationImageAssetIds）のどれかにしてください` +
        `（A clue's photo is one of its landmark's observation photos: ${clue.id}/${clue.imageAssetId}）`);
    // An empty list is an observation-only clue and needs no check. A listed
    // question must belong to a quiz of the clue's own landmark, to the
    // city finale of the landmark's city (it has no landmark; its clue book
    // reads the whole city's clues, and a reasoning finale uses them as case evidence),
    // or to the quiz of a scene of the city (docs/17 stage 2c-1).
    for (const questionId of clue.relatedQuestionIds) {
      if (
        !sceneQuestionIds.has(questionId) &&
        !Object.values(quizzes).some(
          (quiz) =>
            (quiz.landmarkId === clue.landmarkId ||
              (quiz.scope === "city_finale" && quiz.cityId === landmark.cityId)) &&
            quiz.questions.some((question) => question.id === questionId),
        )
      )
        throw new Error(`Unknown related tourism question: ${questionId}`);
    }
  }
  return guideCount;
}
