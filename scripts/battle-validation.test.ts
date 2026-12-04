import path from "node:path";
import { describe, expect, it } from "vitest";
import { quizSchema, type QuizDefinition } from "../src/content/schemas";
import type { TourismCatalog } from "../src/content/tourism-schemas";
import { SAMPLE_JOURNEY_DIRECTORY } from "./content-layout";
import { revealRegionProblem } from "./battle-validation";
import { loadContentSources } from "./content-sources";

// A battle question's reveal on its landmark photo (revealRegion, revealCaptionJa; user decision 2026-11-11):
// the region's form is the quiz schema's, the photo it needs is content:build's check.

// The sample's clock tower quiz, as content:build makes it from the battle's quiz blocks.
const clockTowerQuiz = loadContentSources(path.resolve("."), { extraJourneyDirectories: [SAMPLE_JOURNEY_DIRECTORY] }).quizFiles
  .find((quiz) => (quiz.data as { id?: unknown }).id === "smp_mihon_main_clock_tower_quiz")!.data;
const sampleQuiz = (): QuizDefinition => quizSchema.parse(clockTowerQuiz);
const withRegion = (region: unknown) => {
  const quiz = JSON.parse(JSON.stringify(sampleQuiz()));
  quiz.questions[1].revealRegion = region;
  return quiz;
};
const tourism: Pick<TourismCatalog, "landmarks" | "assets"> = {
  landmarks: [{ id: "mihon_clock_tower", imageAssetId: "smp_img_mihon_clock_tower" }] as TourismCatalog["landmarks"],
  assets: [{ id: "smp_img_mihon_clock_tower" }] as TourismCatalog["assets"],
};

describe("a battle question's reveal", () => {
  it("reads the sample's region and caption, and is optional", () => {
    const [first, second] = sampleQuiz().questions;
    expect(first.revealRegion).toEqual({ x: 0.41, y: 0.23, width: 0.18, height: 0.26 });
    expect(first.revealCaptionJa).toMatch(/架空/u);
    expect(second.revealRegion).toBeUndefined();
  });

  it("stops a region outside the photo, of no size or with an unknown key", () => {
    expect(() => quizSchema.parse(withRegion({ x: 0.9, y: 0.1, width: 0.2, height: 0.2 }))).toThrow("写真の外にはみ出しています");
    expect(() => quizSchema.parse(withRegion({ x: 0.1, y: 0.7, width: 0.2, height: 0.4 }))).toThrow("Reveal region exceeds image bounds");
    expect(() => quizSchema.parse(withRegion({ x: 0.1, y: 0.1, width: 0, height: 0.2 }))).toThrow(/"width"[\s\S]*Too small: expected number to be >0/u);
    expect(() => quizSchema.parse(withRegion({ x: 0.1, y: 0.1, width: 0.2, height: 0.2, zoom: 2 }))).toThrow(/zoom/u);
    expect(() => quizSchema.parse(withRegion({ x: 0.8, y: 0.8, width: 0.2, height: 0.2 }))).not.toThrow();
  });

  it("needs its battle's landmark photo: none for a city finale's question, nor for a landmark without a registered photo", () => {
    const quiz = sampleQuiz();
    expect(revealRegionProblem(quiz, tourism, "c.ink のクイズの欄")).toBeUndefined();
    expect(revealRegionProblem({ ...quiz, questions: quiz.questions.slice(1) }, { landmarks: [], assets: [] }, "c.ink のクイズの欄")).toBeUndefined();
    expect(revealRegionProblem({ ...quiz, landmarkId: null }, tourism, "c.ink のクイズの欄"))
      .toMatch(/^写真の種明かし（reveal:）は、対決の観光地の写真に重ねて出します：c\.ink のクイズの欄 の問い smp_mihon_clock_tower_q1 は都市フィナーレの問い/u);
    expect(revealRegionProblem(quiz, { landmarks: tourism.landmarks, assets: [] }, "c.ink のクイズの欄"))
      .toMatch(/観光地 mihon_clock_tower の問いですが、tourism\/catalog\.json にその写真がありません/u);
    expect(revealRegionProblem(quiz, { landmarks: [], assets: tourism.assets }, "c.ink のクイズの欄"))
      .toMatch(/No landmark photo for the revealRegion of smp_mihon_clock_tower_q1: mihon_clock_tower/u);
  });

  it("may name another observation photo of the landmark (revealImageAssetId), only with a region", () => {
    const quiz = JSON.parse(JSON.stringify(sampleQuiz())) as QuizDefinition;
    const withPhotos = {
      landmarks: [{ ...tourism.landmarks[0], observationImageAssetIds: ["smp_img_face"] }] as TourismCatalog["landmarks"],
      assets: [...tourism.assets, { id: "smp_img_face" }, { id: "smp_img_other" }] as TourismCatalog["assets"],
    };
    quiz.questions[0].revealImageAssetId = "smp_img_face";
    expect(revealRegionProblem(quiz, withPhotos, "c.ink のクイズの欄")).toBeUndefined();
    // Not one of the landmark's photos (another landmark's, or a photo the observation does not show).
    quiz.questions[0].revealImageAssetId = "smp_img_other";
    expect(revealRegionProblem(quiz, withPhotos, "c.ink のクイズの欄"))
      .toMatch(/^写真の種明かしの写真（reveal_photo: smp_img_other）は、観光地 mihon_clock_tower の観察の写真/u);
    // A photo without a region shows nothing.
    quiz.questions[0].revealImageAssetId = "smp_img_face";
    quiz.questions[1].revealImageAssetId = "smp_img_face";
    expect(revealRegionProblem(quiz, withPhotos, "c.ink のクイズの欄"))
      .toMatch(/A revealImageAssetId without a revealRegion: smp_mihon_clock_tower_q2/u);
  });
});
