import { t } from "../i18n";
import { encounters } from "../content/encounters";
import { sceneConditionReader } from "./scene-conditions";
import { getCityStoryBackground, landmarks, scenes } from "../content";
import { beginStory, continueStory, frameCall, selectStoryChoice, storyFingerprint, validateStorySnapshot } from "../story/runtime";
import { secureRomanceRoll } from "../random/romance-source";
import { canAccessFreeTime, recordSceneEpisodes } from "./chapter";
import { evaluateProgression, type Availability, type GameState } from "./game";
import type { ActiveScene } from "./scene-state";
import { enterSceneCall, returnFromSceneCall, sceneStoryVariables as variables, settleSceneStep, validateSceneCalls, withSceneStep } from "./scene-quiz";
import { beginLandmarkObservation, startTourismScene } from "./tourism";
import { meets } from "./conditions";
import { advanceOccasion, commitThen, leaveObservation, occasionSteps, planThen } from "./occasion";
import { visitOrder, visitSlot, type MomentEntry, type VisitSlot } from "./scene-moments";
import { cityContents, episodes } from "../content";
import { applyChoiceEffects, applyDoneEffects, changesRelationship, choiceDisplay, doneReserve, insertedDoneReserve, sceneById, sceneOption, type ChoiceDisplay } from "./scene-effects";
import { itemHeldIn } from "./item-cities";
import { sceneRunsIn } from "../content/journeys";
import { leftCityIds } from "./round-trip";
import { usableMoney } from "./reservations";
import { INSERTED_KINDS, type SceneEntry } from "../content/scene-schemas";
import { observeScenes, storyScene } from "./moments";
import { withLivedTimes } from "./lived-times";

/**
 * The inserted scenes of the place files (a bare `# scene`): the game reads each from the scene table (scenes.json;
 * docs/17 stage 1-2): its moments (`# at:`), its priority and `when`, its repetition, its choices' and done effects.
 */
const findScene = (id: string): SceneEntry | undefined => {
  const scene = sceneById(id);
  return scene && INSERTED_KINDS.includes(scene.kind) ? scene : undefined;
};
/** Every inserted scene of the journeys loaded (read each time: tests add scenes). */
export const insertedScenes = (): SceneEntry[] => scenes.filter((scene) => INSERTED_KINDS.includes(scene.kind));
/** The inserted scene by its ID (a running encounter's scene: it exists). */
const sceneOf = (id: string): SceneEntry => {
  const scene = findScene(id);
  if (!scene) throw new Error("場面が見つかりません。");
  return scene;
};
/** Where an inserted scene's story starts: its knot. */
const storyOf = (scene: SceneEntry): string => scene.story.knot ?? scene.story.storyId;
/**
 * The landmarks a moment of a scene runs at (stage 3: `visit <landmark>`, `visit any` = every landmark of
 * the scene's city, `place <place>` = the landmarks visited at that place).
 * A `place` of a city whose content is not loaded (another journey's: a production page loads only the open
 * journey's part, src/content/index.ts loadJourneyContent) has no landmark here: none of its places can be visited.
 */
function sceneLandmarks(scene: SceneEntry): string[] {
  // (A stage-4 moment other than a visit runs at no landmark: moments.ts places it.)
  // `visit any` of a journey's scene (journey.ink; docs/16 stage 4a-2): every landmark of its journey's cities.
  return [...new Set(scene.at.flatMap((moment) => "place" in moment
    ? (cityContents[scene.cityId ?? ""]?.travel.events ?? []).filter((item) => item.placeId === moment.place).flatMap((item) => visitedLandmarkOfEvent(item.id) ?? [])
    : !("visit" in moment) ? [] : moment.visit === "any" ? landmarks.filter((landmark) => sceneRunsIn(scene, landmark.cityId)).map((landmark) => landmark.id) : [moment.visit]))];
}
/**
 * The landmark an inserted scene is drawn at (its heading's place and photo): the first one its `# at:` visits, else the one it
 * observes at (`# at: observe`; docs/17 stage 3a). A scene at no visit (a date's, the hotel's, a trip's…; stage 4) and a journey's
 * scene (it runs in every city of its journey) have none.
 */
export function sceneLandmarkId(scene: SceneEntry): string | undefined {
  return scene.cityId === undefined ? undefined
    : sceneLandmarks(scene)[0] ?? scene.at.flatMap((moment) => ("observe" in moment ? [moment.observe] : []))[0];
}
/** The landmark whose observation an inserted scene runs at (`# at: observe`; docs/17 stage 3a), by its ID. */
export function observedLandmarkOfScene(id: string): string | undefined {
  return findScene(id)?.at.flatMap((moment) => ("observe" in moment ? [moment.observe] : []))[0];
}
/** The landmark an inserted scene is drawn at, by its ID. */
export function landmarkOfScene(id: string): string | undefined {
  const scene = findScene(id);
  return scene && sceneLandmarkId(scene);
}
/** An inserted scene's name (Debug's lists): its `# title:`, else its landmark's name, else its ID. */
export function insertedSceneTitle(id: string): string {
  const scene = findScene(id);
  const landmarkId = scene && sceneLandmarkId(scene);
  return scene?.title ?? landmarks.find((landmark) => landmark.id === landmarkId)?.nameJa ?? id;
}
/** Whether the encounter runs at the landmark's visit. */
export const sceneRunsAt = (sceneId: string, landmarkId: string) => {
  const scene = findScene(sceneId);
  return !!scene && sceneLandmarks(scene).includes(landmarkId);
};
/** Every inserted scene's place at its landmarks' visits, for the order of each slot (encounter-moments.ts; read each time: tests add scenes). */
const momentEntries = (): MomentEntry[] => insertedScenes().flatMap((scene) => sceneLandmarks(scene).map((landmarkId) => ({
  sceneId: scene.id, landmarkId, storyId: storyOf(scene), priority: scene.priority, order: scene.order,
})));
/** The inserted scenes of a slot of the landmark's visit, in play order. */
export const landmarkVisitOrder = (landmarkId: string, slot: VisitSlot) => visitOrder(momentEntries(), landmarkId, slot);
/** The slot of an encounter's landmark visit it runs in (before the main part, after a part, after it). */
export function sceneVisitSlot(sceneId: string): VisitSlot | undefined {
  const scene = findScene(sceneId);
  return scene && visitSlot(scene.priority);
}
/**
 * The inserted scenes of a landmark's visit by place in its order (the occasion's sequence, occasion.ts): `after battle` follows the
 * landmark's scene (its quiz; docs/17 stage 2c-2). (The observation's are `# at: observe`: observeScenes.)
 */
export function sceneSchedule(landmarkId: string): { before: string[]; after: string[]; afterPart: Record<string, string[]> } {
  return { before: landmarkVisitOrder(landmarkId, "before"), after: landmarkVisitOrder(landmarkId, "after"),
    afterPart: { guide: landmarkVisitOrder(landmarkId, "afterGuide"), scene: landmarkVisitOrder(landmarkId, "afterBattle") } };
}
const unavailable = (reason: string): Availability => ({ available: false, reason });
const available: Availability = { available: true, reason: "" };

/**
 * The city an encounter runs in: its own, or (a scene of the journey's scenario, journey.ink; docs/16 stage 4a-2) the city
 * the party is in.
 */
export const cityOfScene = (scene: Pick<SceneEntry, "cityId">, state: Pick<GameState, "currentCityId">): string =>
  scene.cityId ?? state.currentCityId;

/** The scene of the encounter in progress, when the saved run is still the scene's (its fingerprint). */
export function activeSceneEntry(active: ActiveScene): SceneEntry {
  const current = findScene(active.sceneId);
  if (current && current.fingerprint === active.contentHash) return current;
  throw new Error("場面の保存状態が一致しません。");
}

function activeStoryId(active: ActiveScene): string {
  activeSceneEntry(active);
  return active.storyId;
}

/**
 * Whether an inserted scene can start, apart from the moment it is looked up at (its `# when:`/`# until:`, the city, no
 * other scene, not done unless it repeats, its head # then: and # on_done: payable). Play reads only
 * `available`; the reasons are for Debug's candidate table (momentSceneAvailability).
 */
function getSceneEntryAvailability(state: GameState, scene: SceneEntry): Availability {
  if (!sceneRunsIn(scene, state.currentCityId)) return unavailable(t("この街の場面ではありません。"));
  if (!meets(state, scene.when)) return unavailable(t("この場所を訪れたあとに出会えます。"));
  if (!canAccessFreeTime(state)) return unavailable(t("旅を進めると始められます。"));
  if (state.activeScene || state.activeDate || state.activeTourism)
    return unavailable(t("途中の場面を終えてから始められます。"));
  if (scene.repeat !== "always" && state.doneSceneIds.includes(scene.id)) return unavailable(t("この場面は終えています。"));
  // A head # then: (stage 3b) that cannot be paid keeps the scene from showing (2.3).
  const head = scene.then;
  const plan = head && planThen(state, head, scene.id, insertedDoneReserve(scene.id));
  if (plan && plan.ok === false) return unavailable(t("この場面の移動ができません。"));
  // Its own # on_done: that spends must be payable from what is left (it is kept back while it runs). With a head then:
  // decided as it starts, the plan read it against what the then: keeps back (the moment's other parts do not run).
  if (plan && plan.ok === true && state.occasion) return available;
  return usableMoney(state) < doneReserve(scene.done).money ? unavailable(t("この場面の支払いができません。")) : available;
}

/** The encounter's last line ends the scene (SceneScreen's 「観光に戻る」／「街歩きへ」) instead of reading on. */
export function sceneCanFinish(state: GameState): boolean {
  return !!state.activeScene?.frame.ended && !state.activeScene.call;
}

/**
 * How a choice of the open encounter shows (decision 43): hidden when what it needs does not hold
 * (`# requires:`, the item of `# give:`/`# use:`), greyed out with the reason when it cannot be paid,
 * open otherwise. The screen and listPlayerActions read this one function.
 */
export function sceneChoiceDisplay(state: GameState, index: number): ChoiceDisplay & { cost?: number } {
  const active = state.activeScene;
  const choice = active?.frame.choices.find((item) => item.index === index);
  if (!active || !choice) return { show: "grey", reason: t("この選択肢は使えません。") };
  // A quiz's or the reasoning's call is no choice (the scene stops there: scene-quiz.ts).
  if (choice.call) return { show: "hidden" };
  const scene = sceneOf(active.sceneId);
  const option = sceneOption(scene, choice.optionId);
  if (choice.optionId !== undefined && !option) return { show: "hidden" };
  const shown = choiceDisplay(state, option, doneReserve(scene.done));
  return { ...shown, ...((option?.money ?? 0) < 0 ? { cost: -option!.money! } : {}) };
}

export function getSceneOptionAvailability(state: GameState, index: number): Availability {
  const shown = sceneChoiceDisplay(state, index);
  return shown.show === "open" ? available : unavailable(shown.show === "grey" ? shown.reason : t("この選択肢は使えません。"));
}

function beginScene(state: GameState, scene: SceneEntry): GameState {
  const id = scene.id;
  const storyId = storyOf(scene);
  const step = beginStory(storyId, state, variables(state), state.memories, state.inventory,
    getCityStoryBackground(state.currentCityId, state.travel.currentPlaceId), sceneConditionReader(state));
  const next = { ...state, revision: state.revision + 1 };
  // A scene that opens on a quiz (no line before it) waits at its question (on an observation: at it).
  return withSceneStep(next, settleSceneStep({
    sceneId: id, runId: `${id}:${next.revision}`, contentHash: scene.fingerprint,
    storyId, storyHash: storyFingerprint(storyId), storyState: step.storyState, frame: step.frame, chosen: [],
  }, scene, step));
}

/** Whether a scene runs at the landmark's observation (`# at: observe <landmark>`; docs/17 stage 3a). */
export const observesAt = (scene: Pick<SceneEntry, "at">, landmarkId: string) => scene.at.some((at) => "observe" in at && at.observe === landmarkId);

/**
 * The scene waiting at its observation now (`-> observe ->`; docs/17 stage 3a) and its landmark (`# observe:`): none while a scene
 * met from it runs (observingScene).
 */
function sceneObserver(state: GameState): { active: ActiveScene; landmarkId: string } | undefined {
  const active = state.activeScene;
  const landmarkId = active?.call === "observe" && !state.observingScene ? findScene(active.sceneId)?.observe : undefined;
  return active && landmarkId ? { active, landmarkId } : undefined;
}

/**
 * The landmark of the observation the player goes on from (「進む」): a scene's (`-> observe ->`), the visit's occasion's while it
 * observes, or (an observation opened outside a map trip: Debug, tests) the open one's.
 */
function observationLandmark(state: GameState): string | null {
  const observer = sceneObserver(state);
  if (observer) return observer.landmarkId;
  if (state.occasion) return state.occasion.at === "main:observe" ? state.occasion.landmarkId : null;
  return state.activeTourism?.phase === "exploring" ? state.activeTourism.landmarkId : null;
}

/**
 * A `# at: observe` scene (docs/17 stage 3a) can start from the observation of its landmark now (a visit's or a scene's): not started
 * in this occasion, and the scene's own rules (getSceneEntryAvailability; a scene's observer keeps its `# on_done:` payment back).
 */
export function getObservationSceneAvailability(state: GameState, id: string): Availability {
  const scene = findScene(id);
  const occasion = state.occasion;
  const observer = sceneObserver(state);
  const landmarkId = observationLandmark(state);
  if (!scene || !sceneRunsIn(scene, state.currentCityId) || !landmarkId || !observesAt(scene, landmarkId) || !state.visitedLandmarkIds.includes(landmarkId) ||
      (state.activeTourism && (state.activeTourism.phase !== "exploring" || state.activeTourism.landmarkId !== landmarkId)) ||
      state.activeDate || (state.activeScene && !observer) || state.observingScene ||
      occasion?.started.includes(id) || (scene.repeat !== "always" && state.doneSceneIds.includes(id)))
    return unavailable(t("今は話しかけられません。"));
  return getSceneEntryAvailability({ ...state, activeTourism: null, activeScene: null, observingScene: observer?.active ?? null }, scene);
}

/** The next `# at: observe` scene that can start from the observation now (its 「進む」, and on returning to it). */
export function nextObservationScene(state: GameState): string | undefined {
  const landmarkId = observationLandmark(state);
  return landmarkId ? observeScenes(landmarkId).find((item) => getObservationSceneAvailability(state, item).available) : undefined;
}

/**
 * Start a scene met from the observation: it returns to the observation. A visit's (the occasion's position stays there); an
 * observation opened outside a map trip (Debug, tests) gains its occasion here: a visit without a map event (its observation, then
 * the landmark's scene). A scene's (`-> observe ->`): the scene waits at its observation (observingScene) until this one ends.
 */
export function startObservationScene(state: GameState, id: string, expectedRevision: number): GameState {
  if (state.revision !== expectedRevision || !getObservationSceneAvailability(state, id).available) return state;
  const observer = sceneObserver(state);
  if (observer) {
    const occasion = state.occasion;
    if (!occasion) return state;
    return beginMomentScene({ ...state, activeScene: null, observingScene: observer.active, occasion: { ...occasion, started: [...occasion.started, id] } }, id);
  }
  const occasion = state.occasion ?? { kind: "visit" as const, eventId: null, landmarkId: state.activeTourism!.landmarkId,
    parts: ["observe" as const, "scene" as const], ran: ["observe" as const], at: "main:observe", started: [] };
  return beginMomentScene({ ...state, activeTourism: null, occasion: { ...occasion, started: [...occasion.started, id] } }, id);
}

/** Start the next eligible scene of the observation (a visit's or a scene's), once per occasion. */
export function startNextObservationScene(state: GameState): GameState {
  const id = state.activeTourism?.phase === "exploring" || sceneObserver(state) ? nextObservationScene(state) : undefined;
  return id ? startObservationScene(state, id, state.revision) : state;
}

/** Why an inserted scene can or cannot start now (Debug's candidate table reads the reason). */
export function momentSceneAvailability(state: GameState, id: string): Availability {
  const scene = findScene(id);
  return scene ? getSceneEntryAvailability(state, scene) : unavailable(t("場面が見つかりません。"));
}

/** Begin an inserted scene of the occasion: its head # then: is decided (paid) at its start. */
export function beginMomentScene(state: GameState, id: string): GameState {
  const scene = sceneOf(id);
  const begun = beginScene(state, scene);
  const head = scene.then;
  return head ? commitThen(begun, head, id, insertedDoneReserve(id)) : begun;
}

/**
 * The landmark a map event visits: a sightseeing episode's, or the one whose scene the event starts (a special quiz; docs/17
 * stage 2c-2). A finale and a date are other moments, not visits.
 */
export function visitedLandmarkOfEvent(eventId: string): string | undefined {
  const episode = episodes.find((item) => item.id === eventId);
  if (episode) return episode.kind === "city_finale" ? undefined : episode.landmarkId ?? undefined;
  return landmarks.find((landmark) => landmark.sceneId === eventId)?.id;
}

/** What finishing the open encounter leads to: back to the observation, on to more of the occasion, or free time (the finish button's label). */
export function sceneLeadsOnward(state: GameState): "observe" | "onward" | false {
  if (!state.activeScene || !sceneCanFinish(state)) return false;
  const finished = finishScene(state, state.revision);
  // Met from a scene's observation (docs/17 stage 3a): back to it.
  if (state.observingScene && finished.activeScene?.call === "observe") return "observe";
  const after = advanceOccasion(finished, () => 0);
  if (after.activeTourism?.phase === "exploring") return "observe";
  return after.activeScene || after.activeTourism || after.activeDate ? "onward" : false;
}

/**
 * The observation's 「進む」: the next waiting `# at: observe` scene; else, in a visit, its next main part, and in a scene (`-> observe
 * ->`; docs/17 stage 3a), the scene reads on from its call.
 */
export function proceedFromTourism(state: GameState, expectedRevision: number, nextRoll: () => number = secureRomanceRoll): GameState {
  if (state.revision !== expectedRevision) return state;
  const next = startNextObservationScene(state);
  if (next !== state) return next;
  const observer = sceneObserver(state);
  if (observer) return state.occasion?.logo ? state : returnFromSceneCall(state, observer.active);
  return state.occasion ? leaveObservation(state, nextRoll) : startTourismScene(state, expectedRevision);
}

/** After an encounter's action, its occasion goes on (the next scene, the observation again, the next part, or its end). */
export function continueAfterScene(previous: GameState, next: GameState, nextRoll: () => number = secureRomanceRoll): GameState {
  if (next === previous) return next;
  // Back at a scene's observation (docs/17 stage 3a): the next waiting scene of it starts (once per occasion).
  if (previous.observingScene && !next.observingScene && sceneObserver(next)) return startNextObservationScene(next);
  if (next.activeScene) return next;
  // Back in the observation: the next waiting encounter of it starts (once per visit).
  if (next.activeTourism?.phase === "exploring" && previous.activeScene) return startNextObservationScene(next);
  return advanceOccasion(next, nextRoll);
}

/** A choice's tags apply first (one save), then Ink goes on with the new state (4.4). */
export function chooseScene(state: GameState, index: number, expectedRevision: number, nextRoll: () => number = secureRomanceRoll): GameState {
  const active = state.activeScene;
  if (state.revision !== expectedRevision || !active || active.call || frameCall(active.frame) || state.occasion?.logo ||
      !getSceneOptionAvailability(state, index).available) return state;
  const scene = activeSceneEntry(active);
  const choice = active.frame.choices.find((item) => item.index === index)!;
  const option = sceneOption(scene, choice.optionId);
  const applied = option ? applyChoiceEffects(state, scene.id, option, nextRoll) : { state };
  const next = applied.state;
  const profile = "profile" in applied ? applied.profile : undefined;
  const chosen = [...active.chosen, { optionId: option?.id ?? `_${choice.index}`, ...(profile ? { result: profile.result, roll: profile.roll } : {}) }];
  const step = selectStoryChoice(activeStoryId(active), active.storyState, active.frame, index, next.memories, {},
    { ...variables(next), ...(profile ? { romance_result: profile.result } : {}) }, next.inventory, sceneConditionReader(next));
  return withSceneStep({ ...next, revision: state.revision + 1 }, settleSceneStep({ ...active, chosen }, scene, step));
}

/** Read on to the next line (a choice or the last line waits; an arrival's city-name logo over it holds it: completeArrivalLogo). */
export function advanceScene(state: GameState, expectedRevision: number): GameState {
  const active = state.activeScene;
  if (state.revision !== expectedRevision || !active || state.occasion?.logo) return state;
  let scene: SceneEntry;
  try { scene = activeSceneEntry(active); }
  catch { return state; }
  if (!sceneRunsIn(scene, state.currentCityId)) return state;
  // An answer's explanation: the answer goes to Ink as the player leaves it. The line before a call: its quiz, reasoning or observation.
  if (active.call === "feedback") return returnFromSceneCall(state, active);
  if (active.call) return state;
  if (frameCall(active.frame)) return withSceneStep({ ...state, revision: state.revision + 1 }, enterSceneCall(active, scene));
  if (active.frame.choices.length || active.frame.ended) return state;
  const step = continueStory(activeStoryId(active), active.storyState, active.frame, state.memories, variables(state), state.inventory, sceneConditionReader(state));
  return withSceneStep({ ...state, revision: state.revision + 1 }, settleSceneStep(active, scene, step));
}

/** Close the scene: seen; done unless a 「また今度」 was chosen, with its # on_done: (A24: in this one save). */
function finishPlaceScene(state: GameState, active: ActiveScene, scene: SceneEntry): GameState {
  const chosen = active.chosen.map((item) => sceneOption(scene, item.optionId)).filter((option) => !!option);
  const later = chosen.some((option) => option!.later);
  const seenSceneIds = state.seenSceneIds.includes(scene.id) ? state.seenSceneIds : [...state.seenSceneIds, scene.id];
  let next: GameState = { ...state, revision: state.revision + 1, activeScene: null, seenSceneIds };
  if (!later) {
    const first = !next.doneSceneIds.includes(scene.id);
    next = applyDoneEffects({ ...next, doneSceneIds: first ? [...next.doneSceneIds, scene.id] : next.doneSceneIds }, scene.id, scene.done);
    // A 話 done for the first time (docs/17 stage 2b) is the thing finished last (前回までのあらすじ) and is timed (lived-times.ts).
    if (first && storyScene(scene.id)) next = withLivedTimes({ ...next, recapId: scene.id }, [scene.id]);
    // A landmark's scene done for the first time completes its episode (stage 2c-2).
    if (first) next = recordSceneEpisodes(next, scene.id);
  }
  return changesRelationship(later ? {} : scene.done, chosen as never) ? evaluateProgression(next) : next;
}

export function finishScene(state: GameState, expectedRevision: number): GameState {
  return backToObservation(backToObserver(finishInsertedScene(state, expectedRevision)));
}

/** A scene met from a scene's observation returns to it as it closes: the scene waiting there is open again (docs/17 stage 3a). */
function backToObserver(state: GameState): GameState {
  return state.activeScene || !state.observingScene ? state : { ...state, activeScene: state.observingScene, observingScene: null };
}

/** An encounter met from the observation returns to it as it closes (its next one, if any, starts in continueAfterScene). */
function backToObservation(state: GameState): GameState {
  const occasion = state.occasion;
  if (!occasion?.landmarkId || occasion.at !== "main:observe" || occasion.then || state.activeScene || state.activeTourism) return state;
  return beginLandmarkObservation(state, occasion.landmarkId);
}

function finishInsertedScene(state: GameState, expectedRevision: number): GameState {
  const active = state.activeScene;
  if (state.revision !== expectedRevision || !active || !active.frame.ended || state.occasion?.logo) return state;
  const scene = activeSceneEntry(active);
  return sceneRunsIn(scene, state.currentCityId) ? finishPlaceScene(state, active, scene) : state;
}

/**
 * itemUses names, for exactly the gifted and used items, the scene and option that gave the item away (`# give:`) or used it
 * (`# use:`, or its scene's `# on_done: use` with no option), in a scene that has run so far.
 */
function validateItemUses(state: GameState): void {
  const spent = Object.entries(state.inventory).filter(([, status]) => status === "gifted" || status === "used");
  const consistent = Object.keys(state.itemUses).length === spent.length && spent.every(([id, status]) => {
    const use = state.itemUses[id];
    const tagged = use && sceneById(use.sceneId);
    if (!use || !tagged) return false;
    if (use.optionId === undefined) return status === "used" && !!tagged.done.use?.includes(id);
    const option = sceneOption(tagged, use.optionId);
    const running = state.activeScene?.sceneId === tagged.id && state.activeScene.chosen.some((item) => item.optionId === option?.id);
    // (A city epilogue's choice, 2026-11-29: エジプト編 leaves the boat model at the inn, is a scene's from docs/17 stage 2c-3b.)
    return !!option && (status === "gifted" ? option.give?.item : option.use) === id && (
      tagged.kind === "date" || tagged.kind === "guide" || state.doneSceneIds.includes(tagged.id) ||
        state.seenSceneIds.includes(tagged.id) || running);
  });
  if (!consistent) throw new Error("品物を渡した・使った記録が一致しません。");
}

/**
 * An encounter in progress belongs to the running occasion (stage 3b): started in it, at its
 * landmark's visit, and either its current step or (an `# at: observe` one) met from its observation.
 */
function validateSceneMoment(state: GameState, scene: SceneEntry, observer: SceneEntry | undefined): void {
  const occasion = state.occasion;
  const fail = () => { throw new Error("場面の時点の記録が一致しません。"); };
  // Met from a scene's observation (docs/17 stage 3a): of that scene's landmark, started in the occasion; the scene waiting there
  // is the occasion's own.
  if (observer) return occasion?.started.includes(scene.id) && observer.observe && observesAt(scene, observer.observe) ? undefined : fail();
  // The scene a "scene" occasion plays (its main part; docs/17 stage 2b): started from the map or by a # then: <scene>; or a
  // visit's landmark scene (stage 2c-2).
  if (occasion?.kind === "scene" && occasion.sceneId === scene.id && occasion.at === "main:scene") return;
  if (occasion?.kind === "visit" && occasion.at === "main:scene" && landmarks.some((item) => item.id === occasion.landmarkId && item.sceneId === scene.id)) return;
  if (!occasion || !occasion.started.includes(scene.id)) return fail();
  // Met from a visit's observation (it returns there).
  if (occasion.at === "main:observe" && occasion.landmarkId && observesAt(scene, occasion.landmarkId)) return;
  // A step of the occasion's sequence (a visit's, or a stage-4 moment's: its trip, ticket counter, date, finale, hotel, …), after its part when it follows one.
  const step = occasionSteps(occasion).find((item) => "scene" in item && item.scene === scene.id);
  if (occasion.at !== scene.id || !step || ("after" in step && step.after && !occasion.ran.includes(step.after))) fail();
}

/** Reject changed scripts, invalid snapshots and impossible item records. */
export function validateSceneState(state: GameState): void {
  const fail = (): never => { throw new Error("場面の保存状態が一致しません。"); };
  // Seen encounters belong to this city or to a city the journey has completed or left on a round trip (a journey's scene: to its
  // journey); every completed one was seen.
  if (state.seenSceneIds.some((id) => {
    const scene = findScene(id);
    return !scene || (scene.cityId === undefined ? !sceneRunsIn(scene, state.currentCityId)
      : scene.cityId !== state.currentCityId && !state.completedCityIds.includes(scene.cityId) && !leftCityIds(state).includes(scene.cityId));
  }) || state.doneSceneIds.some((id) => !state.seenSceneIds.includes(id)))
    throw new Error("場面を見た記録が一致しません。");
  validateItemUses(state);
  // A done scene gave its `# on_done: item`s; an item such a scene gives is held only once it is done.
  for (const id of state.doneSceneIds) {
    const scene = findScene(id);
    if (!scene || (scene.done.items ?? []).some((item) => !state.inventory[item])) fail();
  }
  const givers = insertedScenes();
  for (const [id, status] of Object.entries(state.inventory)) {
    const definition = encounters.items.find((item) => item.id === id);
    // Held: an item of this city, or one carried through the journey from a city it has done, or one of the other city of this
    // city's round trip; a carried item is never left behind.
    if (!definition || (status === "held" && !itemHeldIn(state, id, state.currentCityId)) ||
        (status === "left_behind" && (definition.carry === "journey" || definition.cityId === state.currentCityId || !state.completedCityIds.includes(definition.cityId)))) fail();
    const giver = givers.find((scene) => scene.done.items?.includes(id));
    if (giver && !state.doneSceneIds.includes(giver.id)) fail();
  }
  const active = state.activeScene;
  if (!active) {
    if (state.observingScene) fail();
    return;
  }
  if (state.activeDate || state.activeTourism) fail();
  // The scene waiting at its observation (docs/17 stage 3a) while one met there runs: at its call, the occasion's own.
  const observing = state.observingScene;
  if (observing) {
    if (observing.call !== "observe") fail();
    const observer = validateRunningScene(state, observing);
    validateSceneMoment({ ...state, activeScene: observing, observingScene: null }, observer, undefined);
    validateSceneMoment(state, validateRunningScene(state, active), observer);
    if (active.call === "observe") fail();
  } else validateSceneMoment(state, validateRunningScene(state, active), undefined);
}

/** A running scene as saved: its story, its choices (its own options or free choices; Ink's turn is their count) and its calls. */
function validateRunningScene(state: GameState, active: ActiveScene): SceneEntry {
  const fail = (): never => { throw new Error("場面の保存状態が一致しません。"); };
  const scene = activeSceneEntry(active);
  if (!sceneRunsIn(scene, state.currentCityId)) fail();
  if (active.storyId !== storyOf(scene) || active.storyHash !== storyFingerprint(activeStoryId(active))) fail();
  if (active.chosen.some((item) => !item.optionId.startsWith("_") && !sceneOption(scene, item.optionId))) fail();
  validateStorySnapshot(activeStoryId(active), active.storyState, active.frame,
    { playerName: state.playerName, heroineName: state.heroineName, choiceCount: active.chosen.length }, state.memories, state.inventory);
  validateSceneCalls(active, scene, state.visitedLandmarkIds);
  return scene;
}
