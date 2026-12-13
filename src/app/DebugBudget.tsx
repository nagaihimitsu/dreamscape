import { useEffect, useId, useState, type FormEvent } from "react";
import "./debug-settings.css";
import { Modal, ModalTitle } from "../components/Modal";
import { formatMoneyForCity } from "../content/currency";
import type { GameState } from "../domain/game";
import { debugBudgetFloor, debugBudgetStep, setDebugBudget } from "./debug-budget";

/**
 * Debug's 旅行予算 (2026-12-01 user request 「Debugモードで旅行の代金がなくなってもプレイできるようにして欲しい」): the Debug
 * bar's 「フラグ・時刻・予算・段階・人」 (DebugStateTools.tsx) and, while Debug mode is on in normal play, the ≡メニュー's
 * 「旅行予算を足す（Debug）」 (GameApp loads this file lazily, scripts/dist-guard.ts debugEntryModules). Its styles are
 * debug-settings.css, which the Debug bar's dialog shares.
 */

/** 「＋（旅の初めの予算）」 and an amount, put in place at once by `apply` (its throw is the reason, shown by the caller). */
export function DebugBudgetFields({ game, apply }: { game: GameState | null; apply: (change: (state: GameState) => GameState) => void }) {
  const [budget, setBudget] = useState(() => (game ? String(game.travelBudget) : ""));
  useEffect(() => { if (game) setBudget(String(game.travelBudget)); }, [game?.travelBudget]);
  const money = (amount: number) => (game ? formatMoneyForCity(game.currentCityId, amount) : "");
  const step = game ? debugBudgetStep(game.currentCityId) : 0;
  function submit(event: FormEvent) {
    event.preventDefault();
    apply((state) => setDebugBudget(state, Number(budget)));
  }
  return <>
    <p role="status" data-testid="debug-edit-budget">{game ? `今：${money(game.travelBudget)}` : ""}</p>
    {step > 0 && <button type="button" className="secondary debug-budget-add" data-testid="debug-edit-budget-add" disabled={!game}
      onClick={() => apply((state) => setDebugBudget(state, state.travelBudget + step))}>＋{money(step)}</button>}
    <form className="debug-clock-exact debug-budget-exact" onSubmit={submit}>
      <label>金額
        <input type="number" inputMode="numeric" data-testid="debug-edit-budget-amount" min={game ? debugBudgetFloor(game) : 0} step={1} required
          value={budget} disabled={!game} onChange={(event) => setBudget(event.target.value)} />
      </label>
      <button type="submit" className="secondary" data-testid="debug-edit-budget-set" disabled={!game}>この金額にする</button>
    </form>
    <p className="debug-note">お金が足りなくなっても、ここで足せば続けて遊べます。場面の途中は増やすことだけできます。</p>
  </>;
}

/**
 * 「旅行予算を足す（Debug）」 in normal play with Debug mode on: the game's 旅行予算, changed in place by `replace` (GameApp's,
 * saved as 「移動画面に戻る（Debug）」's return is).
 */
export default function DebugBudgetDialog({ game, replace, onClose }: {
  game: GameState;
  replace: (change: (state: GameState) => GameState) => boolean;
  onClose: () => void;
}) {
  const id = useId();
  const [error, setError] = useState("");
  function apply(change: (state: GameState) => GameState) {
    try {
      if (!replace(change)) throw new Error("変えられませんでした。ゲームの画面の案内を確認してください。");
      setError("");
    } catch (thrown) {
      setError(thrown instanceof Error ? thrown.message : String(thrown));
    }
  }
  return <Modal labelledBy={`${id}-title`} onClose={onClose} className="debug-edit-dialog">
    <ModalTitle id={`${id}-title`} eyebrow="Debug" onClose={onClose} closeTestId="debug-budget-close">旅行予算</ModalTitle>
    <p className="debug-note">このゲームの旅行予算を、すぐに変えます。</p>
    <p className="debug-edit-error" role="alert">{error}</p>
    <section className="debug-edit-section" aria-label="旅行予算">
      <DebugBudgetFields game={game} apply={apply} />
    </section>
  </Modal>;
}
