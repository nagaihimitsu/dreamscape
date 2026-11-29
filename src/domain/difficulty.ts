import { z } from "zod";
import { balance, progression } from "../content";
import type { ConfessionThresholds } from "../content/journey-catalog";
import { getJourneyForCity } from "../content/journeys";
import { inEnglish } from "../i18n";
import { DEFAULT_DIFFICULTY, ECONOMY_LEVELS, ENGLISH_CHOICES, type Difficulty, type EconomyLevel, type EnglishLevel } from "./difficulty-levels";

export * from "./difficulty-levels";

/** The save's difficulty (persistence checks a save against it; the levels and names: difficulty-levels.ts). */
export const difficultySchema = z.object({
  english: z.enum(ENGLISH_CHOICES),
  economy: z.enum(ECONOMY_LEVELS),
}).strict() satisfies z.ZodType<Difficulty>;

/** The save's difficulty (a save without one: the default). */
export function difficultyOf(state: { difficulty?: Difficulty }): Difficulty {
  return state.difficulty ?? DEFAULT_DIFFICULTY;
}

/** 「日本語のみ」: a quiz shows its question and options in their Japanese translation only (no English, no reading aloud). */
export function isJapaneseOnly(state: { difficulty?: Difficulty }): boolean {
  return !inEnglish && difficultyOf(state).english === "japanese";
}

/** The English level a new quiz asks at (「日本語のみ」: none, the quiz's own English, whose translation is shown). */
export function quizEnglishLevel(state: { difficulty?: Difficulty }): EnglishLevel | undefined {
  const { english } = difficultyOf(state);
  // English play has no 「日本語のみ」: a level, A2 for a choice that names none.
  if (english === "japanese") return inEnglish ? "A2" : undefined;
  return english;
}

/** The starting budget at a level: the journey's as written, its share rounded down. */
export function startingBudget(budget: number, economy: EconomyLevel): number {
  return Math.floor(budget * balance.difficulty.economy[economy].budgetPercent / 100);
}

/**
 * What a confession needs at the save's level (2026-11-19 user decision): the journey's own thresholds at that level
 * (manifest `economyLevels`), else romance/progression.json's. Still the hidden values only, never chance.
 */
export function confessionThresholds(state: { difficulty?: Difficulty; currentCityId: string }): ConfessionThresholds {
  const journey = getJourneyForCity(state.currentCityId);
  return journey?.economyLevels?.[difficultyOf(state).economy]?.confession ?? progression.confession;
}

