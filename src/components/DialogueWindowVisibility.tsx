import { useCallback, useEffect, useRef, useState, type MouseEvent } from "react";
import { Icon } from "./icons";
import "./dialogue-window-visibility.css";

import { t } from "../i18n";
/** Presentation only: hiding the window never changes the saved Ink state. */
export function useDialogueWindow() {
  const [hidden, setHidden] = useState(false);
  const returnFocus = useRef<HTMLElement | null>(null);
  const restoreButton = useRef<HTMLButtonElement | null>(null);

  const hide = useCallback((event: MouseEvent<HTMLButtonElement>) => {
    const button = event.currentTarget;
    const menu = button.closest("details");
    const summary = menu?.querySelector<HTMLElement>(":scope > summary");
    // Close the expanded tool menu before hiding. Otherwise it remains an
    // invisible obstruction when the dialogue window is restored.
    returnFocus.current = summary ?? button;
    if (menu) menu.open = false;
    setHidden(true);
  }, []);
  const show = useCallback(() => {
    setHidden(false);
  }, []);

  useEffect(() => {
    if (hidden) {
      restoreButton.current?.focus({ preventScroll: true });
    } else if (returnFocus.current) {
      returnFocus.current.focus({ preventScroll: true });
      returnFocus.current = null;
    }
  }, [hidden]);

  return { hidden, hide, show, restoreButton };
}

type DialogueWindow = ReturnType<typeof useDialogueWindow>;

/** 「隠す」 (U6): hides the window only; a tap anywhere on the scene shows it again. */
export function DialogueWindowHide({
  state,
  onHide,
}: {
  state: DialogueWindow;
  onHide?: () => void;
}) {
  return (
    <button
      className="text-button vn-window-hide"
      type="button"
      aria-label={t("会話ウィンドウを隠す")}
      onClick={(event) => {
        state.hide(event);
        onHide?.();
      }}
    >
      <Icon name="eye-off" /><span className="dialogue-tool-word sr-only">{t("隠す")}</span>
    </button>
  );
}

/**
 * The full-scene control that shows the hidden window again (D7). It shows no
 * words (2026-11-11, the user's decision: no 「タップして会話を表示」): an eye at
 * the bottom, where the window was, whose ring spreads twice as it appears
 * (dialogue-window-visibility.css). Its name 「会話を表示」 is for screen readers
 * and voice control; the icon is decoration.
 */
export function DialogueWindowRestore({ state }: { state: DialogueWindow }) {
  if (!state.hidden) return null;
  return (
    <button
      ref={state.restoreButton}
      className="vn-window-restore"
      type="button"
      aria-label={t("会話を表示")}
      onClick={(event) => {
        event.stopPropagation();
        state.show();
      }}
    >
      <span className="vn-window-restore-hint"><Icon name="eye" /></span>
    </button>
  );
}
