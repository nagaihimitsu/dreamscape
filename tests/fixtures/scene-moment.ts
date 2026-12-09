import {
  landmarkOfScene, observedLandmarkOfScene, sceneVisitSlot, getObservationSceneAvailability, startObservationScene,
} from "../../src/domain/scene";
import { landmarks } from "../../src/content";
import { advanceOccasion } from "../../src/domain/occasion";
import type { Availability, GameState } from "../../src/domain/game";
import { openLandmarkObservation, playMomentUntil, startInsertedScene } from "../../src/dev/scenario-builders";
import { isSceneOpen } from "../../src/domain/game-state-schema";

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

/** Back in free time: an open moment (a visit at its observation…) is played to its end, as a player goes on. */
function inFreeTime(state: GameState): GameState {
  return isSceneOpen(state) ? playMomentUntil(state, (current) => !isSceneOpen(current)) : state;
}

/**
 * A new visit of the landmark, its scene played to its observation (`-> observe ->`; docs/17 stage 3b: a landmark's guide and
 * observation are in its scene): an open moment is played to its end first.
 */
export function observeLandmark(state: GameState, landmarkId: string): GameState {
  return openLandmarkObservation(inFreeTime(state), landmarkId);
}

/** Whether a new observation of the encounter's landmark would offer it (the reason when not). */
export function sceneOffered(state: GameState, sceneId: string): Availability {
  return getObservationSceneAvailability(observeLandmark(state, observedLandmarkOfScene(sceneId) ?? landmarkOf(sceneId)), sceneId);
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
  const observed = observedLandmarkOfScene(sceneId);
  // Met from the landmark's observation (`# at: observe`; docs/17 stage 3a) below; else at its visit.
  if (!observed) {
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
  const observing = observeLandmark(state, observed);
  return startObservationScene(observing, sceneId, observing.revision);
}
