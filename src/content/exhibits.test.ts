import { describe, expect, it } from "vitest";
import { Story } from "inkjs";
import { Compiler } from "inkjs/compiler/Compiler";
import { exhibitSchema, readExhibitFocus } from "./exhibits";
import { parseStoryTags } from "./tags";
import { readStoryFrame, type StoryFrame } from "../story/frame-reader";
import { storyFrameSchema } from "../story/runtime";

// 旅の展示室 (2026-12-13 user decision): a line's `# exhibit:` with its `# exhibit_focus: x y 幅 高さ`, read from the line's tags
// and staged on the line it is written on.
const context = { backgroundIds: ["street"], emotionIds: ["neutral"], exhibitIds: ["smp_exhibit_stone"], photoIds: ["smp_photo"] };

describe("an exhibit", () => {
  const exhibit = { id: "smp_exhibit_stone", nameJa: "扉石", placeJa: "時計塔の扉の上", descriptionJa: ["石の板です。"], imageId: "smp_img_stone" };
  const source = { publisher: "見本（架空）", title: "見本の設定（架空）", url: "https://example.com/dreamscape-sample", checkedAt: "2026-12-13",
    claimType: "legend", claimJa: "見本用の架空の言い伝え。" };

  it("may give the sources of its description, in the tourism catalogs' shape, or none", () => {
    expect(exhibitSchema.safeParse(exhibit).success).toBe(true);
    expect(exhibitSchema.safeParse({ ...exhibit, sources: [source] }).success).toBe(true);
    for (const sources of [[], [{ ...source, url: "example.com" }], [{ ...source, claimType: "rumor" }], [{ ...source, checkedAt: "13 Dec" }]])
      expect(exhibitSchema.safeParse({ ...exhibit, sources }).success, JSON.stringify(sources)).toBe(false);
  });
});

describe("# exhibit_focus:'s four numbers", () => {
  it("are a part of the picture, as fractions of its width and height", () => {
    expect(readExhibitFocus("0.1 0.2 0.3 0.4")).toEqual({ x: 0.1, y: 0.2, width: 0.3, height: 0.4 });
    expect(readExhibitFocus(" 0  0   1 1 ")).toEqual({ x: 0, y: 0, width: 1, height: 1 });
  });

  it("are refused when they are not four numbers, or the part leaves the picture", () => {
    for (const value of ["", "0.1 0.2 0.3", "0.1 0.2 0.3 0.4 0.5", "a b c d", "0.1 0.2 0.3 NaN"])
      expect(() => readExhibitFocus(value), value).toThrow("x y 幅 高さ の4つの数");
    for (const value of ["-0.1 0.2 0.3 0.4", "0.8 0.2 0.3 0.4", "0.1 0.7 0.3 0.4", "0.1 0.2 0 0.4"])
      expect(() => readExhibitFocus(value), value).toThrow("写真の外");
  });
});

describe("a line's # exhibit:", () => {
  it("reads the exhibit with the part it points at", () => {
    expect(parseStoryTags(["exhibit: smp_exhibit_stone"], context)).toEqual({ exhibit: { id: "smp_exhibit_stone" } });
    expect(parseStoryTags(["exhibit_focus: 0.1 0.2 0.3 0.4", "exhibit: smp_exhibit_stone"], context))
      .toEqual({ exhibit: { id: "smp_exhibit_stone", focus: { x: 0.1, y: 0.2, width: 0.3, height: 0.4 } } });
  });

  it("refuses an exhibit not registered, a malformed ID, two on a line, and a focus with no exhibit", () => {
    expect(() => parseStoryTags(["exhibit: smp_exhibit_gone"], context)).toThrow("Unknown exhibit: smp_exhibit_gone");
    expect(() => parseStoryTags(["exhibit: Stone"], context)).toThrow("Invalid exhibit tag");
    expect(() => parseStoryTags(["exhibit: smp_exhibit_stone", "exhibit: smp_exhibit_stone"], context)).toThrow("Duplicate exhibit tag");
    expect(() => parseStoryTags(["exhibit_focus: 0.1 0.2 0.3 0.4"], context)).toThrow("without # exhibit:");
    expect(() => parseStoryTags(["exhibit: smp_exhibit_stone", "exhibit_focus: 0.1 0.2 0.3 0.4", "exhibit_focus: 0 0 1 1"], context))
      .toThrow("Duplicate exhibit_focus tag");
  });

  it("is on the lines it is written on only (kept while a choice follows), saved with the frame, and puts a large photo of its line small", () => {
    const source = "# exhibit: smp_exhibit_stone # exhibit_focus: 0.1 0.2 0.3 0.4\n石の板がある。\n" +
      "# exhibit: smp_exhibit_stone\n# photo: smp_photo\n文字が彫ってある。\n* [見る]\n- (next)\n* [戻る]\n-\n広場に戻る。\n-> END\n";
    const compiled = new Compiler(source).Compile().ToJson();
    if (typeof compiled !== "string") throw new Error("Test Ink did not compile");
    const story = new Story(compiled);
    const frames: StoryFrame[] = [];
    let previous: StoryFrame | undefined;
    for (let step = 0; step < 5; step++) {
      previous = readStoryFrame(story, context, previous, [], "street").frame;
      frames.push(storyFrameSchema.parse(JSON.parse(JSON.stringify(previous))));
      if (previous.choices.length) story.ChooseChoiceIndex(0);
      if (previous.ended) break;
    }
    expect(frames.map((frame) => [frame.text, frame.exhibit])).toEqual([
      ["石の板がある。", { id: "smp_exhibit_stone", focus: { x: 0.1, y: 0.2, width: 0.3, height: 0.4 } }],
      ["文字が彫ってある。", { id: "smp_exhibit_stone" }],
      ["文字が彫ってある。", { id: "smp_exhibit_stone" }],
      ["広場に戻る。", undefined],
    ]);
    expect(frames[1].photo).toEqual({ imageId: "smp_photo", show: "small" });
  });
});
