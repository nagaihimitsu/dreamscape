import { describe, expect, it } from "vitest";
import {
  conditionIssues, conditionLeaves, conditionSchema, LEAF_KINDS, leafReference, requiredLeaves, type Condition, type Leaf,
} from "./condition-schemas";

/** One well-formed example of every leaf. */
const EXAMPLES: Record<(typeof LEAF_KINDS)[number], Leaf> = {
  cityCompleted: { cityCompleted: "a_city" },
  sceneDone: { sceneDone: "an_encounter" },
  sceneSeen: { sceneSeen: "an_encounter" },
  sceneStarted: { sceneStarted: "an_encounter" },
  item: { item: { id: "an_item", is: "held" } },
  time: { time: "night" },
  cityDay: { cityDay: { atLeast: 2, atMost: 3 } },
  journeyDay: { journeyDay: { atMost: 4 } },
  weekday: { weekday: [5, 6] },
  rides: { rides: { mode: "tram", atLeast: 2 } },
  rented: { rented: "bicycle" },
  relationship: { relationship: { axis: "affection", atLeast: -1, atMost: 3 } },
  money: { money: { atLeast: 0 } },
  romanceStage: { romanceStage: { atMost: 4 } },
  couple: { couple: true },
  dateSinceRejection: { dateSinceRejection: true },
  rejected: { rejected: true },
  deferred: { deferred: true },
  confessionReady: { confessionReady: true },
  flag: { flag: "a_flag" },
  met: { met: "a_person" },
  condition: { condition: "a_condition" },
  clue: { clue: "a_clue" },
  tourOffer: { tourOffer: { tour: "a_tour", offer: "an_offer" } },
  outfit: { outfit: "an_outfit" },
  snsComment: { snsComment: "a_post.a_comment" },
  snsLiked: { snsLiked: "a_post" },
  count: { count: { name: "a_count", atLeast: 2 } },
};
const messages = (value: unknown) => conditionIssues(value).map((issue) => issue.message);

describe("condition schema", () => {
  it("accepts every leaf of stages 1 and 2a, the combinators and their nesting", () => {
    expect(Object.keys(EXAMPLES).sort()).toEqual([...LEAF_KINDS].sort());
    for (const leaf of Object.values(EXAMPLES)) expect(conditionSchema.safeParse(leaf).success).toBe(true);
    for (const status of ["obtained", "held", "gifted", "used", "left_behind"])
      expect(messages({ item: { id: "x", is: status } })).toEqual([]);
    const nested: Condition = { all: [
      EXAMPLES.count,
      { any: [EXAMPLES.cityCompleted, { not: EXAMPLES.sceneStarted }] },
      { atLeast: { count: 2, of: [EXAMPLES.sceneSeen, EXAMPLES.sceneDone, { all: [{ not: { not: EXAMPLES.time } }] }] } },
    ] };
    expect(conditionSchema.parse(nested)).toEqual(nested);
  });

  it("refuses unknown parts (stage 3a reads every planned part)", () => {
    // Stage 3a reads flags.
    expect(messages({ flag: "x" })).toEqual([]);
    expect(messages({ all: [{ placeVisited: "x" }] })).toEqual(["Unknown condition part: placeVisited"]);
    expect(conditionIssues({ all: [EXAMPLES.time, { met: "X" }] })[0].path).toEqual(["all", 1, "met"]);
  });

  it("names the part that replaces a part that is gone (docs/17 stages 3c-1, 4b)", () => {
    expect(messages({ not: { episodeCompleted: "x" } })).toEqual([expect.stringMatching(/^Condition part "episodeCompleted" is gone: write sceneDone/)]);
    // Stage 4b: a date is a scene; the dates played are a count.
    expect(messages({ datePlayed: "a_date" })).toEqual([expect.stringMatching(/^Condition part "datePlayed" is gone: write sceneDone with the date's scene/)]);
    expect(messages({ all: [EXAMPLES.time, { datesCompleted: { atLeast: 1 } }] })).toEqual([
      expect.stringMatching(/^Condition part "datesCompleted" is gone: write count \{ name: dates, atLeast \}/)]);
    expect(conditionIssues({ all: [EXAMPLES.time, { datesCompleted: { atLeast: 1 } }] })[0].path).toEqual(["all", 1, "datesCompleted"]);
    expect(messages({ normalDateAvailable: true })).toEqual([expect.stringMatching(/^Condition part "normalDateAvailable" is gone: write the scenes' own conditions/)]);
  });

  it("refuses nodes without exactly one key, empty lists and out-of-range counts", () => {
    for (const value of [{}, { sceneDone: "a", cityCompleted: "b" }, [], "x", null])
      expect(messages(value)).toEqual(["A condition node has exactly one key"]);
    expect(messages({ all: [] })).toEqual(["A condition list must be a non-empty array"]);
    expect(messages({ any: EXAMPLES.time })).toEqual(["A condition list must be a non-empty array"]);
    expect(messages({ atLeast: { count: 1, of: [] } })).toContain("A condition list must be a non-empty array");
    for (const count of [0, 3, 1.5, "1"])
      expect(messages({ atLeast: { count, of: [EXAMPLES.time, EXAMPLES.rented] } }))
        .toEqual(["atLeast.count must be a whole number from 1 to the number of conditions in of"]);
    expect(messages({ atLeast: { count: 1, of: [EXAMPLES.time], extra: 1 } })).toEqual(["atLeast takes { count, of }"]);
  });

  it("checks each leaf's value", () => {
    expect(messages({ sceneDone: "Bad-Id" })).toHaveLength(1);
    expect(messages({ count: { name: "a", atLeast: -1 } })).toHaveLength(1);
    expect(messages({ item: { id: "x", is: "lost" } })).toHaveLength(1);
    expect(messages({ item: { id: "x", is: "gifted", encounter: "y" } })).toHaveLength(1);
    expect(messages({ time: "closed" })).toHaveLength(1);
    expect(messages({ cityDay: {} })).toEqual(["cityDay: A range needs atLeast or atMost"]);
    expect(messages({ cityDay: { atLeast: 3, atMost: 2 } })).toEqual(["cityDay: A range's atLeast is greater than its atMost"]);
    expect(messages({ journeyDay: { atLeast: 0 } })).toHaveLength(1);
    expect(messages({ weekday: [] })).toHaveLength(1);
    expect(messages({ weekday: [7] })).toHaveLength(1);
    expect(messages({ weekday: [1, 1] })).toEqual(["weekday: A weekday is listed twice"]);
    expect(messages({ rides: { mode: "tram", atLeast: 0 } })).toHaveLength(1);
    expect(messages({ relationship: { axis: "charm", atLeast: 1 } })).toHaveLength(1);
    expect(messages({ relationship: { axis: "trust" } })).toEqual(["relationship: A range needs atLeast or atMost"]);
    expect(messages({ relationship: { axis: "trust", atLeast: 2, atMost: 1 } })).toEqual(["relationship: A range's atLeast is greater than its atMost"]);
    expect(messages({ money: { atLeast: -1 } })).toHaveLength(1);
    expect(messages({ money: { atMost: 1.5 } })).toHaveLength(1);
    expect(messages({ romanceStage: { atLeast: 5 } })).toHaveLength(1);
    expect(messages({ romanceStage: { atLeast: 0 } })).toHaveLength(1);
    expect(messages({ couple: false })).toHaveLength(1);
    expect(messages({ dateSinceRejection: false })).toHaveLength(1);
    // 2026-11-15: a confession that would succeed. Stage 4b: the dates played are a count (0 allowed).
    expect(messages({ confessionReady: false })).toHaveLength(1);
    expect(messages({ count: { name: "dates", atMost: 0 } })).toEqual([]);
  });
});

describe("leaves of a condition", () => {
  const a = EXAMPLES.sceneDone;
  const b = EXAMPLES.cityCompleted;
  const c = EXAMPLES.sceneStarted;

  it("lists every leaf whatever its polarity", () => {
    expect(conditionLeaves({ all: [a, { not: b }, { atLeast: { count: 1, of: [c, a] } }] })).toEqual([a, b, c, a]);
  });

  it("finds the leaves that must be true", () => {
    expect(requiredLeaves(a)).toEqual([a]);
    expect(requiredLeaves({ all: [a, b, a] })).toEqual([a, b]);
    expect(requiredLeaves({ any: [{ all: [a, b] }, { all: [a, c] }] })).toEqual([a]);
    expect(requiredLeaves({ any: [a, b] })).toEqual([]);
    expect(requiredLeaves({ not: a })).toEqual([]);
    expect(requiredLeaves({ all: [{ not: a }, b] })).toEqual([b]);
    expect(requiredLeaves({ atLeast: { count: 2, of: [a, b] } })).toEqual([a, b]);
    expect(requiredLeaves({ atLeast: { count: 1, of: [{ all: [a, b] }, { all: [b, c] }] } })).toEqual([b]);
  });

  it("names what a leaf refers to", () => {
    expect(leafReference(EXAMPLES.cityCompleted)).toEqual({ kind: "city", id: "a_city" });
    expect(leafReference(EXAMPLES.count)).toEqual({ kind: "count", id: "a_count" });
    expect(leafReference(EXAMPLES.item)).toEqual({ kind: "item", id: "an_item" });
    expect(leafReference(EXAMPLES.rides)).toEqual({ kind: "mode", id: "tram" });
    expect(leafReference(EXAMPLES.sceneStarted)).toEqual({ kind: "scene", id: "an_encounter" });
    expect(leafReference(EXAMPLES.clue)).toEqual({ kind: "clue", id: "a_clue" });
    for (const situational of [EXAMPLES.time, EXAMPLES.cityDay, EXAMPLES.journeyDay, EXAMPLES.weekday, EXAMPLES.dateSinceRejection, EXAMPLES.rejected,
      EXAMPLES.confessionReady])
      expect(leafReference(situational)).toBeUndefined();
  });
});
