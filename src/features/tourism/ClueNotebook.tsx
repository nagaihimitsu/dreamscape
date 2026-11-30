import { t } from "../../i18n";
import { useLayoutEffect, useRef, useState } from "react";
import { getCityContent, landmarks, tourismClues } from "../../content";
import { notebookClues } from "./notebook-clues";
import { playSe } from "../../audio/sound-effects";
import { ClueDetails } from "./ClueDetails";
import { ClueImage } from "./ClueImage";
import { caseProvenanceLabel, cityProvenanceLabel, isHeardClue } from "./clue-source";
import "./notebook.css";
import { FitText } from "../../components/FitText";

export interface NotebookReasoning {
  caseClueIds: string[];
  /** The opponent's claim, quoted over the case file. No question with it (2026-11-20 user decision): the question
   * after the evidence named the clue that answers it, and its English showed with 英語オフ on too. */
  claimText: string;
  selectedIds: string[];
  maxSelections: 1 | 2;
  selectionEnabled: boolean;
  /** Whether choosing or putting back this clue is possible now (canToggleReasoningClue). */
  canToggle: (id: string) => boolean;
  onSelect: (id: string) => void;
  clues?: typeof tourismClues;
}

/** What 手がかり帳's page shows: the place or the city finale's city, the clues found, a reasoning quiz's case file. */
export interface ClueBookProps {
  landmarkId?: string;
  cityId?: string;
  discoveredIds: string[];
  onObserve?: () => void;
  /** The documents listed for reading now (getReadableDocumentIds); the unread ones get 「資料を読む」. */
  readableDocumentIds?: readonly string[];
  onDiscoverDocument?: (id: string) => boolean;
  reasoning?: NotebookReasoning;
}

/** Where 手がかり帳's clues are from, over the note's title on its page: the landmark, else the city finale's city. */
export function clueBookPlace({ landmarkId, cityId }: Pick<ClueBookProps, "landmarkId" | "cityId">): string {
  return landmarks.find((item) => item.id === landmarkId)?.nameJa ?? (cityId ? getCityContent(cityId).city.nameJa : t("旅の記録"));
}

/**
 * 手がかり帳 (S1, S6): a page of 「ノート」 while a sightseeing guide or a battle offers it (NoteDialog; 2026-11-29 user
 * decision: one with the note, the header's own mark gone). The clue shown, one at a time (‹ ›, the picker), a reasoning
 * quiz's claim and case file with its choice of evidence and 「推理に戻る」 (`onClose`: the note closes), or 「観光に戻って
 * 調べる」 back to the observation.
 */
export function ClueBookPage({
  landmarkId,
  cityId,
  discoveredIds,
  onClose,
  onObserve,
  readableDocumentIds = [],
  onDiscoverDocument,
  reasoning,
}: ClueBookProps & { onClose: () => void }) {
  const clues = notebookClues({
    landmarkId, cityId, discoveredIds, readableDocumentIds, caseClueIds: reasoning?.caseClueIds, clues: reasoning?.clues,
  });
  const [currentId, setCurrentId] = useState(
    () => [...(reasoning?.selectedIds ?? [])].reverse().find((id) => clues.some((clue) => clue.id === id)) ?? clues[0]?.id ?? "",
  );
  const readingArea = useRef<HTMLDivElement>(null);
  useLayoutEffect(() => {
    if (readingArea.current) readingArea.current.scrollTop = 0;
  }, [currentId]);
  const currentIndex = Math.max(0, clues.findIndex((clue) => clue.id === currentId));
  const current = clues[currentIndex];
  const currentSelected = !!current && !!reasoning?.selectedIds.includes(current.id);
  const canSelectCurrent = !!current && !!reasoning?.caseClueIds.includes(current.id);
  const unreadDocument = !!current && readableDocumentIds.includes(current.id) && !discoveredIds.includes(current.id) && !!onDiscoverDocument && !reasoning;
  // A clue a scene gives, once recorded, was heard in conversation (2026-11-18): said so, and shown without its landmark's
  // photo. Not found yet (a reasoning quiz's case file), it is a case file like the others.
  const heard = !!current && discoveredIds.includes(current.id) && isHeardClue(current.id);
  // The mark over it (a reasoning quiz's, a city finale's) already says it was heard: no heading of its kind says it again.
  const marked = !!reasoning || !!cityId;
  return (
    <>
      {reasoning?.claimText && (
        <aside
          className="case-context"
          aria-label={t("照らし合わせる主張")}
          data-testid="case-context"
        >
          <p className="case-context-label">{t("相手の主張")}</p>
          <blockquote>{reasoning.claimText}</blockquote>
        </aside>
      )}
      {clues.length > 0 && (
        <div className="clue-navigation" aria-label={t("手がかりの切り替え")}>
          <button
            type="button"
            className="clue-page-button"
            disabled={currentIndex === 0}
            aria-label={t("前の手がかり")}
            onClick={() => {
              playSe("ui_page");
              setCurrentId(clues[currentIndex - 1].id);
            }}
          >
            <span aria-hidden="true">‹</span>
          </button>
          <label className="clue-picker">
            <span className="sr-only">{t("表示する手がかり")}</span>
            <select
              data-testid="clue-picker"
              value={current?.id ?? ""}
              onChange={(event) => setCurrentId(event.target.value)}
            >
              {clues.map((clue, index) => (
                <option key={clue.id} value={clue.id}>
                  {index + 1}. {clue.titleJa}{reasoning?.selectedIds.includes(clue.id) ? t("（選択中）") : ""}
                </option>
              ))}
            </select>
          </label>
          <button
            type="button"
            className="clue-page-button"
            disabled={currentIndex >= clues.length - 1}
            aria-label={t("次の手がかり")}
            onClick={() => {
              playSe("ui_page");
              setCurrentId(clues[currentIndex + 1].id);
            }}
          >
            <span aria-hidden="true">›</span>
          </button>
        </div>
      )}
      <div className="cluebook-body" data-testid="cluebook" ref={readingArea}>
        <p className="sr-only">
          {reasoning
            ? t("ケース資料は未発見でも読めます。何度開いても、時間制限やペナルティはありません。")
            : t("見つけたことは、何度でも読み返せます。")}
        </p>
        {clues.length === 0 ? (
          <p className="empty-clues">
            {t("まだ手がかりはありません。")}
          </p>
        ) : (
          current && (
            <article
              className={`notebook-clue${currentSelected ? " case-selected" : ""}`}
              data-testid={`notebook-${current.id}`}
              key={current.id}
            >
              {reasoning && (
                <p className="case-provenance">{caseProvenanceLabel(discoveredIds.includes(current.id), heard)}</p>
              )}
              {cityId && (
                <p className="case-provenance">{cityProvenanceLabel(current, heard)}</p>
              )}
              {unreadDocument ? <>
                <h3><FitText text={current.titleJa} /></h3>
                <button className="secondary" data-testid={`read-document-${current.id}`} onClick={() => onDiscoverDocument(current.id)}>{t("資料を読む")}</button>
              </> : <ClueDetails clue={current} heard={heard} kind={!(heard && marked)} image={heard ? undefined : <ClueImage clue={current} />} />}
            </article>
          )
        )}
      </div>
      {reasoning && (
        <footer className="case-footer">
          <p aria-live="polite">
            {t("{count} / {max} 枚を選択", { count: reasoning.selectedIds.length, max: reasoning.maxSelections })}
            {reasoning.selectionEnabled &&
              reasoning.maxSelections === 2 &&
              reasoning.selectedIds.length === 2 && (
                <span>{t("変更するときは、選択中の証拠を外してください。")}</span>
              )}
          </p>
          <div className="case-footer-actions">
            {canSelectCurrent && current && (
              <button
                className="case-select"
                data-testid={`select-evidence-${current.id}`}
                aria-pressed={currentSelected}
                disabled={!reasoning.canToggle(current.id)}
                onClick={() => reasoning.onSelect(current.id)}
              >
                {currentSelected ? (reasoning.selectionEnabled ? t("✓ 選択中 · 外す") : t("✓ 提示した証拠")) : t("この証拠を選ぶ")}
              </button>
            )}
            <button className="primary" data-testid="case-return" onClick={onClose}>{t("推理に戻る")}</button>
          </div>
        </footer>
      )}
      {!reasoning && onObserve && (
        <div className="clue-footer"><button className="secondary" onClick={onObserve}>{t("観光に戻って調べる")}</button></div>
      )}
    </>
  );
}
