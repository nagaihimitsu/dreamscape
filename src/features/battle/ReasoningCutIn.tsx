import { t } from "../../i18n";
import { PRESENT, MOTION } from "../../components/motion";
import { useCallback, useEffect, useRef } from "react";
import { playSe } from "../../audio/sound-effects";
import { isSecondTap } from "../../components/double-tap";
import { showIgnoredTap } from "../../components/ignored-tap";
import { useMotionReduced } from "../../components/reduced-motion";
import "./reasoning-cutin.css";

/** A presentation-only transition: completing it must not change game state. */
export function ReasoningCutIn({
  kind,
  reduceMotion,
  onComplete,
}: {
  kind: "contradiction" | "connection";
  reduceMotion: boolean;
  onComplete: () => void;
}) {
  const callback = useRef(onComplete);
  callback.current = onComplete;
  const completed = useRef(false);
  const skip = useRef<HTMLButtonElement>(null);
  const shownAt = useRef(performance.now());
  const finish = useCallback(() => {
    if (completed.current) return;
    completed.current = true;
    callback.current();
  }, []);

  // Its sound as it comes (SceneScreen shows it only as the flow first reaches the stop in its mounted screen).
  useEffect(() => playSe("quiz_reasoning"), []);
  // Reduced motion (the system's setting or 「演出を短縮する」, one state): shorter; turned on while it shows, it ends.
  const reduced = useMotionReduced(reduceMotion);
  const reducedAtStart = useRef(reduced);
  useEffect(() => {
    if (reduced && !reducedAtStart.current) finish();
  }, [reduced, finish]);
  useEffect(() => {
    const previouslyFocused = document.activeElement;
    skip.current?.focus({ preventScroll: true });
    const duration = reducedAtStart.current ? MOTION.slow : PRESENT.medium;
    const timer = window.setTimeout(finish, duration);
    const onVisibility = () => { if (document.hidden) finish(); };
    document.addEventListener("visibilitychange", onVisibility);
    if (document.hidden) finish();
    return () => {
      window.clearTimeout(timer);
      document.removeEventListener("visibilitychange", onVisibility);
      if (previouslyFocused instanceof HTMLElement && previouslyFocused.isConnected)
        previouslyFocused.focus({ preventScroll: true });
    };
  }, [finish]);

  const contradiction = kind === "contradiction";
  return (
    <div
      className={`reasoning-cutin reasoning-cutin-${kind}`}
      data-testid="reasoning-cutin"
      data-kind={kind}
      data-reduce-motion={reduced || undefined}
      // A tap anywhere on it skips it too (2026-11-13), but not the second tap of the double tap that brought it.
      onClick={(event) => {
        if (event.target instanceof Element && event.target.closest("button")) return;
        if (isSecondTap(performance.now() - shownAt.current)) {
          if (event.detail > 0) showIgnoredTap(event.clientX, event.clientY);
          return;
        }
        finish();
      }}
      onKeyDown={(event) => {
        if (event.key === "Escape") {
          event.preventDefault();
          finish();
        }
      }}
    >
      <div className="reasoning-cutin-visual" aria-hidden="true">
        {contradiction ? (
          <div className="reasoning-cutin-impact"><span>!</span></div>
        ) : (
          <div className="reasoning-cutin-connection">
            <span className="reasoning-cutin-card reasoning-cutin-card-left" />
            <span className="reasoning-cutin-line" />
            <span className="reasoning-cutin-card reasoning-cutin-card-right" />
          </div>
        )}
      </div>
      <div className="reasoning-cutin-copy" role="status" aria-live="polite" aria-atomic="true">
        <strong>{contradiction ? t("矛盾追及！") : t("証拠連結！")}</strong>
        <p>{contradiction ? t("主張と食い違う証拠を1枚選びましょう。") : t("2つの証拠を組み合わせましょう。")}</p>
      </div>
      <button ref={skip} type="button" className="reasoning-cutin-skip" data-testid="reasoning-cutin-skip" onClick={finish}>
        {t("演出をスキップ")}
      </button>
    </div>
  );
}
