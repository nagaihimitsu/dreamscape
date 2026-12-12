import { describe, expect, it } from "vitest";
import type { Condition } from "../src/content/condition-schemas";
import {
  canStillClearCity, mapScenesOf, moneyShortNow, progressionErrors, progressionWarnings, requiredCitySpend, sceneCountsOf, sceneItemsOf, startSnapshot,
  tourProgression, type ProgressionContent, type ProgressionSnapshot,
} from "./progression-check";

// The progression check (unified event design stage 2b, 3.3 check 9 and its warnings) on small
// fictional content: one city, "town", with four map scenes (docs/17 stage 3c-1): three landmarks' scenes (sc_a, and the specials
// sp_b and sp_c; sc_a and sp_b open their observations lm_a and lm_b, sp_c opens none: docs/17 stage 3c-2) and the finale's scene
// fin, whose # then: opens the epilogue that clears the city; and one date, dt (a map scene like the others, docs/17 stage 4b).

function town(finale: { when?: Condition } = {}, extra: Partial<ProgressionContent> = {}): ProgressionContent {
  return {
    journeys: [{ id: "trip", cities: [{ id: "town" }], initialBudget: 120 }],
    mapScenes: [
      { id: "sc_a", cityId: "town" }, { id: "sp_b", cityId: "town" },
      { id: "sp_c", cityId: "town" }, { id: "fin", cityId: "town", ...(finale.when ? { when: finale.when } : {}) },
      { id: "dt", cityId: "town" },
    ],
    landmarks: [{ id: "lm_a", cityId: "town", opened: true }, { id: "lm_b", cityId: "town", opened: true }, { id: "lm_c", cityId: "town" }],
    encounters: [{ id: "en_gift", cityId: "town" }],
    sceneItems: [{ sceneId: "en_gift", cityId: "town", gives: ["key"], spends: ["key"], at: [{ scene: "sc_a" }] },
      { sceneId: "sc_a", cityId: "town", gives: [], spends: [], observe: "lm_a", at: [] },
      { sceneId: "sp_b", cityId: "town", gives: [], spends: [], observe: "lm_b", at: [] }],
    items: [{ id: "key", cityId: "town" }],
    travel: [{ cityId: "town", hotelPlaceId: "hotel", initialBudget: 120,
      events: [{ id: "sc_a", placeId: "pa", admissionCost: 10 }, { id: "sp_b", placeId: "pb" }, { id: "sp_c", placeId: "pc" },
        { id: "fin", placeId: "pf" }, { id: "dt", placeId: "pd" }],
      routes: [{ fromPlaceId: "hotel", toPlaceId: "pa", cost: 20 }, { fromPlaceId: "pa", toPlaceId: "hotel", cost: 20 },
        { fromPlaceId: "hotel", toPlaceId: "pd", cost: 30 }, { fromPlaceId: "pd", toPlaceId: "hotel", cost: 30 }] }],
    // The city's clear (its epilogue's `# on_done: clear`) comes after the finale's scene (its # then: <the epilogue>).
    clearStarters: [{ sceneId: "fin", cityId: "town", mapSceneId: "fin" }],
    ...extra,
  };
}
const kinds = (content: ProgressionContent) => progressionWarnings(content).map((warning) => warning.kind);
/** The content with another `# when:` for a map scene. */
const withWhen = (content: ProgressionContent, sceneId: string, when: Condition): ProgressionContent =>
  ({ ...content, mapScenes: content.mapScenes.map((scene) => (scene.id === sceneId ? { ...scene, when } : scene)) });
/** The content without the date dt (a town of quizzes only). */
const withoutDate = (content: ProgressionContent): ProgressionContent =>
  ({ ...content, mapScenes: content.mapScenes.filter((scene) => scene.id !== "dt") });
/** The date dt adds to the count of dates (`# on_done: count dates`, docs/17 stage 4a), shown on the map while `when` holds. */
const countedDate = (content: ProgressionContent, when?: Condition): ProgressionContent => ({
  ...(when ? withWhen(content, "dt", when) : content),
  sceneCounts: [...(content.sceneCounts ?? []), { sceneId: "dt", cityId: "town", names: ["dates"] }],
});
/** A romance part: the stage the date waits for (`# when: stage >= 2`). */
const stageTwo: Condition = { romanceStage: { atLeast: 2 } };
/** A condition that never holds in town (another city's clear, never before town in the journey). */
const never: Condition = { cityCompleted: "nowhere" };

describe("check 9: a way to clear every city", () => {
  it("passes a finale's when that can be met", () => {
    expect(progressionErrors(town({ when: { sceneDone: "sc_a" } }))).toEqual([]);
    expect(progressionErrors(town({ when: { all: [{ sceneDone: "sc_a" }, { sceneDone: "sp_b" }, { sceneDone: "sp_c" }] } }))).toEqual([]);
    expect(kinds(town({ when: { sceneDone: "sc_a" } }))).toEqual([]);
  });

  it("stops a finale that can never show on the map, naming the city", () => {
    expect(progressionErrors(town({ when: { count: { name: "stories", atLeast: 3 } } }))[0]).toMatch(/^No way to clear city town: .*fin/);
    // The budget is 120: money >= 3000 is never met (3.9 (a)).
    expect(progressionErrors(town({ when: { money: { atLeast: 3000 } } }))).toHaveLength(1);
    // A special that waits for the finale, read by the finale: never.
    const cycle = town({ when: { sceneDone: "sp_b" } });
    expect(progressionErrors(cycle)).toEqual([]);
    expect(progressionErrors(withWhen(cycle, "sp_b", { cityCompleted: "town" }))).toHaveLength(1);
    // An item no scene gives is never held; one a scene gives is.
    expect(progressionErrors(town({ when: { item: { id: "key", is: "held" } } }))).toEqual([]);
    expect(progressionErrors(town({ when: { item: { id: "key", is: "held" } } }, { encounters: [], sceneItems: [] }))).toHaveLength(1);
  });

  it("reads a count (# on_done: count) by the scenes that add to it and can come (docs/17 stages 2b, 3c-1)", () => {
    const counting = (atLeast: number, repeat?: "always") => town({ when: { count: { name: "stories", atLeast } } }, {
      sceneCounts: ["sc_a", "sp_b", "sp_c"].map((sceneId) => ({ sceneId, cityId: "town", names: ["stories"], ...(repeat ? { repeat } : {}) })) });
    expect(progressionErrors(counting(3))).toEqual([]);
    expect(progressionErrors(counting(4))).toHaveLength(1);
    // A scene repeated always adds again and again.
    expect(progressionErrors(counting(9, "always"))).toEqual([]);
    // A counting map scene that never shows adds nothing.
    expect(progressionErrors(withWhen(counting(3), "sp_c", never))).toHaveLength(1);
    // The finale needs three of them: the cheapest three are its required spend (sc_a's fares and admission; the others cost nothing).
    expect(requiredCitySpend(counting(3), "town")).toEqual({ eventIds: ["fin", "sp_b", "sp_c", "sc_a"], money: 50 });
    expect(requiredCitySpend(counting(2), "town").money).toBe(0);
    // From the records: what is counted already, and the scenes done add no more.
    const now = (counts: Record<string, number>, done: string[]): ProgressionSnapshot => ({ ...startSnapshot(), exact: true, counts, encounters: new Set(done) });
    expect(canStillClearCity(counting(3), "town", now({ stories: 1 }, ["sc_a"]))).toBe(true);
    expect(canStillClearCity(counting(3), "town", now({ stories: 1 }, ["sc_a", "sp_b"]))).toBe(false);
  });

  it("reads a round trip's other city as visited before (行き来できる都市, 2026-11-29): its clear may come first", () => {
    // town is the first city; "side" comes after it in the journey's order. A finale of town that waits for side's clear never shows,
    // unless town's round trip goes to side (the party may come back from side at any time).
    const journey = { id: "trip", cities: [{ id: "town" }, { id: "side" }], initialBudget: 120 };
    const waits = town({ when: { cityCompleted: "side" } }, { journeys: [journey] });
    expect(progressionErrors(waits)[0]).toMatch(/^No way to clear city town/);
    expect(progressionErrors({ ...waits, roundTrips: [{ cityId: "town", roundTripCityId: "side" }] })).toEqual([]);
  });

  it("reads the romance parts without not as some day true and with not as true at the start", () => {
    expect(progressionErrors(town({ when: { couple: true } }))).toEqual([]);
    expect(progressionErrors(town({ when: { romanceStage: { atLeast: 4 } } }))).toEqual([]);
    expect(progressionErrors(town({ when: { not: { couple: true } } }))).toEqual([]);
  });
});

describe("check 9's warnings", () => {
  it("warns of a city cleared only through the romance, not when a quiz way is left", () => {
    expect(kinds(town({ when: { couple: true } }))).toContain("romance-only-city");
    expect(kinds(town({ when: { any: [{ sceneDone: "sp_c" }, { couple: true }] } }))).not.toContain("romance-only-city");
    // 2026-11-15: a confession that would succeed is a romance part too; so are a deferred answer and the stage.
    for (const when of [{ confessionReady: true }, { deferred: true }, stageTwo] as Condition[]) {
      expect(kinds(town({ when })), JSON.stringify(when)).toContain("romance-only-city");
      expect(progressionErrors(town({ when }))).toEqual([]);
    }
    // Stage 4b: the dates played are a count (`count dates >= N`) the date scenes add to: romance only when the dates wait for the romance.
    const dates: Condition = { count: { name: "dates", atLeast: 1 } };
    expect(progressionErrors(countedDate(town({ when: dates })))).toEqual([]);
    expect(kinds(countedDate(town({ when: dates })))).not.toContain("romance-only-city");
    expect(kinds(countedDate(town({ when: dates }), stageTwo))).toContain("romance-only-city");
    expect(progressionErrors(countedDate(town({ when: dates }), stageTwo))).toEqual([]);
    // No scene adds to it: never.
    expect(progressionErrors(town({ when: dates }))[0]).toMatch(/^No way to clear city town/);
  });

  it("warns of a clear that may never come again, not when another way is left", () => {
    for (const when of [{ money: { atLeast: 50 } }, { item: { id: "key", is: "held" } }, { not: { couple: true } }, { not: { sceneDone: "sc_a" } },
      // 2026-11-15, stage 4b: the dates played (a count) only rise.
      { count: { name: "dates", atMost: 1 } }, { not: { count: { name: "dates", atLeast: 2 } } }] as Condition[])
      expect(kinds(countedDate(town({ when }))), JSON.stringify(when)).toContain("clear-unreachable");
    expect(kinds(countedDate(town({ when: { all: [{ sceneDone: "sp_b" }, { count: { name: "dates", atLeast: 1 } }] } }))))
      .not.toContain("clear-unreachable");
    expect(kinds(town({ when: { any: [{ money: { atLeast: 50 } }, { sceneDone: "sp_b" }] } }))).not.toContain("clear-unreachable");
  });

  it("warns of clues at a landmark without an observation, naming what uses them", () => {
    const warnings = progressionWarnings(town(), [{ clueId: "clue_c", usedBy: "question q1" }], [{ landmarkId: "lm_c", clueIds: ["clue_c"] }]);
    expect(warnings.find((warning) => warning.kind === "unfindable-clue")?.message).toMatch(/lm_c .*clue_c, which no scene gives.*used by question q1/);
    expect(progressionWarnings(town(), [], [{ landmarkId: "lm_b", clueIds: ["clue_b"] }])).toEqual([]);
    // 4.3 (2026-11-18): a clue a scene gives or a reasoning quiz shows as case evidence is not unfindable; the rest still are.
    expect(progressionWarnings(town(), [], [{ landmarkId: "lm_c", clueIds: ["clue_c"] }], new Set(["clue_c"]))).toEqual([]);
    expect(progressionWarnings(town(), [], [{ landmarkId: "lm_c", clueIds: ["clue_c", "clue_d"] }], new Set(["clue_c"]))
      .map((warning) => warning.message)).toEqual([expect.stringMatching(/lists clue_d, which/)]);
  });

  it("warns of a map scene left after the epilogue in a journey that moves on after it", () => {
    const content = withoutDate(town({ when: { atLeast: { count: 2, of: [{ sceneDone: "sc_a" }, { sceneDone: "sp_b" }, { sceneDone: "sp_c" }] } } }));
    expect(kinds(content)).not.toContain("battle-after-epilogue");
    const moving = { ...content, journeys: [{ ...content.journeys[0], cityTransition: "after_epilogue" as const }] };
    expect(kinds(moving).filter((kind) => kind === "battle-after-epilogue")).toHaveLength(3);
    const all = { all: [{ sceneDone: "sc_a" }, { sceneDone: "sp_b" }, { sceneDone: "sp_c" }] };
    expect(kinds(withWhen(moving, "fin", all))).not.toContain("battle-after-epilogue");
    // A finale that needs only sc_a leaves the specials.
    expect(kinds(withWhen(moving, "fin", { sceneDone: "sc_a" })).filter((kind) => kind === "battle-after-epilogue")).toHaveLength(2);
  });

  it("warns when the budget may not cover the map scenes the clear needs after the other events", () => {
    // The finale needs sc_a (20 + 10 + 20); the date (a map scene the clear does not need) costs 60 at its cheapest: 120 - 60 >= 50, 90 - 60 < 50.
    const content = town({ when: { sceneDone: "sc_a" } });
    expect(kinds(content)).toEqual([]);
    const poor = { ...content, journeys: [{ ...content.journeys[0], initialBudget: 90 }] };
    expect(progressionWarnings(poor).find((warning) => warning.kind === "money-shortfall")?.message).toMatch(/city town: .*leaves 30.*cost at least 50: 20 short/);
  });
});

describe("from the current state (the exploration walk)", () => {
  const now = (change: Partial<ProgressionSnapshot>): ProgressionSnapshot => ({ ...startSnapshot(), exact: true, ...change });

  it("tells when a finale can no longer show on the map", () => {
    const content = town({ when: { not: { sceneDone: "sc_a" } } });
    expect(canStillClearCity(content, "town", now({}))).toBe(true);
    expect(canStillClearCity(content, "town", now({ encounters: new Set(["sc_a"]) }))).toBe(false);
    const couple = town({ when: { not: { couple: true } } });
    expect(canStillClearCity(couple, "town", now({ couple: true }))).toBe(false);
    // A cleared city stays cleared.
    expect(canStillClearCity(content, "town", now({ encounters: new Set(["sc_a"]), cities: new Set(["town"]) }))).toBe(true);
  });

  it("tells how much money the remaining required map scenes lack", () => {
    const content = town({ when: { sceneDone: "sc_a" } });
    expect(moneyShortNow(content, "town", now({ money: 60 }))).toBeUndefined();
    expect(moneyShortNow(content, "town", now({ money: 40 }))).toBe(10);
    expect(moneyShortNow(content, "town", now({ money: 0, encounters: new Set(["sc_a"]) }))).toBeUndefined();
  });
});

describe("check 9: the scenes the city\'s clear comes from (the epilogue\'s on_done: clear; 3.9 (d))", () => {
  // "town" is the journey's last city: its epilogue must be able to start.
  it("stops a city whose clear scenes can never come, and passes one that can", () => {
    expect(progressionErrors(town({}, { clearStarters: [{ sceneId: "fin", cityId: "town", mapSceneId: "fin" }] }))).toEqual([]);
    expect(progressionErrors(town({}, { clearStarters: [{ sceneId: "talk_a", cityId: "town", afterSceneIds: ["sc_a"] }] }))).toEqual([]);
    // Around a map scene (its # at: scene, the map scenes of its # at: place): once that scene can be played.
    expect(progressionErrors(town({}, { clearStarters: [{ sceneId: "talk_fin", cityId: "town", afterSceneIds: ["fin"] }] }))).toEqual([]);
    expect(progressionErrors(withWhen(town({}, { clearStarters: [{ sceneId: "talk_fin", cityId: "town", afterSceneIds: ["fin"] }] }), "fin", never)))
      .toHaveLength(1);
    // Its condition can never be met, or the scene it runs at is never played.
    expect(progressionErrors(town({}, { clearStarters: [{ sceneId: "talk_a", cityId: "town", afterSceneIds: ["sc_a"], when: never }] }))[0])
      .toMatch(/^No way to clear city town: .*talk_a/);
    expect(progressionErrors(town({}, { clearStarters: [{ sceneId: "talk_x", cityId: "town", afterSceneIds: ["sc_nowhere"] }] }))).toHaveLength(1);
  });

  it("reads a stage-4 starter by its moment: an arrival's scene by its condition at the city's start, a date's", () => {
    expect(progressionErrors(town({}, { clearStarters: [{ sceneId: "talk_arrive", cityId: "town", atArrival: true }] }))).toEqual([]);
    // The arrival comes once, before anything of the city is played: a quiz of the city is never played by then.
    expect(progressionErrors(town({}, { clearStarters: [{ sceneId: "talk_arrive", cityId: "town", atArrival: true, when: { sceneDone: "sc_a" } }] })))
      .toHaveLength(1);
    expect(progressionErrors(town({}, { clearStarters: [{ sceneId: "talk_any", cityId: "town", anytime: true, when: { sceneDone: "sc_a" } }] }))).toEqual([]);
    // Around a date (# at: scene dt; stage 4b: a date is a map scene): once the date can be played.
    expect(progressionErrors(town({}, { clearStarters: [{ sceneId: "talk_dt", cityId: "town", afterSceneIds: ["dt"] }] }))).toEqual([]);
    expect(progressionErrors(withWhen(town({}, { clearStarters: [{ sceneId: "talk_dt", cityId: "town", afterSceneIds: ["dt"] }] }), "dt", never)))
      .toHaveLength(1);
    // A starter with no moment that opens (a ticket counter without admission, a departure): never.
    expect(progressionErrors(town({}, { clearStarters: [{ sceneId: "talk_none", cityId: "town" }] }))).toHaveLength(1);
  });

  it("stops a city the player leaves by choice too (a city is left only after its clear), and warns where some plays lose it", () => {
    const twoCities = (starter: NonNullable<ProgressionContent["clearStarters"]>[number]) => town({}, {
      journeys: [{ id: "trip", cities: [{ id: "town" }, { id: "later" }], initialBudget: 120, cityTransition: "manual" }], clearStarters: [starter] });
    const never = twoCities({ sceneId: "talk_x", cityId: "town", afterSceneIds: ["sc_nowhere"] });
    expect(progressionErrors(never)[0]).toMatch(/^No way to clear city town: .*the city is left only after its clear \(A19\)$/);
    // Reached only while an item is still held (it can be given away for good).
    const fragile = town({}, { clearStarters: [{ sceneId: "talk_a", cityId: "town", afterSceneIds: ["sc_a"], when: { item: { id: "key", is: "held" } } }] });
    expect(progressionErrors(fragile)).toEqual([]);
    expect(kinds(fragile)).toContain("clear-unreachable");
    expect(kinds(town({}, { clearStarters: [{ sceneId: "fin", cityId: "town", mapSceneId: "fin" }] }))).not.toContain("clear-unreachable");
  });
});

describe("check 9 and items carried through the journey (the item design §2.5 7–9)", () => {
  // A two-city journey: "old" before "town"; the memo is old's item, carried through the journey ("carry": "journey").
  type Scene = NonNullable<ProgressionContent["sceneItems"]>[number];
  const scene = (sceneId: string, cityId: string, gives: string[], where: Pick<Scene, "at">, spends: string[] = []): Scene =>
    ({ sceneId, cityId, gives, spends, ...where });
  const arrival = scene("old_arrival", "old", ["memo"], { at: [{ arrive: "old" }] });
  const carried = (when: Condition, items: Partial<ProgressionContent> = {}) => town({ when }, {
    journeys: [{ id: "trip", cities: [{ id: "old" }, { id: "town" }], initialBudget: 120, cityTransition: "after_epilogue" }],
    items: [{ id: "key", cityId: "town" }, { id: "memo", cityId: "old", carry: "journey" }, { id: "letter", cityId: "old" }],
    sceneItems: [arrival], ...items,
  });
  const held: Condition = { item: { id: "memo", is: "held" } };
  const keyHeld: Condition = { item: { id: "key", is: "held" } };

  it("7: counts an earlier city's carried item as held some day when a scene there can give it", () => {
    expect(progressionErrors(carried(held))).toEqual([]);
    // No scene of old gives it: never held.
    expect(progressionErrors(carried(held, { sceneItems: [] }))[0]).toMatch(/^No way to clear city town: /);
    // Given only by old's epilogue (a scene that clears old; docs/17 stage 2c-3b), which old (no scene leads to it) never reaches; by a
    // map scene of old that never shows (docs/17 stage 3c-1).
    expect(progressionErrors(carried(held, { sceneItems: [scene("old_epilogue", "old", ["memo"], {})], clearSceneIds: ["old_epilogue"] }))).toHaveLength(1);
    // (The finale keeps its # when: (memo held): the map scenes given here replace town's.)
    const neverShown = town({ when: held }).mapScenes.concat({ id: "sc_never", cityId: "old", when: never });
    expect(progressionErrors(carried(held, { sceneItems: [scene("sc_never", "old", ["memo"], {})], mapScenes: neverShown }))).toHaveLength(1);
  });

  it("7: holds a scene's item back until its map scene or its moment comes", () => {
    // The city's epilogue is the scene "epilogue" (it clears town; docs/17 stage 2c-3b).
    const keyFrom = (where: Pick<Scene, "at">, sceneId = "giver") =>
      progressionErrors(town({ when: keyHeld }, { encounters: [], sceneItems: [scene(sceneId, "town", ["key"], where)], clearSceneIds: ["epilogue"] }));
    // A map scene gives once it is played (a date too: stage 4b); the finale's scene (docs/17 stage 2c-3a) and the epilogue: never in time.
    expect(keyFrom({}, "sp_b")).toEqual([]);
    expect(keyFrom({}, "dt")).toEqual([]);
    expect(keyFrom({}, "fin")).toHaveLength(1);
    expect(keyFrom({}, "epilogue")).toHaveLength(1);
    // An inserted scene: around a map scene the city reaches, at the hotel; around the city's own finale or epilogue scene
    // (# at: scene; docs/17 stages 2c-3a, 2c-3b), or at its departure: never in time.
    expect(keyFrom({ at: [{ scene: "sc_a" }] })).toEqual([]);
    // Around a map scene that never shows (docs/17 stage 3c-2; before, a visit to a landmark without a map event): never.
    expect(progressionErrors(withWhen(town({ when: keyHeld }, { encounters: [], sceneItems: [scene("giver", "town", ["key"], { at: [{ scene: "sp_c" }] })],
      clearSceneIds: ["epilogue"] }), "sp_c", never))).toHaveLength(1);
    expect(keyFrom({ at: [{ hotel: "hotel" }] })).toEqual([]);
    for (const moment of [{ scene: "fin" }, { scene: "epilogue" }, { depart: "town" }] as Record<string, string>[])
      expect(keyFrom({ at: [moment] })[0], JSON.stringify(moment)).toMatch(/^No way to clear city town: /);
    // A place's scene runs at its map scenes: the finale's place waits for the finale's scene; the date's place, for the date.
    expect(keyFrom({ at: [{ place: "pf" }] })).toHaveLength(1);
    expect(keyFrom({ at: [{ place: "pd" }] })).toEqual([]);
    // Any of its moments gives it.
    expect(keyFrom({ at: [{ scene: "fin" }, { scene: "sc_a" }] })).toEqual([]);
    // The inserted scene's encounter (same ID) does not give it at any time.
    const insertedEncounter = town({ when: keyHeld }, { encounters: [{ id: "giver", cityId: "town" }],
      sceneItems: [scene("giver", "town", ["key"], { at: [{ scene: "fin" }] })] });
    expect(progressionErrors(insertedEncounter)).toHaveLength(1);
  });

  it("9 (dates): an item only a date gives needs the romance when the date waits for it (stage 4b: a date is a map scene)", () => {
    for (const where of [{}, { at: [{ scene: "dt" }] }] as Pick<Scene, "at">[]) {
      const sceneId = where.at ? "dt_photo" : "dt";
      const content = town({ when: keyHeld }, { encounters: [], sceneItems: [scene(sceneId, "town", ["key"], where)] });
      expect(progressionErrors(content), JSON.stringify(where)).toEqual([]);
      expect(kinds(content), JSON.stringify(where)).not.toContain("romance-only-city");
      expect(kinds(withWhen(content, "dt", stageTwo)), JSON.stringify(where)).toContain("romance-only-city");
      expect(progressionErrors(withWhen(content, "dt", stageTwo)), JSON.stringify(where)).toEqual([]);
    }
    // A carried item an earlier city's date gives: the later city too.
    const oldDate = (gives: Scene) => carried(held, { sceneItems: [gives],
      mapScenes: [...town({ when: held }).mapScenes, { id: "old_dt", cityId: "old", when: stageTwo }] });
    expect(kinds(oldDate(scene("old_dt", "old", ["memo"], {})))).toContain("romance-only-city");
    expect(kinds(oldDate(scene("old_photo", "old", ["memo"], { at: [{ scene: "old_dt" }] })))).toContain("romance-only-city");
    expect(kinds(carried(held))).not.toContain("romance-only-city");
  });

  it("8: warns when an earlier city's choice can give a carried item away that the finale needs held, unless another way is left", () => {
    expect(kinds(carried(held))).not.toContain("clear-unreachable");
    const spent = carried(held, { sceneItems: [arrival, scene("old_hotel", "old", [], { at: [{ hotel: "old_hotel" }] }, ["memo"])] });
    expect(progressionErrors(spent)).toEqual([]);
    expect(progressionWarnings(spent).find((warning) => warning.kind === "clear-unreachable")?.message)
      .toMatch(/^The clear of city town may become impossible in some plays: .*an item carried through the journey also by a choice in an earlier city/);
    expect(kinds(withWhen(spent, "fin", { any: [held, { sceneDone: "sp_b" }] }))).not.toContain("clear-unreachable");
  });

  it("9: warns when a city's clear needs an earlier city's item that only an optional scene there gives, unless another way is left", () => {
    // An arrival's or battle's item (here old's arrival): a start at town has played it.
    expect(kinds(carried(held))).not.toContain("earlier-item-start");
    // A scene around an earlier city's date (# at: scene old_dt; stage 4b: a date is a map scene of old).
    const base = town({ when: held });
    const datedOld = (sceneItems: Scene[], when: Condition = held) => carried(when, { sceneItems,
      mapScenes: [...town({ when }).mapScenes, { id: "old_dt", cityId: "old" }] });
    const fromDate = datedOld([scene("old_photo", "old", ["memo"], { at: [{ scene: "old_dt" }] })]);
    expect(progressionWarnings(fromDate).find((item) => item.kind === "earlier-item-start")?.message)
      .toMatch(/^City town needs an item from an earlier city that only an optional inserted scene or encounter there gives: its clear .*only with memo; .*main path only/);
    // A landmark's scene's item (its guide is in it, docs/17 stage 3b): a start at town has played it on the main path.
    const oldVisit = (sceneItems: Scene[]) => carried(held, {
      sceneItems, mapScenes: [...base.mapScenes, { id: "sc_old", cityId: "old" }],
      landmarks: [...base.landmarks, { id: "lm_old", cityId: "old" }],
    });
    expect(kinds(oldVisit([scene("sc_old", "old", ["memo"], {})]))).not.toContain("earlier-item-start");
    // An epilogue's item: a start at town reads old's epilogue in either way of moving on (departFromClearedCity). The epilogue is a
    // scene that clears old, opened by the # then: of old's finale scene (docs/17 stage 2c-3b).
    const oldEpilogue = (cityTransition: "manual" | "after_epilogue") => carried(held, {
      journeys: [{ id: "trip", cities: [{ id: "old" }, { id: "town" }], initialBudget: 120, cityTransition }],
      sceneItems: [scene("old_epilogue", "old", ["memo"], {})], clearSceneIds: ["old_epilogue"],
      clearStarters: [...base.clearStarters!, { sceneId: "fin_old", cityId: "old", mapSceneId: "fin_old" }],
      mapScenes: [...base.mapScenes, { id: "fin_old", cityId: "old" }],
    });
    for (const cityTransition of ["manual", "after_epilogue"] as const) expect(progressionErrors(oldEpilogue(cityTransition)), cityTransition).toEqual([]);
    for (const cityTransition of ["manual", "after_epilogue"] as const) expect(kinds(oldEpilogue(cityTransition)), cityTransition).not.toContain("earlier-item-start");
    // The history of an earlier city's ordinary item that no main scene gives.
    expect(kinds(carried({ item: { id: "letter", is: "gifted" } }))).toContain("earlier-item-start");
    expect(kinds(datedOld([scene("old_photo", "old", ["memo"], { at: [{ scene: "old_dt" }] })], { any: [held, { sceneDone: "sp_b" }] })))
      .not.toContain("earlier-item-start");
    expect(kinds(carried(keyHeld))).not.toContain("earlier-item-start");
  });

  it("reads a carried item from the walk's exact records: held is held; given or used here while it is still held", () => {
    const now = (items: Record<string, string>): ProgressionSnapshot => ({ ...startSnapshot(), exact: true, items, cities: new Set(["old"]) });
    expect(canStillClearCity(carried(held), "town", now({ memo: "held" }))).toBe(true);
    expect(canStillClearCity(carried(held), "town", now({ memo: "gifted" }))).toBe(false);
    expect(canStillClearCity(carried(held), "town", now({}))).toBe(false);
    const giveHere = carried({ item: { id: "memo", is: "gifted" } }, { sceneItems: [arrival, scene("town_give", "town", [], { at: [{ hotel: "hotel" }] }, ["memo"])] });
    expect(canStillClearCity(giveHere, "town", now({ memo: "held" }))).toBe(true);
    expect(canStillClearCity(giveHere, "town", now({ memo: "used" }))).toBe(false);
  });

  it("reads the scene list content:build makes (sceneItemsOf): the scenes' moments", () => {
    const listed = sceneItemsOf([
      { id: "a_arrival", cityId: "old", at: [{ arrive: "old" }], done: { items: ["memo"] }, options: [] },
      { id: "talk", cityId: "old", at: [{ scene: "old_finale" }], done: {}, options: [{ give: { item: "memo" } }, { use: "letter" }, {}] },
      { id: "plain", cityId: "old", at: [{ hotel: "h" }], done: {}, options: [{}] },
    ]);
    expect(listed).toEqual([
      { sceneId: "a_arrival", cityId: "old", gives: ["memo"], spends: [], at: [{ arrive: "old" }] },
      { sceneId: "talk", cityId: "old", gives: [], spends: ["memo", "letter"], at: [{ scene: "old_finale" }] },
    ]);
  });
});

describe("check 10: an event at a tour-only place (tour stage 2a)", () => {
  // sc_a's place "pa" is reached only on a tour; the finale needs sc_a.
  const toured = (tours: NonNullable<ProgressionContent["tours"]>, extra: Partial<ProgressionContent> = {}) => {
    const base = town({ when: { sceneDone: "sc_a" } }, extra);
    return { ...base, travel: base.travel.map((item) => ({ ...item, tourOnlyPlaceIds: ["pa"] })), tours };
  };
  const tour = (offers: { when?: Condition; price: number }[], when?: Condition) =>
    ({ id: "tr_a", cityId: "town", ...(when ? { when } : {}), offers, eventIds: ["sc_a"] });

  it("stops a city whose required tour-only event no tour reaches, and passes one a tour reaches", () => {
    expect(progressionErrors(toured([]))[0]).toMatch(/^No way to clear city town: .*never shown on the map: sc_a/);
    expect(progressionErrors(toured([tour([{ price: 50 }])]))).toEqual([]);
    // Another city's tour does not count.
    expect(progressionErrors(toured([{ ...tour([{ price: 50 }]), cityId: "elsewhere" }]))).toHaveLength(1);
  });

  it("reads the tour's and its offers' conditions: one offer that can come is enough", () => {
    expect(progressionErrors(toured([tour([{ price: 50, when: never }])]))).toHaveLength(1);
    expect(progressionErrors(toured([tour([{ price: 50, when: never }, { price: 80, when: { sceneDone: "sp_b" } }])]))).toEqual([]);
    expect(progressionErrors(toured([tour([{ price: 50 }], never)]))).toHaveLength(1);
    // A tour whose other event step can never show does not reach this one either.
    const both = { ...tour([{ price: 50 }]), eventIds: ["sc_a", "sp_b"] };
    expect(progressionErrors(toured([both]))).toEqual([]);
    expect(progressionErrors(withWhen(toured([both]), "sp_b", never))).toHaveLength(1);
  });

  it("counts a tour-only event at its tour's cheapest offer without a condition, and the map scenes' payments", () => {
    // sc_a by the map: 20 + 20 + 10 (fares and admission); the finale has no fare or admission here.
    expect(requiredCitySpend(town({ when: { sceneDone: "sc_a" } }), "town")).toEqual({ eventIds: ["fin", "sc_a"], money: 50 });
    expect(requiredCitySpend(toured([tour([{ price: 300 }, { price: 200, when: { sceneDone: "sp_b" } }, { price: 250 }])]), "town").money).toBe(250);
    expect(requiredCitySpend(toured([tour([{ price: 200, when: { sceneDone: "sp_b" } }])]), "town").money).toBe(200);
    expect(requiredCitySpend(toured([tour([{ price: 250 }])], { mainPayments: { sc_a: 30, fin: 5 } }), "town").money).toBe(285);
    // The money warning reads the same: a budget of 120 does not cover a 250 tour.
    expect(kinds(toured([tour([{ price: 250 }])]))).toContain("money-shortfall");
    expect(kinds(toured([tour([{ price: 60 }])]))).not.toContain("money-shortfall");
  });

  it("reads a tour file's shape: its event steps' events in order", () => {
    expect(tourProgression({ id: "tr", cityId: "town", offers: [{ price: 1, when: { sceneDone: "sp_b" } }],
      steps: [{ kind: "leg" }, { kind: "event", eventId: "sc_a" }, { kind: "leg" }, { kind: "event", eventId: "sp_c" }] }))
      .toEqual({ id: "tr", cityId: "town", offers: [{ price: 1, when: { sceneDone: "sp_b" } }], eventIds: ["sc_a", "sp_c"] });
  });
});

describe("the condition clue <ID> (2026-11-18): a clue a scene gives or an observation finds", () => {
  const now = (change: Partial<ProgressionSnapshot>): ProgressionSnapshot => ({ ...startSnapshot(), exact: true, ...change });
  // lm_b's observation is opened (sp_b, its quiz, opens it), lm_c's by no scene.
  const clues = [{ id: "clue_b", landmarkId: "lm_b" }, { id: "clue_c", landmarkId: "lm_c" }];
  type Scene = Parameters<typeof sceneItemsOf>[0][number];
  const scene = (change: Partial<Scene>): Scene => ({ id: "tk", cityId: "town", at: [{ scene: "sc_a" }], done: {}, options: [], ...change });
  // The observers of town (sc_a, sp_b) stay with the scenes that give clues.
  const heardBy = (...list: Scene[]) => ({ clues, sceneItems: [...town().sceneItems!.filter((item) => item.observe), ...sceneItemsOf(list)] });
  const reading = (id: string, extra: Partial<ProgressionContent> = {}) => town({ when: { clue: id } }, { clues, ...extra });

  it("stops a finale that reads a clue nothing records, and passes one an observation finds or a scene gives before the finale", () => {
    expect(progressionErrors(reading("clue_x"))).toHaveLength(1);
    expect(progressionErrors(reading("clue_c"))[0]).toMatch(/^No way to clear city town/);
    expect(progressionErrors(reading("clue_b"))).toEqual([]);
    expect(progressionErrors(reading("clue_c", heardBy(scene({ options: [{ clues: ["clue_c"] }] }))))).toEqual([]);
    expect(progressionErrors(reading("clue_c", heardBy(scene({ done: { clues: ["clue_c"] } }))))).toEqual([]);
    // A landmark's scene gives it once it can be played; a departure's scene only after the clear.
    expect(progressionErrors(reading("clue_c", heardBy(scene({ id: "sp_b", at: [], options: [{ clues: ["clue_c"] }] }))))).toEqual([]);
    expect(progressionErrors(reading("clue_c", heardBy(scene({ at: [{ depart: "town" }], done: { clues: ["clue_c"] } }))))).toHaveLength(1);
    // A clue never turns back: it counts as met for good (no "may never come again" warning).
    expect(kinds(reading("clue_b"))).not.toContain("clear-unreachable");
  });

  it("lists a scene's clues with its repetition (sceneItemsOf), and only scenes that give an item or a clue", () => {
    expect(sceneItemsOf([scene({ repeat: "always", options: [{ clues: ["clue_c"] }, { clues: ["clue_c", "clue_b"] }], done: { clues: ["clue_b"] } }),
      scene({ id: "plain" })])).toEqual([{ sceneId: "tk", cityId: "town", gives: [], spends: [], clues: ["clue_b", "clue_c"], choiceClues: ["clue_c", "clue_b"],
      repeat: "always", at: [{ scene: "sc_a" }] }]);
  });

  it("from the real records (the walk): a clue recorded stays; a scene played once and done without it gives it no more", () => {
    const once = reading("clue_c", heardBy(scene({ options: [{ clues: ["clue_c"] }, {}] })));
    expect(canStillClearCity(once, "town", now({}))).toBe(true);
    expect(canStillClearCity(once, "town", now({ encounters: new Set(["tk"]) }))).toBe(false);
    expect(canStillClearCity(once, "town", now({ encounters: new Set(["tk"]), clues: new Set(["clue_c"]) }))).toBe(true);
    // Ended with 「また今度」 (seen, not done) it comes again; a scene repeated always comes again too.
    expect(canStillClearCity(once, "town", now({ seenEncounters: new Set(["tk"]) }))).toBe(true);
    const always = reading("clue_c", heardBy(scene({ repeat: "always", options: [{ clues: ["clue_c"] }] })));
    expect(canStillClearCity(always, "town", now({ encounters: new Set(["tk"]) }))).toBe(true);
    // A landmark's scene gives it on its first play only.
    const quiz = reading("clue_c", heardBy(scene({ id: "sp_b", at: [], options: [{ clues: ["clue_c"] }] })));
    expect(canStillClearCity(quiz, "town", now({}))).toBe(true);
    expect(canStillClearCity(quiz, "town", now({ encounters: new Set(["sp_b"]) }))).toBe(false);
    // An observation is never counted as over.
    expect(canStillClearCity(reading("clue_b"), "town", now({ encounters: new Set(["sp_b"]) }))).toBe(true);
  });

  it("from the real records: a date (a map scene, stage 4b) played once gives no more; one repeated always comes again", () => {
    const dated = (repeat?: "always") => reading("clue_c", heardBy(scene({ id: "dt", at: [], ...(repeat ? { repeat } : {}), options: [{ clues: ["clue_c"] }, {}] })));
    expect(canStillClearCity(dated(), "town", now({}))).toBe(true);
    expect(canStillClearCity(dated(), "town", now({ encounters: new Set(["dt"]) }))).toBe(false);
    expect(canStillClearCity(dated("always"), "town", now({ encounters: new Set(["dt"]) }))).toBe(true);
    // A date that never shows on the map gives nothing.
    expect(canStillClearCity(withWhen(dated(), "dt", never), "town", now({}))).toBe(false);
  });

  it("reads a clue an earlier city's scene gives as unknown from the city's start, and fixed in the real records", () => {
    const content = reading("clue_c", {
      journeys: [{ id: "trip", cities: [{ id: "old" }, { id: "town" }], initialBudget: 120 }],
      ...heardBy(scene({ id: "old_talk", cityId: "old", at: [{ hotel: "any" }], options: [{ clues: ["clue_c"] }] })),
    });
    expect(progressionErrors(content)).toEqual([]);
    expect(canStillClearCity(content, "town", now({ cities: new Set(["old"]) }))).toBe(false);
    expect(canStillClearCity(content, "town", now({ cities: new Set(["old"]), clues: new Set(["clue_c"]) }))).toBe(true);
    // A later city's scene never gives it in time.
    const later = reading("clue_c", {
      journeys: [{ id: "trip", cities: [{ id: "town" }, { id: "later" }], initialBudget: 120 }],
      ...heardBy(scene({ id: "later_talk", cityId: "later", at: [{ hotel: "any" }], options: [{ clues: ["clue_c"] }] })),
    });
    expect(progressionErrors(later)).toHaveLength(1);
  });

  it("reads an earlier city's clue as its source comes there: only an optional scene's warns (romance only, a later-city start), a quiz's does not", () => {
    const base = town({ when: { clue: "clue_c" } });
    const earlier = (given: Scene, extra: Partial<ProgressionContent> = {}) => reading("clue_c", {
      journeys: [{ id: "trip", cities: [{ id: "old" }, { id: "town" }], initialBudget: 120 }],
      mapScenes: [...base.mapScenes, { id: "sc_old", cityId: "old" }, { id: "old_dt", cityId: "old", when: stageTwo }],
      landmarks: [...base.landmarks, { id: "lm_old", cityId: "old" }],
      ...heardBy(given), ...extra,
    });
    // A scene around a date of old (# at: scene old_dt) that waits for the romance stage (stage 4b: the date is a map scene of old).
    const fromDate = earlier(scene({ id: "old_dt_talk", cityId: "old", at: [{ scene: "old_dt" }], done: { clues: ["clue_c"] } }));
    expect(progressionErrors(fromDate)).toEqual([]);
    expect(kinds(fromDate)).toEqual(expect.arrayContaining(["romance-only-city", "earlier-item-start"]));
    expect(progressionWarnings(fromDate).find((item) => item.kind === "earlier-item-start")?.message)
      .toMatch(/^City town needs a clue from an earlier city that only an optional inserted scene or encounter there gives: .*only with clue_c; .*may lack the clue/);
    // The earlier city's landmark scene gives it: on every way, and on a later-city start's main path.
    const fromBattle = earlier(scene({ id: "sc_old", cityId: "old", at: [], options: [{ clues: ["clue_c"] }] }));
    expect(progressionErrors(fromBattle)).toEqual([]);
    expect(kinds(fromBattle)).not.toContain("romance-only-city");
    expect(kinds(fromBattle)).not.toContain("earlier-item-start");
    // A source that never comes in the earlier city (a departure there, after a clear it does not have): no way to clear town.
    expect(progressionErrors(earlier(scene({ id: "old_depart", cityId: "old", at: [{ depart: "old" }], done: { clues: ["clue_c"] } })))).toHaveLength(1);
  });
});
