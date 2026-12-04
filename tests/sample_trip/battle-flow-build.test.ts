import path from "node:path";
import { beforeAll, describe, expect, it } from "vitest";
import { SAMPLE_JOURNEY_DIRECTORY, SAMPLE_JOURNEY_ID } from "../../scripts/content-layout";
import { contentSourcesFromTree, loadContentSources, selectJourneys, type ContentSources } from "../../scripts/content-sources";
import { validateContent } from "../../scripts/content-validation";
import { changeEntryText, sampleEntry } from "../../scripts/sample-journey";

// content:build's checks of a battle's one flow (the unified event design, stage 5, 3.3), on the sample journey's
// battles (fictional) changed in memory: every path asks the quiz blocks 1..n once in order (A16), a special battle stops at
// -> reasoning -> after quiz(roundIndex) on every path and never only comes back there, the conversation may have choices
// (A15 lifted), and the flow's helper knots and modules.ink are where the game reads them.

const repository = path.resolve(".");
const prefix = `${SAMPLE_JOURNEY_DIRECTORY}/`;
const TOWER = "cities/mihon/smp_mihon_clock_tower.ink";
const MARKET = "cities/mihon/smp_mihon_market.ink";
/** The market's special battle as a one-scene file (a form content:build still accepts), made in memory by oneSceneMarket. */
const MARKET_FILE = "stories/battles/smp_mihon_special_b_market.ink";
const CATALOG = "cities/mihon/mihon.data.json#battles/catalog.json";
let sample: ContentSources;

beforeAll(() => {
  sample = selectJourneys(loadContentSources(repository, { extraJourneyDirectories: [SAMPLE_JOURNEY_DIRECTORY] }), [SAMPLE_JOURNEY_ID]);
});

/** The sample's sources with some of its parts changed (a file inside the sample folder, or a data file's section `<file>#<section>`). */
function sampleWith(changes: Record<string, (text: string) => string>, added: Record<string, string> = {}): ContentSources {
  const files = new Map(sample.tree.files);
  for (const [entry, change] of Object.entries(changes)) {
    const { file, section } = sampleEntry(entry);
    const before = files.get(`${prefix}${file}`)!.toString("utf8");
    const after = changeEntryText(before, section, change);
    expect(after, `${entry} unchanged`).not.toBe(before);
    files.set(`${prefix}${file}`, Buffer.from(after));
  }
  for (const [file, text] of Object.entries(added)) files.set(`${prefix}${file}`, Buffer.from(text));
  return contentSourcesFromTree({ ...sample.tree, files });
}
/** The text with one exact part replaced (the part must be there once). */
const swap = (before: string, after: string) => (text: string) => {
  expect(text.split(before).length, `"${before}" once`).toBe(2);
  return text.replace(before, after);
};
/** The quiz block of this question (`::: quiz <id>` to its `:::`), as the sample's Ink writes it. */
const block = (text: string, id: string) => {
  const start = text.indexOf(`::: quiz ${id}\n`);
  expect(start, `block ${id}`).toBeGreaterThanOrEqual(0);
  return text.slice(start, text.indexOf("\n:::\n", start) + 4);
};
/** The text with the quiz block of this question put between `before` and `after`. */
const aroundBlock = (id: string, before: string, after = "") => (text: string) => swap(block(text, id), `${before}${block(text, id)}${after}`)(text);
/** A quiz block of a new question (`id`), for a knot it does not belong in. */
const looseBlock = (id: string) => `::: quiz ${id}\ndifficulty: easy\nquestion: 問い\nanswer: 一\nanswer: 二\nanswer: 三\ncorrect: 1\nhint: ヒント\nright: 正しい\nwrong: 違う\n:::\n`;
const battleEntry = (id: string, change: (battle: Record<string, unknown>) => void) => (text: string) => {
  const catalog = JSON.parse(text) as { battles: Record<string, unknown>[] };
  change(catalog.battles.find((battle) => battle.id === id)!);
  return JSON.stringify(catalog);
};
/**
 * The sample with the market's special battle as a one-scene file (MARKET_FILE): `top`, then the knot's lines (without its
 * # scene:) and its helper knots, changed by `change`; the catalog points at the file, and the place file keeps its guide only.
 */
function oneSceneMarket(top: string, change: (text: string) => string = (text) => text): ContentSources {
  const place = sample.tree.files.get(`${prefix}${MARKET}`)!.toString("utf8");
  const start = place.indexOf("=== smp_mihon_special_b_market ===\n");
  const body = place.slice(start).split("\n").slice(1).filter((line) => !/^\s*#\s*scene\s*:/u.test(line)).join("\n");
  return sampleWith({ [MARKET]: (text) => text.slice(0, start),
    [CATALOG]: battleEntry("smp_mihon_special_b_market", (battle) => { battle.storyId = "battles/smp_mihon_special_b_market"; }) },
  { [MARKET_FILE]: change(`${top}${body}`) });
}

describe("a battle's one flow (stage 5)", () => {
  it("builds the sample's four battles and walks every quiz answer and reasoning action", () => {
    const result = validateContent(sample);
    expect(result.battleScenarios).toBeGreaterThan(40);
  });

  it("stops a path that leaves a quiz block out or asks one twice (A16)", () => {
    // One branch that leaves a block out is enough to stop: a later block comes next, or the flow ends before the last.
    expect(() => validateContent(sampleWith({ [TOWER]: aroundBlock("smp_mihon_clock_tower_q2", "{ quiz_correct:\n", "\n}") })))
      .toThrow(/calls quiz\(3\) where quiz\(2\) comes next: ask the knot's quiz blocks 1\.\.3 once each, in order \(A16\)/u);
    expect(() => validateContent(sampleWith({ [TOWER]: aroundBlock("smp_mihon_clock_tower_q3", "{ quiz_correct:\n", "\n}") })))
      .toThrow(/ends after quiz\(2\): every path asks the knot's quiz blocks 1\.\.3 once each/u);
    // A flow that goes back over a block asks it again.
    expect(() => validateContent(sampleWith({ [TOWER]: aroundBlock("smp_mihon_clock_tower_q3", "- (third)\n",
      "\n{ not quiz_correct && battle_score == 0: -> third }") })))
      .toThrow(/calls quiz\(3\) where quiz\(4\) comes next/u);
  });

  it("stops a reasoning stop elsewhere than its catalog says, in a battle without reasoning, or missing on a path", () => {
    expect(() => validateContent(sampleWith({ [CATALOG]: battleEntry("smp_mihon_special_b_market", (battle) => {
      (battle.reasoning as { roundIndex: number }).roundIndex = 2;
    }) }))).toThrow(/meets -> reasoning -> after quiz\(1\): battles\/catalog\.json puts it after quiz\(2\) and before quiz\(3\)/u);
    expect(() => validateContent(sampleWith({ [TOWER]: aroundBlock("smp_mihon_clock_tower_q2", "-> reasoning ->\n") })))
      .toThrow(/-> reasoning -> in .*: the battle has no reasoning in battles\/catalog\.json/u);
    expect(() => validateContent(sampleWith({ [MARKET]: swap("- (stop)\n-> reasoning ->\n", "- (stop)\n") })))
      .toThrow(/calls quiz\(2\) before -> reasoning ->: battles\/catalog\.json puts the reasoning before question 2/u);
  });

  it("stops a flow that never ends from its stop point (-> stop after the right evidence too), and lets a wrong evidence go on (decision 35)", () => {
    expect(() => validateContent(sampleWith({ [MARKET]: swap("……これ、わたしのことじゃない。でも、まだ答えは聞いてないわよ\n",
      "……これ、わたしのことじゃない。でも、まだ答えは聞いてないわよ\n-> stop\n") })))
      .toThrow(/never ends from the reasoning stop: every way on from there comes back to it/u);
    // The author decides: without -> stop a wrong evidence goes on to the next question (the score is the quizzes' only).
    const goesOn = sampleWith({ [MARKET]: swap("この資料じゃ足りないみたい。時間を計る道具が書いてあるものを探そう\n    -> stop\n",
      "この資料じゃ足りないみたい。時間を計る道具が書いてあるものを探そう\n") });
    expect(() => validateContent(goesOn)).not.toThrow();
  });

  it("lets the conversation have choices and their tags (A15 lifted), walked with the quizzes", () => {
    const withChoice = sampleWith({ [TOWER]: aroundBlock("smp_mihon_clock_tower_q1",
      "* [「どうして直したいの？」 # option: ask_why]\n    # rel: trust +1\n    # speaker: enemy\n    「止まったままだと、番人の仕事がない気がして」\n" +
      "* [「先に言い伝えを」 # option: legend_first]\n- \n") });
    const result = validateContent(withChoice);
    expect(result.scenes.scenes.find((scene) => scene.id === "smp_mihon_main_clock_tower")!.options).toEqual([
      { id: "ask_why", knot: "smp_mihon_main_clock_tower", rel: { trust: 1 } }, { id: "legend_first", knot: "smp_mihon_main_clock_tower" }]);
    // A choice without # option: (no effects) in a special battle's knot: walked with the battle's calls answered.
    expect(() => validateContent(sampleWith({ [MARKET]: aroundBlock("smp_mihon_market_b_q1", "* [「へえ」]\n    「へえ」\n* [「なるほど」]\n    「なるほど」\n- \n") }))).not.toThrow();
    // A one-scene battle's choices too (the market's battle as a one-scene file).
    const inFile = validateContent(oneSceneMarket("INCLUDE modules.ink\n", aroundBlock("smp_mihon_market_b_q1", "+ [「パンの話を」 # option: bread]\n    # rel: affection +1\n- \n")));
    expect(inFile.scenes.scenes.find((scene) => scene.id === "smp_mihon_special_b_market")!.options).toEqual([{ id: "bread", knot: "smp_mihon_special_b_market", rel: { affection: 1 } }]);
    // Every choice needs something (here: an item it gives) at a choice point no head guarantees: A10 stops it.
    expect(() => validateContent(sampleWith({ [TOWER]: aroundBlock("smp_mihon_clock_tower_q1",
      "* [「これを」 # option: give_bookmark]\n    # give: smp_mihon_three_bookmark heroine\n- \n") })))
      .toThrow(/No choice can be chosen at a choice point of .*smp_mihon_main_clock_tower/u);
  });

  it("finds the flow's helper knots and the game's calls where the game reads them", () => {
    expect(() => validateContent(sampleWith({ [MARKET]: (text) => text.replaceAll("smp_mihon_special_b_market_claim", "smp_mihon_special_b_market_statement") })))
      .toThrow(/The claim of the special battle smp_mihon_special_b_market is the helper knot smp_mihon_special_b_market_claim/u);
    expect(() => validateContent(sampleWith({ [MARKET]: swap("=== smp_mihon_special_b_market_claim ===\n",
      "=== smp_mihon_special_b_market_claim ===\n* [「えっ」 # option: huh]\n- \n") })))
      .toThrow(/The helper knot smp_mihon_special_b_market_claim reaches a choice \("「えっ」"\), read on its own as the clue book reads it/u);
    // A choice it reaches through a knot it calls, or a call of the game's (the stop point moved into the claim), stops it too.
    expect(() => validateContent(sampleWith({ [MARKET]: (text) => swap("時計が止まってから、この街では誰も時間を守らなくなった。一人残らず、よ！\n",
      "時計が止まってから、この街では誰も時間を守らなくなった。一人残らず、よ！\n-> smp_claim_more ->\n")(text) +
      "\n=== smp_claim_more ===\n# speaker: enemy\n「どう思う？」\n* [「そうかも」 # option: maybe]\n* [「本当に？」 # option: really]\n- ->->\n" }))).toThrow(/smp_mihon_special_b_market_claim reaches a choice \("「そうかも」"\)/u);
    // A quiz block belongs to its battle's knot: none in a helper knot.
    expect(() => validateContent(sampleWith({ [MARKET]: swap("=== smp_mihon_special_b_market_press ===\n",
      `=== smp_mihon_special_b_market_press ===\n${looseBlock("smp_mihon_market_b_extra")}`) })))
      .toThrow(/knot smp_mihon_special_b_market_press を指す相手がいません（Quiz block outside a battle）/u);
    // A plain choice (no # option:) in the claim stops it the same way.
    expect(() => validateContent(sampleWith({ [MARKET]: swap("=== smp_mihon_special_b_market_claim ===\n",
      "=== smp_mihon_special_b_market_claim ===\n* [「えっ」]\n- \n") })))
      .toThrow(/The helper knot smp_mihon_special_b_market_claim reaches a choice \("「えっ」"\), read on its own as the clue book reads it/u);
    // A one-scene battle file with its own VAR lines in place of INCLUDE modules.ink has no quiz to call; a place file starts with the include.
    expect(() => validateContent(oneSceneMarket("VAR player_name = \"\"\nVAR heroine_name = \"\"\n"))).toThrow(/quiz/u);
    expect(() => validateContent(sampleWith({ [MARKET]: swap("INCLUDE modules.ink\n", "VAR player_name = \"\"\nVAR heroine_name = \"\"\n") })))
      .toThrow(/A place file starts with the two lines "INCLUDE modules\.ink" and "-> DONE"/u);
    // A quiz block outside a battle has nothing to answer it, and the game's call is the block's only form.
    expect(() => validateContent(sampleWith({ [TOWER]: swap("見て、あの歯車。止まってるのに、油でぴかぴかだ\n",
      `見て、あの歯車。止まってるのに、油でぴかぴかだ\n${looseBlock("smp_mihon_gear_question")}`) })))
      .toThrow(/を指す相手がいません（Quiz block outside a battle）: .*smp_mihon_clock_tower\.ink:\d+/u);
    expect(() => validateContent(sampleWith({ [TOWER]: swap("見て、あの歯車。止まってるのに、油でぴかぴかだ\n", "見て、あの歯車。止まってるのに、油でぴかぴかだ\n-> quiz(1) ->\n") })))
      .toThrow(/`-> quiz\(n\) ->` は書けません/u);
  });

  it("reads the helper knots alone with every condition, quiz result, score and memory, as the clue book may read them", () => {
    const claimLine = "時計が止まってから、この街では誰も時間を守らなくなった。一人残らず、よ！\n";
    const pressHead = "=== smp_mihon_special_b_market_press ===\n";
    const more = () => "\n=== smp_market_more ===\n# speaker: enemy\n「どう思う？」\n* [「そうかも」 # option: maybe]\n* [「本当に？」 # option: really]\n- ->->\n";
    // A choice reached only under a condition (here: the bookmark held), only after a right answer, or only with a score.
    expect(() => validateContent(sampleWith({ [MARKET]: (text) => swap(pressHead,
      `${pressHead}{ cond("item smp_mihon_three_bookmark held"): -> smp_market_more -> }\n`)(text) + more() })))
      .toThrow(/The helper knot smp_mihon_special_b_market_press reaches a choice \("「そうかも」"\)/u);
    expect(() => validateContent(sampleWith({ [MARKET]: (text) => swap(claimLine, `${claimLine}{ quiz_correct: -> smp_market_more -> }\n`)(text) + more() })))
      .toThrow(/The helper knot smp_mihon_special_b_market_claim reaches a choice \("「そうかも」"\)/u);
    expect(() => validateContent(sampleWith({ [MARKET]: (text) => swap(claimLine, `${claimLine}{ battle_score >= 1: -> smp_market_more -> }\n`)(text) + more() })))
      .toThrow(/The helper knot smp_mihon_special_b_market_claim reaches a choice \("「そうかも」"\)/u);
    // has_memory read as in the game: in the flow and in the claim it builds; a choice reached only with the memory stops.
    const memory = { "journey.data.json#romance/presentation.json": (text: string) => {
      const presentation = JSON.parse(text) as { memories?: Record<string, unknown> };
      presentation.memories = { ...presentation.memories, smp_mihon_test_memory: { titleJa: "検証の思い出", descriptionJa: "検証専用" } };
      return JSON.stringify(presentation);
    } };
    // A place file's top is its two lines: the declaration goes in a knot (Ink reads it anywhere).
    const external = swap("=== smp_mihon_special_b_market_claim ===\n", "=== smp_mihon_special_b_market_claim ===\nEXTERNAL has_memory(memory_id)\n");
    const remembered = '{ has_memory("smp_mihon_test_memory"): 「あのときの話ね」 }\n';
    expect(() => validateContent(sampleWith({ ...memory, [MARKET]: (text) => swap(claimLine, `${claimLine}${remembered}`)(
      aroundBlock("smp_mihon_market_b_q1", remembered)(external(text))) }))).not.toThrow();
    expect(() => validateContent(sampleWith({ ...memory, [MARKET]: (text) => swap(claimLine,
      `${claimLine}{ has_memory("smp_mihon_test_memory"): -> smp_market_more -> }\n`)(external(text)) + more() })))
      .toThrow(/The helper knot smp_mihon_special_b_market_claim reaches a choice \("「そうかも」"\)/u);
    // ...and one reached only without it.
    expect(() => validateContent(sampleWith({ ...memory, [MARKET]: (text) => swap(claimLine,
      `${claimLine}{ not has_memory("smp_mihon_test_memory"): -> smp_market_more -> }\n`)(external(text)) + more() })))
      .toThrow(/The helper knot smp_mihon_special_b_market_claim reaches a choice \("「そうかも」"\)/u);
  });
});
