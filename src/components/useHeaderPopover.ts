import { useEffect, useId, useLayoutEffect, useRef, useState, type FocusEvent } from "react";
import { focusQuietly } from "./scene-focus";

/**
 * The top bar's small panels that hang from its bottom edge (所持品, 服): a group holding the bar's button and, while it
 * is open, the panel (and a DismissLayer for a tap anywhere else). `available`: whether the panel has anything to show
 * (it is shown only while open and available); `onOpen` runs as a press opens it. While shown, Esc closes the panel (when
 * no dialog is open over it) and gives the focus back to its button; a press on another of the bar's buttons (above the
 * dismiss layer) closes it too and works as usual; the focus leaving the group closes it; and the panel ends above the
 * screen's bottom edge wherever the bar is, scrolling inside when it is longer. `close(focusBack)` closes it, the focus
 * back on the button when asked (its ×; the dismiss layer when the focus was inside). Spread `groupProps`, `buttonProps`
 * and `panelProps` on the three; the panel's heading takes `nameId`.
 */
export function useHeaderPopover(available: boolean, onOpen?: () => void) {
  const [open, setOpen] = useState(false);
  const group = useRef<HTMLDivElement>(null);
  const button = useRef<HTMLButtonElement>(null);
  const panel = useRef<HTMLDivElement>(null);
  const id = useId();
  const shown = open && available;
  const close = (focusBack: boolean) => {
    setOpen(false);
    if (focusBack && button.current) focusQuietly(button.current);
  };

  useEffect(() => {
    if (!shown) return;
    const onKeyDown = (event: KeyboardEvent) => {
      if (event.key !== "Escape" || document.querySelector("dialog[open]")) return;
      close(true);
    };
    const onPointerDown = (event: PointerEvent) => {
      const target = event.target instanceof Element ? event.target : null;
      if (target && !group.current?.contains(target) && !target.closest(".dismiss-layer")) close(false);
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
  }, [shown]);

  return {
    shown,
    close,
    /** The group's element, the dismiss layer's owner. */
    group,
    nameId: `${id}-name`,
    groupProps: {
      ref: group,
      role: "group",
      onBlur: (event: FocusEvent<HTMLDivElement>) => {
        const next = event.relatedTarget;
        if (shown && next instanceof Node && !group.current?.contains(next)) setOpen(false);
      },
    },
    buttonProps: {
      ref: button,
      type: "button",
      "aria-expanded": shown,
      "aria-controls": shown ? `${id}-detail` : undefined,
      onClick: () => {
        if (!shown) onOpen?.();
        setOpen(!shown);
      },
    },
    panelProps: { ref: panel, id: `${id}-detail`, role: "dialog", "aria-labelledby": `${id}-name` },
  } as const;
}
