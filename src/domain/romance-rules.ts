import { progression } from "../content";
import type { GameState } from "./game-state-schema";
import { canConfessSuccessfully, completedDateCount } from "./conditions";

/**
 * The romance's rules read from the hidden relationship values (docs/03): the stage, the player's address and a confession's
 * outcome. The completed dates and whether a confession would succeed are the conditions' (conditions.ts, beside the
 * parts that read them: the scenes counted with `# on_done: count dates`, confessionReady).
 */
export { canConfessSuccessfully, completedDateCount };

/** Re-evaluate only at durable event boundaries: the stage never goes down. */
export function evaluateProgression(state: GameState): GameState {
  let romanceStage = state.romanceStage;
  for (const stage of progression.stages) {
    if (
      state.affection >= stage.minAffection &&
      state.trust >= stage.minTrust && state.spark >= stage.minSpark &&
      completedDateCount(state) >= stage.minCompletedDates
    ) {
      romanceStage = Math.max(romanceStage, stage.stage) as GameState["romanceStage"];
    }
  }
  return romanceStage === state.romanceStage ? state : { ...state, romanceStage };
}

export function getPlayerAddress(state: GameState): string {
  const stage = progression.stages.find(
    (item) => item.stage === state.romanceStage,
  )!;
  return `${state.playerName}${stage.playerSuffix}`;
}

/** A confession's outcome (`# confession`; docs/17 stage 4a): fixed from the relationship as its scene starts, never random. */
export function confessionResult(state: GameState): "accepted" | "deferred" | "rejected" {
  if (canConfessSuccessfully(state)) return "accepted";
  return state.affection >= progression.stages[2].minAffection && state.trust >= progression.stages[2].minTrust
    ? "deferred" : "rejected";
}

/**
 * Her answer to a deferred confession (`# confession: answer`; 2026-11-13): she says yes when the relationship meets
 * the confession's success condition, else a gentle, final "not as lovers, for now" (`rejected`). Never random, never
 * another deferral.
 */
export function deferralAnswer(state: GameState): "accepted" | "rejected" {
  return canConfessSuccessfully(state) ? "accepted" : "rejected";
}
