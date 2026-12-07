import { useLayoutEffect, useRef } from "react";

/** A new line (`key`) starts at the top; opening a panel does not move it. */
export function useDialogueScrollReset<T extends HTMLElement>(key: string) {
  const ref = useRef<T>(null);
  useLayoutEffect(() => {
    if (ref.current) ref.current.scrollTop = 0;
  }, [key]);
  return ref;
}
