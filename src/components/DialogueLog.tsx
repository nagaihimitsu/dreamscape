import { Fragment, useCallback, useEffect, useId, useRef, useState } from "react";
import type { LineDelivery } from "../content/tags";
import { emphasisSpans } from "../content/emphasis";
import { Icon } from "./icons";
import { Modal, ModalTitle } from "./Modal";
import "./dialogue-log.css";

import { t } from "../i18n";
export interface DialogueLogEntry {
  revision: number;
  speaker: string;
  text: string;
  /** The line's `# em:` and `# em_shake:` words (2026-11-13): the log shows both in bold, without motion. */
  em?: string;
  emShake?: string;
  /** A letter's line with its `# translation:` (2026-11-15): the text is English, this its Japanese, shown under it. */
  translationJa?: string;
}

/** Only completely displayed lines are kept, in memory and for one event. */
export function useDialogueLog(
  eventKey: string,
  revision: number,
  speaker: string,
  text: string,
  /** The line's delivery: its emphasised words go into the log with it. */
  delivery?: Pick<LineDelivery, "em" | "emShake">,
  /** A letter's line's `# translation:` (the frame's `letter.translationJa`): it goes into the log under the line. */
  translationJa?: string,
) {
  const em = delivery?.em;
  const emShake = delivery?.emShake;
  const [state, setState] = useState<{
    eventKey: string;
    readyRevision: number | null;
    entries: DialogueLogEntry[];
  }>({ eventKey, readyRevision: null, entries: [] });
  useEffect(() => {
    setState((old) =>
      old.eventKey === eventKey
        ? old
        : { eventKey, readyRevision: null, entries: [] },
    );
  }, [eventKey]);
  const onReady = useCallback(
    (ready: boolean) => {
      setState((old) => {
        const entries = old.eventKey === eventKey ? old.entries : [];
        return {
          eventKey,
          readyRevision: ready ? revision : null,
          entries:
            ready && text && !entries.some((entry) => entry.revision === revision)
              ? [...entries, { revision, speaker, text, ...(em ? { em } : {}), ...(emShake ? { emShake } : {}),
                ...(translationJa ? { translationJa } : {}) }].slice(-100)
              : entries,
        };
      });
    },
    [eventKey, revision, speaker, text, em, emShake, translationJa],
  );
  return {
    ready: state.eventKey === eventKey && state.readyRevision === revision,
    entries: state.eventKey === eventKey ? state.entries : [],
    onReady,
  };
}

/** A logged line: its emphasised and trembling words in bold (no motion in the log). */
function LoggedText({ entry }: { entry: DialogueLogEntry }) {
  if (!entry.em && !entry.emShake) return <>{entry.text}</>;
  return <>{emphasisSpans(entry.text, entry.em, entry.emShake).map((span) => span.kind === "plain"
    ? <Fragment key={span.start}>{span.text}</Fragment>
    : <strong key={span.start} className="vn-log-em">{span.text}</strong>)}</>;
}

export function DialogueLog({
  entries,
  label = t("会話ログ"),
}: {
  entries: readonly DialogueLogEntry[];
  label?: string;
}) {
  const [open, setOpen] = useState(false);
  const titleId = useId();
  const list = useRef<HTMLOListElement>(null);
  // Opened, the log shows its newest line at the bottom; older lines are above it (user decision 2026-11-14). After
  // Modal's own effect (a child's runs first) has shown the dialog, so the list has its height.
  useEffect(() => {
    if (open && list.current) list.current.scrollTop = list.current.scrollHeight;
  }, [open]);
  return (
    <>
      <button className="text-button" aria-label={t("会話ログ")} onClick={() => setOpen(true)}>
        <Icon name="log" /><span className="dialogue-tool-word sr-only">{label}</span>
      </button>
      {/* A dialog for viewing (2026-11-14): 「× 閉じる」 in its title bar, a tap on the dimmed page around it, or Esc. */}
      {open && (
        <Modal labelledBy={titleId} onClose={() => setOpen(false)} closeOnBackdrop>
          <ModalTitle id={titleId} onClose={() => setOpen(false)}>{t("会話ログ")}</ModalTitle>
          {entries.length ? (
            <ol className="vn-log" ref={list}>
              {entries.map((entry) => (
                <li key={entry.revision}>
                  <strong>{entry.speaker}</strong>
                  <p lang={entry.translationJa ? "en" : undefined}><LoggedText entry={entry} /></p>
                  {entry.translationJa && <p className="vn-log-translation">{entry.translationJa}</p>}
                </li>
              ))}
            </ol>
          ) : (
            <p>{t("まだ読み終えた台詞はありません。")}</p>
          )}
        </Modal>
      )}
    </>
  );
}
