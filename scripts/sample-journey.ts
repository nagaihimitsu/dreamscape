import { createHash } from "node:crypto";
import { existsSync, readFileSync } from "node:fs";
import path from "node:path";
import { isServedJourneyFile, SAMPLE_JOURNEY_DIRECTORY } from "./content-layout";
import { listFiles } from "./content-sources";
import { registrationKind, specFieldName, type RegistrationKind } from "./registration-blocks";

// The sample journey (authoring/templates/sample_trip/) as data: its README's
// lists (required files, optional parts), the minimal subset without the
// optional parts, and the marks that tell its fictional content apart, so
// that a journey copied from it (`npm run journey:new`) cannot be published
// while sample sources, images or texts are left (journey-readiness.ts).

const repositoryRoot = path.resolve(import.meta.dirname, "..");
export const SAMPLE_README = "README.md";
/** The source URL of every fictional claim of the sample. */
export const SAMPLE_SOURCE_URL = "https://example.com/dreamscape-sample";

/**
 * The parts of the sample the README lists: a file (its path inside the sample folder), or a section of a data file written
 * `<file>#<section>` (`cities/mihon/mihon.data.json#travel`; a catalog's part by its kind, `journey.data.json#tourism/catalog.json`).
 */
export type SampleOptionalPart = { title: string; files: string[]; ids: string[] };
export type SampleReadme = {
  /** The required files and data file sections, their role and the error without them. */
  core: { file: string; role: string; error: string }[];
  optional: SampleOptionalPart[];
  /**
   * The data file sections that hold only entries of optional parts, of more than one part (the reasoning quizzes' `reasoning`):
   * each part takes out its own entries, and the section goes when nothing is left (withoutOptionalParts).
   */
  shared: string[];
};

/** A README entry as a file and, for a data file's section, the section (a catalog kind for a part of `catalogs`). */
export function sampleEntry(entry: string): { file: string; section?: string } {
  const hash = entry.indexOf("#");
  return hash < 0 ? { file: entry } : { file: entry.slice(0, hash), section: entry.slice(hash + 1) };
}

const isDataFile = (file: string) => file.endsWith(".data.json");
const isObjectValue = (value: unknown): value is Record<string, unknown> => !!value && typeof value === "object" && !Array.isArray(value);

/** The README entries a folder's files make: every section of each data file (each catalog's part by its kind), every other file whole. */
export function sampleEntriesOf(files: ReadonlyMap<string, Buffer | null>): string[] {
  return [...files].flatMap(([file, bytes]) => {
    if (!isDataFile(file) || !bytes) return [file];
    const data = JSON.parse(bytes.toString("utf8")) as Record<string, unknown>;
    return Object.keys(data).filter((key) => key !== "schemaVersion").flatMap((key) => key === "catalogs" && isObjectValue(data.catalogs)
      ? Object.keys(data.catalogs).map((kind) => `${file}#${kind}`) : [`${file}#${key}`]);
  }).sort();
}

/**
 * A file's text with the part an entry names changed (`change` gets and returns JSON text): a whole file, or one section of
 * a data file (`<file>#<section>`; a catalog kind for its part of `catalogs`, made when the file has none).
 */
export function changeEntryText(text: string, section: string | undefined, change: (text: string) => string): string {
  if (section === undefined) return change(text);
  const data = JSON.parse(text) as Record<string, unknown>;
  if (section.includes("/")) {
    const catalogs = isObjectValue(data.catalogs) ? data.catalogs : {};
    data.catalogs = { ...catalogs, [section]: JSON.parse(change(JSON.stringify(catalogs[section] ?? {}))) as unknown };
  } else data[section] = JSON.parse(change(JSON.stringify(data[section] ?? null))) as unknown;
  return JSON.stringify(data);
}

/** The files without the given README entries: a file left out, a data file's section removed from it (rewritten as jsonText). */
export function withoutEntries<T extends Buffer | null>(files: ReadonlyMap<string, T>, entries: readonly string[]): Map<string, T> {
  const parsed = entries.map(sampleEntry);
  const result = new Map([...files].filter(([file]) => !parsed.some((entry) => entry.file === file && entry.section === undefined)));
  for (const { file, section } of parsed) {
    const bytes = result.get(file);
    if (section === undefined || !bytes) continue;
    const data = JSON.parse(bytes.toString("utf8")) as Record<string, unknown>;
    if (section.includes("/") && isObjectValue(data.catalogs)) delete data.catalogs[section];
    else delete data[section];
    result.set(file, Buffer.from(jsonText(data)) as T);
  }
  return result;
}

/** The lists of the sample README: the required-file table and each optional part (### heading) with its files and entry IDs. */
export function parseSampleReadme(text: string): SampleReadme {
  const ticks = (line: string) => [...line.matchAll(/`([^`]+)`/gu)].map((match) => match[1]);
  const core: SampleReadme["core"] = [];
  const optional: SampleOptionalPart[] = [];
  const shared: string[] = [];
  for (const line of text.split("\n")) {
    if (line.startsWith("- 任意の部分の項目だけの欄：")) shared.push(...ticks(line).filter((tick) => tick.includes("#")));
    const row = /^\| `([^`]+)` \| (.+?) \| `([^`]+)` \|$/u.exec(line);
    if (row) core.push({ file: row[1], role: row[2], error: row[3] });
    const heading = /^### (.+)$/u.exec(line);
    if (heading) optional.push({ title: heading[1], files: [], ids: [] });
    if (line.startsWith("- ファイル：")) optional.at(-1)?.files.push(...ticks(line));
    // Only IDs: the notes after the list quote tags and file names too (`# likes:`, `progression/story.json`).
    if (line.startsWith("- 項目のID：")) optional.at(-1)?.ids.push(...ticks(line).filter((tick) => /^[a-z][a-z0-9_]*$/u.test(tick)));
  }
  return { core, optional: optional.filter((part) => part.files.length), shared };
}

/** Remove an optional part's entries from a JSON value: array elements naming one of `ids`, those strings, and those record keys. */
export function withoutIds(value: unknown, ids: ReadonlySet<string>): unknown {
  const names = (item: unknown) => typeof item === "string" ? ids.has(item)
    : !!item && typeof item === "object" && !Array.isArray(item) && Object.values(item).some((field) => typeof field === "string" && ids.has(field));
  if (Array.isArray(value)) return value.filter((item) => !names(item)).map((item) => withoutIds(item, ids));
  if (value && typeof value === "object")
    return Object.fromEntries(Object.entries(value).filter(([key]) => !ids.has(key)).map(([key, item]) => [key, withoutIds(item, ids)]));
  return value;
}

/** JSON as the content files write it: two-space indentation and a final newline. */
export const jsonText = (value: unknown) => `${JSON.stringify(value, null, 2)}\n`;

/**
 * The sample without its optional parts: their files left out, their entries
 * removed from the other JSON files (rewritten as jsonText; other files keep
 * their bytes) and from the Ink files (withoutKnots), and the shared sections (SampleReadme.shared) left with nothing
 * removed. Files are keyed by their path inside the sample folder.
 */
export function withoutOptionalParts<T extends Buffer | null>(files: ReadonlyMap<string, T>, readme: SampleReadme): Map<string, T> {
  const ids = new Set(readme.optional.flatMap((part) => part.ids));
  const kept = new Map([...withoutEntries(files, readme.optional.flatMap((part) => part.files))].map(([file, bytes]): [string, T] =>
    [file, (bytes && file.endsWith(".json") ? Buffer.from(jsonText(withoutIds(JSON.parse(bytes.toString("utf8")), ids)))
      : bytes && file.endsWith(".ink") ? Buffer.from(withoutKnots(bytes.toString("utf8"), ids)) : bytes) as T]));
  const empty = (value: unknown) => isObjectValue(value) && Object.entries(value).every(([key, item]) =>
    key === "schemaVersion" || (Array.isArray(item) ? !item.length : isObjectValue(item) && !Object.keys(item).length));
  const left = readme.shared.filter((entry) => {
    const { file, section } = sampleEntry(entry);
    const bytes = kept.get(file);
    if (!bytes || section === undefined) return false;
    const data = JSON.parse(bytes.toString("utf8")) as Record<string, unknown>;
    return empty(section.includes("/") && isObjectValue(data.catalogs) ? data.catalogs[section] : data[section]);
  });
  return withoutEntries(kept, left);
}

/**
 * A place file or a posts file without the knots and stitches an optional part names (a posts file's comment is a stitch
 * named by the person who writes it), and without the lines that name them (their calls, `# speaker:`, `# likes:`).
 * A registration block (`::: <kind> <ID>` to `:::`) loses what a JSON entry loses in withoutIds: the block goes whole
 * when its ID or a one-ID field names one, a list of IDs loses the named IDs, and a condition line naming one goes.
 */
function withoutKnots(source: string, ids: ReadonlySet<string>): string {
  const kept: string[] = [];
  let knotDropped = false;
  let stitchDropped = false;
  const names = (line: string) => [...ids].some((id) => new RegExp(`\\b${id}\\b`, "u").test(line));
  // The registration block being read: its kind and lines.
  let block: { kind: RegistrationKind; id: string; lines: string[] } | undefined;
  for (const line of source.split("\n")) {
    const opening = /^\s*:::\s*([a-z_]+)\s+(\S+)\s*$/u.exec(line);
    const kind = opening && !block ? registrationKind(opening[1]) : undefined;
    if (kind) {
      // A block is written between knots, above its scene's: the knot before it (dropped or not) has ended.
      [knotDropped, stitchDropped] = [false, false];
      block = { kind, id: opening![2], lines: [line] };
      continue;
    }
    if (block) {
      block.lines.push(line);
      if (!/^\s*:::\s*$/u.test(line)) continue;
      if (!knotDropped && !stitchDropped) kept.push(...withoutBlockIds(block, ids));
      block = undefined;
      continue;
    }
    const knot = /^\s*={2,}\s*([A-Za-z_][A-Za-z0-9_]*)/u.exec(line);
    const stitch = knot ? null : /^\s*=(?!=)\s*([A-Za-z_][A-Za-z0-9_]*)\s*$/u.exec(line);
    if (knot) [knotDropped, stitchDropped] = [ids.has(knot[1]), false];
    else if (stitch) stitchDropped = ids.has(stitch[1]);
    if (knotDropped || stitchDropped || names(line)) continue;
    kept.push(line);
  }
  return kept.join("\n");
}

/** A registration block's lines without the IDs (see withoutKnots); none when the block goes. */
function withoutBlockIds(block: { kind: RegistrationKind; id: string; lines: string[] }, ids: ReadonlySet<string>): string[] {
  if (ids.has(block.id)) return [];
  const lines: string[] = [];
  for (const line of block.lines) {
    const field = /^(\s*)([a-z_]+):\s*(.*)$/u.exec(line);
    const type = field && block.kind.fields.find((item) => specFieldName(item) === field[2])?.type;
    const value = field?.[3].trim() ?? "";
    if (type === "ids") lines.push(`${field![1]}${field![2]}: ${value.split(/\s+/u).filter((id) => id && !ids.has(id)).join(" ")}`.trimEnd());
    else if (type === "text" && ids.has(value)) return [];
    else if ((type === "when" || type === "until") && [...ids].some((id) => new RegExp(`\\b${id}\\b`, "u").test(value))) continue;
    else lines.push(line);
  }
  return lines;
}

/** The sample folder's files (path inside it → bytes) without its README, and the README's lists. */
export function readSampleJourney(directory = path.join(repositoryRoot, SAMPLE_JOURNEY_DIRECTORY)): { files: Map<string, Buffer>; readme: SampleReadme } {
  const readme = parseSampleReadme(readFileSync(path.join(directory, SAMPLE_README), "utf8"));
  const files = new Map(listFiles(directory).filter((file) => file !== SAMPLE_README).sort()
    .map((file): [string, Buffer] => [file, readFileSync(path.join(directory, file))]));
  return { files, readme };
}

// --- Sample leftovers -------------------------------------------------------

const japanese = /[\p{Script=Hiragana}\p{Script=Katakana}\p{Script=Han}]/u;
/** The sample labels its fictional names and claims with 見本 (and the English names with Mihon). */
const sampleLabel = /見本|Mihon/u;
/** The keys of shared phrasing any journey may reuse: the currency. */
const sharedTextKeys = new Set(["currency"]);

/**
 * The English of an Ink line, compared on its own (any language may be written since stage 1 of
 * the unified event design): a choice's text from `[` to its first `#` (without `# option:`), another
 * line without its closing `# …` tags; `{…}` is left out. Tag-only
 * lines, knots and stitches, diverts, INCLUDE, VAR, CONST, EXTERNAL and `~` lines have none.
 * Undefined unless it has 3 or more English words and no Japanese.
 */
/** A choice's words: its text from `[` to its first `#` (its tags left out), trimmed; undefined for another line. */
function choiceWords(line: string): string | undefined {
  return /^[*+][\s*+]*(?:\([^)]*\)\s*)?\[([^\]#]*)/u.exec(line)?.[1].trim();
}

function inkEnglish(line: string): string | undefined {
  if (/^(?:#|=|->|~|INCLUDE\s|VAR\s|CONST\s|EXTERNAL\s)/u.test(line)) return undefined;
  // A branch of a multiline `{ … }` is code: `- confession_result == "accepted":`, `- else:`.
  if (/^-\s*(?:else|[^:]*(?:==|!=|<=|>=|<|>|&&|\|\||\bnot\b|\band\b|\bor\b)[^:]*):\s*$/u.test(line)) return undefined;
  // Code in braces is not text: whole `{…}`, an opening `{ cond:` left open, and the end of a block `… }`.
  const plain = line.replace(/\{[^{}]*\}/gu, " ").replace(/\{.*$/u, " ").replace(/^.*\}/u, " ");
  const choice = choiceWords(plain);
  const english = (choice ?? plain.replace(/^[*+-][\s*+-]*/u, "").split("#")[0]).replace(/->.*$/u, "").trim();
  return !japanese.test(english) && (english.match(/[A-Za-z]+(?:'[A-Za-z]+)?/gu) ?? []).length >= 3 ? english : undefined;
}

/**
 * The texts of a sample file that another journey must not keep: of JSON,
 * every string with Japanese of 8 or more characters or with the sample's
 * label (見本, Mihon), except shared phrasing (sharedTextKeys); of
 * Ink, every line with Japanese of 8 or more characters (trimmed; of a choice, its words) and the
 * English of every line with 3 or more English words (inkEnglish), except
 * `//` comments, which explain the rules of the script and may stay; of a registration block in Ink, its values as the
 * strings of JSON.
 */
export function sampleTextsOf(file: string, text: string): string[] {
  const kept = (value: string) => sampleLabel.test(value) || (japanese.test(value) && [...value].length >= 8);
  if (file.endsWith(".ink")) {
    // A registration block's values are read as a JSON entry's strings (its names and IDs are no text).
    let inBlock = false;
    return text.split("\n").map((line) => line.trim()).filter((line) => !line.startsWith("//")).flatMap((line) => {
      const opening = /^:::\s*([a-z_]+)\s+\S+$/u.exec(line);
      if (!inBlock && opening && registrationKind(opening[1])) {
        inBlock = true;
        return [];
      }
      if (inBlock) {
        if (/^:::$/u.test(line)) inBlock = false;
        const value = /^[a-z_]+:\s*(.*)$/u.exec(line)?.[1] ?? "";
        return kept(value) ? [value] : [];
      }
      const words = choiceWords(line) ?? line;
      return [
        ...(japanese.test(words) && [...words].length >= 8 ? [words] : []),
        ...(inkEnglish(line) !== undefined ? [inkEnglish(line)!] : []),
      ];
    });
  }
  if (!file.endsWith(".json")) return [];
  const texts: string[] = [];
  const visit = (value: unknown) => {
    if (typeof value === "string") { if (kept(value)) texts.push(value); }
    else if (Array.isArray(value)) value.forEach(visit);
    else if (value && typeof value === "object")
      for (const [name, item] of Object.entries(value)) if (!sharedTextKeys.has(name)) visit(item);
  };
  visit(JSON.parse(text));
  return texts;
}

/** A source URL at example.com (reserved for examples; the sample's sources), anywhere in a JSON file. */
const exampleUrl = /^https?:\/\/(?:[a-z0-9-]+\.)*example\.com(?:[/:?#]|$)/iu;
/** The number of URLs at example.com (or a subdomain) among the strings of a JSON text. */
export function exampleUrlCount(text: string): number {
  let count = 0;
  const visit = (value: unknown) => {
    if (typeof value === "string") { if (exampleUrl.test(value)) count += 1; }
    else if (Array.isArray(value)) value.forEach(visit);
    else if (value && typeof value === "object") Object.values(value).forEach(visit);
  };
  visit(JSON.parse(text));
  return count;
}

const sha256 = (bytes: Buffer) => createHash("sha256").update(bytes).digest("hex");

/** What identifies the sample's content: its texts (sampleTextsOf) and the hashes of its images. */
export type SampleMarks = { texts: ReadonlySet<string>; imageHashes: ReadonlySet<string> };

export function sampleMarksOf(files: ReadonlyMap<string, Buffer>): SampleMarks {
  const texts = new Set<string>();
  const imageHashes = new Set<string>();
  for (const [file, bytes] of files) {
    if (isServedJourneyFile(file)) imageHashes.add(sha256(bytes));
    else for (const text of sampleTextsOf(file, bytes.toString("utf8"))) texts.add(text);
  }
  return { texts, imageHashes };
}

let repositoryMarks: SampleMarks | undefined;
/** The marks of the repository's sample folder (read once). */
export function sampleMarks(): SampleMarks {
  return repositoryMarks ??= sampleMarksOf(readSampleJourney().files);
}

/** Sample content found in one file of a journey folder: example.com sources, a sample image, or sample texts. */
export type SampleLeftover = { file: string; kind: "source" | "image" | "text"; count: number };

/**
 * The sample content left in a journey's files (path inside the journey
 * folder → bytes; null for a file that could not be read): JSON with source
 * URLs at example.com, images with the bytes of a sample image, and JSON or
 * Ink with a text of the sample (sampleTextsOf, compared whole). `.md` notes
 * are not content and are skipped.
 */
export function sampleLeftovers(files: ReadonlyMap<string, Buffer | null>, marks: SampleMarks = sampleMarks()): SampleLeftover[] {
  const found: SampleLeftover[] = [];
  for (const [file, bytes] of [...files].sort(([a], [b]) => (a < b ? -1 : a > b ? 1 : 0))) {
    if (!bytes) continue;
    if (isServedJourneyFile(file)) {
      if (marks.imageHashes.has(sha256(bytes))) found.push({ file, kind: "image", count: 1 });
      continue;
    }
    if (!file.endsWith(".json") && !file.endsWith(".ink")) continue;
    const text = bytes.toString("utf8");
    const sources = file.endsWith(".json") ? exampleUrlCount(text) : 0;
    if (sources) found.push({ file, kind: "source", count: sources });
    // Every occurrence counts, also of sharedTextKeys' strings: the marks never contain shared phrasing.
    const texts = sampleTextsOfAll(file, text).filter((item) => marks.texts.has(item)).length;
    if (texts) found.push({ file, kind: "text", count: texts });
  }
  return found;
}

/** Like sampleTextsOf, for a journey's file: every candidate text, whatever its key, so that moved sample texts are found too. */
function sampleTextsOfAll(file: string, text: string): string[] {
  if (file.endsWith(".ink")) return sampleTextsOf(file, text);
  const texts: string[] = [];
  const visit = (value: unknown) => {
    if (typeof value === "string") texts.push(value);
    else if (Array.isArray(value)) value.forEach(visit);
    else if (value && typeof value === "object") Object.values(value).forEach(visit);
  };
  visit(JSON.parse(text));
  return texts;
}

/** The files of a journey folder on disk for sampleLeftovers (`folder` absolute; dot entries skipped). */
export function journeyFolderFiles(folder: string): Map<string, Buffer | null> {
  return new Map(existsSync(folder) ? listFiles(folder).map((file): [string, Buffer | null] => [file, readFileSync(path.join(folder, file))]) : []);
}

/**
 * One line per kind of leftover, in Japanese, for the readiness report and
 * journey:release: the number of files and occurrences, then the files inside
 * `folder` (the journey folder, relative to the repository) with their counts.
 * A fresh journey:new copy has about 20 files with leftovers.
 */
export function describeSampleLeftovers(folder: string, leftovers: readonly SampleLeftover[]): string[] {
  const kinds = [
    { kind: "source", label: "見本の出典（example.com）が残っています", unit: "件" },
    { kind: "image", label: "見本の画像のままです", unit: "" },
    { kind: "text", label: "見本の文章が残っています", unit: "か所" },
  ] as const;
  return kinds.flatMap(({ kind, label, unit }) => {
    const found = leftovers.filter((leftover) => leftover.kind === kind);
    if (!found.length) return [];
    const total = found.reduce((sum, leftover) => sum + leftover.count, 0);
    const files = found.map((leftover) => unit ? `${leftover.file}（${leftover.count}）` : leftover.file).join("、");
    return [`${label}（${found.length}ファイル${unit ? `・計${total}${unit}` : ""}）: ${folder}/ の ${files}`];
  });
}

/**
 * The sample's settings that are not content (journey:readiness notes them,
 * without stopping a release: an author may choose the same currency and
 * budget): the cities' country code, the places' coordinates (at sea, within
 * one degree of 0,0) and the manifest's currency and starting budget.
 * scripts/sample-leftovers.test.ts checks them against the sample's files.
 */
export const SAMPLE_SETTINGS = { countryCode: "XX", maxCoordinate: 1, currencyCode: "EUR", initialBudget: 100 } as const;
