import { z } from "zod";
import { journeyFilesShip, type Journey, type OpeningMovieCredit } from "./journey-catalog";
import { journeys } from "./journeys";
import { observationPhotoIds, type LandmarkDefinition, type TourismAsset } from "./tourism-schemas";
import type { SoundEntry, SoundSource } from "./sounds";

import { t } from "../i18n";
// The data of the credits list (「出典とライセンス」): the photos grouped by
// journey and kind, the sound effects', the music's and the ambience's sources, the voices' and the opening movies'
// works by journey, the map and font lines, and the
// library licences that the production build writes. Pure functions, and photoCredits() over the
// generated content for the screen. Artwork made for Dreamscape
// (presentation/own-artwork.json) is never listed; only the note below says so.

/** How a photo is used: by a landmark (観光地), only as a scene background (背景), or not at all (その他, still served). */
export type PhotoKind = "landmark" | "background" | "other";

export const PHOTO_KIND_LABELS: Readonly<Record<PhotoKind, string>> = { landmark: t("観光地"), background: t("背景"), other: t("その他") };

export type PhotoCredit = {
  asset: TourismAsset;
  /** The place the photo shows: its landmark's name, else its first background's name, else its description. */
  labelJa: string;
  /**
   * The text of the link to the original image: 「元の画像：{Commons file name}」.
   * CC 2.0–3.0 licences ask for the title of the work if supplied; the data has
   * no title, so the Commons file name stands in for it (decision D3).
   */
  sourceLinkJa: string;
};

export type JourneyPhotoCredits = {
  journeyId: string;
  nameJa: string;
  /**
   * The journey is not playable yet. The development server serves its photos (decision D1); a production build
   * serves none of them and lists no credit for them (photoCredits; user decision 2026-11-16).
   */
  preparing: boolean;
  count: number;
  /** e.g. 「ミラノ編（13枚）」, 「ウズベキスタン編（準備中・40枚）」. */
  headingJa: string;
  kinds: { kind: PhotoKind; labelJa: string; credits: PhotoCredit[] }[];
};

/**
 * The Commons file name of a Wikimedia Commons file page
 * (`https://commons.wikimedia.org/wiki/File:Duomo_di_Milano.jpg` →
 * `Duomo di Milano.jpg`), or null for any other URL.
 */
export function commonsFileTitle(sourceUrl: string): string | null {
  let url: URL;
  try {
    url = new URL(sourceUrl);
  } catch {
    return null;
  }
  const match = /^\/wiki\/File:(.+)$/u.exec(url.pathname);
  if (url.hostname !== "commons.wikimedia.org" || !match) return null;
  try {
    return decodeURIComponent(match[1]).replaceAll("_", " ");
  } catch {
    return null;
  }
}

/**
 * Every served tourism photo, grouped by journey (catalog order, which is the
 * manifests' order) and inside a journey by kind (観光地, 背景, その他; the
 * first that applies). `imageJourneys` is the generated index of which journey
 * provides each asset; an asset that no journey provides is an error, since
 * its credit would be missing from the list. Journeys without photos are left out.
 */
export function groupPhotoCredits(input: {
  journeys: readonly Pick<Journey, "id" | "nameJa" | "status">[];
  tourismAssets: readonly TourismAsset[];
  landmarks: readonly Pick<LandmarkDefinition, "nameJa" | "imageAssetId" | "observationImageAssetIds">[];
  backgrounds: Readonly<Record<string, { nameJa: string; imageAssetId?: string }>>;
  imageJourneys: Readonly<Record<string, readonly string[]>>;
}): JourneyPhotoCredits[] {
  const assets = new Map(input.tourismAssets.map((asset) => [asset.id, asset]));
  const journeyOf = new Map<string, string>();
  for (const [journeyId, ids] of Object.entries(input.imageJourneys))
    for (const id of ids) {
      if (!assets.has(id)) throw new Error(`Unknown tourism asset in the image index: ${journeyId}/${id}`);
      if (journeyOf.has(id)) throw new Error(`Tourism asset in two journeys of the image index: ${id}`);
      journeyOf.set(id, journeyId);
    }
  for (const asset of input.tourismAssets)
    if (!journeyOf.has(asset.id) || !input.journeys.some((journey) => journey.id === journeyOf.get(asset.id)))
      throw new Error(`Tourism asset without a journey in the image index: ${asset.id}`);

  const landmarkName = new Map<string, string>();
  // A landmark's photos: its own and the further ones its observation shows (observationPhotoIds), under its name.
  for (const landmark of input.landmarks)
    for (const assetId of observationPhotoIds(landmark)) if (!landmarkName.has(assetId)) landmarkName.set(assetId, landmark.nameJa);
  const backgroundName = new Map<string, string>();
  for (const background of Object.values(input.backgrounds))
    if (background.imageAssetId && !backgroundName.has(background.imageAssetId)) backgroundName.set(background.imageAssetId, background.nameJa);
  const kindOf = (asset: TourismAsset): PhotoKind =>
    landmarkName.has(asset.id) ? "landmark" : backgroundName.has(asset.id) ? "background" : "other";
  const credit = (asset: TourismAsset): PhotoCredit => {
    const title = commonsFileTitle(asset.sourceUrl);
    return {
      asset,
      labelJa: landmarkName.get(asset.id) ?? backgroundName.get(asset.id) ?? asset.altJa,
      sourceLinkJa: title ? t("元の画像：{title}", { title }) : t("元の画像"),
    };
  };

  return input.journeys.flatMap((journey): JourneyPhotoCredits[] => {
    const own = input.tourismAssets.filter((asset) => journeyOf.get(asset.id) === journey.id);
    if (!own.length) return [];
    const preparing = journey.status === "preparing";
    const kinds = (Object.keys(PHOTO_KIND_LABELS) as PhotoKind[])
      .map((kind) => ({ kind, labelJa: PHOTO_KIND_LABELS[kind], credits: own.filter((asset) => kindOf(asset) === kind).map(credit) }))
      .filter((group) => group.credits.length > 0);
    return [{
      journeyId: journey.id, nameJa: journey.nameJa, preparing, count: own.length,
      headingJa: preparing ? t("{name}（準備中・{count}枚）", { name: journey.nameJa, count: own.length }) : t("{name}（{count}枚）", { name: journey.nameJa, count: own.length }), kinds,
    }];
  });
}

/** `src/content/generated/image-journeys.json` (written by content:build, scripts/image-rights.ts imageJourneyIndex). */
export const imageJourneyIndexSchema = z.object({
  schemaVersion: z.literal(1),
  journeys: z.record(z.string().min(1), z.array(z.string().min(1))),
}).strict();

/** Sources, and what the sounds or tracks made from them are for (the uses of groupSoundCredits). */
export type SourceUses = { sources: readonly SoundSource[]; sounds: readonly Pick<SoundEntry, "useJa" | "sources">[] };

/**
 * What content:build writes for the credits list of one layer (scripts/content-outputs.ts creditsData): the core layer's
 * (src/content/generated/credits.json) and each journey's (generated/journey-credits/<journeyId>.json; a file of its pack
 * in a production build): the photos and the journey that gives them, the names of the places they show, and the sound
 * effects', the music's and the ambience's sources and uses.
 */
export type CreditsPart = {
  assets: readonly TourismAsset[];
  landmarks: readonly Pick<LandmarkDefinition, "nameJa" | "imageAssetId" | "observationImageAssetIds">[];
  backgrounds: Readonly<Record<string, { nameJa: string; imageAssetId?: string }>>;
  imageJourneys: Readonly<Record<string, readonly string[]>>;
  sounds: SourceUses;
  music: SourceUses;
  ambience: SourceUses;
};

/** What the credits list shows (src/content/credits-data.ts loadCreditsData): the core layer's part and the journeys'. */
export type CreditsData = { shared: CreditsPart; journeys: Readonly<Record<string, CreditsPart>> };

/** The parts of `data`: the core layer's first, then the journeys' in catalog order. */
function creditParts(data: CreditsData): CreditsPart[] {
  return [data.shared, ...journeys.flatMap((journey) => (Object.hasOwn(data.journeys, journey.id) ? [data.journeys[journey.id]] : []))];
}

/**
 * The photo credits of `data` (every served tourism photo), for the credits list. A production build
 * (`production`) serves no file of a journey players cannot open yet (journeyFilesShip; scripts/withheld-files.ts),
 * so the list leaves its photos out; the development server serves and lists them.
 */
export function photoCredits(data: CreditsData, production: boolean = import.meta.env.PROD): JourneyPhotoCredits[] {
  const credits = creditParts(data).flatMap((part) => groupPhotoCredits({
    journeys: journeys.filter((journey) => Object.hasOwn(part.imageJourneys, journey.id)),
    tourismAssets: part.assets, landmarks: part.landmarks, backgrounds: part.backgrounds, imageJourneys: part.imageJourneys,
  }));
  const shipped = new Set(journeys.filter(journeyFilesShip).map((journey) => journey.id));
  return production ? credits.filter((journey) => shipped.has(journey.journeyId)) : credits;
}

/** The licence of a sound's source as the list names it, and its deed (none for `own`, made for Dreamscape). */
export const SOUND_LICENSE_TEXT: Readonly<Record<SoundSource["license"], { labelJa: string; url?: string }>> = {
  "CC0 1.0": { labelJa: "CC0 1.0", url: "https://creativecommons.org/publicdomain/zero/1.0/" },
  "CC BY 3.0": { labelJa: "CC BY 3.0", url: "https://creativecommons.org/licenses/by/3.0/" },
  "CC BY 4.0": { labelJa: "CC BY 4.0", url: "https://creativecommons.org/licenses/by/4.0/" },
  "CC BY-SA 3.0": { labelJa: "CC BY-SA 3.0", url: "https://creativecommons.org/licenses/by-sa/3.0/" },
  "CC BY-SA 4.0": { labelJa: "CC BY-SA 4.0", url: "https://creativecommons.org/licenses/by-sa/4.0/" },
  own: { labelJa: t("自作") },
};

/** One source of the sound effects (or the music) in the credits list: the work, and what the sounds made from it are for (`usesJa`). */
export type SoundCredit = { source: SoundSource; usesJa: string[] };

/**
 * The sound effects' sources that some registered sound uses (or the music's, its tracks as `sounds`), in the order of
 * the lists (the shared one first), each once (a source that two layers list is the same work: content:build checks it,
 * scripts/sound-files.ts) with the uses of its sounds, each once.
 */
export function groupSoundCredits(catalog: { sources: readonly SoundSource[]; sounds: readonly Pick<SoundEntry, "useJa" | "sources">[] }): SoundCredit[] {
  const credits = new Map<string, SoundCredit>();
  for (const source of catalog.sources) if (!credits.has(source.id)) credits.set(source.id, { source, usesJa: [] });
  for (const sound of catalog.sounds)
    for (const id of sound.sources) {
      const credit = credits.get(id);
      if (credit && !credit.usesJa.includes(sound.useJa)) credit.usesJa.push(sound.useJa);
    }
  return [...credits.values()].filter((credit) => credit.usesJa.length > 0);
}

/** The sources of `kind` of every part of `data`, in order (the core layer's first), for groupSoundCredits. */
function joinedUses(data: CreditsData, kind: "sounds" | "music" | "ambience"): SourceUses {
  const parts = creditParts(data);
  return { sources: parts.flatMap((part) => part[kind].sources), sounds: parts.flatMap((part) => part[kind].sounds) };
}

/** The sound effects' sources of `data` (every layer's presentation/sounds.json), for the credits list. */
export function soundCredits(data: CreditsData): SoundCredit[] {
  return groupSoundCredits(joinedUses(data, "sounds"));
}

/** The music's sources of `data` (every layer's presentation/music.json), for the credits list: its tracks' uses. */
export function musicCredits(data: CreditsData): SoundCredit[] {
  return groupSoundCredits(joinedUses(data, "music"));
}

/** The ambience's sources of `data` (every layer's presentation/ambience.json), for the credits list: its tracks' uses. */
export function ambienceCredits(data: CreditsData): SoundCredit[] {
  return groupSoundCredits(joinedUses(data, "ambience"));
}

/** Where a journey's line voices come from (its manifest's `voiceCredits`, 2026-11-13), under the journey's name. */
export type VoiceCredit = NonNullable<Journey["voiceCredits"]>[number] & { journeyId: string; journeyNameJa: string };

/** The voices' sources, journey by journey in catalog order (content:build allows them only on a journey with voices). */
export function groupVoiceCredits(catalog: readonly Pick<Journey, "id" | "nameJa" | "voiceCredits">[]): VoiceCredit[] {
  return catalog.flatMap((journey) => (journey.voiceCredits ?? []).map((credit) => ({ ...credit, journeyId: journey.id, journeyNameJa: journey.nameJa })));
}

/** The voices' sources of the generated content, for the credits list. */
export function voiceCredits(): VoiceCredit[] {
  return groupVoiceCredits(journeys);
}

/** The works inside one journey's opening movie (its manifest's `openingMovie.credits`, 2026-11-17), under its name. */
export type JourneyMovieCredits = {
  journeyId: string;
  nameJa: string;
  /** e.g. 「インド・ゴールデントライアングル編（9件）」. */
  headingJa: string;
  credits: OpeningMovieCredit[];
};

/** The opening movies' works, journey by journey in catalog order; journeys without a movie or without credits are left out. */
export function groupMovieCredits(catalog: readonly Pick<Journey, "id" | "nameJa" | "openingMovie">[]): JourneyMovieCredits[] {
  return catalog.flatMap((journey): JourneyMovieCredits[] => {
    const credits = journey.openingMovie?.credits ?? [];
    return credits.length ? [{ journeyId: journey.id, nameJa: journey.nameJa, headingJa: t("{name}（{count}件）", { name: journey.nameJa, count: credits.length }), credits }] : [];
  });
}

/**
 * The opening movies' works of the generated content (or of `catalog`), for the credits list. As with the photos, a
 * production build (`production`) leaves out a journey players cannot open yet: it serves none of its files, its movie
 * included.
 */
export function movieCredits(production: boolean = import.meta.env.PROD,
  catalog: readonly Pick<Journey, "id" | "nameJa" | "status" | "openingMovie">[] = journeys): JourneyMovieCredits[] {
  return groupMovieCredits(production ? catalog.filter(journeyFilesShip) : catalog);
}

/**
 * The libraries bundled into the production build and their licences, as
 * Vite's `build.license` writes them (`third-party-licenses.json` next to
 * index.html; production builds only).
 */
export const THIRD_PARTY_LICENSES_FILE = "third-party-licenses.json";

const thirdPartyLicensesSchema = z.array(z.object({
  name: z.string().min(1),
  version: z.string().min(1),
  identifier: z.string().min(1),
  text: z.string().min(1),
}));
export type ThirdPartyLicense = z.infer<typeof thirdPartyLicensesSchema>[number];

/** The licence list of the production build, or null when `value` is not one (the dev server answers with its HTML page). */
export function parseThirdPartyLicenses(value: unknown): ThirdPartyLicense[] | null {
  const parsed = thirdPartyLicensesSchema.safeParse(value);
  return parsed.success ? parsed.data : null;
}

/**
 * The map: tiles and data from OpenStreetMap (ODbL). The map itself keeps its
 * own attribution in view (OSMF tile usage policy); the list repeats it.
 * Licence checked on https://www.openstreetmap.org/copyright (2026-11-08).
 */
export const MAP_CREDIT = {
  textJa: t("地図データ © OpenStreetMap contributors（ODbL：オープンデータベースライセンス）"),
  url: "https://www.openstreetmap.org/copyright",
  noteJa: t("地図の表示には Leaflet を使っています。"),
} as const;

/**
 * The fonts, as a courtesy (decision D4). Noto Sans JP is loaded from Google Fonts (index.html), not shipped (google/fonts
 * ofl/notosansjp, checked 2026-11-08), under the SIL Open Font License 1.1; Noto Serif JP, under the same licence, is
 * drawn into the opening movie (gt_opening.mp4), the game's only words still in it since 2026-11-28 (one typeface).
 * Fasol SP Demo by Sasha Pavljenko (the user's choice of 2026-11-17) is shipped with the game as the unmodified demo file
 * (src/minigames/mehndi_hidden_name/fonts/, beside its licence, LICENSE-FasolSP.txt; checked 2026-11-17): free to use,
 * commercial use included; no resale; the font may be shared, with a link to its author, which the links give. What it
 * draws is not said (the player's name in the henna and the decorations made of its letters: saying so here would give
 * the scene away, as the spelling field did, the user's word of 2026-11-17).
 */
export const FONT_CREDIT = {
  textJa: t("Noto Sans JP（Google Fonts から読み込んでいます）・Noto Serif JP（オープニングムービーの字）（SIL Open Font License 1.1）。") +
    t("Fasol SP Demo（Sasha Pavljenko。デモ版の利用許諾：商用を含めて無料、フォントの再販売は禁止、作者へのリンクを添えて共有できる）。") +
    t("ゲームの中の飾り文字に使い、ゲームと一緒に配っています。"),
  links: [
    { labelJa: "Noto Sans JP", url: "https://fonts.google.com/noto/specimen/Noto+Sans+JP" },
    { labelJa: "Noto Serif JP", url: "https://fonts.google.com/noto/specimen/Noto+Serif+JP" },
    { labelJa: "SIL Open Font License", url: "https://openfontlicense.org/" },
    { labelJa: t("Sasha Pavljenko（Fasol SP の作者）"), url: "https://pavljenko.ru/" },
    { labelJa: "Fasol SP（JustFreeFonts.com）", url: "https://justfreefonts.com/fonts/fasol-sp/" },
  ],
} as const;

/**
 * The footnote of the list (decision D5): own artwork is left out on purpose, and where fact sources are
 * shown (the clue book's cards, ClueDetails, and, while a quiz's explanation shows, ≡メニュー's 「画面の出典」,
 * PhotoCredits.tsx; no date screen shows fact sources, only its background's image credit).
 */
export const OWN_ARTWORK_NOTE_JA =
  t("Dreamscape のために作った絵（キャラクターの立ち絵・アイコンなど）は、この一覧に載せていません。") +
  t("情報の出典は、手がかり帳と、クイズの解説を表示している間の「画面の出典」に表示しています。");

/**
 * The note of 「画面の出典」 over the free-time screen (「写真の出典」 until 2026-11-20) (UI step 1.5): its list rows and its backdrop show the
 * copies that content:build reduced (the rows also cropped) from the credited photo (derived-images.ts).
 * The copies keep the photo's own credit and licence; this note adds the change to `modificationJa`.
 */
export const DERIVED_PHOTO_NOTE_JA = t("この画面では、写真を縮小して表示しています（一覧の写真は切り抜きもしています）。");

/**
 * The same note on the one photo of the resume recap (2026-11-13; journey-moments.ts recapPicture): a place's photo in
 * its `recap` copy, reduced and cropped to the card's 3:2 frame (derived-images.ts), with its credit in ≡メニュー's
 * 「画面の出典」 while the card shows (2026-11-15; PhotoCredits.tsx recapPhotos).
 */
export const RECAP_PHOTO_NOTE_JA = t("写真を縮小して表示しています（枠に合わせて切り抜きもしています）。");
