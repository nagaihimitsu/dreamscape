/**
 * The one 「訳を見る」／「訳を閉じる」 of an English text (a quiz's question and options, an encounter's replies, a scene's
 * choices, 英語ノート): a text button that says what it does next, its state in aria-expanded, and, given `label`
 * (「問題文」「選択肢A」…), a name that says which translation it opens or closes.
 */
export function TranslationToggle({ open, onToggle, label, className = "" }: {
  open: boolean;
  onToggle: () => void;
  label?: string;
  className?: string;
}) {
  return (
    <button type="button" className={`text-button ${className}`.trim()} aria-expanded={open}
      aria-label={label ? `${label}の訳を${open ? "閉じる" : "見る"}` : undefined} onClick={onToggle}>
      {open ? "訳を閉じる" : "訳を見る"}
    </button>
  );
}
