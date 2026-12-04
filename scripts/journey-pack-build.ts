import { spawnSync } from "node:child_process";
import { existsSync, readFileSync } from "node:fs";
import path from "node:path";
import { unprefixedIds } from "./content-report.ts";
import { loadContentSources } from "./content-sources.ts";
import { JOURNEYS_ENV, packProblems } from "./journey-pack.ts";
import { sha256Hex } from "./offline-list-build.ts";
import { readSiteLists, type OfflineFile } from "../src/offline/list.ts";

// Making one journey's pack (npm run journey:pack and npm run site:publish -- --journey; the rules: scripts/journey-pack.ts):
// the checks before the build, the production build (npm run build: the content checks, the type check, the build and
// the dist check), then that journey's budget test and exploration walk.

/** The tests a pack passes, of its journey alone (JOURNEYS_ENV): the cheapest way plays the main story to the end, and the random walk never gets stuck. */
const PACK_TESTS = ["scripts/journey-budget.test.ts", "tests/explore/journey-walk.test.ts"];

/** Runs a fixed command (the shell runs npm on every system: npm.cmd on Windows) with `env` added; throws `failed` when it fails. */
function run(command: string, env: Readonly<Record<string, string>>, failed: string): void {
  const result = spawnSync(command, { shell: true, stdio: "inherit", env: { ...process.env, ...env } });
  if (result.status !== 0) throw new Error(failed);
}

/** A journey's files in a build: its list (its served path) and every file the list names. */
export type PackFiles = { journeyId: string; list: string; files: OfflineFile[] };

/** The files of `journeyId` in the production build of `distDirectory` (undefined when the build has no list of it). */
export async function packFilesOf(distDirectory: string, journeyId: string): Promise<PackFiles | undefined> {
  const read = await readSiteLists({
    read: async (file) => (existsSync(path.join(distDirectory, file)) ? new Uint8Array(readFileSync(path.join(distDirectory, file))) : undefined),
    digest: sha256Hex,
  }, { all: true });
  const part = read.kind === "lists" ? read.lists.parts?.journeys[journeyId] : undefined;
  return part && { journeyId, list: part.path, files: [...part.list.files, ...part.list.shared] };
}

/**
 * Makes `journeyId`'s pack in dist/ (a whole production build: the game's own files too, which a publish of the journey
 * alone compares with the server's) and checks it; `release` is the build's DREAMSCAPE_RELEASE. Throws a message for the
 * person when the journey cannot be a pack (packProblems), the build stops or a test fails.
 */
export async function packJourney(root: string, journeyId: string, release?: number): Promise<PackFiles> {
  const sources = loadContentSources(root);
  const manifest = sources.manifests.find((item) => item.id === journeyId);
  const problems = packProblems({
    journeyId, manifest: manifest?.data, unprefixed: manifest ? unprefixedIds(sources, journeyId).map((warning) => warning.message) : [],
  });
  if (problems.length) throw new Error(`旅行編「${journeyId}」のパックは作れません:\n${problems.map((line) => `  - ${line}`).join("\n")}`);
  console.log(`\nビルドします（npm run build${release === undefined ? "" : `、公開の番号 ${release}`}）…`);
  run("npm run build", release === undefined ? {} : { DREAMSCAPE_RELEASE: String(release) }, "ビルドが止まりました。上のメッセージを見て直してください。");
  console.log(`\n${journeyId} の予算のテストと探索テストをします…`);
  run(`npx vitest run ${PACK_TESTS.join(" ")} --reporter=dot --silent=passed-only`, { [JOURNEYS_ENV]: journeyId },
    `${journeyId} の予算のテストか探索テストが通りません（いちばん安く回っても本筋を最後まで遊べるか、進めなくなる所がないか）。上のメッセージを見て直してください。`);
  const files = await packFilesOf(path.join(root, "dist"), journeyId);
  if (!files) throw new Error(`dist/ に ${journeyId} の一覧がありません（ビルドを確かめてください）。`);
  return files;
}
