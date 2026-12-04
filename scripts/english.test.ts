import { describe, expect, it } from "vitest";
import { compileInk } from "./ink-validation";
import { englishInkSource, inkUnits, logicShape, syncedEnglishFile } from "./english";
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
これは英語です。 # letter: card # translation: これは英語です。
`;

describe("the English version's stories", () => {
  it("reads a story's lines and text tags, a choice's words in its brackets", () => {
    expect(inkUnits(story)).toEqual({ lines: ["こんにちは、{heroine_name}。", "「はい」", "まだ", "よし", "これは英語です。"], tags: ["門の前"] });
  });

  it("puts the English in place, leaves out the translations and voices, and keeps the story's shape", () => {
    const table = new Map([["こんにちは、{heroine_name}。", "Hello, {heroine_name}."], ["「はい」", "\"Yes.\""], ["まだ", "Not yet."], ["門の前", "At the gate"]]);
    const { source } = englishInkSource(story, table);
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
    const { source } = englishInkSource(story, new Map([["よし", "Good."]]));
    expect(source).toContain("# ja: よし\n  Good. -> END");
    expect(logicShape(compileInk(source))).toBe(logicShape(compileInk(story)));
  });

  it("tells a translation that changes the story's logic", () => {
    const diverted = englishInkSource(story, new Map([["よし", "Good -> END"]])).source;
    expect(logicShape(compileInk(diverted))).not.toBe(logicShape(compileInk(story)));
    const branched = englishInkSource(story, new Map([["よし", "Good {heroine_name: a|b}"]])).source;
    expect(logicShape(compileInk(branched))).not.toBe(logicShape(compileInk(story)));
  });

  it("keeps the English of each text when the source changes, and the English of a text it lost as unused", () => {
    const synced = syncedEnglishFile(["新しい", "残る"], { schemaVersion: 1, lines: [{ ja: "残る", en: "Stays" }, { ja: "消えた", en: "Gone" }] });
    expect(synced).toEqual({ schemaVersion: 1, lines: [{ ja: "新しい", en: "" }, { ja: "残る", en: "Stays" }], unused: [{ ja: "消えた", en: "Gone" }] });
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
