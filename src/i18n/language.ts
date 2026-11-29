/**
 * The language the game is played in (the English version, 2026-11-29 user decision; docs/02 「英語版」): this device's
 * preference, like Debug mode and the display settings, never part of a save. Changing it reloads the page, which then
 * reads its texts in the new language (src/i18n/index.ts). A save remembers the language it was made in and opens only
 * in that language (src/persistence/index.ts). Light module: the title and index.html's page script read it.
 */
export type Language = "ja" | "en";
export const LANGUAGES: readonly Language[] = ["ja", "en"];
export const LANGUAGE_KEY = "dreamscape.language.v1";

/** The stored language: "en" only when stored so; nothing stored, another value or a storage that cannot be read is Japanese. */
export function readLanguage(storage: { getItem(key: string): string | null } | undefined): Language {
  try {
    return storage?.getItem(LANGUAGE_KEY) === "en" ? "en" : "ja";
  } catch {
    return "ja";
  }
}

/** Store the language (Japanese removes the key); false when the storage refuses, leaving it as it was. */
export function writeLanguage(storage: { setItem(key: string, value: string): void; removeItem(key: string): void }, language: Language): boolean {
  try {
    if (language === "en") storage.setItem(LANGUAGE_KEY, "en");
    else storage.removeItem(LANGUAGE_KEY);
    return true;
  } catch {
    return false;
  }
}

/** The browser's storage, or undefined where there is none (the unit tests, a storage that cannot be opened). */
export function browserLanguageStorage(): Storage | undefined {
  try {
    return typeof window === "undefined" ? undefined : window.localStorage;
  } catch {
    return undefined;
  }
}
