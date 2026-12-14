import { useEffect, useRef, useState } from "react";
import { ConfirmActionButton, useSettling } from "../components/ConfirmActionButton";
import { Modal, ModalAnswers, ModalTitle } from "../components/Modal";
import {
  formatOldDataSize, readOldData, removeChosenOldData,
  type KeyedStorage, type OldDataContext, type OldDataItem, type OldDataListing,
} from "../persistence/old-data";

import { t } from "../i18n";
type Notice = { role: "status" | "alert"; text: string };

function readList(storage: KeyedStorage, context: OldDataContext): OldDataListing | null {
  try { return readOldData(storage, context); } catch { return null; }
}

const backupTime = (time: number) =>
  new Date(time).toLocaleString("ja-JP", { year: "numeric", month: "numeric", day: "numeric", hour: "2-digit", minute: "2-digit" });

function KeyList({ item }: { item: OldDataItem }) {
  return <ul className="old-data-keys">
    {item.keys.map((entry) => <li key={entry.key}>
      <code>{entry.key}</code>
      <span>{entry.noteJa}{entry.backedUpAt === null ? "" : t("・{time}に退避", { time: backupTime(entry.backedUpAt) })}・{formatOldDataSize(entry.chars)}</span>
    </li>)}
  </ul>;
}

/**
 * 「古い保存データの整理」: lists what old-data.ts says may be removed, removes the chosen items only
 * after a second, explicit confirmation, and only while no other tab has those journeys open.
 */
export function OldDataCleanup({ storage, context, onClose }: { storage: KeyedStorage; context: OldDataContext; onClose: () => void }) {
  const [listing, setListing] = useState(() => readList(storage, context));
  const [chosen, setChosen] = useState<string[]>([]);
  const [confirming, setConfirming] = useState(false);
  // The press already being handled: a second press that reaches 「消去する」 before it re-renders
  // as disabled (two clicks in one task) removes nothing more and leaves the first result shown.
  const pressed = useRef(false);
  const [working, setWorking] = useState(false);
  const [notice, setNotice] = useState<Notice | null>(null);
  // After a result the list's 「選んだデータを消去する」 waits a moment as well, so the result line is
  // seen before another confirmation can open (where 「消去する」 was, the list shows its line of what
  // is chosen, which takes no press). Each result is a new notice, and opening the confirmation clears
  // it, so the list that 「消去せず戻る」 returns to does not wait (its focus goes to 「選んだデータを消去する」).
  const footSettling = useSettling(notice);
  // A step change rebuilds the dialog's content: the confirmation starts at its heading (read first,
  // scrolled into view); a result at its line, which is rendered already filled, so a screen reader
  // reads it from the focus rather than from a live region it never saw change; 「消去せず戻る」
  // returns to the button it came from.
  const [focusRequest, setFocusRequest] = useState<{ target: "heading" | "notice" | "remove" } | null>(null);
  const heading = useRef<HTMLHeadingElement>(null);
  const body = useRef<HTMLDivElement>(null);
  const noticeLine = useRef<HTMLParagraphElement>(null);
  const removeButton = useRef<HTMLButtonElement>(null);
  useEffect(() => {
    if (!focusRequest) return;
    if (focusRequest.target === "remove" && removeButton.current) removeButton.current.focus();
    else {
      body.current?.scrollTo({ top: 0 });
      (focusRequest.target === "notice" && noticeLine.current ? noticeLine.current : heading.current)?.focus({ preventScroll: true });
    }
  }, [focusRequest]);
  const items = listing?.items ?? [];
  const chosenItems = items.filter((item) => chosen.includes(item.id));
  const chosenKeys = chosenItems.reduce((count, item) => count + item.keys.length, 0);

  function reread(next: Notice) {
    const fresh = readList(storage, context);
    setListing(fresh);
    setChosen((ids) => ids.filter((id) => fresh?.items.some((item) => item.id === id)));
    setConfirming(false);
    setNotice(next);
    setFocusRequest({ target: "notice" });
  }
  async function remove() {
    if (!listing || pressed.current) return;
    pressed.current = true;
    setWorking(true);
    const locks = typeof navigator === "undefined" ? undefined : navigator.locks;
    const run = await removeChosenOldData(storage, locks, listing, chosen);
    pressed.current = false;
    setWorking(false);
    if (run.status === "busy") {
      const owner = chosenItems.find((item) => item.lock?.name === run.name)?.lock?.ownerJa ?? t("選んだ旅行編");
      reread({ role: "alert", text: t("{owner}を別のタブで開いているため、何も消去しませんでした。そのタブを閉じてからやり直してください。", { owner }) });
    } else if (run.status === "unsupported") {
      reread({ role: "alert", text: t("このブラウザでは別タブとの競合を防げないため、何も消去しませんでした。") });
    } else if (run.value.ok) {
      setChosen([]);
      reread({ role: "status", text: t("消去しました（キー{count}個）。", { count: run.value.removedKeys.length }) });
    } else {
      reread({ role: "alert", text: run.value.message });
    }
  }

  const back = () => { setConfirming(false); setFocusRequest({ target: "remove" }); };
  // The dialog keeps one size in both steps (styles.css, dialog.old-data) and its buttons stay at its foot, side by
  // side (user decisions 2026-11-08 and 2026-11-14): the list's 「選んだデータを消去する」 on the left, beside a line of
  // what is chosen; the confirmation's 「消去せず戻る」 takes exactly its place and 「消去する」 that of the line. The
  // second tap of a double tap on 「選んだデータを消去する」, quick or slow, lands on 「消去せず戻る」 and goes back to
  // the list; nothing is removed. ConfirmActionButton's wait covers a quick tap that does reach 「消去する」. After a
  // result, 「選んだデータを消去する」 waits too (footSettling). The list closes from its title bar's 「× 閉じる」 (or Esc);
  // the confirmation, like every confirmation, has only its two answers (Esc goes back to the list).
  return <Modal labelledBy="old-data-title" className="old-data is-framed" onClose={confirming ? back : onClose}>
    {confirming
      ? <ModalTitle id="old-data-title" headingRef={heading}>{t("選んだ保存データを消去しますか？")}</ModalTitle>
      : <ModalTitle id="old-data-title" headingRef={heading} onClose={onClose}>{t("古い保存データの整理")}</ModalTitle>}
    <div className="old-data-body" ref={body}>
      {confirming ? <>
        <p>{t("次の{count}件（キー{keys}個）を消去します。元には戻せません。", { count: chosenItems.length, keys: chosenKeys })}</p>
        <ul className="old-data-list">
          {chosenItems.map((item) => <li key={item.id} className="ds-note">
            <strong>{item.titleJa}</strong>
            <p className="old-data-impact">{item.impactJa}</p>
            <KeyList item={item} />
          </li>)}
        </ul>
        <p className="fine-print">{t("一覧にないデータ（開いている旅行編のセーブ、今の版で読み込めるセーブ、この版にある旅行編のクイズと旅のことばの記録、表示設定など）は残ります。選んだ旅行編を別のタブで開いている間は消去できません。")}</p>
      </> : <>
        <p>{t("このブラウザに残っている、今のゲームでは使わない保存データです。消去するものを選んでください。")}</p>
        {notice && <p className="old-data-notice" role={notice.role} ref={noticeLine} tabIndex={-1}>{notice.text}</p>}
        {!listing ? <p role="alert">{t("保存データを読み取れませんでした。ブラウザの保存設定を確認してください。")}</p>
          : items.length === 0 ? <p>{t("整理できる古い保存データはありません。")}</p>
          : <ul className="old-data-list">
            {items.map((item) => <li key={item.id} className="ds-note">
              <label className="translation-setting">
                <input type="checkbox" checked={chosen.includes(item.id)}
                  onChange={(event) => setChosen((ids) => event.target.checked ? [...ids, item.id] : ids.filter((id) => id !== item.id))} />
                <span><strong>{item.titleJa}</strong> <span className="old-data-size">{t("（{size}）", { size: formatOldDataSize(item.keys.reduce((sum, entry) => sum + entry.chars, 0)) })}</span></span>
              </label>
              <p className="old-data-impact">{item.impactJa}</p>
              <KeyList item={item} />
            </li>)}
          </ul>}
        <p className="fine-print">{t("開いている旅行編のセーブ、今の版で読み込めるセーブ、この版にある旅行編のクイズと旅のことばの記録、表示設定などは一覧に出ず、消去しません。ほかのサイトのデータにも触れません。")}</p>
      </>}
    </div>
    {confirming ? <div className="old-data-actions">
      <ModalAnswers
        cancel={<button type="button" className="secondary" onClick={back}>{t("消去せず戻る")}</button>}
        action={<ConfirmActionButton className="danger-button" disabled={working} onClick={() => void remove()}>{t("消去する")}</ConfirmActionButton>} />
    </div> : items.length > 0 && <div className="old-data-actions">
      <div className="modal-answers">
        <button type="button" className="danger-button" ref={removeButton} disabled={!chosenItems.length || footSettling}
          onClick={() => { setNotice(null); setConfirming(true); setFocusRequest({ target: "heading" }); }}>{t("選んだデータを消去する")}</button>
        <p className="fine-print old-data-hint">{chosenItems.length ? t("{count}件を選んでいます。", { count: chosenItems.length }) : t("消去するものにチェックを付けると押せます。")}</p>
      </div>
    </div>}
  </Modal>;
}
