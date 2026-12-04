import { describe, expect, it } from "vitest";
import { balance, dates, progression } from "../content";
import { getJourney } from "../content/journeys";
import { createGame, validateGameState, type GameState } from "./game";
import { canConfessSuccessfully } from "./conditions";
import { confessionThresholds, DEFAULT_DIFFICULTY, difficultyOf, economyLevelLabel, startingBudget } from "./difficulty";

// The difficulty (2026-11-19 user decision; src/domain/difficulty.ts): how tight money is, chosen when a journey starts
// (the quizzes' English levels went with the Japanese-only quizzes, docs/16 stage 4b).

const restore = (state: GameState) => validateGameState(JSON.parse(JSON.stringify(state)));

describe("the difficulty's money", () => {
  const journey = getJourney("golden_triangle")!;
  const india = (economy: "relaxed" | "standard" | "tight") =>
    createGame("たいち", "あゆみ", { journeyId: "golden_triangle", difficulty: { economy } });

  it("starts at ふつう, and keeps what was chosen in the save", () => {
    const state = createGame();
    expect(state.difficulty).toEqual(DEFAULT_DIFFICULTY);
    expect(restore(india("tight")).difficulty).toEqual({ economy: "tight" });
    const { difficulty: _none, ...older } = state;
    expect(difficultyOf(validateGameState(older))).toEqual(DEFAULT_DIFFICULTY);
  });

  it("starts the budget at the level's share, rounded down", () => {
    expect(india("standard").travelBudget).toBe(journey.initialBudget);
    expect(india("relaxed").travelBudget).toBe(Math.floor(journey.initialBudget! * balance.difficulty.economy.relaxed.budgetPercent / 100));
    expect(india("tight").travelBudget).toBe(Math.floor(journey.initialBudget! * balance.difficulty.economy.tight.budgetPercent / 100));
    expect(startingBudget(99, "tight")).toBe(Math.floor(99 * balance.difficulty.economy.tight.budgetPercent / 100));
  });
});

describe("the difficulty's confession", () => {
  // India sets its own confession at ゆったり and きびしい (manifest economyLevels); ふつう and Milan read romance/progression.json's.
  const journey = getJourney("golden_triangle")!;
  const at = (economy: "relaxed" | "standard" | "tight", values: Partial<GameState> = {}) => ({
    ...createGame("たいち", "あゆみ", { journeyId: "golden_triangle", difficulty: { economy } }), ...values });
  const meeting = (need: { minAffection: number; minTrust: number; minSpark: number; minCompletedDates: number }) => ({
    affection: need.minAffection, trust: need.minTrust, spark: need.minSpark,
    playedDateIds: dates.filter((date) => date.kind === "normal" && date.chapterId === "delhi").slice(0, need.minCompletedDates).map((date) => date.id) });

  it("reads the journey's thresholds at the save's level, else progression's", () => {
    expect(confessionThresholds(at("relaxed"))).toEqual(journey.economyLevels!.relaxed!.confession);
    expect(confessionThresholds(at("tight"))).toEqual(journey.economyLevels!.tight!.confession);
    expect(confessionThresholds(at("standard"))).toEqual(progression.confession);
    expect(confessionThresholds(createGame("たいち", "あゆみ", { journeyId: "milano", difficulty: { economy: "tight" } })))
      .toEqual(progression.confession);
  });

  it("accepts the same values at ゆったり and ふつう, and not at きびしい", () => {
    const values = meeting(progression.confession);
    expect(canConfessSuccessfully(at("relaxed", values))).toBe(true);
    expect(canConfessSuccessfully(at("standard", values))).toBe(true);
    expect(canConfessSuccessfully(at("tight", values))).toBe(false);
    expect(canConfessSuccessfully(at("tight", meeting(confessionThresholds(at("tight")))))).toBe(true);
    expect(canConfessSuccessfully(at("relaxed", meeting(confessionThresholds(at("relaxed")))))).toBe(true);
    expect(canConfessSuccessfully(at("standard", meeting(confessionThresholds(at("relaxed")))))).toBe(false);
  });

  it("names a journey's own words for a level at its title", () => {
    expect(economyLevelLabel("tight", "golden_triangle").descriptionJa).toBe(journey.economyLevels!.tight!.descriptionJa);
    expect(economyLevelLabel("tight", "milano").descriptionJa).toBe(balance.difficulty.economy.tight.descriptionJa);
    expect(economyLevelLabel("standard", "golden_triangle").descriptionJa).toBe(balance.difficulty.economy.standard.descriptionJa);
  });
});
