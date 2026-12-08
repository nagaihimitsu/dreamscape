/**
 * Which authored city Debug's 仮の場面 (and the unit tests' fictional cities)
 * copy. Development and tests only; pure over the content passed in.
 *
 * A city qualifies when it has every required role: a normal episode whose
 * landmark (with its guide) holds its quiz scene (the landmark's `scene:`), the place hosting that
 * episode's map event plus a walk route, and a city finale and an epilogue (the scene that clears the city; the copies' finale
 * opens it by its `# then:`).
 * The optional roles (reasoning quizzes B and C: a landmark of no episode whose scene has its reasoning quiz, a normal
 * date) are copied when the city has them and are listed as missing
 * otherwise. Candidates: the sample journey when it is loaded (npm run
 * dev:sample, unit tests), then the available city missing the fewest optional
 * roles (the first in manifest order on a tie).
 */
import type {
  CityContent, DateDefinition, DateDestination, EpisodeDefinition, LandmarkDefinition, TourismClue,
} from "../content";
import type { SceneEntry } from "../content/scene-schemas";
import type { Journey } from "../content/journey-catalog";
import { isTourOnlyPlace, type TravelEvent, type TravelPlace, type TravelRoute } from "../content/travel-schemas";

/** The development and test journey (scripts/content-layout.ts SAMPLE_JOURNEY_ID). */
export const sampleJourneyId = "sample_trip";

/** The content a template is chosen from (the runtime catalogs, or a test's own). */
export type DebugTemplateContent = {
  journeys: readonly Journey[];
  cityContents: Readonly<Record<string, CityContent>>;
  episodes: readonly EpisodeDefinition[];
  landmarks: readonly LandmarkDefinition[];
  tourismClues: readonly TourismClue[];
  scenes: readonly SceneEntry[];
  dates: readonly DateDefinition[];
  dateDestinations: readonly DateDestination[];
};

export type OptionalTemplateRole = "special_b" | "special_c" | "date";
export const optionalTemplateRoles: readonly OptionalTemplateRole[] = ["special_b", "special_c", "date"];
export const optionalTemplateRoleLabels: Record<OptionalTemplateRole, string> = {
  special_b: "推理クイズB（矛盾追及）", special_c: "推理クイズC（証拠連結）", date: "デート",
};

export type TemplateSpecial = { scene: SceneEntry; landmark: LandmarkDefinition };

export type DebugTemplate = {
  journey: Journey;
  city: CityContent;
  normal: { episode: EpisodeDefinition; scene: SceneEntry; landmark: LandmarkDefinition; place: TravelPlace; event: TravelEvent };
  walkRoute: TravelRoute;
  /** The city finale, its scene (`scene:`; docs/17 stage 2c-3a) and the city's epilogue (its scene with `# on_done: clear`; 2c-3b). */
  finale: { episode: EpisodeDefinition; scene: SceneEntry; epilogue: SceneEntry };
  special_b?: TemplateSpecial;
  special_c?: TemplateSpecial;
  date?: { date: DateDefinition; destination: DateDestination };
  /** Optional roles this city does not have, in the order of optionalTemplateRoles. */
  missing: OptionalTemplateRole[];
  /** For the Debug screen: what the 仮の場面 lack, or "" when nothing is missing. */
  note: string;
};

const requiredRolesJa = "案内とクイズのある観光地の通常エピソード、その出来事の地点と徒歩の経路、エピローグのある都市フィナーレ";
export const noTemplateMessage = `仮の場面の元になる都市がありません。公開中の旅行編のどれかに、${requiredRolesJa}を持つ都市が必要です。`;

/**
 * The template city: `cityId` when given (it must have the required roles),
 * else the first qualifying city of the candidates. Throws a message for the person.
 */
export function findDebugTemplate(content: DebugTemplateContent, cityId?: string): DebugTemplate {
  if (cityId !== undefined) {
    const journey = content.journeys.find((item) => item.cities.some((city) => city.id === cityId));
    const template = journey && templateOf(content, journey, cityId);
    if (!template) throw new Error(`都市「${cityId}」は仮の場面の元にできません。元にする都市には、${requiredRolesJa}が必要です。`);
    return template;
  }
  // The sample journey is in the catalogs only on the development server (and in unit tests), never in
  // a production build, where Debug also ships: there both filters were no-ops, so the ID is used only
  // under DEV and stays out of the build (its text is a never-in-dist marker, scripts/dist-guard.ts).
  const sampleId = import.meta.env.DEV ? sampleJourneyId : undefined;
  const sample = content.journeys.filter((journey) => journey.id === sampleId);
  const available = content.journeys.filter((journey) => journey.status === "available" && journey.id !== sampleId);
  // The sample journey first when it is loaded; else, among the available journeys in manifest order, the
  // city missing the fewest optional roles (the title's order of journeys does not choose what Debug copies).
  for (const journey of sample)
    for (const city of journey.cities) {
      const template = templateOf(content, journey, city.id);
      if (template) return template;
    }
  let best: DebugTemplate | undefined;
  for (const journey of available)
    for (const city of journey.cities) {
      const template = templateOf(content, journey, city.id);
      if (template && (!best || template.missing.length < best.missing.length)) best = template;
    }
  if (best) return best;
  throw new Error(noTemplateMessage);
}

function templateOf(content: DebugTemplateContent, journey: Journey, cityId: string): DebugTemplate | undefined {
  const city = content.cityContents[cityId];
  if (!city || city.city.productionStatus !== "complete") return undefined;
  const { travel } = city;
  // A landmark's quiz scene: a map scene (no `# at:`) of the city.
  const sceneOf = (landmark: LandmarkDefinition | undefined) => landmark?.sceneId === undefined ? undefined
    : content.scenes.find((item) => item.id === landmark.sceneId && item.cityId === cityId && item.at.length === 0);
  const walkRoute = travel.routes.find((item) => item.mode === "walk" && item.fromPlaceId !== item.toPlaceId) ??
    travel.routes.find((item) => item.mode === "walk");
  // The first in the order of the city's map events (the episodes' catalog lists them in the order they are written: docs/16 stage 4c-2).
  const normal = travel.events.flatMap((event) => {
    const episode = content.episodes.find((item) => item.id === event.id && item.kind === "episode" && item.cityId === cityId);
    const landmark = episode && content.landmarks.find((item) => item.id === episode.landmarkId && item.cityId === cityId);
    const scene = sceneOf(landmark);
    const place = scene ? travel.places.find((item) => item.id === event.placeId) : undefined;
    // A tour-only place (tour stage 2a) is reached only on a tour: the copies need a place the map reaches.
    return episode && scene && landmark && place && !isTourOnlyPlace(place) ? [{ episode, scene, landmark, place, event }] : [];
  })[0];
  const finale = content.episodes.flatMap((episode) => {
    const scene = episode.kind === "city_finale" && episode.cityId === cityId
      ? content.scenes.find((item) => item.id === episode.sceneId && item.cityId === cityId && item.at.length === 0) : undefined;
    // The city's epilogue: its scene that clears it (`# on_done: clear`), however the city reaches it (the copies' finale opens it).
    const epilogue = content.scenes.find((item) => item.cityId === cityId && item.done.clear);
    return scene && epilogue ? [{ episode, scene, epilogue }] : [];
  })[0];
  if (!normal || !finale || !walkRoute) return undefined;

  // A landmark of no episode whose scene has the reasoning quiz (its map event is the scene: docs/17 stage 2c-2).
  const special = (format: "B" | "C"): TemplateSpecial | undefined => content.landmarks.flatMap((landmark) => {
    if (landmark.cityId !== cityId || content.episodes.some((episode) => episode.landmarkId === landmark.id)) return [];
    const scene = sceneOf(landmark);
    // The reasoning round points at the clues of its own landmark, which the copy renames.
    const ownClues = (ids: readonly string[]) => ids.every((id) => landmark.clueIds.includes(id) &&
      content.tourismClues.some((clue) => clue.id === id && clue.landmarkId === landmark.id));
    const kind = format === "B" ? "contradiction" : "connection";
    return scene?.reasoning?.kind === kind && ownClues(scene.reasoning.caseClueIds) ? [{ scene, landmark }] : [];
  })[0];
  const date = content.dates.flatMap((entry) => {
    const destination = entry.kind === "normal" && travel.events.some((event) => event.id === entry.id && event.category === "date")
      ? content.dateDestinations.find((item) => item.id === entry.destinationId && item.cityId === cityId) : undefined;
    return destination ? [{ date: entry, destination }] : [];
  })[0];

  const roles = { special_b: special("B"), special_c: special("C"), date };
  const missing = optionalTemplateRoles.filter((role) => !roles[role]);
  const note = missing.length
    ? `元にした${city.city.nameJa}に${missing.map((role) => optionalTemplateRoleLabels[role]).join("・")}がないため、仮の場面にもありません。`
    : "";
  return { journey, city, normal, walkRoute, finale, ...roles, missing, note };
}
