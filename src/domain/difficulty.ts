import { z } from "zod";
import { balance, progression } from "../content";
import type { ConfessionThresholds } from "../content/journey-catalog";
import { getJourneyForCity } from "../content/journeys";
import { DEFAULT_DIFFICULTY, ECONOMY_LEVELS, type Difficulty, type EconomyLevel } from "./difficulty-levels";

export * from "./difficulty-levels";

/** The save's difficulty (persistence checks a save against it; the levels and names: difficulty-levels.ts). */
export const difficultySchema = z.object({
  economy: z.enum(ECONOMY_LEVELS),
}).strict() satisfies z.ZodType<Difficulty>;

/** The save's difficulty (a save without one: the default). */
export function difficultyOf(state: { difficulty?: Difficulty }): Difficulty {
  return state.difficulty ?? DEFAULT_DIFFICULTY;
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

