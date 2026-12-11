import { useState } from "react";
import { DEFAULT_ITEM_ICON } from "../content/code-images";
import { DismissLayer } from "./DismissLayer";
import { NewDot, Sparkle, SPARKLE_MS, useCuePlaying } from "./fx";
import { Icon } from "./icons";
import { CloseButton } from "./Modal";
import { useHeaderPopover } from "./useHeaderPopover";
import "./held-items.css";
import { MOTION } from "./motion";
import { served } from "./served";

import { t } from "../i18n";
/** `iconPath`: the item's own icon from its catalog entry; a generic icon otherwise. */
/** `lines`: what is written on the item (a note's lines, the catalog's `linesJa`), shown in order under the description. */
export type HeldItem = { id: string; name: string; description: string; lines?: string[]; iconPath?: string };

/** How long an item given away or used plays (milliseconds; held-items.css): the picture's shrink and its icon's float. */
const SPENT_MS = MOTION.slow;

const iconPath = (path: string | undefined) => served(path ?? DEFAULT_ITEM_ICON);
const iconSource = (item: HeldItem) => iconPath(item.iconPath);
const ItemLines = ({ item }: { item: HeldItem }) => item.lines
  ? <ol className="held-item-lines" aria-label={t("{name}に書かれていること", { name: item.name })}>{item.lines.map((line, index) => <li key={index}>{line}</li>)}</ol>
  : null;
/** 「NEW」 beside an item the player had not looked at when the detail opened (read as 「新しい品物」). */
const NewTag = () => <span className="held-item-new"><span aria-hidden="true">NEW</span><span className="sr-only">{t("新しい品物")}</span></span>;

/**
 * The items held in this city, in the header (UI redesign U20): one item is its
 * own picture's button, two or more share one 「所持品」 button with their count.
 * Either opens a detail under the header (the item, or every held item), closed
 * by its ×, by Esc (the focus goes back to the button), by a tap anywhere else,
 * which does nothing else (DismissLayer), or by the focus leaving the group (Tab
 * past the detail, Shift+Tab before the button), as ≡メニュー's panel does: the
 * detail pauses the scene while it is open, so it never stays open behind the
 * focus. Items
 * are read-only here: using them remains part of their events. `gained`: how many
 * times the header has shown a new item; each new count pops the button's picture
 * once (journey-hud.css; the button itself stays where it is), then キラリ crosses
 * the button (fx.tsx). `spent`: how many times the header has shown an item given
 * away or used, with that item's icon; each new count shrinks the picture for a
 * moment while a faint copy of the icon floats up from the button and fades (from
 * where the button was, when it was the last item). `newIds`: the items the player
 * has not looked at in the open detail (GameApp's memory): a dot on the button,
 * said in its name (「新しい品物あり」), and 「NEW」 beside them in the detail for
 * that opening; `onSeen` runs as the detail opens with some (2026-11-13 user decision).
 */
export function HeldItems({ items, gained, spent, newIds = [], onSeen }: {
  items: HeldItem[]; gained?: number; spent?: { count: number; iconPath?: string }; newIds?: readonly string[];
  onSeen?: () => void;
}) {
  // The items new as the detail opened: their 「NEW」 stays while it is open (the next opening has none).
  const [openedNew, setOpenedNew] = useState<readonly string[]>([]);
  const gainedPlaying = useCuePlaying(gained, SPARKLE_MS);
  const spentPlaying = useCuePlaying(spent?.count, SPENT_MS);
  const single = items.length === 1 ? items[0] : undefined;
  const fresh = newIds.length > 0;
  const popover = useHeaderPopover(items.length > 0, () => {
    setOpenedNew(newIds);
    if (fresh) onSeen?.();
  });
  const { shown } = popover;

  const ghost = spentPlaying && spent
    ? <span key={spent.count} className="held-item-ghost" aria-hidden="true"><img src={iconPath(spent.iconPath)} alt="" /></span>
    : null;
  // The last item given away: its icon still floats up from where the button was.
  if (!items.length) return ghost && <span className="held-items-gone" aria-hidden="true">{ghost}</span>;
  const isNew = (item: HeldItem) => openedNew.includes(item.id);
  return (
    <div className="held-items" {...popover.groupProps} aria-label={t("所持品")}>
      <button
        {...popover.buttonProps}
        className={`held-item-button fx-host${single ? "" : " held-items-bag"}`}
        aria-label={`${single ? t("{name}の詳細", { name: single.name }) : t("所持品（{count}個）", { count: items.length })}${fresh ? t("、新しい品物あり") : ""}`}
      >
        {/* A new key per new or spent item plays its cue once; one item to more (or back) keeps it. */}
        <span key={`picture-${gained ?? 0}-${spent?.count ?? 0}`} className="held-item-picture"
          data-gained={gainedPlaying ? "" : undefined} data-spent={spentPlaying && !gainedPlaying ? "" : undefined}>
          {single
            ? <img src={iconSource(single)} alt="" />
            : <><span className="held-items-bag-icon"><Icon name="bag" /><span className="held-items-count">{items.length}</span></span><span className="held-items-word">{t("所持品")}</span></>}
        </span>
        <Sparkle playing={gainedPlaying} cue={gained} />
        {ghost}
        {fresh && <NewDot />}
      </button>
      {shown && <>
        <DismissLayer owner={popover.group.current} onClose={popover.close} />
        <div {...popover.panelProps} className="held-item-detail ds-glass ds-card">
          <div className="held-item-detail-heading">
            <strong id={popover.nameId}>{single ? single.name : t("所持品（{count}個）", { count: items.length })}</strong>
            {single && isNew(single) && <NewTag />}
            <CloseButton className="held-item-close" label={single ? t("品物の詳細を閉じる") : t("所持品を閉じる")} onClose={() => popover.close(true)} />
          </div>
          {single
            ? <><p>{single.description}</p><ItemLines item={single} /></>
            : <ul className="held-item-list">{items.map((item) => <li key={item.id}>
              <img src={iconSource(item)} alt="" />
              <div><strong>{item.name}</strong>{isNew(item) && <NewTag />}<p>{item.description}</p><ItemLines item={item} /></div>
            </li>)}</ul>}
        </div>
      </>}
    </div>
  );
}
