import { t } from "../i18n";
import { z } from "zod";
import { sceneConditionReader } from "./scene-conditions";
import { episodes, getCityStoryBackground, scenes } from "../content";
import {
  beginStory,
  continueStory,
  selectStoryChoice,
  storyFingerprint,
  storyFrameSchema,
  validateStorySnapshot,
  type StoryStep,
} from "../story/runtime";
import type { GameState } from "./game";
import { applyChoiceEffects, applyDoneEffects, choiceDisplay, sceneOption, type ChoiceDisplay } from "./scene-effects";
import { sceneOfAddress } from "./reservations";
import { evaluateProgression, getPlayerAddress } from "./date-rules";
import { advanceRunningOccasion } from "./occasion-hooks";
import { leftCityIds } from "./round-trip";

export const activeEpilogueSchema = z
  .object({
    /** The city finale's episode (its epilogue). */
    episodeId: z.string().min(1),
    contentHash: z.string().min(1),
    storyState: z.string().min(1),
    frame: storyFrameSchema,
    /** The Japanese choices made so far (Ink's turn; stage 3a, decision 36). */
    chosenCount: z.number().int().positive().optional(),
  })
  .strict();

export function activeEpilogueStoryId(active: z.infer<typeof activeEpilogueSchema>): string | null {
  const episode = episodes.find((episode) => episode.id === active.episodeId);
  const current = episode?.epilogueStoryId;
  try { if (current && storyFingerprint(current) === active.contentHash) return current; }
  catch { /* Missing or changed content must not be resumed. */ }
  return null;
}
function variables(state: GameState) {
  return {
    player_address: getPlayerAddress(state),
    romance_stage: state.romanceStage,
    ending_reached: state.endingReached,
  };
}
/** Epilogues may have Japanese choices with tags (stage 3a, decision 36), never Ink's # effect:; any speaker may talk. */
function checkedStep(step: StoryStep) {
  if (step.effects.length)
    throw new Error("都市エピローグに恋愛効果は含められません。");
  return { storyState: step.storyState, frame: step.frame };
}

/** The scene of the open epilogue (its file's choices and head # on_done:), when it has tags. */
export function epilogueScene(active: z.infer<typeof activeEpilogueSchema>) {
  const finale = episodes.find((episode) => episode.id === active.episodeId);
  return finale && sceneOfAddress(finale.epilogueStoryId);
}

/** How a choice of the open epilogue shows (decision 43). */
export function epilogueChoiceDisplay(state: GameState, index: number): ChoiceDisplay {
  const active = state.activeEpilogue;
  const choice = active?.frame.choices.find((item) => item.index === index);
  if (!active || !choice) return { show: "grey", reason: t("この選択肢は使えません。") };
  const scene = epilogueScene(active);
  const option = sceneOption(scene, choice.optionId);
  if (scene && choice.optionId !== undefined && !option) return { show: "hidden" };
  return choiceDisplay(state, option);
}

/** Choose in the epilogue (read once): the choice's tags apply first, then Ink goes on. */
export function chooseCityEpilogue(state: GameState, index: number, expectedRevision: number, nextRoll?: () => number): GameState {
  const active = state.activeEpilogue;
  if (state.revision !== expectedRevision || !active || epilogueChoiceDisplay(state, index).show !== "open") return state;
  const storyId = activeEpilogueStoryId(active);
  if (!storyId) return state;
  const scene = epilogueScene(active);
  const choice = active.frame.choices.find((item) => item.index === index)!;
  const option = sceneOption(scene, choice.optionId);
  const revision = state.revision + 1;
  const applied = option && scene ? applyChoiceEffects(state, scene.id, option, nextRoll) : { state };
  // The romance progress is read again before Ink goes on: the lines after the choice (and the saved conversation, which
  // keeps the stage and the address it was given) read the new stage, as a reload checks them.
  const next = option?.rel || option?.profile ? evaluateProgression(applied.state) : applied.state;
  const result: Record<string, string | number | boolean> = { ...variables(next), ...("profile" in applied && applied.profile ? { romance_result: applied.profile.result } : {}) };
  const step = selectStoryChoice(storyId, active.storyState, active.frame, index, next.memories, {}, result, next.inventory, sceneConditionReader(next));
  return { ...next, revision, activeEpilogue: { ...active, chosenCount: (active.chosenCount ?? 0) + 1, ...checkedStep(step) } };
}

/**
 * A city whose epilogue its author starts (`# then: epilogue` in any of its scenes; 3.9 (d)): the game
 * never starts it by itself and shows no 「エピローグへ」; the then: may start it before the city is cleared.
 */
export function isAuthoredEpilogueCity(cityId: string): boolean {
  return scenes.some((scene) => scene.cityId === cityId && ((scene.then && "epilogue" in scene.then) ||
    scene.options.some((option) => option.then && "epilogue" in option.then)));
}

/** A cleared city whose epilogue has not been read yet offers it (free time, the finale's result); an authored city never does. */
export function canReadCityEpilogue(state: GameState, cityId = state.currentCityId): boolean {
  return !isAuthoredEpilogueCity(cityId) && state.completedCityIds.includes(cityId) && !state.viewedEpilogueCityIds.includes(cityId);
}

/** Whether a `# then: epilogue` would open the city's epilogue now (an authored city, unread; cleared or not). */
export function canStartAuthoredEpilogue(state: GameState, cityId = state.currentCityId): boolean {
  return cityId === state.currentCityId && isAuthoredEpilogueCity(cityId) && !state.viewedEpilogueCityIds.includes(cityId) &&
    !!episodes.find((episode) => episode.kind === "city_finale" && episode.cityId === cityId)?.epilogueStoryId;
}

/**
 * The state the city's epilogue can open from (null: it cannot): the finale result's 「エピローグへ」 leaves the result
 * and closes its occasion first (its trip's window settles). `authored`: started by a `# then: epilogue` (its occasion
 * has closed), an authored city's epilogue, cleared or not.
 */
export function epilogueOpening(input: GameState, cityId: string, authored = false): GameState | null {
  let state = input;
  if (state.activeBattle?.phase === "result" && state.occasion && !state.occasion.then && !authored) {
    const trip = state.travel.activeEvent;
    state = { ...state, occasion: null, travel: trip ? { ...state.travel, minute: trip.endMinute, activeEvent: null } : state.travel };
  }
  const finale = episodes.find((episode) => episode.kind === "city_finale" && episode.cityId === cityId);
  if (cityId !== state.currentCityId || state.activeDate || state.activeTourism || state.activeEpilogue || state.activeScene ||
      (state.activeBattle && state.activeBattle.phase !== "result") || !finale?.epilogueStoryId || state.occasion ||
      (authored ? !canStartAuthoredEpilogue(state, cityId) : !state.completedCityIds.includes(cityId) || isAuthoredEpilogueCity(cityId)))
    return null;
  return { ...state, activeBattle: null };
}

export function startCityEpilogue(
  input: GameState,
  cityId: string,
  expectedRevision: number,
  /** Started by a `# then: epilogue` (its occasion has closed): an authored city's epilogue, cleared or not. */
  authored = false,
): GameState {
  const opening = input.revision === expectedRevision ? epilogueOpening(input, cityId, authored) : null;
  return opening ? beginCityEpilogue(opening, cityId) : input;
}

/** Begin the city's epilogue conversation (the caller checked it may open: epilogueOpening). */
export function beginCityEpilogue(state: GameState, cityId: string): GameState {
  const finale = episodes.find((episode) => episode.kind === "city_finale" && episode.cityId === cityId);
  if (!finale?.epilogueStoryId || state.activeEpilogue) return state;
  const storyId = finale.epilogueStoryId;
  return {
    ...state,
    revision: state.revision + 1,
    activeBattle: null,
    activeEpilogue: {
      episodeId: finale.id,
      contentHash: storyFingerprint(storyId),
      ...checkedStep(
        beginStory(
          storyId,
          state,
          variables(state),
          [], {}, getCityStoryBackground(state.currentCityId, state.travel.currentPlaceId), sceneConditionReader(state),
        ),
      ),
    },
  };
}
export function advanceCityEpilogue(
  state: GameState,
  expectedRevision: number,
): GameState {
  const active = state.activeEpilogue;
  if (state.revision !== expectedRevision || !active) return state;
  const finale = episodes.find((episode) => episode.id === active.episodeId)!;
  if (active.frame.choices.length) return state;
  if (active.frame.ended) {
    const first = !state.viewedEpilogueCityIds.includes(finale.cityId);
    const closed: GameState = {
      ...state,
      revision: state.revision + 1,
      activeEpilogue: null,
      viewedEpilogueCityIds: first ? [...state.viewedEpilogueCityIds, finale.cityId] : state.viewedEpilogueCityIds,
    };
    // Its knot's head # on_done: (the first time it is read).
    const scene = first ? epilogueScene(active) : undefined;
    // Its moment (stage 4) goes on: the scenes after it, a then: of it.
    if (!scene) return advanceRunningOccasion(closed);
    const paid = applyDoneEffects(closed, scene.id, scene.done);
    return advanceRunningOccasion(scene.done.rel ? evaluateProgression(paid) : paid);
  }
  return {
    ...state,
    revision: state.revision + 1,
    activeEpilogue: {
      ...active,
      ...checkedStep(
        continueStory(activeEpilogueStoryId(active)!, active.storyState, active.frame, state.memories, {}, state.inventory, sceneConditionReader(state)),
      ),
    },
  };
}
export function validateEpilogueState(state: GameState): void {
  // A city whose epilogue its author starts may read it before it is cleared (4.5): the current city or one a round trip has left.
  if (
    state.viewedEpilogueCityIds.some(
      (id) => !state.completedCityIds.includes(id) && !(isAuthoredEpilogueCity(id) && (id === state.currentCityId || leftCityIds(state).includes(id))),
    )
  )
    throw new Error("都市エピローグの記録が一致しません。");
  const active = state.activeEpilogue;
  if (!active) return;
  const finale = episodes.find(
    (episode) =>
      episode.id === active.episodeId && episode.kind === "city_finale",
  );
  const storyId = activeEpilogueStoryId(active);
  if (
    !finale || !finale.epilogueStoryId ||
    finale.cityId !== state.currentCityId ||
    (!state.completedCityIds.includes(finale.cityId) && !isAuthoredEpilogueCity(finale.cityId)) ||
    state.activeDate ||
    state.activeTourism ||
    state.activeBattle ||
    !storyId
  )
    throw new Error(
      "都市エピローグの途中データを確認できません。元のデータは保管されています。",
    );
  validateStorySnapshot(
    storyId!,
    active.storyState,
    active.frame,
    {
      playerName: state.playerName,
      heroineName: state.heroineName,
      choiceCount: active.chosenCount ?? 0,
      variables: variables(state),
    },
  );
}
