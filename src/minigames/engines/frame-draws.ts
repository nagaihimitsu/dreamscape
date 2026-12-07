import { useCallback, useRef } from "react";

/**
 * An engine's drawings of each frame: `frames` is what its skin's field (and gauge) subscribe a drawing with (it returns
 * the unsubscribe), `drawAll` what the engine runs on each of the clock's frames with the view of the moment.
 */
export function useFrameDraws<View>() {
  const draws = useRef(new Set<(view: View) => void>());
  const frames = useCallback((draw: (view: View) => void) => {
    draws.current.add(draw);
    return () => { draws.current.delete(draw); };
  }, []);
  const drawAll = useCallback((view: View) => {
    for (const draw of draws.current) draw(view);
  }, []);
  return { frames, drawAll };
}
