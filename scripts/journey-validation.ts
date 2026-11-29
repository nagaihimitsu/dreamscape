import type { JourneyConfig } from "../src/content/journey-schemas";
import type { BattleDefinition } from "../src/content/schemas";
import type { LandmarkDefinition } from "../src/content/tourism-schemas";
import { unique } from "./content-validation-utils";

/** Validate the city's stops and their prerequisites. */
export function validateJourney(
  journey: JourneyConfig,
  city: { id: string },
  landmarks: LandmarkDefinition[],
  battles: BattleDefinition[],
): void {
  unique(
    journey.episodes.map((episode) => episode.id),
    "episode ID",
  );
  unique(
    journey.episodes.map((episode) => episode.battleId),
    "episode battle",
  );
  unique(journey.storyBattles.map((encounter) => encounter.battleId), "story battle");
  // The city's first episode is where a new arrival begins.
  if (journey.episodes[0].requiredEpisodeIds.length)
    throw new Error("Entry episode must begin the route without prerequisites");
  const finales = journey.episodes.filter(
    (episode) => episode.kind === "city_finale",
  );
  unique(
    finales.map((episode) => episode.cityId),
    "city finale",
  );
  for (const encounter of journey.storyBattles) {
    const battle = battles.find((item) => item.id === encounter.battleId);
    // One place for a map condition (check 7): `when` or the prerequisites, not both.
    if (encounter.when && encounter.requiredEpisodeIds.length)
      throw new Error(`Map condition written twice: story battle ${encounter.battleId} has both when and requiredEpisodeIds (keep one; ` +
        `with when, leave requiredEpisodeIds empty)`);
    unique(encounter.requiredEpisodeIds, "story battle prerequisite");
    if (encounter.requiredEpisodeIds.some((id) => !journey.episodes.some((episode) => episode.id === id && episode.kind !== "city_finale")))
      throw new Error(`Unknown story battle prerequisite: ${encounter.battleId}`);
    if (!battle?.reasoning || journey.episodes.some((episode) => episode.battleId === encounter.battleId) ||
      !landmarks.some((landmark) => landmark.id === battle.landmarkId && landmark.cityId === city.id))
      throw new Error(`Invalid story battle: ${encounter.battleId}`);
  }
  for (const [index, episode] of journey.episodes.entries()) {
    unique(episode.requiredEpisodeIds, "episode prerequisite");
    // One place for a map condition (check 7): `when` or the prerequisites, not both.
    if (episode.when && episode.requiredEpisodeIds.length)
      throw new Error(`Map condition written twice: episode ${episode.id} has both when and requiredEpisodeIds (keep one; ` +
        `with when, leave requiredEpisodeIds empty)`);
    for (const required of episode.requiredEpisodeIds) {
      const prerequisiteIndex = journey.episodes.findIndex(
        (item) => item.id === required,
      );
      if (prerequisiteIndex < 0 || prerequisiteIndex >= index)
        throw new Error(
          `Unknown or unordered episode prerequisite: ${episode.id}`,
        );
    }
    const landmark = landmarks.find((item) => item.id === episode.landmarkId);
    const battle = battles.find((item) => item.id === episode.battleId);
    if (episode.cityId !== city.id) {
      throw new Error(`Unknown episode city: ${episode.id}`);
    }
    if (episode.kind === "city_finale") {
      const stops = journey.episodes.filter(
        (item) => item.cityId === episode.cityId && item.kind !== "city_finale",
      );
      if (
        index !== journey.episodes.length - 1 ||
        !battle ||
        battle.scope !== "city_finale" ||
        battle.cityId !== episode.cityId ||
        episode.landmarkId !== null ||
        // A finale with `when` (stage 2b) names its condition there instead.
        (!episode.when && (episode.requiredEpisodeIds.length !== stops.length ||
        !stops.every((stop) => episode.requiredEpisodeIds.includes(stop.id))))
      )
        throw new Error(
          `City finale must require every sightseeing episode: ${episode.id}`,
        );
    } else {
      if (
        !landmark ||
        landmark.cityId !== episode.cityId ||
        !battle ||
        battle.scope ||
        landmark.battleId !== battle.id ||
        battle.landmarkId !== landmark.id
      )
        throw new Error(`Episode tourism/battle mismatch: ${episode.id}`);
    }
  }
}
