import { describe, expect, it } from "vitest";
import { createGame, validateGameState, type GameState } from "./game";
import { scenes } from "../content";
import type { SceneEntry } from "../content/scene-schemas";
import { finishEpisode } from "../dev/scenario-builders";
import { advanceEncounter, chooseEncounter, finishEncounter, validateEncounterState } from "./encounter";
import { encounterOffered, meetEncounter } from "../../tests/fixtures/encounter-moment";

// An inserted scene of a place file (the Galleria's wish, met in its first observation after the Duomo and the Galleria). The
// catalog form with a quiz, a lottery and catalog options was removed (docs/17 stage 1); a scene's tags are tested with the
// sample journey (tests/sample_trip/place-file.test.ts, condition-records.test.ts).
const WISH = "galleria_fortune";

let completedGalleria: GameState | undefined;
/** Reach Galleria using the current journey rather than a historical save. */
function galleriaReady(): GameState {
  if (!completedGalleria) {
    let state = createGame();
    for (const id of ["milano_duomo_episode", "milano_galleria_episode"]) state = finishEpisode(state, id);
    completedGalleria = validateGameState(state);
  }
  return structuredClone(completedGalleria);
}
const restored = (s: GameState): GameState => {
  const copy = JSON.parse(JSON.stringify(s)) as GameState;
  validateEncounterState(copy);
  return copy;
};
function untilChoice(initial: GameState): GameState {
  let state = initial;
  for (let i = 0; i < 100 && !state.activeEncounter?.frame.choices.length; i++) {
    const next = advanceEncounter(state, state.revision);
    if (next === state) throw new Error("choice not reached");
    state = restored(next);
  }
  return state;
}
function untilEnd(initial: GameState): GameState {
  let state = initial;
  for (let i = 0; i < 100 && !state.activeEncounter?.frame.ended; i++) {
    const next = advanceEncounter(state, state.revision);
    if (next === state) throw new Error("end not reached");
    state = restored(next);
  }
  return state;
}

describe("travel encounters (a place file's scene)", () => {
  it("records a choice once, refuses a second tap, and closes the scene once", () => {
    const offered = untilChoice(meetEncounter(galleriaReady(), WISH));
    const chosen = chooseEncounter(offered, 0, offered.revision);
    expect(chosen).not.toBe(offered);
    expect(chosen.activeEncounter!.chosen).toHaveLength(1);
    expect(chooseEncounter(chosen, 0, offered.revision)).toBe(chosen);
    const ended = untilEnd(restored(chosen));
    const done = restored(finishEncounter(ended, ended.revision));
    expect(done.activeEncounter).toBeNull();
    expect(done.seenEncounterIds).toContain(WISH);
    expect(done.completedEncounterIds).toContain(WISH);
    expect(finishEncounter(done, ended.revision)).toBe(done);
    // The wish is written to repeat (# repeat: always): a later observation offers it again, recorded once.
    expect(encounterOffered(done, WISH).available).toBe(true);
    expect(done.completedEncounterIds.filter((id) => id === WISH)).toHaveLength(1);
  });

  it("rejects an altered fingerprint or a choice the scene does not have instead of resuming it", () => {
    const chosen = (() => {
      const offered = untilChoice(meetEncounter(galleriaReady(), WISH));
      return restored(chooseEncounter(offered, 0, offered.revision));
    })();
    const active = chosen.activeEncounter!;
    expect(() => restored({ ...chosen, activeEncounter: { ...active, contentHash: "outdated" } })).toThrow("道中交流の保存状態が一致しません");
    expect(() => restored({ ...chosen, activeEncounter: { ...active, chosen: [{ optionId: "unknown_option" }] } }))
      .toThrow("道中交流の保存状態が一致しません");
  });

  it("resumes a current Milan encounter, and rejects a changed city", () => {
    const initial = galleriaReady();
    const started = meetEncounter(initial, WISH);
    const reloaded = validateGameState(JSON.parse(JSON.stringify(started)));
    expect(reloaded.activeEncounter).toEqual(started.activeEncounter);
    expect(reloaded.travelBudget).toBe(initial.travelBudget);
    expect(advanceEncounter(reloaded, reloaded.revision)).not.toBe(reloaded);

    const list = scenes as SceneEntry[];
    const index = list.findIndex((item) => item.id === WISH);
    const original = list[index];
    try {
      list[index] = { ...original, cityId: "roma" };
      // A changed scene is not applied to the saved run.
      expect(advanceEncounter(reloaded, reloaded.revision)).toBe(reloaded);
      expect(() => validateEncounterState(reloaded)).toThrow("道中交流の保存状態が一致しません。");
      // Nor one whose knots or data changed (its fingerprint).
      list[index] = { ...original, fingerprint: "changed" };
      expect(advanceEncounter(reloaded, reloaded.revision)).toBe(reloaded);
      expect(() => validateEncounterState(reloaded)).toThrow("道中交流の保存状態が一致しません。");
    } finally { list[index] = original; }
  });
});
