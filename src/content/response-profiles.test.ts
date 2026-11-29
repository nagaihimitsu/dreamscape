import { describe, expect, it } from "vitest";
import { zodIssues } from "../../tests/fixtures/zod-issues";
import profileData from "./generated/content/romance/response_profiles.json";
import { responseProfileCatalogSchema } from "./schemas";
import { compileInk, validateNoInkRandom, validateStory } from "../../scripts/ink-validation";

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

const context = { effectIds: ["effect_a", "effect_b", "effect_c"], backgroundIds: [], emotionIds: [] };
const effects = ["effect_a", "effect_b", "effect_c"].map((id) => ({ id, affectionDelta: 0, responseProfileId: "attentive" }));
const header = `VAR player_name = ""
VAR heroine_name = ""
VAR romance_result = "neutral"
VAR affection_delta = 0
VAR trust_delta = 0
VAR spark_delta = 0
`;
const choices = ["a", "b", "c"].map((c) => `* [選択${c}]
    # effect: effect_${c}
    {romance_result == "positive":
        届いた${c}。
    - else:
        届かなかった${c}。
    }
    -> END
`).join("\n");

function validate(source: string, onWarning?: (message: string) => void) {
  return validateStory(compileInk(source), context,
    { choiceCount: 1, effectCount: 1, kind: "special" }, {}, effects, undefined,
    { available: [], known: [] }, true, undefined, undefined, onWarning);
}

describe("random reaction Ink validation", () => {
  it("executes all three choices with both reactions", () => {
    expect(validate(header + choices)).toBe(6);
  });

  it("rejects a missing choice effect", () => {
    expect(() => validate(header + choices.replace("    # effect: effect_a\n", ""))).toThrow(/exactly one effect/);
  });

  it("rejects multiple effects on a choice", () => {
    expect(() => validate(header + choices.replace("    # effect: effect_a", "    # effect: effect_a\n    # effect: effect_b"))).toThrow(/exactly one effect/);
  });

  it("rejects an undeclared result variable", () => {
    expect(() => validate(header.replace('VAR romance_result = "neutral"\n', "") + choices)).toThrow(/Unresolved variable: romance_result/);
  });

  it("rejects an effect without a response profile", () => {
    const input = effects.map((effect) => ({ id: effect.id, affectionDelta: 0 }));
    expect(() => validateStory(compileInk(header + choices), context,
      { choiceCount: 1, effectCount: 1, kind: "special" }, {}, input, undefined,
      { available: [], known: [] }, true)).toThrow(/needs a response profile/);
  });

  it("warns, without stopping, about reaction paths that show the same dialogue (decision 39)", () => {
    const warnings: string[] = [];
    expect(() => validate(header + choices.replace("届かなかったa。", "届いたa。"), (message) => warnings.push(message))).not.toThrow();
    expect(warnings).toHaveLength(1);
    expect(warnings[0]).toContain("read the same");
  });

  it("rejects choice effects that depend on the hidden outcome", () => {
    const variableEffect = choices.replace(
      '    # effect: effect_a\n    {romance_result == "positive":\n        届いたa。\n    - else:\n        届かなかったa。',
      '    {romance_result == "positive":\n        # effect: effect_a\n        届いたa。\n    - else:\n        # effect: effect_b\n        届かなかったa。',
    );
    expect(() => validate(header + variableEffect)).toThrow(/must not depend/);
  });
});

describe("shared normal-date choice effects", () => {
  const first = "common_date_first_attentive";
  const second = "common_date_second_attentive";
  const sharedContext = { effectIds: [first, second], backgroundIds: [], emotionIds: [] };
  const sharedEffects = [first, second].map((id) => ({ id, affectionDelta: 0, responseProfileId: "attentive" }));
  const source = (id: string) => header + ["a", "b", "c"].map((c) => `* [選択${c}]
    # effect: ${id}
    {romance_result == "positive":
        届いた${c}。
    - else:
        届かなかった${c}。
    }
    -> END
`).join("\n");
  const check = (id: string, kind: "normal" | "special") => validateStory(
    compileInk(source(id)), sharedContext,
    { choiceCount: 1, effectCount: 1, kind }, {}, sharedEffects, undefined,
    { available: [], known: [] }, true,
  );

  it("permits a shared effect in the first normal-date choice", () => {
    expect(check(first, "normal")).toBe(6);
  });
  it("rejects a second-choice effect in the first choice", () => {
    expect(() => check(second, "normal")).toThrow(/wrong choice/);
  });
  it("rejects shared normal-date effects in special events", () => {
    expect(() => check(first, "special")).toThrow(/wrong choice/);
  });
});
