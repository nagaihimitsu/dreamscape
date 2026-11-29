import { t } from "../i18n";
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
      aria-label={label ? (open ? t("{label}の訳を閉じる", { label }) : t("{label}の訳を見る", { label })) : undefined} onClick={onToggle}>
      {open ? t("訳を閉じる") : t("訳を見る")}
    </button>
  );
}
