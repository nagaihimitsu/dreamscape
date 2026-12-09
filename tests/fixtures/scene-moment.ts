import {
  landmarkOfScene, observedLandmarkOfScene, sceneVisitSlot, getObservationSceneAvailability, startObservationScene,
} from "../../src/domain/scene";
import { landmarks } from "../../src/content";
import { advanceOccasion } from "../../src/domain/occasion";
import type { Availability, GameState } from "../../src/domain/game";
import { closeTourism, openTourism } from "../../src/domain/tourism";
import { finishTravelEventIfComplete } from "../../src/domain/travel-game";
import { playMomentUntil, startInsertedScene } from "../../src/dev/scenario-builders";
import { isSceneOpen } from "../../src/domain/game-state-schema";
import { readGuide } from "./read-guide";

// An encounter never starts from free time (that start was removed with the save
// format v14; condition system decision 7). These helpers meet one at its
// landmark's visit (from its observation, `# at: observe`, or before or after its main part by its
// # priority:) with the game's own functions, for unit tests whose states are
// planted or built. The scenes of other moments (a date, the finale, the hotel,
// a trip…; stage 4) run through their moment instead (occasion.ts, moments.ts).

const landmarkOf = (sceneId: string): string => {
  const landmarkId = landmarkOfScene(sceneId);
  if (!landmarkId) throw new Error(`${sceneId} is not an inserted scene met at a landmark's visit`);
  return landmarkId;
};

/** A new observation visit of the landmark: an open observation is closed first, a first visit skips its guide. */
export function observeLandmark(state: GameState, landmarkId: string): GameState {
  let next = state.activeTourism ? closeTourism(state, state.revision) : state;
  next = openTourism(next, landmarkId);
  if (next.activeTourism?.phase === "guide") next = readGuide(next);
  if (next.activeTourism?.landmarkId !== landmarkId || next.activeTourism.phase !== "exploring")
    throw new Error(`the observation of ${landmarkId} does not open in this state`);
  return next;
}

/** Whether a new observation of the encounter's landmark would offer it (the reason when not). */
export function sceneOffered(state: GameState, sceneId: string): Availability {
  return getObservationSceneAvailability(observeLandmark(state, landmarkOf(sceneId)), sceneId);
}

/** Back in free time: an open observation is closed and its map event settled, as the screen does. */
function inFreeTime(state: GameState): GameState {
  return state.activeTourism ? finishTravelEventIfComplete(state, closeTourism(state, state.revision)) : state;
}

/**
 * Meet the encounter at its moment with the given reaction ticket: in a new observation of its
 * landmark; before the main part, on a new departure from the map to the landmark (walking);
 * after it, on leaving the result of the landmark's battle played from free time. When the
 * moment does not offer it, the state is returned without that encounter (the observation, the
 * visit's main part or free time).
 */
export function meetScene(state: GameState, sceneId: string, nextRoll: () => number = () => 0): GameState {
  const landmarkId = landmarkOf(sceneId);
  const slot = sceneVisitSlot(sceneId);
  // Met from the landmark's observation (`# at: observe`; docs/17 stage 3a) below; else at its visit.
  if (!observedLandmarkOfScene(sceneId)) {
    // Before, after a part or after the main group: the visit's occasion from the map (as Debug opens it).
    const free = inFreeTime(state);
    try { return startInsertedScene(free, sceneId, nextRoll()); }
    catch {
      // After the quiz scene of a landmark the map no longer leads to: the scene played again in a visit of its own (docs/17
      // stage 2c-2), until this scene starts or the visit ends.
      if (slot !== "after" && slot !== "afterBattle") return free;
      const quizSceneId = landmarks.find((item) => item.id === landmarkId)!.sceneId;
      const replay = advanceOccasion({ ...free, occasion: { kind: "visit", eventId: null, landmarkId, parts: ["scene"], ran: [], at: null, started: [] } }, nextRoll);
      if (!quizSceneId || replay.activeScene?.sceneId !== quizSceneId) return free;
      return playMomentUntil(replay, (current) => current.activeScene?.sceneId === sceneId || !isSceneOpen(current));
    }
  }
  const observing = observeLandmark(state, landmarkId);
  return startObservationScene(observing, sceneId, observing.revision);
}
