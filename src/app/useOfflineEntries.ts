import { useEffect, useRef, useState } from "react";
import { journeys } from "../content/journeys";
import { holdOfflineDownloads, onOfflineEvent, useOfflineStatus, useOnline, type OfflineEvent } from "../offline/offline-status";
import { offlineEntryMark, offlineSummary, offlineToast } from "./offline-summary";

/**
 * 「オフラインで遊ぶ」 (2026-11-17; src/offline/): what this device keeps of the journeys, for the entries on the title and
 * in セーブ・ロード and the dialog they open (GameApp). Not in Debug, nor on a page given another storage (a test's): the
 * entries belong to the game's own page (`entries`). A journey being loaded starts no new file while the opening movie
 * streams (`opening`, the movie on screen or null). In the game (`inGame`) with the dialog closed, what happened to a journey's loading is a short word
 * under the header (`showToast`).
 */
export function useOfflineEntries({ entries, opening, inGame, showToast }: {
  entries: boolean;
  opening: object | null;
  inGame: boolean;
  showToast: (text: string) => void;
}) {
  const offline = useOfflineStatus();
  const online = useOnline();
  // The ways into the dialog show when the browser has what keeping a journey needs, as known when the page starts.
  // They stay when the dialog itself finds that the browser refuses after all (its storage, its service worker): the
  // dialog says so, and the button that opened it is still there to take the focus back.
  const [entryShown] = useState(() => offline.support !== "unsupported");
  const [open, setOpen] = useState(false);
  useEffect(() => {
    holdOfflineDownloads(!!opening);
    return () => holdOfflineDownloads(false);
  }, [opening]);
  // What happened to a journey's loading while the player is in the game with the dialog closed: a short word under the header.
  const offlineWord = useRef<(event: OfflineEvent) => void>(() => undefined);
  offlineWord.current = (event) => { if (inGame && !open) showToast(offlineToast(event, journeys)); };
  useEffect(() => (entries ? onOfflineEvent((event) => offlineWord.current(event)) : undefined), [entries]);
  // セーブ・ロード's line about 「オフラインで遊ぶ」; on the title, the same words for screen readers and a short mark on the entry
  // (a run goes on when the dialog is closed, and no line is added above 「旅をはじめる」 on a short screen).
  const line = offlineSummary(offline, journeys);
  const mark = offlineEntryMark(offline);
  return { offline, online, entries, entryShown, open, setOpen, line, mark };
}
