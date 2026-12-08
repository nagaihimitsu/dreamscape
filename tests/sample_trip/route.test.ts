// The sample journey (authoring/templates/sample_trip, development and tests
// only) played from the title to the city epilogue with the game's real Ink
// and domain functions, the way the map screen starts each scene: tourism
// guide → normal battle → date → (optional) encounters and special battles
// B/C → city finale → the epilogue's moment (its reasoning quiz placed there, 2026-11-18) → epilogue. Every step is restored from JSON and checked
// with validateGameState; the normal battle is repeated the ways a reload or a re-clear repeats it.
import { chooseTourismGuide } from "../../src/domain/tourism";
import { chooseCityEpilogue } from "../../src/domain/epilogue";
import { beforeAll, describe, expect, it } from "vitest";
import { getJourney } from "../../src/content/journeys";
import { loadGame, saveGame, type StorageLike } from "../../src/persistence";
import { journeyStorage } from "../../src/persistence/journey-storage";
import { advanceBattle, answerBattle, battleDialogueStop, chooseBattle, getActiveBattleContent, leaveBattle, selectReasoningClue, startBattle, submitBattleEvidence } from "../../src/domain/battle";
import {
  activeSceneEntry, advanceScene, chooseScene, continueAfterScene, sceneCanFinish, finishScene, leaveBattleToFreeTime, proceedFromTourism,
} from "../../src/domain/scene";
import { answerSceneQuiz, pressSceneClaim, selectSceneClue, submitSceneEvidence } from "../../src/domain/scene-quiz";
import { frameCall } from "../../src/story/runtime";
import { advanceCityEpilogue } from "../../src/domain/epilogue";
import { advanceDate, chooseDate, createGame, finishDate, validateGameState, type GameState } from "../../src/domain/game";
import { advanceTourismGuide, discoverClue } from "../../src/domain/tourism";
import { beginTravelEvent, finishTravelEventIfComplete, getTravelEventAvailability } from "../../src/domain/travel-game";
import { getBattleResultExits } from "../../src/domain/chapter";
import { resultExitLabel } from "../../src/domain/screen";

const JOURNEY = "sample_trip";
const CITY = "mihon";
const TOWER = "mihon_clock_tower";
const EPISODE = "smp_mihon_main_clock_tower";
const BATTLE = "smp_mihon_main_clock_tower_battle";
const DATE = "smp_mihon_date_tower_square";
const FINALE = "smp_mihon_finale";

class MemoryStorage implements StorageLike {
  private readonly values = new Map<string, string>();
  getItem(key: string) { return this.values.get(key) ?? null; }
  setItem(key: string, value: string) { this.values.set(key, value); }
  removeItem(key: string) { this.values.delete(key); }
}

const restore = (state: GameState) => validateGameState(JSON.parse(JSON.stringify(state)));

/** Apply one player action like GameApp: settle the map event, then save and restore. */
function act(state: GameState, next: (current: GameState) => GameState): GameState {
  const result = finishTravelEventIfComplete(state, next(state));
  expect(result, "the action changed nothing").not.toBe(state);
  return restore(result);
}

/** Read the guide and open the observation point; then go on (the place's encounters first, then the battle). */
function sightsee(state: GameState, clueId?: string): GameState {
  let s = state;
  for (let step = 0; s.activeTourism?.phase === "guide"; step++) {
    expect(step, "guide stuck").toBeLessThan(60);
    // A guide may have Japanese choices (stage 3a): the first one.
    const choice = s.activeTourism.frame?.choices[0];
    s = act(s, (current) => choice ? chooseTourismGuide(current, choice.index, current.revision) : advanceTourismGuide(current, current.revision));
  }
  expect(s.activeTourism?.phase).toBe("exploring");
  if (clueId) s = act(s, (current) => discoverClue(current, clueId, current.revision));
  return act(s, (current) => proceedFromTourism(current, current.revision, () => 0));
}

/** One player step of the active battle: the correct answer or evidence, the first choice of its conversation, else go on. */
function battleStep(state: GameState): GameState {
  const active = state.activeBattle!;
  const { battle, quiz } = getActiveBattleContent(active);
  if (active.phase === "dialogue" && battleDialogueStop(active) === "choices")
    return act(state, (current) => chooseBattle(current, active.frame!.choices[0].index, current.revision));
  if (active.phase === "reasoning") {
    let s = state;
    for (const id of battle.reasoning!.correctClueIds)
      if (!s.activeBattle!.reasoning!.selectedClueIds.includes(id)) s = act(s, (current) => selectReasoningClue(current, id, current.revision));
    return act(s, (current) => submitBattleEvidence(current, current.revision));
  }
  if (active.phase === "question")
    return act(state, (current) => answerBattle(current, quiz.questions[active.roundIndex].correctOptionId, current.revision));
  return act(state, (current) => advanceBattle(current, current.revision));
}

/** Play the active battle to its result, or with `untilLastSave` to the last saved state before the result. */
function playBattle(state: GameState, untilLastSave = false): GameState {
  let s = state;
  for (let step = 0; s.activeBattle?.phase !== "result"; step++) {
    expect(step, "battle stuck").toBeLessThan(200);
    const next = battleStep(s);
    if (untilLastSave && next.activeBattle?.phase === "result") return s;
    s = next;
  }
  return s;
}

/** Play the active encounter and the ones that follow in the same moment, choosing `optionIds` in turn. */
function playScene(state: GameState, ...optionIds: string[]): GameState {
  let s = state;
  const choices = [...optionIds];
  for (let step = 0; s.activeScene; step++) {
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

/** Play the active date, always taking the first choice. */
function playDate(state: GameState): GameState {
  let s = state;
  for (let step = 0; s.activeDate; step++) {
    expect(step, "date stuck").toBeLessThan(60);
    const frame = s.activeDate.frame;
    if (frame.choices.length) s = act(s, (current) => chooseDate(current, frame.choices[0].index, current.revision));
    else if (frame.ended) s = act(s, (current) => finishDate(current, current.revision));
    else s = act(s, (current) => advanceDate(current, current.revision));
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
    expect(s.activeTourism).toBeNull();
    s = playScene(s, "ask");
    expect(s.inventory.smp_mihon_three_bookmark).toBe("held");
    // Then the main part as before: guide and observation; the reserved time still runs.
    expect(s.activeTourism?.landmarkId).toBe(TOWER);
    expect(s.travel.activeEvent?.eventId).toBe(EPISODE);
    s = sightsee(s, "smp_obs_mihon_clock_tower_hands");
    expect(s.discoveredClueIds).toContain("smp_obs_mihon_clock_tower_hands");
    // Going on from the observation, the talk placed after observe runs (a place file's knot, stage 3a), back to the
    // observation.
    expect(s.activeScene).toMatchObject({ sceneId: "smp_mihon_clock_gears" });
    s = playScene(s);
    expect(s.activeTourism?.phase).toBe("exploring");
    s = act(s, (current) => proceedFromTourism(current, current.revision, () => 0));
    // Then no encounter waits there now: the battle.
    expect(s.activeScene).toBeNull();
    expect(s.activeBattle?.battleId).toBe(BATTLE);
    const lastSave = playBattle(s, true);
    s = playBattle(lastSave);
    expect(s.completedEpisodeIds).toEqual([EPISODE]);
    // What a reload can repeat changes nothing twice: the final answer again from the save made before the result ...
    expect(playBattle(restore(lastSave))).toEqual(s);
    // ... leaving the restored result, also with a second (stale) tap: 「街歩きへ」 meets the gift encounter
    // (priority +1, after the main part; its when: the bookmark is held), the time settled at the result ...
    const meeting = act(restore(s), (current) => leaveBattleToFreeTime(current, current.revision, () => 0));
    expect(leaveBattleToFreeTime(meeting, s.revision, () => 0)).toBe(meeting);
    expect(meeting.activeScene).toMatchObject({ sceneId: "smp_mihon_bookmark_gift" });
    // The time window settles when the visit's occasion closes, after its +N scenes (stage 3b).
    expect(meeting.travel.activeEvent?.eventId).toBe(EPISODE);
    // The gift, then the bell (looking up from below needs nothing).
    const left = playScene(meeting, "give", "stay_below");
    expect(left.inventory.smp_mihon_three_bookmark).toBe("gifted");
    const all = ["smp_mihon_bookmark_stall", "smp_mihon_clock_gears", "smp_mihon_bookmark_gift", "smp_mihon_clock_bell"];
    expect(left.doneSceneIds).toEqual(all);
    expect(left.seenSceneIds).toEqual(all);
    expect(left.itemUses).toEqual({ smp_mihon_three_bookmark: { sceneId: "smp_mihon_bookmark_gift", optionId: "give" } });
    expect(left).toMatchObject({ activeScene: null, activeBattle: null, activeTourism: null });
    // ... and clearing the battle again from the map (re-clear), whose result meets no encounter now.
    const again = playBattle(act(left, (current) => startBattle(current, BATTLE)));
    const replayed = act(again, (current) => leaveBattleToFreeTime(current, current.revision, () => 0));
    expect(replayed.activeScene).toBeNull();
    expect(replayed.battleRecords.find((record) => record.battleId === BATTLE)?.attempts).toBe(2);
    s = left;

    // 2. Date at the tower square.
    expect(getTravelEventAvailability(s, DATE, "walk").available).toBe(true);
    // By day, the bench painter comes before the date (stage 4: the date's moment). Helping him earns a little money;
    // then the date starts.
    s = begin(s, DATE);
    expect(s.activeScene?.sceneId).toBe("smp_mihon_date_bench_painter");
    const budget = s.travelBudget;
    s = playScene(s, "help");
    expect(s.travelBudget).toBe(budget + 20);
    expect(s.activeDate?.dateId).toBe(DATE);
    s = playDate(s);
    expect(s.playedDateIds).toEqual([DATE]);

    // (Optional part) Special battles B and C: first visit opens the place's guide, then the battle.
    s = begin(s, "smp_mihon_special_b_market");
    s = sightsee(s);
    expect(s.activeBattle?.battleId).toBe("smp_mihon_special_b_market");
    s = playBattle(s);
    s = act(s, (current) => leaveBattle(current, current.revision));
    s = begin(s, "smp_mihon_special_c_library");
    s = sightsee(s);
    expect(s.activeBattle?.battleId).toBe("smp_mihon_special_c_library");
    s = playBattle(s);
    s = act(s, (current) => leaveBattle(current, current.revision));
    // (Optional part) After the library's battle, a scene's quiz and reasoning quiz (docs/17 stage 2): two questions, the claim
    // pressed and the evidence shown between them; the scene ends with its last line (no result screen).
    expect(s.activeScene?.sceneId).toBe("smp_mihon_library_records");
    s = playScene(s);
    expect(s.doneSceneIds).toContain("smp_mihon_library_records");

    // 3. City finale. Before it, the sugar sweets (stage 4: the
    // finale's -1; its # on_done: money -20 is kept back while it runs and paid as it ends).
    const beforeFinale = s.travelBudget;
    s = begin(s, FINALE);
    expect(s.activeScene?.sceneId).toBe("smp_mihon_finale_sweets");
    s = playScene(s);
    expect(s.travelBudget).toBe(beforeFinale - 20);
    expect(s.activeBattle?.battleId).toBe("smp_mihon_finale_battle");
    s = playBattle(s);
    // The city writes then: epilogue (3.9 (d)): the result offers no 「エピローグへ」; leaving it, the square after the finale.
    s = act(s, (current) => leaveBattleToFreeTime(current, current.revision, () => 0));
    expect(s.completedCityIds).toEqual([CITY]);
    expect(s.activeScene?.sceneId).toBe("smp_mihon_after_finale");

    // A normal save of the cleared city resumes as it was (same save version).
    const storage = journeyStorage(new MemoryStorage(), JOURNEY);
    expect(saveGame(storage, s).ok).toBe(true);
    expect(loadGame(storage)).toEqual({ status: "loaded", state: s });

    // 4. Epilogue (3.4 I): 「今日は、ここまでにしよう」 starts it right after the scene; its moment's turns come first. The bell's
    // 「下から見上げておく」 recorded the coach stop's clue (# clue:), so the reasoning quiz placed at the moment starts (-3, a
    // moment quiz; its # when: clue …) ...
    expect(s.discoveredClueIds).toContain("smp_obs_mihon_coach_bell");
    s = playScene(s, "to_epilogue");
    expect(s.occasion).toMatchObject({ kind: "epilogue", started: ["smp_mihon_special_b_coach"], at: "smp_mihon_special_b_coach" });
    expect(s.activeBattle?.battleId).toBe("smp_mihon_special_b_coach");
    s = playBattle(s);
    // ... its result's exit says 「先へ進む」 (no free time inside the moment) and goes on with it: Lili's farewell (-1), the epilogue.
    expect(getBattleResultExits(s)).toEqual({ epilogue: false, leave: true });
    expect(resultExitLabel(s)).toBe("先へ進む");
    s = act(s, (current) => leaveBattleToFreeTime(current, current.revision, () => 0));
    expect(s.activeScene?.sceneId).toBe("smp_mihon_lili_seeoff");
    s = playScene(s);
    expect(s.occasion).toMatchObject({ kind: "epilogue", started: ["smp_mihon_special_b_coach", "smp_mihon_lili_seeoff"], at: "main:epilogue" });
    expect(s.doneSceneIds).toContain("smp_mihon_lili_seeoff");
    expect(s.activeEpilogue).not.toBeNull();
    // The epilogue's choice (stage 3a): waving back is affection +1, applied once.
    const affection = s.affection;
    for (let step = 0; s.activeEpilogue; step++) {
      expect(step, "epilogue stuck").toBeLessThan(60);
      const choice = s.activeEpilogue.frame.choices[0];
      s = act(s, (current) => choice ? chooseCityEpilogue(current, choice.index, current.revision) : advanceCityEpilogue(current, current.revision));
    }
    expect(s.affection).toBe(affection + 1);
    expect(s.viewedEpilogueCityIds).toEqual([CITY]);
    expect(s.currentCityId).toBe(CITY);
  });
});
