import type { TourismAsset } from "./tourism-schemas";
import type { TravelPlace } from "./travel-schemas";

// Which registered tourism photo the free-time screen shows for a place (its
// list row) and for a city (the backdrop). Pure, so the game (place-photo.ts,
// city-backdrop.ts) and content:build (scripts/derived-images.ts, which writes
// the reduced copies of exactly these photos) choose the same ones.
// A placeholder asset (isPlaceholder) is never chosen: only the scenes with the
// 「仮画像」 notice show those.

function usableAsset(assets: readonly TourismAsset[], assetId: string | undefined): TourismAsset | null {
  const asset = assetId === undefined ? undefined : assets.find((item) => item.id === assetId);
  return asset && !asset.isPlaceholder ? asset : null;
}

/**
 * The photo of a place (docs/17 stage 5: written on the place in the data file, as the hotel's always was): its
 * `photoAssetId`, else null (a plain tile). Nothing is taken from its landmark or its background any more.
 */
export function choosePlacePhoto(assets: readonly TourismAsset[], place: Pick<TravelPlace, "photoAssetId">): TourismAsset | null {
  return usableAsset(assets, place.photoAssetId);
}

/**
 * The photos of a city's other free-time cards (2026-11-25): 「待機」's and the tour's (travel settings `waitPhotoAssetId`,
 * `tourPhotoAssetId`) and its shop's (shop/catalog.json `photoAssetId`), each null for the plain tile.
 */
export function chooseCardPhotos(
  assets: readonly TourismAsset[],
  input: { settings: { waitPhotoAssetId?: string; tourPhotoAssetId?: string }; shop?: { photoAssetId?: string } },
): { wait: TourismAsset | null; tour: TourismAsset | null; shop: TourismAsset | null } {
  return {
    wait: usableAsset(assets, input.settings.waitPhotoAssetId),
    tour: usableAsset(assets, input.settings.tourPhotoAssetId),
    shop: usableAsset(assets, input.shop?.photoAssetId),
  };
}

/** A city's free-time backdrop (`cities/<cityId>.json` backdropAssetId), or null for the plain background. */
export function chooseCityBackdrop(assets: readonly TourismAsset[], city: { backdropAssetId?: string }): TourismAsset | null {
  return usableAsset(assets, city.backdropAssetId);
}
