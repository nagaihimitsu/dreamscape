import { createHash } from "node:crypto";
import { existsSync, mkdirSync, readdirSync, rmSync, statSync, utimesSync } from "node:fs";
import { readFile, rename, writeFile } from "node:fs/promises";
import path from "node:path";
import sharp from "sharp";
import { derivedImageFile, titleImageFile, type DerivedImageKind } from "../src/content/code-images";
import { chooseCardPhotos, chooseCityBackdrop, choosePlacePhoto } from "../src/content/photo-choice";
import type { TourismAsset } from "../src/content/tourism-schemas";
import type { TravelPlace } from "../src/content/travel-schemas";
import { requireServedFile } from "./public-assets";

// Reduced copies of the photos the free-time screen shows (UI spec §4.2): a
// `card` for every photo a place's row can show (photo-choice.ts
// choosePlacePhoto) and 「待機」's, the tour's and the shop's (chooseCardPhotos) and a `backdrop` for every city backdrop; and a `recap`
// (2026-11-13) of the photo of each 話's map place, which the resume
// recap shows when the 話 took no album photo (journey-moments.ts
// subjectPicture: sharp on a 3× phone at its 280 px); and a square `thumb`
// (2026-11-27) of every album and SNS picture, which 旅の記録's grids read
// (the 「写真」 grid, the SNS's person pages), and (2026-12-11) of every 旅の図鑑
// term's photo, which 旅の図鑑's grid reads (GlossaryPage.tsx; the opened
// entry keeps the photo whole), and (2026-12-13) of every 旅の展示室 exhibit's photo (ExhibitsPage.tsx). content:build
// makes them after the content is valid and serves them from the generated
// public folder only (content-outputs.ts); they never enter content/ or git.
// The copies are kept in a cache (node_modules/.cache) keyed by the SHA-256 of the source file and the settings
// below, so a build only encodes new or changed photos; the served copies that
// no photo needs any more are removed like every other generated public file.

/** How each copy is made. A change here (or in libvips) gives every copy a new cache key. */
export const DERIVED_IMAGE_SETTINGS = {
  /** A 480×320 cover crop: free time's chosen card (about 190 px wide on a phone) sharp at 2.5× (2026-11-25; target ≤ 32 KiB). */
  card: { width: 480, height: 320, fit: "cover", withoutEnlargement: false, quality: 62 },
  /** The longest side 1280 px, never enlarged (target ≤ 200 KiB). */
  backdrop: { width: 1280, height: 1280, fit: "inside", withoutEnlargement: true, quality: 60 },
  /** An 840×560 cover crop: the recap's 3:2 frame (160 px wide, 280 px on a 320-px phone) at 3× (target ≤ 80 KiB). */
  recap: { width: 840, height: 560, fit: "cover", withoutEnlargement: false, quality: 60 },
  /**
   * A 256×256 cover crop: an album or SNS picture in 旅の記録's grids (5 to 7 a row, about 70 px on a phone) at 3× (2026-11-27;
   * target ≤ 16 KiB), and a 旅の図鑑 term's photo in its grid (76 to 100 px tiles; 2026-12-11).
   */
  thumb: { width: 256, height: 256, fit: "cover", withoutEnlargement: false, quality: 60 },
  /**
   * A journey's title art, at most 1080 px high (and 1920 wide), never enlarged (2026-12-02 user decision: lighter title
   * photos; the title is a full-screen background under its tint. India's 1920×1279 368 KB photo becomes about 170 KB).
   */
  title: { width: 1920, height: 1080, fit: "inside", withoutEnlargement: true, quality: 68 },
} as const satisfies Record<DerivedImageKind, { width: number; height: number; fit: "cover" | "inside"; withoutEnlargement: boolean; quality: number }>;

/** Bump when the way a copy is encoded changes outside the settings. */
const cacheFormat = 1;
/**
 * Cached copies kept beside the ones a build uses (about 30 KiB a card, up to 80 KiB a recap, up to 200 KiB a backdrop):
 * those of other branches or of the sample journey; beyond them the least recently used are removed. (2026-11-30: a flat
 * 600 was below the 834 copies of a build, which then encoded the same 234 again every time.)
 */
const keptEntries = 600;
const repositoryRoot = path.resolve(import.meta.dirname, "..");
export const DERIVED_IMAGE_CACHE_DIRECTORY = path.join(repositoryRoot, "node_modules", ".cache", "dreamscape", "derived-images");

export type DerivedImage = {
  /** The served path (code-images.ts derivedImageFile). */
  path: string;
  kind: DerivedImageKind;
  assetId: string;
  /** The source photo on disk. */
  source: string;
};

/**
 * Every copy the game can ask for: a card per place photo, a backdrop per
 * city backdrop, a recap per photo of a place where a 話 is on the map
 * (`storyPlaceIds`), a thumb per album or SNS picture and per 旅の図鑑 term's
 * photo, a title per journey's title art, once per served path. `journeyOf` maps an asset ID to
 * the journey that provides it (image-rights.ts imageJourneyIndex).
 */
export function derivedImageList(input: {
  /** The tourism photos (tourism/catalog.json assets). */
  assets: readonly TourismAsset[];
  cities: readonly {
    city: { backdropAssetId?: string };
    places: readonly TravelPlace[];
    /** The places of the city's 話 (titled scenes the map starts, docs/17 stage 2b): their map events' places. */
    storyPlaceIds: readonly string[];
    /** Its travel settings and shop, for the photos of 「待機」's, the tour's and the shop's cards (none: no such photos). */
    settings?: { waitPhotoAssetId?: string; tourPhotoAssetId?: string };
    shop?: { photoAssetId?: string };
  }[];
  journeyOf: ReadonlyMap<string, string>;
  publicFiles: ReadonlyMap<string, string>;
  /** The album's and the SNS's pictures (their IDs are one namespace: sns-posts.ts), each made a `thumb`. */
  pictures?: readonly { id: string; path: string; journeyId: string }[];
  /**
   * 旅の図鑑's terms (generated/glossary.json) and 旅の展示室's exhibits (generated/exhibits.json; 2026-12-13): the tourism photo
   * of each (`imageId`) made a `thumb` for the grids.
   */
  entries?: readonly { imageId: string }[];
  /** Each journey's title art (its manifest's `titleArt.imagePath`), made a `title` (titleImageFile). */
  titles?: readonly { journeyId: string; path: string }[];
}): DerivedImage[] {
  const images = new Map<string, DerivedImage>();
  const add = (asset: TourismAsset | null, kind: DerivedImageKind) => {
    if (!asset) return;
    const journeyId = input.journeyOf.get(asset.id);
    if (!journeyId) throw new Error(`Tourism image without a journey: ${asset.id}`);
    const served = derivedImageFile(journeyId, asset.id, kind);
    if (!images.has(served)) images.set(served, { path: served, kind, assetId: asset.id, source: requireServedFile(input.publicFiles, asset.path) });
    // A tourism photo's `thumb` shares its folder and name with the album's and the SNS's pictures: one ID, one picture.
    else if (images.get(served)!.source !== requireServedFile(input.publicFiles, asset.path))
      throw new Error(`Two pictures would share the reduced copy ${served}: give the tourism image ${asset.id} another ID`);
  };
  for (const { city, places, storyPlaceIds, settings = {}, shop } of input.cities) {
    for (const place of places) add(choosePlacePhoto(input.assets, place), "card");
    for (const asset of Object.values(chooseCardPhotos(input.assets, { settings, shop }))) add(asset, "card");
    add(chooseCityBackdrop(input.assets, city), "backdrop");
    // 前回までのあらすじ's photo: a 話's place (a titled scene the map starts, a date among them; journey-moments.ts recapSubject).
    for (const place of places.filter((item) => storyPlaceIds.includes(item.id)))
      add(choosePlacePhoto(input.assets, place), "recap");
  }
  for (const picture of input.pictures ?? []) {
    const served = derivedImageFile(picture.journeyId, picture.id, "thumb");
    if (!images.has(served)) images.set(served, { path: served, kind: "thumb", assetId: picture.id, source: requireServedFile(input.publicFiles, picture.path) });
  }
  // 旅の図鑑's and 旅の展示室's grids (after the pictures, so a tourism photo whose ID an album or SNS picture already has is
  // caught above).
  const assetById = new Map(input.assets.map((asset) => [asset.id, asset]));
  for (const entry of input.entries ?? []) add(assetById.get(entry.imageId) ?? null, "thumb");
  for (const title of input.titles ?? []) {
    const served = titleImageFile(title.journeyId);
    images.set(served, { path: served, kind: "title", assetId: title.journeyId, source: requireServedFile(input.publicFiles, title.path) });
  }
  return [...images.values()];
}

/** Encode one copy of `bytes` (a JPEG, PNG or WebP photo). */
export async function encodeDerivedImage(bytes: Buffer, kind: DerivedImageKind): Promise<Buffer> {
  const { width, height, fit, withoutEnlargement, quality } = DERIVED_IMAGE_SETTINGS[kind];
  return sharp(bytes).rotate().resize({ width, height, fit, withoutEnlargement }).webp({ quality }).toBuffer();
}

const sha256 = (data: string | Buffer) => createHash("sha256").update(data).digest("hex");

/**
 * Make sure every copy is in the cache (encoding the missing ones) and return
 * the served path → cached file map for the generated public folder, with how
 * many copies were encoded and reused.
 */
export async function prepareDerivedImages(
  images: readonly DerivedImage[],
  cacheDirectory = DERIVED_IMAGE_CACHE_DIRECTORY,
): Promise<{ files: Map<string, string>; made: number; reused: number }> {
  mkdirSync(cacheDirectory, { recursive: true });
  removeLeastRecentlyUsed(cacheDirectory, images.length + keptEntries);
  const sources = new Map<string, Promise<{ bytes: Buffer; hash: string }>>();
  const readSource = (file: string) => {
    if (!sources.has(file)) sources.set(file, readFile(file).then((bytes) => ({ bytes, hash: sha256(bytes) })));
    return sources.get(file)!;
  };
  let made = 0;
  let reused = 0;
  const entries = await Promise.all(images.map(async (image): Promise<[string, string]> => {
    const { bytes, hash } = await readSource(image.source);
    const key = sha256(`${cacheFormat}\n${hash}\n${image.kind}\n${JSON.stringify(DERIVED_IMAGE_SETTINGS[image.kind])}\nvips ${sharp.versions.vips}`);
    const file = path.join(cacheDirectory, `${key}.webp`);
    if (existsSync(file)) {
      reused += 1;
      // The access time records the use (least recently used first out); the modification time stays, so the
      // served copy is not copied again (seconds as numbers keep sub-millisecond precision; a Date would round).
      utimesSync(file, Date.now() / 1000, statSync(file).mtimeMs / 1000);
    } else {
      // Written under a temporary name and renamed, so a parallel build never reads half a file.
      const temporary = `${file}.${process.pid}.${Math.random().toString(36).slice(2)}.tmp`;
      await writeFile(temporary, await encodeDerivedImage(bytes, image.kind));
      await rename(temporary, file);
      made += 1;
    }
    return [image.path, file];
  }));
  return { files: new Map(entries), made, reused };
}

function removeLeastRecentlyUsed(directory: string, limit: number) {
  const entries = readdirSync(directory).filter((name) => name.endsWith(".webp"));
  if (entries.length <= limit) return;
  entries.map((name) => ({ file: path.join(directory, name), used: statSync(path.join(directory, name)).atimeMs }))
    .sort((left, right) => left.used - right.used)
    .slice(0, entries.length - limit)
    .forEach(({ file }) => rmSync(file, { force: true }));
}
