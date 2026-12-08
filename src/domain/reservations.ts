import { dates, episodes, getTour, landmarks, scenes } from "../content";
import type { SceneEntry, SceneMain } from "../content/scene-schemas";
import type { GameState } from "./game-state-schema";
import { keptByThen } from "./occasion-hooks";

/**
 * What a main part pays when it is first finished (its `# on_done: money -X`; the unified event
 * design, stage 3a): checked on departing from the map and kept back while its occasion runs, so
 * the occasion's other scenes spend only what is left (A9), and paid when the part is done. The
 * moment record (state.occasion, stage 3b) says which parts are still to come. Pure.
 */

const sameMain = (left: SceneMain, right: SceneMain) => JSON.stringify(left) === JSON.stringify(right);
/**
 * A date written with tags in a place file (stage 3a, decision 4): its choices' effects come from the scene table,
 * found by the date's address (a Debug test city's copy of a date shares its story).
 */
export const taggedDateScene = (dateId: string): SceneEntry | undefined => {
  const address = dates.find((item) => item.id === dateId)?.storyId;
  return scenes.find((scene) => scene.kind === "date" && scene.story.knot !== undefined &&
    scene.story.knot === address);
};

/**
 * The tagged scene a story address starts (its knot's name, docs/16 stage 4c-3), when there is one: a Debug test city's
 * copy of a main part shares the address of a place file's knot.
 */
export const sceneOfAddress = (address: string | undefined): SceneEntry | undefined => address === undefined ? undefined :
  scenes.find((scene) => scene.story.knot === address);

/** The scene entry of a main part (a place file's knot), when it has tags. */
export const mainScene = (main: SceneMain): SceneEntry | undefined => scenes.find((scene) => scene.main && sameMain(scene.main, main));

const played = (state: Readonly<GameState>, battleId: string) => state.battleRecords.some((record) => record.battleId === battleId && record.attempts > 0);

/** A main part of a map event, with the scene whose `# on_done:` it pays. */
type PendingPart = { part: "guide" | "scene" | "battle" | "date"; scene: SceneEntry | undefined };

/**
 * The main parts a map event opens that are not finished yet: the guide on a first visit, the landmark's quiz scene (docs/17 stage
 * 2c-2: an episode's landmark's, or a special's, whose map event is the scene; again each time when it repeats), the finale's battle,
 * a date.
 */
function pendingMainParts(state: Readonly<GameState>, eventId: string): PendingPart[] {
  const episode = episodes.find((item) => item.id === eventId);
  const date = dates.find((item) => item.id === eventId);
  const parts: PendingPart[] = [];
  const landmark = landmarks.find((item) => (episode ? item.id === episode.landmarkId : item.sceneId === eventId));
  if (landmark?.guideStoryId && !state.completedGuideIds.includes(landmark.id)) parts.push({ part: "guide", scene: mainScene({ guide: landmark.id }) });
  const quiz = landmark?.sceneId ? scenes.find((item) => item.id === landmark.sceneId) : undefined;
  if (quiz && (quiz.repeat === "always" || !state.doneSceneIds.includes(quiz.id))) parts.push({ part: "scene", scene: quiz });
  if (episode?.battleId && !played(state, episode.battleId)) parts.push({ part: "battle", scene: mainScene({ battle: episode.battleId }) });
  if (date && !state.playedDateIds.includes(date.id)) parts.push({ part: "date", scene: mainScene({ date: date.id }) });
  return parts;
}
const landmarkSceneIds = () => new Set(landmarks.flatMap((landmark) => (landmark.sceneId ? [landmark.sceneId] : [])));

/** A payment of money. */
export type Payment = { money: number };
const NONE: Payment = { money: 0 };
const spendOf = (scene: SceneEntry | undefined): Payment => ({ money: Math.max(0, -(scene?.done.money ?? 0)) });

/** A scene without `# at:` (docs/17 stage 2b): the map event of its ID, or a `# then: <scene>`, starts it. */
const sceneWithoutMoment = (id: string | null | undefined): SceneEntry | undefined => {
  const scene = id ? scenes.find((item) => item.id === id) : undefined;
  return scene?.kind === "scene" && !scene.at.length ? scene : undefined;
};

/**
 * The money a map event's main parts will pay when first finished (each part's `# on_done:` that spends); a scene's (docs/17 stage
 * 2b) each time it is done.
 */
export function mainPartPayments(state: Readonly<GameState>, eventId: string): Payment {
  const scene = sceneWithoutMoment(eventId);
  // A special's map event is its landmark's quiz scene: its visit's parts (the guide too) pay.
  if (scene && !landmarkSceneIds().has(eventId)) return spendOf(scene);
  return { money: pendingMainParts(state, eventId).reduce((sum, item) => sum + spendOf(item.scene).money, 0) };
}
/**
 * The city's epilogue while it is still to be read, in its own moment or open by itself (only an authored city's spends on its
 * first reading: its # on_done:, A21).
 */
const unreadEpilogue = (state: Readonly<GameState>): SceneMain | undefined => {
  const occasion = state.occasion;
  const cityId = occasion ? (occasion.kind === "epilogue" ? occasion.cityId : undefined)
    : state.activeEpilogue ? state.currentCityId : undefined;
  return cityId && !state.viewedEpilogueCityIds.includes(cityId) ? { epilogue: cityId } : undefined;
};

/**
 * What a booked or running tour keeps back (tour stage 2a): the payments of its event steps still to come (a running tour's own
 * visit is kept back by its occasion), from the booking until each step runs, so the morning's visit can always pay them.
 */
export function tourKeepBack(state: Readonly<GameState>): Payment {
  const record = state.tour;
  const tour = record && getTour(record.tourId);
  if (!record || !tour) return NONE;
  return tour.steps.slice(record.status === "running" ? record.step + 1 : 0).reduce((sum, step) => {
    if (step.kind !== "event") return sum;
    return { money: sum.money + mainPartPayments(state, step.eventId).money };
  }, NONE);
}

/**
 * What the running occasion keeps back for its main parts still to come; the epilogue's moment
 * keeps back its epilogue's first payment (a then: epilogue's, kept from its choice until the epilogue is read; 2.3). A booked or
 * running tour's later event steps are kept back too (tourKeepBack).
 */
export function reservedPayments(state: Readonly<GameState>): Payment {
  return { money: occasionPayments(state).money + tourKeepBack(state).money };
}
function occasionPayments(state: Readonly<GameState>): Payment {
  const occasion = state.occasion;
  const epilogue = unreadEpilogue(state);
  if (epilogue) return spendOf(mainScene(epilogue));
  // A scene's occasion (docs/17 stage 2b) keeps its scene's payment back until it starts; then the scene keeps it back itself.
  if (occasion?.kind === "scene") return occasion.ran.includes("scene") ? NONE : spendOf(sceneWithoutMoment(occasion.sceneId));
  if (!occasion?.eventId) return NONE;
  // A landmark's quiz scene keeps its payment back itself once it has started (as a scene's occasion's).
  return { money: pendingMainParts(state, occasion.eventId)
    .filter((item) => occasion.parts.includes(item.part) && (item.part !== "scene" || !occasion.ran.includes("scene")))
    .reduce((sum, item) => sum + spendOf(item.scene).money, 0) };
}

/**
 * What the main part running now (the occasion's step) pays when it is first finished, before a then: of it runs (4.1 step 1):
 * its `# on_done: money -X` while it is still to be paid (a guide, a landmark's quiz scene, a battle, a date; an authored epilogue not
 * read yet).
 */
export function runningMainPayment(state: Readonly<GameState>): Payment {
  const occasion = state.occasion;
  const part = occasion?.at?.startsWith("main:") ? occasion.at.slice("main:".length) : undefined;
  if (!occasion || !part) return NONE;
  if (part === "epilogue") {
    const epilogue = unreadEpilogue(state);
    return epilogue ? spendOf(mainScene(epilogue)) : NONE;
  }
  return spendOf(occasion.eventId ? pendingMainParts(state, occasion.eventId).find((item) => item.part === part)?.scene : undefined);
}

/**
 * The money that can be spent now: the budget less the fare home and the main parts' payments kept back (A9). Once a `# then:`
 * is decided, less what the main part running now still pays (the occasion's other parts will not run) and the larger of
 * today's fare home (kept until the then: runs) and what the then: keeps back.
 */
export function usableMoney(state: Readonly<GameState>): number {
  const keep = keptByThen(state);
  return keep ? state.travelBudget - runningMainPayment(state).money - Math.max(state.travel.returnReserve, keep.money) - tourKeepBack(state).money
    : state.travelBudget - state.travel.returnReserve - reservedPayments(state).money;
}
