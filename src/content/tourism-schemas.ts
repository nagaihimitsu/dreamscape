import { z } from "zod";
import { contentId as id } from "./content-id";
import { japaneseText as japanese } from "./text-language";

const text = z.string().trim().min(1);
const https = z.url({ protocol: /^https$/ });
const uniqueIds = z
  .array(id)
  .refine(
    (ids) => new Set(ids).size === ids.length,
    "Duplicate tourism reference",
  );

/**
 * A part of an image: its top-left corner (`x`, `y`) and its size (`width`, `height`) as fractions (0–1) of the
 * image's width and height, inside the image (`outside` is the message when it is not). An observation hotspot's
 * region and a quiz question's reveal (revealRegion) use it.
 */
export const imageRegionSchema = (outside: string) => z
  .object({
    x: z.number().min(0).max(1),
    y: z.number().min(0).max(1),
    width: z.number().positive().max(1),
    height: z.number().positive().max(1),
  })
  .strict()
  .refine(
    (region) => region.x + region.width <= 1 && region.y + region.height <= 1,
    outside,
  );

export const observationRegionSchema = imageRegionSchema("Observation region exceeds image bounds");

export const tourismSourceSchema = z
  .object({
    publisher: text,
    title: text,
    url: https,
    checkedAt: z.iso.date(),
    claimType: z.enum([
      "documented_fact",
      "interpretation",
      "hypothesis",
      "legend",
    ]),
    claimJa: japanese,
  })
  .strict();

export const tourismAssetSchema = z
  .object({
    id,
    path: z
      .string()
      .regex(/^assets\/tourism\/[a-zA-Z0-9_/-]+\.(?:webp|png|jpe?g)$/),
    width: z.number().int().positive(),
    height: z.number().int().positive(),
    altJa: japanese,
    isPlaceholder: z.boolean(),
    sourceUrl: https,
    licenseName: text,
    licenseUrl: https,
    creditJa: japanese,
    modificationJa: japanese,
    checkedAt: z.iso.date(),
  })
  .strict();

export const tourismClueSchema = z
  .object({
    id,
    landmarkId: id,
    kind: z.enum(["hotspot", "document"]),
    titleJa: japanese,
    descriptionJa: japanese,
    factId: id,
    /**
     * Questions of a quiz of the same landmark whose question, correct answer
     * or explanation needs what this clue shows (checked by content:build; no
     * screen or rule reads it). An empty
     * list is deliberate: an observation-only clue (観察だけの手がかり) that no
     * question depends on. See docs/07 「観察だけの手がかり」.
     */
    relatedQuestionIds: uniqueIds,
    /**
     * The photo the clue is on: one of its landmark's observation photos (observationPhotoIds; content:build checks it).
     * A hotspot's region is a part of this photo, which the observation shows it on; the clue book, a reasoning quiz's
     * case file and their zoom show this photo too. Without it, the landmark's imageAssetId.
     */
    imageAssetId: id.optional(),
    region: observationRegionSchema.nullable(),
    sources: z.array(tourismSourceSchema).min(1),
  })
  .strict()
  .refine(
    (clue) => (clue.kind === "hotspot") === (clue.region !== null),
    "Hotspots need a region; document cards must not have one",
  );

export const landmarkSchema = z
  .object({
    id,
    cityId: id,
    nameJa: japanese,
    nameEn: text,
    descriptionJa: japanese,
    imageAssetId: id,
    /**
     * More photos its observation shows after imageAssetId, in this order (2026-11-30): the player turns between them, and a
     * hotspot is on the one its clue names (the clue's imageAssetId). Each is an asset of the catalog, none twice nor the
     * imageAssetId again, and only where the visit has an observation (content:build checks). Without it, the one photo.
     */
    observationImageAssetIds: uniqueIds.optional(),
    /**
     * The landmark's scene (docs/17 stage 2c-2): a `# scene` without `# at:` its visit starts, with its quiz or a special (reasoning)
     * quiz: a map scene, the map event of its ID (docs/17 stage 3c-1). Its guide and observation are written in it (stage 3b: the guide a plain
     * knot it calls, `-> <knot> ->`; the observation its `# observe:` and `-> observe ->`). Without it the landmark has none: one that
     * keeps the clues of a scene's reasoning quiz.
     */
    sceneId: id.optional(),
    /** false: the landmark has no observation (no scene opens one; stage 2b). */
    observation: z.boolean().optional(),
    clueIds: uniqueIds,
  })
  .strict();

export const tourismCatalogSchema = z
  .object({
    schemaVersion: z.literal(1),
    assets: z.array(tourismAssetSchema).min(1),
    landmarks: z.array(landmarkSchema).min(1),
    clues: z.array(tourismClueSchema),
  })
  .strict();

/** Whether the landmark has an observation (it has unless `observation: false`): a scene opens it with `-> observe ->`. */
export const hasObservation = (landmark: { observation?: boolean }) => landmark.observation !== false;

/** The photos a visit's observation shows, in order: the landmark's imageAssetId, then its observationImageAssetIds. */
export function observationPhotoIds(landmark: { imageAssetId: string; observationImageAssetIds?: readonly string[] }): string[] {
  return [landmark.imageAssetId, ...(landmark.observationImageAssetIds ?? [])];
}

/** The photo a clue is on (its hotspot's region, its picture in the clue book): its imageAssetId, else its landmark's photo. */
export function clueImageAssetId(clue: { imageAssetId?: string }, landmark: { imageAssetId: string }): string {
  return clue.imageAssetId ?? landmark.imageAssetId;
}

/** An observation-only clue: no quiz question depends on it (empty relatedQuestionIds). */
export function isObservationOnlyClue(clue: { relatedQuestionIds: readonly string[] }): boolean {
  return clue.relatedQuestionIds.length === 0;
}

export type TourismAsset = z.infer<typeof tourismAssetSchema>;
export type TourismClue = z.infer<typeof tourismClueSchema>;
export type LandmarkDefinition = z.infer<typeof landmarkSchema>;
export type ObservationRegion = z.infer<typeof observationRegionSchema>;
export type TourismCatalog = z.infer<typeof tourismCatalogSchema>;
