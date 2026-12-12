/**
 * journey-part-files.ts on the development server and in the unit tests (vite.config.ts resolves it to this file
 * there): every journey's part comes with the game, so Debug's scenes and the tests' states of any journey read their
 * content at once, as before the parts were split. A production build never uses this file.
 */
const journeyOf = (file: string) => file.slice(file.lastIndexOf("/") + 1, -".json".length);
const byJourney = <T>(files: Record<string, T>): Record<string, T> =>
  Object.fromEntries(Object.entries(files).map(([file, value]) => [journeyOf(file), value]));
export const partLoaders: Record<string, () => Promise<unknown>> = byJourney(import.meta.glob("./generated/journey-parts/*.json", { import: "default" }));
export const bundledParts: Record<string, unknown> = byJourney(import.meta.glob("./generated/journey-parts/*.json", { eager: true, import: "default" }));
/** Each journey's English: the whole table of English comes with the game here (english-text.all.ts), so none brings its texts'. */
export const englishLoaders: Record<string, () => Promise<unknown>> = byJourney(import.meta.glob("./generated/english/*.json", { import: "default" }));
