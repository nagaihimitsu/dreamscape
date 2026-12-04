import { copyFile, cp, mkdir, readFile, readdir, rm, symlink, writeFile } from "node:fs/promises";
import path from "node:path";
import { ownArtworkCatalogSchema, type OwnArtworkCatalog } from "./own-artwork-schema";
import { CONTENT_DIRECTORY, JOURNEY_DATA_FILE, journeyDirectory, type MergedKind } from "../../scripts/content-layout";
import { journeyFolderIds, loadContentSources, publicRoots, storyFile } from "../../scripts/content-sources";
import { OWN_ARTWORK_KIND } from "../../scripts/image-rights";
import { copyVoiceRecords } from "../../scripts/voice-records";
import { quizBlockLines, type BlockQuestion } from "../../scripts/quiz-blocks";

/**
 * Build an isolated fixture for tests of content.
 * Image-specific tests can register their own images in this fixture.
 *
 * The images of the journeys (`journeys/<journeyId>/content/public/`, most of
 * the repository's size) and of the characters (`public/assets/characters/`)
 * are not copied: their folders are real, but each file
 * is a symbolic link to the repository's file (a copy where links cannot be
 * made, see linkFiles). A test may add or remove files
 * there, but must never write over a linked file, since that would change the
 * repository; replace it with replaceFixtureFile. The unit test run checks
 * that no linked image changed (scripts/test-image-guard.ts).
 *
 * The sample journey (SAMPLE_JOURNEY_DIRECTORY) lives outside content/ and journeys/ and is
 * never copied: a test that needs it copies the folder itself, to the place
 * its check is about.
 */
export async function prepareContentFixture(fixture: string): Promise<void> {
  const root = path.resolve(".");
  const characterAssets = path.join(root, "public/assets/characters");
  const journeyImages = new Set(publicRoots(root).filter((directory) => directory !== path.join(root, "public")));
  // The shared content and each journey's content layer (journeys/<journeyId>/content/; not its drafts, tools or tests).
  const layers = [path.join(root, "content"), ...journeyFolderIds(root).map((journeyId) => journeyDirectory(root, journeyId))];
  for (const layer of layers)
    await cp(layer, path.join(fixture, path.relative(root, layer)), { recursive: true, filter: (source) => !journeyImages.has(source) });
  for (const directory of journeyImages) await linkFiles(directory, path.join(fixture, path.relative(root, directory)));
  await cp(path.join(root, "public"), path.join(fixture, "public"), {
    recursive: true,
    filter: (source) => source !== characterAssets,
  });
  // The characters' images (still pictures and the moving portraits' folders) are linked the same way.
  await linkFiles(characterAssets, path.join(fixture, path.relative(root, characterAssets)));
  // content:build reads what the delivered voices say (a voice recorded up to the player's name passes only with it).
  copyVoiceRecords(root, fixture);
}

/**
 * List `paths` (served paths such as assets/title/milano.webp) as artwork made
 * for Dreamscape in a fixture's layer, for a test that adds images: content:build
 * accepts a served image only when it is a credited tourism image or listed in
 * the own-artwork file of the layer that serves it. `layerDirectory` is the
 * layer's folder relative to the fixture (`content` for the root public/,
 * `journeys/<journeyId>/content` for that journey's public/); its file is
 * created when the layer has none.
 */
export async function registerOwnArtwork(fixture: string, layerDirectory: string, paths: readonly string[]): Promise<void> {
  // A journey layer's catalogs are in its data file (journey.data.json), made when the layer has none.
  const journeyLayer = layerDirectory !== CONTENT_DIRECTORY;
  const file = path.join(fixture, layerDirectory, journeyLayer ? JOURNEY_DATA_FILE : OWN_ARTWORK_KIND);
  let catalog: OwnArtworkCatalog = { schemaVersion: 1, artworks: [] };
  try {
    const part = await readCatalogPart(file, OWN_ARTWORK_KIND);
    if (Object.keys(part).length) catalog = ownArtworkCatalogSchema.parse(part);
  } catch (error) {
    if ((error as NodeJS.ErrnoException).code !== "ENOENT") throw error;
    await mkdir(path.dirname(file), { recursive: true });
    if (journeyLayer) await writeFile(file, JSON.stringify({ schemaVersion: 1, catalogs: {} }));
  }
  catalog.artworks.push({ noteJa: "テストで追加した絵", paths: [...paths] });
  await writeCatalogPart(file, OWN_ARTWORK_KIND, catalog);
}

/**
 * Recreate the folders of `source` at `target`, with a symbolic link to each
 * file. Where a link cannot be made (EPERM: Windows without the right to
 * create links; ENOTSUP: a file system without links) the file is copied
 * instead: slower, but a copy can never change the repository's file.
 */
export async function linkFiles(source: string, target: string, link: (from: string, to: string) => Promise<void> = symlink): Promise<void> {
  await mkdir(target, { recursive: true });
  for (const entry of await readdir(source, { withFileTypes: true })) {
    const from = path.join(source, entry.name);
    const to = path.join(target, entry.name);
    if (entry.isDirectory()) await linkFiles(from, to, link);
    else {
      try {
        await link(from, to);
      } catch (error) {
        const code = (error as NodeJS.ErrnoException).code;
        if (code !== "EPERM" && code !== "ENOTSUP") throw error;
        await copyFile(from, to);
      }
    }
  }
}

/**
 * Write `data` to `file` in a fixture as a new file, so a file that
 * prepareContentFixture linked to the repository is replaced, not written through.
 */
export async function replaceFixtureFile(file: string, data: string | Uint8Array): Promise<void> {
  await rm(file, { force: true });
  await writeFile(file, data);
}

/**
 * Change one catalog entry in a fixture made by prepareContentFixture, in
 * the layer file that defines it (found through the merged view's
 * provenance), so a test keeps addressing the same entry wherever its
 * content layer keeps it. `key` is the catalog's array or record key (e.g.
 * "battles", "backgrounds") and `id` the entry's ID or record key. Each call
 * starts again from the repository's copy of that file; `fragment` is that
 * whole file, for changes that involve neighbouring entries.
 *
 * An entry written as a registration block (docs/16 stage 4c-2) goes whole to a data file (the one with its other
 * fields, else its city's or the journey's), and its block leaves the fixture's story (blank lines in its place); the
 * entries of that file whose blocks an earlier call took out are written whole again, as the repository has them.
 */
export async function changeCatalogEntry<Entry = any>(
  fixture: string,
  kind: MergedKind,
  key: string,
  id: string,
  change: (entry: Entry, fragment: any) => void,
): Promise<void> {
  const root = path.resolve(".");
  const sources = loadContentSources(root);
  const merged = sources.catalogs[kind];
  if (!merged) throw new Error(`No ${kind} entry ${key}/${id}`);
  const value = merged.value as Record<string, unknown>;
  const idOf = (entry: Record<string, unknown>) => entry.id ?? entry.battleId;
  const placeOf = (list: string, entryId: string) => {
    const items = merged.provenance.items[list];
    const index = items ? (value[list] as Record<string, unknown>[]).findIndex((entry) => idOf(entry) === entryId) : -1;
    const provenance = items ? items[index] : merged.provenance.keys[list]?.[entryId];
    const story = sources.storyFiles.find((item) => item.registrations.some((entry) => entry.kind.catalog === kind && entry.kind.list === list && entry.id === entryId));
    if (!story) return { file: provenance };
    const layer = path.dirname(story.cityId ? path.dirname(path.dirname(story.file)) : story.file);
    const file = provenance && isDataFile(provenance) ? provenance : story.cityId ? cityDataFile(layer, story.cityId) : path.join(layer, JOURNEY_DATA_FILE);
    const whole = structuredClone(items ? (value[list] as Record<string, unknown>[])[index] : (value[list] as Record<string, Record<string, unknown>>)[entryId]);
    return { file, story, whole };
  };
  const target = placeOf(key, id);
  if (!target.file) throw new Error(`No ${kind} entry ${key}/${id}`);
  const inks = new Map<string, string[]>();
  const inkLines = async (story: string) => {
    const ink = path.join(fixture, path.relative(root, story));
    if (!inks.has(ink)) inks.set(ink, (await readFile(ink, "utf8")).split("\n"));
    return inks.get(ink)!;
  };
  const isBlockLine = (line: string | undefined) => /^\s*:::\s*[a-z_]+\s/u.test(line ?? "");
  const fragment = await readCatalogPart(target.file, kind);
  const put = (list: string, entryId: string, whole: Record<string, unknown>) => {
    if (Array.isArray(fragment[list] ?? [])) {
      const entries: Record<string, unknown>[] = (fragment[list] ??= []);
      const at = entries.findIndex((item) => idOf(item) === entryId);
      if (at >= 0) entries[at] = whole; else entries.push(whole);
    } else fragment[list][entryId] = whole;
  };
  for (const story of sources.storyFiles)
    for (const block of story.registrations) {
      if (block.kind.catalog !== kind) continue;
      const own = block.kind.list === key && block.id === id;
      const place = own ? target : placeOf(block.kind.list, block.id);
      if (place.file !== target.file || !place.whole) continue;
      const lines = await inkLines(story.file);
      // Found by its opening line: an earlier change of the fixture's file (placeKnot) may have moved it.
      const opening = lines.findIndex((line) => isBlockLine(line) && line.trim().split(/\s+/u).slice(1).join(" ") === `${block.kind.name} ${block.id}`);
      if (own && opening >= 0)
        for (let line = opening; line < lines.length; line += 1) {
          const closing = line > opening && /^\s*:::\s*$/u.test(lines[line]);
          lines[line] = "";
          if (closing) break;
        }
      // Taken out now or by an earlier call: the whole entry is the data file's.
      if (own || opening < 0) put(block.kind.list, block.id, place.whole);
    }
  for (const [ink, lines] of inks) await writeFile(ink, lines.join("\n"));
  const entry = Array.isArray(fragment[key]) ? fragment[key].find((item: Record<string, unknown>) => idOf(item) === id) : fragment[key][id];
  change(entry, fragment);
  await writeCatalogPart(path.join(fixture, path.relative(root, target.file)), kind, fragment);
}

/**
 * Write a journey's registration blocks into its data files in a fixture made by prepareContentFixture, as before docs/16
 * stage 4c-2, for a test that reads and changes the catalogs' entries there: each data file's part of a catalog gets the
 * whole entries of its own and of the blocks of its stories (its city's; journey.ink's for the journey's file), in the
 * catalog's order, and the blocks leave the stories (blank lines in their place; a file of blocks only goes). `layerDirectory` is the journey's
 * content folder relative to the fixture (`journeys/milano/content`).
 */
export async function blocksToDataFiles(fixture: string, layerDirectory: string): Promise<void> {
  const sources = loadContentSources(fixture);
  const layer = path.join(fixture, layerDirectory);
  const stories = sources.storyFiles.filter((story) => story.file.startsWith(`${layer}${path.sep}`) && story.registrations.length);
  const dataFileOf = (cityId: string | undefined) => cityId ? cityDataFile(layer, cityId) : path.join(layer, JOURNEY_DATA_FILE);
  const parts = new Map<string, Map<MergedKind, Record<string, unknown>>>();
  const partOf = async (file: string, kind: MergedKind) => {
    const kinds = parts.get(file) ?? new Map<MergedKind, Record<string, unknown>>();
    parts.set(file, kinds);
    if (!kinds.has(kind)) kinds.set(kind, await readCatalogPart(file, kind).catch(() => ({})));
    return kinds.get(kind)!;
  };
  for (const story of stories) {
    for (const block of story.registrations) {
      const kind = block.kind.catalog as MergedKind;
      const merged = sources.catalogs[kind]!;
      const value = merged.value as Record<string, unknown>;
      const idKey = block.kind.idKey ?? "id";
      // Where the merged entry comes from: a data file that has the entry's other fields, else the block's story.
      const file = block.kind.record ? merged.provenance.keys[block.kind.list]?.[block.id]
        : merged.provenance.items[block.kind.list]?.[(value[block.kind.list] as Record<string, unknown>[]).findIndex((item) => item[idKey] === block.id)];
      const target = file && isDataFile(file) ? file : dataFileOf(story.cityId);
      const part = await partOf(target, kind);
      part.schemaVersion ??= (value.schemaVersion as number | undefined) ?? 1;
      if (block.kind.record) {
        part[block.kind.list] = { ...(part[block.kind.list] as Record<string, unknown> | undefined), [block.id]: (value[block.kind.list] as Record<string, unknown>)[block.id] };
        continue;
      }
      const all = value[block.kind.list] as Record<string, unknown>[];
      const list = ((part[block.kind.list] as Record<string, unknown>[] | undefined) ?? []).filter((item) => item[idKey] !== block.id);
      // The whole entry, at its place in the catalog's order among the part's entries.
      const entry = all.find((item) => item[idKey] === block.id)!;
      const position = (item: Record<string, unknown>) => all.findIndex((other) => other[idKey] === item[idKey]);
      list.push(entry);
      part[block.kind.list] = list.sort((left, right) => position(left) - position(right));
    }
    const lines = (await readFile(story.file, "utf8")).split("\n");
    for (const block of story.registrations)
      for (let line = block.line - 1; line < lines.length; line += 1) {
        const closing = line > block.line - 1 && /^\s*:::\s*$/u.test(lines[line]);
        lines[line] = "";
        if (closing) break;
      }
    // A file of blocks only (cities/<city>/<city>.ink, journey.ink) goes: nothing is left in it.
    if (lines.every((line) => !line.trim() || /^\s*\/\//u.test(line))) await rm(story.file);
    else await writeFile(story.file, lines.join("\n"));
  }
  for (const [file, kinds] of parts) {
    try {
      await readFile(file);
    } catch {
      await mkdir(path.dirname(file), { recursive: true });
      await writeFile(file, JSON.stringify({ schemaVersion: 1 }));
    }
    for (const [kind, part] of kinds) await writeCatalogPart(file, kind, part);
  }
}

/** A data file (`journey.data.json`, `cities/<city>/<city>.data.json`) gives its parts of catalogs in `catalogs`, by kind. */
const isDataFile = (file: string): boolean => file.endsWith(".data.json");

/**
 * A layer file's part of catalog `kind`: a core catalog file's whole JSON, or a data file's `catalogs[kind]` (an empty
 * object when the data file has none).
 */
export async function readCatalogPart(file: string, kind: MergedKind): Promise<any> {
  const data = JSON.parse(await readFile(file, "utf8"));
  return isDataFile(file) ? structuredClone(data.catalogs?.[kind] ?? {}) : data;
}

/** Write a layer file's part of catalog `kind` (see readCatalogPart), keeping the rest of a data file. */
export async function writeCatalogPart(file: string, kind: MergedKind, fragment: unknown): Promise<void> {
  if (!isDataFile(file)) return writeFile(file, JSON.stringify(fragment));
  const data = JSON.parse(await readFile(file, "utf8"));
  data.catalogs = { ...data.catalogs, [kind]: fragment };
  await writeFile(file, JSON.stringify(data));
}

/** A city's data file (`cities/<city>/<city>.data.json`) in a journey layer folder (absolute, or relative to the fixture). */
export const cityDataFile = (layer: string, cityId: string): string => path.join(layer, "cities", cityId, `${cityId}.data.json`);

/** A section of a city's data file in a journey layer (`city`, `travel`, `travelSettings`, `transit`, `tours`, `quizzes`, …). */
export async function readCitySection(layer: string, cityId: string, section: string): Promise<any> {
  return structuredClone(JSON.parse(await readFile(cityDataFile(layer, cityId), "utf8"))[section]);
}

/**
 * Write a section of a city's data file in a journey layer, keeping its other sections; makes the file (and its folder)
 * when the city has none. `undefined` removes the section.
 */
export async function writeCitySection(layer: string, cityId: string, section: string, value: unknown): Promise<void> {
  const file = cityDataFile(layer, cityId);
  let data: Record<string, unknown> = { schemaVersion: 1 };
  try {
    data = JSON.parse(await readFile(file, "utf8"));
  } catch (error) {
    if ((error as NodeJS.ErrnoException).code !== "ENOENT") throw error;
    await mkdir(path.dirname(file), { recursive: true });
  }
  if (value === undefined) delete data[section];
  else data[section] = value;
  await writeFile(file, JSON.stringify(data));
}

/**
 * The file (relative to the repository root) that defines story `id`, found
 * the way the build finds it. A test that edits a story in a fixture made by
 * prepareContentFixture writes `path.join(fixture, storySourceFile(id))`, so
 * it keeps working wherever the story's content layer keeps it.
 */
export function storySourceFile(id: string): string {
  const root = path.resolve(".");
  const file = storyFile(loadContentSources(root), id);
  if (!file) throw new Error(`No story ${id}`);
  return path.relative(root, file);
}

/**
 * One knot of a place file's source (cities/<city>/…): its text from its line `=== <knot> ===` to the
 * blank line before the next knot, comment line or registration block (Milan's place files leave a blank line
 * between a knot, its helper knots and the next scene's comments or block), and the source without that text.
 * Throws when the source has no such knot.
 */
export function placeKnot(source: string, knot: string): { text: string; without: string } {
  const start = source.indexOf(`=== ${knot} ===\n`);
  if (start < 0 || (start > 0 && source[start - 1] !== "\n")) throw new Error(`No knot ${knot}`);
  const next = /\n\n(?=\/\/|===|:::\s*(?!quiz\b)[a-z_]+\s)/gu;
  next.lastIndex = start;
  const blank = next.exec(source)?.index ?? -1;
  const end = blank < 0 ? source.length : blank + 1;
  return { text: source.slice(start, end), without: source.slice(0, start) + source.slice(blank < 0 ? end : end + 1) };
}

/** A place file's knot (placeKnot's text) as the body of a one-scene file: its lines without the knot line and its `# scene:` tag. */
export const oneSceneBody = (knotText: string): string =>
  knotText.split("\n").slice(1).filter((line) => !/^\s*#\s*scene\s*:/u.test(line)).join("\n");

/**
 * A one-scene date in the form journey:scaffold writes and content:build still checks (`# effect:` after each choice):
 * Milan's cafe date as it was until 2026-11-13 (the game's is a knot of places/milano_roastery.ink). Relative to the repository.
 */
export const ONE_SCENE_DATE_FILE = "tests/fixtures/one-scene-date-cafe.ink";
/** The effects its second choice names (Milan's effect catalog had them until 2026-11-13; its first choice names the shared common_date_* ones). */
export const ONE_SCENE_DATE_EFFECTS = [
  { id: "sound_cafe_01_2_1", affectionDelta: 0, responseProfileId: "honest", memoryId: "sound_memory_cafe_01" },
  { id: "sound_cafe_01_2_2", affectionDelta: 0, responseProfileId: "attentive", memoryId: "sound_memory_cafe_01" },
  { id: "sound_cafe_01_2_3", affectionDelta: 0, responseProfileId: "bold", memoryId: "sound_memory_cafe_01" },
] as const;

/**
 * Put Milan's cafe date (milano_cafe_01) in the one-scene form into a fixture made by prepareContentFixture, for the
 * checks of that form: ONE_SCENE_DATE_FILE as stories/dates/milano_date_cafe.ink, its effects in Milan's effect
 * catalog, the date catalog's storyId pointing at it, and its knot taken out of the roastery's place file. Returns the
 * file (relative to the fixture). A later changeCatalogEntry of the date or the effect catalog starts again from the
 * repository's file, so a test changes those in the fixture's files instead.
 */
export async function oneSceneCafeDate(fixture: string): Promise<string> {
  const file = "journeys/milano/content/stories/dates/milano_date_cafe.ink";
  await mkdir(path.join(fixture, "journeys/milano/content/stories/dates"), { recursive: true });
  await writeFile(path.join(fixture, file), await readFile(path.resolve(ONE_SCENE_DATE_FILE), "utf8"));
  await addMilanEffects(fixture, ONE_SCENE_DATE_EFFECTS);
  await changeCatalogEntry(fixture, "romance/date_catalog.json", "dates", "milano_cafe_01", (date: { storyId: string }) => {
    date.storyId = "dates/milano_date_cafe";
  });
  const place = path.join(fixture, "journeys/milano/content/cities/milano/milano_roastery.ink");
  await writeFile(place, placeKnot(await readFile(place, "utf8"), "milano_cafe_01").without);
  return file;
}

/** Milan's data file in a fixture, whose `catalogs` may give Milan's effects (`romance/effect_catalog.json`; Milan has none since 2026-11-13). */
export const MILAN_EFFECTS_FILE = "journeys/milano/content/journey.data.json";
const EFFECTS_KIND = "romance/effect_catalog.json";

/** Change Milan's effects in a fixture (an empty catalog when Milan has none). */
export async function changeMilanEffects(fixture: string, change: (catalog: { schemaVersion: number; effects: any[] }) => void): Promise<void> {
  const file = path.join(fixture, MILAN_EFFECTS_FILE);
  const catalog = await readCatalogPart(file, EFFECTS_KIND);
  catalog.schemaVersion ??= 1;
  catalog.effects ??= [];
  change(catalog);
  await writeCatalogPart(file, EFFECTS_KIND, catalog);
}

/** Add effects to Milan's effect catalog in a fixture, making it when Milan has none. */
async function addMilanEffects(fixture: string, added: readonly object[]): Promise<void> {
  await changeMilanEffects(fixture, (catalog) => catalog.effects.push(...added.map((effect) => ({ ...effect }))));
}

/**
 * Milan's confession in the one-scene form with its outcome effects (`# effect:` in each reply, for the checks of that
 * form): as it was until 2026-11-13 (the game's is the knot milano_confession_01 of places/milano_darsena.ink).
 * Relative to the repository.
 */
export const ONE_SCENE_CONFESSION_FILE = "tests/fixtures/one-scene-confession.ink";
/** The outcome effects its replies name (Milan's effect catalog had them until 2026-11-13). */
export const ONE_SCENE_CONFESSION_EFFECTS = [
  { id: "milano_confession_accepted", affectionDelta: 0, memoryId: "milano_confession_promise", outcome: "accepted" },
  { id: "milano_confession_deferred", affectionDelta: 0, outcome: "deferred" },
  { id: "milano_confession_rejected", affectionDelta: 0, trustDelta: 0, sparkDelta: 0, outcome: "rejected" },
] as const;

/**
 * Put Milan's confession (milano_confession_01) in the one-scene form into a fixture made by prepareContentFixture:
 * ONE_SCENE_CONFESSION_FILE as stories/dates/milano_date_confession.ink, its outcome effects in Milan's effect catalog
 * (MILAN_EFFECTS_FILE), the date catalog's storyId pointing at it, and its knot taken out of the Darsena's place file.
 * Returns the file (relative to the fixture). Change the effects with changeMilanEffects (the repository has none).
 */
export async function oneSceneConfession(fixture: string): Promise<string> {
  const file = "journeys/milano/content/stories/dates/milano_date_confession.ink";
  await mkdir(path.join(fixture, "journeys/milano/content/stories/dates"), { recursive: true });
  await writeFile(path.join(fixture, file), await readFile(path.resolve(ONE_SCENE_CONFESSION_FILE), "utf8"));
  await addMilanEffects(fixture, ONE_SCENE_CONFESSION_EFFECTS);
  await changeCatalogEntry(fixture, "romance/date_catalog.json", "dates", "milano_confession_01", (date: { storyId: string }) => {
    date.storyId = "dates/milano_date_confession";
  });
  const place = path.join(fixture, "journeys/milano/content/cities/milano/milano_darsena.ink");
  await writeFile(place, placeKnot(await readFile(place, "utf8"), "milano_confession_01").without);
  return file;
}

/**
 * Where the quiz with this `id` is written (docs/16 stage 4b-2): the Ink file whose quiz blocks are its questions and the
 * data file that holds their sources (both relative to the repository root), and a copy of the quiz as content:build makes it.
 */
export function quizSource(id: string): { file: string; sourcesFile: string; quiz: any } {
  const root = path.resolve(".");
  const sources = loadContentSources(root);
  const quiz = sources.quizFiles.find((item) => (item.data as { id?: unknown }).id === id);
  if (!quiz) throw new Error(`No quiz ${id}`);
  const data = structuredClone(quiz.data) as { questions: { id: string }[] };
  const holder = sources.dataFiles.find((item) => Object.hasOwn((item.data.sources ?? {}) as object, data.questions[0].id));
  if (!holder) throw new Error(`No sources of ${data.questions[0].id}`);
  return { file: path.relative(root, quiz.file), sourcesFile: path.relative(root, holder.file), quiz: data };
}

/**
 * Change the quiz with this `id` in a fixture made by prepareContentFixture: its questions are written back as quiz blocks,
 * each where the block of the same place stood (more questions after the last block, fewer: the last blocks gone), and their
 * sources into the data file's `sources`. Each call starts again from the repository's copy of those files.
 */
export async function changeQuiz(fixture: string, id: string, change: (quiz: any) => void): Promise<void> {
  const { file, sourcesFile, quiz } = quizSource(id);
  const before: string[] = quiz.questions.map((question: { id: string }) => question.id);
  change(quiz);
  const lines = (await readFile(path.resolve(file), "utf8")).split("\n");
  const out: string[] = [];
  let index = 0;
  for (let line = 0; line < lines.length; line += 1) {
    const open = /^(\s*):::\s*quiz\s+(\S+)\s*$/u.exec(lines[line]);
    if (!open || !before.includes(open[2])) {
      out.push(lines[line]);
      continue;
    }
    while (!/^\s*:::\s*$/u.test(lines[line])) line += 1;
    index += 1;
    const written = index < before.length ? quiz.questions.slice(index - 1, index) : quiz.questions.slice(index - 1);
    out.push(...written.flatMap((question: BlockQuestion) => quizBlockLines(question, open[1])));
  }
  await writeFile(path.join(fixture, file), out.join("\n"));
  const data = JSON.parse(await readFile(path.resolve(sourcesFile), "utf8"));
  for (const question of before) delete data.sources[question];
  for (const question of quiz.questions) if (question.sources !== undefined) data.sources[question.id] = question.sources;
  await writeFile(path.join(fixture, sourcesFile), JSON.stringify(data));
}
