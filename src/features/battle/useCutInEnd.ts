import { useCallback, useEffect, useRef } from "react";

/**
 * How a cut-in (QuizCutIn, ReasoningCutIn) ends: `finish` calls `onComplete` once, however many ways reach it, and the
 * page going to the background (or already there as it shows) ends it.
 */
export function useCutInEnd(onComplete: () => void): () => void {
  const callback = useRef(onComplete);
  callback.current = onComplete;
  const completed = useRef(false);
  const finish = useCallback(() => {
    if (completed.current) return;
    completed.current = true;
    callback.current();
  }, []);
  useEffect(() => {
    const onVisibility = () => { if (document.hidden) finish(); };
    document.addEventListener("visibilitychange", onVisibility);
    if (document.hidden) finish();
    return () => document.removeEventListener("visibilitychange", onVisibility);
  }, [finish]);
  return finish;
}
