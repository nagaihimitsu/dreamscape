import { describe, expect, it } from "vitest";
import { readScenarioBlocks } from "./quiz-blocks";
import { blockEntry, blockFieldName, joinEntry, registrationBlock, registrationKind } from "./registration-blocks";
import { conditionText } from "../src/content/condition-text";

const story = (text: string) => readScenarioBlocks(text, "cities/cairo/eg_cairo_citadel.ink");
const entryOf = (text: string, index = 0) => blockEntry(story(text).registrations[index], "cities/cairo/eg_cairo_citadel.ink",
  { cityId: "cairo" });

describe("registration blocks (docs/16 stage 4c-2)", () => {
  it("names a field by its JSON key without Ja and Id", () => {
    expect(["enemyNameJa", "requiredEpisodeIds", "imageAssetId", "clueIds", "minRomanceStage"].map(blockFieldName))
      .toEqual(["enemy_name", "required_episodes", "image_asset", "clues", "min_romance_stage"]);
  });

  it("reads a block into its entry, with the city of its folder", () => {
    const text = [
      "::: observation cairo_citadel",
      "name: シタデル",
      "clues: eg_a eg_b",
      ":::",
      "",
      "::: clue eg_a",
      "observation: cairo_citadel",
      ":::",
      "// the scene that opens the observation",
      "=== eg_cairo_citadel_battle ===",
      "# scene",
      "Hello.",
    ].join("\n");
    const { source, registrations } = story(text);
    // The blocks leave blank lines: Ink's line numbers stay the file's.
    expect(source.split("\n").slice(0, 8).every((line) => line === "")).toBe(true);
    expect(registrations.map((block) => [block.kind, block.id])).toEqual([["observation", "cairo_citadel"], ["clue", "eg_a"]]);
    // An observation names no scene (docs/17 stage 3c-2).
    expect(entryOf(text)).toEqual({ cityId: "cairo", nameJa: "シタデル", clueIds: ["eg_a", "eg_b"] });
    expect(entryOf(text, 1)).toEqual({ landmarkId: "cairo_citadel" });
  });

  it("stops a landmark block, an observation's scene: and observation:, and a clue's landmark: (docs/17 stage 3c-2)", () => {
    expect(() => story("::: landmark cairo_citadel\nname: シタデル\n:::\n")).toThrow("観光地の欄（::: landmark）は、観察の欄になりました（docs/17 段階3c-2）");
    for (const field of ["scene: eg_cairo_citadel_battle", "observation: false"])
      expect(() => entryOf(["::: observation cairo_citadel", "name: シタデル", field, ":::"].join("\n")))
        .toThrow(`observation の欄の「${field.split(":")[0]}:」はなくなりました（docs/17 段階3c-2）`);
    expect(() => entryOf("::: clue eg_a\nlandmark: cairo_citadel\n:::\n")).toThrow("clue の欄の「landmark:」はなくなりました（docs/17 段階3c-2）");
    // The order and the guide are written in the scene (docs/17 stage 3b): no field of an observation.
    for (const field of ["order: guide battle observe", "guide_story: eg_cairo_citadel_guide"])
      expect(() => entryOf(["::: observation cairo_citadel", "name: シタデル", field, ":::"].join("\n")))
        .toThrow(`知らない名前「${field.split(":")[0]}」`);
  });

  it("reads numbers, ID lists and text lists", () => {
    // Stage 4b: the date block (the one with conditions and a scene from the knot below) is gone.
    expect(entryOf("::: outfit eg_hat\ncostume: hat\nprice: 300\nterms: eg_a eg_b\n:::\n")).toEqual({ costume: "hat", price: 300, termIds: ["eg_a", "eg_b"] });
    expect(entryOf("::: item eg_x\nlines: 一行目\nlines: 二行目\n:::\n")).toEqual({ cityId: "cairo", linesJa: ["一行目", "二行目"] });
    expect(entryOf("::: term eg_t\nmentions:\n:::\n")).toEqual({ mentionsJa: [] });
  });

  it("stops at an unknown block, name or value", () => {
    expect(() => story("::: landmarks x\n:::\n")).toThrow("知らない欄です");
    // The episode block is gone (docs/17 stage 3c-1): its title is the scene's # title:, its map condition the scene's # when:.
    expect(() => story("::: episode eg_x\ntitle: 話\n:::\n")).toThrow("話の欄（::: episode）はなくなりました（docs/17 段階3c-1）");
    expect(() => entryOf("::: observation x\nphoto: a\n:::\n")).toThrow("知らない名前「photo」");
    // The date block is gone (docs/17 stage 4b): a date is a scene.
    expect(() => story("::: date eg_d\ntitle: 川\n:::\n")).toThrow("デートの欄（::: date）はなくなりました（docs/17 段階4b）");
    expect(() => entryOf("::: outfit x\nprice: two\n:::\n")).toThrow("「price:」は数です");
    expect(() => entryOf("::: observation x\nname: a\nname: b\n:::\n")).toThrow("「name:」が2つあります");
    expect(() => story("::: observation x\nname: a\n")).toThrow("「:::」で閉じていません");
  });

  it("joins a block and a data file's entry of one ID, and stops at a field written in both", () => {
    const kind = registrationKind("observation")!;
    expect(Object.keys(joinEntry(kind, "x", { nameJa: "名", cityId: "cairo" }, { id: "x", nameEn: "Name" }, "here")))
      .toEqual(["id", "cityId", "nameJa", "nameEn"]);
    expect(() => joinEntry(kind, "x", { nameJa: "名" }, { id: "x", nameJa: "別" }, "here")).toThrow("両方に書いてあります");
  });

  it("writes an entry as a block that reads back into it, the rest for the data file", () => {
    // An item (stage 4b: the date block that was the example is gone): the city of its folder is told, a value a line cannot hold
    // (a description of two lines) and a key the block does not have stay in the data file.
    const kind = registrationKind("item")!;
    const entry = { id: "eg_key", cityId: "cairo", nameJa: "鍵", descriptionJa: "二行の\n説明", linesJa: ["古い鍵だ", "まだ回る"], carry: "journey", extra: 1 };
    const { lines, rest } = registrationBlock(kind, "eg_key", entry, { cityId: "cairo" });
    expect(lines).toEqual(["::: item eg_key", "name: 鍵", "lines: 古い鍵だ", "lines: まだ回る", "carry: journey", ":::"]);
    expect(rest).toEqual({ id: "eg_key", descriptionJa: "二行の\n説明", extra: 1 });
    const { id: _id, descriptionJa: _description, extra: _extra, ...own } = entry;
    expect(entryOf([...lines, "=== eg_key_scene ===", "# scene"].join("\n"))).toEqual(own);
    // Numbers and IDs; nothing left for the data file.
    const outfit = registrationBlock(registrationKind("outfit")!, "eg_hat", { id: "eg_hat", costume: "hat", price: 300, termIds: ["eg_a", "eg_b"] });
    expect(outfit).toEqual({ lines: ["::: outfit eg_hat", "costume: hat", "price: 300", "terms: eg_a eg_b", ":::"], rest: {} });
    expect(entryOf([...outfit.lines, "=== eg_hat_scene ===", "# scene"].join("\n"))).toEqual({ costume: "hat", price: 300, termIds: ["eg_a", "eg_b"] });
  });

  it("writes a condition as text only when the text reads back into it", () => {
    expect(conditionText({ relationship: { axis: "trust", atLeast: 2 } })).toBe("rel trust >= 2");
    expect(conditionText({ not: { item: { id: "x", is: "held" } } })).toBe("not item x held");
    expect(conditionText({ any: [{ couple: true }] })).toBeUndefined();
  });
});
