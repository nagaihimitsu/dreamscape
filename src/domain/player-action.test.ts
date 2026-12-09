// The action list the exploration tests walk (listPlayerActions) and the screen rules it is built
// from: the list is built from the same rule functions the screens call, and each offered action
// changes the game.
import { describe, expect, it } from "vitest";
import { landmarks, scenes } from "../content";
import { defaultJourneyId, journeys } from "../content/journeys";
import {
  cityFinaleResult, cityStart, clearCity, departFromClearedCity, landmarkOfMapScene, landmarkSceneId, newJourney, openEpilogueScene, openLandmarkScene,
  readEpilogue, wrongAnswer, type AnswerPicker,
} from "../dev/scenario-builders";
import { isJourneyComplete } from "./city-travel";
import { openOccasion } from "./occasion";
import { activeSceneEntry } from "./scene";
import { isRoundTripDestination } from "./round-trip";
import { createGame, type GameState } from "./game";
import { applyPlayerAction, listPlayerActions, playerActionChange, type PlayerAction } from "./player-action";
import { getTravelWaitOptions } from "./travel-destinations";
import { installTourTestCity, testTour } from "../dev/test-tours";
import { DAY_END, NIGHT_START } from "./travel";

const roll = () => 0;
const kinds = (actions: PlayerAction[]) => actions.map((action) => action.kind);
const apply = (state: GameState, action: PlayerAction) => applyPlayerAction(state, playerActionChange(action, roll));
/**
 * Play the open scene on (next, the right answer, the observation's 「進む」 and the scenes met there, or the first choice: a
 * landmark's scene reads its guide and opens its observation before its quiz, docs/17 stage 3b) until `done` holds.
 */
function until(initial: GameState, done: (state: GameState) => boolean): GameState {
  let state = initial;
  for (let step = 0; !done(state); step++) {
    expect(step, "the scene did not get there").toBeLessThan(200);
    const active = state.activeScene!;
    const right = active.call === "question" ? activeSceneEntry(active).quiz![active.answers?.length ?? 0].correctOptionId : null;
    const offered = listPlayerActions(state);
    const action = offered.find((item) => item.kind === "scene_next" || item.kind === "scene_finish" || item.kind === "observation_next" ||
      (item.kind === "scene_answer" && item.optionId === right)) ??
      offered.find((item) => item.kind === "scene_choose");
    expect(action, `nothing moves the scene ${active.sceneId} on`).toBeDefined();
    state = apply(state, action!);
  }
  return state;
}
const playable = journeys.filter((journey) => journey.status === "available");
const startCity = (journeyId: string) => playable.find((journey) => journey.id === journeyId)!.cities[0].id;

describe("the actions a player can take now", () => {
  /** A new journey as the title opens it: the first city's arrival moment. */
  const opened = (journeyId: string) => {
    const created = createGame("ユウ", "ミオ", { journeyId });
    return openOccasion(created, { kind: "arrive" }, created.revision, () => 0);
  };
  const withLogo = playable.find((journey) => !!opened(journey.id).occasion?.logo);
  it.runIf(withLogo)("a new journey that opens on its arrival's conversation offers only its logo first, then the lines", () => {
    const arrival = opened(withLogo!.id);
    expect(listPlayerActions(arrival)).toEqual([{ kind: "arrival_logo" }]);
    expect(listPlayerActions(apply(arrival, { kind: "arrival_logo" }))).toEqual([{ kind: "scene_next" }]);
  });

  it("free time offers the map's destinations by their available modes and waiting, and each offered action changes the game", () => {
    const state = newJourney(defaultJourneyId);
    const actions = listPlayerActions(state);
    expect(kinds(actions)).toContain("travel");
    expect(kinds(actions)).toContain("wait");
    for (const action of actions) expect(apply(state, action), JSON.stringify(action)).not.toBe(state);
  });

  it("a landmark's quiz scene offers its question's three answers", () => {
    const cityId = startCity(defaultJourneyId);
    const landmark = landmarks.find((item) => item.cityId === cityId && landmarkSceneId(item.id))!;
    const question = until(openLandmarkScene(newJourney(defaultJourneyId), landmarkSceneId(landmark.id)!), (state) => state.activeScene?.call === "question");
    expect(listPlayerActions(question)).toEqual([
      { kind: "scene_answer", optionId: "A" }, { kind: "scene_answer", optionId: "B" }, { kind: "scene_answer", optionId: "C" },
    ]);
  });

  /** The default journey's first city's special of a reasoning kind (a landmark's quiz scene with a reasoning quiz). */
  const special = (kind: "contradiction" | "connection") => scenes.find((scene) => scene.reasoning?.kind === kind &&
    landmarkOfMapScene(scene.id)?.cityId === startCity(defaultJourneyId));
  it.each(["contradiction", "connection"] as const)("special (%s): the clue book offers the clues the screen lets the player choose, and the evidence once enough are chosen", (kind) => {
    const scene = special(kind);
    expect(scene, `the default journey's first city has a ${kind} special`).toBeDefined();
    const rule = scene!.reasoning!;
    let state = until(openLandmarkScene(newJourney(defaultJourneyId), scene!.id), (current) => current.activeScene?.call === "reasoning");
    const toggles = (current: GameState) => listPlayerActions(current).flatMap((action) => action.kind === "scene_evidence_toggle" ? [action.clueId] : []);
    expect(toggles(state)).toEqual(rule.caseClueIds);
    expect(kinds(listPlayerActions(state))).not.toContain("scene_evidence_submit");
    expect(kinds(listPlayerActions(state)).includes("scene_press")).toBe(kind === "contradiction");
    for (const clueId of rule.correctClueIds) state = apply(state, { kind: "scene_evidence_toggle", clueId });
    // B replaces its one clue (every clue stays choosable); C takes no third clue, only puts one back.
    expect(toggles(state)).toEqual(kind === "contradiction" ? rule.caseClueIds : rule.correctClueIds.filter((id) => rule.caseClueIds.includes(id)).sort((a, b) => rule.caseClueIds.indexOf(a) - rule.caseClueIds.indexOf(b)));
    expect(kinds(listPlayerActions(state))).toContain("scene_evidence_submit");
  });

  /** Every city of the journey cleared in turn (its finale's answers by `answer`; its epilogue read): the last city's state. */
  function clearEveryCity(journeyId: string, answer: AnswerPicker): GameState {
    const cities = playable.find((journey) => journey.id === journeyId)!.cities;
    let state = cityStart(cities[0].id);
    for (const [index, city] of cities.entries()) {
      // A round trip's city (行き来できる都市) is cleared on the way through its hub (エジプト編's Luxor, in Cairo's clear).
      if (state.completedCityIds.includes(city.id)) continue;
      expect(state.currentCityId).toBe(city.id);
      const cleared = clearCity(state, { answer });
      const next = cities[index + 1];
      state = next && !cleared.completedCityIds.includes(next.id) ? departFromClearedCity(cleared) : cleared;
    }
    return state;
  }
  const transitions = playable.map((journey) => [journey.id, journey.cityTransition ?? "manual"]);

  // docs/04: 「失敗しても各対決の完了は記録され、旅を続けられる」 — a lost finale (a scene now: it has no result screen) clears its city too.
  it.each(transitions)("%s: a finale with every answer wrong still clears its city (%s), so the journey goes on", (journeyId) => {
    const state = clearEveryCity(journeyId, wrongAnswer);
    for (const city of playable.find((journey) => journey.id === journeyId)!.cities) expect(state.completedCityIds).toContain(city.id);
  });

  it.each(playable.map((journey) => journey.id))("%s: the journey ends once its last city is cleared and that city's epilogue is read", (journeyId) => {
    // The city the journey ends in: its last but a round trip's other city (the party comes back from it: エジプト編's Cairo).
    const last = playable.find((journey) => journey.id === journeyId)!.cities.filter((city) => !isRoundTripDestination(city.id)).at(-1)!.id;
    // The finale played, its epilogue not yet read: the city is cleared at the epilogue's end.
    const finaleDone = cityFinaleResult(last);
    expect(isJourneyComplete(finaleDone)).toBe(false);
    expect(isJourneyComplete(readEpilogue(openEpilogueScene(finaleDone)))).toBe(true);
  });

  it("free time offers each available tour offer and, once booked, its cancel instead; neither during a scene (tour stage 2a)", () => {
    const cleanup = installTourTestCity();
    try {
      const state = newJourney(testTour.journeyId);
      const bookings = listPlayerActions(state).filter((action) => action.kind === "book_tour");
      expect(bookings).toEqual([{ kind: "book_tour", tourId: testTour.tourId, offerId: "hotel_desk" }, { kind: "book_tour", tourId: testTour.tourId, offerId: "web" }]);
      for (const action of bookings) expect(apply(state, action)).not.toBe(state);
      const booked = apply(state, bookings[0]);
      expect(kinds(listPlayerActions(booked)).filter((kind) => kind === "book_tour" || kind === "cancel_tour")).toEqual(["cancel_tour"]);
      expect(kinds(listPlayerActions(openLandmarkScene(booked, "smp_mihon_special_b_market")))).not.toContain("cancel_tour");
      // Tight on money: the offers it does not cover are not listed.
      expect(listPlayerActions({ ...state, travelBudget: 11 }).filter((action) => action.kind === "book_tour")).toEqual([bookings[0]]);
    } finally { cleanup(); }
  });

  it("waiting offers 30 minutes and the night's start, each only while it still ends before the day does", () => {
    const morning = newJourney(defaultJourneyId);
    expect(getTravelWaitOptions(morning)).toEqual([
      { minutes: 30, until: null, available: true },
      { minutes: NIGHT_START - morning.travel.minute, until: NIGHT_START, available: true },
    ]);
    // At the hotel after 20:30, 「30分待つ」 is the wait to 21:00 (away from it such a wait is refused: day-end.test.ts).
    const late = { ...morning, travel: { ...morning.travel, minute: DAY_END - 20 } };
    expect(late.travel.currentPlaceId).toBe(late.travel.hotelPlaceId);
    expect(getTravelWaitOptions(late)).toEqual([{ minutes: 20, until: DAY_END, available: true }]);
    expect(getTravelWaitOptions({ ...late, travel: { ...late.travel, minute: DAY_END } })[0]).toEqual({ minutes: 30, until: null, available: false });
  });
});
