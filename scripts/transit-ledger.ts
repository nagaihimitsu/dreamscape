import { z } from "zod";
import { contentId as id } from "../src/content/content-id";
import { tourismSourceSchema } from "../src/content/tourism-schemas";
import { isTourOnlyPlace, type TravelCatalog, type TravelRoute } from "../src/content/travel-schemas";
import { WALK_MODE_ID } from "../src/content/transport-schemas";
import { japaneseText as japanese } from "../src/content/text-language";
import { SAMPLE_SOURCE_URL } from "./sample-journey";
import { schemaIssueLines } from "./content-validation-utils";

type TourismSource = z.infer<typeof tourismSourceSchema>;

// The per-city transit ledger (the `transit` section of the city's data file `cities/<cityId>/<cityId>.data.json`), next to the
// city's routes in its journey folder: for every ordered pair of places and
// every transport mode the journey declares (walking is the routes' own game
// model and is not a ledger subject), one decision with its status, the date
// it was checked, a Japanese reason and its sources. A route of a declared
// mode exists exactly when its decision is `available`. content:build checks
// the ledger against the routes (transport-validation.ts); `inconclusive`
// builds but is not ready for release (journey:transit).

/**
 * available: a route of this mode exists. not_suitable: the service exists
 * there but the game does not use it (e.g. walking is short). not_applicable:
 * the service does not run there. inconclusive: researched, not determined
 * (never evidence that there is no service; the route is simply not offered).
 */
export const transitStatuses = ["available", "not_suitable", "not_applicable", "inconclusive"] as const;
export type TransitStatus = typeof transitStatuses[number];
const decisionFields = {
  fromPlaceId: id, toPlaceId: id, mode: id,
  status: z.enum(transitStatuses),
  checkedAt: z.iso.date(),
  reasonJa: japanese,
};
const decisionSchema = z.object({ ...decisionFields, sourceRefs: z.array(id).min(1) }).strict();
export const transitLedgerSchema = z.object({
  schemaVersion: z.literal(2), cityId: id,
  sourceRefs: z.record(id, tourismSourceSchema), decisions: z.array(decisionSchema),
}).strict();
export type TransitLedger = z.infer<typeof transitLedgerSchema>;

/**
 * A documented fact: a `documented_fact` source, or in the sample journey its
 * fictional stand-in (sources at SAMPLE_SOURCE_URL, which content:build
 * refuses in every other available journey, so they never reach a release).
 */
export function isFactSource(source: Pick<TourismSource, "claimType" | "url">): boolean {
  return source.claimType === "documented_fact" || source.url === SAMPLE_SOURCE_URL;
}

export type TransitCounts = Record<string, Record<TransitStatus, number>>;
export type CityTransitReview = {
  cityId: string;
  /** Ordered pairs of different places. */
  directions: number;
  decisions: number;
  /** Decisions per declared mode and status. */
  counts: TransitCounts;
  /** No decision is `inconclusive`. */
  ready: boolean;
  /**
   * Directions ("from → to") without a walking route. content:build warns about
   * them (a review rule: a ledger reason that weighs a vehicle against walking
   * needs that walk); that every place stays reachable is checked elsewhere
   * (travel-validation.ts, `Missing usable directed route`).
   */
  missingWalks: string[];
  /**
   * The directions of missingWalks that look like a gap (content:build warns about these): no route of
   * any mode goes that way, or only the way back has a walk. A far pair that a vehicle serves both ways
   * and nobody walks is left out (e.g. Delhi's Red Fort → Qutb Minar, by auto rickshaw only).
   */
  walkGaps: string[];
};

const pairKey = (from: string, to: string, mode: string) => `${from} → ${to}（${mode}）`;

/**
 * Check a city's ledger against its routes and the journey's declared modes
 * (non-walk IDs): one decision per ordered pair and mode, `available` exactly
 * where a route of that mode exists, resolvable sources, and a documented
 * fact (isFactSource) behind every decision that is not `available` (what the
 * fact shows: the service does not reach the place, the service exists there,
 * or what was checked). Directions without a walking route are listed, not
 * refused (`missingWalks`): a ledger reason that weighs a vehicle against
 * walking there (e.g. 「徒歩が20分未満」) needs that walk, which is a review
 * rule. `file` names the ledger in the errors.
 */
export function inspectCityTransit(travel: TravelCatalog, raw: unknown, modes: readonly string[], file = "transit ledger"): CityTransitReview {
  const parsed = transitLedgerSchema.safeParse(raw);
  if (!parsed.success) throw new Error(`交通判断台帳の形式が違います: ${file}（Invalid transit ledger）:\n${schemaIssueLines(parsed.error.issues)}`, { cause: parsed.error });
  const ledger = parsed.data;
  const fail = (japanese: string, english: string) => new Error(`${japanese}: ${file}（${english}）`);
  if (ledger.cityId !== travel.cityId) throw fail(`台帳の都市 ${ledger.cityId} が経路の都市 ${travel.cityId} と違います`, "Transit city mismatch");
  const declared = new Set(modes);
  if (declared.has(WALK_MODE_ID)) throw new Error("Walking is not a transit ledger mode");
  // A tour-only place (tour stage 2a) has no route but its same-place walk, so it has no direction to decide either.
  const tourOnly = new Set(travel.places.filter((place) => isTourOnlyPlace(place)).map((place) => place.id));
  const places = new Set(travel.places.filter((place) => !tourOnly.has(place.id)).map((place) => place.id));
  const routes = new Set(travel.routes.map((route) => pairKey(route.fromPlaceId, route.toPlaceId, route.mode)));
  const walks = new Set(travel.routes.filter((route) => route.mode === WALK_MODE_ID).map((route) => `${route.fromPlaceId} → ${route.toPlaceId}`));
  const decided = new Set<string>();
  const counts: TransitCounts = Object.fromEntries(modes.map((mode) => [mode, Object.fromEntries(transitStatuses.map((status) => [status, 0]))])) as TransitCounts;
  for (const decision of ledger.decisions) {
    const key = pairKey(decision.fromPlaceId, decision.toPlaceId, decision.mode);
    if (!declared.has(decision.mode))
      throw fail(`宣言されていない乗り物の判断があります: ${key}`, `Decision for an undeclared mode: ${key}`);
    if (tourOnly.has(decision.fromPlaceId) || tourOnly.has(decision.toPlaceId))
      throw fail(`ツアー専用の地点の判断は台帳に書きません: ${key}`, `Transit decision for a tour-only place: ${key}`);
    if (!places.has(decision.fromPlaceId) || !places.has(decision.toPlaceId) || decision.fromPlaceId === decision.toPlaceId || decided.has(key))
      throw fail(`判断の地点が不明・同じ地点・重複です: ${key}`, `Invalid or duplicate transit direction: ${key}`);
    if (decision.sourceRefs.some((ref) => !Object.hasOwn(ledger.sourceRefs, ref)))
      throw fail(`判断の出典が sourceRefs にありません: ${key}`, `Unresolved transit source: ${key}`);
    const sources = decision.sourceRefs.map((ref) => ledger.sourceRefs[ref]);
    if ((decision.status === "available") !== routes.has(key))
      throw fail(decision.status === "available" ? `available の判断に経路がありません: ${key}` : `経路があるのに判断が ${decision.status} です: ${key}`,
        `Transit decision and route disagree: ${key}`);
    if (decision.status !== "available" && !sources.some(isFactSource))
      throw fail(`${decision.status} の判断には事実の出典（documented_fact）が要ります: ${key}`, `A ${decision.status} decision needs a documented fact: ${key}`);
    decided.add(key);
    counts[decision.mode][decision.status]++;
  }
  const missingWalks: string[] = [];
  const walkGaps: string[] = [];
  const routed = new Set(travel.routes.map((route) => `${route.fromPlaceId} → ${route.toPlaceId}`));
  for (const from of places) for (const to of places) {
    if (from === to) continue;
    if (!walks.has(`${from} → ${to}`)) {
      missingWalks.push(`${from} → ${to}`);
      if (!routed.has(`${from} → ${to}`) || walks.has(`${to} → ${from}`)) walkGaps.push(`${from} → ${to}`);
    }
    for (const mode of modes) {
      const key = pairKey(from, to, mode);
      if (!decided.has(key)) throw fail(`判断のない方向があります: ${key}`, `Undecided transit direction: ${key}`);
    }
  }
  const inconclusive = modes.reduce((sum, mode) => sum + counts[mode].inconclusive, 0);
  return { cityId: travel.cityId, directions: places.size * (places.size - 1), decisions: decided.size, counts, ready: inconclusive === 0, missingWalks, walkGaps };
}

/**
 * Routes of declared modes whose sources do not support them as a game
 * estimate: a route of a declared mode should be `estimation: "game_model"`
 * with a hypothesis (the schema's own rule, an error) and at least one
 * documented fact (isFactSource) for this mode and kind of trip. A route that
 * lacks the mark or the fact is listed (content:build warns, journey:transit
 * prints it); whether the fact reaches the trip is a review rule
 * (authoring/CONTENT_GUIDE.md).
 */
export function unsupportedTransitRoutes(travel: TravelCatalog, modes: readonly string[]): TravelRoute[] {
  const declared = new Set(modes);
  return travel.routes.filter((route) => route.mode !== WALK_MODE_ID && declared.has(route.mode) &&
    (route.estimation !== "game_model" || !route.sources.some(isFactSource)));
}

/** One Japanese line per mode for the tools, e.g. `路面電車: 使う 8、使わない 174`. */
export function formatTransitCounts(counts: TransitCounts, label: (mode: string) => string = (mode) => mode): string[] {
  const names: Record<TransitStatus, string> = { available: "使う", not_suitable: "使わない", not_applicable: "走っていない", inconclusive: "特定できず" };
  return Object.entries(counts).map(([mode, byStatus]) =>
    `${label(mode)}: ${transitStatuses.filter((status) => byStatus[status]).map((status) => `${names[status]} ${byStatus[status]}`).join("、") || "判断なし"}`);
}
