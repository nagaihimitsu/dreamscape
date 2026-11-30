import { useEffect, useRef, useState } from "react";
import type { GameState } from "../domain/game";
import { PlayGuide } from "../features/journey/PlayGuide";
import { focusSceneHeading } from "../components/scene-focus";

/**
 * 操作の案内 (2026-11-30 user decision; PlayGuide.tsx): armed by the title's 「操作の案内を見る」 as the journey starts
 * (`arm`), shown once over the first free time (GameApp's screen key `free:…`) when nothing covers it (`covered`: the
 * opening movie, a title card, a ride's art, the packing, a recap). In this tab's memory only, as the journey's moments
 * are: a reload or a load before free time drops it, and nothing of it is saved.
 */
export function usePlayGuide({ game, screen, covered, noteLabel, reduceMotion }: {
  game: GameState | null;
  screen: string;
  covered: boolean;
  noteLabel: string | null;
  reduceMotion: boolean;
}) {
  const armed = useRef(false);
  const [shownOn, setShownOn] = useState<string | null>(null);
  useEffect(() => {
    if (armed.current && game && !covered && screen.startsWith("free:")) {
      armed.current = false;
      setShownOn(screen);
    } else if (shownOn !== null && shownOn !== screen) setShownOn(null);
  });
  function close() {
    setShownOn(null);
    // Its focus goes back to the screen's heading (the guide took it).
    window.requestAnimationFrame(() => focusSceneHeading(document.getElementById("main")));
  }
  return {
    /** A new journey with the guide (`on`) or without; a load or 「もう一度この旅を」 passes false. */
    arm(on: boolean) {
      armed.current = on;
      setShownOn(null);
    },
    guide: game && shownOn !== null && shownOn === screen
      ? <PlayGuide game={game} noteLabel={noteLabel} reduceMotion={reduceMotion} onClose={close} />
      : null,
  };
}
