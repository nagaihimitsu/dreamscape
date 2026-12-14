import { fnvHash } from "../src/content/fingerprint";
import { isObject } from "../src/content/json-object";
import { hasJapanese } from "../src/content/text-language";
import { tagStart, tagsOf } from "./line-tag-text";
import { withoutComments } from "./place-files";

// The English version (2026-11-29 user decision; docs/02 「英語版」, docs/16 stage 4d): the English of a source file is a
// copy of it beside it, its name with `.en` before the extension (`cities/cairo/cairo.ink` → `cairo.en.ink`,
// `journey.data.json` → `journey.data.en.json`, `manifest.json` → `manifest.en.json`): a story's with its words in English
// and all else as it is, a data file's with only its English texts and the keys and list entries' `id`s that place them
// (docs/16), without what the English version never reads (2026-12-12 user decision; docs/16: the transit ledgers,
// SKIPPED_KEYS, the lines of `# voice:` and `# translation:` only). content:build pairs each Japanese text with the
// English at the same place: a story's lines and text tags knot by knot and its blocks' fields block by block (pairInk;
// a knot or block whose English differs in more than its words stays Japanese, and content:build names it), a data
// file's texts by their place in the data (pairJson). It compiles each story again with its lines in English
// (englishInkSource), checks that only the words changed (logicShape), and gathers the English of the data files, the
// stories' text tags and blocks and the posts into one table by the Japanese text's hash, which the game puts in place
// of the Japanese as it reads its generated files (src/i18n). A text without English stays Japanese, so a journey can be
// translated a part at a time. Light module (no content loading): unit tests use it directly.

/** The tags whose words are shown and so are translated (each a unit of its own; `# translation:` and `# voice:` go). */
export const TRANSLATED_TAGS = ["photo_caption", "past", "title", "where", "hint", "em", "em_shake"] as const;
/** The tags the English stories leave out: the Japanese under an English line, and the Japanese voices (no voice in English). */
const DROPPED_TAGS = new Set(["translation", "voice"]);
const EMPHASIS_TAGS = new Set(["em", "em_shake"]);
/** The tag the English stories give a translated line: its Japanese (src/content/tags.ts reads it into the frame's `japanese`). */
export const JAPANESE_TAG = "ja";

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

/** The words of `text` apart from the spaces after them. */
function words(text: string): { text: string; trailing: string } {
  const trailing = /\s*$/u.exec(text)?.[0] ?? "";
  return { text: text.slice(0, text.length - trailing.length), trailing };
}

/**
 * A line's parts (`text` is "" when the line has no words to translate: by default, no Japanese; `hasWords` reads an
 * English line, whose words are any).
 */
export function lineParts(line: string, hasWords: (text: string) => boolean = hasJapanese): LineParts {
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
      if (hasWords(text)) return { prefix: `${marks}[`, text, inner: inside.tags, suffix: `${inside.tags.length ? "" : trailing}${after.body}`, tags: after.tags };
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
  return hasWords(text) ? { prefix: marks, text, inner: [], suffix: `${trailing}${content.slice(end)}`, tags } : none;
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
 * The keys whose texts the English version never shows: the authors' own notes and the credits of the voices (English
 * play has none).
 */
export const SKIPPED_KEYS: ReadonlySet<string> = new Set(["authoring", "voiceCredits"]);

/** What of a journey's data file the English version translates: all but its transit ledger (never shipped). */
export function translatedSections(data: Record<string, unknown>): Record<string, unknown> {
  const { transit: _transit, ...rest } = data;
  return rest;
}

/** The English of a story's line: its words (when the Japanese line has some) and its translated tags' words, in order. */
export type EnglishLine = { text?: string; tags: string[] };

/** A story or posts file paired with its English (pairInk). */
export type InkPairing = {
  /** The English of the lines of the knots that match, by the line's index in the source (0 for its first line). */
  lines: Map<number, EnglishLine>;
  /** Each line's Japanese words with their English, in order (only those whose English differs). */
  linePairs: [string, string][];
  /** Each text tag's and block field's Japanese with its English, in order ("": the English has no words for it). */
  textPairs: [string, string][];
  /** The knots (by name; "" before the first) and blocks (`::: <kind> <id>`) whose English differs in more than its words: shown in Japanese. */
  differing: string[];
  /** The knots and blocks of the English the source does not have. */
  extra: string[];
};

const KNOT = /^\s*={2,}\s*(?:function\s+)?([A-Za-z_]\w*)/u;
const BLOCK_OPEN = /^\s*:::\s*([a-z_]+)(?:\s+(\S+))?\s*$/u;
const BLOCK_CLOSE = /^\s*:::\s*$/u;
const BLOCK_FIELD = /^\s*([a-z_]+)\s*:\s?(.*)$/u;
const normal = (text: string) => text.replace(/\s+/gu, " ").trim();

type Section = { block: boolean; lines: { index: number; text: string }[] };

/**
 * A story's knots (the part before the first: "") and blocks (`::: <kind> <id>`), each with its lines that are not blank:
 * a knot's without comments, a block's as written (scripts/quiz-blocks.ts reads a block's fields so).
 */
function sectionsOf(source: string): Map<string, Section> {
  const raw = source.split("\n");
  const code = withoutComments(source).split("\n");
  const sections = new Map<string, Section>();
  const add = (label: string, block: boolean): Section => {
    let key = label;
    for (let count = 2; sections.has(key); count++) key = `${label} (${count})`;
    const section: Section = { block, lines: [] };
    sections.set(key, section);
    return section;
  };
  let knot = add("", false);
  let block: Section | undefined;
  code.forEach((line, index) => {
    if (!line.trim()) return;
    if (block) {
      block.lines.push({ index, text: raw[index] });
      if (BLOCK_CLOSE.test(line)) block = undefined;
      return;
    }
    const open = BLOCK_OPEN.exec(line);
    if (open) {
      block = add(`::: ${open[1]}${open[2] ? ` ${open[2]}` : ""}`, true);
      block.lines.push({ index, text: raw[index] });
      return;
    }
    const head = KNOT.exec(line);
    if (head) knot = add(head[1], false);
    // A line of voices only is the Japanese story's alone (npm run voice:tag writes it there): the English has none.
    const parts = lineParts(line);
    if (!parts.text && !parts.prefix.trim() && !parts.suffix.trim() && parts.tags.length && parts.tags.every((tag) => DROPPED_TAGS.has(tag.key))) return;
    knot.lines.push({ index, text: line });
  });
  return sections;
}

/** A line's English (its Japanese words too), or undefined when the English line differs in more than its words. */
function pairLine(japanese: string, english: string): (EnglishLine & { ja: string; pairs: [string, string][] }) | undefined {
  const ja = lineParts(japanese);
  const en = lineParts(english, ja.text ? (text) => text.trim() !== "" : hasJapanese);
  if (Boolean(ja.text) !== Boolean(en.text) || normal(ja.prefix) !== normal(en.prefix) || normal(ja.suffix) !== normal(en.suffix)) return undefined;
  // The voices and the Japanese under a letter's English are the Japanese story's alone (the English drops them).
  const kept = (tags: Tag[]) => tags.filter((tag) => !DROPPED_TAGS.has(tag.key));
  const jaTags = [...kept(ja.inner), ...kept(ja.tags)];
  const enTags = [...kept(en.inner), ...kept(en.tags)];
  if (kept(ja.inner).length !== kept(en.inner).length || jaTags.length !== enTags.length) return undefined;
  const tags: string[] = [];
  const pairs: [string, string][] = [];
  for (let index = 0; index < jaTags.length; index++) {
    const [jaTag, enTag] = [jaTags[index], enTags[index]];
    if (jaTag.key !== enTag.key) return undefined;
    if (translatedTag(jaTag.key, jaTag.value)) {
      tags.push(enTag.value);
      if (enTag.value !== jaTag.value) pairs.push([jaTag.value, enTag.value]);
    } else if (jaTag.value !== enTag.value) return undefined;
  }
  return { ja: ja.text, ...(ja.text ? { text: en.text } : {}), tags, pairs };
}

/** A block's fields' Japanese with their English, or undefined when the English block differs in more than its words. */
function pairBlock(japanese: Section, english: Section): [string, string][] | undefined {
  if (japanese.lines.length !== english.lines.length) return undefined;
  const pairs: [string, string][] = [];
  for (let index = 0; index < japanese.lines.length; index++) {
    const ja = BLOCK_FIELD.exec(japanese.lines[index].text);
    const en = BLOCK_FIELD.exec(english.lines[index].text);
    if (!ja || !en) {
      if (ja || en || normal(japanese.lines[index].text) !== normal(english.lines[index].text)) return undefined;
      continue;
    }
    const [jaValue, enValue] = [ja[2].trim(), en[2].trim()];
    if (ja[1] !== en[1]) return undefined;
    // A field whose English has no words (a reading in kana) is empty in the English: the screen shows nothing for it.
    if (hasJapanese(jaValue)) {
      if (enValue !== jaValue) pairs.push([jaValue, enValue]);
    } else if (jaValue !== enValue) return undefined;
  }
  return pairs;
}

/**
 * Pair a story or posts file with its English (a copy of it with its words in English): knot by knot (by name) and block
 * by block (by kind and ID), line by line. A knot or block whose English differs in more than its words (another line,
 * tag, condition, number…) is not paired: it stays Japanese. A knot or block the English does not have yet is not
 * translated yet.
 */
export function pairInk(japanese: string, english: string): InkPairing {
  const ja = sectionsOf(japanese);
  const en = sectionsOf(english);
  const result: InkPairing = { lines: new Map(), linePairs: [], textPairs: [], differing: [], extra: [...en.keys()].filter((key) => !ja.has(key)) };
  for (const [key, section] of ja) {
    const other = en.get(key);
    if (!other) continue;
    if (section.block) {
      const pairs = other.block ? pairBlock(section, other) : undefined;
      if (pairs) result.textPairs.push(...pairs);
      else result.differing.push(key);
      continue;
    }
    const lines = section.lines.length === other.lines.length ? section.lines.map((line, index) => pairLine(line.text, other.lines[index].text)) : [undefined];
    if (lines.some((line) => !line)) {
      result.differing.push(key);
      continue;
    }
    lines.forEach((line, index) => {
      if (!line) return;
      if (line.text !== undefined && line.text !== line.ja) result.linePairs.push([line.ja, line.text]);
      result.textPairs.push(...line.pairs);
      if (line.text !== undefined || line.tags.length)
        result.lines.set(section.lines[index].index, { ...(line.text !== undefined ? { text: line.text } : {}), tags: line.tags });
    });
  }
  return result;
}

/**
 * Pair a data file's value with its English copy: each Japanese string with the string at the same place (a list's
 * entries by their `id` when they have one, else by their place in a list as long as the Japanese one). An object whose
 * values without words (numbers, IDs, paths…) differ in the English, or a list of another length, is not paired: it
 * stays Japanese (`differing`, its place). A value the copy leaves out is not compared, and a text it leaves out stays
 * Japanese: a data file's copy holds only its English texts and the keys and IDs that place them (docs/16).
 */
export function pairJson(japanese: unknown, english: unknown, skipped: ReadonlySet<string> = SKIPPED_KEYS): { pairs: [string, string][]; differing: string[] } {
  const pairs: [string, string][] = [];
  const differing: string[] = [];
  const idOf = (value: unknown) => (isObject(value) && typeof value.id === "string" ? value.id : undefined);
  const walk = (ja: unknown, en: unknown, place: string) => {
    if (en === undefined) return;
    if (typeof ja === "string") {
      if (hasJapanese(ja) && typeof en === "string" && en !== ja) pairs.push([ja, en]);
      return;
    }
    if (Array.isArray(ja)) {
      const byId = ja.every((item) => idOf(item) !== undefined);
      if (!Array.isArray(en) || (!byId && en.length !== ja.length)) {
        differing.push(place);
        return;
      }
      ja.forEach((item, index) => {
        const id = byId ? idOf(item) : undefined;
        walk(item, id !== undefined ? en.find((other) => idOf(other) === id) : en[index], `${place}[${id ?? index}]`);
      });
      return;
    }
    if (!isObject(ja)) return;
    if (!isObject(en)) {
      differing.push(place);
      return;
    }
    const entries = Object.entries(ja).filter(([key]) => !skipped.has(key));
    const wordless = (value: unknown) => value === null || (typeof value !== "object" && !(typeof value === "string" && hasJapanese(value)));
    if (entries.some(([key, value]) => wordless(value) && key in en && en[key] !== value)) {
      differing.push(place);
      return;
    }
    for (const [key, value] of entries) walk(value, en[key], place ? `${place}.${key}` : key);
  };
  walk(japanese, english, "");
  return { pairs, differing };
}

const formatTags = (tags: readonly { key: string; value: string }[]) =>
  tags.map((tag) => (tag.value ? `# ${tag.key}: ${tag.value}` : `# ${tag.key}`)).join(" ");

/**
 * A story's source with the English of its lines and text tags in place (`english`, by the line's index: pairInk; a line
 * without English stays Japanese), without `# translation:` and `# voice:`, each translated line with its Japanese as
 * `# ja:`. An `# em:` or `# em_shake:` whose English is not in its line's English is left out (`droppedEmphasis` counts
 * them): the line is shown without it.
 */
export function englishInkSource(source: string, english: ReadonlyMap<number, EnglishLine>): { source: string; droppedEmphasis: number } {
  const lines = withoutComments(source).split("\n").map((line) => lineParts(line));
  const texts = lines.map((parts, index) => (parts.text ? english.get(index)?.text ?? parts.text : ""));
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
  // A line's tags in English: its translated tags take their English in order (its brackets' first, then its end's).
  const translator = (index: number) => {
    let next = 0;
    return (tag: Tag): Tag[] => {
      if (DROPPED_TAGS.has(tag.key)) return [];
      const value = translatedTag(tag.key, tag.value) ? english.get(index)?.tags[next++] ?? tag.value : tag.value;
      if (EMPHASIS_TAGS.has(tag.key) && !(owner[index] >= 0 && texts[owner[index]].includes(value))) {
        droppedEmphasis++;
        return [];
      }
      return [{ key: tag.key, value }];
    };
  };
  const out = lines.map((parts, index) => {
    const translate = translator(index);
    const inner = parts.inner.flatMap(translate);
    const words = parts.text ? texts[index] : "";
    // A line said in English keeps its Japanese as `# ja:` (2026-11-30: 「日本語訳あり」 shows it when the line is tapped).
    // Not a choice's (its brackets), and not a line whose Japanese holds a `#` (it would read as a tag).
    const japanese = parts.text && words !== parts.text && !parts.prefix.endsWith("[") && !parts.text.includes("#")
      ? [{ key: JAPANESE_TAG, value: parts.text }] : [];
    // After a divert a tag would swallow it: such a line's Japanese goes on a tag line of its own just before it (Ink gives
    // a tag line to the next line), unless the line opens a gather or has a label (the tag would join the weave before).
    const diverted = parts.suffix.includes("->");
    const tags = [...parts.tags.flatMap(translate), ...(diverted ? [] : japanese)];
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

/** The compiled story's logic (logicShape) by knot: "" for what is before the knots, then each knot (and function) by name. */
export function knotShapes(compiled: string): Map<string, string> {
  const root = (JSON.parse(compiled) as { root: unknown[] }).root;
  const named = root[root.length - 1];
  const shapes = new Map([["", shapeOf(root.slice(0, -1))]]);
  if (named && typeof named === "object" && !Array.isArray(named))
    for (const [name, value] of Object.entries(named)) shapes.set(name, shapeOf(value));
  return shapes;
}

/**
 * A compiled story without its words and tags: two stories with the same shape make the same choices, diverts and
 * logic, so the English one plays as the Japanese does. (A save of a story keeps its pointers; an English save is the
 * English story's: the game opens a save only in the language it was made in.)
 */
export function logicShape(compiled: string): string {
  return shapeOf(JSON.parse(compiled));
}

function shapeOf(value: unknown): string {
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
    if (node && typeof node === "object") return Object.fromEntries(Object.entries(node).map(([key, item]) =>
      [key, typeof item === "string" ? item.replace(/(^|\.)\d+(?=\.|$)/gu, "$1n") : strip(item)]));
    return node;
  };
  return JSON.stringify(strip(value));
}

/** The key of a text in the game's table of English (src/i18n/english-text.ts englishTextKey reads it the same way). */
export const textKey = (japanese: string) => fnvHash(japanese);

/** How much of a file is in English: its texts, and those with English. */
export type EnglishCount = { file: string; total: number; translated: number };

/** Count `units` (each text once) against the Japanese texts that have English. */
export function countEnglish(file: string, units: readonly string[], translated: Iterable<string>): EnglishCount {
  const unique = new Set(units);
  const known = new Set(translated);
  return { file, total: unique.size, translated: [...unique].filter((text) => known.has(text)).length };
}
