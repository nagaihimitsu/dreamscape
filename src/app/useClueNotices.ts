import { useCallback, useEffect, useRef, useState } from "react";
import type { GameState } from "../domain/game";
import { playSe } from "../audio/sound-effects";
import { vibrate } from "../audio/vibration";
import { clueRecordedNotice } from "../features/tourism/clue-source";
import type { ClueNoticeWord } from "./ClueRecordedNotice";
import { addedIds } from "./seen-marks";

/**
 * A clue just recorded in 手がかり帳 by the player's action (GameApp's commit listener calls `recorded`): clue_new, a short
 * vibration and the notebook's button gleams (`gleam` counts them; notebook-cue.tsx, 2026-11-13); outside the observation (a
 * clue heard in a scene, 2026-11-18) also a word under the header (ClueRecordedNotice, 3.11), which needs no sound or
 * vibration: `word`, shown one at a time (each waits while another notice shows there) until `dropWord`. The words waiting
 * belong to the play before a load (`replaced`, GameApp's count: a load says nothing of what it brings).
 */
export function useClueNotices(replaced: number) {
  const [words, setWords] = useState<readonly ClueNoticeWord[]>([]);
  const wordKey = useRef(0);
  const dropWord = useCallback((key: number) => setWords((last) => (last[0]?.key === key ? last.slice(1) : last)), []);
  const [gleam, setGleam] = useState(0);
  useEffect(() => setWords([]), [replaced]);
  function recorded(previous: GameState, next: GameState) {
    if (addedIds(previous.discoveredClueIds, next.discoveredClueIds).length) {
      setGleam((count) => count + 1);
      playSe("clue_new");
      vibrate("clue");
    }
    const clueWord = clueRecordedNotice(previous, next);
    if (clueWord) setWords((last) => [...last, { key: ++wordKey.current, text: clueWord }]);
  }
  return { word: words[0] ?? null, dropWord, gleam, recorded };
}
