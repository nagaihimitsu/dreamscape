// The sample journey (authoring/templates/sample_trip, development and tests
// only) played from the title to the city epilogue with the game's real Ink
// and domain functions, the way the map screen starts each scene: the landmark's
// scene (its guide, observation and quiz; docs/17 stage 3b) → date → (optional) encounters and the special quiz scenes
// B/C → city finale → the epilogue's moment (its reasoning quiz placed there, 2026-11-18) → epilogue (a scene that clears the city). Every step is restored from JSON and checked
// with validateGameState; the landmark's quiz scene is played again from a reload.
import { beforeAll, describe, expect, it } from "vitest";
import { getJourney } from "../../src/content/journeys";
import { loadGame, saveGame, type StorageLike } from "../../src/persistence";
import { journeyStorage } from "../../src/persistence/journey-storage";
import {
  activeSceneEntry, advanceScene, chooseScene, continueAfterScene, sceneCanFinish, finishScene, proceedFromObservation,
} from "../../src/domain/scene";
import { answerSceneQuiz, pressSceneClaim, selectSceneClue, submitSceneEvidence } from "../../src/domain/scene-quiz";
import { frameCall } from "../../src/story/runtime";
import { createGame, validateGameState, type GameState } from "../../src/domain/game";
import { discoverClue } from "../../src/domain/tourism";
import { beginTravelEvent, finishTravelEventIfComplete, getTravelEventAvailability } from "../../src/domain/travel-game";

const JOURNEY = "sample_trip";
const CITY = "mihon";
const EPISODE = "smp_mihon_main_clock_tower_battle";
const QUIZ = "smp_mihon_main_clock_tower_battle";
const DATE = "smp_mihon_date_tower_square";
const FINALE = "smp_mihon_finale_battle";

class MemoryStorage implements StorageLike {
  private readonly values = new Map<string, string>();
  getItem(key: string) { return this.values.get(key) ?? null; }
  setItem(key: string, value: string) { this.values.set(key, value); }
  removeItem(key: string) { this.values.delete(key); }
}

const restore = (state: GameState) => validateGameState(JSON.parse(JSON.stringify(state)));
/** The state with the open scene's Ink random seed left out (inkjs seeds each new story from the clock). */
function withoutInkSeed(state: GameState): GameState {
  if (!state.activeScene) return state;
  const { storySeed: _seed, ...ink } = JSON.parse(state.activeScene.storyState) as Record<string, unknown>;
  return { ...state, activeScene: { ...state.activeScene, storyState: JSON.stringify(ink) } };
}

/** Apply one player action like GameApp: settle the map event, then save and restore. */
function act(state: GameState, next: (current: GameState) => GameState): GameState {
  const result = finishTravelEventIfComplete(state, next(state));
  expect(result, "the action changed nothing").not.toBe(state);
  return restore(result);
}

/** Read the landmark's scene up to its observation (its guide lines), find `clueId` there and go on (the scenes at observe first). */
function sightsee(state: GameState, clueId?: string): GameState {
  let s = state;
  for (let step = 0; s.activeScene && s.activeScene.call !== "observe"; step++) {
    expect(step, "guide stuck").toBeLessThan(60);
    // A guide may have Japanese choices (stage 3a): the first one. The observation's call (`-> observe ->`) is read on like a line.
    const choice = frameCall(s.activeScene.frame) ? undefined : s.activeScene.frame.choices[0];
    s = act(s, (current) => choice ? chooseScene(current, choice.index, current.revision) : advanceScene(current, current.revision));
  }
  expect(s.activeScene?.call).toBe("observe");
  if (clueId) s = act(s, (current) => discoverClue(current, clueId, current.revision));
  return act(s, (current) => proceedFromObservation(current, current.revision));
}

/** Play the active encounter and the ones that follow in the same moment, choosing `optionIds` in turn. */
const playScene = (state: GameState, ...optionIds: string[]): GameState => playSceneUntil(state, undefined, ...optionIds);
/** The same, stopping when the scene `stopAt` is on screen (at its first line). */
function playSceneUntil(state: GameState, stopAt: string | undefined, ...optionIds: string[]): GameState {
  let s = state;
  const choices = [...optionIds];
  for (let step = 0; s.activeScene && s.activeScene.sceneId !== stopAt; step++) {
    expect(step, "encounter stuck").toBeLessThan(60);
    const active = s.activeScene;
    // A scene's quiz and reasoning quiz (docs/17 stage 2): the right answers; the claim pressed once (B), then the right evidence.
    if (active.call === "question") {
      const question = activeSceneEntry(active).quiz![active.answers?.length ?? 0];
      s = act(s, (current) => answerSceneQuiz(current, question.correctOptionId, current.revision));
      continue;
    }
    if (active.call === "reasoning") {
      const rule = activeSceneEntry(active).reasoning!;
      if (rule.kind === "contradiction" && !active.reasoning!.pressed) {
        s = act(s, (current) => pressSceneClaim(current, current.revision));
        continue;
      }
      for (const id of rule.correctClueIds)
        if (!s.activeScene!.reasoning!.selectedClueIds.includes(id)) s = act(s, (current) => selectSceneClue(current, id, current.revision));
      s = act(s, (current) => submitSceneEvidence(current, current.revision));
      continue;
    }
    // A scene's observation (`-> observe ->`; docs/17 stage 3a): 「進む」.
    if (active.call === "observe") {
      s = act(s, (current) => proceedFromObservation(current, current.revision));
      continue;
    }
    if (active.call === "feedback" || frameCall(active.frame)) {
      s = act(s, (current) => advanceScene(current, current.revision));
      continue;
    }
    const frame = s.activeScene.frame;
    if (frame.choices.length) {
      const optionId = choices.shift();
      const choice = frame.choices.find((item) => item.optionId === optionId);
      expect(choice, `option ${optionId}`).toBeDefined();
      s = act(s, (current) => chooseScene(current, choice!.index, current.revision));
    } else
      // Like GameApp: when an encounter ends, its moment goes on in the same action (the next encounter, or on a trip the visit's main part).
      s = act(s, (current) => continueAfterScene(current, sceneCanFinish(current)
        ? finishScene(current, current.revision) : advanceScene(current, current.revision), () => 0));
  }
  return s;
}

/** Play the date scene (a map scene; docs/17 stage 4b), always taking the first choice, until it ends. */
function playDate(state: GameState): GameState {
  let s = state;
  for (let step = 0; s.activeScene?.sceneId === DATE; step++) {
    expect(step, "date stuck").toBeLessThan(60);
    const choice = s.activeScene.frame.choices[0];
    s = act(s, (current) => choice ? chooseScene(current, choice.index, current.revision)
      : continueAfterScene(current, sceneCanFinish(current) ? finishScene(current, current.revision) : advanceScene(current, current.revision), () => 0));
  }
  return s;
}

const begin = (state: GameState, eventId: string) => act(state, (current) => beginTravelEvent(current, eventId, "walk", current.revision, () => 0));

beforeAll(() => {
  // The game reads the generated content; the unit tests build it with the sample journey.
  if (!getJourney(JOURNEY))
    throw new Error("見本の旅（sample_trip）が生成物にありません。npm run content:build -- --with-sample を実行してから、もう一度テストしてください。");
});

describe("sample journey route", () => {
  it("plays from the title to the city epilogue with every scene saved and restored", () => {
    let s = restore(createGame("ユウ", "ミオ", { journeyId: JOURNEY }));
    expect(s).toMatchObject({ currentCityId: CITY, travelBudget: 100 });
    expect(s.travel.currentPlaceId).toBe("mihon_hotel");

    // Before the first sightseeing stop the date is locked, and trying it spends nothing.
    expect(getTravelEventAvailability(s, DATE, "walk").available).toBe(false);
    expect(beginTravelEvent(s, DATE, "walk", s.revision, () => 0)).toBe(s);

    // 1. Clock tower. (Optional part) Departing from the map, the stall comes first (its head tags: priority -1,
    // before the visit's main part) on the trip, whose fare and time the departure settled: receive the bookmark.
    s = begin(s, EPISODE);
    expect(s.activeScene).toMatchObject({ sceneId: "smp_mihon_bookmark_stall" });
    expect(s.travel.activeEvent?.eventId).toBe(EPISODE);
    s = playSceneUntil(s, QUIZ, "ask");
    expect(s.inventory.smp_mihon_three_bookmark).toBe("held");
    // Then the main part: the landmark's scene (its guide, observation and quiz; stage 3b); the reserved time still runs.
    expect(s.activeScene).toMatchObject({ sceneId: QUIZ });
    expect(s.travel.activeEvent?.eventId).toBe(EPISODE);
    s = sightsee(s, "smp_obs_mihon_clock_tower_hands");
    expect(s.discoveredClueIds).toContain("smp_obs_mihon_clock_tower_hands");
    // Going on from the observation, the talk at observe runs (# at: observe, a place file's knot; docs/17 stage 3a), back to the
    // observation.
    expect(s.activeScene).toMatchObject({ sceneId: "smp_mihon_clock_gears" });
    s = playSceneUntil(s, QUIZ);
    expect(s.activeScene?.call).toBe("observe");
    s = act(s, (current) => proceedFromObservation(current, current.revision));
    // Then no encounter waits there now: the scene goes on to its quiz.
    expect(s.activeScene?.sceneId).toBe(QUIZ);
    expect(s.activeScene?.call).toBeUndefined();
    const quizStart = s;
    // Its questions, then in the same moment the gift encounter (priority +1, after the main part; its when: the bookmark is held).
    const meeting = playSceneUntil(s, "smp_mihon_bookmark_gift");
    expect(meeting.doneSceneIds).toContain(QUIZ);
    // What a reload can repeat changes nothing twice: played again from the restored start of the quiz scene. (The gift's
    // conversation begins again there: inkjs seeds a new story from the clock, a seed the game never reads.)
    expect(withoutInkSeed(playSceneUntil(restore(quizStart), "smp_mihon_bookmark_gift"))).toEqual(withoutInkSeed(meeting));
    expect(meeting.activeScene).toMatchObject({ sceneId: "smp_mihon_bookmark_gift" });
    // The time window settles when the visit's occasion closes, after its +N scenes (stage 3b).
    expect(meeting.travel.activeEvent?.eventId).toBe(EPISODE);
    // The gift, then the bell (looking up from below needs nothing).
    const left = playScene(meeting, "give", "stay_below");
    expect(left.inventory.smp_mihon_three_bookmark).toBe("gifted");
    const all = ["smp_mihon_bookmark_stall", "smp_mihon_clock_gears", QUIZ, "smp_mihon_bookmark_gift", "smp_mihon_clock_bell"];
    expect(left.doneSceneIds).toEqual(all);
    expect(left.seenSceneIds).toEqual(all);
    expect(left.itemUses).toEqual({ smp_mihon_three_bookmark: { sceneId: "smp_mihon_bookmark_gift", optionId: "give" } });
    expect(left).toMatchObject({ activeScene: null, observingScene: null });
    s = left;

    // 2. Date at the tower square.
    expect(getTravelEventAvailability(s, DATE, "walk").available).toBe(true);
    // By day, the bench painter comes before the date (stage 4: the date's moment). Helping him earns a little money;
    // then the date starts.
    s = begin(s, DATE);
    expect(s.activeScene?.sceneId).toBe("smp_mihon_date_bench_painter");
    const budget = s.travelBudget;
    s = playSceneUntil(s, DATE, "help");
    expect(s.travelBudget).toBe(budget + 20);
    expect(s.activeScene?.sceneId).toBe(DATE);
    s = playDate(s);
    // Its # on_done: count dates; the occasion and the trip's window close with it.
    expect(s.doneSceneIds).toContain(DATE);
    expect(s.counts?.dates).toBe(1);
    expect(s).toMatchObject({ activeScene: null, occasion: null });
    expect(s.travel.activeEvent).toBeNull();

    // (Optional part) The special quiz scenes B and C: each scene reads its place's guide and observation first, then its quiz.
    s = begin(s, "smp_mihon_special_b_market");
    s = sightsee(s);
    expect(s.activeScene?.sceneId).toBe("smp_mihon_special_b_market");
    s = playScene(s);
    s = begin(s, "smp_mihon_special_c_library");
    s = sightsee(s);
    expect(s.activeScene?.sceneId).toBe("smp_mihon_special_c_library");
    s = playSceneUntil(s, "smp_mihon_library_records");
    // (Optional part) After the library's quiz scene, another scene's quiz and reasoning quiz (docs/17 stage 2): two questions, the claim
    // pressed and the evidence shown between them; the scene ends with its last line (no result screen).
    expect(s.activeScene?.sceneId).toBe("smp_mihon_library_records");
    s = playScene(s);
    expect(s.doneSceneIds).toContain("smp_mihon_library_records");

    // 3. City finale. Before it, the sugar sweets (stage 4: the
    // finale's -1; its # on_done: money -20 is kept back while it runs and paid as it ends).
    const beforeFinale = s.travelBudget;
    s = begin(s, FINALE);
    expect(s.activeScene?.sceneId).toBe("smp_mihon_finale_sweets");
    // The sweets, the finale's own scene (its quiz and reasoning-free questions) and on to the square after it.
    s = playSceneUntil(s, "smp_mihon_after_finale");
    expect(s.travelBudget).toBe(beforeFinale - 20);
    expect(s.doneSceneIds).toContain("smp_mihon_finale_battle");
    // The square after the finale: the city is cleared only when its epilogue ends (its # on_done: clear).
    expect(s.completedCityIds).toEqual([]);
    expect(s.activeScene?.sceneId).toBe("smp_mihon_after_finale");

    // A normal save of the city after its finale resumes as it was (same save version).
    const storage = journeyStorage(new MemoryStorage(), JOURNEY);
    expect(saveGame(storage, s).ok).toBe(true);
    expect(loadGame(storage)).toEqual({ status: "loaded", state: s });

    // 4. Epilogue (3.4 I): 「今日は、ここまでにしよう」 starts it right after the scene; its moment's turns come first. The bell's
    // 「下から見上げておく」 recorded the coach stop's clue (# clue:), so the quiz scene placed at the moment runs (-3; its
    // # when: clue …; docs/17 stage 2c-1), then Lili's farewell (-1), then the epilogue.
    expect(s.discoveredClueIds).toContain("smp_obs_mihon_coach_bell");
    s = playSceneUntil(s, "smp_mihon_epilogue", "to_epilogue", "ask_which_three");
    expect(s.occasion).toMatchObject({ kind: "scene", started: ["smp_mihon_special_b_coach", "smp_mihon_lili_seeoff"], at: "main:scene" });
    expect(s.doneSceneIds).toEqual(expect.arrayContaining(["smp_mihon_special_b_coach", "smp_mihon_lili_seeoff"]));
    expect(s.activeScene?.sceneId).toBe("smp_mihon_epilogue");
    // The epilogue's choice (stage 3a): waving back is affection +1, applied once.
    const affection = s.affection;
    for (let step = 0; s.activeScene; step++) {
      expect(step, "epilogue stuck").toBeLessThan(60);
      const choice = s.activeScene.frame.choices[0];
      s = act(s, (current) => choice ? chooseScene(current, choice.index, current.revision)
        : continueAfterScene(current, sceneCanFinish(current) ? finishScene(current, current.revision) : advanceScene(current, current.revision), () => 0));
    }
    expect(s.affection).toBe(affection + 1);
    expect(s.completedCityIds).toEqual([CITY]);
    expect(s.currentCityId).toBe(CITY);
  });
});
