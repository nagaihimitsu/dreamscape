// Which file a moving standing picture reads from where (LivePortrait.tsx, 2026-11-20): an outfit's own layers from its
// folder (characters.json `avatar`), and its face drawings from the face folder it shares with the character's other
// outfits (`avatarFace`) or else from its own built/sprites/. The names are mesh-avatar's (createMeshAvatar `assets`).
//
// The drawings are served as light WebP (2026-11-29, as the still pictures: scripts/image-optimization.ts
// PORTRAIT_WEBP), their lossless originals kept in authoring/; the hair mask, read and never drawn, stays a PNG.
// mesh-avatar asks for every picture by a `.png` name, so its names map to the served files here.

/** A moving picture's folders: `folder` its own (ending in "/"), `sprites` where its face drawings are (or null). */
export type LivePortraitFolders = { folder: string; sprites: string | null };

/** The folder of an outfit's face drawings: the shared face folder when it names one, else its own built/sprites/. */
export function spriteFolderOf(folder: string, face: string | undefined): string {
  return face ?? `${folder}built/sprites/`;
}

/** The served paths of a moving picture's drawings (its base, its layers, its face drawings), in that order. */
export function livePortraitDrawings(
  { folder, sprites }: LivePortraitFolders,
  layerNames: readonly string[],
  spriteNames: readonly string[],
): string[] {
  return [
    `${folder}built/base.webp`,
    ...layerNames.map((name) => `${folder}built/${name}.webp`),
    ...(sprites ? spriteNames.map((name) => `${sprites}${name}.webp`) : []),
  ];
}

/** mesh-avatar's asset names → URLs. The folders are URLs ending in "/"; the names come from the folder's
 * built/layers.json and the sprite folder's sprites.json (none when `sprites` is null). */
export function livePortraitAssets(
  { folder, sprites }: LivePortraitFolders,
  layerNames: readonly string[],
  spriteNames: readonly string[],
): Record<string, string> {
  const assets: Record<string, string> = {
    "layers.json": `${folder}built/layers.json`,
    "base.png": `${folder}built/base.webp`,
    "hairmask.png": `${folder}built/hairmask.png`,
  };
  for (const name of layerNames) assets[`${name}.png`] = `${folder}built/${name}.webp`;
  if (sprites) {
    assets["sprites/sprites.json"] = `${sprites}sprites.json`;
    for (const name of spriteNames) assets[`sprites/${name}.png`] = `${sprites}${name}.webp`;
  }
  return assets;
}
