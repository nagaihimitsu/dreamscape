import { DEBUG_MODE_KEY } from "../app/debug-mode-key";
import type { English } from "./index";
import { readLanguage, type Language } from "./language";

/**
 * The page's language, read as the page opens (the English version, 2026-11-29 user decision; docs/02 「英語版」): this
 * device's choice and, in English, the English (the table content:build writes and the screens' words), loaded here
 * before any module that shows a text runs. The build joins this module to src/i18n/index.ts
 * (scripts/localized-content-plugin.ts): every module that imports index.ts waits for it, and index.ts starts the
 * language with it. Debug mode (or the development server) lets the English still preparing be played
 * (src/content/journeys.ts). Without a browser (the unit tests): Japanese.
 */
async function readPageLanguage(): Promise<{ language: Language; english: English | null; preview: boolean }> {
  let storage: Storage | undefined;
  try {
    storage = typeof window === "undefined" ? undefined : window.localStorage;
  } catch {
    storage = undefined;
  }
  const language = readLanguage(storage);
  let preview = !!import.meta.env.DEV;
  try {
    preview ||= storage?.getItem(DEBUG_MODE_KEY) === "on";
  } catch {
    // A storage that cannot be read: Debug mode reads as off.
  }
  if (language !== "en") return { language, english: null, preview };
  try {
    return { language, english: await loadEnglish(), preview };
  } catch {
    // The English cannot be loaded (offline before it was kept): the game opens in Japanese rather than not at all.
    return { language: "ja", english: null, preview };
  }
}

async function loadEnglish(): Promise<English> {
  // No type argument on import.meta.glob (src/content/city-registry.test.ts: Vitest's module cache).
  const uiFiles: Record<string, () => Promise<unknown>> = import.meta.glob("./en/*.json", { import: "default" });
  const [text, ...ui] = await Promise.all([
    import("../content/generated/english-text.json").then((module) => (module.default as { text: Record<string, string> }).text),
    ...Object.values(uiFiles).map((load) => load() as Promise<Record<string, string>>),
  ]);
  return { text, ui: new Map(ui.flatMap((file) => Object.entries(file).filter(([, en]) => en.trim()))) };
}

export const pageLanguage = await readPageLanguage();
