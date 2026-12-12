import { landmarks, scenes, tourismClues, sceneGivenClueIds } from "../content";
import type { GameState } from "./game";
import { sceneById } from "./scene-effects";

/** The clues the observation image marks (ObservationViewer): the landmark's hotspots that have a region. */
export function observationHotspots(landmarkId: string) {
  const clueIds = landmarks.find((item) => item.id === landmarkId)?.clueIds ?? [];
  return clueIds.flatMap((id) => tourismClues.filter((clue) => clue.id === id && clue.kind === "hotspot" && clue.region !== null));
}

/**
 * The landmark whose observation is open now: a scene's at its `-> observe ->` (the landmark of its `# observe:`; docs/17 stage 3a).
 * None otherwise.
 */
export function openObservationLandmark(state: Pick<GameState, "activeScene">): string | undefined {
  const active = state.activeScene;
  return active?.call === "observe" ? sceneById(active.sceneId)?.observe : undefined;
}

/**
 * The documents the clue book lists for reading now (「資料を読む」 on those not yet read): the
 * landmark's documents while its observation is open, none otherwise.
 */
export function getReadableDocumentIds(state: GameState): string[] {
  const landmarkId = openObservationLandmark(state);
  if (!landmarkId) return [];
  return tourismClues.filter((clue) => clue.kind === "document" && clue.landmarkId === landmarkId).map((clue) => clue.id);
}

/** What an open observation still lets the player find: its marked hotspots and the documents the clue book offers to read. */
export function getDiscoverableClueIds(state: GameState): string[] {
  const landmarkId = openObservationLandmark(state);
  if (!landmarkId) return [];
  return [...observationHotspots(landmarkId).map((clue) => clue.id), ...getReadableDocumentIds(state)]
    .filter((id) => !state.discoveredClueIds.includes(id));
}

/** Hotspots and documentary cards share stable clue IDs; repeated discoveries are harmless. */
export function discoverClue(
  state: GameState,
  clueId: string,
  expectedRevision: number,
): GameState {
  const landmarkId = openObservationLandmark(state);
  const clue = tourismClues.find((item) => item.id === clueId);
  if (
    state.revision !== expectedRevision ||
    !landmarkId ||
    !clue ||
    clue.landmarkId !== landmarkId ||
    state.discoveredClueIds.includes(clueId)
  )
    return state;
  return {
    ...state,
    revision: state.revision + 1,
    discoveredClueIds: [...state.discoveredClueIds, clueId],
  };
}

/**
 * Whether a clue may be in the saved records (2026-11-18): it exists, and a scene that opens its observation (`# observe:`) has
 * started — seen, or running now (docs/17 stage 3c-2: an observation finds it there) — or a scene gives it (`# clue:`,
 * `# on_done: clue`: heard in conversation, anywhere). `given`: sceneGivenClueIds(), passed when many clues are checked at once.
 */
export function clueRecordAllowed(state: Pick<GameState, "seenSceneIds" | "activeScene" | "observingScene">, clueId: string,
  given: ReadonlySet<string> = sceneGivenClueIds()): boolean {
  const clue = tourismClues.find((item) => item.id === clueId);
  if (!clue) return false;
  if (given.has(clueId)) return true;
  const started = new Set([...state.seenSceneIds, state.activeScene?.sceneId, state.observingScene?.sceneId]);
  return scenes.some((scene) => scene.observe === clue.landmarkId && started.has(scene.id));
}

export function validateTourismState(state: GameState): void {
  const given = sceneGivenClueIds();
  for (const id of state.discoveredClueIds)
    if (!clueRecordAllowed(state, id, given)) throw new Error("手がかりの発見記録が一致しません。");
}
