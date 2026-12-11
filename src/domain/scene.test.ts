import { describe, expect, it } from "vitest";
import { createGame, validateGameState, type GameState } from "./game";
import { scenes } from "../content";
import type { SceneEntry } from "../content/scene-schemas";
import { finishMapScene } from "../dev/scenario-builders";
import { advanceScene, chooseScene, finishScene, validateSceneState } from "./scene";
import { sceneOffered, meetScene } from "../../tests/fixtures/scene-moment";

// An inserted scene of a place file (the Galleria's wish, met in its first observation after the Duomo and the Galleria). The
// catalog form with a quiz, a lottery and catalog options was removed (docs/17 stage 1); a scene's tags are tested with the
// sample journey (tests/sample_trip/place-file.test.ts, condition-records.test.ts).
const WISH = "mi_milano_galleria_fortune";

let completedGalleria: GameState | undefined;
/** Reach Galleria using the current journey rather than a historical save. */
function galleriaReady(): GameState {
  if (!completedGalleria) {
    let state = createGame();
    for (const id of ["mi_milano_duomo_01", "mi_milano_galleria_01"]) state = finishMapScene(state, id);
    completedGalleria = validateGameState(state);
  }
  return structuredClone(completedGalleria);
}
const restored = (s: GameState): GameState => {
  const copy = JSON.parse(JSON.stringify(s)) as GameState;
  validateSceneState(copy);
  return copy;
};
function untilChoice(initial: GameState): GameState {
  let state = initial;
  for (let i = 0; i < 100 && !state.activeScene?.frame.choices.length; i++) {
    const next = advanceScene(state, state.revision);
    if (next === state) throw new Error("choice not reached");
    state = restored(next);
  }
  return state;
}
function untilEnd(initial: GameState): GameState {
  let state = initial;
  for (let i = 0; i < 100 && !state.activeScene?.frame.ended; i++) {
    const next = advanceScene(state, state.revision);
    if (next === state) throw new Error("end not reached");
    state = restored(next);
  }
  return state;
}

describe("travel encounters (a place file's scene)", () => {
  it("records a choice once, refuses a second tap, and closes the scene once", () => {
    const offered = untilChoice(meetScene(galleriaReady(), WISH));
    const chosen = chooseScene(offered, 0, offered.revision);
    expect(chosen).not.toBe(offered);
    expect(chosen.activeScene!.chosen).toHaveLength(1);
    expect(chooseScene(chosen, 0, offered.revision)).toBe(chosen);
    const ended = untilEnd(restored(chosen));
    const done = restored(finishScene(ended, ended.revision));
    // Met while observing (# at: observe), it goes back to the Galleria's scene at its observation (docs/17 stage 3a).
    expect(done.activeScene).toMatchObject({ sceneId: "mi_milano_galleria_01", call: "observe" });
    expect(done.seenSceneIds).toContain(WISH);
    expect(done.doneSceneIds).toContain(WISH);
    expect(finishScene(done, ended.revision)).toBe(done);
    // The wish is written to repeat (# repeat: always): a later observation offers it again, recorded once.
    expect(sceneOffered(done, WISH).available).toBe(true);
    expect(done.doneSceneIds.filter((id) => id === WISH)).toHaveLength(1);
  });

  it("rejects an altered fingerprint or a choice the scene does not have instead of resuming it", () => {
    const chosen = (() => {
      const offered = untilChoice(meetScene(galleriaReady(), WISH));
      return restored(chooseScene(offered, 0, offered.revision));
    })();
    const active = chosen.activeScene!;
    expect(() => restored({ ...chosen, activeScene: { ...active, contentHash: "outdated" } })).toThrow("場面の保存状態が一致しません");
    expect(() => restored({ ...chosen, activeScene: { ...active, chosen: [{ optionId: "unknown_option" }] } }))
      .toThrow("場面の保存状態が一致しません");
  });

  it("resumes a current Milan encounter, and rejects a changed city", () => {
    const initial = galleriaReady();
    const started = meetScene(initial, WISH);
    const reloaded = validateGameState(JSON.parse(JSON.stringify(started)));
    expect(reloaded.activeScene).toEqual(started.activeScene);
    expect(reloaded.travelBudget).toBe(initial.travelBudget);
    expect(advanceScene(reloaded, reloaded.revision)).not.toBe(reloaded);

    const list = scenes as SceneEntry[];
    const index = list.findIndex((item) => item.id === WISH);
    const original = list[index];
    try {
      list[index] = { ...original, cityId: "roma" };
      // A changed scene is not applied to the saved run. (Milan's play-through met the wish already: its seen record refuses it first.)
      expect(advanceScene(reloaded, reloaded.revision)).toBe(reloaded);
      expect(() => validateSceneState(reloaded)).toThrow("場面を見た記録が一致しません。");
      // Nor one whose knots or data changed (its fingerprint).
      list[index] = { ...original, fingerprint: "changed" };
      expect(advanceScene(reloaded, reloaded.revision)).toBe(reloaded);
      expect(() => validateSceneState(reloaded)).toThrow("場面の保存状態が一致しません。");
    } finally { list[index] = original; }
  });
});
