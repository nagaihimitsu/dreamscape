import { t } from "../../i18n";
import { useEffect, useRef } from "react";
import "./reasoning.css";

/** The clue book (ClueNotebook's dialog) while it is on the page. */
const notebookOpen = () => !!document.querySelector("dialog.clue-notebook");

/** What the panel shows of a reasoning quiz (a battle's, a scene's: docs/17 stage 2). */
export type ReasoningPanelView = {
  kind: "contradiction" | "connection";
  /** How many clues the evidence takes (B: 1, C: 2). */
  count: number;
  /** Who makes the claim (「{name}の主張」), when the quiz names someone. */
  claimantJa?: string;
  claimText: string;
  pressedText: string | null;
  pressed: boolean;
  /** The titles of the clues chosen. */
  selected: { id: string; titleJa: string }[];
  canSubmit: boolean;
};

/**
 * The reasoning's evidence step (a quiz's stop at `-> reasoning ->`): the claim, the evidence chosen, the clue book, 追及 and
 * the submit. Only then: the question after it shows on its own (2026-11-20 user decision: no claim, evidence or 「英語の3択で
 * 答えましょう」 over it).
 */
export function ReasoningPanel({
  view,
  onPress,
  onSubmit,
  onNotebook,
}: {
  view: ReasoningPanelView;
  onPress: () => void;
  onSubmit: () => void;
  onNotebook?: () => void;
}) {
  const { kind, count, selected, canSubmit } = view;
  // Back from the clue book (「推理に戻る」, its ×, Esc) with the evidence chosen: the now enabled submit comes into
  // view and takes the focus (2026-11-14, the phone UI audit: on a short phone it stayed below the fold). After the
  // book's own return of the focus, which runs as it goes (Modal), before this effect of the same render.
  const submit = useRef<HTMLButtonElement>(null);
  const bookWasOpen = useRef(false);
  useEffect(() => {
    const open = notebookOpen();
    if (bookWasOpen.current && !open && canSubmit && submit.current) {
      submit.current.scrollIntoView({ block: "nearest" });
      submit.current.focus({ preventScroll: true });
    }
    bookWasOpen.current = open;
  });
  return (
    <section
      className="reasoning-panel"
      data-testid="reasoning-panel"
      aria-label={t("証拠で考える")}
    >
      <div className="reasoning-prompt">
        <h2>{kind === "contradiction" ? t("矛盾追及") : t("証拠連結")}</h2>
        <p className="reasoning-help">
          {kind === "contradiction"
            ? t("相手の主張と食い違う証拠を1枚探しましょう。")
            : t("関連する2つの証拠を選びましょう。")}
        </p>
        <div className="reasoning-claim">
          <p className="fine-print">{view.claimantJa ? t("{name}の主張", { name: view.claimantJa }) : t("主張")}</p>
          <blockquote>{view.claimText}</blockquote>
        </div>
        {view.pressedText && (
          <details className="reasoning-press-notes">
            <summary>{t("追及で聞いたこと")}</summary>
            <p>{view.pressedText}</p>
          </details>
        )}
      </div>
      <div
        className="selected-evidence"
        data-testid="selected-evidence"
        aria-live="polite"
      >
        <p className="fine-print">
          {t("選んだ証拠 {selected} / {count}枚", { selected: selected.length, count })}
        </p>
        {selected.length > 0 && (
          <ul>
            {selected.map((clue) => (
              <li key={clue.id}>
                {clue.titleJa}
              </li>
            ))}
          </ul>
        )}
      </div>
      <div className="reasoning-actions">
        {onNotebook && (
          <button
            type="button"
            className={selected.length === count ? "secondary reasoning-notebook" : "primary reasoning-notebook"}
            data-testid="reasoning-notebook"
            onClick={onNotebook}
          >
            {t("手がかり帳を開く")}
          </button>
        )}
        {kind === "contradiction" && (
          <button
            className="secondary"
            data-testid="reasoning-press"
            onClick={onPress}
          >
            {view.pressed ? t("追及を読み直す") : t("追及する")}
          </button>
        )}
      </div>
      <button
        ref={submit}
        className="primary"
        data-testid="reasoning-submit"
        disabled={!canSubmit}
        onClick={onSubmit}
      >
        {kind === "contradiction"
          ? t("この証拠を示す")
          : t("2つの証拠を組み合わせる")}
      </button>
      <p className="fine-print">
        {t("間違えても選び直せます。時間制限はありません。")}
      </p>
    </section>
  );
}
