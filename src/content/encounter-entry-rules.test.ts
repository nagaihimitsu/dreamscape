import { describe, expect, it } from "vitest";
import { zodIssues } from "../../tests/fixtures/zod-issues";
import ruleData from "./generated/content/encounters/entry-rules.json";
import { encounterEntryRulesSchema } from "./encounter-entry-rules";
import { createGame } from "../domain/game";
import { encounterOffered } from "../../tests/fixtures/encounter-moment";

describe("location-based encounters", () => {
  it("parses the rules content:build writes and refuses what no game can use", () => {
    const rules = encounterEntryRulesSchema.parse(ruleData);
    expect(rules.schemaVersion).toBe(2);
    expect(() => encounterEntryRulesSchema.parse({ ...rules, entries: [...rules.entries, rules.entries[0]] })).toThrow(zodIssues({ code: "custom", message: "Duplicate encounter entry rule" }));
    // Milan's broken string is a place file's knot: its head tags give the rule (after the Duomo's main part, +1, its # when:).
    expect(rules.entries.find((entry) => entry.encounterId === "duomo_string"))
      .toEqual({ encounterId: "duomo_string", priority: 1, when: { episodeCompleted: "milano_duomo_episode" } });
    // `priority` and `when` are optional.
    expect(encounterEntryRulesSchema.safeParse({ schemaVersion: 2, entries: [{ encounterId: "duomo_string" }] }).success).toBe(true);
    // The head tags' place at the landmark's visit: a non-zero priority or one of the moments after a part.
    for (const priority of [-2, 1, "after observe", "after guide", "after battle", "after date", "after logo"])
      expect(encounterEntryRulesSchema.safeParse({ schemaVersion: 2, entries: [{ encounterId: "duomo_string", priority }] }).success, String(priority)).toBe(true);
    for (const priority of [0, 1.5, "after tour"])
      expect(encounterEntryRulesSchema.safeParse({ schemaVersion: 2, entries: [{ encounterId: "duomo_string", priority }] }).success, String(priority)).toBe(false);
    expect(encounterEntryRulesSchema.safeParse({ schemaVersion: 2, entries: [{ encounterId: "duomo_string", when: { spell: "x" } }] }).error?.issues[0].message)
      .toBe("Unknown condition part: spell");
    // The JSON form's own moment and its quiz after the landmark's battle (removed, docs/17 stage 1), version 1 and its fields are refused.
    expect(encounterEntryRulesSchema.safeParse({ ...rules, schemaVersion: 1 }).success).toBe(false);
    for (const old of [{ at: ["observe"] }, { quizAfterLandmarkBattle: true }, { landmarkId: "duomo_milano" }, { storyId: "encounters/milano_duomo_string" },
      { completedEpisodeId: "milano_duomo_episode" }, { completedStoryBattleId: "milano_la_scala_b01" }])
      expect(encounterEntryRulesSchema.safeParse({ schemaVersion: 2, entries: [{ encounterId: "duomo_string", ...old }] }).error?.issues[0].message).toMatch(/Unrecognized key/);
  });

  it("offers the Galleria's wish in its first observation and its ticket talk only after the wish, and the Brera student with no condition", () => {
    const fresh = createGame("たいち", "あゆみ");
    const afterDuomo = { ...fresh, completedEpisodeIds: ["milano_duomo_episode"] };
    expect(encounterOffered(afterDuomo, "milano_galleria_ticket_gift")).toEqual({ available: false, reason: "この場所を訪れたあとに出会えます。" });
    // The Galleria's wish is met in its first observation; its ticket talk after it.
    expect(encounterOffered(afterDuomo, "galleria_fortune")).toEqual({ available: true, reason: "" });
    const afterWish = { ...afterDuomo, completedEncounterIds: ["galleria_fortune"], seenEncounterIds: ["galleria_fortune"] };
    expect(encounterOffered(afterWish, "milano_galleria_ticket_gift")).toEqual({ available: true, reason: "" });
    expect(encounterOffered(fresh, "brera_sitter")).toEqual({ available: true, reason: "" });
  });
});
