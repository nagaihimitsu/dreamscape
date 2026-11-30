import { balance } from "../content/balance";
import { getJourney } from "../content/journeys";
import { inEnglish } from "../i18n";
import {
  ECONOMY_LEVELS, ENGLISH_CHOICES, ENGLISH_LEVELS,
  type EconomyLevel, type EnglishChoice, type EnglishLevel,
} from "../content/difficulty-names";

/**
 * The difficulty (2026-11-19 user decision; docs/01_GAME_DESIGN.md): the English of the quizzes and how tight money is,
 * chosen apart when a journey starts (romance/balance.json `difficulty` names each level and sets its numbers).
 * How tight money is stays for the journey; the English can be changed in ゲームの設定 (from the next quiz).
 * The English is 「日本語のみ」 (`japanese`, the default) or a level (A2・B1・B2).
 * The levels and their names only, without the game's files (the title reads them before they are in, EarlyTitle.tsx);
 * the save's schema and the rules that use them are in difficulty.ts.
 */
export type Difficulty = { english: EnglishChoice; economy: EconomyLevel };

/** In English play (src/i18n) the quiz is always in English: its default level is A2, and 「日本語のみ」 is not offered. */
export const DEFAULT_DIFFICULTY: Difficulty = { english: inEnglish ? "A2" : "japanese", economy: "standard" };
/** The English choices the title and ゲームの設定 offer: in English play, the levels only. */
export const OFFERED_ENGLISH_CHOICES: readonly EnglishChoice[] = inEnglish ? ENGLISH_LEVELS : ENGLISH_CHOICES;

export const englishLevelLabel = (level: EnglishChoice) => balance.difficulty.english[level];
/** A level's name and words, with the journey's own words when it has them (manifest `economyLevels`). */
export const economyLevelLabel = (level: EconomyLevel, journeyId?: string) => {
  const own = journeyId === undefined ? undefined : getJourney(journeyId)?.economyLevels?.[level]?.descriptionJa;
  return own ? { ...balance.difficulty.economy[level], descriptionJa: own } : balance.difficulty.economy[level];
};
export { ECONOMY_LEVELS, ENGLISH_CHOICES, ENGLISH_LEVELS, type EconomyLevel, type EnglishChoice, type EnglishLevel };
