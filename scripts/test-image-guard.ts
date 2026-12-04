import { readdirSync, statSync } from "node:fs";
import path from "node:path";
import { servedFolders } from "./content-sources";

// prepareContentFixture (src/content/test-fixtures.ts) links each journey's
// served files (its public/ and photos folders) and the characters' images (public/assets/characters) into its
// fixtures instead of copying them, so a test that writes over
// such a link changes the repository's file. The unit test run (vitest
// globalSetup) records every journey image before the tests and fails the run
// when one of them changed.

/** Size and modification time of every file in the journeys' served folders (public/, photos) and the characters' folder, by path. */
export function journeyImageStates(root: string): Map<string, string> {
  const states = new Map<string, string>();
  const visit = (directory: string) => {
    for (const entry of readdirSync(directory, { withFileTypes: true })) {
      const file = path.join(directory, entry.name);
      if (entry.isDirectory()) visit(file);
      else {
        const stat = statSync(file);
        states.set(file, `${stat.size}:${stat.mtimeMs}`);
      }
    }
  };
  for (const { directory } of servedFolders(root)) if (directory !== path.join(root, "public")) visit(directory);
  visit(path.join(root, "public/assets/characters"));
  return states;
}

/** The files whose state differs between `before` and `after`, added and removed ones included. */
export function changedFiles(before: ReadonlyMap<string, string>, after: ReadonlyMap<string, string>): string[] {
  return [...new Set([...before.keys(), ...after.keys()])].filter((file) => before.get(file) !== after.get(file)).sort();
}

/**
 * The guard's report: the changed files, the git command that restores the
 * committed ones, and a warning that an image not yet committed cannot be
 * restored from git.
 */
export function changedImagesMessage(root: string, before: ReadonlyMap<string, string>, changed: readonly string[]): string {
  const relative = (file: string) => path.relative(root, file);
  const existing = changed.filter((file) => before.has(file));
  const added = changed.filter((file) => !before.has(file));
  return [
    "Journey images changed during the unit tests (a test may have written through a fixture link; " +
      "use replaceFixtureFile from src/content/test-fixtures.ts):",
    ...existing.map((file) => `  ${relative(file)}`),
    ...added.map((file) => `  ${relative(file)} (added by the tests: delete it)`),
    ...(existing.length ? [`Restore the last committed version with: git checkout -- ${existing.map(relative).join(" ")}`] : []),
    "An image that was new or edited since the last commit cannot be restored from git; check it before you commit.",
  ].join("\n");
}

export default function setup() {
  const root = path.resolve(".");
  const before = journeyImageStates(root);
  return () => {
    const changed = changedFiles(before, journeyImageStates(root));
    if (changed.length) throw new Error(changedImagesMessage(root, before, changed));
  };
}
