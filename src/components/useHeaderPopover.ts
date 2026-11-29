import { useEffect, useLayoutEffect, type RefObject } from "react";
import { focusQuietly } from "./scene-focus";

/**
 * The top bar's small panels that hang from its bottom edge (所持品, 服): while `shown`, Esc closes the panel (when no
 * dialog is open over it) and gives the focus back to its button; a press on another of the bar's buttons (above the
 * dismiss layer) closes it too and works as usual; and the panel ends above the screen's bottom edge wherever the bar
 * is, scrolling inside when it is longer.
 */
export function useHeaderPopover({ shown, close, group, button, panel }: {
  shown: boolean;
  close: () => void;
  group: RefObject<HTMLElement | null>;
  button: RefObject<HTMLElement | null>;
  panel: RefObject<HTMLElement | null>;
}) {
  useEffect(() => {
    if (!shown) return;
    const onKeyDown = (event: KeyboardEvent) => {
      if (event.key !== "Escape" || document.querySelector("dialog[open]")) return;
      close();
      button.current && focusQuietly(button.current);
    };
    const onPointerDown = (event: PointerEvent) => {
      const target = event.target instanceof Element ? event.target : null;
      if (target && !group.current?.contains(target) && !target.closest(".dismiss-layer")) close();
    };
    document.addEventListener("keydown", onKeyDown);
    document.addEventListener("pointerdown", onPointerDown, true);
    return () => {
      document.removeEventListener("keydown", onKeyDown);
      document.removeEventListener("pointerdown", onPointerDown, true);
    };
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [shown]);

  useLayoutEffect(() => {
    const element = panel.current;
    if (!shown || !element) return;
    const fit = () => { element.style.maxHeight = `${Math.max(120, window.innerHeight - element.getBoundingClientRect().top - 12)}px`; };
    fit();
    window.addEventListener("resize", fit);
    window.addEventListener("scroll", fit, { passive: true });
    return () => {
      window.removeEventListener("resize", fit);
      window.removeEventListener("scroll", fit);
    };
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [shown]);
}
