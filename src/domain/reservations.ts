import { getTour, scenes } from "../content";
import type { SceneEntry } from "../content/scene-schemas";
import type { GameState } from "./game-state-schema";
import { keptByThen } from "./occasion-hooks";

/**
 * What a scene the map starts pays when it is done (its `# on_done: money -X`; the unified event
 * design, stage 3a; docs/17 stage 2b): checked on departing from the map and kept back while its occasion runs, so
 * the occasion's other scenes spend only what is left (A9), and paid when the scene is done. Pure.
 */

/** A payment of money. */
export type Payment = { money: number };
const NONE: Payment = { money: 0 };
const spendOf = (scene: SceneEntry | undefined): Payment => ({ money: Math.max(0, -(scene?.done.money ?? 0)) });

/** A scene without `# at:` (docs/17 stage 2b): the map event of its ID, or a `# then: <scene>`, starts it. */
const sceneWithoutMoment = (id: string | null | undefined): SceneEntry | undefined => {
  const scene = id ? scenes.find((item) => item.id === id) : undefined;
  return scene?.kind === "scene" && !scene.at.length ? scene : undefined;
};

/** The money a map event's scene (docs/17 stage 2b) will pay each time it is done (its `# on_done:` that spends). */
export function mainPartPayments(eventId: string): Payment {
  return spendOf(sceneWithoutMoment(eventId));
}
/**
 * What a booked or running tour keeps back (tour stage 2a): the payments of its event steps still to come (a running tour's own
 * step is kept back by its occasion), from the booking until each step runs, so the morning's steps can always pay them.
 */
export function tourKeepBack(state: Readonly<GameState>): Payment {
  const record = state.tour;
  const tour = record && getTour(record.tourId);
  if (!record || !tour) return NONE;
  return tour.steps.slice(record.status === "running" ? record.step + 1 : 0).reduce((sum, step) => {
    if (step.kind !== "event") return sum;
    return { money: sum.money + mainPartPayments(step.eventId).money };
  }, NONE);
}

/**
 * What the running occasion keeps back for its main parts still to come (a scene's occasion: its scene's payment, until it starts;
 * 2.3). A booked or running tour's later event steps are kept back too (tourKeepBack).
 */
export function reservedPayments(state: Readonly<GameState>): Payment {
  return { money: occasionPayments(state).money + tourKeepBack(state).money };
}
function occasionPayments(state: Readonly<GameState>): Payment {
  const occasion = state.occasion;
  // A scene's occasion (docs/17 stage 2b) keeps its scene's payment back until it starts; then the scene keeps it back itself.
  return occasion?.kind === "scene" && !occasion.ran.includes("scene") ? spendOf(sceneWithoutMoment(occasion.sceneId)) : NONE;
}

/**
 * What the scene waiting at its observation (state.observingScene; docs/17 stage 3a) pays when it is done (its `# on_done: money
 * -X`): kept back while the scene met there runs, as it was while it ran itself.
 */
const observerKeepBack = (state: Readonly<GameState>): number =>
  state.observingScene ? spendOf(scenes.find((scene) => scene.id === state.observingScene!.sceneId)).money : 0;

/**
 * The money that can be spent now: the budget less the fare home and the main parts' payments kept back (A9). Once a `# then:`
 * is decided, less the larger of today's fare home (kept until the then: runs) and what the then: keeps back (the occasion's other
 * parts will not run). Less what a scene waiting at its observation pays.
 */
export function usableMoney(state: Readonly<GameState>): number {
  const keep = keptByThen(state);
  return (keep ? state.travelBudget - Math.max(state.travel.returnReserve, keep.money) - tourKeepBack(state).money
    : state.travelBudget - state.travel.returnReserve - reservedPayments(state).money) - observerKeepBack(state);
}
