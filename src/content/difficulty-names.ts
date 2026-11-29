/**
 * The difficulty's levels (romance/balance.json `difficulty` names each): their own file, without zod, so the title shown
 * before the game's files (EarlyTitle.tsx) lists them (schemas.ts re-exports them).
 */
export const ENGLISH_LEVELS = ["A2", "B1", "B2"] as const;
export type EnglishLevel = (typeof ENGLISH_LEVELS)[number];
/** The English of a journey's quizzes: 「日本語のみ」 (`japanese`) or a level. */
export const ENGLISH_CHOICES = ["japanese", ...ENGLISH_LEVELS] as const;
export type EnglishChoice = (typeof ENGLISH_CHOICES)[number];
export const ECONOMY_LEVELS = ["relaxed", "standard", "tight"] as const;
export type EconomyLevel = (typeof ECONOMY_LEVELS)[number];
