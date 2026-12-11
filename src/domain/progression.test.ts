import { seedCurrentFreeTime } from "../../tests/fixtures/current-game";
import { describe, expect, it, onTestFinished } from "vitest";
import { dateOffered, installRepeatableDate, playDate, startDate } from "../../tests/fixtures/date-scene";
import { progression } from "../content";
import { relationshipAt, withRelationship } from "../dev/scenario-builders";
import { beginStory, continueStory } from "../story/runtime";
import {
  canConfessSuccessfully,
  createGame,
  evaluateProgression,
  getPlayerAddress,
  setNames,
  validateGameState,
  type GameState,
} from "./game";
import { advanceScene, chooseScene, finishScene } from "./scene";
import { sceneById } from "./scene-effects";

const cafe = "mi_milano_cafe_01",
  walk = "mi_milano_walk_01",
  invitation = "mi_milano_invitation_01",
  night = "mi_milano_night_01",
  confession = "mi_milano_confession_01",
  reassurance = "mi_milano_reassurance_01";
/** A choice of a date as it was resolved: its option, its reaction (`# profile:`) and the relationship it changed. */
type Resolution = { optionId: string; result?: string; deltas: { affection: number; trust: number; spark: number } };
/** A date (a map scene; docs/17 stage 4b) the map offers, played through with its choices, saving and restoring every action. */
function play(
  state: GameState,
  dateId: string,
  selections: number[],
  transcript: string[] = [],
  resolutions: Resolution[] = [],
) {
  expect(dateOffered(state, dateId), dateId).toBe(true);
  let previous = state;
  const played = playDate(state, dateId, selections, { nextRoll: stableRolls(), transcript, each: (next) => {
    const restored = validateGameState(JSON.parse(JSON.stringify(next)));
    expect(restored).toEqual(next);
    const before = previous.activeScene;
    const chosen = next.activeScene?.chosen;
    if (before?.runId === next.activeScene?.runId && chosen && chosen.length > before!.chosen.length)
      resolutions.push({ optionId: chosen.at(-1)!.optionId, result: chosen.at(-1)!.result, deltas: {
        affection: next.affection - previous.affection, trust: next.trust - previous.trust, spark: next.spark - previous.spark } });
    previous = restored;
    return restored;
  } });
  expect(played.doneSceneIds).toContain(dateId);
  return played;
}
function toWalk() {
  return play(seedCurrentFreeTime(createGame("晴", "灯")), cafe, [0, 0]);
}
function toInvitation() {
  return play(toWalk(), walk, [0, 0]);
}
function toNight() {
  return play(toInvitation(), invitation, [0]);
}
function lowPath() {
  return play(toNight(), night, [0, 1]);
}

/** The relationship values at a stage's thresholds (romance/progression.json). */
const stageValues = (number: number) => {
  const stage = progression.stages.find((item) => item.stage === number)!;
  return { affection: stage.minAffection, trust: stage.minTrust, spark: stage.minSpark };
};

describe("relationship progression", () => {
  it("requires affection and completed history together, uses configured address suffixes", () => {
    const initial = createGame("晴", "灯");
    expect(
      evaluateProgression({ ...initial, affection: 100 }).romanceStage,
    ).toBe(1);
    expect(
      evaluateProgression({ ...initial, counts: { dates: 1 } }).romanceStage,
    ).toBe(1);
    const afterCafe = play(seedCurrentFreeTime(initial), cafe, [0, 0]);
    expect(afterCafe.romanceStage).toBe(2);
    // The values grow over more dates than these (2026-11-29: the stages on the journey's scale): at stage 3's values.
    const afterWalk = evaluateProgression({ ...toInvitation(), ...stageValues(3) });
    expect(afterWalk.romanceStage).toBe(3);
    expect(getPlayerAddress(afterWalk)).toBe(
      "晴" + progression.stages[2].playerSuffix,
    );
    expect(getPlayerAddress(setNames(afterWalk, "海", "雪"))).toBe(
      "海" + progression.stages[2].playerSuffix,
    );
    expect(evaluateProgression({ ...lowPath(), ...stageValues(4) }).romanceStage).toBe(4);
  });
  it("refuses an already completed date", () => {
    let state = toWalk();
    expect(dateOffered(state, cafe)).toBe(false);
    expect(startDate(state, cafe)).toBe(state);
    state = play(state, walk, [0, 0]);
    state = play(state, invitation, [0]);
    state = play(state, night, [0, 1]);
    expect(evaluateProgression({ ...state, ...stageValues(4) }).romanceStage).toBe(4);
  });
  it("offers a single heroine invitation for free and recalls earlier choices", () => {
    const initial = toWalk();
    expect(dateOffered(initial, invitation)).toBe(true);
    const state = toInvitation();
    const transcript: string[] = [];
    const resolutions: Resolution[] = [];
    const completed = play(state, invitation, [0], transcript, resolutions);
    expect(resolutions).toHaveLength(1);
    expect(completed.affection).toBe(state.affection + resolutions[0].deltas.affection);
    expect(startDate(completed, invitation)).toBe(completed);
    expect(transcript.join("\n")).toContain("ガッレリアの中央");
    expect(completed.memories).toContain("mi_milano_memory_invitation_01");
  });
  for (const id of [walk, night]) {
    for (let first = 0; first < 3; first++)
      for (let second = 0; second < 3; second++) {
        it(`${id}: completes choices ${first}/${second} and preserves each reload boundary`, () => {
          const state = id === walk ? toWalk() : toNight();
          const before = state.affection;
          const resolutions: Resolution[] = [];
          const completed = play(state, id, [first, second], [], resolutions);
          const firstProfiles = id === walk ? ["playful", "attentive", "bold"] : ["playful", "attentive", "honest"];
          // The date's choices as its knot writes them (# option:, # profile:, # memory:): the first moment's three, then the second's.
          const options = sceneById(id)!.options;
          const chosen = [options.find((option) => option.id === `first_${firstProfiles[first]}`)!, options[3 + second]];
          expect(chosen.every(Boolean)).toBe(true);
          expect(chosen[1].id.startsWith("second_")).toBe(true);
          expect(resolutions.map((entry) => entry.optionId)).toEqual(chosen.map((option) => option.id));
          // Each choice's reaction (its # profile:) was resolved, by the ticket the date drew as it started.
          expect(resolutions.every((entry) => entry.result === "positive" || entry.result === "negative")).toBe(true);
          expect(completed.affection).toBe(before + resolutions.reduce((sum, entry) => sum + entry.deltas.affection, 0));
          expect(completed.trust).toBe(state.trust + resolutions.reduce((sum, entry) => sum + entry.deltas.trust, 0));
          expect(completed.spark).toBe(state.spark + resolutions.reduce((sum, entry) => sum + entry.deltas.spark, 0));
          expect(completed.memories.length).toBe(state.memories.length + 1);
          expect(chosen[1].memory).toHaveLength(1);
          expect(completed.memories).toContain(chosen[1].memory![0]);
        });
      }
  }
});

describe("confession and relationship ending", () => {
  it("recalls the San Maurizio date only when it was played", () => {
    // The confession is a knot of the Darsena's place file; it reads cond("done mi_milano_maurizio_date_sound") (docs/17 stage 4b-1).
    const storyId = "mi_milano_confession_01";
    const opening = (played: string[]) => {
      const conditions = (text: string) => text.startsWith("done ") && played.includes(text.slice("done ".length));
      let step = beginStory(storyId, { playerName: "晴", heroineName: "灯" }, {}, [], {}, undefined, conditions);
      const lines: string[] = [];
      for (let i = 0; !step.frame.choices.length && i < 100; i++) {
        lines.push(step.frame.text);
        step = continueStory(storyId, step.storyState, step.frame, [], {}, {}, conditions);
      }
      expect(step.frame.choices).toHaveLength(3);
      lines.push(step.frame.text);
      return lines.join("\n");
    };
    expect(opening(["mi_milano_maurizio_date_sound"]))
      .toContain("サン・マウリツィオで、別々に見て戻ったときも思った");
    expect(opening(["mi_milano_cafe_01"]))
      .not.toContain("サン・マウリツィオで、別々に見て戻ったときも思った");
  });
  it("offers confession from stage 2 even before success is guaranteed", () => {
    const early = toWalk();
    expect(dateOffered(early, confession)).toBe(true);
    expect(canConfessSuccessfully(early)).toBe(false);
    const started = startDate(early, confession);
    expect(startDate(started, confession)).toBe(started);
  });
  it("lets a deferred relationship grow and earn the ending exactly once", () => {
    // A second confession after a deferral, on Milan's confession made repeatable for the test (the journey's own is played once).
    onTestFinished(installRepeatableDate(confession));
    // At a deferral's values (2026-11-29: the values grow over more dates than these).
    let state = withRelationship(toInvitation(), relationshipAt.deferred);
    expect(canConfessSuccessfully(state)).toBe(false);
    state = play(state, confession, [0]);
    expect(state.confessionStatus).toBe("deferred");
    expect(state.endingReached).toBe(false);
    // Milan's reassurance is offered at night (2026-11-13: her answer follows on a later day).
    expect(dateOffered(state, reassurance)).toBe(false);
    state = validateGameState({ ...state, travel: { ...state.travel, minute: 19 * 60 } });
    expect(dateOffered(state, reassurance)).toBe(true);
    const before = state.affection;
    const reassuranceResolutions: Resolution[] = [];
    state = play(state, reassurance, [1], [], reassuranceResolutions);
    expect(state.affection).toBe(before + reassuranceResolutions[0].deltas.affection);
    expect(startDate(state, reassurance)).toBe(state);
    expect(canConfessSuccessfully(state)).toBe(false);
    // Another date, and the values a confession accepts.
    state = withRelationship(play(state, night, [0, 1]), relationshipAt.accepted);
    expect(canConfessSuccessfully(state)).toBe(true);
    state = play(state, confession, [0]);
    expect(state.confessionStatus).toBe("accepted");
    expect(state.endingReached).toBe(true);
    expect(
      state.memories.filter((id) => id === "mi_milano_confession_promise"),
    ).toHaveLength(1);
    expect(finishScene(state, state.revision)).toBe(state);
    expect(startDate(state, confession)).toBe(state);
    expect(validateGameState(JSON.parse(JSON.stringify(state)))).toEqual(state);
  });
  it("requires another shared date after rejection and can eventually accept without the invitation", () => {
    // The wait after a rejection, on Milan's confession made repeatable for the test with the wait its writer would write
    // (# when: date_since_rejection; the journey's own is played once, and no confession can follow it).
    onTestFinished(installRepeatableDate(confession, { waitsAfterRejection: true }));
    let state = { ...toWalk(), trust: 0 };
    expect(canConfessSuccessfully(state)).toBe(false);
    const transcript: string[] = [];
    state = play(state, confession, [1], transcript);
    expect(state.confessionStatus).toBe("rejected");
    expect(state.memories).toContain("mi_milano_memory_cafe_01");
    expect(transcript.join("\n")).toContain("恋人としては、今は会えません");
    expect(transcript.join("\n")).not.toContain("あの教会で、別々に見て");
    expect(startDate(state, confession)).toBe(state);
    state = play(state, walk, [0, 0]);
    expect(dateOffered(state, confession)).toBe(true);
    // Another date, and the values a confession accepts (2026-11-29: they grow over more dates than these).
    state = withRelationship(play(state, night, [0, 1]), relationshipAt.accepted);
    expect(canConfessSuccessfully(state)).toBe(true);
    state = play(state, confession, [2]);
    expect(state.endingReached).toBe(true);
    expect(
      state.memories.filter((id) => id === "mi_milano_confession_promise"),
    ).toHaveLength(1);
  });
  it("records the confession's memory with the choice, and commits the ending only after its final line", () => {
    let state = withRelationship(lowPath(), relationshipAt.accepted);
    expect(canConfessSuccessfully(state)).toBe(true);
    state = startDate(state, confession);
    expect(state.activeScene?.sceneId).toBe(confession);
    while (!state.activeScene!.frame.choices.length)
      state = advanceScene(state, state.revision);
    const choiceRevision = state.revision;
    expect(state.memories).not.toContain("mi_milano_confession_promise");
    const first = state.activeScene!.frame.choices[0].index;
    state = chooseScene(state, first, choiceRevision);
    expect(chooseScene(state, first, choiceRevision)).toBe(state);
    // The memory (that the confession was made) is the choice's # memory:, kept in the save that passes the choice to Ink.
    expect(state.memories.filter((id) => id === "mi_milano_confession_promise")).toHaveLength(1);
    while (!state.activeScene!.frame.ended)
      state = advanceScene(state, state.revision);
    expect(state.endingReached).toBe(false);
    const finalRevision = state.revision;
    state = finishScene(
      validateGameState(JSON.parse(JSON.stringify(state))),
      finalRevision,
    );
    expect(state.endingReached).toBe(true);
    expect(state.confessionStatus).toBe("accepted");
    expect(state.memories).toContain("mi_milano_confession_promise");
    expect(finishScene(state, finalRevision)).toBe(state);
  });
});

/** Reproducible positive outcomes with varied delta tickets for these progression tests. */
function stableRolls() {
  let index = 0;
  const tickets = [0, 5000, 5000, 0];
  return () => tickets[index++ % tickets.length];
}
