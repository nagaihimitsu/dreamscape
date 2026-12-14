import { describe, expect, it } from "vitest";
import { classifyContentFile } from "./content-layout";
import { compileInk } from "./ink-validation";
import { englishInkSource, inkUnits, knotShapes, logicShape, pairInk, pairJson, type EnglishLine } from "./english";
import { localizeWith } from "../src/i18n";
import { englishTextOf } from "../src/i18n/english-text";
import { fnvHash } from "../src/content/fingerprint";

const story = `VAR heroine_name = ""
=== k ===
# speaker: heroine
# voice: k_001
こんにちは、{heroine_name}。 # photo_caption: 門の前
* [「はい」 # option: yes]
  よし -> END
* [まだ # option: no]
  -> END
To the gate. # letter: card # translation: 門へ。
`;
// The English copy: the same story with its words in English (docs/16 stage 4d).
const english = story.replace("こんにちは、{heroine_name}。 # photo_caption: 門の前", "Hello, {heroine_name}. # photo_caption: At the gate")
  .replace("「はい」", "\"Yes.\"").replace("まだ", "Not yet.");
const lineOf = (source: string, text: string) => source.split("\n").findIndex((line) => line.includes(text));

describe("the English version's stories", () => {
  it("reads a story's lines and text tags, a choice's words in its brackets", () => {
    expect(inkUnits(story)).toEqual({ lines: ["こんにちは、{heroine_name}。", "「はい」", "よし", "まだ"], tags: ["門の前"] });
  });

  it("pairs a story with its English copy line by line, a line left in Japanese with nothing", () => {
    const pairing = pairInk(story, english);
    expect(pairing.lines.get(lineOf(story, "こんにちは"))).toEqual({ text: "Hello, {heroine_name}.", tags: ["At the gate"] });
    expect(pairing.lines.get(lineOf(story, "よし"))).toEqual({ text: "よし", tags: [] });
    expect(pairing.linePairs).toEqual([["こんにちは、{heroine_name}。", "Hello, {heroine_name}."], ["「はい」", "\"Yes.\""], ["まだ", "Not yet."]]);
    expect(pairing.textPairs).toEqual([["門の前", "At the gate"]]);
    expect(pairing.differing).toEqual([]);
  });

  it("puts the English in place, leaves out the translations and voices, and keeps the story's shape", () => {
    const { source } = englishInkSource(story, pairInk(story, english).lines);
    // A translated line keeps its Japanese as `# ja:` (「日本語訳あり」), a choice does not.
    expect(source).toContain("Hello, {heroine_name}. # photo_caption: At the gate # ja: こんにちは、{heroine_name}。");
    expect(source).toContain("* [\"Yes.\" # option: yes]");
    expect(source).toContain("* [Not yet. # option: no]");
    expect(source).not.toContain("translation");
    expect(source).not.toContain("voice");
    // Untranslated lines stay Japanese.
    expect(source).toContain("  よし -> END");
    expect(logicShape(compileInk(source))).toBe(logicShape(compileInk(story)));
  });

  it("puts the Japanese of a line with a divert on a tag line before it", () => {
    const { source } = englishInkSource(story, pairInk(story, story.replace("よし", "Good.")).lines);
    expect(source).toContain("# ja: よし\n  Good. -> END");
    expect(logicShape(compileInk(source))).toBe(logicShape(compileInk(story)));
  });

  it("leaves a knot in Japanese when its English differs in more than its words, and names it", () => {
    const pairing = pairInk(story, english.replace("# option: no", "# option: later"));
    expect(pairing.differing).toEqual(["k"]);
    expect(pairing.lines.size).toBe(0);
    expect(pairInk(story, english.replace("# speaker: heroine\n", "")).differing).toEqual(["k"]);
    expect(pairInk(story, `${english}=== gone ===\nBye.\n`).extra).toEqual(["gone"]);
    // The voices are the Japanese story's alone (npm run voice:tag writes them there): the English need not have them.
    const voiced = story.replace("  よし -> END", "  # voice: k_002\n  よし -> END # voice: k_003");
    expect(pairInk(voiced, english.replace("# voice: k_001\n", "")).differing).toEqual([]);
  });

  it("tells a translation that changes the story's logic, knot by knot", () => {
    const at = lineOf(story, "よし");
    const english = (text: string) => new Map<number, EnglishLine>([[at, { text, tags: [] }]]);
    const diverted = englishInkSource(story, english("Good -> END")).source;
    expect(logicShape(compileInk(diverted))).not.toBe(logicShape(compileInk(story)));
    const branched = compileInk(englishInkSource(story, english("Good {heroine_name: a|b}")).source);
    const shapes = knotShapes(branched);
    expect(shapes.get("k")).not.toBe(knotShapes(compileInk(story)).get("k"));
    expect(shapes.get("")).toBe(knotShapes(compileInk(story)).get(""));
  });

  it("pairs a block's fields by their place, an empty English for a reading", () => {
    const blocks = "::: term gt_ladies\nname: 女性車両\nreading: じょせいしゃりょう\nicon: train\n:::\n";
    const copy = "::: term gt_ladies\nname: Women-only car\nreading:\nicon: train\n:::\n";
    expect(pairInk(blocks, copy).textPairs).toEqual([["女性車両", "Women-only car"], ["じょせいしゃりょう", ""]]);
    expect(pairInk(blocks, copy.replace("icon: train", "icon: bus")).differing).toEqual(["::: term gt_ladies"]);
  });
});

describe("the English files", () => {
  it("are copies beside their source files, named with .en before the extension (docs/16 stage 4d)", () => {
    expect(classifyContentFile("cities/agra/gt_agra_taj_mahal.en.ink", "journey")).toEqual({ type: "english", source: "cities/agra/gt_agra_taj_mahal.ink" });
    expect(classifyContentFile("cities/agra/agra.data.en.json", "journey")).toEqual({ type: "english", source: "cities/agra/agra.data.json" });
    expect(classifyContentFile("manifest.en.json", "journey")).toEqual({ type: "english", source: "manifest.json" });
    expect(classifyContentFile("romance/progression.en.json", "core")).toEqual({ type: "english", source: "romance/progression.json" });
    // The lists of en/ are no longer read: content:build stops at them and names the copies.
    expect(classifyContentFile("en/manifest.json", "journey")).toEqual({ type: "unknown" });
  });
});

describe("the English of a data file", () => {
  it("pairs each Japanese text with the English at its place, a list's entries by their ID", () => {
    const japanese = { list: [{ id: "a", nameJa: "デリー", x: 1 }, { id: "b", nameJa: "アーグラ", x: 2 }], lines: ["一", "二"], note: "メモ" };
    const english = { list: [{ id: "b", nameJa: "Agra", x: 2 }, { id: "a", nameJa: "Delhi", x: 1 }], lines: ["One", "Two"], note: "メモ" };
    expect(pairJson(japanese, english)).toEqual({ pairs: [["デリー", "Delhi"], ["アーグラ", "Agra"], ["一", "One"], ["二", "Two"]], differing: [] });
  });

  it("leaves an entry in Japanese when its English differs in more than its words, or a list of another length", () => {
    const japanese = { list: [{ id: "a", nameJa: "デリー", x: 1 }], lines: ["一", "二"] };
    const english = { list: [{ id: "a", nameJa: "Delhi", x: 5 }], lines: ["One"] };
    expect(pairJson(japanese, english)).toEqual({ pairs: [], differing: ["list[a]", "lines"] });
  });

  it("pairs a copy of only the English texts and the IDs that place them as a whole copy", () => {
    const japanese = { list: [{ id: "a", nameJa: "デリー", x: 1 }, { id: "b", nameJa: "アーグラ", x: 2 }], rows: [{ n: 1, textJa: "一" }, { n: 2, textJa: "二" }], note: "メモ" };
    const english = { list: [{ id: "b", nameJa: "Agra" }], rows: [{}, { textJa: "Two" }] };
    expect(pairJson(japanese, english)).toEqual({ pairs: [["アーグラ", "Agra"], ["二", "Two"]], differing: [] });
  });
});

describe("the English of the data", () => {
  it("puts each text with English in place by its hash, an empty English too, and leaves the rest", () => {
    const data = { nameJa: "デリー", suffix: "さん", id: "delhi", list: ["ジャイプール"] };
    localizeWith({ [fnvHash("デリー")]: "Delhi", [fnvHash("さん")]: "" }, data);
    expect(data).toEqual({ nameJa: "Delhi", suffix: "", id: "delhi", list: ["ジャイプール"] });
  });

  it("gives a file the English of its own texts: putting it in English reads nothing else of the table", () => {
    const table = { [fnvHash("デリー")]: "Delhi", [fnvHash("さん")]: "", [fnvHash("アーグラ")]: "Agra", [fnvHash("delhi")]: "never" };
    const data = { nameJa: "デリー", suffix: "さん", id: "delhi", list: ["ジャイプール", { デリー: "x" }] };
    const own = englishTextOf(data, table);
    // Its texts with English (an empty one too), not its keys, texts without English or texts without Japanese.
    expect(own).toEqual({ [fnvHash("デリー")]: "Delhi", [fnvHash("さん")]: "" });
    expect(localizeWith(own, structuredClone(data))).toEqual(localizeWith(table, structuredClone(data)));
  });
});
