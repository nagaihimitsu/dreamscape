/**
 * english-text.ts on the development server and in the unit tests (vite.config.ts resolves it to this file there): the
 * whole table of English, as every journey's part comes with the game there. A production build never uses this file.
 */
export async function loadEnglishText(): Promise<Record<string, string>> {
  const module = await import("./generated/english-text.json");
  return (module.default as { text: Record<string, string> }).text;
}
