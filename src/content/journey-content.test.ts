import { afterEach, beforeEach, describe, expect, it } from "vitest";
import { mkdtemp, readFile, rm, writeFile } from "node:fs/promises";
import { tmpdir } from "node:os";
import path from "node:path";
import { buildContent } from "../../scripts/content-pipeline";
import { landmarkSceneId } from "../dev/scenario-builders";
import { changeCatalogEntry, prepareContentFixture, storySourceFile } from "./test-fixtures";
// Read-only data comes from the generated mirror; fixture edits use changeCatalogEntry.
import cityData from "./generated/content/cities/milano.json";

let fixture: string;
beforeEach(async () => {
  fixture = await mkdtemp(path.join(tmpdir(), "dreamscape-journey-content-"));
  await prepareContentFixture(fixture);
});
afterEach(async () => {
  await rm(fixture, { recursive: true, force: true });
});

/**
 * Write a scene's `# when:` lines (its map condition, docs/17 stage 3c-1) in the fixture's place file: `whens` in place of its own,
 * or after them (`keep`). Its head's other tags stay.
 */
async function writeWhen(knot: string, whens: readonly string[], keep = false): Promise<void> {
  const file = path.join(fixture, storySourceFile(knot));
  const lines = (await readFile(file, "utf8")).split("\n");
  const start = lines.indexOf(`=== ${knot} ===`);
  if (start < 0) throw new Error(`No knot ${knot}`);
  let end = start + 1;
  while (end < lines.length && lines[end].startsWith("#")) end += 1;
  const head = lines.slice(start + 1, end).filter((line) => keep || !line.startsWith("# when:"));
  lines.splice(start + 1, end - start - 1, ...head, ...whens.map((when) => `# when: ${when}`));
  await writeFile(file, lines.join("\n"));
}

describe("integrated journey content contract", () => {
  it("connects four landmarks' scenes, two specials and a finale scene that opens the epilogue", async () => {
    const result = await buildContent(fixture, false);
    const sceneOf = (sceneId: string) => result.scenes.scenes.find((scene) => scene.id === sceneId)!;
    // Each landmark's scene: its map scene (docs/17 stage 3c-2).
    const visited = result.tourism.landmarks.filter((landmark) => landmark.cityId === cityData.id)
      .flatMap((landmark) => { const sceneId = landmarkSceneId(landmark.id); return sceneId ? [{ id: landmark.id, sceneId }] : []; });
    expect(visited.filter((landmark) => !sceneOf(landmark.sceneId).reasoning).map((landmark) => landmark.id).sort()).toEqual([
      "milano_castello_sforzesco", "milano_duomo", "milano_galleria_vittorio_emanuele_ii", "milano_last_supper",
    ]);
    // Milan's specials: its landmarks whose scenes have a reasoning quiz (map scenes as every landmark's; docs/17 stages 2c-2, 3c-2).
    expect(visited.filter((landmark) => sceneOf(landmark.sceneId).reasoning).map((landmark) => landmark.sceneId).sort())
      .toEqual(["mi_milano_brera_c01", "mi_milano_la_scala_b01"]);
    // The finale is a map scene of no landmark: its # when: names the four stops and the two specials, and its # then: opens the
    // city's epilogue (the scene that clears the city).
    const finale = sceneOf("mi_milano_city_boss_01");
    expect(visited.some((landmark) => landmark.sceneId === finale.id)).toBe(false);
    expect(JSON.stringify(finale.when)).toContain("mi_milano_brera_c01");
    expect(finale.then).toEqual({ scene: "mi_milano_epilogue" });
    const epilogues = result.scenes.scenes.filter((scene) => scene.done.clear);
    expect(result.epilogueScenarios).toBe(8 * epilogues.length);
  });

  it("stops stops that wait for each other (no way to clear the city)", async () => {
    await writeWhen("mi_milano_duomo_01", ["done mi_milano_galleria_01"]);
    await writeWhen("mi_milano_galleria_01", ["done mi_milano_duomo_01"]);
    await expect(buildContent(fixture, false)).rejects.toThrow(/^No way to clear city milano: /m);
  });

  it("stops a scene's # observe: that names no observation (docs/17 stage 3c-2: an observation names no scene; its scene opens it)", async () => {
    for (const file of [storySourceFile("mi_milano_duomo_01"), storySourceFile("mi_milano_duomo_01").replace(/\.ink$/u, ".en.ink")]) {
      const source = await readFile(path.join(fixture, file), "utf8");
      await writeFile(path.join(fixture, file), source.replace("# observe: milano_duomo", "# observe: missing"));
    }
    await expect(buildContent(fixture, false)).rejects.toThrow("Unknown observation in # observe: missing (");
  });

  it("stops an episode block (docs/17 stage 3c-1): the title and map condition are the scene's head tags", async () => {
    const file = path.join(fixture, storySourceFile("mi_milano_duomo_01"));
    const source = await readFile(file, "utf8");
    await writeFile(file, source.replace("=== mi_milano_duomo_01 ===", "::: episode milano_duomo_episode\ntitle: 話\n:::\n=== mi_milano_duomo_01 ==="));
    await expect(buildContent(fixture, false)).rejects.toThrow("話の欄（::: episode）はなくなりました（docs/17 段階3c-1）");
  });
});

describe("the main parts' shape and the progression check in the build (unified event design stage 2b)", () => {
  it("stops a city whose finale's when can never be met (check 9), and warns of one cleared only through the romance", async () => {
    await writeWhen("mi_milano_city_boss_01", ["count milano_stories >= 99"]);
    await expect(buildContent(fixture, false)).rejects.toThrow(/No way to clear city milano: none of the scenes its clear comes from/);
    // Each change starts from the repository's file (prepareContentFixture makes a new fixture for each test): here, written again.
    await writeWhen("mi_milano_city_boss_01", ["couple"]);
    const warnings = (await buildContent(fixture, false)).warnings.map((warning) => warning.kind);
    expect(warnings).toContain("romance-only-city");
  });

  // The scene items the build passes to the check (sceneItemsOf; the item design §2.5 7): Delhi's Jama Masjid scene gives the
  // carried attar (# on_done: item), Delhi's epilogue scene the carried wedding invitation, Agra's finale scene the petha.
  it("reads the items the scenes give: a carried item an earlier city's landmark scene gives is held some day (no stop, no Debug-start warning)", async () => {
    await writeWhen("gt_agra_finale_battle", ["item gt_delhi_rain_attar held"], true);
    const warnings = (await buildContent(fixture, false)).warnings.map((warning) => warning.kind);
    expect(warnings).not.toContain("earlier-item-start");
  });

  it("stops a finale that needs an item only its own scene, or an earlier city's epilogue that never comes, gives", async () => {
    await writeWhen("gt_agra_finale_battle", ["item gt_agra_anwar_petha held"], true);
    await expect(buildContent(fixture, false)).rejects.toThrow(/No way to clear city agra: /);
    await writeWhen("gt_agra_finale_battle", ["item gt_delhi_aman_wedding_invitation held"]);
    await writeWhen("gt_delhi_finale_battle", ["count delhi_stories >= 99"]);
    await expect(buildContent(fixture, false)).rejects.toThrow(/No way to clear city (agra|delhi): /);
  });

  // An observation no scene opens (docs/17 stage 3c-2; before, a landmark with observation: false) is never observed: its scenes never run.
  it("warns of an encounter met while observing at an observation no scene opens", async () => {
    // The Brera student is a knot of Brera's place file, met from the observation (# at: observe milano_brera_case; docs/17 stage 3a).
    const brera = storySourceFile("mi_milano_brera_sitter");
    for (const file of [brera, brera.replace(/\.ink$/u, ".en.ink")]) {
      const source = await readFile(path.join(fixture, file), "utf8");
      await writeFile(path.join(fixture, file), source.replace("# observe: milano_brera_case\n", "").replace("-> observe ->\n", ""));
    }
    const warnings = (await buildContent(fixture, false)).warnings.map((warning) => warning.message);
    expect(warnings).toContainEqual(expect.stringContaining("mi_milano_brera_sitter: # at: observe milano_brera_case never runs (no scene opens the observation milano_brera_case"));
  });
});
