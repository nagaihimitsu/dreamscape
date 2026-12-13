import { seedCurrentFreeTime } from "../../tests/fixtures/current-game";
import { describe, expect, it, vi } from "vitest";
import { createGame, validateGameState, type GameState } from "../domain";
import { startDate } from "../../tests/fixtures/date-scene";
import { cityStart, completedCity, playMomentUntil } from "../dev/scenario-builders";
import { isSceneOpen } from "../domain/game-state-schema";
import { advanceScene, chooseScene, continueAfterScene, sceneCanFinish, finishScene } from "../domain/scene";
import { beginTravelEvent, finishTravelEventIfComplete } from "../domain/travel-game";
import { meetScene } from "../../tests/fixtures/scene-moment";
import { zodIssues } from "../../tests/fixtures/zod-issues";
// A date in progress saved in the first save format (schemaVersion 1).
import firstFormatSave from "../../tests/fixtures/save-format-v1.json";
import {
  backupAndCreate,
  deleteSaveData,
  LEARNING_KEY,
  loadGame,
  LOCAL_WORDS_KEY,
  READ_LINES_KEY,
  parseGameState,
  sameGameState,
  SAVE_KEY,
  saveGame,
  SUPPORTED_SAVE_VERSION,
  type StorageLike,
} from "./index";

class MemoryStorage implements StorageLike {
  readonly values = new Map<string, string>();
  getItem(key: string) {
    return this.values.get(key) ?? null;
  }
  setItem(key: string, value: string) {
    this.values.set(key, value);
  }
  removeItem(key: string) {
    this.values.delete(key);
  }
}

/** Play the stall with its first choice (ask: the bookmark) to its end; the trip goes on to the tower's guide. */
function finishStall(state: GameState): GameState {
  let next = state;
  for (let step = 0; next.activeScene && !next.activeScene.frame.choices.length && !next.activeScene.frame.ended; step++)
    next = advanceScene(next, next.revision);
  next = chooseScene(next, next.activeScene!.frame.choices[0].index, next.revision);
  for (let step = 0; !sceneCanFinish(next); step++) next = advanceScene(next, next.revision);
  return finishTravelEventIfComplete(next, continueAfterScene(next, finishScene(next, next.revision), () => 0));
}

describe("local save persistence", () => {
  it("round-trips negative trust and spark without changing game progress", () => {
    const storage = new MemoryStorage();
    const state = { ...createGame(), trust: -3, spark: -2 };
    expect(saveGame(storage, state).ok).toBe(true);
    expect(loadGame(storage)).toEqual({ status: "loaded", state });
    expect(parseGameState(storage.getItem(SAVE_KEY)!)).toEqual(state);
  });

  it("distinguishes an empty slot from an unreadable save and preserves names", () => {
    const storage = new MemoryStorage();
    expect(loadGame(storage)).toEqual({ status: "empty" });
    const state = createGame("旅人", "小春");
    expect(saveGame(storage, state)).toEqual({ ok: true });
    expect(loadGame(storage)).toEqual({ status: "loaded", state });
    expect(parseGameState(storage.getItem(SAVE_KEY)!)).toEqual(state);
  });

  it.each([
    "{broken",
    "",
    "null",
    '{"schemaVersion":999}',
    JSON.stringify({ ...createGame(), travelBudget: -1 }),
    JSON.stringify({ ...createGame(), travelBudget: 1.5 }),
  ])("does not silently replace invalid data: %s", (raw) => {
    const storage = new MemoryStorage();
    storage.setItem(SAVE_KEY, raw);
    storage.setItem("unrelated.application", "keep me");
    expect(loadGame(storage)).toMatchObject({ status: "invalid", raw });
    expect(saveGame(storage, createGame()).ok).toBe(false);
    expect(storage.getItem(SAVE_KEY)).toBe(raw);
    expect(storage.getItem("unrelated.application")).toBe("keep me");
  });

  it("distinguishes a newer version, malformed data, and unavailable storage", () => {
    const storage = new MemoryStorage();
    const newer = JSON.stringify({ ...createGame(), schemaVersion: createGame().schemaVersion + 1 });
    storage.setItem(SAVE_KEY, newer);
    expect(loadGame(storage)).toMatchObject({ status: "invalid", kind: "newer", raw: newer });
    expect(saveGame(storage, createGame()).ok).toBe(false);
    expect(storage.getItem(SAVE_KEY)).toBe(newer);
    const malformed = JSON.stringify({ ...createGame(), revision: -1 });
    storage.setItem(SAVE_KEY, malformed);
    expect(loadGame(storage)).toMatchObject({ status: "invalid", kind: "corrupt", raw: malformed });
    expect(loadGame({ getItem: () => { throw new Error("unavailable"); }, setItem: () => {} }))
      .toMatchObject({ status: "invalid", kind: "storage", raw: null });
  });

  it("reports a journey-preparation draft in the game slot as unreadable, not as an old save", () => {
    const storage = new MemoryStorage();
    const draft = JSON.stringify({ kind: "journey_preparation", schemaVersion: 1, journeyId: "golden_triangle" });
    storage.setItem(SAVE_KEY, draft);
    expect(loadGame(storage)).toMatchObject({ status: "invalid", kind: "corrupt", raw: draft });
    expect(saveGame(storage, createGame()).ok).toBe(false);
    expect(storage.getItem(SAVE_KEY)).toBe(draft);
  });

  it.each([
    ["the first", JSON.stringify({ ...firstFormatSave, activeDate: {
      ...firstFormatSave.activeDate, storyHash: "not-a-published-script",
    } })],
    ["the previous", JSON.stringify({ ...createGame(), schemaVersion: createGame().schemaVersion - 1 })],
  ])("keeps a save in %s older format without migrating or overwriting it", (_label, raw) => {
    const storage = new MemoryStorage();
    storage.setItem(SAVE_KEY, raw);
    const loaded = loadGame(storage);
    expect(loaded).toMatchObject({ status: "invalid", kind: "legacy", raw });
    expect(loaded.status === "invalid" && loaded.message).toContain("元のデータは残っています");
    expect(saveGame(storage, createGame()).ok).toBe(false);
    expect(storage.getItem(SAVE_KEY)).toBe(raw);
  });

  it("does not resume or overwrite a current-format date with a different story fingerprint", () => {
    const storage = new MemoryStorage();
    // A date: a scene the map starts (docs/17 stage 4b).
    const started = startDate(seedCurrentFreeTime(createGame()), "mi_milano_cafe_01");
    expect(started.activeScene?.sceneId).toBe("mi_milano_cafe_01");
    const raw = JSON.stringify({ ...started, activeScene: { ...started.activeScene, storyHash: "different-story" } });
    storage.setItem(SAVE_KEY, raw);
    expect(loadGame(storage)).toMatchObject({ status: "invalid", kind: "corrupt", raw });
    expect(saveGame(storage, createGame()).ok).toBe(false);
    expect(storage.getItem(SAVE_KEY)).toBe(raw);
  });

  it("does not replace a newer tab's save while backing up a recovery snapshot", () => {
    const storage = new MemoryStorage();
    storage.setItem(SAVE_KEY, "initial invalid save");
    const original = storage.getItem(SAVE_KEY);
    storage.setItem(SAVE_KEY, "updated in another tab");
    expect(backupAndCreate(storage, createGame(), original).ok).toBe(false);
    expect(storage.getItem(SAVE_KEY)).toBe("updated in another tab");
    expect([...storage.values.keys()].filter((key) => key.startsWith(`${SAVE_KEY}.backup.`))).toHaveLength(0);
  });

  it("backs up the exact raw save before explicit recovery, without touching unrelated data", () => {
    const storage = new MemoryStorage();
    const raw = '{"schemaVersion":2,"precious":"original data"}';
    storage.setItem(SAVE_KEY, raw);
    storage.setItem("another-game", "untouched");
    const replacement = createGame();
    expect(backupAndCreate(storage, replacement)).toEqual({ ok: true });
    expect(loadGame(storage)).toEqual({ status: "loaded", state: replacement });
    const backups = [...storage.values.entries()].filter(([key]) =>
      key.startsWith(`${SAVE_KEY}.backup.`),
    );
    expect(backups).toHaveLength(1);
    expect(backups[0]?.[1]).toBe(raw);
    expect(storage.getItem("another-game")).toBe("untouched");
  });

  it("keeps both backups if recoveries share the same timestamp", () => {
    const now = vi.spyOn(Date, "now").mockReturnValue(123);
    try {
      const storage = new MemoryStorage();
      storage.setItem(SAVE_KEY, "first original");
      expect(backupAndCreate(storage, createGame()).ok).toBe(true);
      storage.setItem(SAVE_KEY, "second original");
      expect(backupAndCreate(storage, createGame()).ok).toBe(true);
      expect(storage.getItem(`${SAVE_KEY}.backup.123`)).toBe("first original");
      expect(storage.getItem(`${SAVE_KEY}.backup.123.1`)).toBe(
        "second original",
      );
    } finally {
      now.mockRestore();
    }
  });

  it("does not replace the active slot if the backup cannot be written", () => {
    const storage = new MemoryStorage();
    storage.setItem(SAVE_KEY, "original");
    const blocked: StorageLike = {
      getItem: (key) => storage.getItem(key),
      setItem: () => {
        throw new Error("quota exceeded");
      },
    };
    expect(backupAndCreate(blocked, createGame()).ok).toBe(false);
    expect(storage.getItem(SAVE_KEY)).toBe("original");
  });

  it("reports read permission errors without throwing or writing", () => {
    const setItem = vi.fn();
    const storage: StorageLike = {
      getItem: () => {
        throw new Error("access denied");
      },
      setItem,
    };
    expect(loadGame(storage)).toMatchObject({ status: "invalid", raw: null });
    expect(saveGame(storage, createGame()).ok).toBe(false);
    expect(backupAndCreate(storage, createGame()).ok).toBe(false);
    expect(setItem).not.toHaveBeenCalled();
  });

  it("reports a failed save and leaves the previous snapshot intact", () => {
    const storage = new MemoryStorage();
    const previous = createGame();
    saveGame(storage, previous);
    const blocked: StorageLike = {
      getItem: (key) => storage.getItem(key),
      setItem: () => {
        throw new Error("quota exceeded");
      },
    };
    expect(
      saveGame(blocked, seedCurrentFreeTime(previous), previous),
    ).toMatchObject({
      ok: false,
      message: expect.stringContaining("空き容量"),
    });
    expect(loadGame(storage)).toEqual({ status: "loaded", state: previous });
  });
});

describe("save format v44 (docs/07: one format per version, no migration)", () => {
  // A save as v13 wrote it: the same shape plus the completedChapters record v14 removed.
  const v13Save = () => JSON.stringify({ ...createGame(), schemaVersion: 13, completedChapters: ["milano"] });

  it("is the version every new game is written in", () => {
    expect(SUPPORTED_SAVE_VERSION).toBe(44);
    expect(createGame().schemaVersion).toBe(44);
  });

  it("round-trips a v44 save with a date in progress", () => {
    const storage = new MemoryStorage();
    const state = startDate(seedCurrentFreeTime(createGame("旅人", "小春")), "mi_milano_cafe_01");
    expect(state.activeScene?.sceneId).toBe("mi_milano_cafe_01");
    expect(saveGame(storage, state)).toEqual({ ok: true });
    expect(JSON.parse(storage.getItem(SAVE_KEY)!)).toMatchObject({ schemaVersion: 44 });
    expect(loadGame(storage)).toEqual({ status: "loaded", state });
  });

  it("writes today's route of v21 (the night screen's map): empty in a new game, the places moved to today, and required", () => {
    const fresh = createGame();
    expect(fresh.travel.todayPlaceIds).toEqual([]);
    // The Duomo's episode walked to from the hotel: the route has the Duomo, and resumes with it.
    const moved = finishTravelEventIfComplete(fresh, beginTravelEvent(fresh, "mi_milano_duomo_01", "walk", fresh.revision));
    expect(moved.travel.currentPlaceId).not.toBe(fresh.travel.currentPlaceId);
    expect(moved.travel.todayPlaceIds).toEqual([moved.travel.currentPlaceId]);
    const storage = new MemoryStorage();
    expect(saveGame(storage, moved)).toEqual({ ok: true });
    expect(JSON.parse(storage.getItem(SAVE_KEY)!)).toMatchObject({ schemaVersion: 44, travel: { todayPlaceIds: moved.travel.todayPlaceIds } });
    expect(loadGame(storage)).toEqual({ status: "loaded", state: moved });
    // A place of another city, or the same place twice in a row: refused.
    const route = (todayPlaceIds: string[]) => ({ ...fresh, travel: { ...fresh.travel, todayPlaceIds } });
    const there = moved.travel.currentPlaceId;
    expect(() => validateGameState(route(["delhi_red_fort"]))).toThrow("今日の行き先の記録が一致しません。");
    expect(() => validateGameState(route([there, there]))).toThrow("今日の行き先の記録が一致しません。");
    expect(validateGameState(route([there, fresh.travel.hotelPlaceId]))).toEqual(route([there, fresh.travel.hotelPlaceId]));
    // A save of this version without the field: not an old version, unreadable, kept as it is.
    const { todayPlaceIds: _today, ...olderTravel } = fresh.travel;
    const raw = JSON.stringify({ ...fresh, travel: olderTravel });
    const slot = new MemoryStorage();
    slot.setItem(SAVE_KEY, raw);
    expect(loadGame(slot)).toMatchObject({ status: "invalid", kind: "corrupt", raw });
    expect(slot.getItem(SAVE_KEY)).toBe(raw);
  });

  it("round-trips the condition records written in play, and keeps a save of this version without them as unreadable and untouched", () => {
    /** The encounter met at its moment (Nora and Tino after their landmark's battle) and played with one option to its end; its moment goes on. */
    const play = (initial: GameState, sceneId: string, optionId: string) => {
      let state = meetScene(initial, sceneId);
      for (let step = 0; state.activeScene; step++) {
        expect(step, `${sceneId}/${optionId}`).toBeLessThan(100);
        const active = state.activeScene;
        const choice = active.frame.choices.find((item) => item.optionId === optionId);
        state = choice ? chooseScene(state, choice.index, state.revision)
          : sceneCanFinish(state) ? continueAfterScene(state, finishScene(state, state.revision), () => 0) : advanceScene(state, state.revision);
      }
      return state;
    };
    // Milan from its start (each landmark's quiz is a scene, seen and done before the scenes after it: docs/17 stage 2c-2); the
    // Duomo's string put off, then taken (seen once, completed), the pick given at the Castello (its use names the encounter and
    // option), and tram rides counted.
    let state = play(play(play(cityStart("milano"), "mi_milano_duomo_string", "leave"), "mi_milano_duomo_string", "case"), "mi_milano_castello_pick", "give");
    expect(state.seenSceneIds).toEqual(["mi_milano_duomo_01", "mi_milano_duomo_string", "mi_milano_castello_01", "mi_milano_castello_pick"]);
    expect(state.doneSceneIds).toEqual(["mi_milano_duomo_01", "mi_milano_duomo_string", "mi_milano_castello_01", "mi_milano_castello_pick"]);
    expect(state.itemUses).toEqual({ mi_milano_blue_pick: { sceneId: "mi_milano_castello_pick", optionId: "give" } });
    state = { ...state, travel: { ...state.travel, rideCounts: { tram: 2 } } };
    const storage = new MemoryStorage();
    expect(saveGame(storage, state)).toEqual({ ok: true });
    expect(JSON.parse(storage.getItem(SAVE_KEY)!)).toMatchObject({ schemaVersion: 44, seenSceneIds: state.seenSceneIds,
      itemUses: state.itemUses, travel: { rideCounts: { tram: 2 } } });
    expect(loadGame(storage)).toEqual({ status: "loaded", state });
    // The shape development builds of v14 wrote before these records, with this version's number: not an old version, unreadable, kept as it is.
    const { seenSceneIds: _seen, itemUses: _uses, ...older } = state;
    const { rideCounts: _rides, ...olderTravel } = state.travel;
    const raw = JSON.stringify({ ...older, travel: olderTravel });
    const slot = new MemoryStorage();
    slot.setItem(SAVE_KEY, raw);
    expect(loadGame(slot)).toMatchObject({ status: "invalid", kind: "corrupt", raw });
    expect(saveGame(slot, createGame()).ok).toBe(false);
    expect(slot.getItem(SAVE_KEY)).toBe(raw);
  });

  it("holds only declared flags in the story state (stage 3a), no lines, and an encounter's moment matching its slot", () => {
    const fresh = createGame();
    expect(fresh.storyProgress).toEqual({ lines: {}, flags: [] });
    expect(fresh.travel.temporaryFlags).toEqual([]);
    expect(validateGameState(JSON.parse(JSON.stringify(fresh)))).toEqual(fresh);
    const story = (storyProgress: unknown) => ({ ...fresh, storyProgress });
    expect(() => validateGameState(story({ lines: { smp_mihon_lili_line: "met" }, flags: [] }))).toThrow("物語の進行の記録が一致しません。");
    expect(() => validateGameState(story({ lines: {}, flags: ["smp_mihon_lili_drawing_talk"] }))).toThrow("物語の進行の記録が一致しません。");
    expect(() => validateGameState({ ...fresh, travel: { ...fresh.travel, temporaryFlags: ["smp_mihon_lili_just_met"] } }))
      .toThrow("この都市での物語の印の記録が一致しません。");
    // Malformed shapes are refused by the schema itself (pinned to its issues), before the emptiness rule above.
    for (const [shape, issue] of [
      [undefined, { code: "invalid_type", path: ["storyProgress"] }],
      [{ lines: {} }, { code: "invalid_type", path: ["storyProgress", "flags"] }],
      [{ lines: {}, flags: [], steps: {} }, { code: "unrecognized_keys", path: ["storyProgress"], keys: ["steps"] }],
      [{ lines: { a: "Bad" }, flags: [] }, { code: "invalid_format", path: ["storyProgress", "lines", "a"] }],
      [{ lines: { Bad: "a" }, flags: [] }, { code: "invalid_key", path: ["storyProgress", "lines", "Bad"] }],
      [{ lines: {}, flags: ["a", "a"] }, { code: "custom", path: ["storyProgress", "flags"] }],
      [{ lines: {}, flags: [""] }, { code: "too_small", path: ["storyProgress", "flags", 0] }],
    ] as const)
      expect(() => validateGameState(story(shape)), JSON.stringify(shape)).toThrow(zodIssues(issue));
    // An encounter in progress belongs to the moment record (stage 3b): started in it, at its landmark's map scene, its
    // current step (or, met while observing, from the observation of the landmark's scene: the Galleria's wish; docs/17 stages 3b, 3c-2).
    const meeting = meetScene(completedCity("milano"), "mi_milano_galleria_fortune");
    expect(meeting.occasion).toMatchObject({ kind: "scene", sceneId: "mi_milano_galleria_01", at: "main:scene", started: ["mi_milano_galleria_fortune"] });
    expect(validateGameState(JSON.parse(JSON.stringify(meeting)))).toEqual(meeting);
    const moment = (fields: object) => ({ ...meeting, occasion: { ...meeting.occasion!, ...fields } });
    // No moment at all: the shape of the removed free-time start (the map event still runs: the travel record refuses it first).
    expect(() => validateGameState({ ...meeting, occasion: null })).toThrow("旅行の時間枠と進行中の場面が一致しません。");
    expect(() => validateGameState(moment({ started: [] }))).toThrow("場面の時点の記録が一致しません。");
    expect(() => validateGameState(moment({ sceneId: "mi_milano_duomo_01" }))).toThrow(/一致しません。/u);
    // A step the scene occasion does not have: the occasion's own record refuses it first.
    expect(() => validateGameState(moment({ at: "main:sleep" }))).toThrow("時点の記録が一致しません。元のデータは保管されています。");
    // The record's shape is strict: refused by the schema before the moment check.
    expect(() => validateGameState(moment({ detour: { eventId: "mi_milano_duomo_01" } })))
      .toThrow(zodIssues({ code: "unrecognized_keys", path: ["occasion"], keys: ["detour"] }));
  });

  it("saves and resumes the sample tower's encounters before and after its main part when the event, quiz scene and encounter match", () => {
    const resumed = (state: GameState) => {
      const storage = new MemoryStorage();
      expect(saveGame(storage, state).ok).toBe(true);
      expect(loadGame(storage)).toEqual({ status: "loaded", state });
    };
    // Before the main part (priority -1): the occasion of the trip to the tower's episode, with the map event still running.
    const stall = meetScene(cityStart("mihon"), "smp_mihon_bookmark_stall");
    expect(stall.occasion).toMatchObject({ kind: "scene", eventId: "smp_mihon_main_clock_tower_battle", sceneId: "smp_mihon_main_clock_tower_battle",
      at: "smp_mihon_bookmark_stall", ran: [] });
    resumed(stall);
    const with_ = (state: GameState, fields: object) => ({ ...state, occasion: { ...state.occasion!, ...fields } });
    // Another event than the running one (the travel record refuses it first), a step not of this occasion, another part.
    expect(() => validateGameState(with_(stall, { eventId: "smp_mihon_special_b_market" }))).toThrow("旅行の時間枠と進行中の場面が一致しません。");
    expect(() => validateGameState(with_(stall, { at: "main:scene" }))).toThrow("場面の時点の記録が一致しません。");
    expect(() => validateGameState(with_(stall, { ran: ["sleep"] }))).toThrow(/一致しません。/u);
    // After the main part (priority +1): the tower's quiz scene played, this encounter the occasion's step.
    // The occasion goes on from the stall to the tower's scene and the scenes after it (docs/17 stage 3c-2): met as it comes.
    const gift = playMomentUntil(finishStall(stall), (current) => current.activeScene?.sceneId === "smp_mihon_bookmark_gift" || !isSceneOpen(current));
    expect(gift.occasion).toMatchObject({ at: "smp_mihon_bookmark_gift" });
    expect(gift.occasion?.ran).toContain("scene");
    resumed(gift);
    expect(() => validateGameState(with_(gift, { started: ["smp_mihon_bookmark_stall"] }))).toThrow("場面の時点の記録が一致しません。");
    expect(() => validateGameState(with_(gift, { at: "smp_mihon_bookmark_stall" }))).toThrow("場面の時点の記録が一致しません。");
  });

  it("writes the tour records of v18 (tour stage 2a): empty in a new game, and required", () => {
    // The tour booked or running and the tours finished (src/persistence/tour-save.test.ts plays them through save and load).
    const fresh = createGame();
    expect(fresh.tour).toBeNull();
    expect(fresh.completedTourIds).toEqual([]);
    const storage = new MemoryStorage();
    expect(saveGame(storage, fresh)).toEqual({ ok: true });
    expect(JSON.parse(storage.getItem(SAVE_KEY)!)).toMatchObject({ schemaVersion: 44, tour: null, completedTourIds: [] });
    expect(loadGame(storage)).toEqual({ status: "loaded", state: fresh });
    // A record of the wrong shape, or of a tour no content has, is refused.
    expect(() => validateGameState({ ...fresh, tour: { status: "planned", tourId: "milano_tour_none", offerId: "web", pricePaid: 0, bookedDay: 1 } }))
      .toThrow(/"path": \[\s*"tour",\s*"status"\s*\]|"tour"/u);
    expect(() => validateGameState({ ...fresh, tour: { status: "booked", tourId: "milano_tour_none", offerId: "web", pricePaid: 0, bookedDay: 1 } }))
      .toThrow("ツアーの記録が一致しません。");
    expect(() => validateGameState({ ...fresh, completedTourIds: ["milano_tour_none"] })).toThrow("ツアーの記録が一致しません。");
    // A save of this version without the fields: not an old version, unreadable, kept as it is.
    const { tour: _tour, completedTourIds: _finished, ...older } = fresh;
    const raw = JSON.stringify(older);
    const slot = new MemoryStorage();
    slot.setItem(SAVE_KEY, raw);
    expect(loadGame(slot)).toMatchObject({ status: "invalid", kind: "corrupt", raw });
    expect(saveGame(slot, createGame()).ok).toBe(false);
    expect(slot.getItem(SAVE_KEY)).toBe(raw);
  });

  it("writes 旅の図鑑, an optional field of v23: empty in a new game, kept through save and load, absent in an older save", () => {
    // The terms the lines' # term: named: the sample's fictional 三時パン (src/domain/glossary.ts holds the recording rule).
    const fresh = createGame();
    expect(fresh.glossary).toEqual([]);
    const state: GameState = { ...cityStart("mihon"), glossary: ["smp_term_mihon_sanji_pan"] };
    const storage = new MemoryStorage();
    expect(saveGame(storage, state)).toEqual({ ok: true });
    expect(JSON.parse(storage.getItem(SAVE_KEY)!)).toMatchObject({ schemaVersion: 44, glossary: ["smp_term_mihon_sanji_pan"] });
    expect(loadGame(storage)).toEqual({ status: "loaded", state });
    // A save of this version written before 旅の図鑑 (no field): it loads, with nothing met, and saves again as it is.
    const { glossary: _glossary, ...older } = cityStart("mihon");
    const slot = new MemoryStorage();
    slot.setItem(SAVE_KEY, JSON.stringify(older));
    expect(loadGame(slot)).toEqual({ status: "loaded", state: older });
    // A term this build does not have (gone from the content): unreadable, kept as it is, never overwritten.
    const lost = JSON.stringify({ ...state, glossary: ["smp_term_gone"] });
    const lostSlot = new MemoryStorage();
    lostSlot.setItem(SAVE_KEY, lost);
    expect(loadGame(lostSlot)).toMatchObject({ status: "invalid", kind: "corrupt", raw: lost });
    expect(saveGame(lostSlot, state).ok).toBe(false);
    expect(lostSlot.getItem(SAVE_KEY)).toBe(lost);
  });

  it("writes 旅の展示室, an optional field of v44: empty in a new game, kept through save and load, absent in an older save", () => {
    // The exhibits the lines' # exhibit: showed: the sample's fictional door stone (src/domain/exhibits.ts holds the recording rule).
    expect(createGame().exhibits).toEqual([]);
    const state: GameState = { ...cityStart("mihon"), exhibits: ["smp_exhibit_mihon_door_stone"] };
    const storage = new MemoryStorage();
    expect(saveGame(storage, state)).toEqual({ ok: true });
    expect(JSON.parse(storage.getItem(SAVE_KEY)!)).toMatchObject({ schemaVersion: 44, exhibits: ["smp_exhibit_mihon_door_stone"] });
    expect(loadGame(storage)).toEqual({ status: "loaded", state });
    // A save of this version written before 旅の展示室 (no field): it loads, with nothing met.
    const { exhibits: _exhibits, ...older } = cityStart("mihon");
    const slot = new MemoryStorage();
    slot.setItem(SAVE_KEY, JSON.stringify(older));
    expect(loadGame(slot)).toEqual({ status: "loaded", state: older });
    // An exhibit this build does not have (gone from the content): unreadable, kept as it is, never overwritten.
    const lost = JSON.stringify({ ...state, exhibits: ["smp_exhibit_gone"] });
    const lostSlot = new MemoryStorage();
    lostSlot.setItem(SAVE_KEY, lost);
    expect(loadGame(lostSlot)).toMatchObject({ status: "invalid", kind: "corrupt", raw: lost });
    expect(saveGame(lostSlot, state).ok).toBe(false);
    expect(lostSlot.getItem(SAVE_KEY)).toBe(lost);
  });

  it("writes the reading of the player's name, an optional field of v23: kept through save and load, absent in an older save, kana only", () => {
    // The reading captured as the name was typed (2026-11-17; the Jaipur mehndi draws a kanji name in Latin letters from it).
    const state = createGame("太一", "あゆみ", { journeyId: "golden_triangle", playerNameReading: "たいち" });
    const storage = new MemoryStorage();
    expect(saveGame(storage, state)).toEqual({ ok: true });
    expect(JSON.parse(storage.getItem(SAVE_KEY)!)).toMatchObject({ schemaVersion: 44, playerNameReading: "たいち" });
    expect(loadGame(storage)).toEqual({ status: "loaded", state });
    // A save of this version written before the field (or without a reading): it loads, and saves again as it is.
    const { playerNameReading: _reading, ...older } = state;
    const slot = new MemoryStorage();
    slot.setItem(SAVE_KEY, JSON.stringify(older));
    expect(loadGame(slot)).toEqual({ status: "loaded", state: older });
    // A reading not in kana (or blank) never comes from the game: unreadable, kept as it is, never overwritten.
    for (const reading of ["Taichi", "太一", " ", ""]) {
      const raw = JSON.stringify({ ...state, playerNameReading: reading });
      const bad = new MemoryStorage();
      bad.setItem(SAVE_KEY, raw);
      expect(loadGame(bad)).toMatchObject({ status: "invalid", kind: "corrupt", raw });
      expect(saveGame(bad, state).ok).toBe(false);
      expect(bad.getItem(SAVE_KEY)).toBe(raw);
    }
  });

  it("writes the album of v22: empty in a new game, kept through save and load, and required", () => {
    // The photos the lines' # photo: took: the sample's album illustrations (src/domain/album.ts holds the recording
    // rule and what an album may name).
    const fresh = createGame();
    expect(fresh.album).toEqual([]);
    const photo = { imageId: "smp_album_market", cityId: "mihon", day: 1, minute: 600, placeId: "mihon_market", storyId: "smp_mihon_market_guide" };
    const state: GameState = { ...cityStart("mihon"), album: [photo, { ...photo, imageId: "smp_album_clock_tower", caption: "三時のまま",
      placeId: "mihon_clock_tower", storyId: "smp_mihon_date_tower_square" }] };
    const storage = new MemoryStorage();
    expect(saveGame(storage, state)).toEqual({ ok: true });
    expect(JSON.parse(storage.getItem(SAVE_KEY)!)).toMatchObject({ schemaVersion: 44, album: state.album });
    expect(loadGame(storage)).toEqual({ status: "loaded", state });
    // A photo this build cannot show (its image gone from the content): unreadable, kept as it is, never overwritten.
    const lost = JSON.stringify({ ...state, album: [{ ...photo, imageId: "smp_album_gone" }] });
    const lostSlot = new MemoryStorage();
    lostSlot.setItem(SAVE_KEY, lost);
    expect(loadGame(lostSlot)).toMatchObject({ status: "invalid", kind: "corrupt", raw: lost });
    expect(saveGame(lostSlot, state).ok).toBe(false);
    expect(lostSlot.getItem(SAVE_KEY)).toBe(lost);
    // A save of this version without the field: not an old version, unreadable, kept as it is.
    const { album: _album, ...older } = fresh;
    const raw = JSON.stringify(older);
    const slot = new MemoryStorage();
    slot.setItem(SAVE_KEY, raw);
    expect(loadGame(slot)).toMatchObject({ status: "invalid", kind: "corrupt", raw });
    expect(saveGame(slot, createGame()).ok).toBe(false);
    expect(slot.getItem(SAVE_KEY)).toBe(raw);
  });

  it("reports a v13 save as an identified old version, never migrates, overwrites or deletes it", () => {
    const storage = new MemoryStorage();
    const raw = v13Save();
    storage.setItem(SAVE_KEY, raw);
    expect(loadGame(storage)).toEqual({
      status: "invalid", kind: "legacy", raw,
      message: "保存データの形式はバージョン13です。現在のバージョンでは読み込めません。データの破損によって読み込めない場合もあります。元のデータは残っています。",
    });
    expect(saveGame(storage, createGame()).ok).toBe(false);
    expect(storage.getItem(SAVE_KEY)).toBe(raw);
    // Starting over is an explicit choice that keeps the old save as a backup.
    expect(backupAndCreate(storage, createGame(), raw)).toEqual({ ok: true });
    const backups = [...storage.values.entries()].filter(([key]) => key.startsWith(`${SAVE_KEY}.backup.`));
    expect(backups.map(([, value]) => value)).toEqual([raw]);
  });

  it("reports a v14 to v43 save of any journey as an identified old version and keeps it byte-identical", () => {
    // v15 switched the Golden Triangle's in-city transport (modes, routes, the Agra inn); v16 is the unified events' stage 3
    // (place files, tag effects, the dates' Ink turn); v17 is stage 5 (a battle as one flow: its Ink turns and the choices it
    // applied); v18 is the tour (its records filled, Fatehpur Sikri reached only on a tour); v19 is one battle form only (the
    // battle in progress has no scene name); v20 is a tour's leg moments (a running tour at a leg, its narration and the
    // occasion's tour step); v21 is today's route (the night screen's map); v22 is the album (the photos the lines' # photo:
    // took); v23 is today's headlines (the episodes completed today); v24 has no AP cap (no pending AP); v25 has no AP at all;
    // v26 has no English level and no English note's records (docs/16 stage 4b); v27 names a scene by its knot's name (docs/16
    // stage 4c-3: the album's and a running encounter's address); v28 has no catalog encounter (its quiz, lottery and rewards;
    // docs/17 stage 1); v29 names a scene's records as scenes (activeScene, seenSceneIds, doneSceneIds; docs/17 stage 1-2b);
    // v30 has no arrival or tour leg of their own (the city-name logo is the arrival's moment's mark; docs/17 stage 1-3); v31 to
    // v38 are docs/17 stage 2 (a scene's quizzes, counts and then: <scene>, the 話, the moment quizzes as scenes, the landmarks'
    // quizzes and the finale as scenes, the epilogue as a scene, no battle kind or quiz records); v39 is a scene's observation
    // (docs/17 stage 3a: the observe call and the observing scene); v40 has no visit parts of their own (stage 3b: no activeTourism, no
    // read guides; a visit runs the landmark's scene); v41 has no episode block of its own (stage 3c-1: no completed episodes, a map
    // event's ID is its scene's); v42 has no visit (stage 3c-2: no visited landmarks; a map event opens its scene's moment); v43 has a
    // confession, its reaction tickets and the counted dates in the scenes (stage 4a); v44 has no date of its own (stage 4b-2: no
    // running date, played dates, unlocked events or recovery records; a date is a scene the map starts): a v14 to v43 save of every
    // journey is old now (not migrated).
    for (const [journeyId, version] of [["milano", 14], ["golden_triangle", 14], ["milano", 15], ["golden_triangle", 15],
      ["milano", 16], ["golden_triangle", 16], ["milano", 17], ["golden_triangle", 17], ["milano", 18], ["golden_triangle", 18],
      ["milano", 19], ["golden_triangle", 19], ["milano", 20], ["golden_triangle", 20], ["milano", 21], ["golden_triangle", 21],
      ["milano", 22], ["golden_triangle", 22], ["milano", 23], ["golden_triangle", 23], ["milano", 24], ["golden_triangle", 24],
      ["milano", 25], ["golden_triangle", 25], ["milano", 26], ["golden_triangle", 26], ["milano", 27], ["golden_triangle", 27],
      ["milano", 28], ["golden_triangle", 28], ["milano", 29], ["golden_triangle", 29], ["milano", 30], ["golden_triangle", 30],
      ["milano", 31], ["golden_triangle", 31], ["milano", 32], ["golden_triangle", 32], ["milano", 33], ["golden_triangle", 33],
      ["milano", 34], ["golden_triangle", 34], ["milano", 35], ["golden_triangle", 35], ["milano", 36], ["golden_triangle", 36],
      ["milano", 37], ["golden_triangle", 37], ["milano", 38], ["golden_triangle", 38], ["milano", 39], ["golden_triangle", 39],
      ["milano", 40], ["golden_triangle", 40], ["milano", 41], ["golden_triangle", 41], ["milano", 42], ["golden_triangle", 42],
      ["milano", 43], ["golden_triangle", 43]] as const) {
      const storage = new MemoryStorage();
      const raw = JSON.stringify({ ...createGame(undefined, undefined, { journeyId }), schemaVersion: version });
      storage.setItem(SAVE_KEY, raw);
      expect(loadGame(storage)).toEqual({
        status: "invalid", kind: "legacy", raw,
        message: `保存データの形式はバージョン${version}です。現在のバージョンでは読み込めません。データの破損によって読み込めない場合もあります。元のデータは残っています。`,
      });
      expect(saveGame(storage, createGame()).ok).toBe(false);
      expect(storage.getItem(SAVE_KEY)).toBe(raw);
    }
  });

  it("leaves an unknown newer version (v45) unchanged", () => {
    const storage = new MemoryStorage();
    const raw = JSON.stringify({ ...createGame(), schemaVersion: 45 });
    storage.setItem(SAVE_KEY, raw);
    expect(loadGame(storage)).toMatchObject({ status: "invalid", kind: "newer", raw });
    expect(saveGame(storage, createGame()).ok).toBe(false);
    expect(storage.getItem(SAVE_KEY)).toBe(raw);
  });
});

describe("multiple tabs sharing a save slot", () => {
  it("protects a newly created save when another tab started from an empty slot", () => {
    const storage = new MemoryStorage();
    const otherTab = createGame("先に保存", "あゆみ");
    const pending = { ...createGame("未保存", "あゆみ"), revision: 1 };
    expect(saveGame(storage, otherTab, null)).toEqual({ ok: true });
    expect(saveGame(storage, pending, null).ok).toBe(false);
    expect(loadGame(storage)).toEqual({ status: "loaded", state: otherTab });
  });

  it("rejects an older manual save after a newer one", () => {
    const storage = new MemoryStorage();
    const menu = seedCurrentFreeTime(createGame());
    saveGame(storage, menu);
    const started = startDate(menu, "mi_milano_cafe_01");
    expect(saveGame(storage, started, menu)).toEqual({ ok: true });
    expect(saveGame(storage, menu)).toMatchObject({
      ok: false,
      message: expect.stringContaining("ロード"),
    });
    expect(loadGame(storage)).toEqual({ status: "loaded", state: started });
  });

  it("rejects conflicting choices at the same revision and retains the first branch", () => {
    const storage = new MemoryStorage();
    let choice = startDate(seedCurrentFreeTime(createGame()), "mi_milano_cafe_01");
    while (!choice.activeScene!.frame.choices.length)
      choice = advanceScene(choice, choice.revision);
    saveGame(storage, choice);
    const first = chooseScene(choice, choice.activeScene!.frame.choices[0].index, choice.revision);
    const second = chooseScene(choice, choice.activeScene!.frame.choices[1].index, choice.revision);
    expect(first.revision).toBe(second.revision);
    expect(saveGame(storage, first, choice)).toEqual({ ok: true });
    expect(saveGame(storage, second, choice).ok).toBe(false);
    expect(saveGame(storage, second).ok).toBe(false);
    expect(loadGame(storage)).toEqual({ status: "loaded", state: first });
  });

  it("rejects a higher-revision branch whose expected prior snapshot is stale", () => {
    const storage = new MemoryStorage();
    const menu = seedCurrentFreeTime(createGame());
    saveGame(storage, menu);
    const first = startDate(menu, "mi_milano_cafe_01");
    const staleNext = advanceScene(first, first.revision);
    saveGame(storage, first, menu);
    expect(saveGame(storage, staleNext, menu).ok).toBe(false);
    expect(loadGame(storage)).toEqual({ status: "loaded", state: first });
  });

  it("allows unchanged manual saves and repeated identical commits", () => {
    const storage = new MemoryStorage();
    const initial = createGame();
    saveGame(storage, initial);
    const completed = seedCurrentFreeTime(initial);
    expect(saveGame(storage, completed, initial)).toEqual({ ok: true });
    expect(saveGame(storage, completed)).toEqual({ ok: true });
    expect(saveGame(storage, completed, initial)).toEqual({ ok: true });
    expect(loadGame(storage)).toEqual({ status: "loaded", state: completed });
  });

  it("still compares by content when the slot holds this tab's snapshot written in another layout", () => {
    const storage = new MemoryStorage();
    const initial = createGame();
    expect(saveGame(storage, initial)).toEqual({ ok: true });
    // The same game as another writer might lay it out: equal by content, not by text.
    storage.setItem(SAVE_KEY, JSON.stringify(JSON.parse(storage.getItem(SAVE_KEY)!), null, 2));
    const completed = seedCurrentFreeTime(initial);
    expect(saveGame(storage, completed, initial)).toEqual({ ok: true });
    expect(loadGame(storage)).toEqual({ status: "loaded", state: completed });
  });

  it("notices another tab's newer save that replaced this tab's own, even right after this tab saved", () => {
    const storage = new MemoryStorage();
    const menu = seedCurrentFreeTime(createGame());
    expect(saveGame(storage, menu)).toEqual({ ok: true });
    const otherTab = startDate(menu, "mi_milano_cafe_01");
    storage.setItem(SAVE_KEY, JSON.stringify(otherTab));
    const mine = { ...menu, revision: otherTab.revision + 1 };
    expect(saveGame(storage, mine, menu)).toMatchObject({ ok: false, message: expect.stringContaining("別のタブ") });
    expect(loadGame(storage)).toEqual({ status: "loaded", state: otherTab });
  });

  it("keeps protecting an unreadable slot that replaced this tab's own save", () => {
    const storage = new MemoryStorage();
    const initial = createGame();
    expect(saveGame(storage, initial)).toEqual({ ok: true });
    storage.setItem(SAVE_KEY, "{broken");
    expect(saveGame(storage, seedCurrentFreeTime(initial), initial)).toMatchObject({ ok: false });
    expect(storage.getItem(SAVE_KEY)).toBe("{broken");
  });

  it("does not silently recreate a slot removed since the previous snapshot", () => {
    const storage = new MemoryStorage();
    const initial = createGame();
    expect(saveGame(storage, seedCurrentFreeTime(initial), initial).ok).toBe(
      false,
    );
    expect(loadGame(storage)).toEqual({ status: "empty" });
  });
});

describe("explicit save deletion", () => {
  it("compares the actual game contents independently of property order", () => {
    const state = createGame("旅人", "小春");
    const reordered = Object.fromEntries(Object.entries(state).reverse()) as typeof state;
    expect(JSON.stringify(state)).not.toBe(JSON.stringify(reordered));
    expect(sameGameState(state, reordered)).toBe(true);
    expect(sameGameState(state, { ...reordered, revision: state.revision + 1 })).toBe(false);
    expect(sameGameState(state, { ...reordered, trust: state.trust - 1 })).toBe(false);
  });

  it("removes only the confirmed game and learning slots", () => {
    const storage = new MemoryStorage();
    storage.setItem(SAVE_KEY, "game");
    storage.setItem(LEARNING_KEY, "notes");
    storage.setItem(`${SAVE_KEY}.backup.123`, "backup");
    storage.setItem("unrelated", "keep");
    expect(
      deleteSaveData(storage, { game: "game", learning: "notes" }),
    ).toEqual({ ok: true });
    expect(storage.getItem(SAVE_KEY)).toBeNull();
    expect(storage.getItem(LEARNING_KEY)).toBeNull();
    expect(storage.getItem(`${SAVE_KEY}.backup.123`)).toBe("backup");
    expect(storage.getItem("unrelated")).toBe("keep");
  });
  it("removes the words of the country learned and the lines read too, only once the snapshot is confirmed", () => {
    const storage = new MemoryStorage();
    storage.setItem(SAVE_KEY, "game");
    storage.setItem(LEARNING_KEY, "notes");
    storage.setItem(LOCAL_WORDS_KEY, "words");
    storage.setItem(READ_LINES_KEY, "read");
    expect(deleteSaveData(storage, { game: "changed", learning: "notes" }).ok).toBe(false);
    expect(storage.getItem(LOCAL_WORDS_KEY)).toBe("words");
    expect(storage.getItem(READ_LINES_KEY)).toBe("read");
    expect(deleteSaveData(storage, { game: "game", learning: "notes" })).toEqual({ ok: true });
    expect(storage.getItem(LOCAL_WORDS_KEY)).toBeNull();
    expect(storage.getItem(READ_LINES_KEY)).toBeNull();
  });
  it.each([SAVE_KEY, LEARNING_KEY])("refuses a changed snapshot: %s", (key) => {
    const storage = new MemoryStorage();
    storage.setItem(SAVE_KEY, "game");
    storage.setItem(LEARNING_KEY, "notes");
    storage.setItem(key, "changed");
    expect(
      deleteSaveData(storage, { game: "game", learning: "notes" }).ok,
    ).toBe(false);
    expect(storage.getItem(key)).toBe("changed");
    expect(
      storage.getItem(key === SAVE_KEY ? LEARNING_KEY : SAVE_KEY),
    ).not.toBeNull();
  });
  it("restores learning data if deleting the game slot fails", () => {
    const storage = new MemoryStorage();
    storage.setItem(SAVE_KEY, "game");
    storage.setItem(LEARNING_KEY, "notes");
    const blocked = {
      getItem: (key: string) => storage.getItem(key),
      setItem: (key: string, value: string) => storage.setItem(key, value),
      removeItem: (key: string) => {
        if (key === SAVE_KEY) throw new Error("blocked");
        storage.removeItem(key);
      },
    };
    expect(
      deleteSaveData(blocked, { game: "game", learning: "notes" }).ok,
    ).toBe(false);
    expect(storage.getItem(SAVE_KEY)).toBe("game");
    expect(storage.getItem(LEARNING_KEY)).toBe("notes");
  });
});
