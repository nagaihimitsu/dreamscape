import { fnvHash } from "../content/fingerprint";
import type { Language } from "./language";

/**
 * The texts of the language the game is played in (the English version, 2026-11-29 user decision; docs/02 「英語版」).
 * src/i18n/page-language.ts reads the language and, in English, the English as the page opens; the build joins it to
 * this module (scripts/localized-content-plugin.ts calls startLanguage with it), so every module that imports this one
 * waits for it and reads its texts in that language from the start:
 * - the screens' own words go through t(ja): the English of src/i18n/en/*.json, by the Japanese as written in the code;
 * - the content's texts are put in English as the game reads its generated files (localizeContent, which every
 *   src/content/generated JSON module calls: scripts/localized-content-plugin.ts), from the table content:build writes
 *   (src/content/generated/english-text.json, by the Japanese text's hash; scripts/english.ts). The stories come in
 *   English with their journey's content (src/content/index.ts).
 * A text without English stays Japanese. Nothing started (the unit tests, the build's tools): Japanese, and both return
 * their text as it is. This module reads nothing itself (Ink's validation cache requires it of the modules it uses).
 */
export type { Language } from "./language";
/** The language played (live: set once by startLanguage before the game's modules run). */
export let language: Language = "ja";
export let inEnglish = false;
/** Whether the English still preparing may be played (the development server, or Debug mode on): src/content/journeys.ts. */
export let englishPreview = false;

export type English = { ui: ReadonlyMap<string, string>; text: Readonly<Record<string, string>> };
let english: English | null = null;

/** Set the language played, its English and whether the English still preparing may be played (src/i18n/page-language.ts). */
export function startLanguage(options: { language: Language; english: English | null; preview: boolean }): void {
  language = options.language;
  inEnglish = options.language === "en";
  english = inEnglish ? options.english : null;
  englishPreview = options.preview;
}

/** Put `{name}` in `text` in place of each `values` key (a key without a value stays as written). */
export function fillValues(text: string, values?: Readonly<Record<string, string | number>>): string {
  return values ? text.replace(/\{([A-Za-z][A-Za-z0-9]*)\}/gu, (whole, key: string) => (key in values ? String(values[key]) : whole)) : text;
}

/**
 * A screen's words in the language played: `ja` is the Japanese as the code writes it (also the key of its English in
 * src/i18n/en/*.json), with `{name}` for each value. Without English, the Japanese.
 */
export function t(ja: string, values?: Readonly<Record<string, string | number>>): string {
  return fillValues(english?.ui.get(ja) ?? ja, values);
}

const japanese = /[\p{Script=Hiragana}\p{Script=Katakana}\p{Script=Han}]/u;
/** `data` with each of its texts that has English in `table` (by the text's hash) in English; changed in place. */
export function localizeWith<T>(table: Readonly<Record<string, string>>, data: T): T {
  const walk = (node: unknown): unknown => {
    if (typeof node === "string") return japanese.test(node) ? table[fnvHash(node)] ?? node : node;
    if (Array.isArray(node)) {
      for (let index = 0; index < node.length; index++) node[index] = walk(node[index]);
    } else if (node && typeof node === "object") {
      const record = node as Record<string, unknown>;
      for (const key of Object.keys(record)) record[key] = walk(record[key]);
    }
    return node;
  };
  return walk(data) as T;
}

/** A generated content file as the game reads it: in English play, with its texts in English (scripts/localized-content-plugin.ts). */
export function localizeContent<T>(data: T): T {
  return english ? localizeWith(english.text, data) : data;
}
