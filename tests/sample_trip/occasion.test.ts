import { afterEach, beforeAll, describe, expect, it } from "vitest";
import { scenes } from "../../src/content";
import { getJourney } from "../../src/content/journeys";
import { insertedScenes } from "../../src/domain/scene";
import type { SceneEntry } from "../../src/content/scene-schemas";
import { advanceCompletedJourneyCity } from "../../src/domain/city-travel";
import { validateGameState, type GameState } from "../../src/domain/game";
import { isSceneOpen } from "../../src/domain/game-state-schema";
import { closeRomanceEnding, occasionSteps, openOccasion } from "../../src/domain/occasion";
import type { Occasion } from "../../src/domain/occasion-state";
import { applyPlayerAction, listPlayerActions, playerActionChange, type PlayerAction } from "../../src/domain/player-action";
import { screenFor } from "../../src/domain/screen";
import { beginTravelEvent, sleepAtHotel, waitForTravel } from "../../src/domain/travel-game";
import { createDebugState } from "../../src/dev/debug-state";
import { occasionCandidates } from "../../src/dev/occasion-candidates";
import { cityEpilogueId, cityStart } from "../../src/dev/scenario-builders";

// The moment record (the unified event design, stage 3b; 4.8): the order of a map scene's steps (docs/17 stage 3c-2: a map event
// opens its scene), # then: move / <scene>, the author-started epilogue, the 「交際開始」 screen as a step, the entries
// refusing while a scene is open, and Debug's candidate table and 「場面から始める」. On the sample journey (fictional),
// with its data changed in memory for a test and restored after it.

const TOWER = "mihon_clock_tower";
const EPISODE = "smp_mihon_main_clock_tower_battle";
const STALL = "smp_mihon_bookmark_stall";
/** The date's confession: a map scene with # confession (docs/17 stage 4a). */
const CONFESSION = "smp_mihon_date_confession";
/** The city's epilogue: its scene that clears the city. */
const EPILOGUE = cityEpilogueId("mihon")!;
const restore = (state: GameState) => validateGameState(JSON.parse(JSON.stringify(state)));
const scene = (id: string) => scenes.find((item) => item.id === id)!;
const undo: (() => void)[] = [];
afterEach(() => { while (undo.length) undo.pop()!(); });
function patch<T extends object>(target: T, fields: Partial<T>) {
  const before = Object.fromEntries(Object.keys(fields).map((key) => [key, (target as Record<string, unknown>)[key]]));
  Object.assign(target, fields);
  undo.push(() => { for (const [key, value] of Object.entries(before)) value === undefined ? delete (target as Record<string, unknown>)[key] : Object.assign(target, { [key]: value }); });
}

/** Take the first action the screen offers (never the map's), saving and restoring each step, until `done`. */
function playUntil(initial: GameState, done: (state: GameState) => boolean, limit = 400): GameState {
  let state = initial;
  for (let step = 0; !done(state); step++) {
    expect(step, "the occasion did not reach the expected step").toBeLessThan(limit);
    const action = listPlayerActions(state).find((item: PlayerAction) => !["travel", "wait", "rest", "rent", "depart", "read_epilogue"].includes(item.kind));
    if (!action) throw new Error(`no action on the screen ${screenFor(state)}`);
    const next = applyPlayerAction(state, playerActionChange(action, () => 0), () => 0);
    expect(next, action.kind).not.toBe(state);
    state = restore(next);
  }
  return state;
}
const depart = (state: GameState, eventId: string) => restore(applyPlayerAction(state, (current) => beginTravelEvent(current, eventId, "walk", current.revision, () => 0), () => 0));

beforeAll(() => {
  if (!getJourney("sample_trip")) throw new Error("見本の旅（sample_trip）が生成物にありません。npm run content:build -- --with-sample を実行してください。");
});

describe("the moment record of a map scene", () => {
  it("orders the steps: negative (the place's and the scene's), the scene (the observation's run from it: # at: observe), then positive", () => {
    const occasion = (parts: Occasion["parts"]): Occasion => ({ kind: "scene", cityId: "mihon", sceneId: EPISODE, eventId: EPISODE, parts, ran: [], at: null,
      started: [] });
    const keys = (parts: Occasion["parts"]) => occasionSteps(occasion(parts)).map((step) => ("scene" in step ? step.scene : `main:${step.part}`));
    expect(keys(["scene"])).toEqual([STALL, "main:scene", "smp_mihon_bookmark_gift", "smp_mihon_clock_bell"]);
  });

  it("opens the landmark's scene from its map event as its one main part, its guide and observation in it (docs/17 stages 3b, 3c-2)", () => {
    const trip = depart(cityStart("mihon"), EPISODE);
    expect(trip.activeScene?.sceneId).toBe(STALL);
    expect(trip.occasion).toMatchObject({ kind: "scene", sceneId: EPISODE, parts: ["scene"], at: STALL });
    const quiz = playUntil(trip, (state) => state.activeScene?.sceneId === EPISODE);
    expect(quiz.occasion?.ran).toEqual(["scene"]);
    // Its observation (`-> observe ->`) is a stop of the same scene.
    const observing = playUntil(quiz, (state) => state.activeScene?.call === "observe");
    expect(observing.activeScene?.sceneId).toBe(EPISODE);
    expect(observing.occasion?.ran).toEqual(["scene"]);
  });
});

describe("# then:", () => {
  it("moves right after the scene that carries it: the map scene's other steps do not run, the place's moment opens there, the time settles once", () => {
    patch(scene(STALL), { then: { move: "mihon_market" } });
    const trip = depart(cityStart("mihon"), EPISODE);
    const end = trip.travel.activeEvent!.endMinute;
    expect(trip.occasion?.then).toMatchObject({ move: "mihon_market" });
    // No scene waits at the market (`# at: place mihon_market`): its moment is free time there (docs/17 stage 3c-2).
    const moved = playUntil(trip, (state) => state.travel.currentPlaceId === "mihon_market" && !isSceneOpen(state));
    // The tower's scene (its guide among it) never ran, nor the market's map scene (its special still waits on the map).
    expect(moved.seenSceneIds).not.toContain(EPISODE);
    expect(moved.seenSceneIds).not.toContain("smp_mihon_special_b_market");
    expect(moved.travel.activeEvent).toBeNull();
    expect(moved.travel.minute).toBe(end + 4);
    // A reload resumes at the same place and the move is not paid or made again.
    expect(restore(moved)).toEqual(moved);
  });

  it("starts the epilogue scene a scene names by then:, even before the city is cleared; the game never starts it by itself", () => {
    patch(scene(STALL), { then: { scene: EPILOGUE } });
    const start = cityStart("mihon");
    expect(start.completedCityIds).not.toContain("mihon");
    const trip = depart(start, EPISODE);
    const epilogue = playUntil(trip, (state) => state.activeScene?.sceneId === EPILOGUE);
    expect(epilogue.completedCityIds).not.toContain("mihon");
    // The epilogue's moment (stage 4): Lili's farewell (the stall done) ran before it.
    expect(epilogue.occasion).toMatchObject({ kind: "scene", cityId: "mihon", started: ["smp_mihon_lili_seeoff"], at: "main:scene" });
    const read = playUntil(epilogue, (state) => state.activeScene?.sceneId !== EPILOGUE);
    // Its # on_done: clear clears the city as it ends; the save check reads the state.
    expect(read.completedCityIds).toEqual(["mihon"]);
    expect(restore(read)).toEqual(read);
  });
});

describe("the 「交際開始」 screen and the entries", () => {
  it("is a saved step of the confession scene's occasion; its 「街歩きへ」 is an action; nothing else starts while it shows", () => {
    // The screen after the accepted `# confession` map scene (its trip still running; the other confession records are left out here).
    const start = cityStart("mihon");
    const shown: GameState = { ...start, confessionStatus: "accepted", endingReached: true, doneSceneIds: [CONFESSION], seenSceneIds: [CONFESSION],
      travel: { ...start.travel, currentPlaceId: TOWER, activeEvent: { eventId: CONFESSION, placeId: TOWER, endMinute: start.travel.minute + 60 } },
      occasion: { kind: "scene", cityId: "mihon", sceneId: CONFESSION, eventId: CONFESSION, parts: ["scene"], ran: ["scene"], at: "main:scene", started: [], romanceEnding: true } };
    // Only after a `# confession` scene: the screen over another map scene's occasion is no saved state.
    expect(() => restore({ ...shown, travel: { ...shown.travel, activeEvent: { ...shown.travel.activeEvent!, eventId: EPISODE } },
      occasion: { ...shown.occasion!, sceneId: EPISODE, eventId: EPISODE } })).toThrow("時点の記録が一致しません。");
    expect(restore(shown)).toEqual(shown);
    expect(screenFor(shown)).toBe("romance_ending");
    expect(listPlayerActions(shown)).toEqual([{ kind: "romance_close" }]);
    expect(isSceneOpen(shown)).toBe(true);
    // Every entry refuses while a scene (here the screen's occasion) is open.
    expect(beginTravelEvent(shown, EPISODE, "walk", shown.revision)).toBe(shown);
    expect(openOccasion(shown, { kind: "depart" }, shown.revision)).toBe(shown);
    expect(sleepAtHotel(shown, "walk", shown.revision, null)).toBe(shown);
    expect(waitForTravel(shown, 30, shown.revision)).toBe(shown);
    expect(advanceCompletedJourneyCity(shown, shown.revision)).toBe(shown);
    const closed = closeRomanceEnding(shown, shown.revision);
    expect(closed.occasion).toBeNull();
    expect(closed.travel.activeEvent).toBeNull();
    expect(closeRomanceEnding(closed, shown.revision)).toBe(closed);
  });
});

describe("Debug: the candidate table and 「場面から始める」", () => {
  it("lists the visit's steps with their state and reasons", () => {
    const trip = depart(cityStart("mihon"), EPISODE);
    const table = occasionCandidates(trip);
    // The map scene's occasion by the scene's ID (docs/17 stage 3c-1: the map event has the scene's ID).
    expect(table.title).toBe(`場面：${EPISODE}`);
    expect(table.rows.find((row) => row.name.includes("しおり") || row.position === "-1")).toMatchObject({ status: "実行中" });
    expect(table.rows.find((row) => row.position === "+1")?.reason).toBeTruthy();
  });

  it("opens the landmark's scene and plays it with the real functions up to the scene named by from", () => {
    const state = createDebugState({ cityId: "mihon", scene: "occasion", id: TOWER, progress: "initial", affection: 0, trust: 0, spark: 0,
      roll: "positive", from: "smp_mihon_clock_gears" });
    expect(state.activeScene?.sceneId).toBe("smp_mihon_clock_gears");
    expect(state.seenSceneIds).toContain(STALL);
    expect(() => createDebugState({ cityId: "mihon", scene: "occasion", id: TOWER, progress: "initial", affection: 0, trust: 0, spark: 0,
      roll: "positive", from: "mi_milano_duomo_string" })).toThrow("場面 mi_milano_duomo_string はこの時点で始まりませんでした。");
  });

  // The item design §2.7: Debug starts a city without the earlier cities' items, and prep= plays only the city's own scenes.
  const debugAt = (change: { from?: string; prep?: string[] }) => createDebugState({ cityId: "mihon", scene: "occasion", id: TOWER, progress: "initial",
    affection: 0, trust: 0, spark: 0, roll: "positive", ...change });
  it("stops prep= on another city's scene, naming both cities", () => {
    const milan = insertedScenes().find((item) => item.cityId === "milano")!;
    expect(() => debugAt({ from: "smp_mihon_clock_gears", prep: [milan.id] }))
      .toThrow(`prep= の ${milan.id} はミラノの場面です。prep= は同じ都市（見本の街）の場面だけを流します。`);
  });

  it("names an item of another city that keeps the scene from, and suggests no other city's scene that gives it", () => {
    // A stand-in for a later city's scene that needs an earlier city's item: here the gears talk needs Milan's pick
    // (Milan's mi_milano_duomo_string gives it, but prep= plays only this city's scenes).
    const rule = scenes.find((item) => item.id === "smp_mihon_clock_gears")! as { when?: unknown };
    const before = rule.when;
    rule.when = { item: { id: "mi_milano_blue_pick", is: "held" } };
    try {
      let message = "";
      try {
        debugAt({ from: "smp_mihon_clock_gears" });
      } catch (error) {
        message = (error as Error).message;
      }
      expect(message).toBe("場面 smp_mihon_clock_gears はこの時点で始まりませんでした。偽の部品：品物「青いピック」を持っている。" +
        "ミラノの品物 mi_milano_blue_pick を持っていることが要ります（Debug は前の都市を本筋（到着・クイズ（観光地の場面。案内と観察を含む）・フィナーレと、エピローグの後に次の都市へ進む旅行編ではエピローグ）に沿って遊んでから始まるので、" +
        "デート・差し込み・道中交流でしかもらえない品物や、選択肢で渡した・使った記録はないことがあります。prep= は同じ都市の場面だけを流します）。");
      expect(message).not.toMatch(/品物をくれる場面|mi_milano_duomo_string/u);
    } finally {
      if (before === undefined) delete rule.when; else rule.when = before;
    }
  });
});
