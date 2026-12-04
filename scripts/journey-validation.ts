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
  // A new arrival begins at an episode without prerequisites (any of them: the list is in the order the entries are
  // written, docs/16 stage 4c-2).
  if (journey.episodes.every((episode) => episode.requiredEpisodeIds.length))
    throw new Error("Entry episode must begin the route without prerequisites: no episode of the city is without them");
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
  for (const episode of journey.episodes) {
    unique(episode.requiredEpisodeIds, "episode prerequisite");
    // One place for a map condition (check 7): `when` or the prerequisites, not both.
    if (episode.when && episode.requiredEpisodeIds.length)
      throw new Error(`Map condition written twice: episode ${episode.id} has both when and requiredEpisodeIds (keep one; ` +
        `with when, leave requiredEpisodeIds empty)`);
    // The list's order is the order the entries are written (registration blocks: docs/16 stage 4c-2), not the play
    // order: a prerequisite may come anywhere, but never back to the episode itself.
    const reaches = (id: string, seen: Set<string>): boolean => {
      if (id === episode.id) return true;
      if (seen.has(id)) return false;
      seen.add(id);
      return (journey.episodes.find((item) => item.id === id)?.requiredEpisodeIds ?? []).some((next) => reaches(next, seen));
    };
    for (const required of episode.requiredEpisodeIds)
      if (!journey.episodes.some((item) => item.id === required) || reaches(required, new Set()))
        throw new Error(
          `Unknown or circular episode prerequisite: ${episode.id}`,
        );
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
