import { tourismClues, type TourismClue } from "../../content";

export interface NotebookClueScope {
  /** The observation whose clues the book reads (the open scene's). */
  landmarkId?: string;
  discoveredIds: readonly string[];
  /** The documents listed for reading now (getReadableDocumentIds). */
  readableDocumentIds?: readonly string[];
  /** A reasoning quiz's case file: listed and read whether found or not. */
  caseClueIds?: readonly string[];
  /** The clues to read from; every journey's by default. */
  clues?: readonly TourismClue[];
}

/**
 * The clues the clue book lists: its place's found ones, the documents listed for reading now and a reasoning quiz's case file
 * (wherever its clues are: a scene's may be of several landmarks of its city; docs/17 stage 2).
 */
export function notebookClues({ landmarkId, discoveredIds, readableDocumentIds = [], caseClueIds, clues = tourismClues }: NotebookClueScope) {
  return clues.filter((clue) => !!caseClueIds?.includes(clue.id) ||
    (clue.landmarkId === landmarkId && (discoveredIds.includes(clue.id) || readableDocumentIds.includes(clue.id))));
}

/**
 * Of those, the ones whose words the book shows (outside a reasoning quiz an unread document shows only its title and
 * 「資料を読む」): ≡メニュー's 「画面の出典」 lists their sources (2026-11-20 user decision).
 */
export function shownNotebookClues(scope: NotebookClueScope) {
  const listed = notebookClues(scope);
  return scope.caseClueIds ? listed : listed.filter((clue) => scope.discoveredIds.includes(clue.id));
}
