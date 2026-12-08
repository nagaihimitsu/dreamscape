import { z } from "zod";
import { contentId as id } from "./content-id";
import { japaneseText as japanese } from "./text-language";
import { conditionSchema } from "./condition-schemas";
import { storyAddressSchema } from "./story-address";


export const episodeSchema = z
  .object({
    id,
    kind: z.enum(["episode", "city_finale"]),
    cityId: id,
    landmarkId: id.nullable(),
    requiredEpisodeIds: z.array(id),
    /**
     * When the episode (a landmark's or the city finale) shows on the map (unified event design
     * stage 2b, 3.9 (a)): checked once, on departing from the map. Without it the current rule
     * holds: every requiredEpisodeIds episode completed. content:build stops when both are written (check 7).
     */
    when: conditionSchema.optional(),
    /** A place file's epilogue knot (`places/<file>.<knot>`; stage 3). */
    epilogueStoryId: storyAddressSchema.optional(),
    /**
     * The city finale's scene (a `# scene` without `# at:` of its city; docs/17 stage 2c-3a): its map event starts it, and the
     * finale is completed when it is done. A landmark's episode has none: its quiz is its landmark's scene (stage 2c-2).
     */
    sceneId: id.optional(),
    titleJa: japanese,
    descriptionJa: japanese,
    clearTitleJa: japanese,
    clearDescriptionJa: japanese,
  })
  .strict()
  .refine(
    (episode) =>
      episode.kind === "city_finale"
        ? episode.landmarkId === null && !!episode.epilogueStoryId && !!episode.sceneId
        : episode.landmarkId !== null && episode.epilogueStoryId === undefined && episode.sceneId === undefined,
    "A city finale has a scene and an epilogue instead of a landmark; a landmark's episode has its landmark's scene",
  );

export const journeySchema = z
  .object({
    schemaVersion: z.literal(1),
    episodes: z.array(episodeSchema).min(1),
  })
  .strict();

export type EpisodeDefinition = z.infer<typeof episodeSchema>;
export type JourneyConfig = z.infer<typeof journeySchema>;
