import { getCityContent, scenes, storyState } from "../content";
import { storyScene } from "./moments";
import { completedDateCount } from "./romance-rules";
import type { GameState } from "./game-state-schema";
import { minimumHomeFare } from "./travel-routes";
import { getTransportMode, WALK_MODE_ID } from "../content/transport";
import { isTourOnlyPlace } from "../content/travel-schemas";
import { getUsableRoutes } from "./transport";

/** Cross-check the saved schedule, return fare and currently running scene. */
export function validateTravelState(state: GameState): void {
  const travel = state.travel;
  const { travel: cityTravel, travelSettings } = getCityContent(state.currentCityId);
  // A trip whose move waits for its scenes (stage 4): the party is still where it leaves, already paid for where it goes.
  const pending = state.occasion?.trip && !state.occasion.ran.includes("move") ? state.occasion.trip : undefined;
  const placeId = pending?.to ?? travel.currentPlaceId;
  // A running tour (tour stage 2a) has brought the party where no route goes: no fare home is kept until it ends (validateTourState).
  const touring = state.tour?.status === "running";
  if (!touring && [travel.currentPlaceId, pending?.to].some((id) => id !== undefined && isTourOnlyPlace(cityTravel.places.find((place) => place.id === id))))
    throw new Error("ツアー専用の地点にいる記録が一致しません。");
  if (travel.hotelPlaceId !== travelSettings.hotelPlaceId || travel.returnReserve > state.travelBudget ||
      !cityTravel.places.some((place) => place.id === travel.currentPlaceId) ||
      (travel.activeEvent && (!cityTravel.events.some((event) => event.id === travel.activeEvent!.eventId && event.placeId === travel.activeEvent!.placeId) ||
        travel.activeEvent.placeId !== placeId || travel.activeEvent.endMinute < travel.minute)))
    throw new Error("旅行の位置や時間枠が一致しません。");
  // A rental mode is usable once rented and stays usable in the city, so the saved reserve
  // (computed from the usable routes when it was set) never falls below this minimum.
  if (travel.rentedModeIds.some((modeId) => !getTransportMode(state.currentCityId, modeId)?.rental ||
      !getCityContent(state.currentCityId).travelSettings.rentals?.some((offer) => offer.modeId === modeId)))
    throw new Error("借りた乗り物の記録が一致しません。");
  // Rides are counted per declared mode other than walking, a rental mode only once rented (both end on departure).
  if (Object.keys(travel.rideCounts).some((modeId) => {
    const mode = getTransportMode(state.currentCityId, modeId);
    return !mode || modeId === WALK_MODE_ID || (!!mode.rental && !travel.rentedModeIds.includes(modeId));
  })) throw new Error("乗り物に乗った回数の記録が一致しません。");
  // Today's route (moveToPlace): places of this city (a tour's included), never the same place twice in a row.
  if (travel.todayPlaceIds.some((id, index) => !cityTravel.places.some((place) => place.id === id) || travel.todayPlaceIds[index - 1] === id))
    throw new Error("今日の行き先の記録が一致しません。");
  const returnMinute = travel.activeEvent?.endMinute ?? travel.minute;
  const requiredFare = touring ? 0 : minimumHomeFare(getUsableRoutes(state), placeId, travel.hotelPlaceId, returnMinute);
  if (requiredFare === undefined || travel.returnReserve < requiredFare || (touring && travel.returnReserve !== 0))
    throw new Error("帰路の交通費を確保できていません。");
  if (travel.activeEvent) {
    const id = travel.activeEvent.eventId;
    // An occasion (stage 3b) keeps the trip it opened for until it closes; a scene the map starts has the map event's ID.
    const sceneMatches = state.occasion ? state.occasion.eventId === id : state.activeScene?.sceneId === id;
    if (!sceneMatches) throw new Error("旅行の時間枠と進行中の場面が一致しません。");
  }
}

/** Check durable history and relationship records after subsystem validation. */
export function validateGameHistory(state: GameState): void {
  // A memory comes from a choice's # memory: tag (the scene table).
  const knownMemories = new Set(scenes.flatMap((scene) => scene.options.flatMap((option) => option.memory ?? [])));
  if (
    (state.recapId !== undefined && !(storyScene(state.recapId) && state.doneSceneIds.includes(state.recapId))) ||
    state.memories.some((id) => !knownMemories.has(id))
  )
    throw new Error("保存データの参照先が見つかりません。");
  if (state.endingReached !== (state.confessionStatus === "accepted"))
    throw new Error("エンディングの記録が一致しません。");
  if ((state.confessionStatus === "rejected") !== (state.lastRejectedDateCount !== null) ||
      (state.lastRejectedDateCount !== null && state.lastRejectedDateCount > completedDateCount(state)))
    throw new Error("告白後の進行記録が一致しません。");
  // A confession is recorded when a scene that decides it (# confession; docs/17 stage 4a) is done.
  if (state.confessionStatus !== "none" && !scenes.some((scene) => scene.confession === "confess" && state.doneSceneIds.includes(scene.id)))
    throw new Error("告白の記録が一致しません。");
}

/**
 * The story state of the common condition system: every saved flag must be
 * declared in progression/story.json (stage 3a). The lines and the flags that
 * last a day or a stay have no declaration and nothing sets them, so only
 * their empty records are valid.
 */
export function validateStoryProgress(state: GameState): void {
  // Flags (stage 3a): every one declared in progression/story.json; the lines of the earlier design were dropped (answer 5).
  if (Object.keys(state.storyProgress.lines).length || state.storyProgress.flags.some((flag) => !storyState.flags.some((item) => item.id === flag)))
    throw new Error("物語の進行の記録が一致しません。");
  if (state.travel.temporaryFlags.length)
    throw new Error("この都市での物語の印の記録が一致しません。");
}
