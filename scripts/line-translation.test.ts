import { describe, expect, it } from "vitest";
import { checkTranslationTags } from "./line-translation";

describe("where a # translation: is written", () => {
  it("takes one on a # letter: line", () => {
    expect(() => checkTranslationTags("=== k ===\nTo the gate. # letter: card # translation: 門へ。\n-> END\n")).not.toThrow();
  });

  it("stops one in a choice: a choice is written in Japanese (docs/16 stage 4b-3)", () => {
    expect(() => checkTranslationTags("=== k ===\n* [Look closer. # option: look # translation: 近くで見てみる。]\n    -> END\n"))
      .toThrow("選択肢に # translation: は書けません");
  });

  it("stops one on a line without # letter:, and two on one line", () => {
    expect(() => checkTranslationTags("=== k ===\nHello. # translation: こんにちは。\n-> END\n")).toThrow("# letter: の行にだけ書けます");
    expect(() => checkTranslationTags("=== k ===\nHi. # letter: card # translation: やあ。 # translation: こんにちは。\n-> END\n"))
      .toThrow("# translation: が2つあります");
  });
});
