import { getCityContent, getCityShop, tourismAssets } from "./index";
import { chooseCardPhotos, choosePlacePhoto } from "./photo-choice";
import type { TourismAsset } from "./tourism-schemas";

/**
 * The photo of a place (its `photoAssetId`; photo-choice.ts choosePlacePhoto over the generated content), or null for a
 * plain tile. Show its `card` copy (derivedImagePath).
 */
export function getPlacePhoto(cityId: string, placeId: string): TourismAsset | null {
  const place = getCityContent(cityId).travel.places.find((item) => item.id === placeId);
  return place ? choosePlacePhoto(tourismAssets, place) : null;
}

/** The photos of a city's 「待機」, tour and shop cards (photo-choice.ts chooseCardPhotos), each null for a plain tile. */
export function getCardPhotos(cityId: string): ReturnType<typeof chooseCardPhotos> {
  return chooseCardPhotos(tourismAssets, { settings: getCityContent(cityId).travelSettings, shop: getCityShop(cityId) });
}
