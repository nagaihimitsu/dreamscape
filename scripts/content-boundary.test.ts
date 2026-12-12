import { existsSync, readdirSync, readFileSync } from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";
import { describe, expect, it } from "vitest";
import { SAMPLE_JOURNEY_ID } from "./content-layout";

// The game reads content only through the validated, merged mirror in
// src/content/generated/. The authored content/ tree and the journeys' folders
// (journeys/<journeyId>/, whose content/ is the journey's content layer) are the
// pipeline's input: game code and browser tests must not import or read them directly.
const root = path.resolve(path.dirname(fileURLToPath(import.meta.url)), "..");
const contentRoot = path.join(root, "content");
const journeysRoot = path.join(root, "journeys");
/**
 * Unit tests and their fixture helper (src/content/test-fixtures.ts) may copy
 * and edit authored sources. The in-memory test cities (src/dev/test-cities.ts)
 * are imported by Debug mode at runtime and stay checked.
 */
const testCode = (file: string) => /\.test\.tsx?$/u.test(file) || file === path.join(root, "src/content/test-fixtures.ts");
const literalPatterns = [/"([^"\n]*)"/gu, /'([^'\n]*)'/gu, /`([^`]*)`/gu];

function codeFiles(directory: string): string[] {
  return readdirSync(directory, { withFileTypes: true }).flatMap((entry) => {
    const location = path.join(directory, entry.name);
    if (entry.isDirectory()) return location === path.join(root, "src/content/generated") ? [] : codeFiles(location);
    return /\.tsx?$/u.test(entry.name) ? [location] : [];
  });
}

/**
 * String literals in `text` (the source of `file`; not its comment lines) that point into the root content/ tree or the
 * journeys' folders. A path of the built site (`journeys/<journeyId>/pack-<hash>.json`: a journey's pack beside the
 * game, scripts/journey-parts-build.ts) is not a journey's folder: only its authored folders are (content/, authoring/,
 * scripts/, tests/).
 */
export function rootContentReferences(file: string, text: string): string[] {
  const within = (resolved: string, folder: string) => resolved === folder || resolved.startsWith(`${folder}${path.sep}`);
  const code = text.split("\n").filter((line) => !/^\s*(\/\/|\/\*|\*)/u.test(line)).join("\n");
  // Each quote style is scanned separately so a stray apostrophe cannot hide a literal.
  return literalPatterns.flatMap((pattern) => [...code.matchAll(pattern)].map((match) => match[1])).filter((literal) => {
    const target = literal.split("?")[0];
    const resolved = target.startsWith(".")
      ? path.resolve(path.dirname(file), target)
      : /^\/?(content(\/|$)|journeys\/[^/]+\/(content|authoring|scripts|tests)(\/|$))/u.test(target) ? path.join(root, target) : undefined;
    return resolved !== undefined && (within(resolved, contentRoot) || within(resolved, journeysRoot));
  });
}

describe("content boundary", () => {
  it("detects imports and file reads of the authored content/ tree", () => {
    const file = path.join(root, "src/content/index.ts");
    expect(rootContentReferences(file, [
      'import a from "../../content/encounters/catalog.json";',
      "const b = import.meta.glob('../../content/cities/*.json');",
      "const c = `../../content/travel/${id}.json`;",
      'readFileSync(path.join(root, "content", "x.json"));',
      'fetch("/content/romance/balance.json?raw");',
      'readFile("content/quizzes/a.json");',
      'readFile("journeys/trip/content/quizzes/b.json");',
      'import e from "../../journeys/trip/content/encounters/catalog.json";',
      // Allowed: the generated mirror and modules in src/content/.
      'import d from "./generated/content/encounters/catalog.json";',
      'import { journeys } from "../content/journeys";',
      'const label = "contents";',
      'const mirror = generated("journeys/catalog.json");',
      'const pack = `journeys/${journeyId}/${file}`;',
      'fetch("./journeys/trip/pack-0123456789abcdef.json");',
      "// The core layer `content/` and each journey's `journeys/<journeyId>/content/`.",
    ].join("\n"))).toEqual([
      "../../content/encounters/catalog.json",
      "content",
      "/content/romance/balance.json?raw",
      "content/quizzes/a.json",
      "journeys/trip/content/quizzes/b.json",
      "../../journeys/trip/content/encounters/catalog.json",
      "../../content/cities/*.json",
      "../../content/travel/${id}.json",
    ]);
    expect(rootContentReferences(path.join(root, "src/app/App.tsx"), 'import { getJourney } from "../content/journeys";')).toEqual([]);
  });

  it("keeps game code and browser tests on the generated mirror", () => {
    const files = [...codeFiles(path.join(root, "src")).filter((file) => !testCode(file)), ...codeFiles(path.join(root, "tests/e2e"))];
    expect(files.length).toBeGreaterThan(50);
    expect(files).toContain(path.join(root, "src/dev/test-cities.ts"));
    const violations = files.flatMap((file) =>
      rootContentReferences(file, readFileSync(file, "utf8")).map((literal) => `${path.relative(root, file)}: ${literal}`));
    expect(violations).toEqual([]);
  });
});

describe("the game's own files", () => {
  // 編パック計画の段階2e (docs/15_JOURNEY_PACKS.md): the game's own files (what a production build serves beside the
  // packs) hold no journey's data, so that adding, changing or removing a journey leaves them byte for byte, and a
  // publish uploads only that journey's files and the list of the journeys. The game modules (not the tests, and not the
  // `.all.ts` modules the development server and the unit tests use in place of the pack readers) import from
  // src/content/generated/ only what the core layer gives alone; each journey's data comes from its pack.
  const generated = path.join(root, "src/content/generated");
  const CORE_ONLY = [
    "shared-part.json", "credits.json", "title-backdrop.json", "english-core-text.json",
    "content/romance/balance.json", "content/romance/response_profiles.json",
  ].map((file) => path.join(generated, file));
  const specifiers = (text: string) => [...text.matchAll(/(?:\bfrom|\bimport)\s*\(?\s*["']([^"']+)["']|import\.meta\.glob\(\s*["'`]([^"'`]+)["'`]/gu)]
    .map((match) => match[1] ?? match[2]);
  /** The generated files `file` imports that a journey can change. */
  const journeyData = (file: string, text: string) => specifiers(text).filter((specifier) => specifier.startsWith(".")).map((specifier) =>
    path.resolve(path.dirname(file), specifier)).filter((target) => target.startsWith(`${generated}${path.sep}`) && !CORE_ONLY.includes(target))
    .map((target) => path.relative(root, target));

  it("detects a game module's import of data a journey gives", () => {
    const file = path.join(root, "src/dev/EffectsRoom.tsx");
    expect(journeyData(file, [
      'import a from "../content/generated/music.json";',
      'import b from "../content/generated/content/presentation/sounds.json";',
      'const c = import.meta.glob("../content/generated/journey-parts/*.json");',
      'import d from "../content/generated/shared-part.json";',
      'import { gameCatalog } from "../content/game-catalogs";',
    ].join("\n"))).toEqual([
      "src/content/generated/music.json", "src/content/generated/content/presentation/sounds.json", "src/content/generated/journey-parts/*.json",
    ]);
  });

  it("keep the game modules on the core layer's generated files", () => {
    const files = codeFiles(path.join(root, "src")).filter((file) => !testCode(file) && !file.endsWith(".all.ts"));
    expect(files).toContain(path.join(root, "src/dev/EffectsRoom.tsx"));
    expect(files.flatMap((file) => journeyData(file, readFileSync(file, "utf8")).map((target) => `${path.relative(root, file)}: ${target}`))).toEqual([]);
  });
});

describe("journey folders", () => {
  // journeys/<journeyId>/ holds all of one journey's files (2026-12-04): its content (content/), drafts and records
  // (authoring/), its own tools (scripts/) and the tests of its own content, route and tools (tests/). Shared code,
  // tools and tests choose per-journey behavior from manifest data, never by importing a journey's folder, and one
  // journey's folder never imports another journey's, so a journey's folder goes with the journey.
  const inside = (file: string, folder: string) => file === folder || file.startsWith(`${folder}${path.sep}`);
  /** The journey whose folder holds `file`, or undefined for shared code. */
  const journeyOf = (file: string) => inside(file, journeysRoot) && file !== journeysRoot ? path.relative(journeysRoot, file).split(path.sep)[0] : undefined;
  // Every module specifier: `… from "x"` (type-only imports too: deleting the
  // folder would break the type check), side-effect `import "x"` and `import("x")`.
  const specifiers = (text: string) => [...text.matchAll(/(?:\bfrom|\bimport)\s*\(?\s*["']([^"']+)["']/gu)].map((match) => match[1]);
  /** Relative imports of `file` that reach a journey folder other than its own. */
  const imports = (file: string, text: string) => specifiers(text).filter((specifier) => {
    if (!specifier.startsWith(".")) return false;
    const target = path.resolve(path.dirname(file), specifier);
    const journey = journeyOf(target);
    return journey !== undefined && journey !== journeyOf(file);
  });

  // The examples use made-up journeys (trip_a, trip_b): this file names no journey of the
  // repository, so removing any journey leaves it unchanged.
  it("detects imports of a journey's folder from shared code", () => {
    expect(imports(path.join(root, "scripts/journey-new.ts"), [
      'import { a } from "../journeys/trip_a/scripts/draft";',
      'const b = await import("../journeys/trip_a/scripts/followup");',
      'import { c } from "./journey-transit";',
      'import { d } from "../journeys/trip_a/tests/test-journey";',
      'import { e } from "../tests/fixtures/current-game";',
      'import "../journeys/trip_b/tests/setup";',
      'import type { F } from "../journeys/trip_b/tests/types";',
      'export { g } from "../journeys/trip_a/scripts/draft";',
    ].join("\n"))).toEqual([
      "../journeys/trip_a/scripts/draft",
      "../journeys/trip_a/scripts/followup",
      "../journeys/trip_a/tests/test-journey",
      "../journeys/trip_b/tests/setup",
      "../journeys/trip_b/tests/types",
      "../journeys/trip_a/scripts/draft",
    ]);
  });

  it("detects imports of another journey's folder from a journey folder", () => {
    const testOfA = path.join(root, "journeys/trip_a/tests/city.test.ts");
    expect(imports(testOfA, [
      // Its own folder, its own tools and shared code are fine.
      'import { a } from "./full-route-helpers";',
      'import { b } from "../scripts/tool";',
      'import { c } from "../../../src/domain/city";',
      // Another journey's tests and tools are not.
      'import { installTestTrip } from "../../trip_b/tests/test-journey";',
      'import "../../trip_b/tests/setup";',
      'import { d } from "../../../journeys/trip_b/scripts/draft";',
    ].join("\n"))).toEqual([
      "../../trip_b/tests/test-journey",
      "../../trip_b/tests/setup",
      "../../../journeys/trip_b/scripts/draft",
    ]);
    const toolOfB = path.join(root, "journeys/trip_b/scripts/draft.ts");
    expect(imports(toolOfB, [
      'import { a } from "../tests/test-journey";',
      'import { b } from "../../trip_a/tests/full-route-helpers";',
    ].join("\n"))).toEqual(["../../trip_a/tests/full-route-helpers"]);
  });

  it("keeps shared code, tools and tests independent of them, and each journey's folder of the others'", () => {
    // This file's own examples above are not imports.
    const files = ["src", "scripts", "tests", "journeys"].flatMap((folder) => codeFiles(path.join(root, folder)))
      .filter((file) => file !== fileURLToPath(import.meta.url));
    expect(files).toContain(path.join(root, "scripts/journey-new.ts"));
    expect(files).toContain(path.join(root, "tests/e2e/helpers.ts"));
    // Journey folders are scanned too (no journey named here: removing one must not fail this test).
    expect(files.some((file) => journeyOf(file) !== undefined)).toBe(true);
    const violations = files.flatMap((file) => imports(file, readFileSync(file, "utf8")).map((specifier) => `${path.relative(root, file)}: ${specifier}`));
    expect(violations).toEqual([]);
  });

  it("keeps a journey's tools and tests only beside its content", () => {
    // A journey's folder with tools or tests but no registered content (content/manifest.json) was left behind when
    // its journey was removed. A folder with drafts only (authoring/) is a journey being prepared, and is fine.
    const folders = readdirSync(journeysRoot, { withFileTypes: true }).filter((entry) => entry.isDirectory() && !entry.name.startsWith("."))
      .map((entry) => entry.name);
    const registered = folders.filter((id) => existsSync(path.join(journeysRoot, id, "content", "manifest.json")));
    expect(registered.length).toBeGreaterThan(0);
    expect(folders.filter((id) => !registered.includes(id) && ["scripts", "tests"].some((kind) => existsSync(path.join(journeysRoot, id, kind))))).toEqual([]);
    // The sample journey's tests sit in tests/<sample journey>/ (it lives in authoring/templates/, not in journeys/).
    expect(folders).not.toContain(SAMPLE_JOURNEY_ID);
  });
});
