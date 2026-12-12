import { describe, expect, it } from "vitest";
import { progression } from "../content";
import { LEAF_KINDS, type Condition, type Leaf } from "../content/condition-schemas";
import { canConfessSuccessfully, completedDateCount, meets } from "./conditions";
import { createGame, type GameState } from "./game";
import { sleepAtHotel } from "./travel-game";

const base = createGame();
const at = (minute: number): GameState => ({ ...base, travel: { ...base.travel, minute } });
/** `n` dates completed: the scenes counted with `# on_done: count dates` (docs/17 stage 4b). */
const withDates = (state: GameState, n: number): GameState => ({ ...state, counts: { ...state.counts, dates: n } });
/** The confession's thresholds met (romance/progression.json): the relationship values and the dates it counts. */
const ready: GameState = withDates({ ...base, affection: progression.confession.minAffection, trust: progression.confession.minTrust,
  spark: progression.confession.minSpark }, progression.confession.minCompletedDates);
/** Each leaf: a state where it is true and one where it is false (both from a new game). */
const TRUTH: Record<(typeof LEAF_KINDS)[number], [Leaf, GameState, GameState]> = {
  cityCompleted: [{ cityCompleted: "c1" }, { ...base, completedCityIds: ["c1"] }, base],
  sceneDone: [{ sceneDone: "x1" }, { ...base, doneSceneIds: ["x1"], seenSceneIds: ["x1"] }, { ...base, seenSceneIds: ["x1"] }],
  sceneSeen: [{ sceneSeen: "x1" }, { ...base, seenSceneIds: ["x1"] }, { ...base, seenSceneIds: ["x2"] }],
  // Seen, or on screen now (only what the leaf reads of the scene is set); another scene does not count.
  sceneStarted: [{ sceneStarted: "x1" }, { ...base, seenSceneIds: ["x1"] },
    { ...base, activeScene: { sceneId: "x2" } as unknown as GameState["activeScene"] }],
  item: [{ item: { id: "i1", is: "held" } }, { ...base, inventory: { i1: "held" } }, { ...base, inventory: { i1: "gifted" } }],
  time: [{ time: "night" }, at(18 * 60), at(17 * 60 + 59)],
  cityDay: [{ cityDay: { atLeast: 2, atMost: 3 } }, { ...base, travel: { ...base.travel, day: 3 } }, { ...base, travel: { ...base.travel, day: 4 } }],
  journeyDay: [{ journeyDay: { atLeast: 2 } },
    { ...base, travel: { ...base.travel, calendar: { journeyDay: 2, cityStartJourneyDay: 1, startWeekday: 0 } } },
    { ...base, travel: { ...base.travel, calendar: { journeyDay: 1, cityStartJourneyDay: 1, startWeekday: 0 } } }],
  weekday: [{ weekday: [5, 6] },
    { ...base, travel: { ...base.travel, calendar: { journeyDay: 6, cityStartJourneyDay: 1, startWeekday: 0 } } },
    { ...base, travel: { ...base.travel, calendar: { journeyDay: 1, cityStartJourneyDay: 1, startWeekday: 0 } } }],
  rides: [{ rides: { mode: "tram", atLeast: 2 } }, { ...base, travel: { ...base.travel, rideCounts: { tram: 2 } } },
    { ...base, travel: { ...base.travel, rideCounts: { tram: 1, taxi: 3 } } }],
  rented: [{ rented: "bicycle" }, { ...base, travel: { ...base.travel, rentedModeIds: ["bicycle"] } }, base],
  relationship: [{ relationship: { axis: "trust", atMost: -1 } }, { ...base, trust: -1 }, { ...base, trust: 0, affection: -5 }],
  // The money that can be spent: the fare home kept back is not.
  money: [{ money: { atLeast: 300 } }, { ...base, travelBudget: 400, travel: { ...base.travel, returnReserve: 100 } },
    { ...base, travelBudget: 400, travel: { ...base.travel, returnReserve: 101 } }],
  romanceStage: [{ romanceStage: { atLeast: 2, atMost: 3 } }, { ...base, romanceStage: 3 }, { ...base, romanceStage: 4 }],
  couple: [{ couple: true }, { ...base, confessionStatus: "accepted" }, { ...base, confessionStatus: "deferred" }],
  // 2026-11-15: no rejection waits (none at all here); a rejection with no date since it.
  dateSinceRejection: [{ dateSinceRejection: true }, base, { ...base, confessionStatus: "rejected", lastRejectedDateCount: 0 }],
  // 2026-11-29: the last confession's answer was a rejection.
  rejected: [{ rejected: true }, { ...base, confessionStatus: "rejected", lastRejectedDateCount: 0 }, base],
  deferred: [{ deferred: true }, { ...base, confessionStatus: "deferred" }, { ...base, confessionStatus: "rejected" }],
  // 2026-11-15: a confession that would succeed.
  confessionReady: [{ confessionReady: true }, ready, { ...ready, spark: ready.spark - 1 }],
  // Stage 3a: a flag, a person met (a seen scene naming them), a named condition.
  flag: [{ flag: "smp_mihon_lili_told_why" }, { ...base, storyProgress: { lines: {}, flags: ["smp_mihon_lili_told_why"] } }, base],
  met: [{ met: "smp_mihon_lili" }, { ...base, seenSceneIds: ["smp_mihon_bookmark_stall"] }, { ...base, seenSceneIds: ["smp_mihon_bookmark_gift"] }],
  condition: [{ condition: "smp_mihon_lili_heard" },
    { ...base, seenSceneIds: ["smp_mihon_bookmark_stall"], storyProgress: { lines: {}, flags: ["smp_mihon_lili_told_why"] } },
    { ...base, seenSceneIds: ["smp_mihon_bookmark_stall"] }],
  // 2026-11-18: a clue in 手がかり帳, however it was recorded (an observation, a scene's # clue: or # on_done: clue).
  clue: [{ clue: "k1" }, { ...base, discoveredClueIds: ["k1"] }, { ...base, discoveredClueIds: ["k2"] }],
  // 2026-11-26: the tour booked (or running) through that offer; another offer of it is not.
  tourOffer: [{ tourOffer: { tour: "t1", offer: "desk" } },
    { ...base, tour: { status: "booked", tourId: "t1", offerId: "desk", pricePaid: 100, bookedDay: 1 } },
    { ...base, tour: { status: "booked", tourId: "t1", offerId: "web", pricePaid: 100, bookedDay: 1 } }],
  outfit: [{ outfit: "o1" }, { ...base, outfits: ["o1"] }, base],
  snsComment: [{ snsComment: "p1.c1" }, { ...base, sns: { posts: [], comments: [{ id: "p1.c1", cityId: "c", day: 1, minute: 1260 }], liked: [] } }, base],
  snsLiked: [{ snsLiked: "p1" }, { ...base, sns: { posts: [], comments: [], liked: ["p1"] } }, base],
  count: [{ count: { name: "walks", atLeast: 2 } }, { ...base, counts: { walks: 2 } }, { ...base, counts: { walks: 1 } }],
};

describe("meets", () => {
  it.each(Object.entries(TRUTH))("reads the record of %s", (_, [leaf, truthy, falsy]) => {
    expect(meets(truthy, leaf)).toBe(true);
    expect(meets(falsy, leaf)).toBe(false);
  });

  it("covers every leaf kind", () => {
    expect(Object.keys(TRUTH).sort()).toEqual([...LEAF_KINDS].sort());
  });

  it("combines leaves with all, any, not and atLeast; no condition is true", () => {
    const yes: Condition = { cityCompleted: "c1" };
    const no: Condition = { cityCompleted: "c2" };
    const state = { ...base, completedCityIds: ["c1"] };
    expect(meets(state, undefined)).toBe(true);
    expect(meets(state, { all: [yes, yes] })).toBe(true);
    expect(meets(state, { all: [yes, no] })).toBe(false);
    expect(meets(state, { any: [no, yes] })).toBe(true);
    expect(meets(state, { any: [no, no] })).toBe(false);
    expect(meets(state, { not: no })).toBe(true);
    expect(meets(state, { atLeast: { count: 2, of: [yes, no, yes] } })).toBe(true);
    expect(meets(state, { atLeast: { count: 2, of: [yes, no, no] } })).toBe(false);
  });

  it("reads the wait after a rejection from the saved progress: a date counted since it ends it", () => {
    const wait: Condition = { dateSinceRejection: true };
    // No rejection at all, or the last answer was not one (a deferral or a yes after a rejection reset the record).
    expect(meets(base, wait)).toBe(true);
    for (const confessionStatus of ["deferred", "accepted"] as const)
      expect(meets(withDates({ ...base, confessionStatus, lastRejectedDateCount: null }, 1), wait)).toBe(true);
    // Right after a rejection: the count of dates when she said no is the count now.
    const rejected: GameState = withDates({ ...base, confessionStatus: "rejected", lastRejectedDateCount: 1 }, 1);
    expect(completedDateCount(rejected)).toBe(1);
    expect(meets(rejected, wait)).toBe(false);
    expect(meets(rejected, { not: wait })).toBe(true);
    // A date counted since then (`# on_done: count dates`: an ordinary date or a recovery); another count is not one.
    expect(meets(withDates(rejected, 2), wait)).toBe(true);
    expect(meets({ ...rejected, counts: { ...rejected.counts, milano_stories: 5 } }, wait)).toBe(false);
    // It reads no relationship value.
    expect(meets({ ...rejected, affection: 99, trust: 99, spark: 99, romanceStage: 4 }, wait)).toBe(false);
  });

  it("counts the completed dates as the romance stages do: the scenes counted with # on_done: count dates", () => {
    const twoDates = withDates(base, 2);
    expect(completedDateCount(base)).toBe(0);
    expect(completedDateCount(twoDates)).toBe(2);
    expect(meets(twoDates, { count: { name: "dates", atLeast: 2 } })).toBe(true);
    expect(meets(twoDates, { count: { name: "dates", atLeast: 3 } })).toBe(false);
    expect(meets(twoDates, { count: { name: "dates", atMost: 2 } })).toBe(true);
    expect(meets(base, { count: { name: "dates", atMost: 0 } })).toBe(true);
    // Another count is not a date.
    expect(completedDateCount({ ...base, counts: { milano_stories: 3 } })).toBe(0);
  });

  it("reads a confession that would succeed from the hidden relationship values and the completed dates", () => {
    expect(meets(ready, { confessionReady: true })).toBe(canConfessSuccessfully(ready));
    expect(meets(ready, { confessionReady: true })).toBe(true);
    // Each threshold of romance/progression.json counts; nothing is random.
    for (const short of [{ affection: ready.affection - 1 }, { trust: ready.trust - 1 }, { spark: ready.spark - 1 },
      { counts: { dates: progression.confession.minCompletedDates - 1 } }])
      expect(meets({ ...ready, ...short }, { confessionReady: true })).toBe(false);
    expect(meets({ ...ready, affection: 99, trust: 99, spark: 99 }, { confessionReady: true })).toBe(true);
  });

  it("counts a scene on screen or seen as started, and another scene as not", () => {
    expect(meets({ ...base, activeScene: { sceneId: "x1" } as unknown as GameState["activeScene"] }, { sceneStarted: "x1" })).toBe(true);
    expect(meets({ ...base, seenSceneIds: ["x1"] }, { sceneStarted: "x1" })).toBe(true);
    expect(meets({ ...base, activeScene: { sceneId: "x2" } as unknown as GameState["activeScene"] }, { sceneStarted: "x1" })).toBe(false);
  });

  it("counts an item ever obtained whatever its status", () => {
    for (const status of ["held", "gifted", "used", "left_behind"] as const)
      expect(meets({ ...base, inventory: { i1: status } }, { item: { id: "i1", is: "obtained" } })).toBe(true);
    expect(meets(base, { item: { id: "i1", is: "obtained" } })).toBe(false);
  });

  it("calls it night from 18:00 until the party sleeps, a rest at 21:00 or later included", () => {
    for (const minute of [18 * 60, 20 * 60 + 59, 21 * 60, 21 * 60 + 30]) {
      expect(meets(at(minute), { time: "night" })).toBe(true);
      expect(meets(at(minute), { time: "day" })).toBe(false);
    }
    for (const minute of [9 * 60, 12 * 60, 17 * 60 + 59]) {
      expect(meets(at(minute), { time: "day" })).toBe(true);
      expect(meets(at(minute), { time: "night" })).toBe(false);
    }
    const late = at(21 * 60);
    const slept = sleepAtHotel(late, "walk", late.revision, null);
    expect(slept.travel.minute).toBe(9 * 60);
    expect(meets(slept, { time: "night" })).toBe(false);
    expect(meets(slept, { time: "day" })).toBe(true);
  });

  it("never meets a journey day or weekday without a calendar", () => {
    const plain = { ...base, travel: { ...base.travel, calendar: undefined } };
    expect(meets(plain, { journeyDay: { atLeast: 1 } })).toBe(false);
    expect(meets(plain, { weekday: [0, 1, 2, 3, 4, 5, 6] })).toBe(false);
    expect(meets(plain, { not: { weekday: [0] } })).toBe(true);
  });

  it("reads a frozen state without writing to it", () => {
    const deepFreeze = <T>(value: T): T => {
      if (value && typeof value === "object") {
        Object.values(value).forEach(deepFreeze);
        Object.freeze(value);
      }
      return value;
    };
    for (const [leaf, truthy, falsy] of Object.values(TRUTH)) {
      const frozenTrue = deepFreeze(structuredClone(truthy));
      const frozenFalse = deepFreeze(structuredClone(falsy));
      expect(meets(frozenTrue, { all: [leaf, { not: { not: leaf } }] })).toBe(true);
      expect(meets(frozenFalse, { any: [leaf] })).toBe(false);
      expect(frozenTrue).toEqual(truthy);
    }
  });
});
