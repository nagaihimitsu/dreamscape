import { z } from "zod";
import { contentId as id } from "./content-id";
import { transportModeSchema } from "./transport-schemas";
import { PACK_FORMAT } from "./pack-paths";

const text = z.string().trim().min(1);
const plannedCount = z.number().int().nonnegative();
/**
 * Kept as written, not trimmed: a symbol of letters ends with the one space that keeps
 * its number apart (「soʻm 」 → 「soʻm 4,000,000」, formatMoney); a sign has none (「₹」).
 */
const currencySymbol = z.string().regex(/^\S+ ?$/u);

/** What a confession needs to be accepted (romance/progression.json `confession`, or a journey's at a level: `economyLevels`). */
export const confessionThresholdsSchema = z.object({
  minAffection: z.number().int().nonnegative(),
  minTrust: z.number().int(),
  minSpark: z.number().int(),
  minCompletedDates: z.number().int().nonnegative(),
}).strict();
export type ConfessionThresholds = z.infer<typeof confessionThresholdsSchema>;
/**
 * A journey's own setting at one level of money (2026-11-19 user decision): the confession's thresholds there
 * (none: romance/progression.json's) and the level's words at its title (none: romance/balance.json's).
 */
const economyLevelSetting = z.object({ descriptionJa: text.optional(), confession: confessionThresholdsSchema.optional() }).strict();

/** A journey is a separate game; cities are ordered but may still be unbuilt. */
export const journeyCatalogSchema = z.object({
  schemaVersion: z.literal(1),
  journeys: z.array(z.object({
    id,
    nameJa: text,
    status: z.enum(["available", "preparing"]),
    // The English version (2026-11-29 user decision; scripts/english.ts): "available" lists the journey in English for
    // every player, "preparing" only while Debug mode is on. Absent: the journey is played in Japanese only.
    english: z.enum(["available", "preparing"]).optional(),
    // A city may set its own planned counts (2026-11-29 user decision): they replace cityPlan's for that city.
    cities: z.array(z.object({ id, nameJa: text, mainTourismCount: plannedCount.optional(),
      dateCount: plannedCount.optional() }).strict()).min(1),
    currency: z.object({ code: z.string().regex(/^[A-Z]{3}$/), symbol: currencySymbol,
      unitJa: text, unit: z.literal("whole") }).strict(),
    // An omitted value uses the starting city's existing setting. Null means
    // not yet determined and must never silently become real-world pricing.
    initialBudget: z.number().int().nonnegative().nullable().optional(),
    /** Fictional game-calendar weekday on day one; Monday is 0. */
    startWeekday: z.number().int().min(0).max(6).optional(),
    // Optional for existing journeys that already have an initial state.
    initialState: z.object({
      affection: z.number().int(), trust: z.number().int(), spark: z.number().int(),
      romanceStage: z.union([z.literal(1), z.literal(2), z.literal(3), z.literal(4)]),
      // A new journey starts with empty date/ending history. Other statuses
      // require corresponding confession records in a valid GameState.
      confessionStatus: z.literal("none"),
    }).strict().optional(),
    // Editorial game targets, not completed events or real-world prices.
    cityPlan: z.object({
      lodgingCost: z.number().int().nonnegative(),
      mainTourismCount: plannedCount,
      dateCount: plannedCount,
    }).strict().optional(),
    // The levels of money as this journey sets them (the level names are ECONOMY_LEVELS in schemas.ts).
    economyLevels: z.object({ relaxed: economyLevelSetting.optional(), standard: economyLevelSetting.optional(),
      tight: economyLevelSetting.optional() }).strict().optional(),
    /** Whether completing the epilogue advances to the next released city. */
    cityTransition: z.enum(["manual", "after_epilogue"]).optional(),
    /** Number of travellers included in the authored transport fares. */
    farePartySize: z.number().int().positive().optional(),
    // The key order is the manifests' order (scripts/json-schemas.ts MANIFEST_KEY_ORDER).
    intercityModes: z.array(z.enum(["train", "car"])),
    // In-city transport besides walking (built in): see transport-schemas.ts.
    // content:build allows at most two (a journey still waiting for its
    // switch to this system keeps its old modes, see journey-authoring.ts).
    transportModes: z.array(transportModeSchema),
    // The title screen's art for this journey: an image served from the
    // journey's own public/ folder (or the root public/) with its caption.
    // Without it the title shows the shared default background.
    titleArt: z.object({
      imagePath: z.string().regex(/^assets\/(?!.*\.\.)[a-zA-Z0-9_./-]+\.(?:webp|png|jpe?g)$/),
      captionJa: text,
      // Focal point kept in view when the art is cropped (percent; default centre).
      imagePosition: z.object({ x: z.number().min(0).max(100), y: z.number().min(0).max(100) }).strict().optional(),
    }).strict().optional(),
    // The opening movie played once when a new journey starts (2026-11-13; src/features/journey/OpeningMovie.tsx): an
    // MP4 (H.264 and AAC) served from the journey's own public/ folder. Without it the journey starts at once.
    openingMovie: z.object({
      videoPath: z.string().regex(/^assets\/(?!.*\.\.)[a-zA-Z0-9_./-]+\.mp4$/),
      // The works inside the movie (photos, music; 2026-11-17), for 「出典・権利の一覧」's オープニングムービー
      // (src/content/credits.ts movieCredits). content:build notes a licence that is not CC BY, CC0 or public domain and
      // a movie without credits (scripts/opening-movie.ts; notes only, the build goes on).
      credits: z.array(z.object({
        /** What it is in the movie, as the list names it (「写真：インド門」, 「音楽」). */
        useJa: text,
        /** The work as its page names it (a Commons file name, a track's title). */
        titleJa: text,
        author: text,
        /** The licence as its page names it (「CC BY 4.0」). */
        license: text,
        /** The licence's page (CC BY asks for a link to it). */
        licenseUrl: z.url({ protocol: /^https$/ }),
        checkedAt: z.iso.date(),
        /** The work's page. */
        url: z.url({ protocol: /^https$/ }),
        /** The credit its author asks for, shown as written. */
        creditJa: text.optional(),
        /** What was changed for the movie (cropped, scaled, colour converted…; CC BY asks that changes be indicated). */
        changesJa: text.optional(),
      }).strict()).min(1).optional(),
    }).strict().optional(),
    // Where the journey's line voices (`# voice:`, its public/assets/voice/) come from (2026-11-13), for 「出典・権利の
    // 一覧」 (src/content/credits.ts voiceCredits): only on a journey with voice files (content:build checks it).
    voiceCredits: z.array(z.object({
      /** Whose voices, as the list names them (「ヒロインの声」). */
      useJa: text,
      /** The work that made them, as the list names it (「音声合成 Irodori-TTS v4.1-Small」). */
      titleJa: text,
      author: text,
      /** The licence as its page names it (「MIT License」). */
      license: text,
      checkedAt: z.iso.date(),
      /** The work's page. */
      url: z.url({ protocol: /^https$/ }),
      /** The credit or citation its author asks for, shown as written. */
      creditJa: text.optional(),
    }).strict()).min(1).optional(),
  }).strict()).min(1),
}).strict().superRefine((catalog, context) => {
  const journeyIds = new Set<string>();
  const cityIds = new Set<string>();
  for (const [index, journey] of catalog.journeys.entries()) {
    if (journeyIds.has(journey.id)) context.addIssue({ code: "custom", message: "Duplicate journey ID", path: ["journeys", index, "id"] });
    journeyIds.add(journey.id);
    if (new Set(journey.intercityModes).size !== journey.intercityModes.length)
      context.addIssue({ code: "custom", message: "Duplicate intercity mode", path: ["journeys", index, "intercityModes"] });
    const modeIds = journey.transportModes.map((mode) => mode.id);
    modeIds.forEach((modeId, modeIndex) => {
      if (modeIds.indexOf(modeId) !== modeIndex)
        context.addIssue({ code: "custom", message: "Duplicate transport mode", path: ["journeys", index, "transportModes", modeIndex, "id"] });
    });
    for (const [cityIndex, city] of journey.cities.entries()) {
      if (cityIds.has(city.id)) context.addIssue({ code: "custom", message: "City belongs to multiple journeys", path: ["journeys", index, "cities", cityIndex, "id"] });
      cityIds.add(city.id);
    }
  }
});

export type JourneyCatalog = z.infer<typeof journeyCatalogSchema>;
/**
 * The list of the journeys a production page reads first (src/content/pack-paths.ts JOURNEY_INDEX_FILE): the catalog,
 * and the file of each journey's pack under its folder (none on the development server and in the unit tests, which
 * bring every journey's part with the game).
 */
export type JourneyIndex = JourneyCatalog & {
  packs: Record<string, string>;
  /** The form of each journey's pack (src/content/pack-paths.ts PACK_FORMAT). Absent where the parts come with the game. */
  formats?: Record<string, number>;
  /** The file of each journey's credits (src/content/journey-credits.ts), beside its pack. Absent where the parts come with the game. */
  credits?: Record<string, string>;
  /** The file of each journey's English (src/content/journey-part-files.ts englishLoaders), beside its pack: only a journey with English has one. */
  english?: Record<string, string>;
  /** The English of the list's own texts (src/i18n addEnglishText), for English play. */
  englishText?: Record<string, string>;
  /**
   * Each journey's title track (its music's `play.title`, else the shared one) and its volume, which the title plays
   * before the journey's part is in (src/audio/bgm.ts). Absent where the parts come with the game.
   */
  titleMusic?: Record<string, { id: string; volume: number }>;
};
/**
 * The list as this game reads it (編パック計画の段階2e): a journey whose pack is of another form than the game reads
 * (PACK_FORMAT; a list of another build, read while a publish is under way or by a page left open) counts as one players
 * cannot open yet, and its files are not named, so neither the title nor Debug reads them.
 */
export function readableJourneys(index: JourneyIndex): JourneyIndex {
  const other = new Set(Object.keys(index.packs).filter((journeyId) => index.formats?.[journeyId] !== PACK_FORMAT));
  if (other.size === 0) return index;
  const without = <T>(files: Record<string, T> | undefined) => files && Object.fromEntries(Object.entries(files).filter(([journeyId]) => !other.has(journeyId)));
  return {
    ...index,
    journeys: index.journeys.map((journey) => (other.has(journey.id) ? { ...journey, status: "preparing" as const } : journey)),
    packs: without(index.packs)!, english: without(index.english), credits: without(index.credits), titleMusic: without(index.titleMusic),
  };
}
export type Journey = JourneyCatalog["journeys"][number];
export type TitleArt = NonNullable<Journey["titleArt"]>;
export type OpeningMovie = NonNullable<Journey["openingMovie"]>;
/** One work inside a journey's opening movie, as its manifest credits it. */
export type OpeningMovieCredit = NonNullable<OpeningMovie["credits"]>[number];

/**
 * Whether a production build serves the journey's own files: its public/ folder and the reduced copies of its photos
 * (user decision 2026-11-16). Only a journey players can open; a preparing journey ships its name, cities and data
 * but none of its photos, pictures or sounds (scripts/withheld-files.ts). The development server serves every journey's.
 */
export function journeyFilesShip(journey: Pick<Journey, "status">): boolean {
  return journey.status === "available";
}

/**
 * A city's planned main tourism and normal dates: its own counts in the manifest's `cities`,
 * else the journey's cityPlan (null: the journey has no plan).
 */
export function plannedCityCounts(journey: Pick<Journey, "cityPlan" | "cities">, cityId: string): { mainTourismCount: number; dateCount: number } | null {
  if (!journey.cityPlan) return null;
  const city = journey.cities.find((entry) => entry.id === cityId);
  return { mainTourismCount: city?.mainTourismCount ?? journey.cityPlan.mainTourismCount,
    dateCount: city?.dateCount ?? journey.cityPlan.dateCount };
}
