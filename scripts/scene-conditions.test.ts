import { describe, expect, it } from "vitest";
import { condWalk, parseSceneConditions, readSceneConditions } from "./scene-conditions";

// A scene's cond("…") at content:build (unified event design stage 2a, decision 10).

describe("reading a scene's cond texts", () => {
  it("lists each literal text once, in the order written, and skips comments", () => {
    const source = `INCLUDE modules.ink\n-> DONE\n// cond("in a comment")\n/* cond("in a block") */\n{ cond("money >= 300"): rich }\n` +
      `* {cond("couple")} [A]\n* [B {cond("money >= 300"): x}]\n`;
    expect(readSceneConditions(source)).toEqual(["money >= 300", "couple"]);
    expect(readSceneConditions("INCLUDE modules.ink\n-> DONE\nHello.\n")).toEqual([]);
  });

  it("stops a cond without one literal text", () => {
    expect(() => readSceneConditions(`~ temp text = "couple"\n{ cond(text): yes }`)).toThrow("cond takes one condition written as text in quotes");
    expect(() => readSceneConditions(`INCLUDE modules.ink\n-> DONE\n\n{ cond("a" + "b"): yes }`)).toThrow("(line 4)");
  });

  it("reads each text as a condition, naming the text that is not one", () => {
    expect(parseSceneConditions(["rel affection >= 3", "not couple"]))
      .toEqual({ "rel affection >= 3": { relationship: { axis: "affection", atLeast: 3 } }, "not couple": { not: { couple: true } } });
    expect(() => parseSceneConditions(["money > 3"])).toThrow('cond("money > 3"): Write the condition part "money"');
    expect(() => parseSceneConditions(["flag smp_x y"])).toThrow('cond("flag smp_x y"): Write the condition part "flag"');
    expect(parseSceneConditions(["flag smp_x", "money >= 1"])).toEqual({ "flag smp_x": { flag: "smp_x" }, "money >= 1": { money: { atLeast: 1 } } });
  });
});

describe("walking the texts' values", () => {
  it("walks representative values: all false, all true and each text alone true", () => {
    const texts = ["a", "b", "c", "d", "e"];
    const { assignments } = condWalk(texts);
    expect(assignments).toHaveLength(texts.length + 2);
    for (const text of texts) expect(new Set(assignments.map((item) => item[text]))).toEqual(new Set([true, false]));
    expect(condWalk([]).assignments).toEqual([{}]);
    expect(condWalk(["a"]).assignments).toEqual([{ a: false }, { a: true }]);
  });
});
