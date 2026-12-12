// The sample's clock tower place file at play (the unified event design, stage 3a): the tags' effects
// applied once with the choice or the scene's end, hidden and greyed-out choices (decision 43), the story state
// (flags, met, a named condition), the date scene (its in-scene choice in a helper knot; docs/17 stage 4b),
// and the epilogue's choice (decision 36).
// Every state goes through the save's own checks.
import { beforeAll, describe, expect, it } from "vitest";
import { getJourney } from "../../src/content/journeys";
import { cityStart, rollTickets, startInsertedScene } from "../../src/dev/scenario-builders";
import { meets } from "../../src/domain/conditions";
import { advanceScene, chooseScene, continueAfterScene, sceneCanFinish, sceneChoiceDisplay, finishScene } from "../../src/domain/scene";
import { validateGameState, type GameState } from "../../src/domain/game";
import { choiceDisplay } from "../../src/domain/scene-effects";
import { beginTravelEvent, finishTravelEventIfComplete } from "../../src/domain/travel-game";
import { openEpilogueScene, cityFinaleResult, relationshipAt } from "../../src/dev/scenario-builders";
import { applyPlayerAction, listPlayerActions, playerActionChange } from "../../src/domain/player-action";

const BOOKMARK = "smp_mihon_three_bookmark";
const DATE = "smp_mihon_date_tower_square";
const saved = (state: GameState) => validateGameState(JSON.parse(JSON.stringify(state)));

/** Read the open encounter on, choosing `optionIds` in turn, until it closes (its moment goes on); every step saved. */
function play(state: GameState, ...optionIds: string[]): GameState {
  let s = state;
  const id = s.activeScene!.sceneId;
  for (let step = 0; s.activeScene?.sceneId === id; step++) {
    expect(step).toBeLessThan(60);
    const choices = s.activeScene.frame.choices;
    const choice = choices.find((item) => item.optionId === optionIds[0]);
    if (choices.length) { optionIds.shift(); s = saved(chooseScene(s, choice!.index, s.revision)); continue; }
    s = readOn(s);
  }
  return s;
}
/** The open scene's next line, or its end (the moment goes on); saved. */
function readOn(s: GameState): GameState {
  const next = sceneCanFinish(s) ? finishScene(s, s.revision) : advanceScene(s, s.revision);
  return saved(finishTravelEventIfComplete(s, continueAfterScene(s, next, () => 0)));
}

beforeAll(() => {
  if (!getJourney("sample_trip")) throw new Error("見本の旅（sample_trip）が生成物にありません。npm run content:build -- --with-sample を実行してください。");
});

describe("the clock tower's place file at play", () => {
  it("changes spark once with the bell's climb choice", () => {
    const gift = startInsertedScene(cityStart("mihon"), "smp_mihon_bookmark_gift", rollTickets.positive);
    const bell = play(gift, "later");
    expect(bell.activeScene?.sceneId).toBe("smp_mihon_clock_bell");
    let s = bell;
    for (let step = 0; !s.activeScene!.frame.choices.length; step++) { expect(step).toBeLessThan(20); s = saved(advanceScene(s, s.revision)); }
    const climb = s.activeScene!.frame.choices.find((choice) => choice.optionId === "climb")!;
    expect(sceneChoiceDisplay(s, climb.index)).toEqual({ show: "open" });
    const chosen = saved(chooseScene(s, climb.index, s.revision));
    expect(chosen).toMatchObject({ spark: s.spark + 1 });
    expect(chooseScene(chosen, climb.index, s.revision)).toBe(chosen);
  });

  it("hides a choice whose item is not held and greys one that cannot be paid (decision 43)", () => {
    const state = cityStart("mihon");
    const give = { id: "give", knot: "k", give: { item: BOOKMARK, to: "heroine" } };
    expect(choiceDisplay(state, give)).toEqual({ show: "hidden" });
    expect(choiceDisplay({ ...state, inventory: { [BOOKMARK]: "held" } }, give)).toEqual({ show: "open" });
    expect(choiceDisplay(state, { id: "flag", knot: "k", requires: [{ flag: "smp_mihon_lili_told_why" }] })).toEqual({ show: "hidden" });
    expect(choiceDisplay(state, { id: "pay", knot: "k", money: -(state.travelBudget + 1) })).toMatchObject({ show: "grey" });
    // Hiding comes first.
    expect(choiceDisplay(state, { ...give, money: -(state.travelBudget + 1) })).toEqual({ show: "hidden" });
  });

  it("sets the stall's flag, meets Lili (also with 「また今度」) and reads the named condition", () => {
    const start = cityStart("mihon");
    const trip = saved(beginTravelEvent(start, "smp_mihon_main_clock_tower_battle", "walk", start.revision, () => 0));
    const putOff = play(trip, "later");
    expect(meets(putOff, { met: "smp_mihon_lili" })).toBe(true);
    expect(meets(putOff, { sceneDone: "smp_mihon_bookmark_stall" })).toBe(false);
    expect(meets(putOff, { flag: "smp_mihon_lili_told_why" })).toBe(false);
    const again = saved(beginTravelEvent(start, "smp_mihon_main_clock_tower_battle", "walk", start.revision, () => 0));
    const told = play(again, "drawn");
    expect(told.storyProgress.flags).toEqual(["smp_mihon_lili_told_why"]);
    expect(told.inventory[BOOKMARK]).toBe("held");
    expect(meets(told, { condition: "smp_mihon_lili_heard" })).toBe(true);
    // An undeclared flag cannot be loaded.
    expect(() => saved({ ...told, storyProgress: { lines: {}, flags: ["smp_mihon_no_such_flag"] } })).toThrow("物語の進行の記録が一致しません。");
  });

  it("plays the date scene: its helper knot's choice gives the bookmark once; the date is counted as it ends", () => {
    // The stall (bookmark), the battle and the gift put off, the bell: the bookmark is still held at the date.
    const gift = startInsertedScene(cityStart("mihon"), "smp_mihon_bookmark_gift", rollTickets.positive);
    const afterBell = play(play(gift, "later"), "stay_below");
    expect(afterBell.inventory[BOOKMARK]).toBe("held");
    let s = saved(beginTravelEvent(afterBell, DATE, "walk", afterBell.revision, () => 0));
    // The bench painter before the date (stage 4: the date's moment, by day), with its first choice.
    expect(s.activeScene?.sceneId).toBe("smp_mihon_date_bench_painter");
    for (let step = 0; s.activeScene?.sceneId !== DATE; step++) {
      expect(step).toBeLessThan(20);
      s = saved(applyPlayerAction(s, playerActionChange(listPlayerActions(s)[0], () => 0), () => 0));
    }
    const affection = s.affection;
    let gave = false;
    for (let step = 0; s.activeScene?.sceneId === DATE; step++) {
      expect(step).toBeLessThan(80);
      const choices = s.activeScene.frame.choices;
      if (!choices.length) { s = readOn(s); continue; }
      const choice = choices.find((item) => item.optionId === "give_bookmark") ?? choices[0];
      const next = saved(chooseScene(s, choice.index, s.revision));
      if (choice.optionId === "give_bookmark") {
        expect(next.inventory[BOOKMARK]).toBe("gifted");
        expect(next.itemUses[BOOKMARK]).toEqual({ sceneId: DATE, optionId: "give_bookmark" });
        expect(next.storyProgress.flags).toContain("smp_mihon_bookmark_to_heroine");
        expect(next.affection).toBe(affection + 1);
        expect(chooseScene(next, choice.index, s.revision)).toBe(next);
        gave = true;
      }
      s = next;
    }
    expect(gave).toBe(true);
    // Its # on_done: count dates (the completed dates the romance stages read).
    expect(s.doneSceneIds).toContain(DATE);
    expect(s.counts?.dates).toBe(1);
  });

  it("applies the epilogue's choice once, with a save in between (decision 36)", () => {
    let s = openEpilogueScene(cityFinaleResult("mihon"));
    const id = s.activeScene!.sceneId;
    const affection = s.affection;
    for (let step = 0; !s.activeScene!.frame.choices.length; step++) { expect(step).toBeLessThan(40); s = readOn(s); }
    const wave = s.activeScene!.frame.choices.find((choice) => choice.optionId === "wave_back")!;
    const chosen = saved(chooseScene(s, wave.index, s.revision));
    expect(chosen.affection).toBe(affection + 1);
    expect(chooseScene(chosen, wave.index, s.revision)).toBe(chosen);
    let end = chosen;
    for (let step = 0; end.activeScene?.sceneId === id; step++) { expect(step).toBeLessThan(40); end = readOn(end); }
    expect(end.completedCityIds).toContain("mihon");
    expect(end.affection).toBe(affection + 1);
  });

  it("saves an epilogue whose choice raises the romance stage: the stage rises as the epilogue ends, as any scene's", () => {
    let s = openEpilogueScene(cityFinaleResult("mihon"));
    const id = s.activeScene!.sceneId;
    for (let step = 0; !s.activeScene!.frame.choices.length; step++) { expect(step).toBeLessThan(40); s = readOn(s); }
    // One affection short of stage 2 (a date counted, its trust and spark): waving back (affection +1) reaches it.
    s = saved({ ...s, ...relationshipAt.stage2, affection: relationshipAt.stage2.affection - 1, romanceStage: 1, counts: { ...s.counts, dates: 1 } });
    const wave = s.activeScene!.frame.choices.find((choice) => choice.optionId === "wave_back")!;
    const chosen = saved(chooseScene(s, wave.index, s.revision));
    expect(chosen.affection).toBe(relationshipAt.stage2.affection);
    // The epilogue is a scene (docs/17 stage 2c-3b): its relationship changes raise the stage as it ends (finishPlaceScene),
    // like any scene's; every save on the way is a valid one.
    expect(chosen.romanceStage).toBe(1);
    let end = chosen;
    for (let step = 0; end.activeScene?.sceneId === id; step++) { expect(step).toBeLessThan(40); end = readOn(end); }
    expect(end.romanceStage).toBe(2);
    expect(end.completedCityIds).toContain("mihon");
  });
});
