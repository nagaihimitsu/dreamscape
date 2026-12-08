import { describe, expect, it, onTestFinished } from "vitest";
import { installRepeatableDate } from "../../tests/fixtures/repeatable-date";
import { meets } from "./conditions";
import { episodes,
} from "../content";
import { firstCorrect, playBattleToResult, readGuide as readWholeGuide, relationshipAt, withRelationship } from "../dev/scenario-builders";
import {
  advanceBattle,
  answerBattle,
  startBattle,
  createGame,
  startTourismBattle,
  validateGameState,
  startDate,
  advanceDate,
  chooseDate,
  finishDate,
  evaluateProgression,
  type GameState,
} from "./index";
import {
  canAccessFreeTime,
  enterFreeTime,
  getCurrentEpisode,
  getEpisodeAvailability,
  startEpisode,
} from "./chapter";
import { loadGame, SAVE_KEY, saveGame, type StorageLike } from "../persistence";

// The first episode of the reference journey (Milan; catalogs follow the title's order, which puts India first).
const episode = episodes.find((item) => item.cityId === "milano")!;
// Milan's finale battle (a landmark's quiz is its scene, docs/17 stage 2c-2; the finale keeps its battle until stage 2c-3).
const finaleBattleId = episodes.find((item) => item.cityId === "milano" && item.kind === "city_finale")!.battleId!;
function reload(state: GameState): GameState {
  const next = validateGameState(JSON.parse(JSON.stringify(state)));
  expect(next).toEqual(state);
  return next;
}
function readGuide(state: GameState): GameState {
  const read = readWholeGuide(reload(state), { after: (next) => reload(next) });
  expect(read.activeTourism?.phase).toBe("exploring");
  return reload(read);
}
/** The first `score` answers correct, saving and restoring every action. */
const finishBattle = (state: GameState, score: number): GameState =>
  reload(playBattleToResult(reload(state), { answer: firstCorrect(score), after: (next) => reload(next) }));
function playDate(
  initial: GameState,
  id: string,
  choices: number[],
  nextRoll: () => number = stableRolls(),
): GameState {
  let state = startDate(initial, id, nextRoll);
  expect(state.activeDate?.dateId).toBe(id);
  for (let count = 0; state.activeDate && count < 100; count++) {
    state = reload(state);
    const active = state.activeDate!;
    state = active.frame.ended
      ? finishDate(state, state.revision)
      : active.frame.choices.length
        ? chooseDate(state, choices[active.choiceCount], state.revision)
        : advanceDate(state, state.revision);
  }
  expect(state.activeDate).toBeNull();
  return reload(state);
}

describe("integrated tourism, battle, and free time", () => {
  it.each([0, 1, 2, 3])(
    "completes an actual episode with %i correct, without a mock chapter button",
    (score) => {
      let state = createGame("航", "澪");
      expect(getCurrentEpisode(state)).toEqual(episode);
      expect(canAccessFreeTime(state)).toBe(true);
      state = readGuide(startEpisode(state));
      expect(state.completedGuideIds).toEqual([episode.landmarkId]);
      expect(state.discoveredClueIds).toEqual([]);
      state = startTourismBattle(state, state.revision);
      const beforeAffection = state.affection;
      expect(meets(state, { episodesCompleted: { city: episode.cityId, atLeast: 1 } })).toBe(false);
      state = finishBattle(state, score);
      expect(state.affection).toBe(beforeAffection);
      expect(state.completedEpisodeIds).toEqual([episode.id]);
      expect(meets(state, { episodesCompleted: { city: episode.cityId, atLeast: 1 } })).toBe(true);
      expect(state.completedCityIds).toEqual([]);
      expect(canAccessFreeTime(state)).toBe(true);
      const result = state;
      expect(advanceBattle(state, state.revision)).toBe(state);
      state = enterFreeTime(state, state.revision);
      expect(state.activeBattle).toBeNull();
      expect(enterFreeTime(state, result.revision)).toBe(state);
      state = startDate(state, "milano_cafe_01");
      expect(state.activeDate?.dateId).toBe("milano_cafe_01");
      reload(state);
    },
  );

  it("records later replays of the episode's battle after a first zero score", () => {
    let state = startEpisode(createGame());
    state = finishBattle(startTourismBattle(state, state.revision), 0);
    expect(state.completedGuideIds).toEqual([]);
    state = finishBattle(startBattle(state, finaleBattleId), 2);
    state = finishBattle(startBattle(state, finaleBattleId), 3);
    expect(state.battleRecords[0]).toMatchObject({
      attempts: 3,
      firstScore: 0,
      bestScore: 3,
      lastScore: 3,
    });
  });

  it("continues a zero-score journey after rejection, deferral and eventual acceptance", () => {
    // The repeat mechanism, on Milan's confession made repeatable for the test with the wait after a rejection its writer
    // would write (# when: date_since_rejection; the journey's own is played once).
    onTestFinished(installRepeatableDate("milano_confession_01", { waitsAfterRejection: true }));
    let state = startEpisode(createGame(), "milano_last_supper_episode");
    state = finishBattle(startTourismBattle(state, state.revision), 0);
    state = enterFreeTime(state, state.revision);
    // One date opens the conversation, not a guaranteed success.
    // The values stand for each step's relationship (2026-11-29: they grow over more dates than these).
    state = playDate(state, "milano_cafe_01", [0, 2], lowAffectionRolls());
    state = evaluateProgression(withRelationship(state, relationshipAt.stage2));
    state = playDate(state, "milano_confession_01", [0]);
    expect(state.confessionStatus).toBe("rejected");
    expect(state.endingReached).toBe(false);
    expect(startDate(state, "milano_confession_01")).toBe(state);
    expect(canAccessFreeTime(state)).toBe(true);

    // Another independently chosen date permits a retry. A stronger bond can
    // still require more time: the second attempt is deferred, not accepted.
    state = playDate(state, "milano_brera_date_01", [0, 0], lowAffectionRolls());
    state = evaluateProgression(withRelationship(state, relationshipAt.deferred));
    state = playDate(state, "milano_confession_01", [0]);
    expect(state.confessionStatus).toBe("deferred");

    state = playDate(state, "milano_walk_01", [0, 0]);
    state = evaluateProgression(withRelationship(state, relationshipAt.accepted));
    state = playDate(state, "milano_confession_01", [0]);
    expect(state.confessionStatus).toBe("accepted");
    expect(state.endingReached).toBe(true);
    expect(state.completedCityIds).toEqual([]);
    expect(state.playedDateIds).not.toContain("milano_invitation_01");
    expect(state.playedDateIds).not.toContain("milano_night_01");
    const ended = state;
    state = finishBattle(startBattle(state, finaleBattleId), 2);
    expect(state.endingReached).toBe(true);
    expect(state.affection).toBe(ended.affection);
    expect(state.trust).toBe(ended.trust);
    expect(state.spark).toBe(ended.spark);
    expect(state.memories).toEqual(ended.memories);
  });
});

class MemoryStorage implements StorageLike {
  values = new Map<string, string>();
  fail = false;
  getItem(key: string) {
    return this.values.get(key) ?? null;
  }
  setItem(key: string, value: string) {
    if (this.fail) throw new Error("quota");
    this.values.set(key, value);
  }
}

it("retries a failed final save without dropping or duplicating the first record", () => {
  let state = startBattle(createGame(), finaleBattleId);
  for (let n = 0; n < 100; n++) {
    const active = state.activeBattle!;
    if (
      active.phase === "dialogue" &&
      active.answers.length === 3 &&
      active.frame?.ended
    )
      break;
    state =
      active.phase === "question"
        ? answerBattle(state, "A", state.revision)
        : advanceBattle(state, state.revision);
  }
  const storage = new MemoryStorage();
  expect(saveGame(storage, state).ok).toBe(true);
  const completed = advanceBattle(state, state.revision);
  storage.fail = true;
  expect(saveGame(storage, completed, state).ok).toBe(false);
  expect(loadGame(storage)).toEqual({ status: "loaded", state });
  storage.fail = false;
  const retry = advanceBattle(state, state.revision);
  expect(retry).toEqual(completed);
  expect(saveGame(storage, retry, state).ok).toBe(true);
  expect(saveGame(storage, retry).ok).toBe(true);
  expect(JSON.parse(storage.getItem(SAVE_KEY)!).battleRecords[0].attempts).toBe(
    1,
  );
});

/** Reproducible positive outcomes with varied delta tickets for these progression tests. */
function stableRolls() {
  let index = 0;
  const tickets = [0, 5000, 5000, 0];
  return () => tickets[index++ % tickets.length];
}

/** Keep affection below the confession threshold while retaining trust. */
function lowAffectionRolls() {
  let index = 0;
  const tickets = [0, 0, 5000, 0];
  return () => tickets[index++ % tickets.length];
}

describe("the locked city finale", () => {
  it("mentions mid-journey battles only in cities that have special battles", () => {
    // Milan has special battles; Delhi (Golden Triangle) has none.
    expect(getEpisodeAvailability(createGame(), "milano_finale"))
      .toEqual({ available: false, reason: "観光地と旅の途中のクイズを巡ると、このクイズへ進めます。" });
    expect(getEpisodeAvailability(createGame("旅人", "同行者", { journeyId: "golden_triangle" }), "gt_delhi_finale"))
      .toEqual({ available: false, reason: "観光地を巡ると、このクイズへ進めます。" });
  });
});
