// Scenes the map and a # then: <scene> start (docs/17 stage 2b): the sample's 「広場のひと回り」 (smp_mihon_square_walk), a map
// event of its ID; its # on_done: count read by cond("count … >= 2"); its choice's # then: smp_mihon_square_bell and the scene
// after it (# at: scene). And the city-clear tag's effect and the save's check of it; the 話's title card, 「完」 and recap (2b-2).
// Every step goes through the save's checks.
import { beforeAll, describe, expect, it } from "vitest";
import { getJourney } from "../../src/content/journeys";
import { parseConditionText } from "../../src/content/condition-text";
import { cityStart } from "../../src/dev/scenario-builders";
import { advanceScene, chooseScene, finishScene, continueAfterScene, sceneCanFinish } from "../../src/domain/scene";
import { applyDoneEffects } from "../../src/domain/scene-effects";
import { meets } from "../../src/domain/conditions";
import { validateGameState, type GameState } from "../../src/domain/game";
import { beginTravelEvent, getTravelEventAvailability, isCompletedTravelEvent } from "../../src/domain/travel-game";
import { storyScene } from "../../src/domain/moments";
import { chapterStampOf, completedStorySceneId, openingStoryId, resumeRecap, storyTitleCard } from "../../src/features/journey/journey-moments";

const WALK = "smp_mihon_square_walk";
const BELL = "smp_mihon_square_bell";
const AFTER = "smp_mihon_square_bell_after";
const COUNT = "smp_mihon_square_walks";

const saved = (state: GameState) => validateGameState(JSON.parse(JSON.stringify(state)));
/** Read the running scene to its end, then finish it (its occasion goes on). */
function finishRunning(state: GameState): GameState {
  let s = state;
  for (let step = 0; !sceneCanFinish(s); step++) {
    expect(step, "the scene did not end").toBeLessThan(40);
    expect(s.activeScene?.frame.choices.length ?? 0, "a choice waits").toBe(0);
    s = saved(advanceScene(s, s.revision));
  }
  return saved(continueAfterScene(s, finishScene(s, s.revision), () => 0));
}
/** Read up to the scene's choices. */
function toChoices(state: GameState): GameState {
  let s = state;
  for (let step = 0; !s.activeScene?.frame.choices.length; step++) {
    expect(step, "no choice came").toBeLessThan(40);
    s = saved(advanceScene(s, s.revision));
  }
  return s;
}
const choose = (state: GameState, optionId: string) => {
  const choice = state.activeScene!.frame.choices.find((item) => item.optionId === optionId)!;
  return saved(chooseScene(state, choice.index, state.revision, () => 0));
};
/** The clock tower's place scene (`# at: place mihon_clock_tower`, -1): it runs before any scene there, the walk's included. */
const STALL = "smp_mihon_bookmark_stall";
/** Depart for the walk from the map; on the first visit to its place, the stall runs first (its 「一枚もらえますか。」), then the walk. */
const go = (state: GameState) => {
  expect(getTravelEventAvailability(state, WALK, "walk").available).toBe(true);
  const opened = saved(beginTravelEvent(state, WALK, "walk", state.revision, () => 0));
  if (opened.activeScene?.sceneId !== STALL) return opened;
  expect(opened.occasion).toMatchObject({ kind: "scene", sceneId: WALK, at: STALL });
  const walk = finishRunning(choose(toChoices(opened), "ask"));
  expect(walk.doneSceneIds).toContain(STALL);
  return walk;
};

let start: GameState;
beforeAll(() => {
  if (!getJourney("sample_trip")) throw new Error("見本の旅（sample_trip）が生成物にありません。npm run content:build -- --with-sample を実行してください。");
  start = cityStart("mihon");
});

describe("a scene the map starts (docs/17 stage 2b)", () => {
  it("starts from its map event, counts each time it is done, and stays on the map (# repeat: always)", () => {
    const opened = go(start);
    expect(opened.occasion).toMatchObject({ kind: "scene", sceneId: WALK, eventId: WALK, parts: ["scene"] });
    expect(opened.activeScene?.sceneId).toBe(WALK);
    const home = finishRunning(choose(toChoices(opened), "walk_home"));
    expect(home.occasion).toBeNull();
    expect(home.activeScene).toBeNull();
    expect(home.counts).toEqual({ [COUNT]: 1 });
    expect(home.doneSceneIds).toContain(WALK);
    expect(isCompletedTravelEvent(home, WALK)).toBe(false);
    // The third walk reads the count of two (this walk's is added as it ends).
    const twice = finishRunning(choose(toChoices(go(home)), "walk_home"));
    expect(twice.counts?.[COUNT]).toBe(2);
    const third = toChoices(go(twice));
    expect(third.activeScene?.frame.text).toContain("これで三度目");
  });

  it("goes on by its choice's # then: <scene> to that scene, then the scene after it (# at: scene), then free time", () => {
    const waiting = choose(toChoices(go(start)), "wait_bell");
    expect(waiting.occasion?.then).toEqual({ scene: BELL, sceneId: WALK });
    const bell = finishRunning(waiting);
    expect(bell.occasion).toMatchObject({ kind: "scene", sceneId: BELL, eventId: null });
    expect(bell.activeScene?.sceneId).toBe(BELL);
    expect(bell.counts?.[COUNT]).toBe(1);
    const after = finishRunning(bell);
    expect(after.activeScene?.sceneId).toBe(AFTER);
    const free = finishRunning(after);
    expect(free.occasion).toBeNull();
    expect(free.doneSceneIds).toEqual(expect.arrayContaining([WALK, BELL, AFTER]));
  });
});

describe("the count condition and the city-clear tag (docs/17 stage 2b)", () => {
  it("reads count <name> >= N and <= N, a count never added being 0", () => {
    expect(parseConditionText("count walks >= 2")).toEqual({ count: { name: "walks", atLeast: 2 } });
    expect(meets({ ...start, counts: { walks: 1 } }, parseConditionText("count walks <= 1"))).toBe(true);
    expect(meets(start, parseConditionText("count walks <= 0"))).toBe(true);
    expect(() => parseConditionText("count walks 2")).toThrow();
  });

  it("stops the condition guide <landmark>: the guide is read in the landmark's scene (docs/17 stage 3b)", () => {
    expect(() => parseConditionText("guide mihon_clock_tower")).toThrow("The condition guide <landmark> is gone");
  });

  it("stops the conditions episode <id> and episodes <city> >= N: a story is its scene, the stories a count (docs/17 stage 3c-1)", () => {
    expect(() => parseConditionText("episode smp_mihon_clock_tower")).toThrow("The condition episode <episode> is gone: write done <scene>");
    expect(() => parseConditionText("episodes mihon >= 2")).toThrow("The condition episodes <city> >= N is gone: write count <name> >= N");
  });

  it("clears the scene's city; the save refuses a city cleared by no finale and no scene that clears it", () => {
    const cleared = applyDoneEffects(start, "", { clear: true, counts: ["walks", "walks"] });
    expect(cleared.completedCityIds).toContain("mihon");
    expect(cleared.counts).toEqual({ walks: 2 });
    expect(() => validateGameState(JSON.parse(JSON.stringify(cleared)))).toThrow();
  });
});

describe("a titled scene the map starts is a 話 (docs/17 stage 2b-2)", () => {
  it("is a 話 only when it has a title and its map event; the scene a # then: starts is not", () => {
    expect(storyScene(WALK)?.title).toBe("広場のひと回り");
    expect(storyScene(BELL)).toBeUndefined();
    expect(storyScene(AFTER)).toBeUndefined();
  });

  it("shows its title card as its scene begins, 「完」 on its first finish, and the recap looks back on it", () => {
    const opened = go(start);
    expect(openingStoryId(start, opened)).toBe(WALK);
    expect(openingStoryId(opened, opened)).toBeNull();
    const card = storyTitleCard(opened, WALK);
    expect(card).toMatchObject({ id: WALK, titleJa: "広場のひと回り" });
    expect(card?.placeJa).toBeTruthy();
    const ending = toChoices(opened);
    const home = finishRunning(choose(ending, "walk_home"));
    expect(completedStorySceneId(ending, home)).toBe(WALK);
    expect(chapterStampOf(home, WALK)).toEqual({ id: WALK, titleJa: "広場のひと回り" });
    expect(home.recapId).toBe(WALK);
    expect(home.livedTimes?.map((item) => item.id)).toContain(WALK);
    expect(resumeRecap(home)?.chapter).toEqual({ titleJa: "広場のひと回り" });
    // A repeat shows no title and stamps nothing new.
    const again = go(home);
    expect(openingStoryId(home, again)).toBeNull();
    const twice = finishRunning(choose(toChoices(again), "walk_home"));
    expect(completedStorySceneId(again, twice)).toBeNull();
  });
});
