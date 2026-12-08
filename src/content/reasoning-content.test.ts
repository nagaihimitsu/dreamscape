import { afterEach, beforeEach, describe, expect, it } from "vitest";
import { mkdtemp, rm } from "node:fs/promises";
import { tmpdir } from "node:os";
import path from "node:path";
import { buildContent } from "../../scripts/content-pipeline";
import { prepareContentFixture, sceneStory } from "./test-fixtures";

// The reasoning quizzes (推理クイズ B, C). Milan's two specials are their landmarks' quiz scenes (docs/17 stage 2c-2).
let fixture: string;

beforeEach(async () => {
  fixture = await mkdtemp(path.join(tmpdir(), "dreamscape-reasoning-content-"));
  await prepareContentFixture(fixture);
});
afterEach(async () => {
  await rm(fixture, { recursive: true, force: true });
});

describe("reasoning quiz content contract", () => {
  it("keeps Milan's specials as its landmarks' quiz scenes (B at La Scala, C at Brera) and the episodes' quizzes plain", async () => {
    const result = await buildContent(fixture, false);
    const scene = (id: string) => result.scenes.scenes.find((item) => item.id === id)!;
    const landmarkOf = (sceneId: string) => result.tourism.landmarks.find((landmark) => landmark.sceneId === sceneId)!;
    expect(landmarkOf("milano_la_scala_b01").id).toBe("la_scala_case");
    expect(scene("milano_la_scala_b01").reasoning).toMatchObject({ kind: "contradiction", correctClueIds: ["scala_mobile"] });
    expect(landmarkOf("milano_brera_c01").id).toBe("brera_case");
    expect(scene("milano_brera_c01").reasoning?.kind).toBe("connection");
    expect(new Set(scene("milano_brera_c01").reasoning!.correctClueIds)).toEqual(new Set(["brera_colours", "brera_show"]));
    for (const id of ["milano_la_scala_b01", "milano_brera_c01"]) {
      const { quiz, reasoning } = scene(id);
      expect(quiz).toHaveLength(3);
      expect(reasoning!.correctClueIds.every((clue) => reasoning!.caseClueIds.includes(clue))).toBe(true);
      for (const question of quiz!) {
        expect(new Set(question.options.map((option) => option.id)).size).toBe(3);
        expect(question.options.filter((option) => option.id === question.correctOptionId)).toHaveLength(1);
      }
    }
    // Milan's episodes' quiz scenes have no reasoning round (the Last Supper's is an ordinary three-question quiz).
    const milanEpisodes = result.journey.episodes.filter((episode) => episode.cityId === "milano" && episode.kind === "episode");
    for (const episode of milanEpisodes) {
      const quizScene = scene(result.tourism.landmarks.find((landmark) => landmark.id === episode.landmarkId)!.sceneId!);
      expect(quizScene.reasoning).toBeUndefined();
      expect(quizScene.quiz).toHaveLength(3);
    }
  });

  it("keeps C's combined conclusion an interpretation, and no line of the scene gives the choice away", async () => {
    const result = await buildContent(fixture, false);
    const brera = result.scenes.scenes.find((scene) => scene.id === "milano_brera_c01")!;
    const conclusion = brera.quiz![brera.reasoning!.roundIndex];
    expect(conclusion.sources?.some((source) => source.claimType === "interpretation")).toBe(true);
    expect(sceneStory(result, brera.story.knot ?? brera.id)).not.toMatch(/[A-C]が正解|正解は[A-C]/);
  });
});
