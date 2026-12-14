// The files a public/ folder serves by ID (sounds, music, ambience, voices, album and SNS pictures, mini-game pictures):
// one file each directly in its folder, named `<ID>.<extension>`. Pure (no dependencies).

/**
 * The one rule for a served file's ID (its file name without the extension): lower-case letters, digits and
 * underscores, which may start with a digit (a content ID, src/content/content-id.ts, starts with a letter).
 */
export const SERVED_FILE_ID = /^[a-z0-9_]+$/u;

/**
 * The ID of a served path that names a file directly in `folder` (`<folder>/<ID>.<extension>`, the extension one of
 * `extensions`, the ID matching `idPattern`), or undefined for any other path.
 */
export function servedFileId(assetPath: string, folder: string, extensions: readonly string[], idPattern: RegExp): string | undefined {
  const prefix = `${folder}/`;
  if (!assetPath.startsWith(prefix)) return undefined;
  const name = assetPath.slice(prefix.length);
  const dot = name.lastIndexOf(".");
  const id = name.slice(0, dot);
  return dot > 0 && idPattern.test(id) && extensions.includes(name.slice(dot + 1)) ? id : undefined;
}
