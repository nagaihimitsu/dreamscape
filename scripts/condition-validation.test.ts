import { describe, expect, it } from "vitest";
import type { Condition } from "../src/content/condition-schemas";
import { combineWhenUntil } from "../src/content/condition-text";
import {
  checkConditions, conditionErrors, conditionWarnings, entryRuleConditionOwners, namedConditionCycleErrors,
  type ConditionContent, type ConditionOwner,
} from "./condition-validation";
import { CONTENT_WARNING_LABELS } from "./content-report";

/** A two-city journey (alpha → beta) and a one-city journey (gamma), in memory. */
const content: ConditionContent = {
  journeys: [
    { id: "two", cities: [{ id: "alpha" }, { id: "beta" }], transportModes: [{ id: "tram" }] },
    { id: "one", cities: [{ id: "gamma" }], transportModes: [] },
  ],
  cities: [{ id: "alpha" }, { id: "beta" }, { id: "gamma" }],
  // The observations (docs/17 stage 3c-2), each opened by a scene of its city.
  landmarks: [{ id: "alpha_tower", cityId: "alpha", opened: true }, { id: "beta_gate", cityId: "beta", opened: true }],
  encounters: [{ id: "alpha_meeting", cityId: "alpha" }, { id: "alpha_tower_scene", cityId: "alpha" },
    { id: "beta_gate_scene", cityId: "beta" }],
  counts: ["stories"],
  items: [{ id: "alpha_key", cityId: "alpha" }, { id: "beta_coin", cityId: "beta" }, { id: "gamma_shell", cityId: "gamma" },
    { id: "alpha_map", cityId: "alpha", carry: "journey" }],
};
/** A scene's conditions as the build checks them (content-validation.ts: `the scene <ID>`), read in its city. */
const sceneOwner = (id: string, cityId: string, conditions: Record<string, Condition>): ConditionOwner =>
  ({ label: `the scene ${id}`, cityId, conditions: Object.entries(conditions).map(([field, condition]) => ({ field, condition })) });
/** The errors of one condition on a scene of `cityId`. */
const errorsOf = (when: Condition, cityId = "beta") => conditionErrors(content, [sceneOwner("probe", cityId, { when })]);

describe("condition build checks", () => {
  it("accepts conditions that name existing content readable where they are checked", () => {
    const when: Condition = { all: [
      { count: { name: "stories", atLeast: 1 } }, { sceneDone: "alpha_tower_scene" }, { cityCompleted: "alpha" },
      { sceneSeen: "alpha_tower_scene" }, { sceneStarted: "beta_gate_scene" },
      { sceneDone: "alpha_meeting" }, { sceneSeen: "alpha_meeting" },
      { sceneStarted: "alpha_meeting" }, { rides: { mode: "tram", atLeast: 1 } }, { rented: "tram" },
      // An item of an earlier city: its history is read later; held only in its own city.
      { item: { id: "alpha_key", is: "left_behind" } }, { item: { id: "alpha_key", is: "gifted" } }, { item: { id: "beta_coin", is: "held" } },
      { time: "night" }, { cityDay: { atLeast: 2 } },
      // Stage 2a: relationship values, money, the stage and the couple.
      { relationship: { axis: "trust", atLeast: -1 } }, { money: { atLeast: 300 } },
      { romanceStage: { atLeast: 2 } }, { couple: true },
    ] };
    expect(errorsOf(when)).toEqual([]);
    expect(() => checkConditions(content, [sceneOwner("probe", "beta", { when: combineWhenUntil([when], [when])! })])).not.toThrow();
  });

  it.each([
    [{ count: { name: "missing", atLeast: 1 } }, "Unknown count (no scene adds to it with # on_done: count) in a condition of the scene probe (when): missing"],
    [{ cityCompleted: "missing" }, "Unknown city in a condition of the scene probe (when): missing"],
    [{ sceneSeen: "missing" }, "Unknown scene in a condition of the scene probe (when): missing"],
    // docs/17 stage 2c-3b: the epilogue is a scene; `epilogue <city>` became `done <scene>`, `epilogue_started <city>` became `started <scene>`.
    // Stage 4b: a date is a scene; `date <date>` became `done <scene>`.
    [{ sceneDone: "missing" }, "Unknown scene in a condition of the scene probe (when): missing"],
    [{ sceneStarted: "missing" }, "Unknown scene in a condition of the scene probe (when): missing"],
    [{ item: { id: "missing", is: "obtained" } }, "Unknown item in a condition of the scene probe (when): missing"],
  ] as [Condition, string][])("refuses an unknown name: %j", (leaf, message) => {
    expect(errorsOf({ not: { any: [{ time: "day" }, leaf] } })).toEqual([message]);
  });

  it("refuses walking and a transport mode the owner's journey does not declare", () => {
    expect(errorsOf({ rides: { mode: "walk", atLeast: 1 } })[0]).toMatch(/^Walking is not counted or rented in a condition of the scene probe/);
    expect(errorsOf({ rented: "tram" }, "gamma")).toEqual([
      "Undeclared transport mode in a condition of the scene probe (when): tram (declare it in the journey's transportModes)",
    ]);
  });

  it("refuses an item status that can never be read where the condition is checked", () => {
    expect(errorsOf({ item: { id: "alpha_key", is: "held" } })[0]).toMatch(/^An item of another city is never held/);
    // An item carried through the journey is held in its city and the journey's later cities, never left behind (the item design §2.5).
    expect(errorsOf({ item: { id: "alpha_map", is: "held" } })).toEqual([]);
    expect(errorsOf({ item: { id: "alpha_map", is: "held" } }, "alpha")).toEqual([]);
    expect(errorsOf({ item: { id: "alpha_map", is: "held" } }, "gamma")[0]).toMatch(/^An item of another city is never held/);
    expect(errorsOf({ item: { id: "alpha_map", is: "left_behind" } })[0]).toMatch(/^An item carried through the journey is never left behind/);
    expect(errorsOf({ item: { id: "beta_coin", is: "left_behind" } })[0]).toMatch(/^An item is left behind only after leaving its city/);
    expect(errorsOf({ item: { id: "beta_coin", is: "left_behind" } }, "alpha")[0]).toMatch(/^An item is left behind only after leaving its city/);
    expect(errorsOf({ item: { id: "gamma_shell", is: "left_behind" } })[0]).toMatch(/^An item is left behind only after leaving its city/);
    // Other statuses of another city's item are history and may be read anywhere.
    expect(errorsOf({ item: { id: "beta_coin", is: "used" } }, "alpha")).toEqual([]);
  });

  it("checks an entry rule's when in its encounter's city", () => {
    const owners = entryRuleConditionOwners(content, [
      { sceneId: "alpha_meeting", when: { all: [{ sceneSeen: "alpha_tower_scene" }, { item: { id: "alpha_key", is: "held" } }] } },
      { sceneId: "alpha_meeting" },
      { sceneId: "missing_meeting", when: { sceneDone: "missing" } },
    ]);
    expect(owners).toHaveLength(1);
    expect(conditionErrors(content, owners)).toEqual([]);
    expect(conditionErrors(content, entryRuleConditionOwners(content, [{ sceneId: "alpha_meeting", when: { item: { id: "beta_coin", is: "held" } } }])))
      .toEqual([expect.stringMatching(/^An item of another city is never held in a condition of the entry rule of encounter alpha_meeting \(when\)/)]);
    expect(conditionErrors(content, entryRuleConditionOwners(content, [{ sceneId: "alpha_meeting", when: { not: { sceneSeen: "nowhere" } } }])))
      .toEqual(["Unknown scene in a condition of the entry rule of encounter alpha_meeting (when): nowhere"]);
  });

  it("checks every condition of an owner (its when, a choice's # requires:) and lists every problem at once", () => {
    const owners = [sceneOwner("probe", "beta", { when: { cityCompleted: "nowhere" }, "# requires: of pick": { sceneDone: "nothing" } })];
    expect(() => checkConditions(content, owners)).toThrow(
      "Unknown city in a condition of the scene probe (when): nowhere\nUnknown scene in a condition of the scene probe (# requires: of pick): nothing");
  });

  it("refuses named conditions that read each other without end, each loop once; a shared condition is no loop", () => {
    const day: Condition = { cityDay: { atLeast: 1 } };
    expect(namedConditionCycleErrors({ namedConditions: { base: day, a: { condition: "base" }, b: { all: [{ condition: "base" }, { condition: "a" }] } } }))
      .toEqual([]);
    expect(namedConditionCycleErrors({ namedConditions: { self: { not: { condition: "self" } } } }))
      .toEqual([expect.stringMatching(/^Named conditions read each other without end: self → self /)]);
    expect(namedConditionCycleErrors({ namedConditions: {
      start: { condition: "ping" }, ping: { any: [day, { condition: "pong" }] }, pong: { condition: "ping" },
    } })).toEqual([expect.stringMatching(/^Named conditions read each other without end: ping → pong → ping /)]);
    expect(() => checkConditions({ ...content, namedConditions: { self: { condition: "self" } } }, [])).toThrow(/self → self/);
  });
});

describe("the condition clue <ID> (2026-11-18)", () => {
  const clues = [{ id: "beta_card", landmarkId: "beta_gate" }, { id: "beta_word", landmarkId: "beta_gate", heardIn: ["alpha"] },
    { id: "beta_late", landmarkId: "beta_gate", heardIn: ["beta"] }];
  const read = (cityId: string, id: string) => ({ label: "the scene encounters/probe", cityId, conditions: [{ field: "when", condition: { clue: id } }] });

  it("names a clue of tourism/catalog.json, read in any city", () => {
    expect(conditionErrors({ ...content, clues }, [read("beta", "beta_card"), read("gamma", "beta_word")])).toEqual([]);
    expect(conditionErrors({ ...content, clues }, [read("beta", "missing")]))
      .toEqual(["Unknown clue (tourism/catalog.json) in a condition of the scene encounters/probe (when): missing"]);
    expect(conditionErrors(content, [read("beta", "beta_card")])).toHaveLength(1);
  });

  it("warns about a clue that comes only in a later city: its landmark's, unless an earlier city's scene gives it", () => {
    expect(conditionWarnings({ ...content, clues }, [], [read("alpha", "beta_card")])).toEqual([{ kind: "never-offered", message:
      "Condition never met where it is checked: the scene encounters/probe (when) is read in alpha but needs clue (tourism/catalog.json) beta_card of the later city beta" }]);
    // Heard in alpha (an alpha scene gives it), it may be read in alpha.
    expect(conditionWarnings({ ...content, clues }, [], [read("alpha", "beta_word")])).toEqual([]);
    // Heard only in beta (and its landmark there): read in alpha, it never holds.
    expect(conditionWarnings({ ...content, clues }, [], [read("alpha", "beta_late")])).toEqual([{ kind: "never-offered", message:
      "Condition never met where it is checked: the scene encounters/probe (when) is read in alpha but needs clue (tourism/catalog.json) beta_late of the later city beta" }]);
    expect(conditionWarnings({ ...content, clues }, [], [read("beta", "beta_late")])).toEqual([]);
    // A later city's landmark with an observation and a scene of the earlier city: the earlier one counts.
    const observed = { ...content, clues: [{ id: "alpha_seen", landmarkId: "beta_gate", heardIn: ["alpha"] }] };
    expect(conditionWarnings(observed, [], [read("alpha", "alpha_seen")])).toEqual([]);
    // An earlier city's observation and a later city's scene: heard later, found earlier.
    const early = { ...content, clues: [{ id: "tower_word", landmarkId: "alpha_tower", heardIn: ["beta"] }] };
    expect(conditionWarnings(early, [], [read("alpha", "tower_word")])).toEqual([]);
    const closed = { ...early, landmarks: content.landmarks.map((landmark) => (landmark.id === "alpha_tower" ? { ...landmark, opened: false } : landmark)) };
    expect(conditionWarnings(closed, [], [read("alpha", "tower_word")]).map((warning) => warning.message))
      .toEqual([expect.stringContaining("tower_word of the later city beta")]);
  });
});

describe("condition build warnings", () => {
  /** The warnings of scenes' conditions, each read in its city. */
  const warn = (owners: readonly ConditionOwner[]) => conditionWarnings(content, [], owners);
  /** The warnings of map scenes' map conditions (`# when:` and `# until:`, combined as the build does). */
  const warnMap = (mapScenes: { id: string; cityId: string; when?: readonly Condition[]; until?: readonly Condition[]; endsByDayEnd?: boolean }[],
    rules: Parameters<typeof conditionWarnings>[1] = []) =>
    conditionWarnings({ ...content, mapScenes: mapScenes.map(({ when = [], until = [], ...scene }) => {
      const combined = combineWhenUntil(when, until);
      return { ...scene, ...(combined ? { when: combined } : {}) };
    }) }, rules);

  it("warns about a required part of a later city, but not of an earlier one", () => {
    expect(warn([sceneOwner("alpha_date", "alpha", { when: { all: [{ sceneDone: "alpha_tower_scene" }, { sceneDone: "beta_gate_scene" }] } }),
      sceneOwner("beta_date", "beta", { when: { cityCompleted: "alpha" } })])).toEqual([{ kind: "never-offered",
      message: "Condition never met where it is checked: the scene alpha_date (when) is read in alpha but needs scene beta_gate_scene of the later city beta" }]);
    expect(warn([sceneOwner("alpha_date", "alpha", { when: { not: { cityCompleted: "beta" } } })])).toEqual([]);
    // A scene's cond("…") is read in the scene's city like the other conditions (stage 2a).
    const scene = { label: "the scene encounters/alpha_talk", cityId: "alpha", conditions: [{ field: 'cond("city beta")', condition: { cityCompleted: "beta" } }] };
    expect(conditionWarnings(content, [], [scene])).toEqual([{ kind: "never-offered", message: "Condition never met where it is checked: " +
      'the scene encounters/alpha_talk (cond("city beta")) is read in alpha but needs city beta of the later city beta' }]);
    expect(conditionErrors(content, [{ ...scene, conditions: [{ field: "cond", condition: { item: { id: "beta_coin", is: "held" } } }] }])).toEqual([
      "An item of another city is never held in a condition of the scene encounters/alpha_talk (cond): beta_coin belongs to beta, the condition is read in alpha"]);
  });

  it("warns about a calendar part in a journey without a calendar", () => {
    expect(warn([sceneOwner("alpha_date", "alpha", { when: { weekday: [5, 6] } })]).map((warning) => warning.message))
      .toEqual([expect.stringMatching(/^Calendar condition without a calendar: the scene alpha_date \(when\) reads journeyDay or weekday, but two has no startWeekday/)]);
    const calendar = { ...content, journeys: [{ ...content.journeys[0], startWeekday: 0 }, content.journeys[1]] };
    expect(conditionWarnings(calendar, [], [sceneOwner("alpha_date", "alpha", { when: { journeyDay: { atLeast: 2 } } })])).toEqual([]);
  });

  it("warns about a map scene's condition that the trip to the scene can break, and not about one the trip only makes truer (stage 4b)", () => {
    expect(warnMap([{ id: "alpha_date", cityId: "alpha", when: [{ time: "day" }] },
      { id: "beta_date", cityId: "beta", until: [{ rides: { mode: "tram", atLeast: 3 } }] },
      { id: "gamma_date", cityId: "alpha", when: [{ money: { atLeast: 300 } }] },
      { id: "delta_date", cityId: "alpha", until: [{ time: "night" }] },
      { id: "epsilon_date", cityId: "alpha", when: [{ not: { time: "night" } }] }]).map((warning) => [warning.kind,
      warning.message.match(/^Map condition read before the trip only: the scene (\w+) reads time, rides or money in its # when: or # until:/)?.[1]]))
      .toEqual([["map-condition-trip", "alpha_date"], ["map-condition-trip", "beta_date"], ["map-condition-trip", "gamma_date"],
        ["map-condition-trip", "delta_date"], ["map-condition-trip", "epsilon_date"]]);
    // Night lasts until the night's sleep, rides only add up and money is only spent on the way: these hold on arrival.
    expect(warnMap([{ id: "alpha_date", cityId: "alpha", when: [{ time: "night" }, { rides: { mode: "tram", atLeast: 1 } }] },
      { id: "beta_date", cityId: "beta", when: [{ money: { atMost: 100 } }], until: [{ time: "day" }, { money: { atLeast: 500 } }] },
      { id: "gamma_date", cityId: "alpha", when: [{ not: { time: "day" } }] }, { id: "free", cityId: "alpha" }])).toEqual([]);
    // A scene whose map event ends by 18:00 starts in the day whatever the trip.
    expect(warnMap([{ id: "alpha_date", cityId: "alpha", when: [{ time: "day" }], endsByDayEnd: true }])).toEqual([]);
    // Entry rules read the moment's own state: no such warning.
    expect(warnMap([], [{ sceneId: "alpha_meeting", when: { time: "day" } }])).toEqual([]);
  });

  it("gives every condition warning kind a label in the build report", () => {
    expect(CONTENT_WARNING_LABELS["never-offered"]).toBe("encounter(s) or date(s) whose condition can never be met where it is checked");
    expect(CONTENT_WARNING_LABELS["map-condition-trip"]).toBe("map condition(s) of scenes reading the time, rides or money, which the trip to the scene changes");
  });
});

describe("a round trip's two cities (roundTripCityId, 2026-11-29)", () => {
  // alpha → beta made a round trip (alpha names beta): each city may have been visited before the other.
  const roundTrip: ConditionContent = { ...content, cities: [{ id: "alpha", roundTripCityId: "beta" }, { id: "beta" }, { id: "gamma" }],
    items: [...content.items, { id: "beta_charm", cityId: "beta", carry: "journey" }] };
  const read = (cityId: string, condition: Condition) => ({ label: "the scene encounters/probe", cityId, conditions: [{ field: "when", condition }] });

  it("reads the other city's records and carried items as an earlier city's, in both directions", () => {
    const later = read("alpha", { cityCompleted: "beta" });
    expect(conditionWarnings(content, [], [later]).map((warning) => warning.message)).toEqual([expect.stringContaining("of the later city beta")]);
    expect(conditionWarnings(roundTrip, [], [later])).toEqual([]);
    // A carried item of beta is held in alpha once beta is done (not without the round trip: beta comes after alpha).
    const held = read("alpha", { item: { id: "beta_charm", is: "held" } });
    expect(conditionErrors(roundTrip, [held])).toEqual([]);
    expect(conditionErrors({ ...roundTrip, cities: content.cities }, [held])).toHaveLength(1);
  });
});
