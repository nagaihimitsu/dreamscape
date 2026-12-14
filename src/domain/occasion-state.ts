import { z } from "zod";
import { stableContentId } from "./stable-id";

/**
 * The moment record (時点の記録; the unified event design, stage 3b, 4.5): the occasion the game is
 * running now — a scene opened from the map, or a place a `# then: move` went to — with what was
 * decided when it opened (its main group and order) and how far it has gone. Light module (zod only): the save
 * schema reads it.
 */
/**
 * The main steps (本筋の組, 0) of the moments: stage 4: the trip's move (place, time, rides) before
 * a map event's moment, the hotel's sleep, the departure (the items left behind,
 * then the next city), an arrival's city-name logo (its scenes, the arrival's conversation among them, come before it by a
 * negative priority, after it by a positive one; docs/17 1-3); tour stages 2b and 3: a tour leg's move ("leg_move": the leg's
 * place and minutes; its scenes, the leg's narration among them, come before it); docs/17 stage 2b: a scene without `# at:` the map
 * or a `# then: <scene>` starts ("scene": its `# at: scene` scenes come before it by a negative priority, after it by a positive one).
 */
export const OCCASION_PARTS = ["move", "sleep", "depart", "logo", "leg_move", "scene"] as const;
export type OccasionPart = (typeof OCCASION_PARTS)[number];
const part = z.enum(OCCASION_PARTS);

/** A `# then:` decided while its scene runs (chosen, or the scene's head at its start): paid then, run when the scene ends. */
export const occasionThenSchema = z.union([
  /** `# then: move <place>`: the place's moment opens there (its `# at: place` scenes, then free time; docs/17 stage 3c-2). */
  z.object({ move: stableContentId, modeId: stableContentId, minutes: z.number().int().nonnegative(), sceneId: stableContentId }).strict(),
  /** `# then: <scene>` (docs/17 stage 2b): that scene's own occasion opens next (`scene`), here where the party is. */
  z.object({ scene: stableContentId, sceneId: stableContentId }).strict(),
]);
export type OccasionThen = z.infer<typeof occasionThenSchema>;

/**
 * The move of a trip still to apply (stage 4: its trip moment's scenes run at the place it leaves; the
 * "move" part applies it). Fare and admission were paid when it was decided.
 */
export const occasionTripSchema = z.object({
  from: stableContentId, to: stableContentId, modeId: stableContentId,
  arrivalMinute: z.number().int().min(540).max(1980),
}).strict();
export type OccasionTrip = z.infer<typeof occasionTripSchema>;

export const OCCASION_KINDS = ["place", "hotel", "depart", "arrive", "tour", "shop", "scene"] as const;

/** The tour step an occasion runs (tour stages 2b, 3): its `# at: tour <tour> <step>` scenes run around it. */
export const occasionTourSchema = z.object({ id: stableContentId, step: stableContentId }).strict();
export type OccasionTour = z.infer<typeof occasionTourSchema>;

/**
 * The ticket counter (`# at: ticket`, its "ticket" part and the occasion's `ticket`) is gone: no scene ever ran there. A save
 * that still holds them is read without them, as before they existed.
 */
const withoutTicketCounter = (value: unknown): unknown => {
  if (!value || typeof value !== "object" || Array.isArray(value) || !("ticket" in value)) return value;
  const { ticket: _ticket, ...rest } = value as Record<string, unknown>;
  const drop = (parts: unknown) => Array.isArray(parts) ? parts.filter((item) => item !== "ticket") : parts;
  return { ...rest, parts: drop(rest.parts), ran: drop(rest.ran) };
};

const occasionObjectSchema = z.object({
  /**
   * Stage 4: a rest at the hotel, the city's departure, an arrival; tour stages 2b, 3: a running tour's leg (its
   * scenes, its narration, its move); 2026-11-26: a city's shop; docs/17 stage 2b: a scene without `# at:` (`sceneId`), from the map
   * or a `# then: <scene>`; docs/17 stage 3c-2: a place a `# then: move` went to (`place`).
   */
  kind: z.enum(OCCASION_KINDS),
  /** The city of the occasion. */
  cityId: stableContentId.optional(),
  /** A running tour's step (tour stages 2b, 3): a tour leg's own occasion, or the scene the tour's event step opened. */
  tour: occasionTourSchema.optional(),
  /** The shop gone into from free time (2026-11-26): its `# at: shop <shop>` scenes run, with no main part. */
  shop: stableContentId.optional(),
  /**
   * The scene a "scene" occasion plays (docs/17 stage 2b): a scene without `# at:`, opened by its map event (its ID) or by a
   * `# then: <scene>` (no map event).
   */
  sceneId: stableContentId.optional(),
  /** The trip before the moment (stage 4; the "move" part applies it). */
  trip: occasionTripSchema.optional(),
  /** The place a `# then: move` went to (docs/17 stage 3c-2): its `# at: place` scenes run, with no main part. */
  place: stableContentId.optional(),
  /** The map event it opened for (null: no map event, e.g. a `# then:`'s). */
  eventId: stableContentId.nullable(),
  /** The main group decided when it opened, in its order (a scene: it). */
  parts: z.array(part),
  /** The main parts that ran in this occasion. */
  ran: z.array(part),
  /** The last step started: an inserted scene's ID, or `main:<part>`. */
  at: z.string().min(1).nullable(),
  /** The inserted scenes started in this occasion (each runs at most once in it). */
  started: z.array(stableContentId),
  then: occasionThenSchema.optional(),
  /** A then: move opened this place's occasion: the mode it moved by; the travel art plays from this mark (4.7). */
  moved: stableContentId.optional(),
  /** The 「交際開始」 screen is showing (after a `# confession` scene accepted; saved, so a reload shows it again). */
  romanceEnding: z.literal(true).optional(),
  /**
   * An arrival's city-name logo shows over the scene its "logo" part was followed by (a city reached for the first time; docs/17
   * 1-3): the scene waits under it until it ends (saved, so a reload shows it again).
   */
  logo: z.literal(true).optional(),
}).strict();
export const occasionSchema = z.preprocess(withoutTicketCounter, occasionObjectSchema);
export type Occasion = z.infer<typeof occasionObjectSchema>;
