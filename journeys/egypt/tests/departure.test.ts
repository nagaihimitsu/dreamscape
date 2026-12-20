import { describe, expect, it } from "vitest";
import { getJourneyForCity } from "../../../src/content/journeys";
import { validateGameState, type GameState } from "../../../src/domain/game";
import { openOccasion } from "../../../src/domain/occasion";
import { applyPlayerAction, listPlayerActions, playerActionChange } from "../../../src/domain/player-action";
import { screenFor } from "../../../src/domain/screen";
import { cityStart, sceneCallStep } from "../../../src/dev/scenario-builders";
import { loadGame, saveGame, type StorageLike } from "../../../src/persistence";
import { journeyStorage } from "../../../src/persistence/journey-storage";

// エジプト編's first departure south from Cairo (eg_cairo_depart.ink; the 2026-12-20 rewrite took the station's reasoning quiz
// away): when the player leaves before resting, the letter's first reading runs at the departure (-6), then the hotel's ticket
// scene (-4) and the night on the train (-1), which gives the letter. It saves and resumes at every step, and later departures
// run the short scene.

const LETTER = "eg_cairo_letter";
/** The night seats for two, one way (the cheapest fare of both departures). */
const NIGHT_SEATS = 8080;
const MAP = ["travel", "wait", "rest", "rent", "depart", "read_epilogue", "book_tour", "cancel_tour", "buy_outfit", "enter_shop", "wear_outfit"];
const restore = (state: GameState) => validateGameState(JSON.parse(JSON.stringify(state)));

class MemoryStorage implements StorageLike {
  private readonly values = new Map<string, string>();
  getItem(key: string) { return this.values.get(key) ?? null; }
  setItem(key: string, value: string) { this.values.set(key, value); }
  removeItem(key: string) { this.values.delete(key); }
}
/** Save the state as the game does and load it back: the same state comes back. */
function reload(state: GameState): GameState {
  const storage = journeyStorage(new MemoryStorage(), getJourneyForCity(state.currentCityId)!.id);
  expect(saveGame(storage, state).ok).toBe(true);
  const loaded = loadGame(storage);
  expect(loaded).toEqual({ status: "loaded", state });
  return (loaded as { state: GameState }).state;
}

/**
 * Take the first action each screen offers (never the map's; `prefer`'s choices where offered; a scene's quiz answered right and its
 * reasoning with the right evidence, as the scenario builders play them), until `done`. Each step through `save`.
 */
function playUntil(initial: GameState, done: (state: GameState) => boolean, prefer: readonly string[] = [],
  save: (state: GameState) => GameState = restore): GameState {
  let state = initial;
  for (let step = 0; !done(state); step++) {
    expect(step, `stuck on ${screenFor(state)}`).toBeLessThan(600);
    const called = sceneCallStep(state);
    if (called) { state = save(called); continue; }
    const actions = listPlayerActions(state).filter((action) => !MAP.includes(action.kind));
    const choices = state.activeScene?.frame?.choices ?? [];
    const action = actions.find((item) => item.kind === "scene_choose" &&
      prefer.includes(choices.find((choice) => choice.index === item.index)?.optionId ?? "")) ?? actions[0];
    if (!action) throw new Error(`no action on the screen ${screenFor(state)}`);
    state = save(applyPlayerAction(state, playerActionChange(action, () => 0), () => 0));
  }
  return state;
}
const depart = (state: GameState) => restore(openOccasion(state, { kind: "depart" }, state.revision, () => 0));
/** In the city's free time: its arrival and moments over. */
const settledIn = (cityId: string) => (state: GameState) =>
  state.currentCityId === cityId && !state.occasion && !state.activeScene;

describe("エジプト編 the first departure south from Cairo", () => {
  it("reads the letter, buys the night seats, rides the train with the letter, and later departures run the short scene", () => {
    const cairo = cityStart("cairo");
    expect(cairo.completedCityIds).not.toContain("cairo");
    const departing = depart(cairo);
    const budget = departing.travelBudget;
    const train = playUntil(departing, (state) => state.activeScene?.sceneId === "eg_cairo_depart_first", ["night_seat"], reload);
    expect(train.travelBudget).toBe(budget - NIGHT_SEATS);
    expect(train.currentCityId).toBe("cairo");
    expect(train.occasion).toMatchObject({ kind: "depart", cityId: "cairo", at: "eg_cairo_depart_first",
      started: ["eg_cairo_hotel_first_night", "eg_cairo_depart_first_hotel", "eg_cairo_depart_first"] });
    expect(train.inventory[LETTER]).toBeUndefined();
    // On to Luxor through saves, the letter given once (carried through the journey).
    const luxor = playUntil(reload(train), settledIn("luxor"), [], reload);
    expect(luxor.inventory[LETTER]).toBe("held");
    expect(luxor.travelBudget).toBe(budget - NIGHT_SEATS);

    // Back in Cairo, the next departure south passes the first departure's scenes: the second one's scene runs.
    const back = playUntil(depart(luxor), settledIn("cairo"), ["seat"]);
    expect(back.travelBudget).toBe(budget - 2 * NIGHT_SEATS);
    const again = playUntil(depart(back), (state) => !!state.activeScene, ["night_seat"]);
    expect(again.activeScene?.sceneId).toBe("eg_cairo_depart_again");
    const south = playUntil(again, settledIn("luxor"), ["night_seat"]);
    expect(south.occasion).toBeNull();
    expect(south.inventory[LETTER]).toBe("held");
  });

  it("is ridden on the way when a Luxor start is built (cityStart: the round trip from Cairo's start)", () => {
    const luxor = cityStart("luxor");
    expect(luxor.currentCityId).toBe("luxor");
    expect(luxor.inventory[LETTER]).toBe("held");
  });
});
