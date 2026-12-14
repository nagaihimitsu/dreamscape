import { afterEach, beforeEach, describe, expect, it } from "vitest";
import { mkdtemp, readFile, rm, writeFile } from "node:fs/promises";
import { tmpdir } from "node:os";
import path from "node:path";
import { buildContent } from "../../scripts/content-pipeline";
import { prepareContentFixture } from "./test-fixtures";

// A scene of the journey's scenario that names no city (docs/16_SCENARIO_FORMAT.md, stage 4a-2) through content:build: it is
// the journey's (journeyId, no cityId), runs in every city of the journey, and takes no then:, gives no item and gives away
// or uses only the journey's carried items.
let fixture: string;
// The journey's scenario: a .ink at the root of Egypt's folder (any name; its story ID is places/<file name>).
const scenarioId = "places/eg_journey";
const scenarioFile = () => path.join(fixture, "journeys/egypt/content/eg_journey.ink");

beforeEach(async () => {
  fixture = await mkdtemp(path.join(tmpdir(), "dreamscape-journey-scene-"));
  await prepareContentFixture(fixture, { journeys: ["egypt"] });
});
afterEach(async () => {
  await rm(fixture, { recursive: true, force: true });
});

/** Write Egypt's scenario with one scene of `head` (its tags after # scene:) and `body`. */
async function scenario(head: string, body = "") {
  await writeFile(scenarioFile(), [
    "INCLUDE modules.ink", "-> DONE", "",
    "=== eg_journey_night ===", "# scene", "# sources: none", head,
    "# speaker: narrator",
    `{ cond("rel affection >= 3"): 窓の外で、川の明かりが揺れていた。| 窓の外は暗い。}`,
    body, "-> END", "",
  ].join("\n"));
}

describe("a scene of the journey's scenario that names no city", () => {
  it("is the journey's scene, with its condition texts read in no particular city", async () => {
    await scenario("# at: hotel\n# priority: -1");
    const result = await buildContent(fixture);
    const scenes = JSON.parse(await readFile(path.join(fixture, "src/content/generated/scenes.json"), "utf8")) as
      { scenes: { id: string; cityId?: string; journeyId?: string }[] };
    const scene = scenes.scenes.find((item) => item.id === "eg_journey_night");
    expect(scene).toMatchObject({ journeyId: "egypt" });
    expect(scene).not.toHaveProperty("cityId");
    expect(result.sceneConditions.stories[scenarioId]).toEqual(["rel affection >= 3"]);
  }, 180000);

  it("stops a then:, an item it gives and an item that is not the journey's carried one", async () => {
    await scenario("# at: hotel\n# priority: -1\n# then: move cairo_hotel");
    await expect(buildContent(fixture, false)).rejects.toThrow("旅行編の場面には # then: を書けません");
    await scenario("# at: hotel\n# priority: -1\n# on_done: item eg_cairo_taameya");
    await expect(buildContent(fixture, false)).rejects.toThrow("旅行編の場面は品物を渡せません");
    // A Cairo item left behind at the departure: not one to give away in Luxor.
    await scenario("# at: hotel\n# priority: -1", "* [包みを渡す # option: give]\n    # give: eg_cairo_taameya eg_cairo_hotel_manager\n    x\n* [やめる # option: keep]\n    y\n- ");
    await expect(buildContent(fixture, false)).rejects.toThrow("旅行編の場面で贈る・使う品物は、その旅行編の、旅の間持ち歩く品物");
  }, 300000);

  it("gives away the journey's carried item", async () => {
    await scenario("# at: hotel\n# priority: -1",
      "* [舟を渡す # option: give]\n    # give: eg_cairo_up_boat eg_cairo_hotel_manager\n    x\n* [やめる # option: keep]\n    y\n- ");
    await expect(buildContent(fixture, false)).resolves.toBeDefined();
  }, 180000);
});
