/**
 * The English of the content's texts the page reads as it opens in English play (src/i18n/page-language.ts): in a
 * production build the core layer's alone (content:build's english-core-text.json, scripts/english-build.ts), as the
 * game's own files hold only the core layer's content; each journey's files bring the English of their own texts
 * (src/i18n addEnglishText). The development server and the unit tests use english-text.all.ts instead (vite.config.ts),
 * which reads the whole table, as every journey's part comes with the game there. Imports nothing that reads src/i18n:
 * the page's language waits for it.
 */
export async function loadEnglishText(): Promise<Record<string, string>> {
  const module = await import("./generated/english-core-text.json");
  return (module.default as { text: Record<string, string> }).text;
}
