import { t } from "../i18n";
import { getOutfit, responseProfiles, scenes } from "../content";
import { INSERTED_KINDS, type SceneDone, type SceneEntry, type SceneOption } from "../content/scene-schemas";
import { responseProfileSchema } from "../content/schemas";
import { secureRomanceRoll } from "../random/romance-source";
import { meets } from "./conditions";
import { itemUsableIn } from "./item-cities";
import type { GameState } from "./game-state-schema";
import { usableMoney } from "./reservations";
import { decideThen, thenPlanOf } from "./occasion-hooks";
import { createRomanceRollPlan, resolveRomanceChoice, type RomanceRollTicket } from "./romance-random";
import { meetTerms } from "./glossary";

/**
 * The tags' effects (the unified event design, stage 3a, 4.4): how a choice shows (hidden, greyed
 * out with the reason, or open; decision 43), what choosing it does, and what a scene does when
 * it is done. Pure (the random roll of a `# profile:` choice is drawn by the given source and
 * returned with the result). The game applies a choice's effects before passing the choice to
 * Ink, in the same action (one save), so the lines after it read the new state, and a reload or a
 * second tap never applies them twice (A24, 4.6).
 */

/** A scene by its ID (scenes.json). */
export const sceneById = (id: string): SceneEntry | undefined => scenes.find((scene) => scene.id === id);
/**
 * A scene without `# at:` (docs/17 stage 2b): it has no moment of its own; the map starts it (a map event of its ID) or another
 * scene's `# then: <scene>`.
 */
export const sceneWithoutMoment = (id: string | null | undefined): SceneEntry | undefined => {
  const scene = id ? sceneById(id) : undefined;
  return scene?.kind === "scene" && !scene.at.length ? scene : undefined;
};
export const sceneOption = (scene: SceneEntry | undefined, optionId: string | undefined): SceneOption | undefined =>
  optionId === undefined ? undefined : scene?.options.find((option) => option.id === optionId);

/** What a scene keeps back while it runs: its own `# on_done:` that spends (paid when it is done). */
export const doneReserve = (done: SceneDone | undefined) => ({ money: Math.max(0, -(done?.money ?? 0)) });
/** An inserted place scene's reserve (a main part's first payment is the occasion's: reservations.ts runningMainPayment). */
export const insertedDoneReserve = (sceneId: string) => {
  const scene = sceneById(sceneId);
  return doneReserve(scene && INSERTED_KINDS.includes(scene.kind) ? scene.done : undefined);
};

export type ChoiceDisplay =
  /** A `# requires:`, `# give:` or `# use:` that does not hold, or a `# outfit:` owned already: not shown at all (no reason; decision 43). */
  | { show: "hidden" }
  /** Not affordable: shown greyed out with the reason (money). */
  | { show: "grey"; reason: string }
  | { show: "open" };

// An item of this city, or one carried through the journey from a city it has done (the item design §2.4).
const itemOfCity = (state: Readonly<GameState>, itemId: string) => itemUsableIn(state, itemId, state.currentCityId);
const holds = (state: Readonly<GameState>, itemId: string) => itemOfCity(state, itemId) && state.inventory[itemId] === "held";

/**
 * How a choice shows now. `reserve`: what the running scene keeps back (its `# on_done:` that
 * spends), so the choices leave it payable. Hiding comes first: a hidden choice shows no reason.
 */
export function choiceDisplay(state: Readonly<GameState>, option: SceneOption | undefined, reserve = { money: 0 }): ChoiceDisplay {
  if (!option) return { show: "open" };
  if (option.requires?.some((condition) => !meets(state, condition))) return { show: "hidden" };
  for (const item of [option.give?.item, option.use]) if (item && !holds(state, item)) return { show: "hidden" };
  // An outfit the party has already (2026-11-26): it is never bought or given twice.
  if (option.outfit && (state.outfits ?? []).includes(option.outfit)) return { show: "hidden" };
  const money = -(option.money ?? 0);
  // A choice that decides a # then: (2.3, 4.4) is read as it decides it: after its own tags (applyChoiceEffects decides it then),
  // with the scene's # on_done: still to pay as it ends (unless 「また今度」), against what the then: keeps back where it goes
  // (today's fare home and the moment's other parts are not kept back then). Greyed when that cannot be paid.
  if (option.then && state.occasion && !state.occasion.then) {
    if (money > 0 && state.travelBudget < money) return { show: "grey", reason: t("旅行予算が足りません。") };
    const after = applyChoiceTags(state as GameState, option);
    const plan = thenPlanOf(after, option.then, option.later ? undefined : reserve);
    if (plan.ok === false) return { show: "grey", reason: plan.reason };
    if (plan.ok === true) return { show: "open" };
    // (A then: that does nothing now, an epilogue read already: the choice is read as any other.)
  }
  if (money > 0 && usableMoney(state) - reserve.money < money)
    return { show: "grey", reason: state.travelBudget - reserve.money >= money ? t("帰りの交通費を確保しているため、今は使えません。") : t("旅行予算が足りません。") };
  return { show: "open" };
}

/** The romance result of a `# profile:` choice (decision 39), with its chance in percent. */
export type ProfileResult = { profileId: string; result: "positive" | "negative"; chance: number };

const addRelationship = (state: GameState, rel: SceneOption["rel"]): GameState =>
  rel ? { ...state, affection: state.affection + (rel.affection ?? 0), trust: state.trust + (rel.trust ?? 0), spark: state.spark + (rel.spark ?? 0) } : state;

function applyMoney(state: GameState, amount: number | undefined): GameState {
  if (!amount) return state;
  const total = state.travelBudget + amount;
  if (!Number.isSafeInteger(total) || total < 0) throw new Error("旅行予算の記録が一致しません。");
  return { ...state, travelBudget: total };
}

const addFlags = (state: GameState, flags: readonly string[] | undefined): GameState => {
  const added = (flags ?? []).filter((flag) => !state.storyProgress.flags.includes(flag));
  return added.length ? { ...state, storyProgress: { ...state.storyProgress, flags: [...state.storyProgress.flags, ...added] } } : state;
};
/** `# clue:` / `# on_done: clue` (2026-11-18): the clues heard, recorded in 手がかり帳 once (a clue found already stays as it is). */
const addClues = (state: GameState, clues: readonly string[] | undefined): GameState => {
  const added = [...new Set(clues ?? [])].filter((id) => !state.discoveredClueIds.includes(id));
  return added.length ? { ...state, discoveredClueIds: [...state.discoveredClueIds, ...added] } : state;
};

/** `# on_done: count <name>` (docs/17 stage 2b): one more for each name (a name written twice adds two). */
const addCounts = (state: GameState, names: readonly string[] | undefined): GameState => {
  if (!names?.length) return state;
  const counts = { ...state.counts };
  for (const name of names) counts[name] = (counts[name] ?? 0) + 1;
  return { ...state, counts };
};
/**
 * `# on_done: clear` and a choice's `# clear` (docs/17 stage 2b): the scene's city is cleared (a scene of the journey's scenario:
 * the city the party is in). A city cleared already stays as it is.
 */
const clearSceneCity = (state: GameState, sceneId: string): GameState => {
  const cityId = sceneById(sceneId)?.cityId ?? state.currentCityId;
  return state.completedCityIds.includes(cityId) ? state : { ...state, completedCityIds: [...state.completedCityIds, cityId] };
};

/**
 * A choice's own tags before its then: and its reaction profile: money, relationship, flags, clues, memories, the items
 * got, the item given or used. The choice's display reads the then: on this state too, so it shows as the choice decides it.
 */
function applyChoiceTags(state: GameState, option: SceneOption, sceneId = ""): GameState {
  let next = applyMoney(state, option.money);
  next = addRelationship(next, option.rel);
  next = addFlags(next, option.set);
  next = addClues(next, option.clues);
  // `# outfit:` (2026-11-26): the party's for the rest of the journey, as one bought at the shop; its 旅の図鑑 terms come with it.
  if (option.outfit) {
    const outfit = getOutfit(option.outfit);
    if (!outfit || (next.outfits ?? []).includes(outfit.id)) throw new Error("服の記録が一致しません。");
    next = meetTerms({ ...next, outfits: [...(next.outfits ?? []), outfit.id] }, outfit.termIds ?? []);
  }
  const memories = (option.memory ?? []).filter((id) => !next.memories.includes(id));
  if (memories.length) next = { ...next, memories: [...next.memories, ...memories] };
  // `# item:` (2026-11-27): as a scene's # on_done: item, an item recorded already (held, given, used, left behind) stays as it is.
  for (const item of option.items ?? []) if (!(item in next.inventory)) next = { ...next, inventory: { ...next.inventory, [item]: "held" } };
  for (const [item, status] of [[option.give?.item, "gifted"], [option.use, "used"]] as const) {
    if (!item) continue;
    if (next.inventory[item] !== "held") throw new Error("必要な品物を持っていません。");
    next = { ...next, inventory: { ...next.inventory, [item]: status }, itemUses: { ...next.itemUses, [item]: { sceneId: sceneId, optionId: option.id } } };
  }
  return option.clear ? clearSceneCity(next, sceneId) : next;
}

/**
 * The reaction tickets a scene draws as it starts (docs/17 stage 4a): one for each of its `# profile:` options, in the order the
 * scene table lists them (sceneTicketIndex). Saved with the running scene, so reading it again draws nothing anew.
 */
export function drawSceneTickets(scene: Pick<SceneEntry, "options">, nextRoll: () => number = secureRomanceRoll): RomanceRollTicket[] {
  return createRomanceRollPlan(scene.options.filter((option) => option.profile).length, nextRoll);
}
/** Which of a scene's tickets a `# profile:` option reads: its place among the scene's profile options. */
export const sceneTicketIndex = (scene: Pick<SceneEntry, "options">, optionId: string): number =>
  scene.options.filter((option) => option.profile).findIndex((option) => option.id === optionId);

/**
 * Apply a choice's tags, before the choice is passed to Ink: money, relationship, flags, clues,
 * memories, the item given or used (recorded in itemUses with the scene and option), and the
 * reaction profile, resolved by the ticket the scene drew as it started (decision 39; docs/17 stage 4a).
 */
export function applyChoiceEffects(state: GameState, sceneId: string, option: SceneOption,
  ticket?: RomanceRollTicket): { state: GameState; profile?: ProfileResult } {
  let next = applyChoiceTags(state, option, sceneId);
  // A # then: is decided (its move paid) with the choice; it runs when the scene ends (stage 3b, 4.1), after an inserted
  // scene's # on_done: is paid (unless 「また今度」).
  if (option.then) next = decideThen(next, option.then, sceneId, option.later ? undefined : insertedDoneReserve(sceneId));
  if (!option.profile) return { state: next };
  const found = responseProfiles.find((profile) => profile.id === option.profile);
  if (!found) throw new Error("交流のリアクション設定が見つかりません。");
  if (!ticket) throw new Error("恋愛リアクションの乱数が見つかりません。");
  const resolution = resolveRomanceChoice(responseProfileSchema.parse(found), next, ticket);
  next = addRelationship(next, resolution.deltas);
  return { state: next, profile: { profileId: found.id, result: resolution.result, chance: resolution.chance } };
}

/**
 * Apply what a scene does when it is done (`# on_done:`): the items it gives (an item already
 * recorded is left as it is: a repeated scene gives it once), the items it uses (when held;
 * recorded with the scene and no option), flags, clues, relationship and money.
 */
export function applyDoneEffects(state: GameState, sceneId: string, done: SceneDone): GameState {
  let next = state;
  for (const item of done.items ?? []) if (!(item in next.inventory)) next = { ...next, inventory: { ...next.inventory, [item]: "held" } };
  for (const item of done.use ?? []) if (next.inventory[item] === "held")
    next = { ...next, inventory: { ...next.inventory, [item]: "used" }, itemUses: { ...next.itemUses, [item]: { sceneId: sceneId } } };
  next = addFlags(next, done.set);
  next = addClues(next, done.clues);
  next = addRelationship(next, done.rel);
  next = addCounts(next, done.counts);
  if (done.clear) next = clearSceneCity(next, sceneId);
  return applyMoney(next, done.money);
}

/**
 * Whether a scene's done effects change the relationship or the number of dates (`# on_done: count dates`; docs/17 stage 4a): the
 * romance progress is evaluated again then.
 */
export const changesRelationship = (done: SceneDone, options: readonly SceneOption[] = []) =>
  !!done.rel || !!done.counts?.includes("dates") || options.some((option) => option.rel || option.profile);
