import { afterEach, beforeEach, describe, expect, it } from "vitest";
import { mkdtemp, readFile, rm, writeFile } from "node:fs/promises";
import { tmpdir } from "node:os";
import path from "node:path";
import { Story } from "inkjs";
import { buildContent } from "../../scripts/content-pipeline";
import { cityDateSceneIds, landmarkSceneId } from "../dev/scenario-builders";
import { prepareContentFixture, remakeContentFixture, sceneStory, storySourceFile } from "./test-fixtures";
// Read-only data comes from the generated mirror; fixture edits use changeCatalogEntry.
import cityData from "./generated/content/cities/milano.json";
import travelData from "./generated/content/travel/milano.json";

type Built = Awaited<ReturnType<typeof buildContent>>;
/** Milan's finale: its map scene whose `# then:` opens the epilogue, the scene that clears the city (docs/17 stages 2c-3b, 3c-1). */
function milanFinale(result: Built) {
  const milan = result.scenes.scenes.filter((scene) => scene.cityId === cityData.id);
  const epilogue = milan.find((scene) => scene.done.clear)!;
  return milan.find((scene) => scene.then && "scene" in scene.then && scene.then.scene === epilogue.id)!;
}

let fixture: string;
beforeEach(async () => {
  fixture = await mkdtemp(path.join(tmpdir(), "dreamscape-city-content-"));
  await prepareContentFixture(fixture, { journeys: ["milano"] });
});
afterEach(async () => {
  await rm(fixture, { recursive: true, force: true });
});

describe("Milan city content", () => {
  it("keeps four regular stops, separate special locations, and the five-question finale", async () => {
    const result = await buildContent(fixture, false);
    expect(
      result.tourism.landmarks.filter((landmark) => landmark.cityId === cityData.id).map((landmark) => landmark.id).sort(),
    ).toEqual([...cityData.landmarkIdsPlanned].sort());
    // A landmark's scene (its map scene; docs/17 stages 2c-2, 3c-2): the regular stops have a quiz, the specials a reasoning quiz too.
    const sceneOf = (landmarkId: string) => result.scenes.scenes.find((scene) => scene.id === landmarkSceneId(landmarkId))!;
    const visited = result.tourism.landmarks.filter((landmark) => landmark.cityId === cityData.id && landmarkSceneId(landmark.id));
    const stops = visited.filter((landmark) => !sceneOf(landmark.id).reasoning);
    expect(stops.map((landmark) => landmark.id).sort()).toEqual([
      "milano_castello_sforzesco", "milano_duomo", "milano_galleria_vittorio_emanuele_ii", "milano_last_supper",
    ]);
    const specialStops = visited.filter((landmark) => sceneOf(landmark.id).reasoning).map((landmark) => {
      expect(sceneOf(landmark.id).quiz).toHaveLength(3);
      return landmark.id;
    });
    expect(specialStops.sort()).toEqual(["milano_brera_case", "milano_la_scala_case"]);
    const normalQuestions = stops.flatMap((landmark) => {
      const questions = sceneOf(landmark.id).quiz ?? [];
      expect(questions).toHaveLength(3);
      // The rewritten quiz set chooses difficulty per question instead of
      // requiring the previous easy/medium/hard sequence for every stop.
      expect(new Set(questions.map((question) => question.id)).size).toBe(3);
      return questions;
    });
    expect(normalQuestions).toHaveLength(12);
    // The finale's quiz is its scene (docs/17 stage 2c-3a).
    expect(milanFinale(result).quiz).toHaveLength(5);
  });

  it("allows the sightseeing stops in any order while the finale waits for every landmark's scene", async () => {
    const result = await buildContent(fixture, false);
    const sceneIds = result.tourism.landmarks.filter((landmark) => landmark.cityId === cityData.id)
      .flatMap((landmark) => landmarkSceneId(landmark.id) ?? []);
    const waitsFor = (when: unknown) => sceneIds.filter((sceneId) => JSON.stringify(when ?? {}).includes(`"sceneDone":"${sceneId}"`));
    for (const sceneId of sceneIds) expect(waitsFor(result.scenes.scenes.find((scene) => scene.id === sceneId)!.when)).toEqual([]);
    expect(waitsFor(milanFinale(result).when).sort()).toEqual([...sceneIds].sort());
  });

  it("validates different relationship-aware epilogues without making anyone a couple", async () => {
    const result = await buildContent(fixture, false);
    // The epilogue is a scene of the city: the one with `# on_done: clear`, which the finale's scene opens by its head's then:.
    const epilogues = result.scenes.scenes.filter((scene) => scene.done.clear);
    expect(result.epilogueScenarios).toBe(8 * epilogues.length);
    const versions: string[] = [];
    for (const [stage, dating] of [
      [1, false],
      [3, false],
      [4, true],
    ] as const) {
      // The epilogue is a knot of the finale's place file: its file's story, started at the knot as the game starts it.
      const knot = epilogues.find((scene) => scene.cityId === cityData.id)!.story.knot!;
      const story = new Story(sceneStory(result, knot));
      // The Darsena's file calls cond("…") in the confession (the game binds it for every scene); the epilogue's
      // versions depend on the relationship only, so the epilogue itself never asks it.
      story.BindExternalFunction("cond", (text: unknown) => { throw new Error(`The epilogue reads cond("${String(text)}")`); }, true);
      story.ChoosePathString(knot);
      story.variablesState.$("romance_stage", stage);
      story.variablesState.$("ending_reached", dating);
      const lines: string[] = [];
      while (story.canContinue) lines.push(story.Continue() ?? "");
      expect(story.currentChoices).toHaveLength(0);
      versions.push(lines.join("\n"));
    }
    expect(new Set(versions).size).toBe(3);
  });

  it("accepts an English line and a long epilogue (no length limit by kind: decisions 28 and 38), and stops an endless loop", async () => {
    // Milan's epilogue: a knot of the Darsena's place file.
    const file = path.join(fixture, storySourceFile("places/mi_milano_darsena"));
    const original = await readFile(file, "utf8");
    const line = "放送が終わったダルセナで、彼女は左の掌を開いた。さっきの網目はもう消えている。";
    expect(original.split(line)).toHaveLength(2);
    const long = Array.from({ length: 120 }, (_, index) => `長いエピローグの${index + 1}行目。`).join("\n");
    await writeFile(file, original.replace(line, `${line}\nOnly English.\n${long}`));
    await expect(buildContent(fixture, false)).resolves.toBeDefined();
    // A loop with no choice and no end (decision 38): the one length check left.
    await writeFile(file, original.replace(line, `${line}\n- (again)\n輪の中の一行。\n-> again`));
    await expect(buildContent(fixture, false)).rejects.toThrow("Story reads more than 1000 lines without a choice or an end");
  });

  it("accepts the protagonist's and an opponent's lines in a city arrival (decision 36)", async () => {
    // India's Delhi arrival is the first knot of the hotel's place file (GT-3a).
    await remakeContentFixture(fixture, { journeys: ["golden_triangle"] });
    const file = path.join(fixture, storySourceFile("places/gt_delhi_hotel_hub"));
    const original = await readFile(file, "utf8");
    await writeFile(file, original.replace("# speaker: heroine\n", "# speaker: player\n「着いたね。まずは宿だ」\n# speaker: enemy\n「そこの旅の人、荷物を持とうか」\n# speaker: heroine\n"));
    const result = await buildContent(fixture, false);
    expect(result.epilogueScenarios).toBeGreaterThan(0);
  });

  it("keeps the city date gated, and makes every date a map scene the others do not wait for (docs/17 stage 4b)", async () => {
    const result = await buildContent(fixture, false);
    const milan = result.scenes.scenes.filter((scene) => scene.cityId === cityData.id);
    const dateIds = cityDateSceneIds(cityData.id);
    const date = milan.find((item) => item.id === "mi_milano_city_date_01")!;
    expect(dateIds).toContain(date.id);
    expect(date).toMatchObject({ at: [], when: { all: [{ count: { name: "milano_stories", atLeast: 1 } }, { cityCompleted: "milano" }] },
      done: { counts: ["dates"] } });
    // Every date's map event starts a scene of its ID without # at:.
    const dates = milan.filter((scene) => dateIds.includes(scene.id));
    expect(dates.map((scene) => scene.id).sort()).toEqual([...dateIds].sort());
    expect(dates.every((scene) => !scene.at.length)).toBe(true);
    // Unlocking the other dates does not require this city-specific date.
    expect(dates.every((scene) => !JSON.stringify(scene.when ?? {}).includes(`"sceneDone":"${date.id}"`))).toBe(true);
  });
});
