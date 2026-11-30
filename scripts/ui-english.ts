import { readdirSync, readFileSync } from "node:fs";
import path from "node:path";

// The screens' own words in English (the English version, 2026-11-29 user decision; docs/02 「英語版」): the code writes
// each as t("<Japanese>") (src/i18n/index.ts), and src/i18n/en/*.json gives its English by the Japanese. content:build
// counts the words without English and the English no code asks for (it stops for neither: a word without English is
// shown in Japanese). Read statically from src/ (only a plain string as t's first argument is a word it can see; Debug's
// own screens in src/dev stay Japanese). Light module.

const CALL = /\bt\(\s*"((?:[^"\\]|\\.)*)"/gu;
const SKIPPED = /(?:\.test\.tsx?|\.d\.ts)$/u;

/** The words the code asks for: the Japanese of every t("…") in src/ outside tests and src/dev. */
export function uiWords(root: string): Set<string> {
  const words = new Set<string>();
  const walk = (directory: string) => {
    for (const entry of readdirSync(directory, { withFileTypes: true })) {
      const file = path.join(directory, entry.name);
      if (entry.isDirectory()) {
        if (entry.name !== "generated" && entry.name !== "dev") walk(file);
      } else if (/\.tsx?$/u.test(entry.name) && !SKIPPED.test(entry.name)) {
        for (const match of readFileSync(file, "utf8").matchAll(CALL)) words.add(JSON.parse(`"${match[1]}"`) as string);
      }
    }
  };
  walk(path.join(root, "src"));
  return words;
}

/** The English of src/i18n/en/*.json: the Japanese → its English (an empty English counts as none). */
export function uiEnglish(root: string, conflicts: string[] = []): Map<string, string> {
  const directory = path.join(root, "src/i18n/en");
  const english = new Map<string, string>();
  for (const name of readdirSync(directory).filter((item) => item.endsWith(".json")).sort()) {
    const file = JSON.parse(readFileSync(path.join(directory, name), "utf8")) as Record<string, unknown>;
    for (const [ja, en] of Object.entries(file)) {
      if (typeof en !== "string" || !en.trim()) continue;
      // One table for every screen: the same Japanese has one English (the game would use the last file's).
      if (english.has(ja) && english.get(ja) !== en) conflicts.push(`${ja}（${name}）`);
      english.set(ja, en);
    }
  }
  return english;
}

/** How many words have English, which have none, and the English no code asks for. */
export function uiEnglishReport(root: string): { total: number; missing: string[]; unused: string[]; conflicts: string[] } {
  const words = uiWords(root);
  const conflicts: string[] = [];
  const english = uiEnglish(root, conflicts);
  return { total: words.size, missing: [...words].filter((word) => !english.has(word)),
    unused: [...english.keys()].filter((word) => !words.has(word)), conflicts };
}
