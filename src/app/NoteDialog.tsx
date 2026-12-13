import { lazy } from "react";
import { Modal, ModalTitle } from "../components/Modal";
import { LazyDialog } from "../components/LazyDialog";
import { NewDot } from "../components/fx";
import { LocalWords } from "../features/learning/LocalWords";
import { localWordGroups } from "../features/learning/local-words";
import { ClueBookPage, clueBookPlace, type ClueBookProps } from "../features/tourism/ClueNotebook";
import "./note-dialog.css";

import { t } from "../i18n";
// 旅の図鑑's page, from a file of its own (the title page does not load it).
const GlossaryPage = lazy(() => import("../features/journey/GlossaryPage").then((module) => ({ default: module.GlossaryPage })));
// 旅の展示室's page, likewise (2026-12-13).
const ExhibitsPage = lazy(() => import("../features/journey/ExhibitsPage").then((module) => ({ default: module.ExhibitsPage })));

export type NoteTab = "words" | "glossary" | "exhibits" | "clues";

/** Each page's name, in the order the note shows them. */
export const NOTE_PAGE_NAMES: Readonly<Record<NoteTab, string>> = {
  words: t("旅のことば"), glossary: t("旅の図鑑"), exhibits: t("旅の展示室"), clues: t("手がかり帳"),
};

/** The menu item's and the dialog's name: the page's own for a note of one page, 「ノート」 for more. */
export const noteName = (pages: readonly NoteTab[]): string => (pages.length === 1 ? NOTE_PAGE_NAMES[pages[0]] : t("ノート"));

/**
 * 「ノート」 (≡メニュー; 2026-11-20 user decisions): what the journey taught, on the pages the journey has (`pages`), chosen
 * at its top: 「旅のことば」 (the words of the country learned on this device, LocalWords), 「旅の図鑑」 (GlossaryPage) and
 * 「旅の展示室」 (ExhibitsPage, 2026-12-13 user decision: a new page of the note);
 * (英語ノート went with the Japanese-only quizzes: docs/16 stage 4b); 「手がかり帳」 (ClueBookPage, `clueBook`) while a sightseeing
 * guide or a scene's reasoning quiz offers it (2026-11-29 user decision: the clue book is one with the note), in its own taller frame,
 * the place over the title. A page with something the player has not opened it on has
 * a dot (`newPages`). A note of one page has no buttons and that page's name. The page shown is GameApp's (`tab`).
 * Opened under the finger from the menu's panel, it takes no press for a moment (settlePresses); a dialog for viewing, a
 * tap on the dimmed page around also closes it.
 */
export function NoteDialog({ pages, tab, onTab, learnedWords = [], glossary, exhibits, clueBook, newPages, onClose }: {
  pages: readonly NoteTab[];
  tab: NoteTab;
  onTab: (tab: NoteTab) => void;
  /** The words of the country learned on this device in this journey (useLocalWords), in the order learned. */
  learnedWords?: readonly string[];
  /** 旅の図鑑's page: the journey, the terms met, those new as the page opened, and Debug's showing of every term. */
  glossary?: { journeyId: string; met: readonly string[]; newIds: readonly string[]; revealAll: boolean };
  /** 旅の展示室's page: the journey, the exhibits met, those new as the page opened, and Debug's showing of every exhibit. */
  exhibits?: { journeyId: string; met: readonly string[]; newIds: readonly string[]; revealAll: boolean };
  /** 手がかり帳's page: what the scene on screen gives it. */
  clueBook?: ClueBookProps;
  newPages: readonly NoteTab[];
  onClose: () => void;
}) {
  const shown: NoteTab = pages.includes(tab) ? tab : pages[0];
  const clues = shown === "clues" ? clueBook : undefined;
  const frame = shown === "glossary" || shown === "exhibits" ? "glossary-modal"
    : clues ? `clue-notebook is-wide is-framed${clues.reasoning ? " case-notebook" : ""}` : "words-note";
  return <Modal labelledBy="note-title" className={`${frame} note-dialog`} onClose={onClose} settlePresses closeOnBackdrop>
    <ModalTitle id="note-title" className={clues ? "cluebook-header" : undefined}
      eyebrow={clues && clueBookPlace(clues)} onClose={onClose}
      closeTestId={clues ? "cluebook-close" : "note-close"}>{noteName(pages)}</ModalTitle>
    {pages.length > 1 && <div className="note-tabs" role="group" aria-label={t("ノートのページ")}>
      {pages.map((page) => <button key={page} type="button" className="ds-tab fx-host" aria-pressed={shown === page}
        data-testid={`note-tab-${page}`} onClick={() => onTab(page)}>
        {NOTE_PAGE_NAMES[page]}{newPages.includes(page) && shown !== page && <NewDot label={t("新しい項目あり")} />}
      </button>)}
    </div>}
    {shown === "words" ? <>
        <p className="fine-print">{t("物語で覚えたその国の言葉です（この端末に残ります）。")}</p>
        <LocalWords groups={localWordGroups(learnedWords)} />
      </>
      : shown === "clues" ? clues && <ClueBookPage {...clues} onClose={onClose} />
      : shown === "exhibits" ? exhibits && <LazyDialog onClose={() => onTab(pages[0])}><ExhibitsPage {...exhibits} /></LazyDialog>
      : glossary && <LazyDialog onClose={() => onTab(pages[0])}><GlossaryPage {...glossary} /></LazyDialog>}
  </Modal>;
}
