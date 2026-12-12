import { useEffect, useRef, useState } from "react";
import { TOUCH } from "./touch";

/**
 * The guard of a choice point, the same in every conversation: its choices take a press only TOUCH.guardMs after they
 * open (`open`: the line they answer is shown), so the tap that revealed the line, or the second of a double tap on the
 * scene, never chooses unread (2026-11-30: a guide, an epilogue and a quiz's talk took it at once). `key` names the
 * choice point: a new one waits again. `armed`: the choices take a press now (their buttons are disabled before, which
 * also holds keyboard and assistive input). `take(choose)` lets one press of the choice point through: another is
 * refused until `choose` fails (returns false), as a press the game could not take leaves the choices as they were.
 */
export function useChoiceGuard(key: string, open: boolean) {
  const [armedKey, setArmedKey] = useState<string | null>(null);
  useEffect(() => {
    if (!open) return;
    const timer = window.setTimeout(() => setArmedKey(key), TOUCH.guardMs);
    return () => window.clearTimeout(timer);
  }, [key, open]);
  const armed = open && armedKey === key;
  const taken = useRef(false);
  useEffect(() => {
    taken.current = false;
  }, [key]);
  function take(choose: () => boolean): boolean {
    if (!armed || taken.current) return false;
    taken.current = true;
    if (choose()) return true;
    taken.current = false;
    return false;
  }
  return { armed, take };
}
