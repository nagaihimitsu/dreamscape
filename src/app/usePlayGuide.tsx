import { useEffect, useRef, useState } from "react";
import type { GameState } from "../domain/game";
import { PlayGuide } from "../features/journey/PlayGuide";
import { PLAY_GUIDE_KINDS, PLAY_GUIDE_READY, type PlayGuideKind } from "../features/journey/play-guide";
import { focusSceneHeading } from "../components/scene-focus";

/** Something else is over the screen now: an open dialog, or a moment that holds the talk (a title card, the night's card). */
const screenTaken = () => !!document.querySelector("dialog[open], [data-obstructs-dialogue]");

/**
 * 操作の案内 (2026-11-30 user decisions; PlayGuide.tsx): armed by the title's 「操作の案内を見る」 as the journey starts
 * (`arm`). Each guide (the first talk, the first free time, the first quiz in English) shows once, as its scene comes on
 * screen (play-guide.ts PLAY_GUIDE_READY, watched as the page changes) when nothing covers it (`covered`: the opening
 * movie, a title card, a ride's art, the packing, a recap; an open dialog). One at a time. In this tab's memory only, as
 * the journey's moments are: a reload or a load drops what has not shown, and nothing of it is saved.
 */
export function usePlayGuide({ game, covered, noteLabel, reduceMotion }: {
  game: GameState | null;
  covered: boolean;
  noteLabel: string | null;
  reduceMotion: boolean;
}) {
  const waiting = useRef<PlayGuideKind[]>([]);
  const [shown, setShown] = useState<PlayGuideKind | null>(null);
  const coveredRef = useRef(covered);
  coveredRef.current = covered;
  const hasGame = !!game;
  // While some guide waits and none shows: after each render and as the page changes (a quiz's choices come in after
  // its line), the first whose scene is on screen shows.
  useEffect(() => {
    if (!hasGame || shown !== null || !waiting.current.length) return;
    const look = () => {
      if (coveredRef.current || screenTaken()) return;
      const ready = waiting.current.find((kind) => document.querySelector(PLAY_GUIDE_READY[kind]));
      if (!ready) return;
      waiting.current = waiting.current.filter((kind) => kind !== ready);
      setShown(ready);
    };
    look();
    // Once a frame at most (a line typing in changes the page at every letter).
    let frame = 0;
    const observer = new MutationObserver(() => {
      if (!frame) frame = window.requestAnimationFrame(() => {
        frame = 0;
        look();
      });
    });
    observer.observe(document.body, { childList: true, subtree: true, attributes: true, attributeFilter: ["inert", "open", "data-obstructs-dialogue"] });
    return () => {
      observer.disconnect();
      window.cancelAnimationFrame(frame);
    };
  });
  function close() {
    setShown(null);
    // Its focus goes back to the screen's heading (the guide took it).
    window.requestAnimationFrame(() => focusSceneHeading(document.getElementById("main")));
  }
  return {
    /** A new journey with the guides (`on`) or without; a load or 「もう一度この旅を」 passes false. */
    arm(on: boolean) {
      waiting.current = on ? [...PLAY_GUIDE_KINDS] : [];
      setShown(null);
    },
    guide: game && shown !== null
      ? <PlayGuide key={shown} kind={shown} game={game} noteLabel={noteLabel} reduceMotion={reduceMotion} onClose={close} />
      : null,
  };
}
