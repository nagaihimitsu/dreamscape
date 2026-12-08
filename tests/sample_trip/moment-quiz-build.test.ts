import path from "node:path";
import { beforeAll, describe, expect, it } from "vitest";
import { SAMPLE_JOURNEY_DIRECTORY, SAMPLE_JOURNEY_ID } from "../../scripts/content-layout";
import { contentSourcesFromTree, loadContentSources, selectJourneys, type ContentSources } from "../../scripts/content-sources";
import { validateContent } from "../../scripts/content-validation";
import { inspectJourneyReadiness, journeyReadinessInput } from "../../scripts/journey-readiness";
import { changeEntryText, sampleEntry } from "../../scripts/sample-journey";

// content:build's reading of a quiz placed at a moment, on the sample journey (fictional), with its files changed in memory: a
// `# scene` with its person, its quiz and its reasoning quiz (docs/17 stage 2c-1; it was a battle's knot with # at:, 時点のクイズ).
// A battle's knot with # at: stops now; the scene's # when: is read as an inserted scene's (an unknown clue stops; a calendar part
// in a journey without one and a clue nothing gives are warned of), and guarantees its cond("…") on every path.

const repository = path.resolve(".");
const prefix = `${SAMPLE_JOURNEY_DIRECTORY}/`;
const STOP = "cities/mihon/smp_mihon_coach_stop.ink";
const TOWER = "cities/mihon/smp_mihon_clock_tower.ink";
const QUIZ = "smp_mihon_special_b_coach";
const BELL = "smp_obs_mihon_coach_bell";
const HEAD = `=== ${QUIZ} ===\n# scene\n# title: 三時に出た馬車\n# at: epilogue mihon\n# priority: -3\n`;
let sample: ContentSources;

beforeAll(() => {
  sample = selectJourneys(loadContentSources(repository, { extraJourneyDirectories: [SAMPLE_JOURNEY_DIRECTORY] }), [SAMPLE_JOURNEY_ID]);
});

/** The sample's sources with some of its parts changed (a file inside the sample folder, or a data file's section `<file>#<section>`). */
function sampleWith(changes: Record<string, (text: string) => string>): ContentSources {
  const files = new Map(sample.tree.files);
  for (const [entry, change] of Object.entries(changes)) {
    const { file, section } = sampleEntry(entry);
    const text = files.get(`${prefix}${file}`)!.toString("utf8");
    const changed = changeEntryText(text, section, change);
    expect(changed, `${entry} did not change`).not.toBe(text);
    files.set(`${prefix}${file}`, Buffer.from(changed));
  }
  return contentSourcesFromTree({ ...sample.tree, files });
}
/** The quiz scene's head with `from` replaced by `to`. */
const head = (from: string, to: string) => ({ [STOP]: (text: string) => text.replace(HEAD, HEAD.replace(from, to)) });

describe("a quiz scene at a moment, as content:build reads it", () => {
  it("lists it as a scene of its moment, with its person, quiz and reasoning quiz, and no battle", () => {
    const content = validateContent(sample);
    const quiz = content.scenes.scenes.find((scene) => scene.id === QUIZ)!;
    expect(quiz).toMatchObject({ kind: "scene", at: [{ epilogue: "mihon" }], priority: -3, repeat: "once", when: { clue: BELL },
      people: ["smp_mihon_yona"], reasoning: { kind: "contradiction", correctClueIds: [BELL] } });
    expect(quiz.quiz?.length).toBeGreaterThan(0);
    // Its # when: is not a map condition, and no battle of the catalog is it.
    expect(JSON.stringify(content.catalogOverrides["progression/journey.json"])).not.toContain(BELL);
    const battles = (content.catalogOverrides["battles/catalog.json"] as { battles: { id: string }[] }).battles;
    expect(battles.map((battle) => battle.id)).not.toContain(QUIZ);
  });

  it("stops a battle's knot placed at a moment (a quiz placed at a moment is a # scene)", () => {
    const tower = { [TOWER]: (text: string) => text.replace("=== smp_mihon_main_clock_tower ===\n# scene: battle\n",
      "=== smp_mihon_main_clock_tower ===\n# scene: battle\n# at: epilogue mihon\n# priority: -4\n") };
    expect(() => validateContent(sampleWith(tower))).toThrow(/A main part's knot takes no # at:[\s\S]*a quiz placed at a moment is a # scene/u);
  });

  it("stops an unknown clue in its condition, and walks a cond(\"clue …\") its # when: guarantees as true", () => {
    expect(() => validateContent(sampleWith({ [STOP]: (text) => text.replace(`# when: clue ${BELL}`, "# when: clue smp_no_such_clue") })))
      .toThrow("smp_no_such_clue");
    // The else branch calls a helper whose only choice needs the clue: walked, it would stop (no choice can be chosen).
    const cond = `{ cond("clue ${BELL}"):\n    # speaker: heroine\n    鐘の話、覚えてる\n- else:\n    -> smp_mihon_zz_bell ->\n}\n`;
    const helper = `\n=== smp_mihon_zz_bell ===\n* [鐘の話をする # option: tell_bell]\n    # requires: clue ${BELL}\n    # speaker: heroine\n    鐘で出るんだって\n- ->->\n`;
    const line = "# speaker: smp_mihon_yona\nまずは、この停留所のことから\n";
    const withCond = (text: string) => `${text.replace(line, `${cond}${line}`)}${helper}`;
    expect(() => validateContent(sampleWith({ [STOP]: withCond }))).not.toThrow();
    expect(() => validateContent(sampleWith({ [STOP]: (text) => withCond(text).replace(`# when: clue ${BELL}\n`, "") })))
      .toThrow("No choice can be chosen at a choice point");
  });

  it("needs no sources of its own outside the sample: its questions and clues carry them (B4)", () => {
    // The sample is exempt from B4 anyway; the production journeys' quiz scenes (the Egypt and Delhi ones) build without # sources:.
    expect(() => validateContent(sample)).not.toThrow();
  });
});

describe("its warnings (4.2)", () => {
  const kinds = (sources: ContentSources, kind: string) => validateContent(sources).warnings.filter((warning) => warning.kind === kind).map((warning) => warning.message);

  it("warns of its # when: as of an inserted scene's: a calendar part in a journey without a calendar never holds", () => {
    expect(kinds(sample, "never-offered").filter((message) => message.includes(QUIZ))).toEqual([]);
    const weekday = sampleWith(head("# priority: -3\n", "# priority: -3\n# when: weekday 5\n"));
    expect(kinds(weekday, "never-offered").filter((message) => message.includes(QUIZ))).toEqual([expect.stringContaining("weekday")]);
  });

  it("warns of a condition reading a clue no scene gives and no observation finds; a reasoning quiz's case evidence is never unfindable", () => {
    expect(kinds(sample, "unfindable-clue")).toEqual([]);
    // Without the bell talk's # clue:, nothing records the clue: the scene's # when: never holds (a warning, not stopped).
    const notes = kinds(sampleWith({ [TOWER]: (text) => text.replace(`    # clue: ${BELL}\n`, "") }), "unfindable-clue");
    expect(notes).toEqual([expect.stringMatching(new RegExp(`${QUIZ}[\\s\\S]*${BELL}`, "u"))]);
  });
});

describe("the journey report", () => {
  it("counts the conversation clues, and none of a landmark without an observation as observation-only", () => {
    const line = validateContent(sample).journeyContents.find((item) => item.id === SAMPLE_JOURNEY_ID)!;
    expect(line.counts).toEqual(expect.arrayContaining([["clues", 12], ["observation-only clues", 5], ["conversation clues", 1]]));
  });
});

describe("journey:readiness", () => {
  it("finds nothing missing in the sample's city (its landmark without a quiz keeps the reasoning's clues)", () => {
    const input = journeyReadinessInput(sample, SAMPLE_JOURNEY_ID);
    expect(inspectJourneyReadiness(input).cities.flatMap((city) => city.issues)).toEqual([]);
  });
});
