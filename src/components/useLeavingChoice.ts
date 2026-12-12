import { useCallback, useEffect, useState } from "react";
import { MOTION } from "./motion";
import { systemMotionReduced } from "./reduced-motion";

/**
 * The words of a choice just taken, leaving the scene (conversation-choices.css .vn-choice-exit; a date's since
 * 2026-11-25, every conversation's but a quiz's answers since 2026-12-07). Presentation only: the choice is saved
 * already, and a reload has nothing to replay. None under reduced motion or on a hidden page; gone when its move ends,
 * or a moment after in case it never does.
 */
export function useLeavingChoice(reduceMotion: boolean) {
  const [leaving, setLeaving] = useState<{ text: string; key: number } | null>(null);
  const leave = useCallback((text: string) => {
    if (reduceMotion || document.hidden || systemMotionReduced()) return;
    setLeaving((last) => ({ text, key: (last?.key ?? 0) + 1 }));
  }, [reduceMotion]);
  const gone = useCallback(() => setLeaving(null), []);
  useEffect(() => {
    if (!leaving) return;
    const timer = window.setTimeout(gone, MOTION.fast + 40);
    return () => window.clearTimeout(timer);
  }, [leaving, gone]);
  useEffect(() => {
    const clearWhenHidden = () => {
      if (document.hidden) gone();
    };
    document.addEventListener("visibilitychange", clearWhenHidden);
    return () => document.removeEventListener("visibilitychange", clearWhenHidden);
  }, [gone]);
  return { leaving, leave, gone };
}
