import { t } from "../i18n";
import { z } from "zod";
import { sceneConditionReader } from "./scene-conditions";
import { recordGuideRead, isEpisodeUnlocked } from "./chapter";
import {
  battles,
  episodes,
  landmarks,
  tourismClues,
  getCityStoryBackground,
  sceneGivenClueIds,
} from "../content";
import { hasObservation } from "../content/tourism-schemas";
import {
  beginStory,
  continueStory,
  selectStoryChoice,
  storyFingerprint,
  storyFrameSchema,
  validateStorySnapshot,
  type StoryStep,
} from "../story/runtime";
import type { Availability, GameState } from "./game";
import { applyChoiceEffects, choiceDisplay, sceneOption, type ChoiceDisplay } from "./scene-effects";
import { sceneOfAddress } from "./reservations";
import { evaluateProgression, getPlayerAddress } from "./date-rules";
import { advanceRunningOccasion as advanceOccasion } from "./occasion-hooks";

export const activeTourismSchema = z
  .object({
    landmarkId: z.string().min(1),
    phase: z.enum(["guide", "exploring"]),
    contentHash: z.string().min(1),
    storyState: z.string().nullable(),
    frame: storyFrameSchema.nullable(),
    /** The guide was opened again from the observation (「観光案内をもう一度読む」): its choices apply no effect (stage 3a, decision 10). */
    replay: z.literal(true).optional(),
    /** The guide's choices made so far (Ink's turn; stage 3a). */
    chosenCount: z.number().int().positive().optional(),
  })
  .strict();
export type ActiveTourism = z.infer<typeof activeTourismSchema>;

/** Only the running guide needs a fingerprint. Replacing the image does not invalidate a visit. */
export function tourismFingerprint(landmarkId: string): string {
  const landmark = landmarks.find((item) => item.id === landmarkId);
  if (!landmark) throw new Error("観光地が見つかりません。");
  // A landmark without a guide (stage 2b) has only its observation to resume.
  return landmark.guideStoryId ? `${landmark.guideStoryId}:${storyFingerprint(landmark.guideStoryId)}` : `${landmarkId}:no-guide`;
}

export function activeGuideStoryId(active: ActiveTourism): string | null {
  const current = landmarks.find((item) => item.id === active.landmarkId);
  try { if (current && active.contentHash === tourismFingerprint(active.landmarkId)) return current.guideStoryId ?? null; }
  catch { /* Missing or changed content must not be resumed. */ }
  return null;
}

/** Whether the landmark has a guide to read (re-read) on its visits. */
export function landmarkHasGuide(landmarkId: string): boolean {
  return !!landmarks.find((item) => item.id === landmarkId)?.guideStoryId;
}

/**
 * Whether the landmark's visit can open now. `mapChecked`: the departure from the map already
 * checked when the visit shows on the map (decision 21), so it is not checked again (stage 2b).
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
  if (state.activeDate || state.activeEpilogue)
    return {
      available: false,
      reason: t("途中の恋愛会話を終えてから訪ねられます。"),
    };
  if (state.activeTourism && state.activeTourism.landmarkId !== landmarkId)
    return {
      available: false,
      reason: t("今の観光画面を閉じてから訪ねられます。"),
    };
  if (
    state.activeBattle &&
    battles.find((item) => item.id === state.activeBattle!.battleId)
      ?.landmarkId !== landmarkId
  )
    return { available: false, reason: t("今のクイズと同じ観光地へ戻れます。") };
  const episode = mapChecked ? undefined : episodes.find((item) => item.landmarkId === landmarkId);
  if (
    episode &&
    !isEpisodeUnlocked(state, episode) &&
    !(episode.battleId && state.activeBattle?.battleId === episode.battleId) &&
    state.activeTourism?.landmarkId !== landmarkId
  )
    return {
      available: false,
      reason: t("先の観光エピソードを終えると訪ねられます。"),
    };
  return { available: true, reason: "" };
}

function fromGuide(active: ActiveTourism, result: StoryStep): ActiveTourism {
  // A guide may have choices from stage 3a; their tags apply from the scene table (chooseTourismGuide), never Ink's # effect:.
  if (result.effects.length)
    throw new Error("観光案内に恋愛効果を含められません。");
  return { ...active, storyState: result.storyState, frame: result.frame };
}

/** The scene of a landmark's guide (its tags), by the guide's address. */
const guideScene = (landmarkId: string) => sceneOfAddress(landmarks.find((item) => item.id === landmarkId)?.guideStoryId);

/** How a choice of the open guide shows (decision 43): its tags from the guide's scene (a place file's knot or its file's choices). */
export function guideChoiceDisplay(state: GameState, index: number): ChoiceDisplay {
  const active = state.activeTourism;
  const choice = active?.phase === "guide" ? active.frame?.choices.find((item) => item.index === index) : undefined;
  if (!active || !choice) return { show: "grey", reason: t("この選択肢は使えません。") };
  const scene = guideScene(active.landmarkId);
  const option = sceneOption(scene, choice.optionId);
  if (scene && choice.optionId !== undefined && !option) return { show: "hidden" };
  return choiceDisplay(state, option);
}

/** Choose in the guide: its tags apply first (not when re-read), then Ink goes on (4.4). */
export function chooseTourismGuide(state: GameState, index: number, expectedRevision: number, nextRoll?: () => number): GameState {
  const active = state.activeTourism;
  if (state.revision !== expectedRevision || !active || active.phase !== "guide" || !active.frame || !active.storyState ||
      guideChoiceDisplay(state, index).show !== "open") return state;
  const storyId = activeGuideStoryId(active);
  if (!storyId) throw new Error("観光案内の旧版が見つかりません。");
  const choice = active.frame.choices.find((item) => item.index === index)!;
  const scene = guideScene(active.landmarkId);
  const option = sceneOption(scene, choice.optionId);
  const revision = state.revision + 1;
  const applied = option && scene && !active.replay ? applyChoiceEffects(state, scene.id, option, nextRoll) : { state };
  // The romance progress is read again before Ink goes on, as in an epilogue: the lines after the choice, and the saved
  // guide (which keeps the address it was given, as a reload checks it), read the new stage (2026-11-30: a stage reached
  // by a guide's choice kept the old address, and the saves until the guide's end read as unreadable).
  const next = option?.rel || option?.profile ? evaluateProgression(applied.state) : applied.state;
  const result: Record<string, string> = { player_address: getPlayerAddress(next),
    ...("profile" in applied && applied.profile ? { romance_result: applied.profile.result } : {}) };
  const step = selectStoryChoice(storyId, active.storyState, active.frame, index, next.memories, {}, result, next.inventory, sceneConditionReader(next));
  return { ...next, revision, activeTourism: fromGuide({ ...active, chosenCount: (active.chosenCount ?? 0) + 1 }, step) };
}

/**
 * Open the landmark's tourism: its guide on the first visit (when it has one), else its
 * observation (when it has one). A landmark with neither opens nothing here (openLandmarkVisit
 * starts its battle at once). `mapChecked`: see getTourismAvailability.
 */
export function openTourism(state: GameState, landmarkId: string, mapChecked = false): GameState {
  if (
    state.activeTourism ||
    !getTourismAvailability(state, landmarkId, mapChecked).available
  )
    return state;
  const landmark = landmarks.find((item) => item.id === landmarkId)!;
  const guide = !state.visitedLandmarkIds.includes(landmarkId) ? landmark.guideStoryId : undefined;
  if (!guide && !hasObservation(landmark)) return state;
  const active: ActiveTourism = {
    landmarkId,
    phase: guide ? "guide" : "exploring",
    contentHash: tourismFingerprint(landmarkId),
    storyState: null,
    frame: null,
  };
  return {
    ...state,
    revision: state.revision + 1,
    // A first visit without a guide is recorded as it opens (the observation needs the record).
    visitedLandmarkIds: guide ? state.visitedLandmarkIds : recordVisit(state, landmarkId),
    activeTourism: !guide
      ? active
      : fromGuide(
          active,
          beginStory(
            guide,
            state,
            { player_address: getPlayerAddress(state) },
            [], {}, getCityStoryBackground(state.currentCityId, state.travel.currentPlaceId), sceneConditionReader(state),
          ),
        ),
  };
}

/**
 * The guide of a landmark's visit, as its occasion starts it (stage 3b; occasion.ts): the visit is
 * already recorded and its main group decided, so this opens the guide whatever the record says.
 */
export function beginLandmarkGuide(state: GameState, landmarkId: string): GameState {
  const landmark = landmarks.find((item) => item.id === landmarkId);
  if (!landmark?.guideStoryId || state.activeTourism) return state;
  return { ...state, revision: state.revision + 1, activeTourism: fromGuide(
    { landmarkId, phase: "guide", contentHash: tourismFingerprint(landmarkId), storyState: null, frame: null },
    beginStory(landmark.guideStoryId, state, { player_address: getPlayerAddress(state) },
      [], {}, getCityStoryBackground(state.currentCityId, state.travel.currentPlaceId), sceneConditionReader(state))) };
}

/** The observation of a landmark's visit, as its occasion opens it (first, or again after an `after observe` scene). */
export function beginLandmarkObservation(state: GameState, landmarkId: string): GameState {
  const landmark = landmarks.find((item) => item.id === landmarkId);
  if (!landmark || !hasObservation(landmark) || state.activeTourism) return state;
  return { ...state, revision: state.revision + 1,
    activeTourism: { landmarkId, phase: "exploring", contentHash: tourismFingerprint(landmarkId), storyState: null, frame: null } };
}

/**
 * Open a visit of the landmark outside the map (Debug, tests; stage 2b): the guide (first visit)
 * or the observation as openTourism opens them; with neither, its scene starts at once and the
 * visit is recorded. The map condition is not checked again (`mapChecked`, decision 21).
 */
export function openLandmarkVisit(state: GameState, landmarkId: string, mapChecked: boolean): GameState {
  const opened = openTourism(state, landmarkId, mapChecked);
  if (opened !== state) return opened;
  const landmark = landmarks.find((item) => item.id === landmarkId);
  if (!landmark || state.activeTourism || hasObservation(landmark) ||
      (landmark.guideStoryId && !state.visitedLandmarkIds.includes(landmarkId)) ||
      !getTourismAvailability(state, landmarkId, mapChecked).available) return state;
  const started = startLandmarkScene({ ...state, visitedLandmarkIds: recordVisit(state, landmarkId) }, landmarkId, null);
  return started.activeScene ? started : state;
}

/**
 * The landmark's scene (its quiz; docs/17 stage 2c-2) after the part of a visit opened outside the map (Debug, tests): in a visit
 * of its own (no map event), positioned after that part, so the scene runs as its occasion's main part.
 */
function startLandmarkScene(state: GameState, landmarkId: string, after: "guide" | "observe" | null): GameState {
  const landmark = landmarks.find((item) => item.id === landmarkId);
  if (!landmark?.sceneId || state.activeScene || state.activeBattle || state.occasion) return state;
  return advanceOccasion({ ...state, occasion: { kind: "visit", eventId: null, landmarkId, parts: after ? [after, "scene"] : ["scene"],
    ran: after ? [after] : [], at: after === "guide" ? "main:guide" : after === "observe" ? "left:observe" : null, started: [] } });
}

function recordVisit(state: GameState, landmarkId: string): string[] {
  return state.visitedLandmarkIds.includes(landmarkId)
    ? state.visitedLandmarkIds
    : [...state.visitedLandmarkIds, landmarkId];
}

/** Close the guide: to the observation, or (a landmark without one) to its scene. Not counted as read here (the caller records it). */
function closeGuide(state: GameState, active: ActiveTourism): GameState {
  // In a visit's occasion (stage 3b) the guide is one main part: it closes, the occasion starts what follows (its order).
  if (state.occasion && !active.replay) return { ...state, revision: state.revision + 1, activeTourism: null };
  const landmark = landmarks.find((item) => item.id === active.landmarkId);
  // A landmark without an observation goes from its guide straight to its scene (stage 2b).
  if (landmark && !hasObservation(landmark)) {
    const visited = { ...state, revision: state.revision + 1, activeTourism: null, visitedLandmarkIds: recordVisit(state, active.landmarkId) };
    return startLandmarkScene(visited, active.landmarkId, "guide");
  }
  const { replay: _replay, chosenCount: _count, ...rest } = active;
  return {
    ...state,
    revision: state.revision + 1,
    visitedLandmarkIds: recordVisit(state, active.landmarkId),
    activeTourism: {
      ...rest,
      phase: "exploring",
      storyState: null,
      frame: null,
    },
  };
}

export function advanceTourismGuide(
  state: GameState,
  expectedRevision: number,
): GameState {
  const active = state.activeTourism;
  if (
    state.revision !== expectedRevision ||
    !active ||
    active.phase !== "guide" ||
    !active.frame ||
    !active.storyState
  )
    return state;
  if (active.frame.ended) {
    // Read to its end: counted as read first, so what follows in the occasion reads the record (`guide <landmark>`).
    const read = recordGuideRead(closeGuide(state, active), active.landmarkId);
    // Its # on_done: rel moves the romance as every other change does (2026-11-30: the stage stayed, and a date it opens
    // did not show until another change). Here, not in chapter.ts: that module reads no value of game.ts (a cycle there
    // left the game's state schema unread as the journey's content loaded).
    const moved = read.affection !== state.affection || read.trust !== state.trust || read.spark !== state.spark;
    return advanceOccasion(moved ? evaluateProgression(read) : read);
  }
  if (active.frame.choices.length) return state;
  const storyId = activeGuideStoryId(active);
  if (!storyId) throw new Error("観光案内の旧版が見つかりません。");
  return {
    ...state,
    revision: state.revision + 1,
    activeTourism: fromGuide(
      active,
      continueStory(storyId, active.storyState, active.frame, state.memories, {}, state.inventory, sceneConditionReader(state)),
    ),
  };
}

/** Reading the guide again from the observation; its reward still has one stable ID. */
export function replayTourismGuide(
  state: GameState,
  expectedRevision: number,
): GameState {
  const active = state.activeTourism;
  if (
    state.revision !== expectedRevision ||
    !active ||
    active.phase !== "exploring"
  )
    return state;
  const landmark = landmarks.find((item) => item.id === active.landmarkId)!;
  if (!landmark.guideStoryId) return state;
  const next = {
    ...active,
    phase: "guide" as const,
    contentHash: tourismFingerprint(active.landmarkId),
    replay: true as const,
  };
  return {
    ...state,
    revision: state.revision + 1,
    activeTourism: fromGuide(
      next,
      beginStory(landmark.guideStoryId, state, {
        player_address: getPlayerAddress(state),
      }, [], {}, getCityStoryBackground(state.currentCityId, state.travel.currentPlaceId), sceneConditionReader(state)),
    ),
  };
}

export function closeTourism(
  state: GameState,
  expectedRevision: number,
): GameState {
  if (state.revision !== expectedRevision || !state.activeTourism) return state;
  // Leaving the visit closes its occasion (nothing else of it runs) and settles its trip's window.
  const trip = state.occasion ? state.travel.activeEvent : null;
  return { ...state, revision: state.revision + 1, activeTourism: null, occasion: state.activeBattle ? state.occasion : null,
    travel: trip && !state.activeBattle ? { ...state.travel, minute: trip.endMinute, activeEvent: null } : state.travel };
}

/** The clues the observation image marks (ObservationViewer): the landmark's hotspots that have a region. */
export function observationHotspots(landmarkId: string) {
  const clueIds = landmarks.find((item) => item.id === landmarkId)?.clueIds ?? [];
  return clueIds.flatMap((id) => tourismClues.filter((clue) => clue.id === id && clue.kind === "hotspot" && clue.region !== null));
}

/**
 * The documents the clue book lists for reading now (「資料を読む」 on those not yet read): the
 * landmark's documents while its observation is open, none otherwise.
 */
export function getReadableDocumentIds(state: GameState): string[] {
  const active = state.activeTourism;
  if (!active || active.phase !== "exploring") return [];
  return tourismClues.filter((clue) => clue.kind === "document" && clue.landmarkId === active.landmarkId).map((clue) => clue.id);
}

/** What an open observation still lets the player find: its marked hotspots and the documents the clue book offers to read. */
export function getDiscoverableClueIds(state: GameState): string[] {
  const active = state.activeTourism;
  if (!active || active.phase !== "exploring") return [];
  return [...observationHotspots(active.landmarkId).map((clue) => clue.id), ...getReadableDocumentIds(state)]
    .filter((id) => !state.discoveredClueIds.includes(id));
}

/** Hotspots and documentary cards share stable clue IDs; repeated discoveries are harmless. */
export function discoverClue(
  state: GameState,
  clueId: string,
  expectedRevision: number,
): GameState {
  const active = state.activeTourism;
  const clue = tourismClues.find((item) => item.id === clueId);
  if (
    state.revision !== expectedRevision ||
    !active ||
    active.phase !== "exploring" ||
    !clue ||
    clue.landmarkId !== active.landmarkId ||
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
 * The observation's 「進む」 outside its occasion's flow: back to a running battle, the visit's next part in its occasion, or
 * (an observation opened outside the map: Debug, tests) the landmark's scene. Exploration is optional.
 */
export function startTourismBattle(
  state: GameState,
  expectedRevision: number,
): GameState {
  const active = state.activeTourism;
  if (state.revision !== expectedRevision || !active) return state;
  const landmark = landmarks.find((item) => item.id === active.landmarkId)!;
  const next = {
    ...state,
    activeTourism: null,
    visitedLandmarkIds: recordVisit(state, active.landmarkId),
  };
  if (state.activeBattle) return { ...next, revision: state.revision + 1 };
  // In a visit's occasion the observation is left for its next part (its order; stage 3b).
  if (state.occasion?.at === "main:observe" && active.phase === "exploring")
    return advanceOccasion({ ...next, revision: state.revision + 1, occasion: { ...state.occasion, at: "left:observe" } });
  return startLandmarkScene({ ...next, revision: state.revision + 1 }, landmark.id, "observe");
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
  const active = state.activeTourism;
  if (!active) return;
  const landmark = landmarks.find((item) => item.id === active.landmarkId);
  if (!landmark || landmark.cityId !== state.currentCityId || state.activeDate || state.activeEpilogue)
    throw new Error("観光の進行状態を確認できません。");
  const episode = episodes.find(
    (item) => item.landmarkId === active.landmarkId,
  );
  // A map condition (`when`) was checked on departing and may have turned false since (decision 21).
  if (episode && !episode.when && !isEpisodeUnlocked(state, episode))
    throw new Error("未解放の観光地の途中記録です。");
  if (active.phase === "exploring" && !hasObservation(landmark))
    throw new Error("観察のない観光地の途中記録です。");
  if (
    state.activeBattle &&
    battles.find((item) => item.id === state.activeBattle!.battleId)
      ?.landmarkId !== active.landmarkId
  )
    throw new Error("観光地と途中のクイズが一致しません。");
  if (active.phase === "guide") {
    const storyId = activeGuideStoryId(active);
    if (
      !storyId ||
      !active.frame ||
      !active.storyState
    )
      throw new Error(
        "観光案内が更新されたか、途中の案内が一致しません。元のデータは保管されています。",
      );
    validateStorySnapshot(
      storyId!,
      active.storyState,
      active.frame,
      {
        playerName: state.playerName,
        heroineName: state.heroineName,
        choiceCount: active.chosenCount ?? 0,
        variables: { player_address: getPlayerAddress(state) },
      },
    );
  } else if (
    !state.visitedLandmarkIds.includes(active.landmarkId) ||
    active.frame !== null ||
    active.storyState !== null ||
    active.replay !== undefined || active.chosenCount !== undefined
  )
    throw new Error("観察の進行記録が一致しません。");
}
