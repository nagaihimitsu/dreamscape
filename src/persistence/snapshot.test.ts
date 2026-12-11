import { seedCurrentFreeTime } from "../../tests/fixtures/current-game";
import { describe, expect, it } from "vitest";
import { playDate, startDate } from "../../tests/fixtures/date-scene";
import { createGame, type GameState } from "../domain";
import { advanceScene } from "../domain/scene";
import { parseGameState } from "./index";

/** Milan's cafe date (a scene the map starts; docs/17 stage 4b), just started. */
function started(): GameState {
  return startDate(seedCurrentFreeTime(createGame("晴", "灯")), "mi_milano_cafe_01");
}

/** Read the open scene on to its first choice. */
function toChoice(initial: GameState): GameState {
  let state = initial;
  for (let step = 0; state.activeScene && !state.activeScene.frame.choices.length; step++) {
    expect(step, "the scene did not get there").toBeLessThan(200);
    state = advanceScene(state, state.revision);
  }
  return state;
}

describe("saved story consistency", () => {
  it("rejects altered names without rewriting the story snapshot", () => {
    const state = started();
    expect(state.activeScene?.sceneId).toBe("mi_milano_cafe_01");
    expect(() =>
      parseGameState(JSON.stringify({ ...state, heroineName: "別の名前" })),
    ).toThrow("保存された名前が一致しません。");
    expect(() =>
      parseGameState(JSON.stringify({ ...state, playerName: "別の名前" })),
    ).toThrow("保存された名前が一致しません。");
  });

  it.each(["background", "emotion"] as const)(
    "rejects an undefined %s in the persisted frame",
    (property) => {
      const state = started();
      const frame = { ...state.activeScene!.frame, [property]: "unregistered" };
      expect(() =>
        parseGameState(
          JSON.stringify({
            ...state,
            activeScene: { ...state.activeScene, frame },
          }),
        ),
      ).toThrow("保存された場面の情報が一致しません。");
    },
  );

  it("rejects saved reaction tickets that disagree with the date's # profile: choices", () => {
    // One ticket for each # profile: option, drawn as the date started (docs/17 stage 4a).
    const state = started();
    const tickets = state.activeScene!.tickets!;
    expect(tickets.length).toBeGreaterThan(0);
    for (const changed of [tickets.slice(1), [...tickets, tickets[0]]])
      expect(() =>
        parseGameState(JSON.stringify({ ...state, activeScene: { ...state.activeScene, tickets: changed } })),
      ).toThrow("場面の保存状態が一致しません。");
  });

  it("rejects a saved choice record that disagrees with the conversation's Ink turn, and a confession without its outcome", () => {
    // The cafe date's reactions use a fixed middle ticket, with which it reaches romance stage 2 and opens the confession.
    const afterCafe = playDate(seedCurrentFreeTime(createGame("晴", "灯")), "mi_milano_cafe_01", [], { nextRoll: () => 5000 });
    expect(afterCafe.romanceStage).toBe(2);
    // A confession draws no reaction ticket; its outcome is fixed as it starts, from the relationship (docs/17 stage 4a).
    const confession = toChoice(startDate(afterCafe, "mi_milano_confession_01"));
    expect(confession.activeScene).toMatchObject({ sceneId: "mi_milano_confession_01", confession: "rejected", chosen: [] });
    expect(confession.activeScene?.tickets).toBeUndefined();
    expect(parseGameState(JSON.stringify(confession))).toEqual(confession);
    expect(() =>
      parseGameState(
        JSON.stringify({
          ...confession,
          activeScene: { ...confession.activeScene, chosen: [{ optionId: "as_lovers" }] },
        }),
      ),
    ).toThrow("保存された選択回数が一致しません。");
    const { confession: _outcome, ...withoutOutcome } = confession.activeScene!;
    expect(() => parseGameState(JSON.stringify({ ...confession, activeScene: withoutOutcome }))).toThrow("場面の保存状態が一致しません。");
  });

  it("keeps unmodified snapshots loadable", () => {
    const state = started();
    expect(parseGameState(JSON.stringify(state))).toEqual(state);
  });
});
