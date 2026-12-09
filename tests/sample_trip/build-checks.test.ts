import path from "node:path";
import { beforeAll, describe, expect, it } from "vitest";
import { SAMPLE_JOURNEY_DIRECTORY, SAMPLE_JOURNEY_ID } from "../../scripts/content-layout";
import { contentSourcesFromTree, loadContentSources, selectJourneys, type ContentSources } from "../../scripts/content-sources";
import { validateContent } from "../../scripts/content-validation";
import { changeEntryText, sampleEntry } from "../../scripts/sample-journey";

// content:build's checks of the stage-4 moments on the sample journey (fictional), with its files changed in memory:
// check 9's city clear (docs/17 stage 2c-3b: the epilogue's # on_done: clear, opened by a # then: <the epilogue>) reaches a
// then: at a moment only by that moment's real opening rule (2.3, 4.2), and the warnings of 2.5/2.6 read every moment, not
// only a landmark's visit.

const repository = path.resolve(".");
const prefix = `${SAMPLE_JOURNEY_DIRECTORY}/`;
const CITY_END = "cities/mihon/smp_mihon_city_end.ink";
const HOTEL = "cities/mihon/smp_mihon_hotel.ink";
let sample: ContentSources;

beforeAll(() => {
  sample = selectJourneys(loadContentSources(repository, { extraJourneyDirectories: [SAMPLE_JOURNEY_DIRECTORY] }), [SAMPLE_JOURNEY_ID]);
});

/** The sample's sources with some of its parts changed (a file inside the sample folder, or a data file's section `<file>#<section>`). */
function sampleWith(changes: Record<string, (text: string) => string>): ContentSources {
  const files = new Map(sample.tree.files);
  for (const [entry, change] of Object.entries(changes)) {
    const { file, section } = sampleEntry(entry);
    files.set(`${prefix}${file}`, Buffer.from(changeEntryText(files.get(`${prefix}${file}`)!.toString("utf8"), section, change)));
  }
  return contentSourcesFromTree({ ...sample.tree, files });
}
/**
 * The sample without its own `# then: smp_mihon_epilogue` lines (the city end's square, the hotel's next morning), and with the
 * given knots in the city end: their then: is the only way to the epilogue, whose # on_done: clear clears the city.
 */
const onlyStarter = (knots: string) => {
  const strip = (text: string) => text.split("\n").filter((line) => line.trim() !== "# then: smp_mihon_epilogue").join("\n");
  return { [HOTEL]: strip, [CITY_END]: (text: string) => `${strip(text)}\n${knots}` };
};
const talk = (at: string, extra = "") => `\n=== smp_mihon_zz_starter ===\n# scene\n# at: ${at}\n# priority: -1\n${extra}# then: smp_mihon_epilogue\n# sources: none\n# speaker: heroine\n「行こうか」\n-> END\n`;
const NO_WAY = /No way to clear city mihon/u;

describe("check 9: a then: <the epilogue> at a stage-4 moment (3.3, 3.9 (d); docs/17 stage 2c-3b)", () => {
  it("stops a then: <the epilogue> only at a moment that never opens: a counter without admission, a trip that goes nowhere", () => {
    expect(() => validateContent(sampleWith(onlyStarter(talk("ticket mihon_clock_tower"))))).toThrow(NO_WAY);
    expect(() => validateContent(sampleWith(onlyStarter(talk("trip walk from mihon_library to mihon_library"))))).toThrow(NO_WAY);
    // The hotel's moment and a trip on a route of its mode come again whenever the player rests or travels.
    expect(() => validateContent(sampleWith(onlyStarter(talk("hotel"))))).not.toThrow();
    expect(() => validateContent(sampleWith(onlyStarter(talk("trip walk from mihon_library"))))).not.toThrow();
  });

  it("reaches an arrival's scene whose condition holds as the city starts (the arrival's moment opens as the city is reached; docs/17 1-3)", () => {
    expect(() => validateContent(sampleWith(onlyStarter(talk("arrive mihon"))))).not.toThrow();
    // The arrival comes once, as the city starts: a condition that only later play makes true never holds there.
    expect(() => validateContent(sampleWith(
      onlyStarter(talk("arrive mihon", "# when: seen smp_mihon_main_clock_tower_battle\n"))))).toThrow(NO_WAY);
  });
});

describe("a date's # hint: (2026-11-13)", () => {
  const TOWER = "cities/mihon/smp_mihon_clock_tower.ink";
  const DATE = "smp_mihon_date_tower_square";

  it("goes into the date's hintJa, and stops one written in the catalog too", () => {
    expect(validateContent(sample).dates.find((date) => date.id === DATE)?.hintJa).toBe("時計塔の番人と話したあとで");
    // The catalog's entry is the date's registration block (docs/16 stage 4c-2).
    const twice = sampleWith({ [TOWER]: (text) => text.replace(`::: date ${DATE}\n`, `::: date ${DATE}\nhint: もう一つ\n`) });
    expect(() => validateContent(twice)).toThrow(`The hint of date ${DATE} is written twice`);
  });

  it("stops a hint at the head of a scene that is not a date, and warns for a date without a when", () => {
    expect(() => validateContent(sampleWith({ "cities/mihon/smp_mihon_market.ink": (text) =>
      text.replace("=== smp_mihon_special_b_market ===\n# scene\n", "=== smp_mihon_special_b_market ===\n# scene\n# hint: 朝市のあとで\n") })))
      .toThrow("# hint: is a date's head tag; smp_mihon_special_b_market is a scene");
    const withoutWhen = validateContent(sampleWith({ [TOWER]: (text) => text.replace("# when: count mihon_stories >= 1\n", "") }));
    expect(withoutWhen.warnings).toContainEqual({ kind: "scene-tag", message: expect.stringContaining(`鍵の札が出ないデートです：${DATE}`) });
  });
});

describe("the warnings of every moment (2.5, 2.6)", () => {
  it("names a moment that never opens, and the sample's -1 of two files at the finale's scene (they run in file name order)", () => {
    const knot = (name: string, at: string) => `\n=== ${name} ===\n# scene\n# at: ${at}\n# priority: -1\n# sources: none\n# speaker: heroine\n「うん」\n-> END\n`;
    const result = validateContent(sampleWith({ [CITY_END]: (text) => `${text}${knot("smp_mihon_zz_arrive", "arrive mihon")}` +
      `${knot("smp_mihon_zz_trip", "trip walk from mihon_library to mihon_library")}` }));
    const notes = result.warnings.filter((warning) => warning.kind === "scene-tag").map((warning) => warning.message);
    // A city's arrival opens whenever a scene is written at it (docs/17 1-3): no city needs an arrival story for it.
    expect(notes.some((note) => note.startsWith("smp_mihon_zz_arrive:"))).toBe(false);
    expect(notes).toContainEqual(expect.stringMatching(/^smp_mihon_zz_trip: # at: trip walk from mihon_library to mihon_library never runs/u));
    expect(result.warnings).toContainEqual({ kind: "same-priority",
      message: expect.stringContaining("smp_mihon_finale_sweets, smp_mihon_bookmark_stall have priority -1 at scene smp_mihon_finale_battle") });
  });
});

describe("check 10: a scene that always moves elsewhere before a step the game needs (3.3, A12)", () => {
  const detour = (at: string, extra = "", to = "mihon_library") => `\n=== smp_mihon_zz_detour ===\n# scene\n# at: ${at}\n# priority: -1\n# repeat: always\n${extra}` +
    `# then: move ${to}\n# sources: none\n# speaker: heroine\n「寄り道しよう」\n-> END\n`;
  const LOOP = /An endless then: loop: smp_mihon_zz_detour/u;
  const loopNotes = (sources: ContentSources) => validateContent(sources).warnings.filter((warning) => warning.kind === "then-loop").map((warning) => warning.message);

  it("stops one before the finale's scene (the city could never be cleared), and with a condition warns", () => {
    const FINALE = "scene smp_mihon_finale_battle";
    expect(() => validateContent(sampleWith({ [CITY_END]: (text) => `${text}${detour(FINALE)}` }))).toThrow(/before the scene smp_mihon_finale_battle/u);
    expect(() => validateContent(sampleWith({ [CITY_END]: (text) => `${text}${detour(FINALE)}` }))).toThrow(LOOP);
    expect(loopNotes(sampleWith({ [CITY_END]: (text) => `${text}${detour(FINALE, "# when: time day\n")}` })))
      .toContainEqual(expect.stringMatching(/^A then: loop left only conditionally: smp_mihon_zz_detour/u));
  });

  it("stops one on the way home of 「休む」 on foot; by bicycle (the player may walk home instead) it warns", () => {
    expect(() => validateContent(sampleWith({ [CITY_END]: (text) => `${text}${detour("trip walk to mihon_hotel", "", "mihon_market")}` }))).toThrow(/before the night/u);
    // Only from the library: the next 「休む」 leaves the market, where it does not run (the night comes).
    const fromLibrary = detour("trip walk from mihon_library to mihon_hotel", "", "mihon_market");
    expect(() => validateContent(sampleWith({ [CITY_END]: (text) => `${text}${fromLibrary}` }))).not.toThrow();
    // …unless another such scene runs there and moves the party back: library, market, library, … the night never comes.
    const fromMarket = detour("trip walk from mihon_market to mihon_hotel", "", "mihon_library").replace("smp_mihon_zz_detour", "smp_mihon_zz_back");
    expect(() => validateContent(sampleWith({ [CITY_END]: (text) => `${text}${fromLibrary}${fromMarket}` }))).toThrow(/smp_mihon_zz_back .*before the night/u);
    expect(loopNotes(sampleWith({ [CITY_END]: (text) => `${text}${detour("trip rental_bicycle to mihon_hotel")}` })))
      .toContainEqual(expect.stringMatching(/^A then: loop that may not end: smp_mihon_zz_detour/u));
  });
});

describe("A10 after a then: (3.3 check 6, 2.3)", () => {
  const TOWER_FILE = "cities/mihon/smp_mihon_clock_tower.ink";
  /** The first ride's scene with a head `# when: money >= 8`, both choices spending (「このままで行こう」 -8), and a head then: or not. */
  const ride = (head: string) => (text: string) => text
    .replace("# when: not rides rental_bicycle >= 1\n", `# when: money >= 8\n${head}`)
    .replace("* [「このままで行こう」 # option: as_is]\n", "* [「このままで行こう」 # option: as_is]\n    # money: -8\n");

  it("stops a choice point the head's money floor no longer guarantees once its head then: is decided", () => {
    expect(() => validateContent(sampleWith({ [TOWER_FILE]: ride("") }))).not.toThrow();
    expect(() => validateContent(sampleWith({ [TOWER_FILE]: ride("# then: move mihon_market\n") })))
      .toThrow(/No choice can be chosen at a choice point of .*smp_mihon_first_bicycle/u);
  });
});

describe("A10 and a then: move (3.3 check 6, 2.3, 4.2)", () => {
  it("stops a choice point whose only free choice is a then: move (it greys when no way home gets back in time)", () => {
    const TOWER_FILE = "cities/mihon/smp_mihon_clock_tower.ink";
    // The first ride's scene on the way home of 「休む」 on foot: 「直してもらおうか」 costs 50, 「このままで行こう」 moves on to the library.
    const ride = (then: string) => (text: string) => text
      .replace("# at: trip rental_bicycle from mihon_hotel\n", "# at: trip walk to mihon_hotel\n")
      .replace("# when: not rides rental_bicycle >= 1\n", "")
      .replace("* [「このままで行こう」 # option: as_is]\n", `* [「このままで行こう」 # option: as_is]\n${then}`);
    expect(() => validateContent(sampleWith({ [TOWER_FILE]: ride("") }))).not.toThrow();
    expect(() => validateContent(sampleWith({ [TOWER_FILE]: ride("    # then: move mihon_library\n") })))
      .toThrow(/No choice can be chosen at a choice point of .*smp_mihon_first_bicycle/u);
  });
});

describe("a question's reveal on its scene's observation photo (reveal:, 2026-11-11; docs/17 stages 2c-2, 3c-2)", () => {
  /** The clock tower's place file, with the landmark's scene's and the finale's scene's quiz blocks. */
  const TOWER = "cities/mihon/smp_mihon_clock_tower.ink";
  /** The coach stop's file: its quiz scene runs at the epilogue (no # observe:, no map event). */
  const COACH = "cities/mihon/smp_mihon_coach_stop.ink";
  /** The question's quiz block with this `reveal:` line first (an existing one replaced). */
  const withReveal = (questionId: string, reveal: string) => (text: string) => {
    const open = `::: quiz ${questionId}\n`;
    const start = text.indexOf(open) + open.length;
    const end = text.indexOf("\n:::\n", start);
    const body = text.slice(start, end).split("\n").filter((line) => !line.startsWith("reveal:")).join("\n");
    return `${text.slice(0, start)}reveal: ${reveal}\n${body}${text.slice(end)}`;
  };

  it("draws a map scene's reveal on its place's observation photo, and stops one of a scene with no photo or outside the photo, naming the file", () => {
    // The finale has no # observe:: its map event's place's observation (the clock tower's) pictures it.
    const finale = validateContent(sampleWith({ [TOWER]: withReveal("smp_mihon_finale_q1", "0.1 0.1 0.2 0.2") }));
    const towerPhoto = finale.tourism.landmarks.find((landmark) => landmark.id === "mihon_clock_tower")!.imageAssetId;
    expect(finale.scenes.scenes.find((scene) => scene.id === "smp_mihon_finale_battle")!.quiz![0])
      .toMatchObject({ id: "smp_mihon_finale_q1", revealImageAssetId: towerPhoto });
    expect(() => validateContent(sampleWith({ [COACH]: withReveal("smp_mihon_coach_b_q1", "0.1 0.1 0.2 0.2") })))
      .toThrow(/場面のクイズの写真の種明かしは、範囲（reveal:）と写真（reveal_photo:）を一緒に書きます：.*smp_mihon_coach_stop\.ink のクイズの欄（場面 smp_mihon_special_b_coach） の問い smp_mihon_coach_b_q1/u);
    expect(() => validateContent(sampleWith({ [TOWER]: withReveal("smp_mihon_clock_tower_q3", "0.5 0.5 0.6 0.2") })))
      .toThrow(/smp_mihon_clock_tower\.ink のクイズの欄（場面 smp_mihon_main_clock_tower_battle）[\s\S]*写真の種明かしの範囲（クイズの欄の reveal: x y 幅 高さ）が写真の外にはみ出しています/u);
  });
});
