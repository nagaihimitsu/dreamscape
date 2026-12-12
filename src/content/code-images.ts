import { REACTION_MARKS, type ReactionMark } from "./dialogue-reactions";

// Served files (URL paths below the game's base) that the game's code names
// itself. Every other image path comes from content data, which content:build
// checks. The dev server answers a missing file with its HTML page, so the
// browser would not show the loss: content:build checks these files and
// that no other code names a served path.

/** The icon of a held item whose catalog entry has no `iconPath`. */
export const DEFAULT_ITEM_ICON = "assets/items/item.svg";

/** The protagonist's icon (2026-11-30 user decision): their face among those who like a post on the SNS. */
export const PLAYER_ICON = "assets/characters/protagonist/icon.webp";

/** The decorative artwork of a reaction mark. */
export function reactionMarkImage(mark: ReactionMark): string {
  return `assets/effects/${mark}.svg`;
}

/** The reduced copies of tourism photos that content:build writes (scripts/derived-images.ts). */
/** `thumb`: a square copy of an album or SNS picture, for the grids of 旅の記録 (2026-11-27), and of a 旅の図鑑 term's photo, for its grid (2026-12-11). */
/** `title`: a lighter copy of a journey's title art (titleImageFile, 2026-12-02). */
export type DerivedImageKind = "card" | "backdrop" | "recap" | "thumb" | "title";

/**
 * The served file of a tourism photo's reduced copy, written by content:build
 * into the generated public folder only (never into a public/ folder). The game
 * names it through derivedImagePath (derived-images.ts).
 */
export function derivedImageFile(journeyId: string, assetId: string, kind: DerivedImageKind): string {
  return `${derivedImageDirectory(journeyId)}${assetId}.${kind}.webp`;
}

/**
 * The served file of a journey's title art as the title shows it (2026-12-02 user decision): a lighter copy of its
 * manifest's `titleArt` image, written by content:build like the other reduced copies (scripts/derived-images.ts), so the
 * title's picture takes less of the line a first start shares with the game's files.
 */
export function titleImageFile(journeyId: string): string {
  return `${derivedImageDirectory(journeyId)}title.webp`;
}

/** The served folder (with its trailing slash) of the reduced copies of a journey's photos (derivedImageFile). */
export function derivedImageDirectory(journeyId: string): string {
  return `assets/derived/${journeyId}/`;
}

/** Every served file the code uses; they belong to the root public/ (shared by every journey). */
export const CODE_IMAGE_FILES: readonly string[] = [...REACTION_MARKS.map(reactionMarkImage), DEFAULT_ITEM_ICON, PLAYER_ICON];
