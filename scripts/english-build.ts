import { mkdirSync, readdirSync, rmSync, writeFileSync } from "node:fs";
import path from "node:path";
import type { GeneratedScenes } from "../src/content/scene-schemas";
import { fnvHash } from "../src/content/fingerprint";
import type { ContentWarning } from "./content-report";
import { displayPath, type ContentSources } from "./content-sources";
import { classifyContentFile, toPosix } from "./content-layout";
import { GENERATED_DIRECTORY } from "./content-outputs";
import { JOURNEY_PART_MARKER } from "./dist-guard";
import {
  countEnglish, englishFileSchema, englishInkSource, englishTable, ENGLISH_DIRECTORY, inkUnits, jsonUnits, logicShape, textKey,
  translatedSections, type EnglishCount, type EnglishFile,
} from "./english";
import { compileInk } from "./ink-validation";
import { MODULES_FILE, MODULES_INK } from "./modules-ink";
import { placeFingerprint } from "./scene-table";
import { quizBlockTexts } from "./quiz-blocks";

// content:build's step of the English version (scripts/english.ts): for every journey whose manifest sets `english`, its
// stories compiled with their English, the scenes' fingerprints of those stories, and one table of English (by the
// Japanese text's hash) for the data files of those journeys and the core layer, the stories' text tags and the posts.

/**
 * A journey's English part (src/content/generated/english/<journeyId>.json), loaded with its content in English play.
 * Its `marker` is its journey part's (scripts/dist-guard.ts JOURNEY_PART_MARKER): a production build serves it as a file
 * of the journey's pack, never in a script.
 */
export type EnglishPart = { marker: string; journeyId: string; stories: Record<string, string>; sceneFingerprints: Record<string, string> };
export type EnglishBuild = {
  parts: EnglishPart[];
  /** The English of the data and text tags: the Japanese text's hash → its English. */
  text: Record<string, string>;
  /** The part of `text` the core layer's English files give (the English the game's own files read: ENGLISH_CORE_TEXT_FILE). */
  coreText: Record<string, string>;
  report: { journeyId: string; status: string; stories: { total: number; translated: number }; data: { total: number; translated: number };
    files: EnglishCount[] }[];
  warnings: ContentWarning[];
};
export const ENGLISH_PARTS_DIRECTORY = `${GENERATED_DIRECTORY}/english`;
/** The whole table of English (the development server, the unit tests and the tools; a production build: its packs' share). */
export const ENGLISH_TEXT_FILE = `${GENERATED_DIRECTORY}/english-text.json`;
/**
 * The English of the core layer's texts alone, which a production build reads as the page opens (src/content/english-text.ts):
 * the game's own files hold only the core layer's content; each journey's files bring the English of their own texts
 * (scripts/journey-parts-build.ts).
 */
export const ENGLISH_CORE_TEXT_FILE = `${GENERATED_DIRECTORY}/english-core-text.json`;

/** The scene key of the English fingerprints: the story file and the knot (none for a scene of a whole file). */
export const sceneFingerprintKey = (storyId: string, knot?: string) => (knot ? `${storyId}#${knot}` : storyId);

/** The layers translated: each journey whose manifest sets `english`, and the core layer while there is one. */
export function englishLayersOf(sources: ContentSources): ContentSources["layers"] {
  const translated = new Set(sources.manifests.filter((manifest) => manifest.data.english === "available" || manifest.data.english === "preparing")
    .map((manifest) => manifest.id));
  return sources.layers.filter((layer) => (layer.type === "core" ? translated.size > 0 : translated.has(layer.id)));
}

/** A source file of a layer with texts to translate: its English file's path in en/ (`source`) and its texts. */
export type EnglishUnitFile = { source: string; file: string; lines: string[]; tags: string[] } &
  ({ kind: "story"; storyId: string } | { kind: "posts" | "data" });

/** The files of a layer the English version translates (english.ts): its data files, its posts and its stories. */
export function englishUnitFiles(sources: ContentSources, layer: ContentSources["layers"][number]): EnglishUnitFile[] {
  const found: EnglishUnitFile[] = [];
  const prefix = toPosix(path.relative(sources.root, layer.directory));
  // The data files: every JSON file of the layer outside en/ and public/.
  for (const [treePath, bytes] of sources.tree.files) {
    if (!bytes || !treePath.endsWith(".json") || !treePath.startsWith(`${prefix}/`)) continue;
    const relative = treePath.slice(prefix.length + 1);
    if (relative.startsWith(`${ENGLISH_DIRECTORY}/`) || relative.startsWith("public/") ||
      relative.split("/").some((segment) => segment.startsWith("."))) continue;
    const data = JSON.parse(bytes.toString("utf8")) as Record<string, unknown>;
    const lines = jsonUnits(classifyContentFile(relative, layer.type).type === "data" ? translatedSections(data) : data);
    if (lines.length) found.push({ kind: "data", source: relative, file: treePath, lines, tags: [] });
  }
  // The SNS's posts: read by content:build into the SNS data, so their English joins the table.
  for (const posts of (sources.postFiles ?? []).filter((item) => item.layer === layer.id))
    found.push({ kind: "posts", source: `stories/posts/${posts.cityId}.json`, file: displayPath(sources.root, posts.file), ...inkUnits(posts.source) });
  // A story: its lines, and its tags', quiz blocks' and registration blocks' texts (read into data: scripts/quiz-blocks.ts,
  // scripts/registration-blocks.ts).
  for (const story of sources.storyFiles.filter((item) => item.layer === layer.id)) {
    const units = inkUnits(story.source);
    const quizTexts = story.quizBlocks.flatMap((block) => quizBlockTexts(block.question));
    const blockTexts = story.registrations.flatMap((item) => jsonUnits(item.entry));
    found.push({ kind: "story", storyId: story.id, source: `stories/${story.id}.json`, file: displayPath(sources.root, story.file),
      lines: units.lines, tags: [...units.tags, ...quizTexts, ...blockTexts] });
  }
  return found.sort((left, right) => left.source.localeCompare(right.source));
}

export function buildEnglish(sources: ContentSources, content: {
  stories: Readonly<Record<string, string>>; storySources: Readonly<Record<string, string>>; storyModules: ReadonlySet<string>;
  scenes: GeneratedScenes;
}): EnglishBuild {
  const statusOf = new Map(sources.manifests.flatMap((manifest) => {
    const status = manifest.data.english;
    return status === "available" || status === "preparing" ? [[manifest.id, status] as const] : [];
  }));
  const warnings: ContentWarning[] = [];
  const englishFiles = new Map<string, { file: string; data: EnglishFile }>();
  for (const item of sources.englishFiles ?? []) {
    const parsed = englishFileSchema.safeParse(item.data);
    if (!parsed.success)
      throw new Error(`英語の訳のファイルの形が正しくありません：${displayPath(sources.root, item.file)}（Invalid English file: ` +
        `${parsed.error.issues.map((issue) => `${issue.path.join(".")} ${issue.message}`).join("; ")}）。`);
    englishFiles.set(`${item.layer}:${item.source}`, { file: item.file, data: parsed.data });
  }
  const used = new Set<string>();
  const englishOf = (layer: string, source: string) => {
    const key = `${layer}:${source}`;
    used.add(key);
    return englishFiles.get(key)?.data;
  };
  const text = new Map<string, { ja: string; en: string; layer: string }>();
  const addText = (layer: string, table: ReadonlyMap<string, string>, units: readonly string[]) => {
    for (const ja of units) {
      const en = table.get(ja);
      if (en === undefined) continue;
      const key = textKey(ja);
      const known = text.get(key);
      if (!known) text.set(key, { ja, en, layer });
      else if (known.ja !== ja) throw new Error(`英語の表で2つの文の鍵が重なりました：「${known.ja}」と「${ja}」（English text key collision ${key}）。` +
        "片方の日本語を少し変えてください。");
      else if (known.en !== en) warnings.push({ kind: "english", message: `同じ日本語に違う英語があります：「${ja}」は「${known.en}」と「${en}」。` +
        "画面は前のもの（共通データ、続いて旅行編の順）を出します。" });
    }
  };
  const englishLayers = englishLayersOf(sources);
  const parts: EnglishPart[] = [];
  const report: EnglishBuild["report"] = [];
  const counts = new Map<string, { stories: EnglishCount[]; data: EnglishCount[] }>();
  const countsOf = (layer: string) => {
    let entry = counts.get(layer);
    if (!entry) counts.set(layer, entry = { stories: [], data: [] });
    return entry;
  };
  for (const layer of englishLayers) {
    const part: EnglishPart = { marker: `${JOURNEY_PART_MARKER}${layer.id}`, journeyId: layer.id, stories: {}, sceneFingerprints: {} };
    for (const unit of englishUnitFiles(sources, layer)) {
      const english = englishOf(layer.id, unit.source);
      const table = englishTable(english);
      const entry = countsOf(layer.id);
      (unit.kind === "data" ? entry.data : entry.stories).push(countEnglish(unit.file, [...unit.lines, ...unit.tags], english));
      // The data and posts go to the table whole; a story's text tags (heads' titles and hints, photo captions, …) are
      // read into data too, and its lines are in its English story.
      addText(layer.id, table, unit.kind === "story" ? unit.tags : [...unit.lines, ...unit.tags]);
      if (unit.kind !== "story") continue;
      const storyId = unit.storyId;
      const compiledFrom = content.storySources[storyId];
      const japanese = content.stories[storyId];
      if (compiledFrom === undefined || japanese === undefined) continue;
      const broken = [...table].find(([, en]) => en.includes("\n"));
      if (broken) throw new Error(`英語の訳に改行があります：${displayPath(sources.root, englishFiles.get(`${layer.id}:${unit.source}`)?.file ?? unit.file)} の` +
        `「${broken[0].slice(0, 20)}」。物語の行の英語は1行に書いてください（English story line with a line break）。`);
      const { source, droppedEmphasis } = englishInkSource(compiledFrom, table);
      const file = unit.file;
      if (droppedEmphasis) warnings.push({ kind: "english", message: `英語の行にない強調（# em: / # em_shake:）を外しました：${file} の${droppedEmphasis}か所。` +
        "強調する語は、その行の英語の中の語にしてください（止めません）。" });
      let compiled: string;
      try {
        compiled = content.storyModules.has(storyId) ? compileInk(source, file, { [MODULES_FILE]: MODULES_INK }) : compileInk(source, file);
      } catch (error) {
        throw new Error(`英語版の物語をコンパイルできません：${file}。訳に Ink の記号（# { } [ ] -> * など）が入っていないか確かめてください` +
          `（English story does not compile）。`, { cause: error });
      }
      if (logicShape(compiled) !== logicShape(japanese))
        throw new Error(`英語版の物語の作りが日本語と違います：${file}。訳に Ink の記号（# { } [ ] -> | など）が入っていないか、` +
          "行の中の {…} を日本語と同じに書いたか確かめてください（English story differs from the Japanese in more than its words）。");
      part.stories[storyId] = compiled;
      for (const scene of content.scenes.scenes.filter((item) => item.story.storyId === storyId)) {
        part.sceneFingerprints[sceneFingerprintKey(storyId, scene.story.knot)] = scene.origin === "place" && scene.story.knot
          ? placeFingerprint(compiled, scene.knots, scene.fingerprint) : fnvHash(compiled);
      }
    }
    if (layer.type === "journey") parts.push(part);
  }
  for (const [key, item] of englishFiles) if (!used.has(key)) warnings.push({ kind: "english", message: statusOf.size || !key.startsWith("core:")
    ? `英語の訳のファイルに、訳す元のファイルがありません（または旅行編の manifest に english がありません）：${displayPath(sources.root, item.file)}（止めません）。`
    : `英語の訳のファイルがありますが、english を持つ旅行編がありません：${displayPath(sources.root, item.file)}（止めません）。` });
  for (const [layer, entry] of counts) {
    if (layer !== "core" || statusOf.size) {
      const stale = [...entry.stories, ...entry.data].filter((item) => item.stale.length);
      for (const item of stale) warnings.push({ kind: "english", message: `英語の訳に、元にない日本語が${item.stale.length}件あります：${item.file}` +
        `（「${item.stale[0].slice(0, 20)}」など）。元の文が変わったときは、npm run english:sync で訳の一覧を直してください（止めません）。` });
    }
    const sum = (list: EnglishCount[]) => ({ total: list.reduce((all, item) => all + item.total, 0), translated: list.reduce((all, item) => all + item.translated, 0) });
    report.push({ journeyId: layer, status: layer === "core" ? "core" : statusOf.get(layer) ?? "", stories: sum(entry.stories), data: sum(entry.data),
      files: [...entry.stories, ...entry.data] });
  }
  return { parts, text: Object.fromEntries([...text].map(([key, item]) => [key, item.en])),
    coreText: Object.fromEntries([...text].filter(([, item]) => item.layer === "core").map(([key, item]) => [key, item.en])), report, warnings };
}

/** Write the English parts (one per journey with English; a journey's that is gone is removed), the table of English and its core layer's part. */
export function writeEnglishOutputs(root: string, build: Pick<EnglishBuild, "parts" | "text" | "coreText">): void {
  const directory = path.join(root, ENGLISH_PARTS_DIRECTORY);
  mkdirSync(directory, { recursive: true });
  const files = new Map(build.parts.map((part) => [`${part.journeyId}.json`, part]));
  for (const file of readdirSync(directory)) if (!files.has(file)) rmSync(path.join(directory, file), { recursive: true, force: true });
  for (const [file, part] of files) writeFileSync(path.join(directory, file), `${JSON.stringify(part)}\n`);
  writeFileSync(path.join(root, ENGLISH_TEXT_FILE), `${JSON.stringify({ schemaVersion: 1, text: build.text })}\n`);
  writeFileSync(path.join(root, ENGLISH_CORE_TEXT_FILE), `${JSON.stringify({ schemaVersion: 1, text: build.coreText })}\n`);
}

/** The build report's lines of the English version (each journey with English, and the core layer's data). */
export function formatEnglishReport(build: EnglishBuild): string[] {
  return build.report.map((item) => item.status === "core"
    ? `English core: data ${item.data.translated}/${item.data.total} text(s) in English`
    : `English ${item.journeyId} (${item.status}): stories ${item.stories.translated}/${item.stories.total}, data ${item.data.translated}/${item.data.total} ` +
      "text(s) in English (the rest shows in Japanese; npm run english:sync writes the lists)");
}
