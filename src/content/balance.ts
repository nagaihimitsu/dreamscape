import balanceData from "./generated/content/romance/balance.json";
import type { balanceSchema } from "./schemas";
import type { z } from "zod";

/**
 * romance/balance.json (the default names, the longest name, the difficulty's levels), as content:build writes it in its
 * schema's form (scripts/game-forms.ts): its own small file so the title, shown before the game's files are in
 * (EarlyTitle.tsx), reads it without them.
 */
export const balance = balanceData as unknown as z.output<typeof balanceSchema>;
