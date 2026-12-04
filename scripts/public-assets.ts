import { existsSync } from "node:fs";
import path from "node:path";
import { isImageFile, photoPlaceOf } from "./content-layout";
import { duplicatePublicFileError, servedFolders, type ServedFolder } from "./content-sources";

// Static files live in the root `public/` (shared), in each journey's `journeys/<journeyId>/content/public/` (its sounds,
// voices and videos) and in its photos folders (`photos/`, `cities/<city>/photos/`: its images, served at `assets/…`;
// docs/16 stage 4c-4). The content loader lists them (ContentSources.publicFiles) and content:build assembles them into
// one folder that Vite serves; tools may also look a single file up on disk.

/** `journeyFolder` (repo-relative) is the folder of the journey whose data names the file, when the caller knows it. */
const missingMessage = (assetPath: string, journeyFolder = "journeys/<journeyId>/content") =>
  `Missing public file: ${assetPath}（${isImageFile(assetPath)
    ? `${journeyFolder}/${photoPlaceOf(assetPath)}、その都市だけの写真なら ${journeyFolder}/cities/<都市>/${photoPlaceOf(assetPath)}`
    : `${journeyFolder}/public/${assetPath}`} に置いてください）`;

/**
 * The file serving `assetPath` (e.g. `assets/tourism/india/delhi.jpg`), or
 * undefined when no served folder has it. Two folders providing the same path is
 * an error, because the game would serve only one of them.
 */
export function findPublicFile(root: string, assetPath: string, folders: readonly ServedFolder[] = servedFolders(root)): string | undefined {
  const matches = folders.flatMap(({ directory, prefix }) => {
    if (!assetPath.startsWith(prefix)) return [];
    const file = path.join(directory, assetPath.slice(prefix.length));
    return existsSync(file) ? [file] : [];
  });
  if (matches.length > 1) throw duplicatePublicFileError(root, assetPath, matches);
  return matches[0];
}

/** The one file serving `assetPath`; a clear error when it is missing or provided twice. */
export function resolvePublicFile(root: string, assetPath: string, folders: readonly ServedFolder[] = servedFolders(root)): string {
  const file = findPublicFile(root, assetPath, folders);
  if (!file) throw new Error(missingMessage(assetPath));
  return file;
}

/** The served file of `assetPath` in loaded public files (ContentSources.publicFiles), or undefined. */
export function servedFile(publicFiles: ReadonlyMap<string, string>, assetPath: string): string | undefined {
  return publicFiles.get(path.posix.normalize(assetPath));
}

/**
 * The served file of `assetPath` in loaded public files; the same error as
 * resolvePublicFile when it is missing, naming `journeyFolder`'s folders when
 * given (the folder of the journey whose data names the file).
 */
export function requireServedFile(publicFiles: ReadonlyMap<string, string>, assetPath: string, journeyFolder?: string): string {
  const file = servedFile(publicFiles, assetPath);
  if (!file) throw new Error(missingMessage(assetPath, journeyFolder));
  return file;
}
