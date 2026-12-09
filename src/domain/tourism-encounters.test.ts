import { describe, expect, it } from "vitest";
import { createGame, type GameState } from "./game";
import { openLandmarkObservation } from "../dev/scenario-builders";
import { advanceScene, chooseScene, observedLandmarkOfScene, insertedScenes, continueAfterScene, sceneCanFinish, finishScene, getObservationSceneAvailability, proceedFromObservation, startObservationScene } from "./scene";

const quizScenes = ["milano_galleria_01", "milano_la_scala_b01", "milano_brera_c01"];

function visit(landmarkId: string): GameState {
  const state = { ...createGame(), visitedLandmarkIds: [landmarkId],
    completedEpisodeIds: ["milano_duomo_episode", "milano_galleria_episode", "milano_last_supper_episode", "milano_castello_episode"],
    inventory: { blue_pick: "held" as const, galleria_ticket: "held" as const },
    // The quiz scenes played (the Galleria's, the specials B and C) and the wish done: its ticket talk follows it.
    doneSceneIds: [...quizScenes, "galleria_fortune"], seenSceneIds: [...quizScenes, "galleria_fortune"],
  };
  // The landmark's scene read to its observation (docs/17 stage 3b).
  const result = openLandmarkObservation(state, landmarkId);
  expect(result.activeScene?.call).toBe("observe");
  return result;
}

describe("automatic place encounters", () => {
  // Milan's encounters met from an observation (`# at: observe`; docs/17 stage 3a), in a Milan game (other journeys' encounters belong to their own cities; the scenes
  // before or after a landmark's main part start at those moments; a scene without a moment at a landmark, such as a quiz scene
  // the visit order or the map starts, the finale or the epilogue, is met at none: docs/17 stage 2).
  it.each(insertedScenes().filter((event) => event.cityId === "milano" && observedLandmarkOfScene(event.id)).map((event) => [event.id, observedLandmarkOfScene(event.id)!]))
    ("introduces %s when its location and existing conditions are met", (id, landmarkId) => {
      const state = visit(landmarkId);
      expect(getObservationSceneAvailability(state, id).available).toBe(true);
      const next = startObservationScene(state, id, state.revision);
      expect(next.activeScene?.sceneId).toBe(id);
      expect(next.occasion?.started).toContain(id);
    });

  it("runs newly unlocked encounters in sequence without repeating deferred choices", () => {
    let state = visit("galleria_vittorio_emanuele_ii");
    const inventory = { ...state.inventory };
    delete inventory.galleria_ticket;
    state = { ...state, inventory };
    state = proceedFromObservation(state, state.revision);
    const seen: string[] = [];
    for (let i = 0; state.observingScene && state.activeScene && i < 240; i++) {
      const active = state.activeScene;
      if (seen.at(-1) !== active.sceneId) seen.push(active.sceneId);
      const before = state;
      const choiceId = active.sceneId === "galleria_fortune" ? "believe" : "later";
      let next: GameState;
      if (active.frame.choices.length) next = chooseScene(state, active.frame.choices.find((choice) => choice.optionId === choiceId)!.index, state.revision);
      else if (sceneCanFinish(state)) next = finishScene(state, state.revision);
      else next = advanceScene(state, state.revision);
      state = continueAfterScene(before, next, () => 0);
    }
    expect(seen).toEqual(["galleria_fortune", "milano_galleria_ticket_gift"]);
    // Back at the scene's observation, nothing else waiting there.
    expect(state.activeScene?.call).toBe("observe");
    expect(state.occasion?.started).toEqual(seen);
    expect(state.inventory.galleria_ticket).toBe("held");
    expect(getObservationSceneAvailability(state, "milano_galleria_ticket_gift").available).toBe(false);
  });
});
