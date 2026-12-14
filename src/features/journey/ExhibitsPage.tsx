import { useMemo, useState } from "react";
import { journeyExhibits, tourismAssets } from "../../content";
import type { ListedExhibit } from "../../content/exhibits";
import { ExhibitEntryDialog } from "./ExhibitEntryDialog";
import { exhibitBook, exhibitProgress, exhibitProgressSpoken } from "./exhibit-book";
import "./glossary.css";
import "../../components/exhibit-show.css";
import { served } from "../../components/served";
import { derivedImagePath } from "../../content/derived-images";
import { t } from "../../i18n";

const photoOf = (exhibit: ListedExhibit) => tourismAssets.find((asset) => asset.id === exhibit.imageId);

/**
 * 「旅の展示室」, a page of ≡メニュー's 「ノート」 (NoteDialog.tsx; 2026-12-13 user decision): the journey's exhibits as small
 * cards in its order (exhibit-book.ts), as 旅の図鑑's (GlossaryPage.tsx; the same cards), with how far the save has come
 * (「3 / 12」). An exhibit met shows its photo (the square `thumb` content:build makes) and name (「NEW」 on one met since
 * 旅の展示室 was last opened, `newIds`); one not met yet is an empty card. A card opens the exhibit larger (ExhibitEntryDialog:
 * the picture to look at closely, where it is shown, the description) over the note, which it closes back to. The
 * picture's credit is not shown here: ゲームの設定 → 出典・権利の一覧 lists every tourism photo the journey serves. In Debug
 * mode (`revealAll`) every exhibit shows, those not met marked 「未入手」. It shows no relationship value.
 */
export function ExhibitsPage({ journeyId, met, newIds, revealAll = false }: {
  journeyId: string; met: readonly string[]; newIds: readonly string[]; revealAll?: boolean;
}) {
  const book = useMemo(() => exhibitBook(journeyExhibits(journeyId), met, newIds), [journeyId, met, newIds]);
  const [opened, setOpened] = useState<{ exhibit: ListedExhibit; met: boolean } | null>(null);
  return <>
    <p className="glossary-progress" data-testid="exhibits-progress">
      <span aria-hidden="true">{exhibitProgress(book)}</span><span className="sr-only">{exhibitProgressSpoken(book)}</span>
    </p>
    {revealAll && <p className="fine-print glossary-debug-note">{t("Debug：まだ出会っていない展示も「未入手」の印を付けて出しています。")}</p>}
    {book.met === 0 && !revealAll && <p className="ds-empty glossary-empty">{t("まだ出会った展示はありません。")}</p>}
    <ul className="glossary-grid exhibits-grid">
      {book.cards.map(({ exhibit, met: isMet, isNew }) => {
        const photo = photoOf(exhibit);
        return <li key={exhibit.id}>
          {isMet || revealAll
            ? <button type="button" className="ds-row glossary-card" data-testid={`exhibit-card-${exhibit.id}`} data-met={isMet || undefined}
              onClick={() => setOpened({ exhibit, met: isMet })}>
              <span className="glossary-card-photo">{photo && <img src={served(derivedImagePath(photo, "thumb"))} alt="" loading="lazy" decoding="async" />}</span>
              <span className="glossary-card-name">{exhibit.nameJa}</span>
              {isNew && <><span className="glossary-card-new" aria-hidden="true">NEW</span><span className="sr-only">{t("、新しい展示")}</span></>}
              {!isMet && <span className="glossary-card-unmet">{t("未入手")}</span>}
            </button>
            : <div className="ds-row glossary-card glossary-card-empty" data-testid={`exhibit-card-${exhibit.id}`}>
              <span className="glossary-card-photo" aria-hidden="true">{t("？")}</span>
              <span className="sr-only">{t("まだ出会っていない展示")}</span>
            </div>}
        </li>;
      })}
    </ul>
    {opened && <ExhibitEntryDialog exhibit={opened.exhibit} met={opened.met} onClose={() => setOpened(null)} />}
  </>;
}
