// The facts the common condition system reads (design p5 §5.3, stage 2), written by the
// game's own functions on the sample journey's optional part 「道中交流と品物」:
// seenSceneIds (every finished encounter, 「また今度」 included) and itemUses (the
// encounter and option that gave an item away). The rental bicycle's ride counts are
// in rental.test.ts. Every state is saved and loaded with the game's save functions.
import { describe, expect, it } from "vitest";
import { getJourney } from "../../src/content/journeys";
import { cityStart } from "../../src/dev/scenario-builders";
import { advanceScene, chooseScene, sceneCanFinish, finishScene } from "../../src/domain/scene";
import { validateGameState, type GameState } from "../../src/domain/game";
import { loadGame, saveGame, type StorageLike } from "../../src/persistence";
import { journeyStorage } from "../../src/persistence/journey-storage";
import { meetScene } from "../fixtures/scene-moment";
import { zodIssues } from "../fixtures/zod-issues";

const STALL = "smp_mihon_bookmark_stall";
const GIFT = "smp_mihon_bookmark_gift";
/** The clock tower's quiz scene (docs/17 stage 2c-2: a scene, recorded as seen and done like the others): the gift follows it in the visit. */
const TOWER_QUIZ = "smp_mihon_main_clock_tower_battle";
const BOOKMARK = "smp_mihon_three_bookmark";
/** Met while observing in the tower's scene (`# at: observe`; docs/17 stage 3b): the visit that meets the gift plays it too. */
const GEARS = "smp_mihon_clock_gears";

function saved(state: GameState): GameState {
  const values = new Map<string, string>();
  const base: StorageLike & { removeItem(key: string): void } = { getItem: (key) => values.get(key) ?? null,
    setItem: (key, value) => { values.set(key, value); }, removeItem: (key) => { values.delete(key); } };
  const storage = journeyStorage(base, "sample_trip");
  expect(saveGame(storage, state)).toEqual({ ok: true });
  const loaded = loadGame(storage);
  expect(loaded).toEqual({ status: "loaded", state });
  return state;
}

/** The encounter and item records the checks below compare exactly. */
const records = ({ seenSceneIds, doneSceneIds, inventory, itemUses }: GameState) =>
  ({ seenSceneIds, doneSceneIds, inventory, itemUses });

/** Read the encounter (met at its moment: the stall on a departure to the tower, the gift after its battle) up to its choice and pick the option. */
function choose(state: GameState, sceneId: string, optionId: string): GameState {
  let next = meetScene(state, sceneId);
  expect(next.activeScene?.sceneId).toBe(sceneId);
  for (let step = 0; !next.activeScene!.frame.choices.length; step++) {
    expect(step).toBeLessThan(60);
    next = advanceScene(next, next.revision);
  }
  const choice = next.activeScene!.frame.choices.find((item) => item.optionId === optionId)!;
  return validateGameState(JSON.parse(JSON.stringify(chooseScene(next, choice.index, next.revision))));
}

/** Read the chosen encounter to its end and finish it; the rest of its visit is not played (its records are compared). */
function finish(state: GameState): GameState {
  let next = state;
  for (let step = 0; !sceneCanFinish(next); step++) {
    expect(step).toBeLessThan(60);
    next = advanceScene(next, next.revision);
  }
  // The visit's next scene (after the stall the tower's own scene, docs/17 stage 3b; after the gift the bell, priority +2) is
  // not played here: it is left out by ending the visit's occasion, as if nothing followed (its window settles).
  const finished = finishScene(next, next.revision);
  const done: GameState = { ...finished, occasion: null,
    travel: { ...finished.travel, minute: finished.travel.activeEvent?.endMinute ?? finished.travel.minute, activeEvent: null } };
  expect(done.activeScene).toBeNull();
  return validateGameState(JSON.parse(JSON.stringify(done)));
}

describe("condition records of the sample journey's encounters (seenSceneIds, itemUses)", () => {
  it("records every finished encounter once, 「また今度」 included, and the option that gave the bookmark away", () => {
    if (!getJourney("sample_trip"))
      throw new Error("見本の旅（sample_trip）が生成物にありません。npm run content:build -- --with-sample を実行してから、もう一度テストしてください。");
    let state = saved(cityStart("mihon"));
    expect(records(state)).toEqual({ seenSceneIds: [], doneSceneIds: [], inventory: {}, itemUses: {} });

    // 「また今度」: seen only once the scene ends (the choice alone writes nothing), not completed, nothing received.
    const putOff = saved(choose(state, STALL, "later"));
    expect(records(putOff)).toEqual({ seenSceneIds: [], doneSceneIds: [], inventory: {}, itemUses: {} });
    state = saved(finish(putOff));
    expect(records(state)).toEqual({ seenSceneIds: [STALL], doneSceneIds: [], inventory: {}, itemUses: {} });
    // Completed later: still seen once; the bookmark is received (receiving writes no use).
    state = saved(finish(choose(state, STALL, "drawn")));
    expect(records(state)).toEqual({ seenSceneIds: [STALL], doneSceneIds: [STALL], inventory: { [BOOKMARK]: "held" }, itemUses: {} });
    // The gift put off: seen, the bookmark kept. (Its visit played the tower's scene before it, with the scene met while
    // observing in it: seen and done once.)
    state = saved(finish(choose(state, GIFT, "later")));
    expect(records(state)).toEqual({ seenSceneIds: [STALL, GEARS, TOWER_QUIZ, GIFT], doneSceneIds: [STALL, GEARS, TOWER_QUIZ],
      inventory: { [BOOKMARK]: "held" }, itemUses: {} });

    // Choosing to tuck it into her guidebook gives it away: the status and the option are written at the same moment,
    // before the scene ends (a save in between keeps both).
    const chosen = saved(choose(state, GIFT, "guidebook"));
    expect(chosen.activeScene).toMatchObject({ sceneId: GIFT, chosen: [{ optionId: "guidebook" }] });
    expect(chosen.inventory).toEqual({ [BOOKMARK]: "gifted" });
    expect(chosen.itemUses).toEqual({ [BOOKMARK]: { sceneId: GIFT, optionId: "guidebook" } });
    expect(chosen.seenSceneIds).toEqual([STALL, GEARS, TOWER_QUIZ, GIFT]);
    const done = saved(finish(chosen));
    expect(records(done)).toEqual({ seenSceneIds: [STALL, GEARS, TOWER_QUIZ, GIFT], doneSceneIds: [STALL, GEARS, TOWER_QUIZ, GIFT],
      inventory: { [BOOKMARK]: "gifted" }, itemUses: { [BOOKMARK]: { sceneId: GIFT, optionId: "guidebook" } } });
  });

  it("refuses a save whose records disagree with the encounters and items", () => {
    let state = finish(choose(cityStart("mihon"), STALL, "drawn"));
    const chosen = choose(state, GIFT, "give");
    state = finish(chosen);
    expect(state.itemUses).toEqual({ [BOOKMARK]: { sceneId: GIFT, optionId: "give" } });
    expect(state.seenSceneIds).toEqual([STALL, GEARS, TOWER_QUIZ, GIFT]);
    const seen = (seenSceneIds: string[]) => ({ ...state, seenSceneIds });
    const uses = (itemUses: GameState["itemUses"]) => ({ ...state, itemUses });
    const seenMessage = "場面を見た記録が一致しません。";
    const usesMessage = "品物を渡した・使った記録が一致しません。";
    // Seen: a completed encounter missing, an unknown one, one of a city the journey has not completed.
    expect(() => validateGameState(seen([STALL, GEARS, TOWER_QUIZ]))).toThrow(seenMessage);
    expect(() => validateGameState(seen([STALL, GEARS, TOWER_QUIZ, GIFT, "smp_mihon_no_such_encounter"]))).toThrow(seenMessage);
    expect(() => validateGameState(seen([STALL, GEARS, TOWER_QUIZ, GIFT, "mi_milano_duomo_string"]))).toThrow(seenMessage);
    expect(() => validateGameState(seen([STALL, GEARS, TOWER_QUIZ, GIFT, GIFT]))).toThrow(zodIssues({ code: "custom", path: ["seenSceneIds"] }));
    // Item uses: missing, naming an option that does not give the item, another encounter, an unknown option or encounter,
    // or a use of an item that was not given away.
    expect(() => validateGameState(uses({}))).toThrow(usesMessage);
    expect(() => validateGameState(uses({ [BOOKMARK]: { sceneId: GIFT, optionId: "later" } }))).toThrow(usesMessage);
    expect(() => validateGameState(uses({ [BOOKMARK]: { sceneId: STALL, optionId: "ask" } }))).toThrow(usesMessage);
    expect(() => validateGameState(uses({ [BOOKMARK]: { sceneId: GIFT, optionId: "no_such_option" } }))).toThrow(usesMessage);
    expect(() => validateGameState(uses({ [BOOKMARK]: { sceneId: "no_such_encounter", optionId: "give" } }))).toThrow(usesMessage);
    expect(() => validateGameState({ ...state, inventory: { [BOOKMARK]: "held" } })).toThrow(usesMessage);
    expect(() => validateGameState(uses({ [BOOKMARK]: { sceneId: GIFT, optionId: "give", extra: 1 } as never })))
      .toThrow(zodIssues({ code: "unrecognized_keys", path: ["itemUses", BOOKMARK], keys: ["extra"] }));
    // The status must match the kind of the recorded option: `give` gives the bookmark away, it does not use it.
    expect(() => validateGameState({ ...state, inventory: { [BOOKMARK]: "used" } })).toThrow(usesMessage);
    // The recorded scene must have been played (seen: a place file's scene may give an item and end with 「また今度」 in
    // another choice; stage 3a) or be running with that option: the gift's records removed, the gifted bookmark with its
    // use kept, nothing running.
    expect(state.activeScene).toBeNull();
    expect(() => validateGameState({ ...state, doneSceneIds: [STALL, TOWER_QUIZ], seenSceneIds: [STALL, TOWER_QUIZ] })).toThrow(usesMessage);
    // While the gift is running, its record must name the option actually chosen (both options give the bookmark).
    expect(() => validateGameState({ ...chosen, itemUses: { [BOOKMARK]: { sceneId: GIFT, optionId: "guidebook" } } })).toThrow(usesMessage);
    // The gift running with 「また今度」 chosen: a gifted bookmark recorded as given by `give` is not that choice.
    const putOff = choose(finish(choose(cityStart("mihon"), STALL, "drawn")), GIFT, "later");
    expect(putOff.activeScene).toMatchObject({ sceneId: GIFT, chosen: [{ optionId: "later" }] });
    expect(putOff.inventory).toEqual({ [BOOKMARK]: "held" });
    expect(() => validateGameState({ ...putOff, inventory: { [BOOKMARK]: "gifted" },
      itemUses: { [BOOKMARK]: { sceneId: GIFT, optionId: "give" } } })).toThrow(usesMessage);
    // A record is never written for an encounter that has not reached its choice.
    const before = meetScene(finish(choose(cityStart("mihon"), STALL, "drawn")), GIFT);
    expect(() => validateGameState({ ...before, itemUses: { [BOOKMARK]: { sceneId: GIFT, optionId: "give" } } })).toThrow(usesMessage);
  });
});
