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

  it("reads a block into its entry, with the city of its folder, and notes the knot right below it", () => {
    const text = [
      "::: landmark cairo_citadel",
      "name: シタデル",
      "scene: eg_cairo_citadel_battle",
      "clues: eg_a eg_b",
      "observation: true",
      ":::",
      "",
      "::: clue eg_a",
      "landmark: cairo_citadel",
      ":::",
      "// the landmark's scene",
      "=== eg_cairo_citadel_battle ===",
      "# scene",
      "Hello.",
    ].join("\n");
    const { source, registrations } = story(text);
    // The blocks leave blank lines: Ink's line numbers stay the file's.
    expect(source.split("\n").slice(0, 10).every((line) => line === "")).toBe(true);
    expect(registrations.map((block) => block.below)).toEqual([{ knot: "eg_cairo_citadel_battle" }, { knot: "eg_cairo_citadel_battle" }]);
    expect(entryOf(text)).toEqual({ cityId: "cairo", nameJa: "シタデル", sceneId: "eg_cairo_citadel_battle",
      clueIds: ["eg_a", "eg_b"], observation: true });
  });

  it("stops a landmark's order: and guide_story: (docs/17 stage 3b: the guide and observation are placed in its scene)", () => {
    for (const field of ["order: guide battle observe", "guide_story: eg_cairo_citadel_guide"])
      expect(() => entryOf(["::: landmark cairo_citadel", "name: シタデル", field, ":::"].join("\n")))
        .toThrow(`landmark の欄の「${field.split(":")[0]}:」はなくなりました（docs/17 段階3b）`);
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
      "# scene",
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
    // An episode's landmark is null when the block leaves it out (a city finale, which names its scene; docs/17 stage 2c-3a).
    expect(joinEntry(registrationKind("episode")!, "f", { kind: "city_finale", sceneId: "f_scene" }, undefined, "here"))
      .toMatchObject({ id: "f", landmarkId: null, requiredEpisodeIds: [], sceneId: "f_scene" });
  });

  it("writes an entry as a block that reads back into it, the rest for the data file", () => {
    const kind = registrationKind("date")!;
    const entry = { id: "eg_d", kind: "normal", chapterId: "cairo", titleJa: "川", storyId: "eg_d", minAffection: 0,
      when: { all: [{ episodeCompleted: "eg_e" }, { not: { couple: true } }] }, validationContexts: [{ romanceStage: 1, confessionReady: false }] };
    const { lines, rest } = registrationBlock(kind, "eg_d", entry, { cityId: "cairo", scene: "eg_d" });
    expect(lines).toEqual(["::: date eg_d", "kind: normal", "title: 川", "min_affection: 0", "when: episode eg_e", "when: not couple", ":::"]);
    expect(rest).toEqual({ id: "eg_d", validationContexts: entry.validationContexts });
    const read = entryOf([...lines, "=== eg_d ===", "# scene: date"].join("\n"));
    const { validationContexts: _contexts, id: _id, ...own } = entry;
    expect(read).toEqual({ ...own, storyId: "eg_d" });
  });

  it("writes a condition as text only when the text reads back into it", () => {
    expect(conditionText({ relationship: { axis: "trust", atLeast: 2 } })).toBe("rel trust >= 2");
    expect(conditionText({ not: { item: { id: "x", is: "held" } } })).toBe("not item x held");
    expect(conditionText({ any: [{ couple: true }] })).toBeUndefined();
  });
});
