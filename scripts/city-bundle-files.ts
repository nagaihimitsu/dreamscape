import { closeSync, existsSync, linkSync, openSync, readFileSync, renameSync, rmSync, statSync, writeFileSync } from "node:fs";
import path from "node:path";
import { journeyInputFingerprint } from "./promote-journey";
import { cityLayer, displayPath, loadContentSources, type ContentLayer, type ContentSources } from "./content-sources";
import type { MergedKind } from "./content-layout";
import { createParentDirectories, removeCreatedDirectories } from "./created-directories";

/** The catalogs a city bundle edits, written to the layer that owns the city. */
export const bundleCatalogKinds = ["romance/presentation.json", "tourism/catalog.json", "romance/date_destinations.json"] as const satisfies readonly MergedKind[];
/** Root-relative posix directory of a content layer: `content` or `journeys/<journeyId>/content`. */
export const layerPath = (root: string, layer: ContentLayer) => displayPath(root, layer.directory);
/** A city's own files (city, travel, travel settings) in the layer at `layer` (see layerPath). */
export const cityFiles = (layer: string, id: string) => [`${layer}/cities/${id}.json`, `${layer}/travel/${id}.json`, `${layer}/travel/${id}-settings.json`];
export const read = (root: string, file: string): any => JSON.parse(readFileSync(path.join(root, file), "utf8"));

/** Fingerprint the actual validation inputs (content and public files; per-city transit ledgers are content files). */
export function inputFingerprint(root: string, ignored: ReadonlySet<string> = new Set()): string {
  return journeyInputFingerprint(root, ignored);
}
/** Whether a city's files exist (the loader rejects a city without its travel files, and travel files without their city). */
export function existing(sources: ContentSources, id: string): boolean {
  return sources.cities.some((item) => item.id === id);
}

// Files a bundle may write: one city's own files (city, routes, settings, transit ledger) and the bundle catalogs, all in one content layer.
const layerFile = /^(content|journeys\/[a-z][a-z0-9_]*\/content)\/(?:cities\/([a-z][a-z0-9_]*)\.json|travel\/([a-z][a-z0-9_]*)(?:-settings|-transit)?\.json|romance\/(?:presentation|date_destinations)\.json|tourism\/catalog\.json)$/;

/** True when every content file of a write set belongs to one existing layer, the owner layer of each city of it (see cityLayer). */
function inOneOwnerLayer(sources: ContentSources, files: readonly string[]): boolean {
  const matches = files.map((file) => layerFile.exec(file)).filter((match) => match !== null);
  const layers = new Set(matches.map((match) => match[1]));
  if (layers.size > 1) return false;
  const [layer] = layers;
  if (layer === undefined) return true;
  if (!sources.layers.some((entry) => layerPath(sources.root, entry) === layer)) return false;
  // A new city belongs to the layer of its journey (manifest), not to any registered folder.
  return matches.every((match) => {
    const cityId = match[2] ?? match[3];
    return cityId === undefined || layerPath(sources.root, cityLayer(sources, cityId)) === layer;
  });
}

/** Transaction: stage all results, verify the snapshot again, and roll back on rename failure. */
export function writeCityBundleFiles(root: string, original: Record<string, string | null>, next: Record<string, string>, fingerprint: string,
  move: typeof renameSync = renameSync, createLink: typeof linkSync = linkSync) {
  const files = Object.keys(next);
  if (files.some((file) => !layerFile.test(file) || !Object.hasOwn(original, file) || typeof next[file] !== "string")
    || !inOneOwnerLayer(loadContentSources(root), files))
    throw new Error("書き込むファイルの組が正しくありません（都市の旅行編フォルダの、読み込んだファイルだけを書きます）。");
  const token = `${process.pid}-${Date.now()}-${Math.random().toString(36).slice(2)}`;
  const staged: string[] = [], changed: string[] = [];
  const ignored = new Set<string>();
  let created: string[] = [];
  let committed = false;
  // Only one city-bundle apply may write at a time. Other editing tools must
  // still be protected by the content fingerprint and by file comparisons.
  const lockPath = path.join(root, ".city-bundle.lock");
  let lock: number;
  try { lock = openSync(lockPath, "wx", 0o600); }
  catch (error) { throw new Error("ほかの city:bundle apply が動いています（または、止まった apply のロックファイル .city-bundle.lock が残っています。authoring/CITY_BUNDLES.md）。", { cause: error }); }
  try {
    if (inputFingerprint(root) !== fingerprint) throw new Error("検証の途中で content/・journeys/・public/ のどれかが変わりました。反映していません。");
    // The owner layer may not have this kind of file yet (e.g. a journey's first tourism catalog).
    created = createParentDirectories(root, files);
    for (const directory of created) ignored.add(directory);
    for (const file of files) {
      const target = path.join(root, file), before = original[file];
      if ((existsSync(target) ? readFileSync(target, "utf8") : null) !== before) throw new Error(`検証の途中でファイルが変わりました: ${file}。反映していません。`);
      const tmp = `${target}.city-bundle-${token}`;
      writeFileSync(tmp, next[file], { flag: "wx", mode: before === null ? 0o644 : statSync(target).mode });
      staged.push(tmp); ignored.add(path.relative(root, tmp));
    }
    for (const file of files) {
      const target = path.join(root, file);
      if ((existsSync(target) ? readFileSync(target, "utf8") : null) !== original[file]) throw new Error(`検証の途中でファイルが変わりました: ${file}。反映していません。`);
    }
    if (inputFingerprint(root, ignored) !== fingerprint) throw new Error("検証の途中で content/・journeys/・public/ のどれかが変わりました。反映していません。");
    for (const file of files) {
      const target = path.join(root, file), tmp = `${target}.city-bundle-${token}`;
      if (original[file] === null) {
        // link() is create-only: a competing creator cannot be overwritten.
        createLink(tmp, target);
        changed.push(file);
        rmSync(tmp);
      } else {
        move(tmp, target);
        changed.push(file);
      }
    }
    committed = true;
  } catch (error) {
    const failures: string[] = [];
    for (const file of changed.reverse()) {
      const target = path.join(root, file), before = original[file];
      try {
        // An unrelated editor may have changed our output after the rename.
        // Never overwrite or remove their later changes during rollback.
        if (!existsSync(target) || readFileSync(target, "utf8") !== next[file]) {
          failures.push(file);
          continue;
        }
        if (before === null) rmSync(target);
        else {
          const tmp = `${target}.city-rollback-${token}`;
          writeFileSync(tmp, before, { flag: "wx", mode: statSync(target).mode });
          renameSync(tmp, target);
        }
      } catch { failures.push(file); }
    }
    if (failures.length) throw new Error(`反映に失敗し、元に戻せなかったファイルがあります（rollback failed）: ${failures.join(", ")}。git で元に戻してください。`, { cause: error });
    throw error;
  } finally {
    for (const tmp of staged) if (existsSync(tmp)) rmSync(tmp, { force: true });
    if (!committed) removeCreatedDirectories(root, created);
    closeSync(lock);
    rmSync(lockPath, { force: true });
  }
}

