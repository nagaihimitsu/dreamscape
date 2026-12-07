import { describe, expect, it } from "vitest";
import { getJourneyForCity } from "../../../src/content/journeys";
import { leaveBattleToFreeTime } from "../../../src/domain/encounter";
import { validateGameState, type GameState } from "../../../src/domain/game";
import { openOccasion } from "../../../src/domain/occasion";
import { applyPlayerAction, listPlayerActions, playerActionChange } from "../../../src/domain/player-action";
import { resultExitLabel, screenFor } from "../../../src/domain/screen";
import { cityStart, playBattleToResult } from "../../../src/dev/scenario-builders";
import { loadGame, saveGame, type StorageLike } from "../../../src/persistence";
import { journeyStorage } from "../../../src/persistence/journey-storage";

// エジプト編's moment quiz 「駅を見捨てた王」 (eg_cairo_depart.ink, 2026-11-30): a reasoning quiz at Cairo's departure, which a round
// trip (行き来できる都市) reaches before Cairo's finale (the finale waits for Luxor's clear). On the first departure south it runs
// after the hotel's ticket scene and the letter's first reading at the station (when the player leaves before resting: the
// remake's step 1, 2026-12-07), and before the night on the train; it saves and resumes at every step, its result's 「先へ進む」
// goes on to the night, its ticket is given once, and later departures pass it.

const QUIZ = "eg_cairo_special_b_ramses_station";
const TICKET = "eg_cairo_ticket_stub";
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

/** Take the first action each screen offers (never the map's; `prefer`'s choices where offered; a battle to its result and out), until `done`. */
function playUntil(initial: GameState, done: (state: GameState) => boolean, prefer: readonly string[] = []): GameState {
  let state = initial;
  for (let step = 0; !done(state); step++) {
    expect(step, `stuck on ${screenFor(state)}`).toBeLessThan(600);
    if (state.activeBattle && state.activeBattle.phase !== "result") { state = restore(playBattleToResult(state)); continue; }
    if (state.activeBattle) { state = restore(leaveBattleToFreeTime(state, state.revision, () => 0)); continue; }
    const actions = listPlayerActions(state).filter((action) => !MAP.includes(action.kind));
    const choices = state.activeEncounter?.frame?.choices ?? [];
    const action = actions.find((item) => item.kind === "encounter_choose" &&
      prefer.includes(choices.find((choice) => choice.index === item.index)?.optionId ?? "")) ?? actions[0];
    if (!action) throw new Error(`no action on the screen ${screenFor(state)}`);
    state = restore(applyPlayerAction(state, playerActionChange(action, () => 0), () => 0));
  }
  return state;
}
const depart = (state: GameState) => restore(openOccasion(state, { kind: "depart" }, state.revision, () => 0));
/** In the city's free time: its arrival and moments over. */
const settledIn = (cityId: string) => (state: GameState) =>
  state.currentCityId === cityId && !state.occasion && !state.activeEncounter && !state.activeEpilogue && !state.activeBattle;
const attempts = (state: GameState) => state.battleRecords.find((record) => record.battleId === QUIZ)?.attempts ?? 0;

describe("エジプト編 the moment quiz at Cairo's first departure south (before Cairo's finale)", () => {
  it("runs after the ticket scene, resumes from saves, gives its ticket once, and goes on to the night on the train", () => {
    const cairo = cityStart("cairo");
    expect(cairo.completedCityIds).not.toContain("cairo");
    const departing = depart(cairo);
    const budget = departing.travelBudget;
    // The hotel's ticket scene (-4) first: the night seats; the letter's first reading at the station (-3); then the quiz (-2).
    const platform = playUntil(departing, (state) => !!state.activeBattle, ["night_seat"]);
    expect(platform.travelBudget).toBe(budget - 8080);
    expect(platform.currentCityId).toBe("cairo");
    expect(platform.occasion).toMatchObject({ kind: "depart", cityId: "cairo", at: QUIZ, started: ["eg_cairo_depart_first_hotel", "eg_cairo_depart_first_night", QUIZ] });
    expect(platform.inventory[TICKET]).toBeUndefined();
    const result = playBattleToResult(reload(platform), { after: (next) => reload(next) });
    expect(result.inventory[TICKET]).toBe("held");
    expect(result.travelBudget).toBe(budget - 8080);
    expect(resultExitLabel(result)).toBe("先へ進む");
    // 「先へ進む」 from the reloaded result goes on to the night on the train (-1); a second tap changes nothing.
    const night = restore(leaveBattleToFreeTime(reload(result), result.revision, () => 0));
    expect(leaveBattleToFreeTime(night, result.revision, () => 0)).toBe(night);
    expect(night.activeEncounter?.encounterId).toBe("eg_cairo_depart_first");
    expect(night.occasion).toMatchObject({ kind: "depart", at: "eg_cairo_depart_first" });
    expect(attempts(night)).toBe(1);
    // On to Luxor, the ticket kept (carried through the journey) and the quiz played once.
    const luxor = playUntil(reload(night), settledIn("luxor"));
    expect(luxor.inventory[TICKET]).toBe("held");
    expect(attempts(luxor)).toBe(1);
    expect(luxor.travelBudget).toBe(budget - 8080);

    // Back in Cairo, the next departure south passes the quiz and the first departure's scenes: the second one's scene runs.
    const back = playUntil(depart(luxor), settledIn("cairo"), ["night_seat"]);
    const again = playUntil(depart(back), (state) => !!state.activeEncounter, ["night_seat"]);
    expect(again.activeEncounter?.encounterId).toBe("eg_cairo_depart_again");
    const south = playUntil(again, settledIn("luxor"), ["night_seat"]);
    expect(attempts(south)).toBe(1);
    expect(south.battleRecords.some((record) => record.battleId === QUIZ && record.attempts === 1)).toBe(true);
  });

  it("is played on the way when a Luxor start is built (cityStart: the round trip from Cairo's start)", () => {
    const luxor = cityStart("luxor");
    expect(luxor.currentCityId).toBe("luxor");
    expect(attempts(luxor)).toBe(1);
    expect(luxor.inventory[TICKET]).toBe("held");
  });
});
