import { hasObservation, observationPhotoIds, type LandmarkDefinition, type TourismCatalog } from "../src/content/tourism-schemas";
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
 * A city's landmarks, their photos and clues. A landmark's guide and observation are in its scene (docs/17 stage 3b), walked as
 * that scene. The image files themselves are checked by checkTourismImages (content-images.ts).
 */
export function validateTourism(
  catalog: TourismCatalog,
  cityId: string,
  plannedLandmarkIds: string[],
  /** The questions of the city's scenes' quizzes (`::: quiz` in a `# scene`, docs/17 stage 2): a clue of the city may name them. */
  sceneQuestionIds: ReadonlySet<string> = new Set(),
): void {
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
  for (const landmark of catalog.landmarks) {
    if (landmark.cityId !== cityId || !plannedLandmarkIds.includes(landmark.id))
      throw new Error(`Unknown tourism city/landmark: ${landmark.id}`);
    if (!catalog.assets.some((asset) => asset.id === landmark.imageAssetId))
      throw new Error(`Unknown tourism imageAssetId: ${landmark.id}`);
    const photoProblem = observationPhotoProblem(landmark, catalog);
    if (photoProblem) throw new Error(photoProblem);
    for (const clueId of landmark.clueIds) {
      const clue = catalog.clues.find((item) => item.id === clueId);
      if (!clue || clue.landmarkId !== landmark.id)
        throw new Error(`Unknown or mismatched tourism clue: ${clueId}`);
    }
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
    // question must belong to the quiz of a scene of the city (docs/17 stage 2c-1).
    for (const questionId of clue.relatedQuestionIds) {
      if (!sceneQuestionIds.has(questionId)) throw new Error(`Unknown related tourism question: ${questionId}`);
    }
  }
}
