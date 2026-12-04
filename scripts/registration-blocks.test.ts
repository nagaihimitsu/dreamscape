import { describe, expect, it } from "vitest";
import { readScenarioBlocks } from "./quiz-blocks";
import { blockEntry, blockFieldName, joinEntry, registrationBlock, registrationKind } from "./registration-blocks";
import { conditionText } from "../src/content/condition-text";

const story = (text: string) => readScenarioBlocks(text, "cities/cairo/eg_cairo_citadel.ink");
const entryOf = (text: string, index = 0) => blockEntry(story(text).registrations[index], "cities/cairo/eg_cairo_citadel.ink",
  { cityId: "cairo", storyId: "places/eg_cairo_citadel" });

describe("registration blocks (docs/16 stage 4c-2)", () => {
  it("names a field by its JSON key without Ja and Id", () => {
    expect(["enemyNameJa", "requiredEpisodeIds", "imageAssetId", "clueIds", "minRomanceStage"].map(blockFieldName))
      .toEqual(["enemy_name", "required_episodes", "image_asset", "clues", "min_romance_stage"]);
  });

  it("reads a block into its entry, with the city of its folder and the scene of the knot right below it", () => {
    const text = [
      "::: landmark cairo_citadel",
      "name: シタデル",
      "clues: eg_a eg_b",
      "order: guide battle observe",
      "observation: true",
      ":::",
      "",
      "::: clue eg_a",
      "landmark: cairo_citadel",
      ":::",
      "// the guide",
      "=== eg_cairo_citadel_guide ===",
      "# scene: guide",
      "Hello.",
    ].join("\n");
    const { source, registrations } = story(text);
    // The blocks leave blank lines: Ink's line numbers stay the file's.
    expect(source.split("\n").slice(0, 10).every((line) => line === "")).toBe(true);
    expect(registrations.map((block) => block.below)).toEqual([{ knot: "eg_cairo_citadel_guide", scene: "guide" }, { knot: "eg_cairo_citadel_guide", scene: "guide" }]);
    expect(entryOf(text)).toEqual({ cityId: "cairo", nameJa: "シタデル", guideStoryId: "places/eg_cairo_citadel.eg_cairo_citadel_guide",
      clueIds: ["eg_a", "eg_b"], order: ["guide", "battle", "observe"], observation: true });
  });

  it("reads numbers, conditions and text lists, and takes no scene from a knot of another kind", () => {
    const text = [
      "::: date eg_cairo_date_x",
      "title: 川の上",
      "min_affection: 2",
      "when: episode eg_cairo_main_a",
      "when: not flag eg_x",
      "until: city cairo",
      ":::",
      "=== eg_cairo_date_x ===",
      "# scene: talk",
    ].join("\n");
    expect(entryOf(text)).toEqual({ chapterId: "cairo", titleJa: "川の上", minAffection: 2,
      when: { all: [{ episodeCompleted: "eg_cairo_main_a" }, { not: { flag: "eg_x" } }] }, until: { cityCompleted: "cairo" } });
    expect(entryOf("::: item eg_x\nlines: 一行目\nlines: 二行目\n:::\n")).toEqual({ cityId: "cairo", linesJa: ["一行目", "二行目"] });
    expect(entryOf("::: term eg_t\nmentions:\n:::\n")).toEqual({ mentionsJa: [] });
  });

  it("stops at an unknown block, name or value", () => {
    expect(() => story("::: landmarks x\n:::\n")).toThrow("知らない欄です");
    expect(() => entryOf("::: landmark x\nphoto: a\n:::\n")).toThrow("知らない名前「photo」");
    expect(() => entryOf("::: date x\nmin_affection: two\n:::\n")).toThrow("「min_affection:」は数です");
    expect(() => entryOf("::: landmark x\nname: a\nname: b\n:::\n")).toThrow("「name:」が2つあります");
    expect(() => story("::: landmark x\nname: a\n")).toThrow("「:::」で閉じていません");
  });

  it("joins a block and a data file's entry of one ID, and stops at a field written in both", () => {
    const kind = registrationKind("landmark")!;
    expect(Object.keys(joinEntry(kind, "x", { nameJa: "名", cityId: "cairo" }, { id: "x", nameEn: "Name" }, "here")))
      .toEqual(["id", "cityId", "nameJa", "nameEn"]);
    expect(() => joinEntry(kind, "x", { nameJa: "名" }, { id: "x", nameJa: "別" }, "here")).toThrow("両方に書いてあります");
    // A battle's landmark is null when the block leaves it out (a city finale).
    expect(joinEntry(registrationKind("battle")!, "f", { titleJa: "終" }, undefined, "here")).toMatchObject({ id: "f", landmarkId: null });
  });

  it("writes an entry as a block that reads back into it, the rest for the data file", () => {
    const kind = registrationKind("date")!;
    const entry = { id: "eg_d", kind: "normal", chapterId: "cairo", titleJa: "川", storyId: "places/eg_cairo_citadel.eg_d", minAffection: 0,
      when: { all: [{ episodeCompleted: "eg_e" }, { not: { couple: true } }] }, validationContexts: [{ romanceStage: 1, confessionReady: false }] };
    const { lines, rest } = registrationBlock(kind, "eg_d", entry, { cityId: "cairo", scene: "places/eg_cairo_citadel.eg_d" });
    expect(lines).toEqual(["::: date eg_d", "kind: normal", "title: 川", "min_affection: 0", "when: episode eg_e", "when: not couple", ":::"]);
    expect(rest).toEqual({ id: "eg_d", validationContexts: entry.validationContexts });
    const read = entryOf([...lines, "=== eg_d ===", "# scene: date"].join("\n"));
    const { validationContexts: _contexts, id: _id, ...own } = entry;
    expect(read).toEqual({ ...own, storyId: "places/eg_cairo_citadel.eg_d" });
  });

  it("writes a condition as text only when the text reads back into it", () => {
    expect(conditionText({ relationship: { axis: "trust", atLeast: 2 } })).toBe("rel trust >= 2");
    expect(conditionText({ not: { item: { id: "x", is: "held" } } })).toBe("not item x held");
    expect(conditionText({ any: [{ couple: true }] })).toBeUndefined();
  });
});
