import { z } from "zod";

/**
 * Text fields and the language they are meant to hold (decision 32 of the unified event design).
 * The schemas check only the form (a non-empty text without surrounding spaces) and mark the
 * field; content:build reads the marks (scripts/data-language.ts) and warns, without stopping,
 * when a Japanese field has no Japanese: the screens show the text as it is, so play and saves
 * never break. (The English fields went with the quizzes' English levels and the encounter options' English: docs/16
 * stages 4b-1 and 4b-3.) Light module (zod only).
 */
export type FieldLanguage = "ja" | "en";
const text = z.string().trim().min(1);
/** A field shown as Japanese text (the `…Ja` fields). */
export const japaneseText = text.meta({ language: "ja" satisfies FieldLanguage });

const japaneseScript = /[\p{Script=Hiragana}\p{Script=Katakana}\p{Script=Han}]/u;
/** Japanese: at least one hiragana, katakana or kanji. */
export const hasJapanese = (value: string) => japaneseScript.test(value);
/** English: some Latin letter and no hiragana, katakana or kanji. */
export const isEnglish = (value: string) => /[A-Za-z]/u.test(value) && !hasJapanese(value);
/** Whether a value is in the language a field is marked with. */
export const inLanguage = (value: string, language: FieldLanguage) => (language === "ja" ? hasJapanese(value) : isEnglish(value));
