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
     * holds: every requiredEpisodeIds episode completed (a finale: also every special battle of
     * its city played). content:build stops when both are written (check 7).
     */
    when: conditionSchema.optional(),
    /** A one-scene file (`epilogues/<city>`) or a place file's epilogue knot (`places/<file>.<knot>`; stage 3). */
    epilogueStoryId: storyAddressSchema.optional(),
    battleId: id,
    titleJa: japanese,
    descriptionJa: japanese,
    clearTitleJa: japanese,
    clearDescriptionJa: japanese,
  })
  .strict()
  .refine(
    (episode) =>
      episode.kind === "city_finale"
        ? episode.landmarkId === null && !!episode.epilogueStoryId
        : episode.landmarkId !== null && episode.epilogueStoryId === undefined,
    "Only a city finale has an epilogue instead of a landmark",
  );

// Special battles have their own independent prerequisites and records.
export const storyBattleSchema = z.object({
  battleId: id,
  requiredEpisodeIds: z.array(id),
  /** When the special battle shows on the map (stage 2b): read like an episode's `when`, instead of requiredEpisodeIds. */
  when: conditionSchema.optional(),
  titleJa: japanese,
  descriptionJa: japanese,
  actionLabelJa: japanese,
}).strict();

export const journeySchema = z
  .object({
    schemaVersion: z.literal(1),
    episodes: z.array(episodeSchema).min(1),
    storyBattles: z.array(storyBattleSchema).default([]),
  })
  .strict();

export type EpisodeDefinition = z.infer<typeof episodeSchema>;
export type StoryBattle = z.infer<typeof storyBattleSchema>;
export type JourneyConfig = z.infer<typeof journeySchema>;
