import { mkdirSync, readdirSync, rmSync, writeFileSync } from "node:fs";
import path from "node:path";
import type { GeneratedScenes } from "../src/content/scene-schemas";
import { fnvHash } from "../src/content/fingerprint";
import type { ContentWarning } from "./content-report";
import { displayPath, type ContentSources } from "./content-sources";
import { classifyContentFile, englishFilePath, toPosix } from "./content-layout";
import { GENERATED_DIRECTORY } from "./content-outputs";
import { JOURNEY_PART_MARKER } from "./dist-guard";
import {
  countEnglish, englishInkSource, inkUnits, jsonUnits, knotShapes, logicShape, pairInk, pairJson, textKey, translatedSections,
  type EnglishCount, type EnglishLine,
} from "./english";
import { compileInk } from "./ink-validation";
import { MODULES_FILE, MODULES_INK } from "./modules-ink";
import { placeFingerprint } from "./scene-table";
import { quizBlockTexts } from "./quiz-blocks";

// content:build's step of the English version (scripts/english.ts; docs/16 stage 4d): for every journey whose manifest
// sets `english`, its stories compiled with the English of their copies (`<name>.en.ink`), the scenes' fingerprints of
// those stories, and one table of English (by the Japanese text's hash) for the data files of those journeys and the core
// layer (`<name>.en.json`), the stories' text tags and blocks and the posts.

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

/**
 * A source file of a layer the English version translates: its path in the layer (`source`; its English is beside it),
 * its path as messages show it (`file`) and what it is.
 */
type TranslatedFile = { source: string; file: string } &
  ({ kind: "story"; storyId: string; text: string; units: string[] } | { kind: "posts"; text: string } | { kind: "data"; value: unknown });

/** The files of a layer the English version translates: its data files (the manifest too), its posts and its stories. */
function translatedFiles(sources: ContentSources, layer: ContentSources["layers"][number]): TranslatedFile[] {
  const found: TranslatedFile[] = [];
  const prefix = toPosix(path.relative(sources.root, layer.directory));
  const relativeOf = (file: string) => toPosix(path.relative(layer.directory, file));
  // The data files: every JSON file of the layer but the English copies, outside public/ and the photos folders.
  for (const [treePath, bytes] of sources.tree.files) {
    if (!bytes || !treePath.endsWith(".json") || !treePath.startsWith(`${prefix}/`)) continue;
    const relative = treePath.slice(prefix.length + 1);
    const type = classifyContentFile(relative, layer.type).type;
    if (type !== "data" && type !== "manifest" && type !== "catalog") continue;
    const data = JSON.parse(bytes.toString("utf8")) as Record<string, unknown>;
    found.push({ kind: "data", source: relative, file: treePath, value: type === "data" ? translatedSections(data) : data });
  }
  // The SNS's posts: read by content:build into the SNS data, so their English joins the table.
  for (const posts of (sources.postFiles ?? []).filter((item) => item.layer === layer.id))
    found.push({ kind: "posts", source: relativeOf(posts.file), file: displayPath(sources.root, posts.file), text: posts.source });
  // A story: its lines, and its tags', quiz blocks' and registration blocks' texts (read into data: scripts/quiz-blocks.ts,
  // scripts/registration-blocks.ts).
  for (const story of sources.storyFiles.filter((item) => item.layer === layer.id)) {
    const units = inkUnits(story.source);
    const quizTexts = story.quizBlocks.flatMap((block) => quizBlockTexts(block.question));
    const blockTexts = story.registrations.flatMap((item) => jsonUnits(item.entry));
    found.push({ kind: "story", storyId: story.id, source: relativeOf(story.file), file: displayPath(sources.root, story.file), text: story.text,
      units: [...units.lines, ...units.tags, ...quizTexts, ...blockTexts] });
  }
  return found.sort((left, right) => left.source.localeCompare(right.source));
}

/** The knots and blocks content:build names as differing: the first few, by name. */
const named = (labels: readonly string[]) => labels.slice(0, 5).map((label) => label || "（最初の knot の前）").join("・") +
  (labels.length > 5 ? ` ほか${labels.length - 5}` : "");

export function buildEnglish(sources: ContentSources, content: {
  stories: Readonly<Record<string, string>>; storySources: Readonly<Record<string, string>>; scenes: GeneratedScenes;
}): EnglishBuild {
  const statusOf = new Map(sources.manifests.flatMap((manifest) => {
    const status = manifest.data.english;
    return status === "available" || status === "preparing" ? [[manifest.id, status] as const] : [];
  }));
  const warnings: ContentWarning[] = [];
  const englishFiles = new Map((sources.englishFiles ?? []).map((item) => [`${item.layer}:${item.source}`, item]));
  const used = new Set<string>();
  const englishOf = (layer: string, source: string) => {
    const key = `${layer}:${source}`;
    used.add(key);
    return englishFiles.get(key);
  };
  const text = new Map<string, { ja: string; en: string; layer: string }>();
  const addText = (layer: string, pairs: readonly (readonly [string, string])[]) => {
    for (const [ja, en] of pairs) {
      const key = textKey(ja);
      const known = text.get(key);
      if (!known) text.set(key, { ja, en, layer });
      else if (known.ja !== ja) throw new Error(`英語の表で2つの文の鍵が重なりました：「${known.ja}」と「${ja}」（English text key collision ${key}）。` +
        "片方の日本語を少し変えてください。");
      else if (known.en !== en) warnings.push({ kind: "english", message: `同じ日本語に違う英語があります：「${ja}」は「${known.en}」と「${en}」。` +
        "画面は前のもの（共通データ、続いて旅行編の順）を出します。" });
    }
  };
  const differs = (file: string, labels: readonly string[], extra: readonly string[]) => {
    if (labels.length) warnings.push({ kind: "english", message: `英語の写しが、日本語と言葉のほかも違う所があります（英語版では日本語で出します。` +
      `日本語の台本を写し直して訳してください）：${file} の ${named(labels)}（止めません）。` });
    if (extra.length) warnings.push({ kind: "english", message: `英語の写しに、日本語の台本にない knot・欄があります（読みません）：${file} の ${named(extra)}（止めません）。` });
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
    for (const unit of translatedFiles(sources, layer)) {
      const english = englishOf(layer.id, unit.source);
      const entry = countsOf(layer.id);
      const englishFile = english ? displayPath(sources.root, english.file) : englishFilePath(unit.file);
      if (unit.kind === "data") {
        let value: unknown;
        if (english) try {
          value = JSON.parse(english.text);
        } catch (error) {
          throw new Error(`英語の写しの JSON が読めません：${englishFile}（Cannot read JSON）。`, { cause: error });
        }
        const { pairs, differing } = value === undefined ? { pairs: [], differing: [] } : pairJson(unit.value, value);
        if (differing.length) warnings.push({ kind: "english", message: `英語の写しが、日本語と言葉のほかも違う所があります（英語版では日本語で出します。` +
          `日本語のデータファイルを写し直して訳してください）：${englishFile} の ${named(differing)}（止めません）。` });
        entry.data.push(countEnglish(unit.file, jsonUnits(unit.value), pairs.map(([ja]) => ja)));
        addText(layer.id, pairs);
        continue;
      }
      const pairing = english ? pairInk(unit.text, english.text) : undefined;
      if (pairing) differs(englishFile, pairing.differing, pairing.extra);
      const textPairs = pairing?.textPairs ?? [];
      const linePairs = pairing?.linePairs ?? [];
      if (unit.kind === "posts") {
        // The posts go to the table whole.
        const units = inkUnits(unit.text);
        entry.stories.push(countEnglish(unit.file, [...units.lines, ...units.tags], [...linePairs, ...textPairs].map(([ja]) => ja)));
        addText(layer.id, [...linePairs, ...textPairs]);
        continue;
      }
      // A story's text tags and blocks are read into data (heads' titles and hints, photo captions, …); its lines are in its English story.
      entry.stories.push(countEnglish(unit.file, unit.units, [...linePairs, ...textPairs].map(([ja]) => ja)));
      addText(layer.id, textPairs);
      const storyId = unit.storyId;
      const compiledFrom = content.storySources[storyId];
      const japanese = content.stories[storyId];
      if (compiledFrom === undefined || japanese === undefined) continue;
      const lines = new Map(pairing?.lines ?? []);
      const broken = [...lines.values()].find((line) => line.text?.includes("\n"));
      if (broken) throw new Error(`英語の行に改行があります：${englishFile} の「${broken.text!.slice(0, 20)}」。` +
        "物語の行の英語は1行に書いてください（English story line with a line break）。");
      const compiled = compileEnglish(compiledFrom, lines, japanese, englishFile, (knots) => differs(englishFile, knots, []), warnings);
      part.stories[storyId] = compiled;
      for (const scene of content.scenes.scenes.filter((item) => item.story.storyId === storyId)) {
        part.sceneFingerprints[sceneFingerprintKey(storyId, scene.story.knot)] = scene.origin === "place" && scene.story.knot
          ? placeFingerprint(compiled, scene.knots, scene.fingerprint) : fnvHash(compiled);
      }
    }
    if (layer.type === "journey") parts.push(part);
  }
  for (const [key, item] of englishFiles) if (!used.has(key)) warnings.push({ kind: "english", message: statusOf.size || !key.startsWith("core:")
    ? `英語の写しに、訳す元のファイルがありません（または旅行編の manifest に english がありません）：${displayPath(sources.root, item.file)}（止めません）。`
    : `英語の写しがありますが、english を持つ旅行編がありません：${displayPath(sources.root, item.file)}（止めません）。` });
  for (const [layer, entry] of counts) {
    const sum = (list: EnglishCount[]) => ({ total: list.reduce((all, item) => all + item.total, 0), translated: list.reduce((all, item) => all + item.translated, 0) });
    report.push({ journeyId: layer, status: layer === "core" ? "core" : statusOf.get(layer) ?? "", stories: sum(entry.stories), data: sum(entry.data),
      files: [...entry.stories, ...entry.data] });
  }
  return { parts, text: Object.fromEntries([...text].map(([key, item]) => [key, item.en])),
    coreText: Object.fromEntries([...text].filter(([, item]) => item.layer === "core").map(([key, item]) => [key, item.en])), report, warnings };
}

/**
 * A story compiled with its English (`lines`, by the line's index): a knot whose compiled logic differs from the
 * Japanese one (a translation that changed a `{…}` in a line) is compiled again in Japanese, and named (`differing`).
 */
function compileEnglish(source: string, lines: Map<number, EnglishLine>, japanese: string, file: string,
  differing: (knots: string[]) => void, warnings: ContentWarning[]): string {
  const compile = (english: ReadonlyMap<number, EnglishLine>) => {
    const { source: text, droppedEmphasis } = englishInkSource(source, english);
    try {
      return { compiled: compileInk(text, file, { [MODULES_FILE]: MODULES_INK }), droppedEmphasis };
    } catch (error) {
      throw new Error(`英語版の物語をコンパイルできません：${file}。訳に Ink の記号（# { } [ ] -> * など）が入っていないか確かめてください` +
        `（English story does not compile）。`, { cause: error });
    }
  };
  let { compiled, droppedEmphasis } = compile(lines);
  if (logicShape(compiled) !== logicShape(japanese)) {
    const expected = knotShapes(japanese);
    const found = knotShapes(compiled);
    const knots = [...expected.keys()].filter((knot) => found.get(knot) !== expected.get(knot));
    // The lines of those knots (from each one's first line to the next knot) stay Japanese.
    const starts = source.split("\n").map((line, index) => ({ index, knot: /^\s*={2,}\s*(?:function\s+)?([A-Za-z_]\w*)/u.exec(line)?.[1] }))
      .filter((item) => item.knot !== undefined);
    for (const index of [...lines.keys()]) {
      const knot = starts.filter((item) => item.index <= index).at(-1)?.knot ?? "";
      if (knots.includes(knot)) lines.delete(index);
    }
    ({ compiled, droppedEmphasis } = compile(lines));
    if (logicShape(compiled) !== logicShape(japanese))
      throw new Error(`英語版の物語の作りが日本語と違います：${file}。訳に Ink の記号（# { } [ ] -> | など）が入っていないか、` +
        "行の中の {…} を日本語と同じに書いたか確かめてください（English story differs from the Japanese in more than its words）。");
    differing(knots);
  }
  if (droppedEmphasis) warnings.push({ kind: "english", message: `英語の行にない強調（# em: / # em_shake:）を外しました：${file} の${droppedEmphasis}か所。` +
    "強調する語は、その行の英語の中の語にしてください（止めません）。" });
  return compiled;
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
      "text(s) in English (the rest shows in Japanese)");
}
