/**
 * Tests only: a date as the game plays it since docs/17 stage 4b, a scene the map starts (an Ink knot with `# scene` and no
 * `# at:`, whose map event of category "date" has the scene's ID), and a date made repeatable for the checks of the repeat
 * mechanism (a confession played again after a deferral or a rejection: the journeys' confessions are played once each,
 * 2026-11-13).
 */
import { getCityContent, scenes } from "../../src/content";
import type { Condition } from "../../src/content/condition-schemas";
import type { SceneEntry } from "../../src/content/scene-schemas";
import { atPlace, playMomentUntil, sceneCallStep } from "../../src/dev/scenario-builders";
import type { GameState } from "../../src/domain/game";
import { isSceneOpen } from "../../src/domain/game-state-schema";
import { openEventOccasion } from "../../src/domain/occasion";
import { advanceScene, chooseScene, continueAfterScene, finishScene, momentSceneAvailability, sceneCanFinish } from "../../src/domain/scene";
import { isTravelEventVisible } from "../../src/domain/travel-game";

const mapEvent = (state: GameState, id: string) => getCityContent(state.currentCityId).travel.events.find((event) => event.id === id);

/**
 * Whether the map offers the date now, the way there apart (no route, opening hours or fare): its map event shown (its `# when:`
 * and `# until:`, not done unless it repeats) and its scene can start (no other scene or trip running, its payments).
 */
export function dateOffered(state: GameState, id: string): boolean {
  const event = mapEvent(state, id);
  return !!event && !state.travel.activeEvent && isTravelEventVisible(state, event) && momentSceneAvailability(state, id).available;
}

/**
 * Start a date the map offers (dateOffered) as its map event opens it (Debug's openMapEventScene): the party at its place, its map
 * event's occasion with no fare and no time, its reaction tickets drawn from `nextRoll` as it starts. A scene that runs before the
 * date (`# at: scene <date>` with a negative priority) is on screen first. The state is returned unchanged when it is not offered.
 */
export function startDate(state: GameState, id: string, nextRoll: () => number = () => 0): GameState {
  if (!dateOffered(state, id) || isSceneOpen(state)) return state;
  const event = mapEvent(state, id)!;
  const placed = atPlace(state, event.placeId);
  const reserved: GameState = { ...placed, travel: { ...placed.travel, activeEvent: { eventId: id, placeId: event.placeId, endMinute: placed.travel.minute } } };
  const opened = openEventOccasion(reserved, id, nextRoll);
  return opened === reserved ? state : opened;
}

export interface DatePlay {
  /** The reaction tickets' numbers (scene.ts drawSceneTickets): 0 favours a positive reaction, 9999 a negative one. */
  nextRoll?: () => number;
  /** Called on the state after every action of the date (a reload, say); its result goes on. */
  each?: (state: GameState) => GameState;
  /** Collects the text of every line the date shows. */
  transcript?: string[];
}

/**
 * Play a date the map offers through, as a player does: started (startDate; or gone on with, when it is on screen already), at its
 * n-th choice (from here) the choice at `choices[n]` of the choices shown (the first when not given), its last line finished; then
 * the scenes after it (its place's, the 「交際開始」 of an accepted confession) with their first choices, back to free time. Throws
 * when it does not start.
 */
export function playDate(initial: GameState, id: string, choices: readonly number[] = [], play: DatePlay = {}): GameState {
  const { nextRoll = () => 0, each = (state: GameState) => state, transcript } = play;
  let state = initial.activeScene?.sceneId === id ? initial : each(startDate(initial, id, nextRoll));
  const runId = state.activeScene?.sceneId === id ? state.activeScene.runId : undefined;
  if (runId === undefined) throw new Error(`The date ${id} did not start`);
  let chosen = 0;
  for (let step = 0; state.activeScene?.runId === runId; step++) {
    if (step > 300) throw new Error(`The date ${id} did not end`);
    const active = state.activeScene;
    transcript?.push(active.frame.text);
    const called = sceneCallStep(state);
    if (called) state = called;
    else if (active.frame.choices.length) {
      const choice = active.frame.choices[choices[chosen++] ?? 0];
      if (!choice) throw new Error(`The date ${id} has no choice ${choices[chosen - 1]}`);
      state = chooseScene(state, choice.index, state.revision);
      if (state.activeScene === active) throw new Error(`The date ${id} refused its choice ${choices[chosen - 1]}`);
    } else if (sceneCanFinish(state)) state = continueAfterScene(state, finishScene(state, state.revision), nextRoll);
    else state = advanceScene(state, state.revision);
    state = each(state);
  }
  return isSceneOpen(state) ? playMomentUntil(state, (current) => !isSceneOpen(current)) : state;
}

const WAIT: Condition = { dateSinceRejection: true };

/**
 * A date scene made repeatable (`# repeat: always`) in place of the content's own (same ID, story and conditions); the returned
 * function puts the content's own back. `waitsAfterRejection`: it also waits after a rejection for a new date counted
 * (`# when: date_since_rejection`, a top-level part of its `when`), as its writer would write it (2026-11-15: the game makes no
 * confession wait by itself).
 */
export function installRepeatableDate(sceneId: string, { waitsAfterRejection = false } = {}): () => void {
  const list = scenes as SceneEntry[];
  const index = list.findIndex((scene) => scene.id === sceneId);
  if (index < 0) throw new Error(`No date scene ${sceneId} to make repeatable`);
  const original = list[index];
  const when = !waitsAfterRejection ? original.when : !original.when ? WAIT
    : "all" in original.when ? { all: [...original.when.all, WAIT] } : { all: [original.when, WAIT] };
  list[index] = { ...original, repeat: "always", ...(when ? { when } : {}) };
  return () => { list[index] = original; };
}
