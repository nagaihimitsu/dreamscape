import { derivedImageFile, type DerivedImageKind } from "./code-images";
import { gameCatalog } from "./game-catalogs";
import type { TourismAsset } from "./tourism-schemas";

// content:build writes a reduced copy of every photo that getPlacePhoto
// (`card`, 480×320) or getCityBackdrop (`backdrop`, longest side 1280) can
// return, and of every 旅の図鑑 term's photo (`thumb`, 256×256, for its grid),
// below the folder of the journey that provides the photo. The copies
// keep the photo's credit; the screens that show them say they are reduced
// and cropped (credits.ts DERIVED_PHOTO_NOTE_JA).

/** Which journey gives each tourism photo, of the journeys loaded (generated/image-journeys.json; src/content/game-catalogs.ts). */
const imageJourneys = gameCatalog<{ journeys: Record<string, string[]> }>("image-journeys.json").journeys;
/** The journey of each photo by its ID, made again when a journey's part has added photos. */
let journeyOfAsset = { journeys: -1, of: new Map<string, string>() };
function assetJourney(assetId: string): string | undefined {
  if (journeyOfAsset.journeys !== Object.keys(imageJourneys).length)
    journeyOfAsset = { journeys: Object.keys(imageJourneys).length, of: new Map(Object.entries(imageJourneys)
      .flatMap(([journeyId, assetIds]) => assetIds.map((id): [string, string] => [id, journeyId]))) };
  return journeyOfAsset.of.get(assetId);
}

/** The served path of a photo's reduced copy (relative to the game's base URL). */
export function derivedImagePath(asset: Pick<TourismAsset, "id">, kind: DerivedImageKind): string {
  const journeyId = assetJourney(asset.id);
  if (!journeyId) throw new Error(`No journey provides the tourism image ${asset.id}`);
  return derivedImageFile(journeyId, asset.id, kind);
}

/**
 * The served path of an album or SNS picture's square copy (`thumb`, 256 px: 旅の記録's grids). content:build makes one for
 * every such picture of the journeys it builds.
 */
export const pictureThumbPath = (picture: { id: string; journeyId: string }): string => derivedImageFile(picture.journeyId, picture.id, "thumb");
