import { describe, expect, it } from "vitest";
import { choiceOption, parseDone, readHead, readPlaceFile, reachableKnots } from "./place-files";
import { compileInk } from "./ink-validation";
import { MODULES_FILE, MODULES_INK } from "./modules-ink";

// The place files of the unified event design, stage 3a (3.1): the file's top, the knots' heads,
// the choices' effect tags read statically, and what stops the build (A1, A2, A6, A7).

const top = "INCLUDE modules.ink\n-> DONE\n";
const talk = (head: string, body = "「こんにちは」\n-> END\n") => `${top}\n=== smp_x_talk ===\n# scene\n${head}${body}`;

describe("place files", () => {
  it("reads a knot's head, blanks it (line numbers kept) and compiles with the game's modules.ink", () => {
    const source = talk("# at: place x_tower\n# priority: +2\n# when: flag smp_x_flag\n# person: smp_x_lili\n# on_done: money -1\n# on_done: item smp_x_card\n# sources: none\n");
    const file = readPlaceFile("places/smp_x_tower", source);
    expect(file.source.split("\n")).toHaveLength(source.split("\n").length);
    expect(file.source).not.toContain("# at:");
    const head = readHead(file.knots[0])!;
    expect(head).toMatchObject({ kind: "scene", at: [{ place: "x_tower" }], priority: 2, when: { flag: "smp_x_flag" }, people: ["smp_x_lili"],
      done: { money: -1, items: ["smp_x_card"] }, sources: "none" });
    expect(() => compileInk(file.source, "places/smp_x_tower.ink", { [MODULES_FILE]: MODULES_INK })).not.toThrow();
  });

  it.each([
    ["VAR x = 1\n" + top + "=== a ===\n# scene\nx\n-> END\n", "starts with the two lines"],
    [`${top}VAR x = 1\n=== a ===\n# scene\nx\n-> END\n`, "declares no VAR"],
    [talk("# at: place x\n# priority: -1\n", "line\n# priority: -2\n-> END\n"), "Head tag outside the head"],
    [talk("# at: place x\n# priority: -1\n", "line\n# rel: affection +1\n-> END\n"), "An effect tag follows a choice"],
    [talk("# at: place x\n# priority: -1\n", "= stitch\nline\n-> END\n"), "A stitch right after the head"],
    [talk("# at: place x # speaker: narrator\n# priority: -1\n"), "Write each head tag on its own line"],
  ])("refuses a malformed place file (%#)", (source, message) => {
    expect(() => readPlaceFile("places/smp_x_tower", source)).toThrow(message);
  });

  it("reads the effect tags on the lines right after a choice, keyed by # option:", () => {
    const file = readPlaceFile("places/smp_x_tower", talk("# at: place x\n# priority: +1\n",
      "* [どうぞ # option: give]\n    # give: smp_x_card heroine\n    # rel: affection +1, trust -1\n    # rel: affection +1\n" +
      "    # money: -300\n    # money: +100\n    # set: smp_x_flag\n    # speaker: heroine\n    「ありがとう」\n    -> END\n" +
      "* [Later. # option: later]\n    # later\n    -> END\n* [Just look.]\n    -> END\n"));
    const [give, later, plain] = file.knots[0].choices.map((choice) => choiceOption(choice));
    expect(give).toEqual({ id: "give", knot: "smp_x_talk", give: { item: "smp_x_card", to: "heroine" },
      rel: { affection: 2, trust: -1 }, money: -200, set: ["smp_x_flag"] });
    expect(later).toEqual({ id: "later", knot: "smp_x_talk", later: true });
    expect(plain).toBeUndefined();
  });

  it("reads # item: on the lines after a choice (2026-11-27), one ID each, any number of lines", () => {
    const file = readPlaceFile("places/smp_x_tower", talk("# at: place x\n# priority: +1\n",
      "* [Pay. # option: pay]\n    # item: smp_x_card\n    # item: smp_x_note\n    # money: -300\n    「どうぞ」\n    -> END\n"));
    expect(choiceOption(file.knots[0].choices[0])).toEqual({ id: "pay", knot: "smp_x_talk", items: ["smp_x_card", "smp_x_note"], money: -300 });
    const two = readPlaceFile("places/smp_x_tower", talk("# at: place x\n# priority: +1\n", "* [Pay. # option: pay]\n    # item: smp_a smp_b\n    -> END\n"));
    expect(() => choiceOption(two.knots[0].choices[0])).toThrow("# item: takes an ID");
    const bare = readPlaceFile("places/smp_x_tower", talk("# at: place x\n# priority: +1\n", "* [Pay.]\n    # item: smp_x_card\n    -> END\n"));
    expect(() => choiceOption(bare.knots[0].choices[0])).toThrow("needs # option:");
  });

  it("reads # clue: on the lines after a choice and # on_done: clue in a head (2026-11-18), one ID each, any number of lines", () => {
    const file = readPlaceFile("places/smp_x_tower", talk("# at: place x\n# priority: +1\n# on_done: clue smp_x_clue_heard\n# on_done: clue smp_x_clue_two\n",
      "* [Ask. # option: ask]\n    # clue: smp_x_clue_heard\n    # clue: smp_x_clue_two\n    # set: smp_x_flag\n    「駅の話です」\n    -> END\n" +
      "* [Nod. # option: nod]\n    -> END\n"));
    const [ask, nod] = file.knots[0].choices.map((choice) => choiceOption(choice));
    expect(ask).toEqual({ id: "ask", knot: "smp_x_talk", set: ["smp_x_flag"], clues: ["smp_x_clue_heard", "smp_x_clue_two"] });
    // A choice without effects gives no option (and no clues key: the scene's fingerprint does not change).
    expect(nod).toEqual({ id: "nod", knot: "smp_x_talk" });
    expect(readHead(file.knots[0])?.done).toEqual({ clues: ["smp_x_clue_heard", "smp_x_clue_two"] });
    expect(parseDone(["set smp_x_flag"])).not.toHaveProperty("clues");
    expect(() => parseDone(["clue"])).toThrow("# on_done: clue takes one ID");
    expect(() => parseDone(["clue a b"])).toThrow("# on_done: clue takes one ID");
    expect(() => parseDone(["clue Bad-Id"])).toThrow("# on_done: clue takes an ID");
    expect(() => parseDone(["hint x"])).toThrow("(item, use, set, clue, rel, money, count or clear)");
    // An effect tag on an ordinary line stops (A7); a clue on a choice needs its # option: (A6); the value is one ID.
    expect(() => readPlaceFile("places/smp_x_tower", talk("# at: place x\n# priority: +1\n", "「駅の話」\n# clue: smp_x_clue_heard\n-> END\n")))
      .toThrow("An effect tag follows a choice");
    const bare = readPlaceFile("places/smp_x_tower", talk("# at: place x\n# priority: +1\n", "* [Ask.]\n    # clue: smp_x_clue_heard\n    -> END\n"));
    expect(() => choiceOption(bare.knots[0].choices[0])).toThrow("needs # option:");
    const two = readPlaceFile("places/smp_x_tower", talk("# at: place x\n# priority: +1\n", "* [Ask. # option: ask]\n    # clue: smp_a smp_b\n    -> END\n"));
    expect(() => choiceOption(two.knots[0].choices[0])).toThrow("# clue: takes an ID");
  });

  it.each([
    ["    # money: 1.5\n", "with its sign"],
    ["    # rel: charm +1\n", "# rel: takes"],
  ])("refuses a choice tag's malformed number: %j", (tag, message) => {
    const file = readPlaceFile("places/smp_x_tower", talk("# at: place x\n# priority: +1\n", `* [A # option: a]\n${tag}    x\n    -> END\n`));
    expect(() => choiceOption(file.knots[0].choices[0])).toThrow(message);
  });

  it("needs # option: on a choice with effects (A6)", () => {
    const noId = readPlaceFile("places/smp_x_tower", talk("# at: place x\n# priority: +1\n", "* [A]\n    # rel: spark +1\n    x\n    -> END\n"));
    expect(() => choiceOption(noId.knots[0].choices[0])).toThrow("needs # option:");
  });

  it("follows diverts to helper knots and refuses a target that is no knot, stitch or label (A2)", () => {
    const file = readPlaceFile("places/smp_x_tower", `${top}\n=== smp_x_date ===\n# scene\nhi\n-> smp_x_aside ->\n-> tea\n= tea\ntea\n- (stop) -> END\n\n=== smp_x_aside ===\nx\n->->\n`);
    expect(reachableKnots(file, "smp_x_date").map((knot) => knot.name)).toEqual(["smp_x_date", "smp_x_aside"]);
    const variable = readPlaceFile("places/smp_x_tower", `${top}\n=== smp_x_a ===\n# scene\n# at: place x\n# priority: +1\n-> somewhere_var\n`);
    expect(() => reachableKnots(variable, "smp_x_a")).toThrow("A divert goes to no knot, stitch or label");
  });

  it("reads every moment and its positions, refuses a position its moment lacks (A2), and reads # on_done:", () => {
    const head = (lines: string) => readHead(readPlaceFile("places/smp_x_tower", talk(lines)).knots[0]);
    // Several moments in one head. The guide's own scene and `after guide` are gone (docs/17 stage 3b: a guide is a plain knot its
    // landmark's scene calls); a visit, `visit any` and `after battle` are gone (stage 3c-2: a map event opens its scene's moment, the
    // scenes after it are numbered; `place <place>` is any moment at the place).
    expect(head("# at: place x\n# at: scene smp_x_tower\n# priority: +1\n")).toMatchObject({ at: [{ place: "x" }, { scene: "smp_x_tower" }], priority: 1 });
    expect(() => head("# at: scene x\n# priority: after guide\n")).toThrow("# priority: after guide is gone");
    const oldGuide = `${top}\n=== smp_x_guide ===\n# scene: guide\n塔だ。\n-> END\n`;
    expect(() => readHead(readPlaceFile("places/smp_x_tower", oldGuide).knots[0])).toThrow("# scene: guide is gone");
    expect(() => head("# at: visit x\n# priority: +1\n")).toThrow("# at: visit is gone");
    expect(() => head("# at: visit any\n# priority: -1\n")).toThrow("# at: visit is gone");
    expect(() => head("# at: scene x\n# priority: after battle\n")).toThrow("# priority: after battle is gone");
    // Stage 4 opens the other moments of 2.3 and their positions; a position a moment lacks stops (A2). Tour stages 2b, 3: a tour's step.
    // docs/17 stage 4b: a date is a scene the map starts; the scenes around it are at that scene, after it by a positive number.
    expect(() => head("# at: date smp_x_date\n# priority: -1\n")).toThrow("# at: date は使えません");
    expect(() => head("# at: scene smp_x_date\n# priority: after date\n")).toThrow("# priority: after date は使えません");
    expect(head("# at: hotel\n# at: hotel x_hotel\n# priority: -1\n")).toMatchObject({ at: [{ hotel: "any" }, { hotel: "x_hotel" }] });
    expect(head("# at: trip walk from x_a to x_b\n# priority: -1\n")).toMatchObject({ at: [{ trip: "walk", from: "x_a", to: "x_b" }] });
    expect(head("# at: arrive x\n# at: scene smp_x_finale\n# at: depart x\n# at: ticket x_gate\n# priority: -1\n")?.at)
      .toEqual([{ arrive: "x" }, { scene: "smp_x_finale" }, { depart: "x" }, { ticket: "x_gate" }]);
    // docs/17 stages 2c-3a, 2c-3b: the finale and the epilogue are scenes, and the scenes around them are at those scenes.
    expect(() => head("# at: finale x\n# priority: -1\n")).toThrow("write # at: scene <the finale's scene>");
    expect(() => head("# at: epilogue x\n# priority: -1\n")).toThrow("write # at: scene <the epilogue's scene>");
    // An arrival's scenes come before its city-name logo by a negative number, after it by a positive one (docs/17 stage 1-3).
    expect(head("# at: arrive x\n# priority: +1\n")).toMatchObject({ at: [{ arrive: "x" }], priority: 1 });
    expect(() => head("# at: arrive x\n# priority: after logo\n")).toThrow("# priority: takes a whole number (");
    const oldArrival = `${top}\n=== smp_x_arrival ===\n# scene: arrival\n「着いたね」\n-> END\n`;
    expect(() => readHead(readPlaceFile("places/smp_x_hotel", oldArrival).knots[0])).toThrow("# scene: arrival is now a bare # scene with # at: arrive <city>");
    expect(() => head("# at: hotel\n# priority: after date\n")).toThrow("# priority: after date は使えません");
    expect(() => head("# at: trip walk\n# priority: +1\n")).toThrow("has no positive priority");
    expect(head("# at: tour x_tour first\n# priority: -1\n")).toMatchObject({ at: [{ tour: "x_tour", step: "first" }], priority: -1 });
    // A leg's narration and in-car talk are numbered scenes before its move (docs/17 stage 1-3): no `after leg`.
    expect(() => head("# at: tour x_tour first\n# priority: after leg\n")).toThrow("# priority: takes a whole number (");
    expect(() => head("# at: tour x_tour\n# priority: -1\n")).toThrow("# at: takes");
    expect(() => head("# at: somewhere x\n# priority: -1\n")).toThrow("# at: takes");
    expect(parseDone(["money -300", "rel affection +1", "use smp_x_card", "set smp_x_flag"]))
      .toEqual({ money: -300, rel: { affection: 1 }, use: ["smp_x_card"], set: ["smp_x_flag"] });
    expect(() => parseDone(["ap +13"])).toThrow("# on_done: ap は使えません");
    expect(() => parseDone(["reward x"])).toThrow("# on_done: reward は使えません");
  });

  it("reads a map scene's # hint: (2026-11-13; docs/17 stage 4b-1) in its head, and stops one on a scene with # at:", () => {
    const date = `${top}\n=== smp_x_date ===\n# scene\n# when: count x_stories >= 1\n# hint: 塔の話を聞いたあとで\n「こんにちは」\n-> END\n`;
    const file = readPlaceFile("places/smp_x_tower", date);
    expect(file.source).not.toContain("# hint:");
    expect(readHead(file.knots[0])).toMatchObject({ kind: "scene", at: [], hint: "塔の話を聞いたあとで" });
    expect(() => readHead(readPlaceFile("places/smp_x_tower", talk("# at: place x\n# priority: +1\n# hint: いつか\n")).knots[0]))
      .toThrow("# hint: は、地図から行く場面（# at: のない # scene）の頭の札です");
    expect(() => readPlaceFile("places/smp_x_tower", `${top}\n=== smp_x_date ===\n# scene\n# hint:\n「こんにちは」\n-> END\n`)).toThrow("Empty head tag");
    // docs/17 stage 4b: a date is a bare # scene.
    expect(() => readHead(readPlaceFile("places/smp_x_tower", date.replace("# scene\n", "# scene: date\n")).knots[0])).toThrow("# scene: date は使えません");
  });
});
