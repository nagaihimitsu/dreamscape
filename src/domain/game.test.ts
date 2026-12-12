import { seedCurrentFreeTime } from "../../tests/fixtures/current-game";
import { describe, expect, it } from "vitest";
import { dateOffered, startDate } from "../../tests/fixtures/date-scene";
import { cityDateSceneIds, landmarkSceneId, playLandmarkScene } from "../dev/scenario-builders";
import { zodIssues } from "../../tests/fixtures/zod-issues";
import { balance, getCityContent } from "../content";
import { defaultJourneyId } from "../content/journeys";
import { beginStory} from "../story/runtime";
import {
  completedDateCount,
  createGame,
  setNames,
  validateGameState,
  type GameState,
} from "./game";
import { isSceneOpen } from "./game-state-schema";
import { advanceScene, chooseScene, continueAfterScene, finishScene } from "./scene";
import { isTravelEventVisible } from "./travel-game";

// The first date of the reference journey (Milan): the first date event of its map (a scene the map starts; docs/17 stage 4b).
const dateEvent = getCityContent("milano").travel.events.find((event) => cityDateSceneIds("milano").includes(event.id))!;
const dateId = dateEvent.id;
function freshDate() {
  return startDate(seedCurrentFreeTime(createGame()), dateId, stableRolls());
}
function untilChoice(state: GameState): GameState {
  let steps = 0;
  while (
    state.activeScene &&
    !state.activeScene.frame.ended &&
    state.activeScene.frame.choices.length === 0
  ) {
    if (++steps > 100) throw new Error("Story did not reach a choice");
    state = advanceScene(state, state.revision);
  }
  return state;
}
/** The date's last line finished: the scene closes and its occasion goes on (here, back to free time). */
const finish = (state: GameState): GameState => continueAfterScene(state, finishScene(state, state.revision), () => 0);
function play(state: GameState, selections = [0, 0]): GameState {
  for (const index of selections) {
    state = untilChoice(state);
    expect(state.activeScene?.frame.choices).toHaveLength(3);
    state = chooseScene(state, state.activeScene!.frame.choices[index].index, state.revision);
  }
  state = untilChoice(state);
  expect(state.activeScene?.frame.ended).toBe(true);
  return finish(state);
}

describe("date rules", () => {
  it("creates configured defaults, trims names and rejects blank/long names", () => {
    expect(createGame()).toMatchObject({
      playerName: balance.defaultPlayerName,
      heroineName: balance.defaultHeroineName,
    });
    expect(createGame("  旅人  ", "しずく")).toMatchObject({
      playerName: "旅人",
      heroineName: "しずく",
    });
    expect(() => createGame(" ", "名前")).toThrow(zodIssues({ code: "too_small", path: [], minimum: 1 }));
    expect(() => createGame("あ".repeat(balance.maxNameLength + 1))).toThrow(zodIssues({ code: "too_big", path: [], maximum: balance.maxNameLength }));
    const state = createGame();
    expect(setNames(state, " ", "名前")).toBe(state);
    expect(setNames(state, "青", "花")).toMatchObject({
      playerName: "青",
      heroineName: "花",
    });
  });
  // The reading of the player's name (2026-11-17), captured as it was typed: kept in hiragana, left out when not known,
  // and only in kana (the Jaipur mehndi draws a kanji name in Latin letters from it).
  it("keeps the reading of the player's name in hiragana, leaves the field out without one and refuses other letters", () => {
    expect(createGame("太一", "あゆみ", { journeyId: defaultJourneyId, playerNameReading: "たいち" }).playerNameReading).toBe("たいち");
    expect(createGame("太一", "あゆみ", { journeyId: defaultJourneyId, playerNameReading: "タイチ" }).playerNameReading).toBe("たいち");
    expect(createGame("太一", "あゆみ", { journeyId: defaultJourneyId })).not.toHaveProperty("playerNameReading");
    expect(createGame()).not.toHaveProperty("playerNameReading");
    for (const reading of ["Taichi", "太一", "", " "])
      expect(() => createGame("太一", "あゆみ", { journeyId: defaultJourneyId, playerNameReading: reading })).toThrow("名前の読みは、かなだけで書きます。");
    expect(() => createGame("太一", "あゆみ", { journeyId: defaultJourneyId, playerNameReading: "た".repeat(balance.maxNameLength * 5 + 1) }))
      .toThrow(zodIssues({ code: "too_big", path: [], maximum: balance.maxNameLength * 5 }));
  });
  it("changes, removes and refuses the reading with the names, and leaves the game alone when nothing changes", () => {
    const state = createGame("太一", "あゆみ");
    const read = setNames(state, "太一", "あゆみ", "たいち");
    expect(read).toMatchObject({ playerNameReading: "たいち", revision: state.revision + 1 });
    // Only the reading changed: still a change (the names alone are the same).
    expect(setNames(read, "太一", "あゆみ", "ふとかず")).toMatchObject({ playerNameReading: "ふとかず", revision: read.revision + 1 });
    expect(setNames(read, "太一", "あゆみ", "たいち")).toBe(read);
    const cleared = setNames(read, "太一", "あゆみ");
    expect(cleared).not.toHaveProperty("playerNameReading");
    expect(cleared.revision).toBe(read.revision + 1);
    expect(setNames(state, "太一", "あゆみ")).toBe(state);
    // A reading not in kana changes nothing, not even the names given with it.
    expect(setNames(read, "大地", "あゆみ", "Daichi")).toBe(read);
    expect(validateGameState(JSON.parse(JSON.stringify(read)))).toEqual(read);
  });
  it("records a landmark's scene done once and never counts it again", () => {
    const state = seedCurrentFreeTime(createGame());
    const sceneId = landmarkSceneId("milano_duomo")!;
    expect(state.doneSceneIds).toContain(sceneId);
    expect(state.counts).toEqual({ milano_stories: 1 });
    // Loading changes nothing, and playing the landmark's scene again records nothing new.
    expect(validateGameState(JSON.parse(JSON.stringify(state)))).toEqual(state);
    const replay = playLandmarkScene(state, sceneId);
    expect(replay.doneSceneIds).toEqual(state.doneSceneIds);
    expect(replay.counts).toEqual(state.counts);
  });
  it("blocks locked, unknown and repeated starts without mutations", () => {
    const locked = createGame();
    expect(startDate(locked, dateId)).toBe(locked);
    expect(startDate(locked, "unknown")).toBe(locked);
    const started = freshDate();
    expect(startDate(started, dateId)).toBe(started);
    expect(started.affection).toBe(0);
    expect(setNames(started, "変更", "変更")).toBe(started);
  });
  it("uses revision tokens to ignore stale double next/choice/finish clicks", () => {
    const initial = freshDate();
    const next = advanceScene(initial, initial.revision);
    expect(advanceScene(next, initial.revision)).toBe(next);
    const choice = untilChoice(next);
    const first = choice.activeScene!.frame.choices[0].index;
    const selected = chooseScene(choice, first, choice.revision);
    expect(chooseScene(selected, first, choice.revision)).toBe(selected);
    expect(chooseScene(choice, 99, choice.revision)).toBe(choice);
    const finished = play(initial);
    expect(finishScene(finished, finished.revision)).toBe(finished);
  });
  it("hides and refuses a completed normal date", () => {
    const first = play(freshDate(), [0, 0]);
    expect(isSceneOpen(first)).toBe(false);
    expect(isTravelEventVisible(first, dateEvent)).toBe(false);
    expect(dateOffered(first, dateId)).toBe(false);
    expect(startDate(first, dateId)).toBe(first);
    const restored = validateGameState(JSON.parse(JSON.stringify(first)));
    expect(startDate(restored, dateId)).toBe(restored);
    expect(restored).toEqual(first);
  });
});

describe("Ink choices and reload boundaries", () => {
  // The cafe date's choices by their option IDs (its knot's # option:, with their # profile:).
  const firstOptions = ["first_playful", "first_attentive", "first_honest"];
  const secondOptions = ["second_honest", "second_attentive", "second_bold"];
  for (let first = 0; first < 3; first++) {
    for (let second = 0; second < 3; second++) {
      it(`plays route ${first + 1}/${second + 1}, round-tripping every line and choice`, () => {
        const seed = seedCurrentFreeTime(createGame("主人公試験", "ヒロイン試験"));
        let state = startDate(seed, dateId, stableRolls());
        expect(state.activeScene?.sceneId).toBe(dateId);
        const selected = [first, second];
        const transcript: string[] = [];
        const resolutions: { optionId: string; affection: number }[] = [];
        let steps = 0;
        while (state.activeScene) {
          if (++steps > 100) throw new Error("Story did not finish");
          const before = state;
          state = validateGameState(JSON.parse(JSON.stringify(state)));
          expect(state).toEqual(before);
          transcript.push(state.activeScene!.frame.text);
          const active = state.activeScene!;
          if (active.frame.ended) state = finish(state);
          else if (active.frame.choices.length) {
            expect(active.frame.choices).toHaveLength(3);
            const chosen = chooseScene(state, active.frame.choices[selected[active.chosen.length]].index, state.revision);
            resolutions.push({ optionId: chosen.activeScene!.chosen.at(-1)!.optionId, affection: chosen.affection - state.affection });
            state = chosen;
          } else state = advanceScene(state, state.revision);
        }
        expect(isSceneOpen(state)).toBe(false);
        expect(state.doneSceneIds.filter((id) => !seed.doneSceneIds.includes(id))).toEqual([dateId]);
        expect(completedDateCount(state)).toBe(1);
        expect(state.memories).toEqual(["mi_milano_memory_cafe_01"]);
        expect(resolutions.map((entry) => entry.optionId)).toEqual([
          firstOptions[first], secondOptions[second],
        ]);
        // The relationship changed only at the choices (finishing and reloading apply nothing again).
        expect(state.affection).toBe(
          resolutions.reduce((sum, resolution) => sum + resolution.affection, 0),
        );
        expect(transcript.join("\n")).not.toHaveLength(0);
      });
    }
  }
  it("keeps names as plain Ink text in the Duomo guide", () => {
    const storyId = "mi_milano_duomo_guide";
    expect(beginStory(storyId, { playerName: "旅人", heroineName: "{heroine_name}" }).frame.text).toContain("{heroine_name}");
    expect(beginStory(storyId, { playerName: "旅人", heroineName: "<img src=x>" }).frame.text).toContain("<img src=x>");
  });
  it("rejects mismatched Ink pointers, content versions and choices", () => {
    const state = untilChoice(freshDate());
    expect(() =>
      validateGameState({
        ...state,
        activeScene: { ...state.activeScene!, storyState: "{}" },
      }),
    ).toThrow("保存された会話の途中データを読み込めません。");
    expect(() =>
      validateGameState({
        ...state,
        activeScene: { ...state.activeScene!, storyHash: "old" },
      }),
    ).toThrow("場面の保存状態が一致しません。");
    expect(() =>
      validateGameState({
        ...state,
        activeScene: {
          ...state.activeScene!,
          frame: { ...state.activeScene!.frame, choices: [] },
        },
      }),
    ).toThrow("保存された選択肢が一致しません。");
    // v13's chapter record is not part of the format.
    expect(() =>
      validateGameState({ ...state, completedChapters: [state.currentCityId] }),
    ).toThrow(zodIssues({ code: "unrecognized_keys", path: [], keys: ["completedChapters"] }));
    // v41 (docs/17 stage 3c-1) has no episode records: a story is done as its scene is.
    expect(() =>
      validateGameState({ ...state, completedEpisodeIds: [] }),
    ).toThrow(zodIssues({ code: "unrecognized_keys", path: [], keys: ["completedEpisodeIds"] }));
    // v44 (docs/17 stage 4b-2) has no date records: a date is a scene.
    expect(() =>
      validateGameState({ ...state, activeDate: null, playedDateIds: [] }),
    ).toThrow(zodIssues({ code: "unrecognized_keys", path: [], keys: ["activeDate", "playedDateIds"] }));
    expect(() => validateGameState({ ...state, travelBudget: -1 })).toThrow(zodIssues({ code: "too_small", path: ["travelBudget"] }));
  });
});

/** Reproducible positive outcomes with varied delta tickets for these progression tests. */
function stableRolls() {
  let index = 0;
  const tickets = [0, 5000, 5000, 0];
  return () => tickets[index++ % tickets.length];
}
