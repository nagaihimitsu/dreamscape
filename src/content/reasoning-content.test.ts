import { afterEach, beforeEach, describe, expect, it } from "vitest";
import { mkdtemp, rm } from "node:fs/promises";
import { tmpdir } from "node:os";
import path from "node:path";
import { buildContent } from "../../scripts/content-pipeline";
import { prepareContentFixture, sceneStory } from "./test-fixtures";
import { validateBattleEvidence } from "../../scripts/battle-validation";
import { tourismCatalogSchema } from "./tourism-schemas";
import { battleCatalogSchema, battleSchema, type BattleDefinition } from "./schemas";
// Read-only runtime data comes from the generated mirror.
import battleData from "./generated/content/battles/catalog.json";
import tourismData from "./generated/content/tourism/catalog.json";

// The reasoning quizzes (推理クイズ B, C). Milan's two specials are their landmarks' quiz scenes (docs/17 stage 2c-2); Agra's
// finale is the one battle with a reasoning round left (C), on which the battle schema's checks run.
let fixture: string;
const agra = (): BattleDefinition =>
  battleCatalogSchema.parse(battleData).battles.find((battle) => battle.id === "gt_agra_finale_battle")!;
/** Agra's finale as a B (one contradiction proof), for the schema's B checks. */
const asB = (battle: BattleDefinition): BattleDefinition => ({
  ...battle, format: "B",
  reasoning: { ...battle.reasoning!, kind: "contradiction", correctClueIds: [battle.reasoning!.correctClueIds[0]] },
});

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
    expect(result.reasoningBattles).toBe(result.battles.filter((battle) => battle.reasoning).length);
  });

  it("requires one B proof or exactly two distinct C proofs, all available in the case", () => {
    for (const battle of [asB(agra()), agra()]) {
      const reasoning = battle.reasoning!;
      expect(() => battleSchema.parse({ ...battle, reasoning: { ...reasoning, correctClueIds: [] } }))
        .toThrow(/correctClueIds[\s\S]*Too small: expected array to have exactly/);
      expect(() => battleSchema.parse({ ...battle, reasoning: { ...reasoning, correctClueIds: ["missing"] } }))
        .toThrow("Correct evidence must be available in the case materials");
      expect(() => battleSchema.parse({ ...battle, reasoning: { ...reasoning, caseClueIds: [...reasoning.caseClueIds, reasoning.caseClueIds[0]] } }))
        .toThrow("must be unique");
    }
    const battle = agra();
    const first = battle.reasoning!.correctClueIds[0];
    expect(() => battleSchema.parse({ ...battle, reasoning: { ...battle.reasoning, correctClueIds: [first, first] } })).toThrow("must be unique");
  });

  it.each([["B", asB(agra())], ["C", agra()]] as const)("requires %s format and reasoning kind to match", (format, battle) => {
    expect(() => battleSchema.parse({ ...battle, reasoning: undefined })).toThrow("must agree");
    expect(() => battleSchema.parse({ ...battle, format: "A" })).toThrow("must agree");
    expect(() => battleSchema.parse({ ...battle, format: format === "B" ? "C" : "B" })).toThrow("must agree");
  });

  it("limits the gimmick to an existing quiz round", () => {
    const battle = agra();
    expect(() => battleSchema.parse({ ...battle, reasoning: { ...battle.reasoning, roundIndex: 5 } }))
      .toThrow(/roundIndex[\s\S]*Too big: expected number to be <=4/);
  });

  it("takes a city finale's case evidence from any landmark of its city, and no other city's", () => {
    const tourism = tourismCatalogSchema.parse(structuredClone(tourismData));
    const finale = agra();
    expect(() => validateBattleEvidence(finale, tourism.clues, tourism.landmarks)).not.toThrow();
    tourism.clues.find((clue) => clue.id === finale.reasoning!.caseClueIds[0])!.landmarkId = "duomo_milano";
    expect(() => validateBattleEvidence(finale, tourism.clues, tourism.landmarks)).toThrow("Unknown or mismatched battle evidence");
    expect(() => validateBattleEvidence({ ...finale, reasoning: { ...finale.reasoning!, caseClueIds: [...finale.reasoning!.caseClueIds, "missing_clue"] } },
      tourismCatalogSchema.parse(structuredClone(tourismData)).clues, tourism.landmarks)).toThrow("Unknown or mismatched battle evidence");
  });

  it("keeps C's combined conclusion an interpretation, and no line of the scene gives the choice away", async () => {
    const result = await buildContent(fixture, false);
    const brera = result.scenes.scenes.find((scene) => scene.id === "milano_brera_c01")!;
    const conclusion = brera.quiz![brera.reasoning!.roundIndex];
    expect(conclusion.sources?.some((source) => source.claimType === "interpretation")).toBe(true);
    expect(sceneStory(result, brera.story.knot ?? brera.id)).not.toMatch(/[A-C]が正解|正解は[A-C]/);
  });
});
