import { taggedLines } from "./line-tag-text";

// content:build's check of where a `# translation:` is written (2026-11-15; src/content/tags.ts): on a `# letter:` line
// it is the Japanese shown under that line's English (frame-reader.ts). A choice is written in Japanese (docs/16 stage
// 4b-3: its English is in the story's English list), and any other line would drop it without a word, so both stop.
// Read statically from the Ink source (line-tag-text.ts), so a line in a branch no walk takes counts too. Light module
// (no content loading): unit tests use it directly. Japanese first, English after.

/**
 * Throws at the first `# translation:` of a choice, or of a line without a translation, with no line of text after it,
 * on a line without `# letter:`, or twice on one line.
 */
export function checkTranslationTags(source: string): void {
  const tags = taggedLines(source, ["translation", "letter"]);
  const letterLines = new Set(tags.filter((tag) => tag.key === "letter" && !tag.choice).map((tag) => tag.textLine));
  const translated = new Set<number>();
  for (const { key, value, line, knot, textLine, choice } of tags) {
    if (key !== "translation") continue;
    const where = `${knot ? `knot ${knot} の` : ""}${line}行目の「# translation:${value ? ` ${value}` : ""}」`;
    if (choice)
      throw new Error(`選択肢は日本語で書きます。選択肢に # translation: は書けません：${where}。訳を選択肢の文にし、英語版の英語は` +
        "台本の英語の表（en/stories/places/<ファイル名>.json）に書いてください（# translation: in a choice）。");
    if (!value)
      throw new Error(`訳がありません：${where}。# translation: <日本語の訳> と書いてください（# translation: without a translation）。`);
    if (textLine === null)
      throw new Error(`訳の札の後に行がありません：${where}。訳は、# letter: の行のすぐ上か同じ行に書いてください` +
        "（# translation: without a line）。");
    if (!letterLines.has(textLine))
      throw new Error(`# translation: は、# letter: の行にだけ書けます：${where}。ほかの行の訳は画面に出ません。` +
        `紙に書いた英文の訳は、同じ行に # letter: を書いてください（# translation: on line ${textLine}, which is not a # letter: line）。`);
    if (translated.has(textLine))
      throw new Error(`1つの行に # translation: が2つあります：${where}。1つにしてください（Duplicate translation tag on line ${textLine}）。`);
    translated.add(textLine);
  }
}
