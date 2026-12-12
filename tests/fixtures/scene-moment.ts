import {
  landmarkOfScene, observedLandmarkOfScene, getObservationSceneAvailability, startObservationScene,
} from "../../src/domain/scene";
import type { Availability, GameState } from "../../src/domain/game";
import { landmarkSceneId, openLandmarkObservation, playMomentUntil, startInsertedScene, startMapScene } from "../../src/dev/scenario-builders";
import { isSceneOpen } from "../../src/domain/game-state-schema";

// An encounter never starts from free time (that start was removed with the save
// format v14; condition system decision 7). These helpers meet one at its
// landmark's map scene (from its observation, `# at: observe`, or before or after the scene by its
// # priority:; docs/17 stage 3c-2) with the game's own functions, for unit tests whose states are
// planted or built. The scenes of other moments (a date, the finale, the hotel,
// a trip…; stage 4) run through their moment instead (occasion.ts, moments.ts).

const landmarkOf = (sceneId: string): string => {
  const landmarkId = landmarkOfScene(sceneId);
  if (!landmarkId) throw new Error(`${sceneId} is not an inserted scene met at a landmark's scene`);
  return landmarkId;
};

/** Back in free time: an open moment (a scene at its observation…) is played to its end, as a player goes on. */
function inFreeTime(state: GameState): GameState {
  return isSceneOpen(state) ? playMomentUntil(state, (current) => !isSceneOpen(current)) : state;
}

/**
 * The landmark's scene opened anew, played to its observation (`-> observe ->`; docs/17 stage 3b: a landmark's guide and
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
 * landmark; before or after the landmark's scene, on a new departure from the map to it (walking).
 * When the moment does not offer it, the state is returned without that encounter (the observation,
 * the landmark's scene or free time).
 */
export function meetScene(state: GameState, sceneId: string, nextRoll: () => number = () => 0): GameState {
  const landmarkId = landmarkOf(sceneId);
  const observed = observedLandmarkOfScene(sceneId);
  // Met from the landmark's observation (`# at: observe`; docs/17 stage 3a) below; else at its scene.
  if (!observed) {
    // Before or after the landmark's scene: its map event's occasion (as Debug opens it).
    const free = inFreeTime(state);
    try { return startInsertedScene(free, sceneId, nextRoll()); }
    catch {
      // At the scene of a landmark the map no longer leads to: the scene played again as its map event opens it (docs/17
      // stages 2c-2, 3c-2), until this scene starts or the occasion ends.
      const quizSceneId = landmarkSceneId(landmarkId);
      const replay = quizSceneId ? startMapScene(free, quizSceneId) : free;
      if (replay === free) return free;
      return playMomentUntil(replay, (current) => current.activeScene?.sceneId === sceneId || !isSceneOpen(current));
    }
  }
  const observing = observeLandmark(state, observed);
  return startObservationScene(observing, sceneId, observing.revision);
}
