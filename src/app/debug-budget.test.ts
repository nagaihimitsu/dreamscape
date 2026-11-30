import { describe, expect, it } from "vitest";
import { createGame } from "../domain/game";
import { hasActiveScene } from "../domain/game-state-schema";
import { beginTravelEvent } from "../domain/travel-game";
import { debugBudgetFloor, debugBudgetStep, setDebugBudget } from "./debug-budget";

// Debug's 旅行予算 (2026-12-01 「Debugモードで旅行の代金がなくなってもプレイできるようにして欲しい」).
describe("Debug's 旅行予算", () => {
  it("sets the budget of a game that has run out of money, and nothing else", () => {
    const broke = { ...createGame(), travelBudget: 0 };
    const next = setDebugBudget(broke, broke.travelBudget + debugBudgetStep(broke.currentCityId));
    expect(debugBudgetStep(broke.currentCityId)).toBeGreaterThan(0);
    expect(next).toEqual({ ...broke, travelBudget: debugBudgetStep(broke.currentCityId) });
    expect(setDebugBudget(next, 0).travelBudget).toBe(0);
  });

  it("refuses an amount that is not a whole number of 0 or more", () => {
    const game = createGame();
    for (const amount of [-1, 1.5, Number.NaN, Number.MAX_SAFE_INTEGER + 1])
      expect(() => setDebugBudget(game, amount)).toThrow("旅行予算は0以上の整数にしてください。");
  });

  it("during a scene, only raises the budget", () => {
    const base = { ...createGame(), travelBudget: 10 };
    const scene = beginTravelEvent(base, "milano_duomo_episode", "walk", base.revision);
    expect(hasActiveScene(scene)).toBe(true);
    expect(debugBudgetFloor(scene)).toBe(scene.travelBudget);
    expect(setDebugBudget(scene, scene.travelBudget + 500).travelBudget).toBe(scene.travelBudget + 500);
    expect(() => setDebugBudget(scene, scene.travelBudget - 1)).toThrow("場面の途中は旅行予算を増やすことだけできます");
  });
});
