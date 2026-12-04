import { createHash } from "node:crypto";
import { cpSync, existsSync, linkSync, lstatSync, mkdirSync, mkdtempSync, readFileSync, readdirSync, renameSync, rmSync, statSync, writeFileSync } from "node:fs";
import { isDeepStrictEqual } from "node:util";
import { tmpdir } from "node:os";
import path from "node:path";
import { buildContent } from "./content-pipeline";
import { z } from "zod";
import { askedLevels, learningCatalogSchema, questionSource, translationSchema } from "../src/content/learning-schema";
import { inspectJourneyReadiness, loadJourneyReadiness } from "./journey-readiness";
import { buildJourneyFragments, loadJourneyScaffold } from "./journey-scaffold";
import { authoringProfileOf, getJourneyAuthoringProfile, journeyAuthoringProfiles, unknownAuthoringJourney } from "./journey-authoring";
import { namedJa } from "./journey-cli";
import { jsonTextKeeping } from "./json-text";
import { CONTENT_DIRECTORY, JOURNEY_DATA_FILE, cityDataPath, completeFragment, emptyCatalog, journeyManifestPath, trimFragment, type MergedKind } from "./content-layout";
import { contentInputFolders, displayPath, journeyLayer, loadContentSources } from "./content-sources";
import { createParentDirectories, removeCreatedDirectories } from "./created-directories";
import { copyVoiceRecords } from "./voice-records";

/** The journey's own manifest.json carries its status and city order. */
const journeyCities = (original: ReleaseFiles, journeyId: string): string[] => {
  const file = journeyManifestPath(journeyId);
  const text = original[file];
  const manifest = typeof text === "string" ? JSON.parse(text) : undefined;
  if (!manifest || !authoringProfileOf(manifest, file)) throw new Error(unknownAuthoringJourney(journeyId));
  const ids: string[] = Array.isArray(manifest.cities) ? manifest.cities.map((city: { id: string }) => city.id) : [];
  if (manifest.id !== journeyId || !ids.length || new Set(ids).size !== ids.length || ids.some((id) => !/^[a-z][a-z0-9_]*$/.test(id)))
    throw new Error(`旅行編 ${journeyId} の manifest.json の id か、都市の並び（cities）が正しくありません。`);
  return ids;
};
const prefix = (cityIds: readonly string[], through = cityIds.at(-1)!): readonly string[] => {
  const end = cityIds.indexOf(through);
  if (end < 0) throw new Error(`--through の都市 ${through} は、この旅行編の cities にありません。`);
  return cityIds.slice(0, end + 1);
};
// `layer` is the root-relative directory of the content layer that owns the
// journey's cities (`content` or `journeys/<journeyId>/content`); a release
// writes only there and to the journey's manifest.
const releaseFiles = (journeyId: string, layer: string, cityIds: readonly string[], through?: string) => [journeyManifestPath(journeyId),
  ...prefix(cityIds, through).map((id) => `${layer}/${cityDataPath(id)}`)];
/** Catalogs that receive generated definitions, addressed by kind (not by position). */
const fragmentKinds = {
  journey: "progression/journey.json", battles: "battles/catalog.json", dates: "romance/date_catalog.json",
  tourism: "tourism/catalog.json", effects: "romance/effect_catalog.json", presentation: "romance/presentation.json",
  translations: "learning/translations.json",
} as const satisfies Record<string, MergedKind>;
type FragmentName = keyof typeof fragmentKinds;
/** The fragments are parts of the journey's data file (its catalogs, by kind). */
const fragmentFile = (layer: string) => `${layer}/${JOURNEY_DATA_FILE}`;
const fragmentFiles = (layer: string) => [fragmentFile(layer)];
// An unchanged file keeps its exact text, a changed one its own key order (json-text.ts).
const textKeeping = jsonTextKeeping;
/** Original file contents for a release; null marks a fragment the layer does not have yet. */
export type ReleaseFiles = Record<string, string | null>;
/** Merged catalogs of all layers (by kind), for collision checks against other layers. */
export type MergedCatalogValues = Partial<Record<MergedKind, any>>;

/** Changes only release markers; authored content remains the single source. */
export function journeyReleaseChanges(original: ReleaseFiles, journeyId: string, through?: string, layer: string = CONTENT_DIRECTORY): Record<string, string> {
  const result: Record<string, string> = {};
  const cityIds = journeyCities(original, journeyId);
  const files = releaseFiles(journeyId, layer, cityIds, through);
  const manifest = JSON.parse(original[files[0]]!);
  manifest.status = "available";
  result[files[0]] = textKeeping(original[files[0]], manifest);
  for (const id of prefix(cityIds, through)) {
    const dataFile = `${layer}/${cityDataPath(id)}`;
    const missing = `都市 ${id} のデータファイル（${cityDataPath(id)}）がないか、その city・travel がないか、中の都市IDが違います。`;
    if (typeof original[dataFile] !== "string") throw new Error(missing);
    const data = JSON.parse(original[dataFile]);
    const { city, travel } = data;
    if (city?.id !== id || travel?.cityId !== id || !Array.isArray(travel.events)) throw new Error(missing);
    city.productionStatus = "complete";
    travel.events = travel.events.map(({ contentStatus, ...event }: { contentStatus?: string; [key: string]: unknown }) => {
      if (contentStatus !== undefined && contentStatus !== "pending_content") throw new Error(`都市 ${id} の地図の出来事に、知らない公開状態（contentStatus）があります（"pending_content" にするか、書きません）。`);
      return event;
    });
    result[dataFile] = textKeeping(original[dataFile], data);
  }
  return result;
}

type Fragments = ReturnType<typeof buildJourneyFragments>;
/**
 * Merge generated technical definitions without deleting or overwriting
 * unrelated content. Definitions go to the fragments of `layer` (a missing
 * fragment, or a missing key of one, starts empty); an ID already defined in
 * any layer (`merged`) must be identical and is not added again.
 */
export function mergeJourneyReleaseFragments(original: ReleaseFiles, release: Record<string, string>, fragments: Fragments,
  quizzes: ReturnType<typeof loadJourneyReadiness>["quizzes"] = [], translations?: unknown,
  { layer = CONTENT_DIRECTORY, merged = {} }: { layer?: string; merged?: MergedCatalogValues } = {}): Record<string, string> {
  const result = { ...release };
  const read = (file: string): any => JSON.parse(result[file] ?? original[file] ?? "null");
  // The journey's data file, whose catalogs get the fragments (one the layer does not have yet starts empty).
  const journeyFile = fragmentFile(layer);
  const journeyData = read(journeyFile) ?? { schemaVersion: 1 };
  const catalogs: Record<string, unknown> = journeyData.catalogs ?? {};
  // Keys an existing fragment leaves out are added for editing and trimmed again when they stay empty.
  const added = new Map<FragmentName, ReadonlyMap<string, unknown>>();
  const fragment = (name: FragmentName): any => {
    const schemaVersion = merged[fragmentKinds[name]]?.schemaVersion;
    const data = catalogs[fragmentKinds[name]] as Record<string, unknown> | undefined;
    if (!data) return emptyCatalog(fragmentKinds[name], schemaVersion);
    added.set(name, completeFragment(fragmentKinds[name], data, schemaVersion));
    return data;
  };
  const write = (name: FragmentName, value: Record<string, unknown>) => {
    // A fragment (or a key of it) the journey does not have yet is created only when it gains entries.
    if (catalogs[fragmentKinds[name]] === undefined && isDeepStrictEqual(value, emptyCatalog(fragmentKinds[name], value.schemaVersion))) return;
    catalogs[fragmentKinds[name]] = trimFragment(value, added.get(name) ?? new Map());
    journeyData.catalogs = catalogs;
    result[journeyFile] = textKeeping(original[journeyFile], journeyData);
  };
  const others = (name: FragmentName, key: string): any[] => merged[fragmentKinds[name]]?.[key] ?? [];
  const merge = (existing: any[], incoming: readonly any[], label: string, all: readonly any[] = []) => {
    const ids = new Set<string>();
    for (const item of existing) {
      if (!item.id || ids.has(item.id)) throw new Error(`今のファイルで${label}の ID が重複しています: ${item.id}`);
      ids.add(item.id);
    }
    const incomingIds = new Set<string>();
    for (const item of incoming) {
      if (!item.id || incomingIds.has(item.id)) throw new Error(`作った断片で${label}の ID が重複しています: ${item.id}`);
      incomingIds.add(item.id);
      const previous = existing.find((entry) => entry.id === item.id) ?? all.find((entry) => entry.id === item.id);
      if (previous && !isDeepStrictEqual(previous, item)) throw new Error(`登録済みの${label}と内容が違います: ${item.id}（登録済みの内容は journey:release では書き換えません）`);
      if (!previous) { existing.push(item); ids.add(item.id); }
    }
  };
  const journey = fragment("journey");
  merge(journey.episodes, fragments.episodes, "本筋の回", others("journey", "episodes"));
  write("journey", journey);
  const battles = fragment("battles");
  merge(battles.battles, fragments.battles, "対決", others("battles", "battles"));
  write("battles", battles);
  const dates = fragment("dates");
  merge(dates.dates, fragments.dates, "デート", others("dates", "dates"));
  write("dates", dates);
  const tourism = fragment("tourism");
  merge(tourism.landmarks, fragments.landmarks, "観光地", others("tourism", "landmarks"));
  merge(tourism.clues, fragments.clues, "観察ポイント", others("tourism", "clues"));
  write("tourism", tourism);
  const effects = fragment("effects");
  merge(effects.effects, fragments.effects, "効果", others("effects", "effects"));
  write("effects", effects);
  const presentation = fragment("presentation");
  const mergedMemories: Record<string, unknown> = merged[fragmentKinds.presentation]?.memories ?? {};
  for (const [id, memory] of Object.entries(fragments.memories)) {
    const previous = Object.hasOwn(presentation.memories, id) ? presentation.memories[id] : mergedMemories[id];
    if (previous !== undefined && !isDeepStrictEqual(previous, memory))
      throw new Error(`登録済みの思い出と内容が違います: ${id}（登録済みの内容は journey:release では書き換えません）`);
    if (previous === undefined || Object.hasOwn(presentation.memories, id)) presentation.memories[id] = memory;
  }
  write("presentation", presentation);
  const learning = learningCatalogSchema.parse(fragment("translations"));
  const mergedQuestions: Record<string, z.infer<typeof translationSchema>> = merged[fragmentKinds.translations]?.questions ?? {};
  const supplied = translations === undefined ? {} : z.object({ schemaVersion: z.literal(1), questions: z.record(z.string(), translationSchema.omit({ source: true })) }).strict().parse(translations).questions;
  const quizIds = new Set(fragments.battles.map((battle) => battle.quizId));
  const usedQuestions = new Set<string>();
  for (const quizId of quizIds) {
    const quiz = quizzes.find((item) => item.id === quizId);
    if (!quiz) throw new Error(`クイズがありません: ${quizId}`);
    // One translation for each English level the question is asked at: its ID, and <ID>@<level> for its other levels.
    for (const asked of quiz.questions.flatMap((question) => askedLevels(quiz, question))) {
      const key = asked.textKey;
      usedQuestions.add(key);
      const translated = supplied[key];
      const own = Object.hasOwn(learning.questions, key);
      const existing = own ? learning.questions[key] : mergedQuestions[key];
      if (!translated && !existing) throw new Error(`クイズの和訳がありません: ${key}（--translations のファイルに書きます）`);
      if (translated) {
        const entry = translationSchema.parse({ source: questionSource(asked), ...translated });
        if (existing && !isDeepStrictEqual(existing, entry)) throw new Error(`登録済みの和訳と内容が違います: ${key}`);
        if (own || !existing) learning.questions[key] = entry;
      } else if (!isDeepStrictEqual(existing.source, questionSource(asked))) throw new Error(`登録済みの和訳の元の英文が、今のクイズと違います: ${key}（和訳を直して --translations で渡します）`);
    }
  }
  if (Object.keys(supplied).some((id) => !usedQuestions.has(id))) throw new Error("和訳のファイルに、知らない問題か、今回公開しない都市の問題があります。");
  write("translations", learning);
  const cityIds = new Set([...fragments.episodes.map((item) => item.cityId), ...fragments.landmarks.map((item) => item.cityId),
    ...fragments.finaleEvents.map((item) => item.cityId)]);
  for (const cityId of cityIds) {
    const dataFile = `${layer}/${cityDataPath(cityId)}`;
    if (!(dataFile in release)) throw new Error(`作った断片に、今回公開しない都市があります: ${cityId}`);
    const cityLandmarks = fragments.landmarks.filter((item) => item.cityId === cityId);
    const finales = fragments.finaleEvents.filter((item) => item.cityId === cityId).map(({ contentStatus: _pending, ...event }) => event);
    if (!cityLandmarks.length && !finales.length) continue;
    const data = read(dataFile);
    const { travel } = data;
    for (const landmark of cityLandmarks) {
      const place = travel.places.find((item: { id: string }) => item.id === landmark.id);
      if (!place) throw new Error(`作った断片の観光地 ${landmark.id} の地点が、都市の travel にありません。`);
      place.landmarkIds ??= [];
      if (!place.landmarkIds.includes(landmark.id)) place.landmarkIds.push(landmark.id);
    }
    merge(travel.events, finales, "フィナーレの地図の出来事");
    result[dataFile] = textKeeping(original[dataFile], data);
  }
  return result;
}

/** Fingerprint all validation inputs, including additions and binary changes. */
export function journeyInputFingerprint(root: string, ignore: ReadonlySet<string> = new Set()): string {
  const hash = createHash("sha256");
  const walk = (relative: string) => {
    if (ignore.has(relative)) return;
    const absolute = path.join(root, relative);
    const stat = lstatSync(absolute);
    if (stat.isSymbolicLink()) throw new Error(`シンボリックリンクは確かめられません: ${relative}`);
    if (stat.isDirectory()) {
      hash.update(`dir\0${relative}\0`);
      for (const child of readdirSync(absolute).sort()) walk(path.join(relative, child));
    } else if (stat.isFile()) {
      const content = readFileSync(absolute);
      hash.update(`file\0${relative}\0${content.length}\0`);
      hash.update(content);
    } else throw new Error(`確かめられない種類のファイルです: ${relative}`);
  };
  for (const folder of contentInputFolders(root)) walk(folder);
  for (const { observationFile } of journeyAuthoringProfiles(root).values()) {
    if (existsSync(path.join(root, observationFile))) walk(observationFile);
    else hash.update(`missing-observation-cards\0${observationFile}\0`);
  }
  return hash.digest("hex");
}

/**
 * Stage all files first, then rename; roll back earlier renames on failure.
 * Only the journey's manifest and the files of its owner `layer` may be
 * written; a fragment the layer does not have yet (original null) is created
 * without overwriting (link), together with its directories, and removed again
 * on rollback. A file whose text stays the same (e.g. an already published
 * city) is not rewritten, but it must still be unchanged on disk. Returns the
 * written files. `move` and `afterStaging` (called once the temporary files
 * are written, before they are checked again) let tests fail a rename or edit
 * a file at that moment.
 */
export function writeJourneyReleaseFiles(root: string, original: ReleaseFiles, next: Record<string, string>, journeyId: string, move = renameSync,
  expectedFingerprint?: string, layer: string = CONTENT_DIRECTORY, afterStaging?: () => void): string[] {
  const requested = Object.keys(next);
  const cityIds = journeyCities(original, journeyId);
  const fragments = new Set(fragmentFiles(layer));
  // The release markers of one city prefix, plus any of the layer's fragments.
  const validSet = cityIds.some((id) => {
    const release = releaseFiles(journeyId, layer, cityIds, id);
    return release.every((file) => requested.includes(file)) && requested.every((file) => release.includes(file) || fragments.has(file));
  });
  if (!validSet || requested.some((file) => !Object.hasOwn(original, file) || typeof next[file] !== "string" ||
    (typeof original[file] !== "string" && !(original[file] === null && fragments.has(file)))))
    throw new Error("書き込むファイルの組が正しくありません（旅行編の登録・都市のデータファイル・旅行編のデータファイルだけを書きます）。");
  const files = changedReleaseFiles(original, next);
  const current = (relative: string) => {
    const target = path.join(root, relative);
    return existsSync(target) ? readFileSync(target, "utf8") : null;
  };
  const token = `${process.pid}-${Date.now()}-${Math.random().toString(36).slice(2)}`;
  const staged: string[] = [];
  const changed: string[] = [];
  let created: string[] = [];
  let committed = false;
  try {
    // Every requested file, also one that is not rewritten: the release was validated against all of them.
    for (const relative of requested) if (current(relative) !== original[relative]) throw new Error(`検証の途中でファイルが変わりました: ${relative}。書き込んでいません。`);
    created = createParentDirectories(root, files);
    for (const relative of files) {
      const target = path.join(root, relative);
      const temporary = `${target}.journey-release-${token}`;
      writeFileSync(temporary, next[relative], { flag: "wx", mode: original[relative] === null ? 0o644 : statSync(target).mode });
      staged.push(temporary);
    }
    afterStaging?.();
    // Detect changes even if the files were edited while the temporary files were written.
    for (const relative of requested) if (current(relative) !== original[relative])
      throw new Error(`検証の途中でファイルが変わりました: ${relative}。書き込んでいません。`);
    const ignored = new Set([...staged.map((file) => path.relative(root, file)), ...created]);
    if (expectedFingerprint && journeyInputFingerprint(root, ignored) !== expectedFingerprint)
      throw new Error("公開するファイルの準備中に content/・journeys/・public/ のどれかが変わりました。書き込んでいません。");
    for (const relative of files) {
      const target = path.join(root, relative);
      const temporary = `${target}.journey-release-${token}`;
      if (original[relative] === null) {
        // link() is create-only: a fragment created meanwhile by someone else is never overwritten.
        linkSync(temporary, target);
        changed.push(relative);
        rmSync(temporary);
      } else {
        move(temporary, target);
        changed.push(relative);
      }
    }
    committed = true;
    return [...changed];
  } catch (error) {
    const failures: string[] = [];
    for (const relative of changed.reverse()) {
      const target = path.join(root, relative);
      try {
        const before = original[relative];
        if (before === null) {
          // Remove only our own new file, never another editor's later change.
          if (current(relative) !== next[relative]) failures.push(relative);
          else rmSync(target);
          continue;
        }
        const temporary = `${target}.journey-rollback-${token}`;
        writeFileSync(temporary, before, { flag: "wx", mode: statSync(target).mode });
        renameSync(temporary, target);
      } catch { failures.push(relative); }
    }
    if (failures.length) throw new Error(`公開に失敗し、元に戻せなかったファイルがあります: ${failures.join(", ")}。git で元に戻してください。`, { cause: error });
    throw error;
  } finally {
    for (const file of staged) if (existsSync(file)) rmSync(file, { force: true });
    if (!committed) removeCreatedDirectories(root, created);
  }
}

/** The files of `next` whose text differs from `original` (the ones a release writes). */
const changedReleaseFiles = (original: ReleaseFiles, next: Record<string, string>) =>
  Object.keys(next).filter((file) => next[file] !== original[file]);

export interface JourneyReleaseResult {
  /** The journey and the last city of the released city prefix, with their Japanese names. */
  journey: { id: string; nameJa: string };
  lastCity: { id: string; nameJa: string };
  /** Root-relative files the apply wrote, or that an apply would write after a check. */
  files: string[];
}

/** Preview in a temporary copy; only explicitly apply after full validation. */
export async function prepareJourneyRelease(root: string, journeyId: string, apply: boolean, through?: string, narrativeFile?: string, translationsFile?: string): Promise<JourneyReleaseResult> {
  getJourneyAuthoringProfile(root, journeyId);
  // The files are read only while a selected city is unpublished; a wrong path is reported also when all are published.
  for (const [file, label] of [[narrativeFile, "脚本の情報（--narrative）"], [translationsFile, "クイズの和訳（--translations）"]] as const)
    if (file !== undefined && !existsSync(file)) throw new Error(`${label}のファイルがありません: ${file}`);
  const before = loadJourneyReadiness(root, journeyId);
  const cityIds = before.trip.cities.map((city) => city.id);
  const report = inspectJourneyReadiness(before);
  // A journey made from the sample (journey:new) is never published with the sample's fictional content.
  const leftovers = report.issues.filter((issue) => issue.code === "sample_content_left");
  if (leftovers.length) throw new Error(`見本の内容が残っているため公開できません。実在の出典・画像・文章に置き換えてから実行し直してください（一覧: npm run journey:readiness -- --journey ${journeyId}）。\n${leftovers.map((issue) => `- ${issue.detail}`).join("\n")}`);
  const ids = prefix(cityIds, through);
  const last = before.trip.cities.find((city) => city.id === ids.at(-1))!;
  const candidate = report.cities.filter((city) => ids.includes(city.cityId));
  const hasBlocker = report.issues.some((issue) => issue.code !== "journey_unavailable") || candidate.length !== ids.length || candidate.some((city) =>
    city.issues.some((issue) => issue.code !== "city_incomplete") || city.events.some((event) => event.issues.some((issue) => issue.code !== "event_pending")));
  if (hasBlocker && !narrativeFile) throw new Error(`${namedJa(last)}までに、まだ揃っていない参照があります。脚本の情報（--narrative）を渡すか、journey:readiness で足りないものを確かめてください。`);
  const fingerprint = journeyInputFingerprint(root);
  const unpublished = new Set(before.cities.filter((entry) => ids.includes(entry.city.id) && entry.city.productionStatus !== "complete").map((entry) => entry.city.id));
  const includeFragments = !!narrativeFile && unpublished.size > 0;
  // Releases write to the layer that owns the journey's cities (the core layer while they live there).
  const sources = loadContentSources(root);
  const layer = displayPath(root, journeyLayer(sources, journeyId).directory);
  const files = includeFragments ? [...releaseFiles(journeyId, layer, cityIds, through), ...fragmentFiles(layer)] : releaseFiles(journeyId, layer, cityIds, through);
  const original: ReleaseFiles = Object.fromEntries(files.map((file) => {
    const target = path.join(root, file);
    return [file, existsSync(target) ? readFileSync(target, "utf8") : null];
  }));
  let next = journeyReleaseChanges(original, journeyId, through, layer);
  let narrativeOriginal: string | undefined;
  let translationsOriginal: string | undefined;
  if (narrativeFile && includeFragments) {
    narrativeOriginal = readFileSync(narrativeFile, "utf8");
    if (translationsFile) translationsOriginal = readFileSync(translationsFile, "utf8");
    const scaffold = loadJourneyScaffold(root, journeyId);
    const fragments = buildJourneyFragments(scaffold, JSON.parse(narrativeOriginal), [...unpublished]);
    const merged = Object.fromEntries(Object.entries(sources.catalogs).map(([kind, catalog]) => [kind, catalog.value]));
    next = mergeJourneyReleaseFragments(original, next, fragments, before.quizzes,
      translationsOriginal === undefined ? undefined : JSON.parse(translationsOriginal), { layer, merged });
  }
  const stage = mkdtempSync(path.join(tmpdir(), "dreamscape-journey-release-"));
  try {
    for (const folder of contentInputFolders(root)) cpSync(path.join(root, folder), path.join(stage, folder), { recursive: true });
    copyVoiceRecords(root, stage);
    for (const [relative, value] of Object.entries(next)) {
      mkdirSync(path.dirname(path.join(stage, relative)), { recursive: true });
      writeFileSync(path.join(stage, relative), value);
    }
    const stagedReport = inspectJourneyReadiness(loadJourneyReadiness(stage, journeyId));
    const stageCities = stagedReport.cities.filter((city) => ids.includes(city.cityId));
    if (stagedReport.issues.length || stageCities.length !== ids.length || stageCities.some((city) => city.issues.length || city.events.some((event) => event.issues.length)))
      throw new Error(`${namedJa(last)}までに、脚本・クイズ・内容の参照がまだ揃っていません（journey:readiness で確かめられます）。`);
    await buildContent(stage, false);
    if (journeyInputFingerprint(root) !== fingerprint) throw new Error("検証の途中で content/・journeys/・public/ のどれかが変わりました。公開していません。");
    if (narrativeFile && includeFragments && readFileSync(narrativeFile, "utf8") !== narrativeOriginal) throw new Error("検証の途中で脚本の情報（--narrative）のファイルが変わりました。公開していません。");
    if (translationsFile && includeFragments && readFileSync(translationsFile, "utf8") !== translationsOriginal) throw new Error("検証の途中でクイズの和訳（--translations）のファイルが変わりました。公開していません。");
    const written = apply ? writeJourneyReleaseFiles(root, original, next, journeyId, renameSync, fingerprint, layer) : changedReleaseFiles(original, next);
    return { journey: { id: journeyId, nameJa: before.trip.nameJa }, lastCity: { id: last.id, nameJa: last.nameJa }, files: written };
  } finally { rmSync(stage, { recursive: true, force: true }); }
}
