import { afterEach, beforeAll, describe, expect, it } from "vitest";
import { scenes, tourismClues } from "../../src/content";
import { getJourney, getJourneyForCity } from "../../src/content/journeys";
import type { SceneEntry } from "../../src/content/scene-schemas";
import { validateGameState, type GameState } from "../../src/domain/game";
import { advanceOccasion, momentStepAvailability, openOccasion } from "../../src/domain/occasion";
import { screenFor } from "../../src/domain/screen";
import {
  cityEpilogueId, cityFinaleResult, cityStart, completedCity, departFromClearedCity, landmarkSceneId, openEpilogueScene, playMomentUntil, readEpilogue,
  withClues,
} from "../../src/dev/scenario-builders";
import { createDebugState, debugSceneTargets, resolveDebugLaunch } from "../../src/dev/debug-state";
import { checkDebugClues, debugClueGroups, debugClueIds, withDebugClues } from "../../src/dev/debug-edits";
import { parseDebugQuery, type DebugQuery, type DebugSettings } from "../../src/dev/debug-query";
import { occasionCandidates } from "../../src/dev/occasion-candidates";
import { loadGame, saveGame, type StorageLike } from "../../src/persistence";
import { journeyStorage } from "../../src/persistence/journey-storage";

// A quiz placed at a moment is a scene (docs/17 stage 2c-1; it was a battle's knot with # at:, 時点のクイズ, 2026-11-18): the sample
// journey's coach stop (fictional) is a `# scene` with its person, its quiz and its reasoning quiz, a turn of the city's epilogue
// (opened as its then: epilogue opens it) when its # when: holds (the clue heard at the clock tower's bell). It saves and resumes
// at every stage, goes on with the moment when it ends, and what it gives is given once. A departure's (Delhi → Agra, the sample's
// scene added there in memory) runs before the departure's own scenes and goes on to the next city.

const QUIZ = "smp_mihon_special_b_coach";
/** The city's epilogue: the scene whose `# on_done: clear` clears it (the coach stop's `# at: scene` names it). */
const EPILOGUE = cityEpilogueId("mihon")!;
const BELL = "smp_obs_mihon_coach_bell";
/**
 * The epilogue's next turn after the quiz (priority -1): Lili's see-off, whose # when: (the bookmark stall done) holds in the
 * builders' states (the stall is a scene at the clock tower's place, played on the way there; docs/17 stage 3c-2).
 */
const SEEOFF = "smp_mihon_lili_seeoff";
const restore = (state: GameState) => validateGameState(JSON.parse(JSON.stringify(state)));

class MemoryStorage implements StorageLike {
  private readonly values = new Map<string, string>();
  getItem(key: string) { return this.values.get(key) ?? null; }
  setItem(key: string, value: string) { this.values.set(key, value); }
  removeItem(key: string) { this.values.delete(key); }
}
/** Save the state as the game does and load it back: the same state comes back (same save version). */
function reload(state: GameState): GameState {
  const storage = journeyStorage(new MemoryStorage(), getJourneyForCity(state.currentCityId)!.id);
  expect(saveGame(storage, state).ok).toBe(true);
  const loaded = loadGame(storage);
  expect(loaded).toEqual({ status: "loaded", state });
  return (loaded as { state: GameState }).state;
}

const undo: (() => void)[] = [];
afterEach(() => { while (undo.length) undo.pop()!(); });
/** Change a scene of the generated list for one test (as content:build would write other tags). */
function patchScene(id: string, change: (scene: SceneEntry) => SceneEntry) {
  const list = scenes as SceneEntry[];
  const index = list.findIndex((scene) => scene.id === id);
  const before = list[index];
  list[index] = change(before);
  undo.push(() => { list[index] = before; });
}

beforeAll(() => {
  if (!getJourney("sample_trip")) throw new Error("見本の旅（sample_trip）が生成物にありません。npm run content:build -- --with-sample を実行してください。");
});

let finale: GameState;
/** The sample's city after its finale (back in free time, its epilogue still to come), with the coach stop's clue or without. */
function cleared(clue: boolean): GameState {
  finale ??= cityFinaleResult("mihon");
  const clues = finale.discoveredClueIds.filter((id) => id !== BELL);
  const free = restore({ ...finale, discoveredClueIds: clue ? [...clues, BELL] : clues });
  expect(screenFor(free)).toBe("free_time");
  expect(free.completedCityIds).toEqual([]);
  return free;
}
/**
 * The city's epilogue opened as a then: <scene> opens it (the sample's last morning and the square after the finale write
 * `# then: smp_mihon_epilogue`; occasion.ts runThen): the epilogue's own occasion, run to its moment's first stop. (It has no map
 * event, so the map's opener does not open it.)
 */
const toEpilogue = (state: GameState) => restore(advanceOccasion({ ...state, revision: state.revision + 1, occasion: {
  kind: "scene", cityId: state.currentCityId, sceneId: EPILOGUE, eventId: null, parts: ["scene"], ran: [], at: null, started: [] } }, () => 0));
/** The moment played on until the quiz scene has ended and the moment's next scene (Lili's see-off) is open. */
const pastQuiz = (state: GameState) => playMomentUntil(state, (current) => current.activeScene?.sceneId === SEEOFF);

describe("a quiz scene placed at the epilogue (the sample's coach stop)", () => {
  it("is a # scene with its person, its quiz and its reasoning quiz, at its moment", () => {
    const quiz = scenes.find((scene) => scene.id === QUIZ)!;
    expect(quiz).toMatchObject({ kind: "scene", title: "三時に出た馬車", at: [{ scene: EPILOGUE }], priority: -3, repeat: "once",
      people: ["smp_mihon_yona"], when: { clue: BELL } });
    expect(quiz.quiz?.length).toBeGreaterThan(0);
    expect(quiz.reasoning).toMatchObject({ kind: "contradiction", correctClueIds: [BELL] });
  });

  it("starts as the moment's turn when its # when: holds (the clue heard at the bell), and is passed when it does not", () => {
    const heard = toEpilogue(cleared(true));
    expect(heard.occasion).toMatchObject({ kind: "scene", cityId: "mihon", sceneId: EPILOGUE, at: QUIZ, started: [QUIZ] });
    expect(heard.activeScene?.sceneId).toBe(QUIZ);
    expect(screenFor(heard)).toBe("scene");
    // Without the clue, its # when: is false as its turn comes: the moment goes on without it (to Lili's see-off here; the
    // bookmark's scene waits for its own condition).
    const unheard = cleared(false);
    expect(momentStepAvailability(unheard, QUIZ).available).toBe(false);
    const passed = toEpilogue(unheard);
    expect(passed.activeScene?.sceneId).toBe(SEEOFF);
    expect(passed.occasion).toMatchObject({ kind: "scene", at: SEEOFF, started: [SEEOFF] });
    expect(passed.doneSceneIds).not.toContain(QUIZ);
  });

  it("saves and resumes at every stage: before it, at its question, its answer, its reasoning, and after it", () => {
    const before = cleared(true);
    reload(before);
    const started = toEpilogue(reload(before));
    reload(started);
    for (const call of ["question", "feedback", "reasoning"] as const) {
      const at = playMomentUntil(started, (state) => state.activeScene?.call === call);
      expect(at.activeScene).toMatchObject({ sceneId: QUIZ, call });
      expect(at.occasion).toMatchObject({ kind: "scene", at: QUIZ, started: [QUIZ] });
      reload(at);
    }
    // After it: the moment's next step (Lili's see-off here), as saved.
    const after = pastQuiz(started);
    expect(after.occasion).toMatchObject({ kind: "scene", at: SEEOFF, started: [QUIZ, SEEOFF] });
    expect(after.doneSceneIds).toContain(QUIZ);
    reload(after);
  });

  it("gives its head # on_done: and its choices' tags once, not on a reload; # repeat: once never runs it again", () => {
    // As content:build would write `# on_done: money +7` and the first choice's `# money: +3` (the sample writes none).
    patchScene(QUIZ, (scene) => ({ ...scene, done: { money: 7 },
      options: scene.options.map((option) => (option.id === "ask_which_three" ? { ...option, money: 3 } : option)) }));
    const before = cleared(true);
    const started = toEpilogue(before);
    const budget = started.travelBudget;
    const after = pastQuiz(reload(started));
    expect(after.travelBudget).toBe(budget + 3 + 7);
    expect(reload(after).travelBudget).toBe(budget + 10);
    // Once played, its turn is passed (repeat once): a later moment of the same kind goes on without it.
    expect(after.doneSceneIds).toEqual([...before.doneSceneIds, QUIZ]);
    const played = restore({ ...before, seenSceneIds: [...before.seenSceneIds, QUIZ], doneSceneIds: after.doneSceneIds, travelBudget: after.travelBudget });
    expect(momentStepAvailability(played, QUIZ).available).toBe(false);
    const passed = toEpilogue(played);
    expect(passed.activeScene?.sceneId).toBe(SEEOFF);
    expect(passed.occasion).toMatchObject({ at: SEEOFF, started: [SEEOFF] });
  });
});

/** The sample's coach stop scene placed at Delhi's departure before its own scenes, with no condition. */
function addDepartureQuiz() {
  const id = "zz_test_depart_quiz";
  const { when: _when, ...rest } = scenes.find((scene) => scene.id === QUIZ)!;
  const entry: SceneEntry = { ...rest, id, cityId: "delhi", at: [{ depart: "delhi" }], priority: -4 };
  (scenes as SceneEntry[]).push(entry);
  undo.push(() => { (scenes as SceneEntry[]).splice(scenes.indexOf(entry), 1); });
  return id;
}

describe("a quiz scene placed at a departure (Delhi → Agra, the sample's scene added there in memory)", () => {
  it("runs before the departure's own scenes, resumes from a save, and goes on to them and to the next city", () => {
    const id = addDepartureQuiz();
    // The epilogue read (a city is left only after its clear), then 「…へ出発」 opens the departure's moment.
    const read = completedCity("delhi");
    const departing = restore(openOccasion(read, { kind: "depart" }, read.revision, () => 0));
    const leaving = playMomentUntil(departing, (state) => state.activeScene?.sceneId === id);
    expect(leaving.currentCityId).toBe("delhi");
    expect(leaving.occasion).toMatchObject({ kind: "depart", cityId: "delhi", parts: ["depart"], at: id, started: [id] });
    // Golden Triangle's own departure scenes follow, still in Delhi; then Agra.
    const next = playMomentUntil(reload(leaving), (state) => !!state.activeScene && state.activeScene.sceneId !== id);
    expect(next.currentCityId).toBe("delhi");
    expect(next.doneSceneIds).toContain(id);
    const agra = playMomentUntil(reload(next), (state) => state.currentCityId === "agra");
    expect(agra.doneSceneIds).toContain(id);
  });
});

describe("the scenario builders with a quiz scene at a moment (3.12)", () => {
  it("do not pick up the bell's clue on their default way (its choice is not the first), so the quiz is not played there", () => {
    const done = cityFinaleResult("mihon");
    expect(done.discoveredClueIds).not.toContain(BELL);
    const ended = readEpilogue(openEpilogueScene(done));
    expect(ended.doneSceneIds).not.toContain(QUIZ);
    expect(ended.completedCityIds).toContain("mihon");
  });

  it("withClues records a clue a scene gives (once), and refuses one that only an observation finds before its scene", () => {
    const start = cityStart("mihon");
    const heard = withClues(start, [BELL, BELL]);
    expect(heard.discoveredClueIds.filter((id) => id === BELL)).toEqual([BELL]);
    expect(withClues(heard, [BELL])).toBe(heard);
    expect(withClues(start, [])).toBe(start);
    expect(start.seenSceneIds).not.toContain(landmarkSceneId("mihon_clock_tower"));
    expect(() => withClues(start, ["smp_obs_mihon_clock_tower_hands"]))
      .toThrow("手がかり「smp_obs_mihon_clock_tower_hands」は、この状態では手がかり帳に記録できません");
    expect(() => withClues(start, ["zz_no_such_clue"])).toThrow("手がかり「zz_no_such_clue」は、この状態では手がかり帳に記録できません");
    // The clue of an observation whose scene has started is kept by the save check (the observation finds it there).
    const visited = completedCity("mihon");
    expect(withClues(visited, ["smp_obs_mihon_clock_tower_hands"]).discoveredClueIds).toContain("smp_obs_mihon_clock_tower_hands");
  });

  it("readEpilogue plays the epilogue's quiz scene with the clue, and ends the journey's epilogue", () => {
    const heard = withClues(cityFinaleResult("mihon"), [BELL]);
    const opened = openEpilogueScene(heard);
    expect(opened.activeScene?.sceneId).toBe(EPILOGUE);
    expect(opened.doneSceneIds).toContain(QUIZ);
    const ended = readEpilogue(opened);
    expect(ended.completedCityIds).toContain("mihon");
    expect(ended).toMatchObject({ activeScene: null, occasion: null });
  });

  it("departFromClearedCity and cityStart play a departure's quiz scene and arrive in the next city", () => {
    const id = addDepartureQuiz();
    const arrived = departFromClearedCity(completedCity("delhi"));
    expect(arrived.currentCityId).toBe("agra");
    expect(arrived.doneSceneIds).toContain(id);
    const agra = cityStart("agra");
    expect(agra.currentCityId).toBe("agra");
    expect(agra.doneSceneIds).toContain(id);
  });
});

describe("Debug (3.10)", () => {
  it("lists the quiz scene by its ID as a scene before the epilogue, and opens it there", () => {
    // 2026-12-13 (「場面のidで始める作りに変える」): 場面の確認 lists the city's scenes by ID, each with where it starts.
    const targets = debugSceneTargets("mihon");
    expect(targets.find((target) => target.id === QUIZ)).toMatchObject({ name: "三時に出た馬車", startJa: `${EPILOGUE} の前` });
    expect(targets.find((target) => target.id === "smp_mihon_main_clock_tower_battle")?.startJa).toMatch(/^地図・/u);
    const opened = createDebugState({ cityId: "mihon", scene: QUIZ, progress: "completed", affection: 0, trust: 0, spark: 0, roll: "positive", clues: [BELL] });
    expect(opened.activeScene?.sceneId).toBe(QUIZ);
  });

  it("lists the quiz scene in the candidate table by its title, with its reason when it is passed", () => {
    const passed = occasionCandidates(toEpilogue(cleared(false)));
    expect(passed.rows).toContainEqual(expect.objectContaining({ position: "-3", name: "三時に出た馬車", status: "とばす" }));
    const running = occasionCandidates(toEpilogue(cleared(true)));
    expect(running.rows).toContainEqual(expect.objectContaining({ name: "三時に出た馬車", status: "実行中" }));
  });

  it("offers the clues a scene gives as 「手がかりを得たことにする」 and in a launch URL's clues=, and refuses the others with the reason", () => {
    expect(debugClueGroups("mihon")).toEqual([{ cityId: "mihon", nameJa: "見本の街", clues: [{ id: BELL, titleJa: tourismClues.find((clue) => clue.id === BELL)!.titleJa }] }]);
    expect(debugClueIds("milano")).toEqual([]);
    const launch = resolveDebugLaunch((parseDebugQuery(`?debug&scene=${EPILOGUE}&clues=${BELL}`) as { query: DebugQuery }).query);
    expect(launch).toMatchObject({ kind: "scene", settings: { cityId: "mihon", scene: EPILOGUE, clues: [BELL] } });
    // The epilogue opens after the quiz scene its clue lets run (the scenes before an epilogue are played as Debug opens it).
    const opened = createDebugState((launch as { settings: DebugSettings }).settings);
    expect(opened.discoveredClueIds).toContain(BELL);
    expect(opened.activeScene?.sceneId).toBe(EPILOGUE);
    expect(opened.doneSceneIds).toContain(QUIZ);
    const refusal = (search: string) => () => resolveDebugLaunch((parseDebugQuery(search) as { query: DebugQuery }).query);
    expect(refusal(`?debug&city=mihon&scene=${EPILOGUE}&clues=smp_obs_mihon_clock_tower_hands`))
      .toThrow("手がかり「smp_obs_mihon_clock_tower_hands」は場面が渡す手がかりではありません。観察で見つけてください");
    expect(refusal(`?debug&city=mihon&scene=${EPILOGUE}&clues=zz_no_such_clue`)).toThrow("手がかり「zz_no_such_clue」は登録されていません");
    expect(() => checkDebugClues("milano", [BELL])).toThrow(`手がかり「${BELL}」は${getJourneyForCity("milano")!.nameJa}の場面が渡す手がかりではありません。`);
    expect(() => withDebugClues(cityStart("milano"), [BELL])).toThrow("の場面が渡す手がかりではありません。");
  });
});
