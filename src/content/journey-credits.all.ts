/**
 * journey-credits.ts on the development server and in the unit tests (vite.config.ts resolves it to this file there):
 * every journey's credits come with the game. A production build never uses this file.
 */
const journeyOf = (file: string) => file.slice(file.lastIndexOf("/") + 1, -".json".length);
export const creditLoaders: Record<string, () => Promise<unknown>> = Object.fromEntries(
  Object.entries(import.meta.glob("./generated/journey-credits/*.json", { eager: true, import: "default" }))
    .map(([file, value]) => [journeyOf(file), () => Promise.resolve(value)]),
);
