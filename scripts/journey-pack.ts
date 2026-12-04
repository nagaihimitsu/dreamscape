// npm run journey:pack -- <journeyId> (scripts/journey-pack-cli.ts; 編パック計画の段階2e, docs/15_JOURNEY_PACKS.md) makes
// one journey's pack in a production build: the content checks and the build, then that journey's budget test and
// exploration walk (AGENTS.md: the cheapest way plays the main story to the end; the journey never gets stuck). This
// module holds its rules, without the build: what stops a pack, and which journeys those tests take.

/** Limits the budget test and the exploration walk to the journeys it names (IDs, comma-separated). */
export const JOURNEYS_ENV = "DREAMSCAPE_JOURNEYS";

/** `journeys` limited to those DREAMSCAPE_JOURNEYS names (`value`), in their order; all of them without it. */
export function onlyJourneys<T extends { id: string }>(journeys: readonly T[], value = process.env[JOURNEYS_ENV]): T[] {
  const names = value?.split(",").map((name) => name.trim()).filter(Boolean);
  return names?.length ? journeys.filter((journey) => names.includes(journey.id)) : [...journeys];
}

/**
 * The journeys whose IDs came before the ID prefix (`authoring.eventPrefix`) and have none: their IDs stay, because
 * saves and other data use them (docs/02「ストーリーIDとIDの名前空間」). Every other journey that goes up as a pack
 * declares its prefix, so that packs made apart never give the same ID (編パック計画の段階2e).
 */
export const JOURNEYS_WITHOUT_PREFIX: readonly string[] = ["milano"];

/** What a pack is checked by before the build: the journey's manifest (none: no such journey) and its IDs without its prefix (content-report.ts unprefixedIds). */
export type PackSubject = {
  journeyId: string;
  manifest?: { nameJa?: unknown; status?: unknown; authoring?: unknown };
  unprefixed: readonly string[];
};

/**
 * Why the journey cannot become a pack, for the person (none: it can): it does not exist, players cannot open it yet
 * (2026-11-16: a journey in preparation is not published), it declares no ID prefix, or IDs of it lack the prefix.
 * content:build only warns of an ID without the prefix (nothing breaks while every journey is built together); a pack
 * that goes up alone must not (docs/15).
 */
export function packProblems({ journeyId, manifest, unprefixed }: PackSubject): string[] {
  if (!manifest) return [`旅行編「${journeyId}」がありません（journeys/${journeyId}/content/manifest.json）。`];
  const name = typeof manifest.nameJa === "string" ? `「${manifest.nameJa}」` : `「${journeyId}」`;
  const problems: string[] = [];
  if (manifest.status !== "available")
    problems.push(`${name}は準備中です（manifest.json の status が "available" ではありません）。準備中の旅行編はパックにしません。`);
  const authoring = manifest.authoring as { eventPrefix?: unknown } | undefined;
  if (typeof authoring?.eventPrefix !== "string" && !JOURNEYS_WITHOUT_PREFIX.includes(journeyId))
    problems.push(`${name}の manifest.json に、IDの頭の印（authoring.eventPrefix）がありません。ほかの旅行編と重ならない印を書き、IDの頭に「印_」を付けてください（npm run journey:new が作る旅行編は持っています）。`);
  if (unprefixed.length)
    problems.push(`${name}に、IDの頭の印のないIDが ${unprefixed.length} 件あります（npm run content:build -- --verbose の「ID without the journey prefix」）:\n` +
      unprefixed.slice(0, 10).map((line) => `    ${line}`).join("\n") + (unprefixed.length > 10 ? `\n    ほか ${unprefixed.length - 10} 件` : ""));
  return problems;
}
