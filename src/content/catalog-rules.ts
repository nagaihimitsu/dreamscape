// How the catalogs of the content layers come together (the core layer `content/` and each journey's
// `journeys/<journeyId>/content/`): content:build merges every layer's copy of a catalog key by key by these rules
// (scripts/catalog-merge.ts), and the game adds each journey's part of a catalog to the shared part by the same rules
// when the journey opens (addCatalogPart below; src/content/index.ts loadJourneyContent; docs/15_JOURNEY_PACKS.md stage 2a).

/**
 * How one key of a catalog file is merged across layers.
 * - same: every layer that sets it must use an identical value (schemaVersion).
 * - concat: arrays are concatenated, core first, then the journeys in order.
 * - record: objects are merged in layer order; a key may be defined once
 *   (equalDuplicates: a repeated key is accepted when its value is identical).
 * - core: only the core layer may set it.
 * - layers: every layer keeps its own value, by layer ID (`core` for the core
 *   layer's); a journey's value is read over the core's by the code that uses it.
 * - nested: an object whose own keys follow a nested table.
 */
export type FieldRule =
  | { readonly mode: "same" | "concat" | "core" | "layers" }
  | { readonly mode: "record"; readonly equalDuplicates?: boolean }
  | { readonly mode: "nested"; readonly fields: FieldTable };
/** Output key order is the table order (the key order of the current files). */
export type FieldTable = { readonly [key: string]: FieldRule };

/** A catalog is merged key by key (`fields`) or provided as a whole file by the core layer only (`file: "core"`). */
export type CatalogRule =
  /** `schemaVersion`: the version an absent or new empty catalog of the kind gets (default 1). */
  | { readonly kind: string; readonly fields: FieldTable; readonly schemaVersion?: number }
  | { readonly kind: string; readonly file: "core" };

const same = { mode: "same" } as const;
const concat = { mode: "concat" } as const;
const record = { mode: "record" } as const;
const core = { mode: "core" } as const;
const layers = { mode: "layers" } as const;
const entries = { schemaVersion: same, entries: concat };

export const CATALOG_RULES = [
  { kind: "battles/catalog.json", fields: { schemaVersion: same, battles: concat } },
  { kind: "encounters/catalog.json", fields: { schemaVersion: same, items: concat, encounters: concat } },
  { kind: "encounters/entry-rules.json", fields: entries, schemaVersion: 2 },
  // 旅の図鑑's terms (optional; src/content/glossary.ts).
  { kind: "glossary/terms.json", fields: { schemaVersion: same, terms: concat } },
  { kind: "learning/details.json", fields: { schemaVersion: same, questions: record } },
  // The words of the countries visited (optional; src/content/local-words.ts).
  { kind: "learning/local-words.json", fields: { schemaVersion: same, words: concat } },
  { kind: "learning/translations.json", fields: { schemaVersion: same, questions: record } },
  { kind: "learning/word-meanings.json", fields: { schemaVersion: same, words: { mode: "record", equalDuplicates: true } } },
  {
    kind: "presentation/characters.json",
    fields: {
      schemaVersion: same,
      battleCharacters: record,
      characters: concat,
      expressionIds: core,
      wardrobe: { mode: "nested", fields: { regions: core, countries: core, cities: record, scenes: record } },
    },
  },
  // The ambience (環境音) of each layer's public/assets/ambience/, where it comes from, and a journey's places' own tracks
  // (`play`, by layer; 2026-11-13; scripts/ambience-files.ts).
  { kind: "presentation/ambience.json", fields: { schemaVersion: same, sources: concat, tracks: concat, play: layers } },
  { kind: "presentation/dialogue-expressions.json", fields: entries },
  { kind: "presentation/dialogue-reactions.json", fields: entries },
  // The background music of each layer's public/assets/bgm/, where it comes from, and which track plays where (`play`:
  // the core layer's every usual track, a journey's its own over them; 2026-11-12; scripts/music-files.ts).
  { kind: "presentation/music.json", fields: { schemaVersion: same, sources: concat, tracks: concat, play: layers } },
  { kind: "presentation/own-artwork.json", fields: { schemaVersion: same, artworks: concat } },
  // The sound effects of each layer's public/assets/se/ and where they come from (2026-11-12; scripts/sound-files.ts).
  { kind: "presentation/sounds.json", fields: { schemaVersion: same, sources: concat, sounds: concat } },
  { kind: "progression/journey.json", fields: { schemaVersion: same, episodes: concat, storyBattles: concat } },
  // The story state an author declares (flags, people, named conditions; the unified event design, stage 3a).
  { kind: "progression/story.json", fields: { schemaVersion: same, flags: concat, people: concat, conditions: record, heroineSns: record } },
  { kind: "romance/balance.json", file: "core" },
  { kind: "romance/date_catalog.json", fields: { schemaVersion: same, dates: concat } },
  { kind: "romance/date_destinations.json", fields: { schemaVersion: same, destinations: concat } },
  { kind: "romance/effect_catalog.json", fields: { schemaVersion: same, effects: concat } },
  {
    kind: "romance/presentation.json",
    fields: { schemaVersion: same, ending: core, backgrounds: record, emotions: core, memories: record },
  },
  {
    kind: "romance/progression.json",
    fields: { schemaVersion: same, stages: core, confession: core, memoryCallbacks: concat, fallbackMemoryCallbackJa: core },
  },
  { kind: "romance/response_profiles.json", file: "core" },
  // The scene JSON: what a place file's tags cannot say, by scene ID (sources; stage 3a, 3.7).
  { kind: "scenes/catalog.json", fields: { schemaVersion: same, scenes: concat } },
  // Free time's shops and the heroine's outfits they sell (optional; 2026-11-20; src/content/shop.ts).
  { kind: "shop/catalog.json", fields: { schemaVersion: same, shops: concat, outfits: concat } },
  { kind: "tourism/catalog.json", fields: { schemaVersion: same, assets: concat, landmarks: concat, clues: concat } },
] as const satisfies readonly CatalogRule[];

/** A catalog merged from layer files. */
export type MergedKind = (typeof CATALOG_RULES)[number]["kind"];

const fieldTables = new Map<string, FieldTable>(CATALOG_RULES.flatMap((rule) => "fields" in rule ? [[rule.kind, rule.fields] as const] : []));

/** The key rules of a catalog merged key by key (undefined for one the core layer gives whole). */
export function catalogFields(kind: string): FieldTable | undefined {
  return fieldTables.get(kind);
}

/**
 * How the files content:build makes from the catalogs and the stories (src/content/generated/<name>) come together, for
 * the ones the game reads through the parts (scripts/content-outputs.ts PART_FILES): each journey gives its own items
 * and keys, as in a catalog (the scenes of its stories, its terms, its tours, …).
 */
export const GENERATED_FILE_RULES = {
  "scenes.json": { mode: "nested", fields: { scenes: concat } },
  // The texts of the scenes' cond("…"): each story's, and the condition of each text (two journeys may write the same text).
  "scene-conditions.json": { mode: "nested", fields: { conditions: { mode: "record", equalDuplicates: true }, stories: record } },
  "glossary.json": concat,
  "tours.json": concat,
  "minigame-art.json": concat,
  "minigame-uses.json": concat,
  "scene-audio.json": { mode: "nested", fields: { schemaVersion: same, stories: record } },
  "image-journeys.json": { mode: "nested", fields: { schemaVersion: same, journeys: record } },
  "sound-volumes.json": record,
  // The music: every layer's sources and tracks, the shared play (`root`) and each journey's merged play.
  "music.json": { mode: "nested", fields: { schemaVersion: same, sources: concat, tracks: concat, root: core, journeys: record } },
  // The ambience: every layer's sources and tracks, and each journey's places' own tracks.
  "ambience.json": { mode: "nested", fields: { schemaVersion: same, sources: concat, tracks: concat, journeys: record } },
  // Which layer gives each sound, track, ambience track and voice (Debug's 音と演出の見本): one entry per layer.
  "audio-layers.json": { mode: "nested", fields: { schemaVersion: same, layers: concat } },
} as const satisfies Readonly<Record<string, FieldRule>>;

/** The rule a value of the parts comes together by: a catalog's (by its kind) or a generated file's (by its name). */
export function partRule(name: string): FieldRule | undefined {
  const fields = fieldTables.get(name);
  return fields ? { mode: "nested", fields } : (GENERATED_FILE_RULES as Readonly<Record<string, FieldRule>>)[name];
}

/**
 * Add `part` (a journey's part of a value: what content:build gave that journey, scripts/catalog-split.ts) to `target`
 * (the value as the game holds it: the shared part's, with the parts of the journeys opened before) in place, by `rule`:
 * a concatenated array gets the part's items at its end, a record (or a value kept by layer) the part's keys, a nested
 * object each of its keys by its own rule. A single value (same, core) is the shared part's: a journey's part has none.
 * Nothing is replaced, so what reads the value keeps reading the same arrays and objects.
 */
export function addCatalogPart(target: unknown, part: unknown, rule: FieldRule): void {
  if (rule.mode === "concat") {
    if (!Array.isArray(target) || !Array.isArray(part)) throw new Error("A journey's part of a list is not a list");
    for (const item of part) target.push(item);
  } else if (rule.mode === "record" || rule.mode === "layers") {
    if (!isRecord(target) || !isRecord(part)) throw new Error("A journey's part of a record is not a record");
    Object.assign(target, part);
  } else if (rule.mode === "nested") {
    if (!isRecord(target) || !isRecord(part)) throw new Error("A journey's part of an object is not an object");
    for (const [key, value] of Object.entries(part)) {
      const field = rule.fields[key];
      if (!field) throw new Error(`Unknown key in a journey's part: ${key}`);
      if (field.mode === "same" || field.mode === "core") continue;
      if (!Object.hasOwn(target, key)) target[key] = field.mode === "concat" ? [] : {};
      addCatalogPart(target[key], value, field);
    }
  }
}

const isRecord = (value: unknown): value is Record<string, unknown> => typeof value === "object" && value !== null && !Array.isArray(value);
