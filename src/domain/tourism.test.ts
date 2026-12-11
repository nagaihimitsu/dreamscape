import { seedCurrentFreeTime } from "../../tests/fixtures/current-game";
import { describe, expect, it } from "vitest";
import { landmarks,
  tourismClues,
} from "../content";
import {
  completedDateCount,
  createGame,
  setNames,
  validateGameState,
  type GameState,
} from "./game";
import { discoverClue, openObservationLandmark } from "./tourism";
import { advanceScene, chooseScene, getSceneOptionAvailability, proceedFromObservation } from "./scene";
import { frameCall } from "../story/frame-reader";
import { readGuide } from "../../tests/fixtures/read-guide";
import { landmarkSceneId, openLandmarkAt, startMapScene } from "../dev/scenario-builders";
import { beginTravelEvent, getTravelEventAvailability } from "./travel-game";

// The first landmark of the reference journey (Milan; catalogs follow the title's order, which puts India first).
const firstLandmark = () => landmarks.find((landmark) => landmark.cityId === "milano")!;
const landmarkId = () => firstLandmark().id;
/** The landmark's scene: its map scene, which opens its observation (docs/17 stage 3c-2). */
const sceneId = () => landmarkSceneId(landmarkId())!;
const clues = () =>
  tourismClues.filter((item) => item.landmarkId === landmarkId());
function reload(state: GameState) {
  const restored = validateGameState(JSON.parse(JSON.stringify(state)));
  expect(restored).toEqual(state);
  return restored;
}
function currentEnding(): GameState {
  return validateGameState({ ...createGame(), endingReached: true, confessionStatus: "accepted",
    seenSceneIds: ["mi_milano_confession_01"], doneSceneIds: ["mi_milano_confession_01"] });
}
function romance(state: GameState) {
  return {
    playerName: state.playerName,
    heroineName: state.heroineName,
    affection: state.affection,
    trust: state.trust,
    spark: state.spark,
    lastRejectedDateCount: state.lastRejectedDateCount,
    romanceStage: state.romanceStage,
    memories: state.memories,
    completedDates: completedDateCount(state),
    confessionStatus: state.confessionStatus,
    endingReached: state.endingReached,
  };
}
/** The landmark's scene opened as its map event opens it, read to its observation (docs/17 stage 3b: the guide and observation are in it). */
function explore(initial = createGame()) {
  return readGuide(openLandmarkAt(initial, landmarkId()));
}
/** One step of the open scene as a player reads it: its first open choice, else its next line. */
function readStep(state: GameState): GameState {
  const active = state.activeScene!;
  const choice = frameCall(active.frame) ? undefined : active.frame.choices.find((item) => getSceneOptionAvailability(state, item.index).available);
  return choice ? chooseScene(state, choice.index, state.revision) : advanceScene(state, state.revision);
}

describe("optional tourism and discoveries", () => {
  it("reads the guide in the landmark's scene and resumes every line without altering romance", () => {
    const before = createGame("航", "澪");
    let state = openLandmarkAt(before, landmarkId());
    expect(state.activeScene?.sceneId).toBe(sceneId());
    const lines: string[] = [];
    for (let n = 0; !state.activeScene!.call && n < 60; n++) {
      state = reload(state);
      lines.push(state.activeScene!.frame.text);
      const previousRevision = state.revision;
      state = readStep(state);
      expect(advanceScene(state, previousRevision)).toBe(state);
    }
    expect(lines.length).toBeGreaterThan(1);
    expect(lines.join("\n")).toMatch(/[ぁ-んァ-ヶ一-龠]/);
    expect(openObservationLandmark(state)).toBe(landmarkId());
    // Seen only once it ends (`started` holds while it runs; docs/17 stage 2c-3b).
    expect(state.seenSceneIds).toEqual([]);
    expect(romance(state)).toEqual(romance(before));
    expect(reload(state)).toEqual(state);
    // A scene runs once at a time.
    expect(startMapScene(state, sceneId())).toBe(state);
  });

  it("never forces observations before the quiz: 「進む」 reads the scene on without a clue", () => {
    const before = explore();
    const state = proceedFromObservation(before, before.revision);
    expect(state).not.toBe(before);
    expect(openObservationLandmark(state)).toBeUndefined();
    expect(state.discoveredClueIds).toEqual([]);
    expect(state.activeScene?.sceneId).toBe(sceneId());
    expect(state.seenSceneIds).toEqual([]);
    expect(romance(state)).toEqual(romance(before));
    expect(proceedFromObservation(state, before.revision)).toBe(state);
    expect(reload(state)).toEqual(state);
  });

  it("records hotspots and documentary cards once, survives reload and preserves existing progress", () => {
    const before = currentEnding();
    let state = explore(before);
    expect(clues().some((item) => item.kind === "hotspot")).toBe(true);
    expect(clues().some((item) => item.kind === "document")).toBe(true);
    for (const clue of clues()) {
      const revision = state.revision;
      state = discoverClue(state, clue.id, revision);
      expect(discoverClue(state, clue.id, revision)).toBe(state);
      expect(discoverClue(state, clue.id, state.revision)).toBe(state);
      state = reload(state);
    }
    expect(state.discoveredClueIds).toEqual(clues().map((clue) => clue.id));
    expect(romance(state)).toEqual(romance(before));
    state = proceedFromObservation(state, state.revision);
    expect(discoverClue(state, clues()[0].id, state.revision)).toBe(state);
    expect(reload(state).discoveredClueIds).toHaveLength(clues().length);
  });

  it("rejects unknown, stale, guide-time and out-of-scene discoveries", () => {
    const initial = createGame();
    expect(startMapScene(initial, "missing")).toBe(initial);
    expect(discoverClue(initial, clues()[0].id, initial.revision)).toBe(
      initial,
    );
    let state = openLandmarkAt(initial, landmarkId());
    expect(discoverClue(state, clues()[0].id, state.revision)).toBe(state);
    state = readGuide(state);
    expect(discoverClue(state, "missing", state.revision)).toBe(state);
    expect(discoverClue(state, clues()[0].id, state.revision - 1)).toBe(state);
    expect(proceedFromObservation(state, state.revision - 1)).toBe(state);
  });

  it("blocks overlapping romance, names and quiz results while allowing sightseeing after the romance ending", () => {
    const fresh = explore();
    expect(openObservationLandmark(fresh)).toBe(landmarkId());
    expect(setNames(fresh, "違う", "名前")).toBe(fresh);
    const state = explore(seedCurrentFreeTime(createGame()));
    expect(beginTravelEvent(state, "mi_milano_cafe_01", "walk", state.revision, () => 0)).toBe(state);
    const free = seedCurrentFreeTime(createGame());
    // A date (a scene the map starts; docs/17 stage 4b) in progress.
    const dating = beginTravelEvent(free, "mi_milano_cafe_01", "walk", free.revision, () => 0);
    expect(dating.activeScene?.sceneId).toBe("mi_milano_cafe_01");
    expect(getTravelEventAvailability(dating, sceneId(), "walk").available).toBe(false);
    expect(startMapScene(dating, sceneId())).toBe(dating);
    const ended = currentEnding();
    expect(getTravelEventAvailability(ended, sceneId(), "walk").available).toBe(true);
    expect(explore(ended).endingReached).toBe(true);
  });
});
