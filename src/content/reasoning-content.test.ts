import { afterAll, beforeAll, describe, expect, it } from "vitest";
import { mkdtemp, rm } from "node:fs/promises";
import { tmpdir } from "node:os";
import path from "node:path";
import { buildContent } from "../../scripts/content-pipeline";
import { landmarkOfMapScene } from "../dev/scenario-builders";
import { prepareContentFixture, sceneStory } from "./test-fixtures";

// The reasoning quizzes (推理クイズ B, C). Milan's two specials are their landmarks' quiz scenes (docs/17 stage 2c-2).
// The tests change nothing: one build of Milan serves them all.
let fixture: string;
let result: Awaited<ReturnType<typeof buildContent>>;

beforeAll(async () => {
  fixture = await mkdtemp(path.join(tmpdir(), "dreamscape-reasoning-content-"));
  await prepareContentFixture(fixture, { journeys: ["milano"] });
  result = await buildContent(fixture, false);
}, 180_000);
afterAll(async () => {
  await rm(fixture, { recursive: true, force: true });
});

describe("reasoning quiz content contract", () => {
  it("keeps Milan's specials as its landmarks' quiz scenes (B at La Scala, C at Brera) and the episodes' quizzes plain", async () => {
    const scene = (id: string) => result.scenes.scenes.find((item) => item.id === id)!;
    const landmarkOf = (sceneId: string) => result.tourism.landmarks.find((landmark) => landmark.id === landmarkOfMapScene(sceneId)?.id)!;
    expect(landmarkOf("mi_milano_la_scala_b01").id).toBe("milano_la_scala_case");
    expect(scene("mi_milano_la_scala_b01").reasoning).toMatchObject({ kind: "contradiction", correctClueIds: ["mi_milano_scala_mobile"] });
    expect(landmarkOf("mi_milano_brera_c01").id).toBe("milano_brera_case");
    expect(scene("mi_milano_brera_c01").reasoning?.kind).toBe("connection");
    expect(new Set(scene("mi_milano_brera_c01").reasoning!.correctClueIds)).toEqual(new Set(["mi_milano_brera_colours", "mi_milano_brera_show"]));
    for (const id of ["mi_milano_la_scala_b01", "mi_milano_brera_c01"]) {
      const { quiz, reasoning } = scene(id);
      expect(quiz).toHaveLength(3);
      expect(reasoning!.correctClueIds.every((clue) => reasoning!.caseClueIds.includes(clue))).toBe(true);
      for (const question of quiz!) {
        expect(new Set(question.options.map((option) => option.id)).size).toBe(3);
        expect(question.options.filter((option) => option.id === question.correctOptionId)).toHaveLength(1);
      }
    }
    // Milan's regular stops' scenes have no reasoning round (the Last Supper's is an ordinary three-question quiz).
    for (const sceneId of ["mi_milano_duomo_01", "mi_milano_galleria_01", "mi_milano_last_supper_01", "mi_milano_castello_01"]) {
      expect(scene(sceneId).reasoning).toBeUndefined();
      expect(scene(sceneId).quiz).toHaveLength(3);
    }
  });

  it("keeps C's combined conclusion an interpretation, and no line of the scene gives the choice away", async () => {
    const brera = result.scenes.scenes.find((scene) => scene.id === "mi_milano_brera_c01")!;
    const conclusion = brera.quiz![brera.reasoning!.roundIndex];
    expect(conclusion.sources?.some((source) => source.claimType === "interpretation")).toBe(true);
    expect(sceneStory(result, brera.story.knot ?? brera.id)).not.toMatch(/[A-C]が正解|正解は[A-C]/);
  });
});
