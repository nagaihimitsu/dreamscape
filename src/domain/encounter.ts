import { t } from "../i18n";
import { encounters } from "../content/encounters";
import { sceneConditionReader } from "./scene-conditions";
import { getCityStoryBackground, landmarks } from "../content";
import type { EncounterDefinition } from "../content/encounter-schemas";
import { beginStory, continueStory, selectStoryChoice, storyFingerprint, validateStorySnapshot, type StoryStep } from "../story/runtime";
import { secureRomanceRoll } from "../random/romance-source";
import { canAccessFreeTime, leaveBattleResult } from "./chapter";
import { evaluateProgression, getPlayerAddress, type Availability, type GameState } from "./game";
import { relationshipTone } from "./romance-tone-scale";
import type { ActiveEncounter } from "./encounter-state";
import { gameCatalog } from "../content/game-catalogs";
import type { EncounterEntryRules } from "../content/encounter-entry-rules";
import { beginLandmarkObservation, startTourismBattle } from "./tourism";
import { meets } from "./conditions";
import { advanceOccasion, commitThen, leaveObservation, occasionSteps, planThen } from "./occasion";
import { visitOrder, visitSlot, type MomentEntry, type VisitSlot } from "./encounter-moments";
import { battles, cityContents, episodes } from "../content";
import { applyChoiceEffects, applyDoneEffects, changesRelationship, choiceDisplay, doneReserve, insertedDoneReserve, sceneById, sceneOption, type ChoiceDisplay } from "./scene-effects";
import { itemHeldIn } from "./item-cities";
import { sceneRunsIn } from "../content/journeys";
import { leftCityIds } from "./round-trip";
import { usableMoney } from "./reservations";
import type { SceneEntry } from "../content/scene-schemas";

/**
 * The inserted scenes of the place files (`# scene: talk` / `encounter`): the game runs each with the encounter content:build
 * writes for it (scripts/scene-table.ts insertedSceneEncounter) and its entry rule (its priority and `when`); its choices' and
 * done effects come from the scene table (scene-effects.ts).
 */
const findEncounter = (id: string) => encounters.encounters.find((item) => item.id === id);
/** The entry rules of the journeys loaded (src/content/game-catalogs.ts; content:build wrote them from the scenes' head tags). */
const placeRules = gameCatalog<EncounterEntryRules>("encounters/entry-rules.json");
/** An encounter's entry rule (its priority and `when`), if it has one. */
export const encounterEntryRule = (encounterId: string) => placeRules.entries.find((entry) => entry.encounterId === encounterId);
/** The entry rules in force (tests add fictional ones to it and take them out again). */
export const encounterEntryRuleList = placeRules.entries;
const entryRule = (event: EncounterDefinition) => encounterEntryRule(event.id);
/** The scene an encounter runs (content:build writes an encounter for each inserted scene only). */
const sceneOf = (id: string): SceneEntry => {
  const scene = sceneById(id);
  if (!scene) throw new Error("道中交流の場面が見つかりません。");
  return scene;
};
/**
 * The landmarks a moment of a scene runs at (stage 3: `visit <landmark>`, `visit any` = every landmark of
 * the scene's city, `place <place>` = the landmarks visited at that place).
 * A `place` of a city whose content is not loaded (another journey's: a production page loads only the open
 * journey's part, src/content/index.ts loadJourneyContent) has no landmark here: none of its places can be visited.
 */
function sceneLandmarks(event: EncounterDefinition): string[] {
  const scene = sceneById(event.id);
  if (!scene) return [];
  // (A stage-4 moment other than a visit runs at no landmark: moments.ts places it.)
  // `visit any` of a journey's scene (journey.ink; docs/16 stage 4a-2): every landmark of its journey's cities.
  return [...new Set(scene.at.flatMap((moment) => "place" in moment
    ? (cityContents[event.cityId ?? ""]?.travel.events ?? []).filter((item) => item.placeId === moment.place).flatMap((item) => visitedLandmarkOfEvent(item.id) ?? [])
    : !("visit" in moment) ? [] : moment.visit === "any" ? landmarks.filter((landmark) => sceneRunsIn(event, landmark.cityId)).map((landmark) => landmark.id) : [moment.visit]))];
}
/** Whether the encounter runs at the landmark's visit. */
export const encounterRunsAt = (encounterId: string, landmarkId: string) => {
  const event = findEncounter(encounterId);
  return !!event && sceneLandmarks(event).includes(landmarkId);
};
/** Every encounter's place at its landmarks' visits, for the order of each slot (encounter-moments.ts; read each time: test cities add encounters). */
const momentEntries = (): MomentEntry[] => encounters.encounters.flatMap((event) => sceneLandmarks(event).map((landmarkId) => ({
  encounterId: event.id, landmarkId, storyId: event.storyId, priority: entryRule(event)?.priority,
  order: sceneById(event.id)?.order ?? 0,
})));
const slotOf = (event: EncounterDefinition): VisitSlot => visitSlot(entryRule(event)?.priority);
/** The encounters of a slot of the landmark's visit, in play order. */
export const landmarkVisitOrder = (landmarkId: string, slot: VisitSlot) => visitOrder(momentEntries(), landmarkId, slot);
/** The slot of an encounter's landmark visit it runs in (before the main part, after a part, while observing, after it). */
export function encounterVisitSlot(encounterId: string): VisitSlot | undefined {
  const event = findEncounter(encounterId);
  return event && slotOf(event);
}
/** The inserted scenes of a landmark's visit by place in its order (the occasion's sequence, occasion.ts): `after observe` runs from the observation. */
export function sceneSchedule(landmarkId: string): { before: string[]; after: string[]; afterPart: Record<string, string[]> } {
  return { before: landmarkVisitOrder(landmarkId, "before"), after: landmarkVisitOrder(landmarkId, "after"),
    afterPart: { guide: landmarkVisitOrder(landmarkId, "afterGuide"), battle: landmarkVisitOrder(landmarkId, "afterBattle") } };
}
const unavailable = (reason: string): Availability => ({ available: false, reason });
const available: Availability = { available: true, reason: "" };

/**
 * The city an encounter runs in: its own, or (the encounter of a scene of the journey's scenario, journey.ink; docs/16 stage
 * 4a-2) the city the party is in.
 */
export const encounterCityId = (event: Pick<EncounterDefinition, "cityId">, state: Pick<GameState, "currentCityId">): string =>
  event.cityId ?? state.currentCityId;

function encounterFingerprint(event: EncounterDefinition): string {
  const text = JSON.stringify(event) + storyFingerprint(event.storyId);
  let hash = 2166136261;
  for (let i = 0; i < text.length; i++) hash = Math.imul(hash ^ text.charCodeAt(i), 16777619);
  return (hash >>> 0).toString(16);
}

export function getActiveEncounterDefinition(active: ActiveEncounter): EncounterDefinition {
  const current = findEncounter(active.encounterId);
  try { if (current && encounterFingerprint(current) === active.contentHash) return current; }
  catch { /* Missing or changed content must not be resumed. */ }
  throw new Error("道中交流の保存状態が一致しません。");
}

function activeStoryId(active: ActiveEncounter): string {
  getActiveEncounterDefinition(active);
  return active.storyId;
}

/**
 * The entry rules of an encounter apart from the moment it is looked up at
 * (its entry rule's `when`, the city, no other scene, not completed unless
 * repeatable, its head # then: and # on_done: payable). Play reads only
 * `available`; the reasons are for Debug's candidate table (momentSceneAvailability).
 */
function getEncounterEntryAvailability(state: GameState, event: EncounterDefinition): Availability {
  if (!sceneRunsIn(event, state.currentCityId)) return unavailable(t("この街の場面ではありません。"));
  if (!meets(state, entryRule(event)?.when)) return unavailable(t("この場所を訪れたあとに出会えます。"));
  if (!canAccessFreeTime(state)) return unavailable(t("旅を進めると始められます。"));
  if (state.activeEncounter || state.activeDate || state.activeTourism || state.activeEpilogue || state.activeBattle)
    return unavailable(t("途中の場面を終えてから始められます。"));
  if (!event.repeatable && state.completedEncounterIds.includes(event.id)) return unavailable(t("この場面は終えています。"));
  // A head # then: (stage 3b) that cannot be paid keeps the scene from showing (2.3).
  const scene = sceneById(event.id);
  const head = scene?.then;
  const plan = head && planThen(state, head, event.id, insertedDoneReserve(event.id));
  if (plan && plan.ok === false) return unavailable(t("この場面の移動ができません。"));
  // Its own # on_done: that spends must be payable from what is left (it is kept back while it runs). With a head then:
  // decided as it starts, the plan read it against what the then: keeps back (the moment's other parts do not run).
  if (plan && plan.ok === true && state.occasion) return available;
  return usableMoney(state) < doneReserve(scene?.done).money ? unavailable(t("この場面の支払いができません。")) : available;
}

/** The encounter's last line ends the scene (EncounterScreen's 「観光に戻る」／「街歩きへ」) instead of reading on. */
export function encounterCanFinish(state: GameState): boolean {
  return !!state.activeEncounter?.frame.ended;
}

/**
 * How a choice of the open encounter shows (decision 43): hidden when what it needs does not hold
 * (`# requires:`, the item of `# give:`/`# use:`), greyed out with the reason when it cannot be paid,
 * open otherwise. The screen and listPlayerActions read this one function.
 */
export function encounterChoiceDisplay(state: GameState, index: number): ChoiceDisplay & { cost?: number } {
  const active = state.activeEncounter;
  const choice = active?.frame.choices.find((item) => item.index === index);
  if (!active || !choice) return { show: "grey", reason: t("この選択肢は使えません。") };
  const scene = sceneOf(active.encounterId);
  const option = sceneOption(scene, choice.optionId);
  if (choice.optionId !== undefined && !option) return { show: "hidden" };
  const shown = choiceDisplay(state, option, doneReserve(scene.done));
  return { ...shown, ...((option?.money ?? 0) < 0 ? { cost: -option!.money! } : {}) };
}

export function getEncounterOptionAvailability(state: GameState, index: number): Availability {
  const shown = encounterChoiceDisplay(state, index);
  return shown.show === "open" ? available : unavailable(shown.show === "grey" ? shown.reason : t("この選択肢は使えません。"));
}

function variables(state: GameState) {
  return { player_address: getPlayerAddress(state), romance_stage: state.romanceStage, ending_reached: state.endingReached, relationship_tone: relationshipTone(state) };
}
function checkedStep(step: StoryStep): StoryStep {
  if (step.effects.length) throw new Error("道中交流に未対応の効果があります。");
  return step;
}
function withStep(active: ActiveEncounter, step: StoryStep): ActiveEncounter {
  checkedStep(step);
  return { ...active, storyState: step.storyState, frame: step.frame };
}

function beginEncounter(state: GameState, event: EncounterDefinition): GameState {
  const id = event.id;
  const step = checkedStep(beginStory(event.storyId, state, variables(state), state.memories, state.inventory,
    getCityStoryBackground(state.currentCityId, state.travel.currentPlaceId), sceneConditionReader(state)));
  const next = { ...state, revision: state.revision + 1 };
  return { ...next, activeEncounter: {
    encounterId: id, runId: `${id}:${next.revision}`, contentHash: encounterFingerprint(event),
    storyId: event.storyId, storyHash: storyFingerprint(event.storyId), storyState: step.storyState, frame: step.frame, chosen: [],
  } };
}

/**
 * An `after observe` encounter can start from the observation of the landmark's visit now: the occasion's landmark, not
 * started in this occasion, the entry rules.
 */
export function getTourismEncounterAvailability(state: GameState, id: string): Availability {
  const event = findEncounter(id);
  const occasion = state.occasion;
  // The observation's landmark: the occasion's, or (an observation opened outside a map trip: Debug, tests) the open one's.
  const landmarkId = occasion ? occasion.landmarkId : state.activeTourism?.phase === "exploring" ? state.activeTourism.landmarkId : null;
  if (!event || !sceneRunsIn(event, state.currentCityId) || slotOf(event) !== "observe" || !landmarkId ||
      (occasion && occasion.at !== "main:observe") || !encounterRunsAt(id, landmarkId) || !state.visitedLandmarkIds.includes(landmarkId) ||
      (state.activeTourism && (state.activeTourism.phase !== "exploring" || state.activeTourism.landmarkId !== landmarkId)) ||
      state.activeBattle || state.activeDate || state.activeEncounter || state.activeEpilogue ||
      occasion?.started.includes(id) || (!event.repeatable && state.completedEncounterIds.includes(id)))
    return unavailable(t("今は話しかけられません。"));
  return getEncounterEntryAvailability({ ...state, activeTourism: null }, event);
}

/** The next `after observe` encounter that can start from the observation now (the observation's 「進む」, and on returning to it). */
export function nextObservationScene(state: GameState): string | undefined {
  const landmarkId = state.occasion?.landmarkId ?? state.activeTourism?.landmarkId;
  return landmarkId ? landmarkVisitOrder(landmarkId, "observe").find((item) => getTourismEncounterAvailability(state, item).available) : undefined;
}

/**
 * Start an encounter met from the observation: it returns to the observation (the occasion's position stays there). An
 * observation opened outside a map trip (Debug, tests) gains its occasion here: a visit without a map event (its
 * observation, then the landmark's battle when it can start).
 */
export function startTourismEncounter(state: GameState, id: string, expectedRevision: number): GameState {
  if (state.revision !== expectedRevision || !getTourismEncounterAvailability(state, id).available) return state;
  const occasion = state.occasion ?? { kind: "visit" as const, eventId: null, landmarkId: state.activeTourism!.landmarkId,
    parts: ["observe" as const, "battle" as const], ran: ["observe" as const], at: "main:observe", started: [] };
  return beginMomentScene({ ...state, activeTourism: null, occasion: { ...occasion, started: [...occasion.started, id] } }, id);
}

/** Start the next eligible encounter of the observation, once per visit. */
export function nextTourismEncounter(state: GameState): GameState {
  const id = state.activeTourism?.phase === "exploring" ? nextObservationScene(state) : undefined;
  return id ? startTourismEncounter(state, id, state.revision) : state;
}

/** Why an inserted scene can or cannot start now (Debug's candidate table reads the reason). */
export function momentSceneAvailability(state: GameState, id: string): Availability {
  const event = findEncounter(id);
  return event ? getEncounterEntryAvailability(state, event) : unavailable(t("場面が見つかりません。"));
}

/** Begin an inserted scene of the occasion: its head # then: is decided (paid) at its start. */
export function beginMomentScene(state: GameState, id: string): GameState {
  const begun = beginEncounter(state, findEncounter(id)!);
  const head = sceneById(id)?.then;
  return head ? commitThen(begun, head, id, insertedDoneReserve(id)) : begun;
}

/**
 * The landmark a map event visits: a sightseeing episode's or a special battle's landmark
 * (a finale and a date are other moments, not visits).
 */
export function visitedLandmarkOfEvent(eventId: string): string | undefined {
  const episode = episodes.find((item) => item.id === eventId);
  if (episode) return episode.kind === "city_finale" ? undefined : episode.landmarkId ?? undefined;
  return battles.find((battle) => battle.id === eventId)?.landmarkId ?? undefined;
}

/** The battle result screen's 「街歩きへ戻る／進む」: leave the result, then the occasion goes on (after battle, +N, its end). */
export function leaveBattleToFreeTime(state: GameState, expectedRevision: number, nextRoll: () => number = secureRomanceRoll): GameState {
  return leaveBattleResult(state, expectedRevision, nextRoll);
}

/** What finishing the open encounter leads to: back to the observation, on to more of the occasion, or free time (the finish button's label). */
export function encounterLeadsOnward(state: GameState): "observe" | "onward" | false {
  if (!state.activeEncounter || !encounterCanFinish(state)) return false;
  const after = advanceOccasion(finishEncounter(state, state.revision), () => 0);
  if (after.activeTourism?.phase === "exploring") return "observe";
  return after.activeEncounter || after.activeTourism || after.activeBattle || after.activeDate || after.activeEpilogue ? "onward" : false;
}

/** The observation's 「進む」: the next waiting `after observe` encounter, else the next main part (or, during a battle, back to it). */
export function proceedFromTourism(state: GameState, expectedRevision: number, nextRoll: () => number = secureRomanceRoll): GameState {
  if (state.revision !== expectedRevision) return state;
  if (state.activeBattle) return startTourismBattle(state, expectedRevision);
  const next = nextTourismEncounter(state);
  return next !== state ? next : state.occasion ? leaveObservation(state, nextRoll) : startTourismBattle(state, expectedRevision);
}

/** After an encounter's action, its occasion goes on (the next scene, the observation again, the next part, or its end). */
export function continueTourismEncounters(previous: GameState, next: GameState, nextRoll: () => number = secureRomanceRoll): GameState {
  if (next === previous || next.activeEncounter) return next;
  // Back in the observation: the next waiting encounter of it starts (once per visit).
  if (next.activeTourism?.phase === "exploring" && previous.activeEncounter) return nextTourismEncounter(next);
  return advanceOccasion(next, nextRoll);
}

/** A choice's tags apply first (one save), then Ink goes on with the new state (4.4). */
export function chooseEncounter(state: GameState, index: number, expectedRevision: number, nextRoll: () => number = secureRomanceRoll): GameState {
  const active = state.activeEncounter;
  if (state.revision !== expectedRevision || !active || !getEncounterOptionAvailability(state, index).available) return state;
  const scene = sceneOf(getActiveEncounterDefinition(active).id);
  const choice = active.frame.choices.find((item) => item.index === index)!;
  const option = sceneOption(scene, choice.optionId);
  const applied = option ? applyChoiceEffects(state, scene.id, option, nextRoll) : { state };
  const next = applied.state;
  const profile = "profile" in applied ? applied.profile : undefined;
  const chosen = [...active.chosen, { optionId: option?.id ?? `_${choice.index}`, ...(profile ? { result: profile.result, roll: profile.roll } : {}) }];
  const step = selectStoryChoice(activeStoryId(active), active.storyState, active.frame, index, next.memories, {},
    { ...variables(next), ...(profile ? { romance_result: profile.result } : {}) }, next.inventory, sceneConditionReader(next));
  return { ...next, revision: state.revision + 1, activeEncounter: withStep({ ...active, chosen }, step) };
}

/** Read on to the next line (a choice or the last line waits). */
export function advanceEncounter(state: GameState, expectedRevision: number): GameState {
  const active = state.activeEncounter;
  if (state.revision !== expectedRevision || !active) return state;
  let event: EncounterDefinition;
  try { event = getActiveEncounterDefinition(active); }
  catch { return state; }
  if (!sceneRunsIn(event, state.currentCityId) || active.frame.choices.length || active.frame.ended) return state;
  return { ...state, revision: state.revision + 1, activeEncounter: withStep(active, continueStory(activeStoryId(active), active.storyState, active.frame, state.memories, variables(state), state.inventory, sceneConditionReader(state))) };
}

/** Close the scene: seen; done unless a 「また今度」 was chosen, with its # on_done: (A24: in this one save). */
function finishPlaceScene(state: GameState, active: ActiveEncounter, event: EncounterDefinition): GameState {
  const scene = sceneOf(event.id);
  const chosen = active.chosen.map((item) => sceneOption(scene, item.optionId)).filter((option) => !!option);
  const later = chosen.some((option) => option!.later);
  const seenEncounterIds = state.seenEncounterIds.includes(event.id) ? state.seenEncounterIds : [...state.seenEncounterIds, event.id];
  let next: GameState = { ...state, revision: state.revision + 1, activeEncounter: null, seenEncounterIds };
  if (!later) {
    next = applyDoneEffects({ ...next, completedEncounterIds: next.completedEncounterIds.includes(event.id) ? next.completedEncounterIds : [...next.completedEncounterIds, event.id] },
      scene.id, scene.done);
  }
  return changesRelationship(later ? {} : scene.done, chosen as never) ? evaluateProgression(next) : next;
}

export function finishEncounter(state: GameState, expectedRevision: number): GameState {
  return backToObservation(finishEncounterScene(state, expectedRevision));
}

/** An encounter met from the observation returns to it as it closes (its next one, if any, starts in continueTourismEncounters). */
function backToObservation(state: GameState): GameState {
  const occasion = state.occasion;
  if (!occasion?.landmarkId || occasion.at !== "main:observe" || occasion.then || state.activeEncounter || state.activeTourism) return state;
  return beginLandmarkObservation(state, occasion.landmarkId);
}

function finishEncounterScene(state: GameState, expectedRevision: number): GameState {
  const active = state.activeEncounter;
  if (state.revision !== expectedRevision || !active || !active.frame.ended) return state;
  const event = getActiveEncounterDefinition(active);
  return sceneRunsIn(event, state.currentCityId) ? finishPlaceScene(state, active, event) : state;
}

/**
 * itemUses names, for exactly the gifted and used items, the scene and option that gave the item away (`# give:`) or used it
 * (`# use:`, or its scene's `# on_done: use` with no option), in a scene that has run so far.
 */
function validateItemUses(state: GameState): void {
  const spent = Object.entries(state.inventory).filter(([, status]) => status === "gifted" || status === "used");
  const consistent = Object.keys(state.itemUses).length === spent.length && spent.every(([id, status]) => {
    const use = state.itemUses[id];
    const tagged = use && sceneById(use.encounterId);
    if (!use || !tagged) return false;
    if (use.optionId === undefined) return status === "used" && !!tagged.done.use?.includes(id);
    const option = sceneOption(tagged, use.optionId);
    const running = state.activeEncounter?.encounterId === tagged.id && state.activeEncounter.chosen.some((item) => item.optionId === option?.id);
    // A battle's conversation choice (stage 5; a place file's battle knot): applied by its run (still going), or on its
    // first play (its result recorded).
    const battleId = tagged.kind === "battle" && tagged.main && "battle" in tagged.main ? tagged.main.battle : undefined;
    const byBattle = !!battleId && (state.battleRecords.some((record) => record.battleId === battleId) ||
      (state.activeBattle?.battleId === battleId && !!option && state.activeBattle.appliedOptionIds.includes(option.id)));
    // A city epilogue's choice (2026-11-29: エジプト編 leaves the boat model at the inn): while it is read, or once it was read.
    const byEpilogue = tagged.kind === "epilogue" && !!tagged.cityId && (state.viewedEpilogueCityIds.includes(tagged.cityId) ||
      (tagged.cityId === state.currentCityId && !!state.activeEpilogue && state.activeEpilogue.kind === undefined));
    return !!option && (status === "gifted" ? option.give?.item : option.use) === id && (battleId ? byBattle :
      tagged.kind === "date" || tagged.kind === "guide" || byEpilogue || state.completedEncounterIds.includes(tagged.id) ||
        state.seenEncounterIds.includes(tagged.id) || running);
  });
  if (!consistent) throw new Error("品物を渡した・使った記録が一致しません。");
}

/**
 * An encounter in progress belongs to the running occasion (stage 3b): started in it, at its
 * landmark's visit, and either its current step or (an `after observe` one) met from its observation.
 */
function validateEncounterMoment(state: GameState, event: EncounterDefinition): void {
  const occasion = state.occasion;
  const fail = () => { throw new Error("道中交流の時点の記録が一致しません。"); };
  if (!occasion || !occasion.started.includes(event.id)) return fail();
  // Met from a visit's observation (it returns there).
  if (occasion.at === "main:observe" && slotOf(event) === "observe")
    return occasion.landmarkId && encounterRunsAt(event.id, occasion.landmarkId) ? undefined : fail();
  // A step of the occasion's sequence (a visit's, or a stage-4 moment's: its trip, ticket counter, date, finale, hotel, …), after its part when it follows one.
  const step = occasionSteps(occasion).find((item) => "scene" in item && item.scene === event.id);
  if (occasion.at !== event.id || !step || ("after" in step && step.after && !occasion.ran.includes(step.after))) fail();
}

/** Reject changed scripts, invalid snapshots and impossible item records. */
export function validateEncounterState(state: GameState): void {
  const fail = (): never => { throw new Error("道中交流の保存状態が一致しません。"); };
  // Seen encounters belong to this city or to a city the journey has completed or left on a round trip (a journey's scene: to its
  // journey); every completed one was seen.
  if (state.seenEncounterIds.some((id) => {
    const event = findEncounter(id);
    return !event || (event.cityId === undefined ? !sceneRunsIn(event, state.currentCityId)
      : event.cityId !== state.currentCityId && !state.completedCityIds.includes(event.cityId) && !leftCityIds(state).includes(event.cityId));
  }) || state.completedEncounterIds.some((id) => !state.seenEncounterIds.includes(id)))
    throw new Error("道中交流を見た記録が一致しません。");
  validateItemUses(state);
  for (const id of state.completedEncounterIds) {
    const event = findEncounter(id);
    if (!event || (event.completionItemId && !state.inventory[event.completionItemId])) fail();
  }
  for (const [id, status] of Object.entries(state.inventory)) {
    const definition = encounters.items.find((item) => item.id === id);
    // Held: an item of this city, or one carried through the journey from a city it has done, or one of the other city of this
    // city's round trip; a carried item is never left behind.
    if (!definition || (status === "held" && !itemHeldIn(state, id, state.currentCityId)) ||
        (status === "left_behind" && (definition.carry === "journey" || definition.cityId === state.currentCityId || !state.completedCityIds.includes(definition.cityId)))) fail();
    const completionEvent = encounters.encounters.find((item) => item.completionItemId === id);
    if (completionEvent && !state.completedEncounterIds.includes(completionEvent.id)) fail();
  }
  const active = state.activeEncounter;
  if (!active) return;
  const event = getActiveEncounterDefinition(active);
  if (!sceneRunsIn(event, state.currentCityId)) fail();
  if (state.activeDate || state.activeTourism || state.activeEpilogue || state.activeBattle) fail();
  validateEncounterMoment(state, event);
  if (active.storyId !== event.storyId || active.storyHash !== storyFingerprint(activeStoryId(active))) fail();
  // Its choices so far are its own options (or free choices); Ink's turn is their count.
  const scene = sceneOf(event.id);
  if (active.chosen.some((item) => !item.optionId.startsWith("_") && !sceneOption(scene, item.optionId))) fail();
  validateStorySnapshot(activeStoryId(active), active.storyState, active.frame,
    { playerName: state.playerName, heroineName: state.heroineName, choiceCount: active.chosen.length }, state.memories, state.inventory);
}
