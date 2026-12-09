import { t } from "../i18n";
import { encounters } from "../content/encounters";
import { sceneConditionReader } from "./scene-conditions";
import { getCityStoryBackground, landmarks, scenes } from "../content";
import { beginStory, continueStory, frameCall, selectStoryChoice, storyFingerprint, validateStorySnapshot } from "../story/runtime";
import { secureRomanceRoll } from "../random/romance-source";
import { canAccessFreeTime } from "./chapter";
import { evaluateProgression, type Availability, type GameState } from "./game";
import type { ActiveScene } from "./scene-state";
import { enterSceneCall, returnFromSceneCall, sceneStoryVariables as variables, settleSceneStep, validateSceneCalls } from "./scene-quiz";
import { completedDateCount, meets } from "./conditions";
import { advanceOccasion, commitThen, occasionSteps, openRomanceEnding, planThen } from "./occasion";
import { cityContents } from "../content";
import { applyChoiceEffects, applyDoneEffects, changesRelationship, choiceDisplay, doneReserve, drawSceneTickets, insertedDoneReserve, sceneById, sceneOption, sceneTicketIndex, type ChoiceDisplay } from "./scene-effects";
import { confessionResult, deferralAnswer } from "./date-rules";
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
 * The landmark an inserted scene is drawn at (its heading's place and photo; docs/17 stage 3c-2): the observation of the scene it
 * runs at (`# at: scene <scene>`: that scene's `# observe:`), else the first landmark of the place it runs at (`# at: place`), else
 * the observation it runs at (`# at: observe`; stage 3a). A scene at another moment (a date's, the hotel's, a trip's…; stage 4) and a
 * journey's scene (it runs in every city of its journey) have none. A city whose content is not loaded (another journey's: a
 * production page loads only the open journey's part, src/content/index.ts loadJourneyContent) has no place here.
 */
export function sceneLandmarkId(scene: SceneEntry): string | undefined {
  if (scene.cityId === undefined) return undefined;
  const places = cityContents[scene.cityId]?.travel.places ?? [];
  return scene.at.flatMap((moment) => "scene" in moment ? sceneById(moment.scene)?.observe ?? []
    : "place" in moment ? places.find((place) => place.id === moment.place)?.landmarkIds?.[0] ?? [] : [])[0]
    ?? scene.at.flatMap((moment) => ("observe" in moment ? [moment.observe] : []))[0];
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
  if (state.activeScene || state.activeDate)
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

/**
 * The outcome a `# confession` scene fixes as it starts (docs/17 stage 4a): a confession's (accepted, deferred or rejected), or her
 * answer to a deferral (accepted or rejected), from the relationship and the journey's thresholds alone (never random).
 */
const confessionOutcome = (state: GameState, scene: SceneEntry) =>
  scene.confession === "answer" ? deferralAnswer(state) : scene.confession === "confess" ? confessionResult(state) : undefined;

/**
 * Start a scene: its reaction tickets are drawn now (one for each `# profile:` option) and a confession's outcome is fixed now,
 * both saved with it (docs/17 stage 4a), so reading it again changes neither.
 */
function beginScene(state: GameState, scene: SceneEntry, nextRoll: () => number): GameState {
  const id = scene.id;
  const storyId = storyOf(scene);
  const confession = confessionOutcome(state, scene);
  const tickets = drawSceneTickets(scene, nextRoll);
  const step = beginStory(storyId, state, { ...variables(state), ...(confession ? { confession_result: confession } : {}) }, state.memories, state.inventory,
    getCityStoryBackground(state.currentCityId, state.travel.currentPlaceId), sceneConditionReader(state));
  const next = { ...state, revision: state.revision + 1 };
  // A scene that opens on a quiz (no line before it) waits at its question (on an observation: at it).
  return { ...next, activeScene: settleSceneStep({
    sceneId: id, runId: `${id}:${next.revision}`, contentHash: scene.fingerprint,
    storyId, storyHash: storyFingerprint(storyId), storyState: step.storyState, frame: step.frame, chosen: [],
    ...(tickets.length ? { tickets } : {}), ...(confession ? { confession } : {}),
  }, scene, step) };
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
 * A `# at: observe` scene (docs/17 stage 3a) can start from the observation of its landmark now (a scene's `-> observe ->`): not
 * started in this occasion, and the scene's own rules (getSceneEntryAvailability; the observing scene keeps its `# on_done:` payment
 * back).
 */
export function getObservationSceneAvailability(state: GameState, id: string): Availability {
  const scene = findScene(id);
  const occasion = state.occasion;
  const observer = sceneObserver(state);
  const landmarkId = observer?.landmarkId;
  if (!scene || !observer || !occasion || !sceneRunsIn(scene, state.currentCityId) || !landmarkId || !observesAt(scene, landmarkId) ||
      state.activeDate ||
      occasion.started.includes(id) || (scene.repeat !== "always" && state.doneSceneIds.includes(id)))
    return unavailable(t("今は話しかけられません。"));
  return getSceneEntryAvailability({ ...state, activeScene: null, observingScene: observer.active }, scene);
}

/** The next `# at: observe` scene that can start from the observation now (its 「進む」, and on returning to it). */
export function nextObservationScene(state: GameState): string | undefined {
  const landmarkId = sceneObserver(state)?.landmarkId;
  return landmarkId ? observeScenes(landmarkId).find((item) => getObservationSceneAvailability(state, item).available) : undefined;
}

/**
 * Start a scene met from a scene's observation (`-> observe ->`): the scene waits at its observation (observingScene) until this one
 * ends, then it is open there again.
 */
export function startObservationScene(state: GameState, id: string, expectedRevision: number, nextRoll: () => number = secureRomanceRoll): GameState {
  if (state.revision !== expectedRevision || !getObservationSceneAvailability(state, id).available) return state;
  const observer = sceneObserver(state)!;
  const occasion = state.occasion!;
  return beginMomentScene({ ...state, activeScene: null, observingScene: observer.active, occasion: { ...occasion, started: [...occasion.started, id] } }, id, nextRoll);
}

/** Start the next eligible scene of the observation, once per occasion. */
export function startNextObservationScene(state: GameState, nextRoll: () => number = secureRomanceRoll): GameState {
  const id = nextObservationScene(state);
  return id ? startObservationScene(state, id, state.revision, nextRoll) : state;
}

/** Why an inserted scene can or cannot start now (Debug's candidate table reads the reason). */
export function momentSceneAvailability(state: GameState, id: string): Availability {
  const scene = findScene(id);
  return scene ? getSceneEntryAvailability(state, scene) : unavailable(t("場面が見つかりません。"));
}

/** Begin an inserted scene of the occasion: its head # then: is decided (paid) at its start. */
export function beginMomentScene(state: GameState, id: string, nextRoll: () => number = secureRomanceRoll): GameState {
  const scene = sceneOf(id);
  const begun = beginScene(state, scene, nextRoll);
  const head = scene.then;
  return head ? commitThen(begun, head, id, insertedDoneReserve(id)) : begun;
}

/** What finishing the open encounter leads to: back to the observation, on to more of the occasion, or free time (the finish button's label). */
export function sceneLeadsOnward(state: GameState): "observe" | "onward" | false {
  if (!state.activeScene || !sceneCanFinish(state)) return false;
  const finished = finishScene(state, state.revision);
  // Met from a scene's observation (docs/17 stage 3a): back to it.
  if (state.observingScene && finished.activeScene?.call === "observe") return "observe";
  const after = advanceOccasion(finished, () => 0);
  return after.activeScene || after.activeDate ? "onward" : false;
}

/**
 * The observation's 「進む」 (a scene's `-> observe ->`; docs/17 stage 3a): the next waiting `# at: observe` scene, else the scene
 * reads on from its call.
 */
export function proceedFromObservation(state: GameState, expectedRevision: number, nextRoll: () => number = secureRomanceRoll): GameState {
  if (state.revision !== expectedRevision) return state;
  const next = startNextObservationScene(state, nextRoll);
  if (next !== state) return next;
  const observer = sceneObserver(state);
  return observer && !state.occasion?.logo ? returnFromSceneCall(state, observer.active) : state;
}

/** After an encounter's action, its occasion goes on (the next scene, the observation again, the next part, or its end). */
export function continueAfterScene(previous: GameState, next: GameState, nextRoll: () => number = secureRomanceRoll): GameState {
  if (next === previous) return next;
  // Back at a scene's observation (docs/17 stage 3a): the next waiting scene of it starts (once per occasion).
  if (previous.observingScene && !next.observingScene && sceneObserver(next)) return startNextObservationScene(next, nextRoll);
  if (next.activeScene) return next;
  return advanceOccasion(next, nextRoll);
}

/**
 * A choice's tags apply first (one save), then Ink goes on with the new state (4.4). A `# profile:` choice reads the ticket the scene
 * drew as it started (docs/17 stage 4a).
 */
export function chooseScene(state: GameState, index: number, expectedRevision: number): GameState {
  const active = state.activeScene;
  if (state.revision !== expectedRevision || !active || active.call || frameCall(active.frame) || state.occasion?.logo ||
      !getSceneOptionAvailability(state, index).available) return state;
  const scene = activeSceneEntry(active);
  const choice = active.frame.choices.find((item) => item.index === index)!;
  const option = sceneOption(scene, choice.optionId);
  const ticket = option?.profile ? active.tickets?.[sceneTicketIndex(scene, option.id)] : undefined;
  const applied = option ? applyChoiceEffects(state, scene.id, option, ticket) : { state };
  const next = applied.state;
  const profile = "profile" in applied ? applied.profile : undefined;
  const chosen = [...active.chosen, { optionId: option?.id ?? `_${choice.index}`, ...(profile ? { result: profile.result, chance: profile.chance } : {}) }];
  const step = selectStoryChoice(activeStoryId(active), active.storyState, active.frame, index, next.memories, {},
    { ...variables(next), ...(profile ? { romance_result: profile.result } : {}) }, next.inventory, sceneConditionReader(next));
  return { ...next, revision: state.revision + 1, activeScene: settleSceneStep({ ...active, chosen }, scene, step) };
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
  if (frameCall(active.frame)) return { ...state, revision: state.revision + 1, activeScene: enterSceneCall(active, scene) };
  if (active.frame.choices.length || active.frame.ended) return state;
  const step = continueStory(activeStoryId(active), active.storyState, active.frame, state.memories, variables(state), state.inventory, sceneConditionReader(state));
  return { ...state, revision: state.revision + 1, activeScene: settleSceneStep(active, scene, step) };
}

/**
 * Close the scene: seen; done unless a 「また今度」 was chosen, with its # on_done: (A24: in this one save). A confession's outcome
 * (docs/17 stage 4a) is the confession status now, unless a `# withhold` choice was chosen; an acceptance opens 「交際開始」.
 */
function finishPlaceScene(state: GameState, active: ActiveScene, scene: SceneEntry): GameState {
  const chosen = active.chosen.map((item) => sceneOption(scene, item.optionId)).filter((option) => !!option);
  const later = chosen.some((option) => option!.later);
  const outcome = later || chosen.some((option) => option!.withhold) ? undefined : active.confession;
  const seenSceneIds = state.seenSceneIds.includes(scene.id) ? state.seenSceneIds : [...state.seenSceneIds, scene.id];
  let next: GameState = { ...state, revision: state.revision + 1, activeScene: null, seenSceneIds };
  if (!later) {
    const first = !next.doneSceneIds.includes(scene.id);
    if (first) next = { ...next, doneSceneIds: [...next.doneSceneIds, scene.id] };
    // Its # on_done: the first time it is done, and every time for a scene repeated always. A scene played once that runs again
    // (Debug's replay, a then: <scene> back to it) gives nothing twice: no second count, payment or clear (AGENTS.md; a date's
    // main # on_done: is applied the first time too).
    if (first || scene.repeat === "always") next = applyDoneEffects(next, scene.id, scene.done);
    // A 話 done for the first time (docs/17 stage 2b) is the thing finished last (前回までのあらすじ) and is timed (lived-times.ts).
    if (first && storyScene(scene.id)) next = withLivedTimes({ ...next, recapId: scene.id }, [scene.id]);
  }
  // The confession (a rejection remembers how many dates there were, for `date_since_rejection`; an acceptance is the ending).
  if (outcome) next = { ...next, confessionStatus: outcome, lastRejectedDateCount: outcome === "rejected" ? completedDateCount(next) : null,
    recoveryAfterRejection: false, endingReached: next.endingReached || outcome === "accepted" };
  // The romance stage reads the relationship and the number of dates (`# on_done: count dates`).
  const progressed = outcome || changesRelationship(later ? {} : scene.done, chosen as never) ? evaluateProgression(next) : next;
  return outcome === "accepted" ? openRomanceEnding(progressed) : progressed;
}

export function finishScene(state: GameState, expectedRevision: number): GameState {
  return backToObserver(finishInsertedScene(state, expectedRevision));
}

/** A scene met from a scene's observation returns to it as it closes: the scene waiting there is open again (docs/17 stage 3a). */
function backToObserver(state: GameState): GameState {
  return state.activeScene || !state.observingScene ? state : { ...state, activeScene: state.observingScene, observingScene: null };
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
      tagged.kind === "date" || state.doneSceneIds.includes(tagged.id) ||
        state.seenSceneIds.includes(tagged.id) || running);
  });
  if (!consistent) throw new Error("品物を渡した・使った記録が一致しません。");
}

/**
 * An encounter in progress belongs to the running occasion (stage 3b): started in it, and either its
 * current step or (an `# at: observe` one) met from its observation.
 */
function validateSceneMoment(state: GameState, scene: SceneEntry, observer: SceneEntry | undefined): void {
  const occasion = state.occasion;
  const fail = () => { throw new Error("場面の時点の記録が一致しません。"); };
  // Met from a scene's observation (docs/17 stage 3a): of that scene's landmark, started in the occasion; the scene waiting there
  // is the occasion's own.
  if (observer) return occasion?.started.includes(scene.id) && observer.observe && observesAt(scene, observer.observe) ? undefined : fail();
  // The scene a "scene" occasion plays (its main part; docs/17 stage 2b): started from the map or by a # then: <scene>.
  if (occasion?.kind === "scene" && occasion.sceneId === scene.id && occasion.at === "main:scene") return;
  if (!occasion || !occasion.started.includes(scene.id)) return fail();
  // A step of the occasion's sequence (a map scene's, or a stage-4 moment's: its trip, ticket counter, date, finale, hotel, …), after its part when it follows one.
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
  if (state.activeDate) fail();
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
  // Its reaction tickets, one for each `# profile:` option, and a confession's outcome (an answer is never another deferral; stage 4a).
  if ((active.tickets?.length ?? 0) !== scene.options.filter((option) => option.profile).length || !scene.confession !== !active.confession ||
      (scene.confession === "answer" && active.confession === "deferred")) fail();
  validateStorySnapshot(activeStoryId(active), active.storyState, active.frame,
    { playerName: state.playerName, heroineName: state.heroineName, choiceCount: active.chosen.length }, state.memories, state.inventory);
  validateSceneCalls(active, scene);
  return scene;
}
