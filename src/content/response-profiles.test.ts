import { describe, expect, it } from "vitest";
import { zodIssues } from "../../tests/fixtures/zod-issues";
import profileData from "./generated/content/romance/response_profiles.json";
import { responseProfileCatalogSchema } from "./schemas";
import { compileInk, validateNoInkRandom } from "../../scripts/ink-validation";

const profile = profileData.profiles[0];

describe("romance response profile contract", () => {
  it("accepts the configured profiles", () => {
    expect(responseProfileCatalogSchema.parse(profileData).profiles.length).toBeGreaterThan(0);
  });

  const chanceOrder = { code: "custom", path: ["profiles", 0], message: "Expected minChance <= baseChance <= maxChance" };
  it.each([
    ["chance below zero", (p: any) => { p.baseChance = -1; }, [{ code: "too_small", path: ["profiles", 0, "baseChance"], minimum: 0 }, chanceOrder]],
    ["chance above 100", (p: any) => { p.maxChance = 101; }, [{ code: "too_big", path: ["profiles", 0, "maxChance"], maximum: 100 }]],
    ["minimum above base", (p: any) => { p.minChance = p.baseChance + 1; }, [chanceOrder]],
    ["base above maximum", (p: any) => { p.maxChance = p.baseChance - 1; }, [chanceOrder]],
    ["inverted delta range", (p: any) => { p.positive.trust = [3, 2]; },
      [{ code: "custom", path: ["profiles", 0, "positive", "trust"], message: "Delta range minimum exceeds maximum" }]],
    ["unknown stat", (p: any) => { p.negative.luck = [0, 1]; }, [{ code: "unrecognized_keys", path: ["profiles", 0, "negative"], keys: ["luck"] }]],
  ])("rejects %s", (_label, mutate, issues) => {
    const copy = structuredClone(profile);
    mutate(copy);
    expect(() => responseProfileCatalogSchema.parse({ schemaVersion: 1, profiles: [copy] })).toThrow(zodIssues(...issues));
  });
});

describe("Ink randomness in romance", () => {
  it.each([
    ["RANDOM", "VAR number = 0\n~ number = RANDOM(1, 2)\n"],
    ["SEED_RANDOM", "~ SEED_RANDOM(1)\n"],
    ["LIST_RANDOM", "LIST items = a, b\nVAR number = 0\n~ number = LIST_RANDOM(items)\n"],
  ])("rejects the compiled %s call", (name, source) => {
    expect(() => validateNoInkRandom(compileInk(`${source}会話。\n-> END\n`))).toThrow(name);
  });

  // A shuffle picks by Ink's own roll (2026-11-30); the sequences that follow the visits stay.
  it("rejects a shuffle, and allows the other sequences", () => {
    expect(() => validateNoInkRandom(compileInk("{~はい|いいえ}。\n-> END\n"))).toThrow("{~…} (a shuffle)");
    expect(() => validateNoInkRandom(compileInk("{はい|いいえ}。{&朝|夜}。{!一度だけ}。\n-> END\n"))).not.toThrow();
  });

  it("allows names in comments, strings and dialogue", () => {
    const source = `// RANDOM(1, 2) はコメント
/* SEED_RANDOM(1)
LIST_RANDOM(items) もコメント */
VAR message = "RANDOM(1, 2)"
台詞にも RANDOM(1, 2) と書ける。
-> END
`;
    expect(() => validateNoInkRandom(compileInk(source))).not.toThrow();
  });
});
