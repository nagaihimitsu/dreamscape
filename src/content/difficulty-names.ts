/**
 * The difficulty's levels (romance/balance.json `difficulty` names each): their own file, without zod, so the title shown
 * before the game's files (EarlyTitle.tsx) lists them (schemas.ts re-exports them).
 */
export const ECONOMY_LEVELS = ["relaxed", "standard", "tight"] as const;
export type EconomyLevel = (typeof ECONOMY_LEVELS)[number];
