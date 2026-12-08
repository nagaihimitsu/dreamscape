import { describe, expect, it } from "vitest";
import { clueImageAssetId, isObservationOnlyClue, observationPhotoIds, type LandmarkDefinition, type TourismCatalog, type TourismClue } from "../src/content/tourism-schemas";
import { compileInk } from "./ink-validation";
import { observationPhotoProblem, validateTourism } from "./tourism-validation";

// The clue → question links (docs/07 「観察だけの手がかり」) on a small
// in-memory city: two landmarks and the questions of the city's scenes' quizzes.

const guide = compileInk([
  'VAR player_name = ""',
  'VAR heroine_name = ""',
  'VAR player_address = ""',
  "見本の塔の前で、短い案内を聞く。",
  "-> END",
].join("\n"));
const landmark = (id: string, clueIds: string[]) => ({
  id, cityId: "a_city", nameJa: "見本の場所", nameEn: "Sample place", descriptionJa: "見本の説明。",
  imageAssetId: "a_photo", guideStoryId: `tourism/${id}`, sceneId: `${id}_quiz_scene`, clueIds,
});
/** The questions of the city's scenes' quizzes (`::: quiz` in a `# scene`). */
const sceneQuestionIds = new Set(["tower_q1", "tower_q2", "finale_q1"]);

/** Validate the city with the tower's one clue linked to `relatedQuestionIds`. */
function validateWithLinks(relatedQuestionIds: string[]): number {
  const clue = { id: "tower_view", landmarkId: "a_tower", relatedQuestionIds } as unknown as TourismClue;
  const catalog = {
    schemaVersion: 1,
    assets: [{ id: "a_photo" }],
    landmarks: [landmark("a_tower", [clue.id]), landmark("a_gate", [])],
    clues: [clue],
  } as unknown as TourismCatalog;
  return validateTourism(catalog, "a_city", ["a_tower", "a_gate"],
    { "tourism/a_tower": guide, "tourism/a_gate": guide }, { effectIds: [], backgroundIds: [], emotionIds: [] },
    undefined, undefined, undefined, sceneQuestionIds);
}

describe("clue links to quiz questions", () => {
  it("accepts an observation-only clue: an empty list links no question", () => {
    expect(isObservationOnlyClue({ relatedQuestionIds: [] })).toBe(true);
    expect(validateWithLinks([])).toBe(2);
  });

  it("accepts questions of a quiz of a scene of the city, which make it no longer observation-only", () => {
    expect(isObservationOnlyClue({ relatedQuestionIds: ["tower_q2"] })).toBe(false);
    expect(validateWithLinks(["tower_q2"])).toBe(2);
    expect(validateWithLinks(["tower_q1", "tower_q2", "finale_q1"])).toBe(2);
  });

  it("refuses a question of no scene of the city", () => {
    expect(() => validateWithLinks(["tower_q1", "missing_q"])).toThrow("Unknown related tourism question: missing_q");
  });
});

// More than one photo to observe at a landmark (2026-11-30): observationImageAssetIds, and the photo a clue is on.
describe("observation photos", () => {
  const assets = [{ id: "a_photo" }, { id: "a_hall" }, { id: "a_obelisk" }] as TourismCatalog["assets"];
  const tower = (more?: string[], observation?: boolean) =>
    ({ ...landmark("a_tower", []), ...(more ? { observationImageAssetIds: more } : {}), ...(observation === undefined ? {} : { observation }) }) as LandmarkDefinition;

  it("shows the landmark's photo first, then the further ones in order; a clue is on its own photo, else the landmark's", () => {
    expect(observationPhotoIds(tower())).toEqual(["a_photo"]);
    expect(observationPhotoIds(tower(["a_hall", "a_obelisk"]))).toEqual(["a_photo", "a_hall", "a_obelisk"]);
    expect(clueImageAssetId({}, tower())).toBe("a_photo");
    expect(clueImageAssetId({ imageAssetId: "a_hall" }, tower())).toBe("a_hall");
  });

  it("stops an unknown photo, the landmark's own photo again, and photos at a landmark without an observation", () => {
    expect(observationPhotoProblem(tower(), { assets })).toBeUndefined();
    expect(observationPhotoProblem(tower(["a_hall", "a_obelisk"]), { assets })).toBeUndefined();
    expect(observationPhotoProblem(tower(["a_hall", "a_gate"]), { assets })).toMatch(/Unknown observation photo: a_tower\/a_gate/u);
    expect(observationPhotoProblem(tower(["a_photo"]), { assets })).toMatch(/The landmark's own photo again/u);
    expect(observationPhotoProblem(tower(["a_hall"], false), { assets })).toMatch(/No observation photos without an observation: a_tower/u);
  });

  it("stops a clue on a photo the landmark's observation does not show", () => {
    const validate = (imageAssetId: string, more: string[]) => {
      const clue = { id: "tower_view", landmarkId: "a_tower", relatedQuestionIds: [], imageAssetId } as unknown as TourismClue;
      const catalog = { schemaVersion: 1, assets, landmarks: [{ ...tower(more), clueIds: [clue.id] }, landmark("a_gate", [])], clues: [clue] } as unknown as TourismCatalog;
      return validateTourism(catalog, "a_city", ["a_tower", "a_gate"],
        { "tourism/a_tower": guide, "tourism/a_gate": guide }, { effectIds: [], backgroundIds: [], emotionIds: [] });
    };
    expect(validate("a_hall", ["a_hall"])).toBe(2);
    expect(validate("a_photo", [])).toBe(2);
    expect(() => validate("a_obelisk", ["a_hall"])).toThrow("A clue's photo is one of its landmark's observation photos: tower_view/a_obelisk");
  });
});
