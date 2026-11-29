import { z } from "zod";
import { occasionSchema } from "./occasion-state";
import { balance } from "../content";
import { responseProfileSchema } from "../content/schemas";
import { storyFrameSchema } from "../story/runtime";
import { DAY_END, TODAY_PLACES_MAX } from "./travel";
import { activeEncounterSchema } from "./encounter-state";
import { stableContentId } from "./stable-id";
import { activeEpilogueSchema } from "./epilogue";
import { activeTourismSchema } from "./tourism";
import { activeBattleSchema, battleRecordSchema } from "./battle";
import { albumSchema } from "./album-state";
import { livedTimesSchema } from "./lived-times";
import { metTimesSchema } from "./met-times";
import { snsStateSchema } from "./sns-state";
import { difficultySchema } from "./difficulty";
import { kanaReading, MAX_KANA_PER_CHARACTER } from "./name-romaji";

/** The only saved game format this build reads; older versions are not migrated. */
export const GAME_STATE_VERSION = 25;

const uniqueStrings = z
  .array(z.string().min(1))
  .refine((items) => new Set(items).size === items.length);
export const nameSchema = z.string().trim().min(1).max(balance.maxNameLength);
/**
 * The reading of the player's name, as the game keeps it (kanaReading): kana only, in hiragana (katakana and half-width
 * kana are read as hiragana), ー, single spaces between words; at most as long as a reading that can fit the longest name.
 */
export const nameReadingSchema = z.string().max(balance.maxNameLength * MAX_KANA_PER_CHARACTER)
  .refine((text) => kanaReading(text) !== null, "名前の読みは、かなだけで書きます。")
  .transform((text) => kanaReading(text)!);
const relationshipValuesSchema = z.object({
  affection: z.number().int(), trust: z.number().int(), spark: z.number().int(),
}).strict();
const romanceRollTicketSchema = z.object({
  reaction: z.number().int().min(0).max(9999),
  affection: z.number().int().min(0).max(9999),
  trust: z.number().int().min(0).max(9999),
  spark: z.number().int().min(0).max(9999),
}).strict();
const resolvedChoiceSchema = z.object({
  choiceIndex: z.number().int().nonnegative(),
  /** Today's date effect (`# effect:`), or the option of a date written with tags (`# option:` and `# profile:`; stage 3a). */
  effectId: z.string().min(1).optional(),
  optionId: z.string().min(1).optional(),
  before: relationshipValuesSchema,
  result: z.enum(["positive", "negative"]),
  chance: z.number().min(0).max(100),
  deltas: relationshipValuesSchema,
}).strict();
const responseSnapshotSchema = z.object({
  profiles: z.array(responseProfileSchema).min(1),
  effectProfiles: z.record(stableContentId, stableContentId),
}).strict().refine(({ profiles, effectProfiles }) => {
  const ids = new Set(profiles.map((profile) => profile.id));
  return ids.size === profiles.length && Object.values(effectProfiles).every((id) => ids.has(id));
}, "保存された恋愛リアクション設定が不正です。");
const activeDateSchema = z.object({
  dateId: z.string(),
  runId: z.string(),
  replay: z.boolean(),
  storyState: z.string().min(1),
  storyHash: z.string(),
  frame: storyFrameSchema,
  /** The romance choices made (the random tickets used; the date's choiceCount at its end). */
  choiceCount: z.number().int().nonnegative(),
  /** Every choice passed to Ink, the in-scene choices of helper knots included (the saved Ink's turn; stage 3a). */
  turnCount: z.number().int().nonnegative(),
  step: z.number().int().positive(),
  appliedEffectIds: uniqueStrings,
  pendingOutcome: z.enum(["accepted", "deferred", "rejected"]).nullable(),
  /** A confession date's `# withhold` choice was chosen (2026-11-20): the date ends without deciding the confession. */
  confessionWithheld: z.literal(true).optional(),
  // Confession conversations use fixed effects; other events use saved random tickets.
  resolutionMode: z.enum(["fixed", "random_v1"]),
  randomPlan: z.array(romanceRollTicketSchema),
  resolvedChoices: z.array(resolvedChoiceSchema),
  responseSnapshot: responseSnapshotSchema.nullable(),
}).strict();
const travelStateSchema = z.object({
  currentPlaceId: stableContentId,
  hotelPlaceId: stableContentId,
  day: z.number().int().positive().safe(),
  // Present only for journeys with a configured start weekday. Day one of the
  // journey is fictional; it is not the device's real-world date.
  calendar: z.object({
    journeyDay: z.number().int().positive().safe(),
    cityStartJourneyDay: z.number().int().positive().safe(),
    startWeekday: z.number().int().min(0).max(6),
  }).strict().optional(),
  minute: z.number().int().min(540).max(1980),
  returnReserve: z.number().int().nonnegative().safe(),
  returnDeadline: z.literal(DAY_END),
  activeEvent: z.object({
    eventId: stableContentId,
    placeId: stableContentId,
    endMinute: z.number().int().min(540).max(1320),
  }).strict().nullable(),
  // Rental transport modes rented in the current city (src/domain/transport.ts);
  // a rental lasts until the party leaves the city.
  rentedModeIds: uniqueStrings,
  // Rides by vehicle in the current city, per declared mode other than walking
  // (beginTravelEvent counts a trip that changes place; no key = no ride yet).
  rideCounts: z.record(stableContentId, z.number().int().positive().safe()),
  // Story flags meant to last the day or the stay in this city (common condition system). progression/story.json
  // declares only lasting flags and no scene sets one of these, so it stays empty (validateStoryProgress).
  temporaryFlags: uniqueStrings,
  // Today's route (save v21; the night screen's map): the places the party moved to today, in order, written by the
  // moves (travel.ts moveToPlace); the day starts at the hotel. Emptied by the night and on departure.
  todayPlaceIds: z.array(stableContentId).max(TODAY_PLACES_MAX),
  // Today's headlines (save v23; the night's recap): the episodes completed today, in the order they were completed, written
  // where episodes are recorded (chapter.ts recordEpisodes). Emptied where todayPlaceIds is: by the night and on departure.
  todayEpisodeIds: z.array(stableContentId).refine((items) => new Set(items).size === items.length),
}).strict().superRefine((travel, context) => {
  if (travel.calendar && travel.calendar.journeyDay - travel.calendar.cityStartJourneyDay + 1 !== travel.day)
    context.addIssue({ code: "custom", message: "Travel day and journey calendar disagree", path: ["calendar"] });
});

const tourBase = {
  tourId: stableContentId,
  offerId: stableContentId,
  pricePaid: z.number().int().nonnegative().safe(),
  bookedDay: z.number().int().positive().safe(),
};
const tourRecordSchema = z.discriminatedUnion("status", [
  z.object({ status: z.literal("booked"), ...tourBase }).strict(),
  z.object({ status: z.literal("running"), ...tourBase, contentHash: z.string().min(1), step: z.number().int().nonnegative().safe() }).strict(),
]);

export const gameStateSchema = z.object({
  schemaVersion: z.literal(GAME_STATE_VERSION),
  revision: z.number().int().nonnegative(),
  playerName: nameSchema,
  heroineName: nameSchema,
  // The reading of the player's name in hiragana (2026-11-17, an optional field of save v23), captured while it was typed
  // (src/features/journey/useNameReading.ts): the Jaipur mehndi draws a kanji name in Latin letters from it
  // (src/domain/name-romaji.ts). Left out: not known, or not needed (a kana or Latin name has its own Latin form).
  playerNameReading: nameReadingSchema.optional(),
  // The difficulty (2026-11-19, an optional field of save v23; src/domain/difficulty.ts): chosen when the journey starts.
  // A save written before it has none and plays at the default (ふつう and ふつう).
  difficulty: difficultySchema.optional(),
  // The language the journey is played in (2026-11-29, an optional field of save v24; src/i18n): "en" for a journey begun in
  // English. Absent: Japanese. The save opens only in its own language (src/persistence/index.ts loadGame): its scenes
  // in progress are that language's stories.
  language: z.literal("en").optional(),
  affection: z.number().int(),
  romanceStage: z.union([z.literal(1), z.literal(2), z.literal(3), z.literal(4)]),
  playedDateIds: uniqueStrings,
  // 前回までのあらすじ's place (2026-11-19, an optional field of save v23): the normal date with a destination finished
  // after the last episode completed (game.ts finishDate sets it, chapter.ts recordEpisodes drops it). The recap's heroine
  // line is that date's place's then, else the last episode's place's. Absent: no date since the last episode.
  recapDateId: stableContentId.optional(),
  memories: uniqueStrings,
  // The album (save v22; src/domain/album.ts): the photos the lines' # photo: took, each image once, in the order taken.
  album: albumSchema,
  // 旅の図鑑 (2026-11-13, an optional field of save v23; src/domain/glossary.ts): the terms the lines' # term: named, each
  // once, in the order met. A save written before it has none (nothing met yet); a new game starts it empty.
  glossary: z.array(stableContentId).refine((items) => new Set(items).size === items.length, "同じ言葉が旅の図鑑に2つあります。").optional(),
  // 「もう一度この旅を」 (2026-11-19, an optional field; src/domain/carry-over.ts): the quizzes the finished journeys before
  // this one played, whose questions 英語ノート lists besides this journey's. Absent for a journey not begun again.
  pastBattleIds: z.array(stableContentId).refine((items) => new Set(items).size === items.length, "同じクイズが2つあります。").optional(),
  // 旅の記録's times (2026-11-19, an optional field; src/domain/lived-times.ts): when each episode was completed and each
  // date first finished (the city's day and minute), in that order. Absent in a save written before it.
  livedTimes: livedTimesSchema.optional(),
  // When and where each person was first met (2026-11-26, an optional field; src/domain/met-times.ts): the city, its day, the
  // minute and the place, in the order met. Absent in a save written before it (the people it had met stay without a time).
  metTimes: metTimesSchema.optional(),
  // Debug only (2026-11-27 user request 「デバッグモードで、出会った人を設定したい」; src/dev/debug-edits.ts setDebugMet): the
  // people Debug records as met, each a person's ID or `quiz:<battle ID>` (met-people.ts meetableEntries). The people met
  // (metPeople) and the condition `met` read them besides the play's own records. Play never writes it; Debug plays in its own
  // memory storage, so it never reaches a normal save.
  debugMetIds: z.array(z.string()).refine((items) => new Set(items).size === items.length, "同じ人が2回あります。").optional(),
  // The SNS (2026-11-26, an optional field; src/domain/sns.ts): the posts and comments that arrived, each with its night, and
  // the posts the player likes. Absent in a save written before it: nothing has arrived, nothing is liked.
  sns: snsStateSchema.optional(),
  activeDate: activeDateSchema.nullable(),
  unlockedEventIds: uniqueStrings,
  confessionStatus: z.enum(["none", "deferred", "rejected", "accepted"]),
  endingReached: z.boolean(),
  activeBattle: activeBattleSchema.nullable(),
  battleRecords: z.array(battleRecordSchema),
  activeTourism: activeTourismSchema.nullable(),
  discoveredClueIds: uniqueStrings,
  visitedLandmarkIds: uniqueStrings,
  completedEpisodeIds: uniqueStrings,
  completedCityIds: uniqueStrings,
  // A round trip's record (行き来できる都市, 2026-11-29, an optional field; src/domain/round-trip.ts): the cities a round trip
  // has left, each once, in the order first left. Absent in a journey without one (and in a save written before it).
  leftCityIds: z.array(stableContentId).refine((items) => new Set(items).size === items.length, "同じ都市が2つあります。").optional(),
  completedGuideIds: uniqueStrings,
  activeEpilogue: activeEpilogueSchema.nullable(),
  viewedEpilogueCityIds: uniqueStrings,
  trust: z.number().int(),
  spark: z.number().int(),
  lastRejectedDateCount: z.number().int().nonnegative().nullable(),
  recoveryAfterRejection: z.boolean(),
  completedRecoveryCount: z.number().int().min(0).max(3),
  travelBudget: z.number().int().nonnegative().safe(),
  // The heroine's outfits (2026-11-20, optional fields of save v23; src/domain/outfits.ts): those bought at a shop of the
  // journey (shop/catalog.json outfit IDs, in the order bought), kept for the rest of the journey, and the one she wears
  // (one of them; absent: 普段の服, the outfit the scene, the city or the region gives her). A save written before has neither.
  outfits: z.array(stableContentId).refine((items) => new Set(items).size === items.length, "同じ服が2つあります。").optional(),
  outfit: stableContentId.optional(),
  inventory: z.record(stableContentId, z.enum(["held", "gifted", "used", "left_behind"])),
  completedEncounterIds: uniqueStrings,
  // Every encounter finished, with any choice (「また今度」 included); completedEncounterIds is a subset.
  seenEncounterIds: uniqueStrings,
  // The encounter and option that gave away or used each gifted/used item, written with its inventory status.
  // A scene's `# on_done: use` records the scene without an option (stage 3a); the field keeps its name.
  itemUses: z.record(stableContentId, z.object({ encounterId: stableContentId, optionId: stableContentId.optional() }).strict()),
  // The authored story state of the common condition system: the flags (stage 3a) that progression/story.json declares
  // and a scene's `# set:` writes, each once. `lines` (lines → reached step) belongs to a dropped design and stays empty.
  storyProgress: z.object({ lines: z.record(stableContentId, stableContentId), flags: uniqueStrings }).strict(),
  encounterRewards: z.record(stableContentId, z.object({
    roll: z.number().int().min(0).max(9999),
    chancePercent: z.number().int().min(0).max(100),
    won: z.boolean(),
  }).strict()),
  activeEncounter: activeEncounterSchema.nullable(),
  // The moment record (stage 3b): the visit, finale or date running now, with its main group and position.
  occasion: occasionSchema.nullable(),
  // The tour system's records (tour stage 2a, save v18; src/domain/tour.ts): the tour booked or running (its offer and the price
  // paid; running: the fingerprint of its steps and the step it is at: an event step, or from save v20 a leg whose moment runs), and
  // the tours finished in this journey.
  tour: tourRecordSchema.nullable(),
  completedTourIds: z.array(stableContentId).refine((items) => new Set(items).size === items.length),
  currentCityId: stableContentId,
  travel: travelStateSchema,
}).strict();
export type GameState = z.infer<typeof gameStateSchema>;
export type ActiveDate = NonNullable<GameState["activeDate"]>;

/** A scene is in progress: a map event, a date, a battle, a tourism scene, an encounter, an epilogue or a moment. */
export function hasActiveScene(state: GameState): boolean {
  return !!(state.travel.activeEvent || isSceneOpen(state));
}

/**
 * Whether a scene is open (4.1): any of the scene fields, or the moment record. Every watcher that
 * starts something by itself (the city's automatic epilogue and departure, the entries of 4.2)
 * does nothing while this holds.
 */
export function isSceneOpen(state: Pick<GameState, "activeDate" | "activeBattle" | "activeTourism" | "activeEncounter" | "activeEpilogue" | "occasion">): boolean {
  return !!(state.activeDate || state.activeBattle || state.activeTourism || state.activeEncounter || state.activeEpilogue || state.occasion);
}
