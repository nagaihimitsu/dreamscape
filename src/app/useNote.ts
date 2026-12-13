import { useEffect, useRef, useState } from "react";
import { journeyExhibits, journeyTerms } from "../content";
import { getJourneyForCity } from "../content/journeys";
import type { GameState } from "../domain/game";
import { journeyHasLocalWords } from "../features/learning/local-words";
import type { NoteTab } from "./NoteDialog";
import { unseenIds } from "./seen-marks";
import type { useSeenMarks } from "./useSeenMarks";

/**
 * 「ノート」 (NoteDialog.tsx; 2026-11-20; GameApp): the page it shows, none while it is closed, its pages for the journey on
 * screen and which of them have something new (`seen`, useSeenMarks), and the ways to open each.
 * 手がかり帳 is its last page while the scene on screen offers it (`clues`, clueBookOffered; 2026-11-29 user decision): the
 * note then opens on it, its dot is the clues' (`seen.cluesNew`), and the clues are seen as it shows.
 */
export function useNote({ game, journeyId, learnedWords, seen, clues }: {
  game: GameState | null;
  journeyId: string;
  /** This device's words of the country in this journey (useLocalWords). */
  learnedWords: readonly string[];
  seen: ReturnType<typeof useSeenMarks>;
  clues: boolean;
}) {
  const [noteTab, setNoteTab] = useState<NoteTab | null>(null);
  // The page the note showed last in this tab (its memory only): the menu's 「ノート」 opens on it unless a page has a dot.
  const lastNoteTab = useRef<NoteTab | null>(null);
  const { wordMarks, wordsKey, metGlossary, metExhibitIds } = seen;
  useEffect(() => {
    if (noteTab === "words") seen.see("words", wordMarks);
  // The words as a key: the list itself is made again at each render.
  // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [noteTab, wordsKey]);
  const discoveredKey = game?.discoveredClueIds.join("\n");
  useEffect(() => {
    if (noteTab === "clues" && game) seen.see("clues", game.discoveredClueIds);
  // The clues as a key: the list itself is a new array after each action.
  // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [noteTab, discoveredKey]);
  // 旅の図鑑: in ≡メニュー for a journey that has terms; its dot while a term met in play has not been seen there. Opening it
  // shows 「NEW」 on those terms (as they were as it opened) and counts them as seen.
  // The journey of the game on screen (a Debug session opens any journey's scene).
  const glossaryJourneyId = (game && getJourneyForCity(game.currentCityId)?.id) ?? journeyId;
  const hasTerms = journeyTerms(glossaryJourneyId).length > 0;
  // The terms new as 旅の図鑑's page opened (its 「NEW」), counted as seen from then.
  const [glossaryNewIds, setGlossaryNewIds] = useState<string[]>([]);
  function openGlossary() {
    if (!hasTerms) return;
    setGlossaryNewIds(unseenIds(seen.marks?.glossary, metGlossary));
    seen.see("glossary", metGlossary);
    lastNoteTab.current = "glossary";
    setNoteTab("glossary");
  }
  // 旅の展示室 (2026-12-13 user decision: a new page of the note), as 旅の図鑑: for a journey that has exhibits; its dot while an
  // exhibit met in play has not been seen there; opening it shows 「NEW」 on those and counts them as seen.
  const hasExhibits = journeyExhibits(glossaryJourneyId).length > 0;
  const [exhibitNewIds, setExhibitNewIds] = useState<string[]>([]);
  function openExhibits() {
    if (!hasExhibits) return;
    setExhibitNewIds(unseenIds(seen.marks?.exhibits, metExhibitIds));
    seen.see("exhibits", metExhibitIds);
    lastNoteTab.current = "exhibits";
    setNoteTab("exhibits");
  }
  // 旅のことば (2026-11-20): for a journey with words of the country, or once this device has learned one in it.
  const hasWords = journeyHasLocalWords(glossaryJourneyId) || learnedWords.length > 0;
  // The note's pages, in their order (none: no 「ノート」 in the header).
  const pages = ([hasWords && "words", hasTerms && "glossary", hasExhibits && "exhibits", clues && "clues"] as (NoteTab | false)[])
    .filter((page): page is NoteTab => !!page);
  const newPages = pages.filter((page) => page === "words" ? seen.wordsNew : page === "clues" ? seen.cluesNew
    : page === "exhibits" ? seen.exhibitsNew : seen.glossaryNew);
  function openWords() {
    lastNoteTab.current = "words";
    setNoteTab("words");
  }
  /** 手がかり帳's page (the note's own button, the reasoning's 「手がかり帳を開く」, the observation's 「手がかり帳」). */
  function openClues() {
    lastNoteTab.current = "clues";
    setNoteTab("clues");
  }
  function openPage(page: NoteTab) {
    if (page === "words") openWords();
    else if (page === "clues") openClues();
    else if (page === "exhibits") openExhibits();
    else openGlossary();
  }
  /**
   * The header's 「ノート」: on the page with something new (手がかり帳's first), else on 手がかり帳 where the scene offers it,
   * else on the page shown last, else on the first.
   */
  function open() {
    const last = lastNoteTab.current;
    openPage(newPages.includes("clues") ? "clues" : newPages[0] ?? (clues ? "clues" : last && pages.includes(last) ? last : pages[0]));
  }
  /** After a load or Debug's return: the clue book of the scene left closes; another page of the note stays. */
  function closeClues() {
    setNoteTab((tab) => (tab === "clues" ? null : tab));
  }
  function close() {
    setNoteTab(null);
  }
  return {
    tab: noteTab, pages, newPages, openPage, openClues, open, close, closeClues,
    glossary: hasTerms ? { journeyId: glossaryJourneyId, met: metGlossary, newIds: glossaryNewIds } : undefined,
    exhibits: hasExhibits ? { journeyId: glossaryJourneyId, met: metExhibitIds, newIds: exhibitNewIds } : undefined,
  };
}
