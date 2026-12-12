import { balance } from "../content/balance";
import { getJourney } from "../content/journeys";
import { ECONOMY_LEVELS, type EconomyLevel } from "../content/difficulty-names";

/**
 * The difficulty (2026-11-19 user decision; docs/01_GAME_DESIGN.md): how tight money is, chosen when a journey starts
 * (romance/balance.json `difficulty` names each level and sets its numbers); it stays for the journey. (The quizzes'
 * English levels went with the Japanese-only quizzes: docs/16 stage 4b.)
 * The levels and their names only, without the game's files (the title reads them before they are in, EarlyTitle.tsx);
 * the save's schema and the rules that use them are in difficulty.ts.
 */
export type Difficulty = { economy: EconomyLevel };

export const DEFAULT_DIFFICULTY: Difficulty = { economy: "standard" };

/** A level's name and words, with the journey's own words when it has them (manifest `economyLevels`). */
export const economyLevelLabel = (level: EconomyLevel, journeyId?: string) => {
  const own = journeyId === undefined ? undefined : getJourney(journeyId)?.economyLevels?.[level]?.descriptionJa;
  return own ? { ...balance.difficulty.economy[level], descriptionJa: own } : balance.difficulty.economy[level];
};
export { ECONOMY_LEVELS, type EconomyLevel };
