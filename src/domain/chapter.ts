import { t } from "../i18n";
import { applyDoneEffects, sceneById, sceneWithoutMoment } from "./scene-effects";
import { mainScene } from "./reservations";
import {
  battles,
  cityContents,
  landmarks,
  episodes,
  scenes,
  type EpisodeDefinition,
} from "../content";
import { getJourneyForCity } from "../content/journeys";
import { openLandmarkVisit } from "./tourism";
import { advanceRunningOccasion } from "./occasion-hooks";
import { getActiveBattleContent, leaveBattle } from "./battle";
import { canReadCityEpilogue } from "./epilogue";
import { meets } from "./conditions";
import type { GameState, Availability } from "./game";
import { withLivedTimes } from "./lived-times";

/**
 * Whether the episode shows on the map: its `when` when written (stage 2b), else every requiredEpisodeIds episode completed.
 * A completed episode stays unlocked.
 */
export function isEpisodeUnlocked(
  state: GameState,
  episode: EpisodeDefinition,
): boolean {
  if (episode.cityId !== state.currentCityId) return false;
  if (state.completedEpisodeIds.includes(episode.id)) return true;
  if (episode.when) return meets(state, episode.when);
  return episode.requiredEpisodeIds.every((id) => state.completedEpisodeIds.includes(id));
}

/** A landmark's scene (its sceneId; docs/17 stage 2c-2): the episode's quiz, or a special quiz the map starts. */
export const landmarkScene = (landmarkId: string | null | undefined): string | undefined =>
  landmarks.find((item) => item.id === landmarkId)?.sceneId;
/** The episode's own scene: a finale's (docs/17 stage 2c-3a), or a landmark's episode's quiz (its landmark's scene; stage 2c-2). */
export const episodeScene = (episode: EpisodeDefinition): string | undefined => episode.sceneId ?? landmarkScene(episode.landmarkId);
/** Whether the episode's own scene is done (episodeScene). */
export function episodePlayed(state: GameState, episode: EpisodeDefinition): boolean {
  const sceneId = episodeScene(episode);
  return !!sceneId && state.doneSceneIds.includes(sceneId);
}

/** The city finale's battle is explicitly owned (a battle at a landmark inherits its landmark's city). */
export function battleCityId(battleId: string): string | undefined {
  const battle = battles.find((item) => item.id === battleId);
  return battle?.landmarkId
    ? landmarks.find((item) => item.id === battle.landmarkId)?.cityId
    : battle?.cityId;
}

export function getNextEpisode(state: GameState): EpisodeDefinition | null {
  return (
    episodes.find(
      (episode) =>
        !state.completedEpisodeIds.includes(episode.id) &&
        isEpisodeUnlocked(state, episode),
    ) ?? null
  );
}
export function getCurrentEpisode(state: GameState): EpisodeDefinition {
  return (
    episodes.find((episode) =>
      state.activeEpilogue
        ? episode.id === state.activeEpilogue.episodeId
        : state.activeTourism
          ? episode.landmarkId === state.activeTourism.landmarkId
          // A landmark's quiz scene or a finale's (docs/17 stages 2c-2, 2c-3a).
          : !!state.activeScene && state.activeScene.sceneId === episodeScene(episode),
    ) ??
    getNextEpisode(state) ??
    episodes.find((episode) => episode.cityId === state.currentCityId)!
  );
}
export function getEpisodeAvailability(
  state: GameState,
  episodeId: string,
): Availability {
  const episode = episodes.find((item) => item.id === episodeId);
  if (!episode)
    return { available: false, reason: t("旅の予定が見つかりません。") };
  if (sceneOpen(state))
    return { available: false, reason: t("途中の場面を終えてから出発できます。") };
  if (!isEpisodeUnlocked(state, episode))
    return {
      available: false,
      reason: episode.kind !== "city_finale" ? t("先の観光エピソードを終えると出発できます。") : t("観光地を巡ると、このクイズへ進めます。"),
    };
  return { available: true, reason: "" };
}
/** A scene is open that an episode cannot start over. */
function sceneOpen(state: GameState): boolean {
  return !!(state.activeScene || state.activeDate || state.activeEpilogue || state.activeTourism ||
    (state.activeBattle && state.activeBattle.phase !== "result"));
}
export function canAccessFreeTime(_state: GameState): boolean {
  // The initial destination is a choice too; no sightseeing stop is mandatory first.
  return true;
}
/**
 * Start the episode's main part: a finale's scene (openFinaleScene), or the landmark's visit (its guide,
 * observation, or its scene at once, openLandmarkVisit). `mapChecked`: the departure from the map
 * already checked that the episode shows on the map (decision 21), so a trip's encounters before
 * the main part may have spent money or given items without refusing it; only an open scene
 * still refuses (stage 2b).
 */
export function startEpisode(
  state: GameState,
  episodeId = getCurrentEpisode(state).id,
  mapChecked = false,
): GameState {
  const episode = episodes.find((item) => item.id === episodeId);
  if (!episode || (mapChecked ? sceneOpen(state) || episode.cityId !== state.currentCityId : !getEpisodeAvailability(state, episodeId).available))
    return state;
  const next = state.activeBattle ? { ...state, activeBattle: null } : state;
  const started = episode.kind === "city_finale"
    ? openFinaleScene(next, episode.sceneId)
    : openLandmarkVisit(next, episode.landmarkId!, mapChecked);
  return started === next ? state : started;
}

/**
 * A city finale's scene outside the map (Debug, tests; docs/17 stage 2c-3a): in an occasion of its own (no map event), so the
 * scenes at it (`# at: scene <the finale's scene>`) run around it and its `# then:` goes on as the map's would.
 */
function openFinaleScene(state: GameState, sceneId: string | undefined): GameState {
  if (!sceneId || !sceneWithoutMoment(sceneId) || state.activeScene || state.activeBattle || state.occasion) return state;
  return advanceRunningOccasion({ ...state, occasion: { kind: "scene", cityId: state.currentCityId, sceneId, eventId: null, landmarkId: null,
    parts: ["scene"], ran: [], at: null, started: [] } });
}
export function enterFreeTime(
  state: GameState,
  expectedRevision: number,
): GameState {
  if (
    state.revision !== expectedRevision ||
    state.activeScene ||
    state.activeTourism ||
    state.activeDate ||
    state.activeEpilogue ||
    state.activeBattle?.phase !== "result" ||
    !canAccessFreeTime(state)
  )
    return state;
  return {
    ...state,
    revision: state.revision + 1,
    activeBattle: null,
  };
}
/**
 * The ways out of a battle's result screen: the city finale's 「エピローグへ進む」 while its
 * epilogue is unread (and no special battle is left), and leaving to free time, which a journey
 * that moves on after the epilogue (cityTransition after_epilogue) does not offer beside it.
 * The epilogue is the current city's, the one startCityEpilogue(state, state.currentCityId) opens.
 */
export function getBattleResultExits(state: GameState): { epilogue: boolean; leave: boolean } {
  const active = state.activeBattle;
  if (!active || active.phase !== "result" || state.activeTourism) return { epilogue: false, leave: false };
  const { battle } = getActiveBattleContent(active);
  const epilogue = battle.scope === "city_finale" && battle.cityId === state.currentCityId && !specialSceneLeft(state) &&
    canReadCityEpilogue(state);
  const automatic = getJourneyForCity(state.currentCityId)?.cityTransition === "after_epilogue";
  return { epilogue, leave: !(automatic && epilogue) };
}

/**
 * A special quiz of the city still to play (as the special battles were): a landmark's scene that is no episode's, the map
 * starts (a map event of its ID), shows on the map now (its `# when:`) and is not done (docs/17 stage 2c-2).
 */
function specialSceneLeft(state: GameState): boolean {
  const events = cityContents[state.currentCityId]?.travel.events ?? [];
  return landmarks.some((landmark) => {
    const scene = landmark.cityId === state.currentCityId && landmark.sceneId ? sceneById(landmark.sceneId) : undefined;
    return !!scene && !episodes.some((episode) => episode.landmarkId === landmark.id) && events.some((event) => event.id === scene.id) &&
      !state.doneSceneIds.includes(scene.id) && meets(state, scene.when);
  });
}

/**
 * Leaving a battle's result screen: a special battle returns to its place, the others to free time.
 * The screen's 「街歩きへ戻る／進む」 is leaveBattleToFreeTime (encounter.ts), which then meets the
 * encounters after a landmark's main part.
 */
export function leaveBattleResult(state: GameState, expectedRevision: number, nextRoll?: () => number): GameState {
  const active = state.activeBattle;
  if (!active || active.phase !== "result" || state.activeTourism) return state;
  const left = getActiveBattleContent(active).battle.reasoning
    ? leaveBattle(state, expectedRevision)
    : enterFreeTime(state, expectedRevision);
  // The battle (its result screen included) is one part of its occasion: what follows runs now (stage 3b).
  return left === state ? state : advanceRunningOccasion(left, nextRoll);
}

/**
 * Records the episodes whose quiz is played (episodePlayed); only a finale marks the whole city. completedEpisodeIds only grows
 * at its end, so it is the order the episodes were completed in.
 */
function recordEpisodes(state: GameState): GameState {
  const completedEpisodeIds = [...state.completedEpisodeIds];
  const completedCityIds = [...state.completedCityIds];
  for (const episode of episodes) {
    if (!episodePlayed(state, episode)) continue;
    // A finale with `when` is not checked again once played (4.2): its condition may have turned false.
    if (
      episode.kind === "city_finale" && !episode.when &&
      !episode.requiredEpisodeIds.every((id) => completedEpisodeIds.includes(id))
    )
      continue;
    if (!completedEpisodeIds.includes(episode.id))
      completedEpisodeIds.push(episode.id);
    if (
      episode.kind === "city_finale" &&
      !completedCityIds.includes(episode.cityId)
    )
      completedCityIds.push(episode.cityId);
  }
  if (completedEpisodeIds.length === state.completedEpisodeIds.length && completedCityIds.length === state.completedCityIds.length)
    return state;
  // A new episode is the latest thing finished: 前回までのあらすじ no longer follows a date or a 話 before it (recapId).
  const { recapId: _recap, ...rest } = state;
  // Each episode completed now is timed for 旅の記録 (lived-times.ts).
  return withLivedTimes({ ...(completedEpisodeIds.length > state.completedEpisodeIds.length ? rest : state), completedEpisodeIds, completedCityIds },
  completedEpisodeIds.slice(state.completedEpisodeIds.length));
}
/** A battle's result: the episodes (and the city) its play completes. */
/** An episode's scene done for the first time (docs/17 stages 2c-2, 2c-3a): the episode (a finale: and its city) is completed. */
export function recordSceneEpisodes(state: GameState, sceneId: string): GameState {
  return episodes.some((episode) => episodeScene(episode) === sceneId) ? recordEpisodes(state) : state;
}
export function recordGuideRead(
  state: GameState,
  landmarkId: string,
): GameState {
  const first = !state.completedGuideIds.includes(landmarkId);
  let next = first ? { ...state, completedGuideIds: [...state.completedGuideIds, landmarkId] } : state;
  // The guide's main # on_done: (its knot's head): the first time it is read to its end (decision 37).
  const doneScene = first ? mainScene({ guide: landmarkId }) : undefined;
  if (doneScene) next = applyDoneEffects(next, doneScene.id, doneScene.done);
  return next;
}
/**
 * Whether a scene's clear tag (`# on_done: clear`, a choice's `# clear`; docs/17 stage 2b) may have cleared the city: such a scene
 * of the city (or of the journey's scenario) was seen, or is running with a `# clear` choice made (applied with the choice).
 */
function clearedByScene(state: GameState, cityId: string): boolean {
  return scenes.some((scene) => (scene.cityId === cityId || scene.cityId === undefined) && (
    ((scene.done.clear || scene.options.some((option) => option.clear)) && state.seenSceneIds.includes(scene.id)) ||
    (state.activeScene?.sceneId === scene.id && state.activeScene.chosen.some((item) =>
      scene.options.some((option) => option.id === item.optionId && option.clear)))));
}

export function validateJourneyState(state: GameState): void {
  for (const id of state.completedEpisodeIds) {
    const episode = episodes.find((item) => item.id === id);
    // An episode with `when` is checked only for its played battle (4.2): money or items may have changed since.
    if (
      !episode ||
      !episodePlayed(state, episode) ||
      (!episode.when && !episode.requiredEpisodeIds.every((required) => state.completedEpisodeIds.includes(required)))
    )
      throw new Error("観光エピソードのクリア記録が一致しません。");
  }
  for (const episode of episodes) {
    if (
      episodePlayed(state, episode) !==
      state.completedEpisodeIds.includes(episode.id)
    )
      throw new Error("完了したクイズと観光エピソードの記録が一致しません。");
    // A finale completed clears its city; a city cleared otherwise was cleared by a scene's clear tag (docs/17 stage 2b).
    if (
      episode.kind === "city_finale" &&
      state.completedEpisodeIds.includes(episode.id) &&
      !state.completedCityIds.includes(episode.cityId)
    )
      throw new Error("都市クリアの記録が一致しません。");
  }
  for (const id of state.completedCityIds) {
    if (!cityContents[id]) throw new Error("都市の記録が見つかりません。");
    if (!episodes.some((episode) => episode.kind === "city_finale" && episode.cityId === id && state.completedEpisodeIds.includes(episode.id)) &&
        !clearedByScene(state, id))
      throw new Error("都市クリアの記録が一致しません。");
  }
  // A guide is read at a landmark of an episode, or at one with a scene (a special quiz's; docs/17 stage 2c-2).
  for (const id of state.completedGuideIds)
    if (
      (!episodes.some((episode) => episode.landmarkId === id) && !landmarkScene(id)) ||
      !state.visitedLandmarkIds.includes(id)
    )
      throw new Error("案内の読了記録が一致しません。");
}
