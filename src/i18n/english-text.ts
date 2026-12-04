import { fnvHash } from "../content/fingerprint.ts";

// The table of English for the content's texts (the English version, docs/02 「英語版」): the English of a text is found
// by the hash of its Japanese. Shared by the game (src/i18n/index.ts localizeWith) and the production build, which gives
// each journey's served files the English of their own texts (scripts/journey-parts-build.ts). With its extension:
// vite.config.ts imports the build's module, and Vite's native config loader asks for it.

const japanese = /[\p{Script=Hiragana}\p{Script=Katakana}\p{Script=Han}]/u;

/** The key of a text's English in the table, or undefined for a text without Japanese (it is never put in English). */
export function englishTextKey(text: string): string | undefined {
  return japanese.test(text) ? fnvHash(text) : undefined;
}

/** Every text of `data` (its strings at any depth, not its keys), in order. */
function eachText(data: unknown, visit: (text: string) => void): void {
  if (typeof data === "string") visit(data);
  else if (Array.isArray(data)) for (const item of data) eachText(item, visit);
  else if (data && typeof data === "object") for (const value of Object.values(data)) eachText(value, visit);
}

/** The entries of `table` that `data`'s texts use: what putting `data` in English (localizeWith) reads of it. */
export function englishTextOf(data: unknown, table: Readonly<Record<string, string>>): Record<string, string> {
  const used: Record<string, string> = {};
  eachText(data, (text) => {
    const key = englishTextKey(text);
    if (key !== undefined && Object.hasOwn(table, key)) used[key] = table[key];
  });
  return used;
}
