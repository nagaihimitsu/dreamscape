import { dates, episodes, getCityContent, scenes } from "../content";
import { sceneRunsIn } from "../content/journeys";
import { INSERTED_KINDS, type AfterPart, type SceneAt, type SceneEntry } from "../content/scene-schemas";
import { WALK_MODE_ID } from "../content/transport";

/**
 * The moments of the unified event design that are not a landmark's visit (stage 4, 2.3): the
 * place a date or a finale opens at, the city's departure and an arrival, the
 * hotel's night, a trip by a mode (at the place it leaves) and the ticket counter of an
 * admission; a step of a running tour (tour stages 2b, 3); a city's shop, gone into from free time (2026-11-26). Which inserted scenes run at a moment and in what order (2.4, 2.5): the negative
 * priorities before the main part, `after <part>` right after it, the positive ones after the
 * main group; the same priority in written order within a place file, then by file name. Pure:
 * reads the scene list content:build wrote. (A landmark's visit keeps encounter.ts's schedule,
 * which also places today's encounter catalogs.)
 */
export type Moment =
  | { kind: "date"; dateId: string; placeId?: string }
  | { kind: "depart"; cityId: string }
  | { kind: "arrive"; cityId: string }
  | { kind: "hotel"; cityId: string; placeId: string }
  | { kind: "trip"; cityId: string; modeId: string; from: string; to: string }
  | { kind: "ticket"; cityId: string; placeId: string }
  | { kind: "tour"; tourId: string; stepId: string }
  | { kind: "shop"; shopId: string }
  /** A scene without `# at:` the map or a `# then: <scene>` starts (docs/17 stage 2b); `placeId`: its map event's place. */
  | { kind: "scene"; sceneId: string; placeId?: string }
  /** A landmark's observation, as the player goes on from it (a visit's or a scene's `-> observe ->`; docs/17 stage 3a). */
  | { kind: "observe"; landmarkId: string };

/**
 * Whether one `# at:` of a scene names the moment. `hotel any` and a trip are of the scene's city: its own, or (a scene of the
 * journey's scenario, journey.ink; docs/16 stage 4a-2) any city of its journey.
 */
export function atMatches(at: SceneAt, moment: Moment, scene: Pick<SceneEntry, "cityId" | "journeyId">): boolean {
  switch (moment.kind) {
    case "date": return ("date" in at && at.date === moment.dateId) || ("place" in at && !!moment.placeId && at.place === moment.placeId);
    case "depart": return "depart" in at && at.depart === moment.cityId;
    case "arrive": return "arrive" in at && at.arrive === moment.cityId;
    case "hotel": return "hotel" in at && (at.hotel === "any" ? sceneRunsIn(scene, moment.cityId) : at.hotel === moment.placeId);
    case "trip": return "trip" in at && sceneRunsIn(scene, moment.cityId) && at.trip === moment.modeId &&
      (!at.from || at.from === moment.from) && (!at.to || at.to === moment.to);
    case "ticket": return "ticket" in at && at.ticket === moment.placeId;
    case "tour": return "tour" in at && at.tour === moment.tourId && at.step === moment.stepId;
    case "shop": return "shop" in at && at.shop === moment.shopId;
    case "scene": return ("scene" in at && at.scene === moment.sceneId) || ("place" in at && !!moment.placeId && at.place === moment.placeId);
    case "observe": return "observe" in at && at.observe === moment.landmarkId;
  }
}

/** The scenes that run at the moment as its turns, in any slot (the scenes with `# at:`). */
export function scenesAt(moment: Moment): SceneEntry[] {
  return scenes.filter((scene) => INSERTED_KINDS.includes(scene.kind) && scene.at.some((at) => atMatches(at, moment, scene)));
}
/** Whether any scene runs at the moment (the game opens a stage-4 occasion only then; else everything goes on as before). */
export const momentHasScenes = (moment: Moment) => scenesAt(moment).length > 0;

const byFile = (left: SceneEntry, right: SceneEntry) => {
  const [a, b] = [left.story.storyId, right.story.storyId];
  return a < b ? -1 : a > b ? 1 : left.order - right.order;
};

/** The schedule of a moment: the scenes before the main part, after a main part, and after the main group (IDs, in play order). */
/** (A visit's `after battle` scenes follow its landmark's scene: their part is `scene`; docs/17 stage 2c-2.) */
export type MomentSchedule = { before: string[]; after: string[]; afterPart: Partial<Record<AfterPart | "scene", string[]>> };
export function momentSchedule(moment: Moment): MomentSchedule {
  const own = scenesAt(moment);
  const sided = (sign: 1 | -1) => own.filter((scene) => typeof scene.priority === "number" && Math.sign(scene.priority) === sign)
    .sort((left, right) => (left.priority as number) - (right.priority as number) || byFile(left, right)).map((scene) => scene.id);
  const afterPart: MomentSchedule["afterPart"] = {};
  for (const scene of [...own].sort(byFile)) if (typeof scene.priority === "string") {
    const part = scene.priority.slice("after ".length) as AfterPart;
    (afterPart[part] ??= []).push(scene.id);
  }
  return { before: sided(-1), after: sided(1), afterPart };
}

/**
 * The scenes of a landmark's observation (`# at: observe <landmark>`; docs/17 stage 3a), in play order: by priority (smaller
 * first; any sign: the observation has no main part), the same priority in written order within a place file, then by file name.
 */
export function observeScenes(landmarkId: string): string[] {
  return scenesAt({ kind: "observe", landmarkId })
    .sort((left, right) => (left.priority as number) - (right.priority as number) || byFile(left, right)).map((scene) => scene.id);
}

/** The place a map event happens at (a date's or a finale's), if any. */
export const eventPlace = (cityId: string, eventId: string | null) =>
  eventId === null ? undefined : getCityContent(cityId).travel.events.find((event) => event.id === eventId)?.placeId;

/**
 * A 話 (docs/17 stage 2b): a scene the map starts (a scene without `# at:` and its city's map event of its ID) that has a title. It has
 * the title card as it begins and 「完」 when first done, and 前回までのあらすじ looks back on it (src/features/journey/journey-moments.ts).
 */
export function storyScene(id: string | null | undefined): SceneEntry | undefined {
  const scene = id ? scenes.find((item) => item.id === id) : undefined;
  return scene?.kind === "scene" && !scene.at.length && scene.title && scene.cityId && eventPlace(scene.cityId, scene.id) !== undefined
    ? scene : undefined;
}

/** The city of a date or a finale, if it is one. */
export function eventCity(eventId: string | null): string | undefined {
  if (eventId === null) return undefined;
  return dates.find((date) => date.id === eventId)?.chapterId ?? episodes.find((episode) => episode.id === eventId && episode.kind === "city_finale")?.cityId;
}

/** A running tour's step as a moment (tour stages 2b, 3; the occasion's `tour`). */
export const tourMoment = (tour: { id: string; step: string }): Extract<Moment, { kind: "tour" }> => ({ kind: "tour", tourId: tour.id, stepId: tour.step });

/** The trip moment of a move (walking is `walk`). */
export const tripMoment = (cityId: string, modeId: string, from: string, to: string): Moment =>
  ({ kind: "trip", cityId, modeId: modeId || WALK_MODE_ID, from, to });
