import { t } from "../i18n";
import { mainPartPayments, tourKeepBack } from "./reservations";
import { dates, episodes, getCityContent } from "../content";
import { getBattleAvailability, startBattle } from "./battle";
import { getEpisodeAvailability, isEpisodeUnlocked, isStoryBattleUnlocked } from "./chapter";
import { getDateAvailability, isDateUnlockedForTravel, isEventVisible, type GameState } from "./game";
import { eventPrefix, openEventOccasion, openHotel } from "./occasion";
import { canReturnByDayEnd, DAY_END, getGameWeekday, moveToPlace, planOvernight, planTravelEvent } from "./travel";
import { compareRouteCost, findTravelHomeRoutes, type HomeRoute } from "./travel-routes";
import type { TravelEvent, TravelRoute } from "../content/travel-schemas";
import { getTransportMode, WALK_MODE_ID } from "../content/transport";
import { getUsableRoutes, isTransportModeUsable, rentalReason } from "./transport";
import { hasActiveScene } from "./game-state-schema";
import { battlePlayed, meets } from "./conditions";
import { sceneWithoutMoment } from "./scene-effects";
import { momentSceneAvailability } from "./scene";
import { deliverSns } from "./sns";

/** `walk` or a transport mode ID declared by the journey (src/content/transport.ts). */
export type TravelMode = TravelRoute["mode"];
type Plan = Extract<ReturnType<typeof planTravelEvent>, { ok: true }> & { returnReserve: number };
export type TravelAvailability = { available: boolean; reason: string; plan?: Plan };

/**
 * The travel plan's view of the state: what a booked tour keeps back for its event steps (tour stage 2a; tourKeepBack) is not spent
 * on fares, admissions or the night, so the plans' remaining budget leaves it out (the callers add it back).
 */
function snapshot(state: GameState) {
  const kept = tourKeepBack(state);
  return { ...state.travel, weekday: getGameWeekday(state.travel.calendar), travelBudget: state.travelBudget - kept.money };
}
function route(state: GameState, from: string, to: string, mode: TravelMode) {
  return getCityContent(state.currentCityId).travel.routes.find((item) => item.fromPlaceId === from && item.toPlaceId === to && item.mode === mode);
}
/**
 * The ways from a place of the current city back to the hotel the party may
 * take now (usable routes only: a rental mode once rented). They consist only
 * of registered directed legs; the second leg is walking.
 */
export function getTravelHomeRoutes(state: GameState, fromPlaceId: string): HomeRoute[] {
  return findTravelHomeRoutes(getUsableRoutes(state), fromPlaceId, state.travel.hotelPlaceId);
}
/** Current event cost and duration, including the retry rule. */
export function getTravelEventDefinition(state: GameState, eventId: string) {
  const { travel, travelSettings } = getCityContent(state.currentCityId);
  const event = travel.events.find((item) => item.id === eventId);
  if (!event) return undefined;
  const episode = episodes.find((item) => item.id === event.id);
  const isRetry = episode
    ? battlePlayed(state, episode.battleId)
    : event.category === "main" && battlePlayed(state, event.id);
  return {
    ...event,
    activityMinutes: isRetry ? travelSettings.retryMinutes : event.activityMinutes,
  };
}
function normalAvailability(state: GameState, eventId: string) {
  // A scene (docs/17 stage 2b): its own rules (no other scene running, its # then: and # on_done: payable).
  if (sceneWithoutMoment(eventId)) return momentSceneAvailability(state, eventId);
  if (episodes.some((episode) => episode.id === eventId)) return getEpisodeAvailability(state, eventId);
  if (dates.some((date) => date.id === eventId)) return getDateAvailability(state, eventId);
  return getBattleAvailability(state, eventId);
}

/** Only permanent progression gates determine whether a destination is revealed. */
export function isTravelEventUnlocked(state: GameState, eventId: string): boolean {
  const event = getCityContent(state.currentCityId).travel.events.find((item) => item.id === eventId);
  if (!event || event.contentStatus === "pending_content") return false;
  // A scene (docs/17 stage 2b): its # when: and # until:.
  const scene = sceneWithoutMoment(eventId);
  if (scene) return meets(state, scene.when);
  const episode = episodes.find((item) => item.id === eventId);
  if (episode) return isEpisodeUnlocked(state, episode);
  if (dates.some((date) => date.id === eventId)) return isDateUnlockedForTravel(state, eventId);
  return isStoryBattleUnlocked(state, eventId);
}

/** Match the existing progression rules for episodes, finale and special battles. */
export function isUnclearedMainTravelEvent(state: GameState, eventId: string): boolean {
  const event = getCityContent(state.currentCityId).travel.events.find((item) => item.id === eventId);
  if (!event || event.category !== "main") return false;
  // A scene (docs/17 stage 2b) is done once it was played to its end without 「また今度」.
  if (sceneWithoutMoment(eventId)) return !state.doneSceneIds.includes(eventId);
  if (episodes.some((episode) => episode.id === eventId))
    return !state.completedEpisodeIds.includes(eventId);
  return !battlePlayed(state, eventId);
}

/** Played dates and completed main events are not offered for replay, but a date its writer made repeatable
 * (`repeatable`: a recovery conversation; a confession only by the writer's choice, as the journeys' are played once). */
export function isCompletedTravelEvent(state: GameState, eventId: string): boolean {
  const event = getCityContent(state.currentCityId).travel.events.find((item) => item.id === eventId);
  if (!event) return false;
  // A scene (docs/17 stage 2b): done, unless it repeats (# repeat: always).
  const scene = sceneWithoutMoment(eventId);
  if (scene) return scene.repeat !== "always" && state.doneSceneIds.includes(eventId);
  if (event.category === "main") return !isUnclearedMainTravelEvent(state, eventId);
  const date = dates.find((item) => item.id === eventId);
  return !!date && (date.kind === "normal" || !date.repeatable) && state.playedDateIds.includes(eventId);
}
/** Visibility is shared by destination selection, map markers and wait shortcuts. */
export function isTravelEventVisible(state: GameState, event: TravelEvent): boolean {
  if (isCompletedTravelEvent(state, event.id) || !isTravelEventUnlocked(state, event.id)) return false;
  const date = dates.find((item) => item.id === event.id);
  if (!date) return true;
  return date.kind === "normal" ? !state.playedDateIds.includes(date.id) || isEventVisible(state, date.id) : isEventVisible(state, date.id);
}

/** Preview and commit use the same return candidates and late-return policy. */
export function getTravelSleepOptions(state: GameState) {
  const { travelSettings } = getCityContent(state.currentCityId);
  const routes = getTravelHomeRoutes(state, state.travel.currentPlaceId);
  const current = snapshot(state);
  const allowLateReturn = !canReturnByDayEnd(current, routes);
  return routes.map((route) => ({ route, plan: planOvernight(current, route, travelSettings.lodgingCost, allowLateReturn) }));
}

/** Why a departure cannot be made (the map's reasons; a `# then: move` reads the same). */
export const reasonJa: Record<string, string> = {
  invalid: t("旅行の状態を確認できません。"), closed: t("到着する時間には、この出来事を始められません。"),
  closed_day: t("今日は休館日です。"),
  time: t("今日はホテルへの帰路を含めると時間が足りません。"), budget: t("移動や帰りのための旅行予算が足りません。"),
  route: t("この移動経路はまだ利用できません。"),
};
/**
 * The same two reasons where the party is already at the event's place (2026-11-23): no arrival to wait for, and, at the
 * hotel, no way back: the scene itself would end after the day's end (21:00).
 */
const hereReasonJa: Record<string, string> = { closed: t("今の時間には、この出来事を始められません。") };
const atHotelReasonJa: Record<string, string> = { ...hereReasonJa, time: t("今日は21:00までに終えられません。") };

/** Existing availability, confirmed directed routes and return feasibility are all checked before spending. */
export function getTravelEventAvailability(state: GameState, eventId: string, mode: TravelMode): TravelAvailability {
  const event = getTravelEventDefinition(state, eventId);
  if (!event) return { available: false, reason: t("行き先が見つかりません。") };
  if (event.contentStatus === "pending_content") return { available: false, reason: t("この出来事は制作中です。") };
  if (isCompletedTravelEvent(state, eventId)) return { available: false, reason: t("この出来事は終えています。") };
  if (state.travel.activeEvent) return { available: false, reason: t("途中の場面を終えてから出発できます。") };
  const existing = normalAvailability(state, eventId);
  if (!existing.available) return existing;
  const outbound = route(state, state.travel.currentPlaceId, event.placeId, mode);
  const place = getCityContent(state.currentCityId).travel.places.find((item) => item.id === event.placeId);
  if (!outbound || !place) return { available: false, reason: reasonJa.route };
  if (!isTransportModeUsable(state, mode))
    return { available: false, reason: getTransportMode(state.currentCityId, mode)?.rental ? rentalReason(state.currentCityId, mode) : reasonJa.route };
  const returns = getTravelHomeRoutes(state, event.placeId)
    .sort(compareRouteCost);
  // The main parts' payments (their # on_done: money -X; stage 3a) are checked now and kept back during the trip.
  const payments = mainPartPayments(state, eventId);
  const current = snapshot(state);
  const planWith = (returnRoute: HomeRoute, travelBudget = current.travelBudget) =>
    planTravelEvent({ ...current, travelBudget }, event, outbound, returnRoute, place);
  const here = event.placeId === state.travel.currentPlaceId;
  const ownReasons = here && event.placeId === state.travel.hotelPlaceId ? atHotelReasonJa : here ? hereReasonJa : {};
  const reasonText = (key: string) => ownReasons[key] ?? reasonJa[key];
  // Why each way home cannot be taken (cheapest first).
  const blocked: BlockedWay[] = [];
  for (const returnRoute of returns) {
    const plan = planWith(returnRoute);
    if (plan.ok && plan.remainingBudget - returnRoute.cost < payments.money) { blocked.push({ returnRoute, key: "budget", text: reasonJa.budget }); continue; }
    if (plan.ok) return { available: true, reason: "", plan: { ...plan, returnReserve: returnRoute.cost } };
    blocked.push({ returnRoute, key: plan.reason, text: plan.reason === "budget" && (event.admissionCost ?? 0) > 0
      ? t("移動・入場や帰りのための旅行予算が足りません。")
      : reasonText(plan.reason) });
  }
  // When the ways fail for different reasons, money stays a way's reason only where money alone keeps it back: a way
  // that would still be too late (or closed) with the money enough says that instead.
  const differ = new Set(blocked.map((way) => way.key)).size > 1;
  const reasons = !differ ? blocked : blocked.map((way) => {
    if (way.key !== "budget") return way;
    const funded = planWith(way.returnRoute, Number.MAX_SAFE_INTEGER);
    return funded.ok ? way : { ...way, key: funded.reason, text: reasonText(funded.reason) };
  });
  return { available: false, reason: blockedWaysReasonJa(reasons) };
}

type BlockedWay = { returnRoute: HomeRoute; key: string; text: string };
/**
 * A destination's reason when no way home can be taken: the ways' reason when they share one, else each kind once in
 * one line (user decision 2026-11-13). The slower ways too late and the faster ones too dear (a way kept back by money
 * alone would be in time): both, as one sentence.
 */
function blockedWaysReasonJa(blocked: readonly BlockedWay[]): string {
  const kinds = new Set(blocked.map((way) => way.key));
  if (kinds.size === 2 && kinds.has("time") && kinds.has("budget"))
    return t("今日はホテルへの帰路を含めると時間が足りません（速い乗り物で帰るには旅行予算が足りません）。");
  // Each kind once, in the order the ways were tried, in the words of its last way.
  return [...new Map(blocked.map((way) => [way.key, way.text])).values()].join("") || reasonJa.route;
}

/** Commit the departure and scene start together. */
export function beginTravelEvent(state: GameState, eventId: string, mode: TravelMode, expectedRevision: number, nextRoll?: () => number, replayBattleId?: string): GameState {
  if (state.revision !== expectedRevision) return state;
  const availability = getTravelEventAvailability(state, eventId, mode);
  const event = getTravelEventDefinition(state, eventId);
  if (!availability.available || !availability.plan || !event) return state;
  // A ride by vehicle counts once the trip changes place (walking and starting an event here do not).
  const rides = mode !== WALK_MODE_ID && event.placeId !== state.travel.currentPlaceId
    ? { ...state.travel.rideCounts, [mode]: (state.travel.rideCounts[mode] ?? 0) + 1 } : state.travel.rideCounts;
  // The trip's and the ticket counter's scenes (stage 4) run first when any runs there: the trip's at the place it
  // leaves, so the party moves after them (the occasion's "move" part); fare and admission are paid now either way.
  const prefix = replayBattleId ? {} : eventPrefix(state, eventId, { from: state.travel.currentPlaceId, to: event.placeId, modeId: mode, arrivalMinute: availability.plan.arrivalMinute });
  const moved = { ...state, travelBudget: availability.plan.remainingBudget + tourKeepBack(state).money,
    travel: { ...state.travel, returnReserve: availability.plan.returnReserve, returnDeadline: DAY_END,
      ...(prefix.trip ? {} : { ...moveToPlace(state.travel, event.placeId), minute: availability.plan.arrivalMinute, rideCounts: rides }) } };
  const episode = episodes.find((item) => item.id === eventId);
  if (replayBattleId && (!episode || episode.battleId !== replayBattleId || !battlePlayed(state, replayBattleId))) return state;
  const reserved = { ...moved, travel: { ...moved.travel,
    activeEvent: { eventId, placeId: event.placeId, endMinute: availability.plan.endMinute } } };
  // A replayed battle starts by itself (no occasion; its time window settles at its result as before).
  if (replayBattleId) {
    const started = startBattle(reserved, replayBattleId);
    return started === reserved ? state : started;
  }
  // The map event's occasion (stage 3b, 4.2): its main group decided now, run to its first stop (an inserted scene before
  // the main part, the guide, the observation, the battle or the date).
  const cleared = reserved.activeBattle?.phase === "result" ? { ...reserved, activeBattle: null } : reserved;
  const opened = openEventOccasion(cleared, eventId, nextRoll, prefix);
  return opened === cleared ? state : opened;
}

/**
 * Open the main part of a map event at its place (the fare and time are settled by the caller),
 * through its occasion (stage 3b; occasion.ts). Returns the state unchanged when nothing can start.
 */
export function startTravelEventScene(state: GameState, eventId: string, nextRoll?: () => number): GameState {
  return openEventOccasion(state, eventId, nextRoll);
}

/** Settle the saved time reservation once the current scene completes or is left. */
export function finishTravelEventIfComplete(previous: GameState, next: GameState): GameState {
  // An occasion settles its window when it closes (stage 3b, 4.2).
  if (previous.occasion || next.occasion) return next;
  const active = previous.travel.activeEvent;
  if (!active || next.travel.activeEvent?.eventId !== active.eventId) return next;
  const episode = episodes.find((entry) => entry.id === active.eventId);
  const isDate = dates.some((entry) => entry.id === active.eventId);
  const finished = isDate ? !next.activeDate
    : episode ? (next.activeBattle?.battleId === episode.battleId && next.activeBattle.phase === "result") ||
      (!next.activeTourism && !next.activeBattle && !next.activeScene)
    : (next.activeBattle?.battleId === active.eventId && next.activeBattle.phase === "result") ||
      (!next.activeBattle && !next.activeTourism && !next.activeScene);
  if (!finished) return next;
  return { ...next, travel: { ...next.travel, minute: active.endMinute, activeEvent: null } };
}

/**
 * When a wait of `minutes` from now ends: that much later while it ends by the day's end (21:00); at the inn a wait that
 * would pass 21:00 ends at 21:00 (2026-11-13 user decision: the party is home, so the evening's last wait brings the night,
 * and the day's end follows as after any other way to 21:00). Null when it cannot be waited: from 21:00 on, or away from
 * the inn past 21:00 (the party must be able to get back by then; waitForTravel also checks the way home).
 */
export function travelWaitEnd(state: Pick<GameState, "travel">, minutes: number): number | null {
  const { minute, currentPlaceId, hotelPlaceId } = state.travel;
  if (minute >= DAY_END) return null;
  if (minute + minutes <= DAY_END) return minute + minutes;
  return currentPlaceId === hotelPlaceId ? DAY_END : null;
}

export function waitForTravel(state: GameState, minutes: number, expectedRevision: number): GameState {
  if (state.revision !== expectedRevision || hasActiveScene(state) || !Number.isSafeInteger(minutes) || minutes <= 0) return state;
  const end = travelWaitEnd(state, minutes);
  if (end === null) return state;
  const home = getTravelHomeRoutes(state, state.travel.currentPlaceId)
    .filter((item) => item.cost <= state.travelBudget - tourKeepBack(state).money && end + item.minutes <= DAY_END)
    .sort(compareRouteCost)[0];
  if (!home) return state;
  return { ...state, revision: state.revision + 1, travel: { ...state.travel, minute: end, returnReserve: home.cost, returnDeadline: DAY_END } };
}

/** `viaPlaceId`: undefined selects a feasible route for legacy callers; null
 * selects the direct route; a place ID selects that exact connection. */
export function sleepAtHotel(night: GameState, mode: TravelMode, expectedRevision: number, viaPlaceId?: string | null, nextRoll?: () => number): GameState {
  if (night.revision !== expectedRevision || hasActiveScene(night)) return night;
  const plan = getTravelSleepOptions(night)
    .filter(({ route }) => route.mode === mode && (viaPlaceId === undefined || (route.viaPlaceId ?? null) === viaPlaceId))
    .map((option) => option.plan).find((item) => item.ok);
  if (!plan || !plan.ok) return night;
  if (night.travel.calendar && !Number.isSafeInteger(night.travel.calendar.journeyDay + 1)) return night;
  // The night's SNS (src/domain/sns.ts): what arrives tonight, before the hotel's scenes (their end checks again: occasion.ts sleep).
  const state = deliverSns(night);
  // The hotel's moment (stage 4) when scenes run there or on the way: paid now, the night comes after its scenes.
  const budget = plan.remainingBudget + tourKeepBack(state).money;
  const paid: GameState = { ...state, revision: state.revision + 1, travelBudget: budget, travel: { ...state.travel, returnReserve: 0, returnDeadline: DAY_END } };
  const hotel = openHotel(paid, { from: state.travel.currentPlaceId, to: state.travel.hotelPlaceId, modeId: mode, arrivalMinute: plan.arrivalMinute }, nextRoll);
  if (hotel) return hotel;
  return { ...state, revision: state.revision + 1, travelBudget: budget,
    // The next day starts at the hotel with an empty route and no headlines.
    travel: { ...state.travel, currentPlaceId: state.travel.hotelPlaceId, todayPlaceIds: [], day: plan.nextDay, minute: plan.nextMinute, returnReserve: 0, returnDeadline: DAY_END,
      ...(state.travel.calendar ? { calendar: { ...state.travel.calendar, journeyDay: state.travel.calendar.journeyDay + 1 } } : {}) } };
}
