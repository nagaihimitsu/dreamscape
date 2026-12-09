import { t } from "../i18n";
import { landmarks, tourismClues, sceneGivenClueIds } from "../content";
import { meets } from "./conditions";
import type { Availability, GameState } from "./game";
import { sceneById } from "./scene-effects";
import { advanceRunningOccasion as advanceOccasion } from "./occasion-hooks";

/**
 * Whether the landmark's visit can open now (its scene; docs/17 stage 3b): outside the map, its scene's `# when:` (the map
 * condition of its map event, which has the scene's ID). `mapChecked`: the departure from the map already checked when the visit
 * shows on the map (decision 21), so it is not checked again (stage 2b).
 */
export function getTourismAvailability(
  state: GameState,
  landmarkId: string,
  mapChecked = false,
): Availability {
  if (!landmarks.some((item) => item.id === landmarkId && item.cityId === state.currentCityId))
    return { available: false, reason: t("観光地が見つかりません。") };
  if (state.activeScene)
    return { available: false, reason: t("途中の交流を終えてから訪ねられます。") };
  if (state.activeDate)
    return {
      available: false,
      reason: t("途中の恋愛会話を終えてから訪ねられます。"),
    };
  const sceneId = landmarks.find((item) => item.id === landmarkId)?.sceneId;
  if (!mapChecked && sceneId && !state.doneSceneIds.includes(sceneId) && !meets(state, sceneById(sceneId)?.when))
    return {
      available: false,
      reason: t("先の観光エピソードを終えると訪ねられます。"),
    };
  return { available: true, reason: "" };
}

/**
 * Open a visit of the landmark outside the map (Debug, tests; stage 2b): its occasion of its own (no map event), which starts its
 * scene (its guide and observation are in it: docs/17 stage 3b) after the visit's negative scenes, as the map's would. The visit is
 * recorded as it opens. Unchanged when the landmark has no scene or its scene does not start. The map condition is not checked
 * again (`mapChecked`, decision 21).
 */
export function openLandmarkVisit(state: GameState, landmarkId: string, mapChecked: boolean): GameState {
  const landmark = landmarks.find((item) => item.id === landmarkId);
  if (!landmark?.sceneId || state.occasion || !getTourismAvailability(state, landmarkId, mapChecked).available) return state;
  const visited = state.visitedLandmarkIds.includes(landmarkId) ? state.visitedLandmarkIds : [...state.visitedLandmarkIds, landmarkId];
  const opened = advanceOccasion({ ...state, visitedLandmarkIds: visited,
    occasion: { kind: "visit", eventId: null, landmarkId, parts: ["scene"], ran: [], at: null, started: [] } });
  return opened.activeScene ? opened : state;
}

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
 * Whether a clue may be in the saved records (2026-11-18): it exists, and its landmark was visited (an observation finds it
 * there) or a scene gives it (`# clue:`, `# on_done: clue`: heard in conversation, anywhere). `given`: sceneGivenClueIds(),
 * passed when many clues are checked at once.
 */
export function clueRecordAllowed(state: Pick<GameState, "visitedLandmarkIds">, clueId: string, given: ReadonlySet<string> = sceneGivenClueIds()): boolean {
  const clue = tourismClues.find((item) => item.id === clueId);
  return !!clue && (state.visitedLandmarkIds.includes(clue.landmarkId) || given.has(clueId));
}

export function validateTourismState(state: GameState): void {
  const knownLandmarks = new Set(landmarks.map((item) => item.id));
  if (state.visitedLandmarkIds.some((id) => !knownLandmarks.has(id)))
    throw new Error("訪問した観光地が見つかりません。");
  const given = sceneGivenClueIds();
  for (const id of state.discoveredClueIds)
    if (!clueRecordAllowed(state, id, given)) throw new Error("手がかりの発見記録が一致しません。");
}
