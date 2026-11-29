import { englishOffered } from "../content/journeys";
import { inEnglish, language } from "../i18n";
import { LANGUAGES, writeLanguage, type Language } from "../i18n/language";
import { browserStorage } from "./app-storage";

/** Each language in its own words, so a player who reads only one finds it. */
const NAMES: Record<Language, string> = { ja: "日本語", en: "English" };

/**
 * The title's choice of the language (the English version, 2026-11-29 user decision; docs/02 「英語版」): shown while a
 * journey can be played in English (or the game is in English). Choosing the other one stores it on this device and
 * opens the page again in it (the texts are read as the page opens). Each save opens in the language it was made in.
 */
export function LanguageChoice() {
  if (!englishOffered && !inEnglish) return null;
  const choose = (next: Language) => {
    if (next === language || !writeLanguage(browserStorage, next)) return;
    window.location.reload();
  };
  return <div className="language-choice" role="group" aria-label="Language / 言語">
    {LANGUAGES.map((item) => <button key={item} type="button" className="text-button" lang={item} aria-pressed={item === language}
      onClick={() => choose(item)}>{NAMES[item]}</button>)}
  </div>;
}
