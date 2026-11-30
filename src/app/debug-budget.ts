import { getCityContent } from "../content";
import { formatMoneyForCity } from "../content/currency";
import { getJourneyForCity } from "../content/journeys";
import { validateGameState, type GameState } from "../domain/game";
import { hasActiveScene } from "../domain/game-state-schema";
import { usableMoney } from "../domain/reservations";

// Debug's 旅行予算 (Debug mode only): the rules of the Debug bar's 「フラグ・時刻・予算・段階・人」 and ≡メニュー's
// 「旅行予算を足す（Debug）」 (DebugBudget.tsx). Here and not in src/dev/, as the game reaches it (lazily) with Debug mode on.

/**
 * The least 旅行予算 Debug may set (2026-12-01 user request 「Debugモードで旅行の代金がなくなってもプレイできるようにして欲しい」):
 * outside a scene, the money kept back now (the fare home, a booked tour's and a running then:'s payments: travelBudget less
 * usableMoney), so what is kept stays payable; during a scene, the budget as it is (the scene's choices and its # on_done: were
 * read against it, so it only grows then).
 */
export function debugBudgetFloor(state: GameState): number {
  return hasActiveScene(state) ? state.travelBudget : Math.max(0, state.travelBudget - usableMoney(state));
}

/** What Debug's 「＋…」 adds to the 旅行予算: the journey's starting budget (before the difficulty), in the city's currency. */
export function debugBudgetStep(cityId: string): number {
  return getJourneyForCity(cityId)?.initialBudget ?? getCityContent(cityId).travelSettings.initialBudget;
}

/**
 * Set the running Debug game's 旅行予算 to `amount`, so play goes on when the money has run out (Debug only: play never gets
 * money this way). Also during a scene, but then only upwards (debugBudgetFloor). Nothing else changes: every payment after
 * it is play's own.
 */
export function setDebugBudget(state: GameState, amount: number): GameState {
  if (!Number.isSafeInteger(amount) || amount < 0) throw new Error("旅行予算は0以上の整数にしてください。");
  const floor = debugBudgetFloor(state);
  if (amount < floor) {
    const money = formatMoneyForCity(state.currentCityId, floor);
    throw new Error(hasActiveScene(state)
      ? `場面の途中は旅行予算を増やすことだけできます（今：${money}）。`
      : `取っておくお金（帰りの交通費など：${money}）より少なくはできません。`);
  }
  return amount === state.travelBudget ? state : validateGameState({ ...state, travelBudget: amount });
}
