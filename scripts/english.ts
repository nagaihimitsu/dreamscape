import { z } from "zod";
import { fnvHash } from "../src/content/fingerprint";
import { hasJapanese } from "../src/content/text-language";
import { tagStart, tagsOf } from "./line-tag-text";
import { withoutComments } from "./place-files";

// The English version (2026-11-29 user decision; docs/02 「英語版」): the English of each source file is written beside it
// in its layer's en/ folder, as a list of the source's Japanese texts with their English (`en/stories/<storyId>.json` for
// a story or posts file, `en/<file>.json` for a data file). content:build compiles each story again with its lines in
// English (englishInkSource), checks that only the words changed (logicShape), and gathers the English of the data files,
// the stories' text tags and the posts into one table by the Japanese text's hash, which the game puts in place of the
// Japanese as it reads its generated files (src/i18n). A text without English stays Japanese, so a journey can be
// translated a part at a time. Light module (no content loading): unit tests use it directly.

/** The folder of a layer that holds the English of its files. */
export const ENGLISH_DIRECTORY = "en";
/** The tags whose words are shown and so are translated (each a unit of its own; `# translation:` and `# voice:` go). */
export const TRANSLATED_TAGS = ["photo_caption", "past", "title", "where", "hint", "em", "em_shake"] as const;
/** The tags the English stories leave out: the Japanese under an English line, and the Japanese voices (no voice in English). */
const DROPPED_TAGS = new Set(["translation", "voice"]);
const EMPHASIS_TAGS = new Set(["em", "em_shake"]);
/** The tag the English stories give a translated line: its Japanese (src/content/tags.ts reads it into the frame's `japanese`). */
export const JAPANESE_TAG = "ja";

const englishLine = z.object({
  /** Who says it (the `# speaker:` before it; npm run english:sync writes it for a story line, content:build does not read it). */
  who: z.string().min(1).optional(),
  ja: z.string().min(1),
  // Empty: not translated yet (the Japanese is shown). A story's line has no line break (content:build stops at one).
  en: z.string(),
  /** true: the English has no words for it (a Japanese honorific such as 「さん」); the screen shows nothing in its place. */
  none: z.literal(true).optional(),
}).strict();
export const englishFileSchema = z.object({
  schemaVersion: z.literal(1),
  /** The source's texts in its order, each with its English ("" while not translated). */
  lines: z.array(englishLine),
  /** Texts no longer in the source, kept by npm run english:sync so their English can be used again. */
  unused: z.array(englishLine).optional(),
}).strict();
export type EnglishFile = z.infer<typeof englishFileSchema>;

/**
 * A story line cut into Ink's marks before its words, the words, and what follows them (a divert, a bracket's end), with
 * its tags: a choice's tags in its brackets (`* [Words # option: x]`, `inner`) and the tags after the line's end (`tags`).
 */
type Tag = { key: string; value: string };
type LineParts = { prefix: string; text: string; inner: Tag[]; suffix: string; tags: Tag[] };

const LOGIC_START = /^(?:~|=|->|<-|VAR\s|CONST\s|INCLUDE\s|EXTERNAL\s)/u;
const MARKS = /^\s*(?:[-*+]\s*)*(?:\(\s*[A-Za-z_][A-Za-z0-9_]*\s*\)\s*)?/u;
const CHOICE = /^\s*(?:-\s*)*[*+]/u;

/** A text and the tags after it (`\#` is a `#` of the text). */
function withTags(part: string): { body: string; tags: Tag[] } {
  const start = tagStart(part);
  return start < 0 ? { body: part, tags: [] } : { body: part.slice(0, start), tags: tagsOf(part.slice(start)) };
}

/** The words of `text` apart from the spaces after them; "" without Japanese. */
function words(text: string): { text: string; trailing: string } {
  const trailing = /\s*$/u.exec(text)?.[0] ?? "";
  return { text: text.slice(0, text.length - trailing.length), trailing };
}

/** A line's parts (`text` is "" when the line has no Japanese words to translate). */
export function lineParts(line: string): LineParts {
  const marks = MARKS.exec(line)?.[0] ?? "";
  const rest = line.slice(marks.length);
  // A choice's words in brackets, with its tags inside (the only form the stories use for a choice with Japanese).
  if (CHOICE.test(line) && rest.startsWith("[")) {
    let close = -1;
    for (let index = 1; index < rest.length && close < 0; index++) {
      if (rest[index] === "\\") index++;
      else if (rest[index] === "]") close = index;
    }
    if (close > 0) {
      const inside = withTags(rest.slice(1, close));
      const after = withTags(rest.slice(close));
      const { text, trailing } = words(inside.body);
      // The spaces before the bracket's tags go: the tags are written again after the words.
      if (hasJapanese(text)) return { prefix: `${marks}[`, text, inner: inside.tags, suffix: `${inside.tags.length ? "" : trailing}${after.body}`, tags: after.tags };
      return { prefix: `${marks}[${inside.body}`, text: "", inner: inside.tags, suffix: after.body, tags: after.tags };
    }
  }
  const { body, tags } = withTags(line);
  const none = { prefix: body, text: "", inner: [], suffix: "", tags };
  if (LOGIC_START.test(body.trim())) return none;
  const content = body.slice(marks.length);
  // A divert after the words (`… -> next`) and the spaces before the tags stay as they are.
  const divert = /\s*->[\x20-\x7e]*$/u.exec(content);
  const end = divert ? divert.index : content.length;
  const { text, trailing } = words(content.slice(0, end));
  return hasJapanese(text) ? { prefix: marks, text, inner: [], suffix: `${trailing}${content.slice(end)}`, tags } : none;
}

const translatedTag = (key: string, value: string) => (TRANSLATED_TAGS as readonly string[]).includes(key) && hasJapanese(value);

/** A story or posts file's texts to translate, in order: its lines' words, and its text tags' words apart (`tags`). */
export function inkUnits(source: string): { lines: string[]; tags: string[] } {
  const lines: string[] = [];
  const tags: string[] = [];
  for (const raw of withoutComments(source).split("\n")) {
    const parts = lineParts(raw);
    if (parts.text) lines.push(parts.text);
    for (const tag of [...parts.inner, ...parts.tags]) if (translatedTag(tag.key, tag.value)) tags.push(tag.value);
  }
  return { lines, tags };
}

/** Who says each line's words of a story (its `# speaker:`, kept to the next one or the knot's end): the words → the speaker. */
export function inkSpeakers(source: string): Map<string, string> {
  const speakers = new Map<string, string>();
  let speaker: string | undefined;
  for (const raw of withoutComments(source).split("\n")) {
    if (/^\s*={2,}/u.test(raw)) speaker = undefined;
    const parts = lineParts(raw);
    const said = [...parts.inner, ...parts.tags].find((tag) => tag.key === "speaker")?.value;
    if (said) speaker = said;
    if (parts.text && speaker && !speakers.has(parts.text)) speakers.set(parts.text, /^\s*(?:-\s*)*[*+]/u.test(raw) ? "choice" : speaker);
  }
  return speakers;
}

/** A data file's texts to translate: its strings with Japanese, in order, without the keys never shown in English. */
export function jsonUnits(value: unknown, skipped: ReadonlySet<string> = SKIPPED_KEYS): string[] {
  const found: string[] = [];
  const walk = (item: unknown) => {
    if (typeof item === "string") {
      if (hasJapanese(item)) found.push(item);
    } else if (Array.isArray(item)) item.forEach(walk);
    else if (item && typeof item === "object")
      for (const [key, child] of Object.entries(item)) if (!skipped.has(key)) walk(child);
  };
  walk(value);
  return found;
}
/**
 * The keys whose texts the English version never shows: the authors' own notes, the Japanese meanings of a quiz's
 * English words (in English, the quiz shows no Japanese) and the credits of the voices (English play has none).
 */
export const SKIPPED_KEYS: ReadonlySet<string> = new Set(["authoring", "vocabularyJa", "voiceCredits"]);
/**
 * The catalogs the English version does not translate (a core layer's file at that path, a journey's data file's part
 * of it): the Japanese of the quizzes' English (translations, word meanings, the English notes' explanations, which
 * English play does not show).
 */
export function untranslatedDataFile(relative: string): boolean {
  return relative === "learning/translations.json" || relative === "learning/word-meanings.json" || relative === "learning/details.json";
}

/** What of a journey's data file the English version translates: all but its transit ledger (never shipped) and the untranslated catalogs. */
export function translatedSections(data: Record<string, unknown>): Record<string, unknown> {
  const { transit: _transit, catalogs, ...rest } = data;
  if (!catalogs || typeof catalogs !== "object" || Array.isArray(catalogs)) return rest;
  return { ...rest, catalogs: Object.fromEntries(Object.entries(catalogs).filter(([kind]) => !untranslatedDataFile(kind))) };
}

/** The English of a file's texts: Japanese → English, the translated ones only. */
export function englishTable(file: EnglishFile | undefined): Map<string, string> {
  return new Map((file?.lines ?? []).filter((line) => line.none || line.en.trim()).map((line) => [line.ja, line.none ? "" : line.en]));
}

const formatTags = (tags: readonly { key: string; value: string }[]) =>
  tags.map((tag) => (tag.value ? `# ${tag.key}: ${tag.value}` : `# ${tag.key}`)).join(" ");

/**
 * A story's source with its lines and text tags in English (`table`; a text without English stays Japanese), without
 * `# translation:` and `# voice:`, each translated line with its Japanese as `# ja:`. An `# em:` or `# em_shake:` whose English is not in its line's English is left out
 * (`droppedEmphasis` counts them): the line is shown without it.
 */
export function englishInkSource(source: string, table: ReadonlyMap<string, string>): { source: string; droppedEmphasis: number } {
  const lines = withoutComments(source).split("\n").map(lineParts);
  const texts = lines.map((parts) => (parts.text ? table.get(parts.text) ?? parts.text : ""));
  // An emphasis tag belongs to its own line's words, or to the next line with words.
  const owner = new Array<number>(lines.length).fill(-1);
  let waiting: number[] = [];
  lines.forEach((parts, index) => {
    if ([...parts.inner, ...parts.tags].some((tag) => EMPHASIS_TAGS.has(tag.key))) waiting.push(index);
    if (parts.text) {
      for (const tagLine of waiting) owner[tagLine] = index;
      waiting = [];
    }
  });
  let droppedEmphasis = 0;
  const english = (index: number) => (tag: Tag): Tag[] => {
    if (DROPPED_TAGS.has(tag.key)) return [];
    const value = translatedTag(tag.key, tag.value) ? table.get(tag.value) ?? tag.value : tag.value;
    if (EMPHASIS_TAGS.has(tag.key) && !(owner[index] >= 0 && texts[owner[index]].includes(value))) {
      droppedEmphasis++;
      return [];
    }
    return [{ key: tag.key, value }];
  };
  const out = lines.map((parts, index) => {
    const inner = parts.inner.flatMap(english(index));
    const words = parts.text ? texts[index] : "";
    // A line said in English keeps its Japanese as `# ja:` (2026-11-30: 「日本語訳あり」 shows it when the line is tapped).
    // Not a choice's (its brackets), and not a line whose Japanese holds a `#` (it would read as a tag).
    const japanese = parts.text && words !== parts.text && !parts.prefix.endsWith("[") && !parts.text.includes("#")
      ? [{ key: JAPANESE_TAG, value: parts.text }] : [];
    // After a divert a tag would swallow it: such a line's Japanese goes on a tag line of its own just before it (Ink gives
    // a tag line to the next line), unless the line opens a gather or has a label (the tag would join the weave before).
    const diverted = parts.suffix.includes("->");
    const tags = [...parts.tags.flatMap(english(index)), ...(diverted ? [] : japanese)];
    const before = diverted && japanese.length && !parts.prefix.trim() ? `${formatTags(japanese)}\n` : "";
    // A choice's own tags stay in its brackets (after its words, as written).
    const said = `${parts.prefix}${words}`;
    const innerTags = inner.length ? `${/[\s[]$/u.test(said) ? "" : " "}${formatTags(inner)}` : "";
    const body = `${said}${innerTags}${parts.suffix}`;
    if (!tags.length) return `${before}${body}`;
    return `${before}${body.trim() ? `${body.trimEnd()} ${formatTags(tags)}` : `${body}${formatTags(tags)}`}`;
  });
  return { source: out.join("\n"), droppedEmphasis };
}

/**
 * A compiled story without its words and tags: two stories with the same shape make the same choices, diverts and
 * logic, so the English one plays as the Japanese does. (A save of a story keeps its pointers; an English save is the
 * English story's: the game opens a save only in the language it was made in.)
 */
export function logicShape(compiled: string): string {
  const strip = (node: unknown): unknown => {
    if (Array.isArray(node)) {
      const out: unknown[] = [];
      for (let index = 0; index < node.length; index++) {
        const item = node[index];
        if (typeof item === "string" && item.startsWith("^")) continue;
        if (item === "#") {
          while (index < node.length && node[index] !== "/#") index++;
          continue;
        }
        out.push(strip(item));
      }
      return out;
    }
    // A path's indices count the words and tags before its target too: only its names are compared.
    if (node && typeof node === "object") return Object.fromEntries(Object.entries(node).map(([key, value]) =>
      [key, typeof value === "string" ? value.replace(/(^|\.)\d+(?=\.|$)/gu, "$1n") : strip(value)]));
    return node;
  };
  return JSON.stringify(strip(JSON.parse(compiled)));
}

/** The key of a text in the game's table of English (src/i18n/content-text.ts reads it the same way). */
export const textKey = (japanese: string) => fnvHash(japanese);

/** How much of a file is in English: its texts, those translated, and the English entries its source no longer has. */
export type EnglishCount = { file: string; total: number; translated: number; stale: string[] };

/** Count `units` against the file's English (each text once). */
export function countEnglish(file: string, units: readonly string[], english: EnglishFile | undefined): EnglishCount {
  const unique = [...new Set(units)];
  const table = englishTable(english);
  const known = new Set(unique);
  return {
    file, total: unique.length, translated: unique.filter((text) => table.has(text)).length,
    stale: (english?.lines ?? []).filter((line) => !known.has(line.ja)).map((line) => line.ja),
  };
}

/**
 * The file npm run english:sync writes: the source's texts in its order with the English known for them (from the
 * file's lines and unused), and the other entries with English kept as unused.
 */
export function syncedEnglishFile(units: readonly string[], english: EnglishFile | undefined, speakers?: ReadonlyMap<string, string>): EnglishFile {
  const unique = [...new Set(units)];
  const known = new Map<string, { en: string; none?: true }>();
  for (const line of [...(english?.unused ?? []), ...(english?.lines ?? [])])
    if (line.none || line.en.trim() || !known.has(line.ja)) known.set(line.ja, { en: line.en, ...(line.none ? { none: true as const } : {}) });
  const inSource = new Set(unique);
  const unused = [...known].filter(([ja, item]) => !inSource.has(ja) && (item.none || item.en.trim())).map(([ja, item]) => ({ ja, ...item }));
  return { schemaVersion: 1, lines: unique.map((ja) => ({ ...(speakers?.get(ja) ? { who: speakers.get(ja) } : {}), ja, ...(known.get(ja) ?? { en: "" }) })),
    ...(unused.length ? { unused } : {}) };
}
