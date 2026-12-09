/**
 * Which authored city Debug's 仮の場面 (and the unit tests' fictional cities)
 * copy. Development and tests only; pure over the content passed in.
 *
 * A city qualifies when it has every required role: a landmark whose quiz scene (landmarkMapScene, without a reasoning
 * quiz) is a map event of the city (docs/17 stage 3c-1: the map event has the scene's ID), the place hosting that map event plus
 * a walk route, and its last map scene and its epilogue (lastMapScene: the scene that clears the city; the copies' last scene
 * opens it by its `# then:`).
 * The optional roles (reasoning quizzes B and C: a landmark whose scene has its reasoning quiz, a normal
 * date) are copied when the city has them and are listed as missing
 * otherwise. Candidates: the sample journey when it is loaded (npm run
 * dev:sample, unit tests), then the available city missing the fewest optional
 * roles (the first in manifest order on a tie).
 */
import type {
  CityContent, DateDefinition, DateDestination, LandmarkDefinition, TourismClue,
} from "../content";
import type { Condition } from "../content/condition-schemas";
import type { SceneEntry } from "../content/scene-schemas";
import type { Journey } from "../content/journey-catalog";
import { isTourOnlyPlace, type TravelEvent, type TravelPlace, type TravelRoute } from "../content/travel-schemas";

/** The development and test journey (scripts/content-layout.ts SAMPLE_JOURNEY_ID). */
export const sampleJourneyId = "sample_trip";

/** The content a template is chosen from (the runtime catalogs, or a test's own). */
export type DebugTemplateContent = {
  journeys: readonly Journey[];
  cityContents: Readonly<Record<string, CityContent>>;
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
  normal: { scene: SceneEntry; landmark: LandmarkDefinition; place: TravelPlace; event: TravelEvent };
  walkRoute: TravelRoute;
  /** The city's last map scene and its epilogue (its scene with `# on_done: clear`; docs/17 stage 2c-3b): lastMapScene. */
  finale: { scene: SceneEntry; epilogue: SceneEntry };
  special_b?: TemplateSpecial;
  special_c?: TemplateSpecial;
  date?: { date: DateDefinition; destination: DateDestination };
  /** Optional roles this city does not have, in the order of optionalTemplateRoles. */
  missing: OptionalTemplateRole[];
  /** For the Debug screen: what the 仮の場面 lack, or "" when nothing is missing. */
  note: string;
};

const requiredRolesJa = "案内とクイズのある観光地の場面（地図の出来事）、その出来事の地点と徒歩の経路、エピローグが後に続く最後の場面";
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

/** The scenes a condition needs done (its `done <scene>` parts, alone or in an `all`). */
export const doneScenesIn = (condition: Condition | undefined): string[] =>
  !condition ? [] : "all" in condition ? condition.all.flatMap(doneScenesIn) : "sceneDone" in condition ? [condition.sceneDone] : [];

/**
 * A landmark's scene (Debug and tests only; docs/17 stage 3c-2: no landmark names it): of the scenes the map starts (no `# at:`) at
 * the landmark's place, the one that opens its observation (`# observe:`), else the first in the map's order.
 */
export function landmarkMapScene(scenes: readonly SceneEntry[], travel: Pick<CityContent["travel"], "places" | "events">, cityId: string,
  landmarkId: string): SceneEntry | undefined {
  const places = new Set(travel.places.filter((place) => place.landmarkIds?.includes(landmarkId)).map((place) => place.id));
  const mapScenes = travel.events.filter((event) => places.has(event.placeId)).flatMap((event) =>
    scenes.find((item) => item.id === event.id && item.kind === "scene" && item.cityId === cityId && !item.at.length) ?? []);
  return mapScenes.find((item) => item.observe === landmarkId) ?? mapScenes[0];
}

/**
 * A city's last map scene (Debug and tests only; docs/17 stage 3c-1: the game tells no city finale apart) and its epilogue (its
 * scene with `# on_done: clear`): the scene the map starts (a scene without `# at:`, a map event of its ID) after which the epilogue
 * opens — the one whose `# then:` (head or choice) opens it, or that a scene opening it runs at (`# at: scene <it>`) or needs done
 * (`# when: done <it>`: the sample's last morning).
 */
export function lastMapScene(scenes: readonly SceneEntry[], events: readonly { id: string }[], cityId: string):
  { scene: SceneEntry; epilogue: SceneEntry } | undefined {
  const epilogue = scenes.find((item) => item.cityId === cityId && item.done.clear);
  if (!epilogue) return undefined;
  const mapScene = (id: string) => scenes.find((item) => item.id === id && item.kind === "scene" && !item.at.length && events.some((event) => event.id === id));
  const opens = (scene: SceneEntry) => [scene.then, ...scene.options.map((option) => option.then)]
    .some((then) => !!then && "scene" in then && then.scene === epilogue.id);
  const scene = scenes.filter((item) => item.cityId === cityId && opens(item))
    .flatMap((item) => [item.id, ...item.at.flatMap((at) => ("scene" in at ? [at.scene] : [])), ...doneScenesIn(item.when)])
    .map(mapScene).find((item) => !!item);
  return scene && { scene, epilogue };
}

function templateOf(content: DebugTemplateContent, journey: Journey, cityId: string): DebugTemplate | undefined {
  const city = content.cityContents[cityId];
  if (!city || city.city.productionStatus !== "complete") return undefined;
  const { travel } = city;
  // A landmark's quiz scene: a map scene (no `# at:`) of the city at its place (landmarkMapScene).
  const sceneOf = (landmark: LandmarkDefinition | undefined) => landmark && landmarkMapScene(content.scenes, travel, cityId, landmark.id);
  const walkRoute = travel.routes.find((item) => item.mode === "walk" && item.fromPlaceId !== item.toPlaceId) ??
    travel.routes.find((item) => item.mode === "walk");
  // The first landmark's quiz scene without a reasoning quiz in the order of the city's map events (the map event has the scene's ID).
  const normal = travel.events.flatMap((event) => {
    const landmark = content.landmarks.find((item) => item.cityId === cityId && sceneOf(item)?.id === event.id);
    const scene = sceneOf(landmark);
    const place = scene && !scene.reasoning ? travel.places.find((item) => item.id === event.placeId) : undefined;
    // A tour-only place (tour stage 2a) is reached only on a tour: the copies need a place the map reaches.
    return scene && landmark && place && !isTourOnlyPlace(place) ? [{ scene, landmark, place, event }] : [];
  })[0];
  // The city's last map scene and its epilogue (however the city reaches it: the copies' last scene opens it).
  const finale = lastMapScene(content.scenes, travel.events, cityId);
  if (!normal || !finale || !walkRoute) return undefined;

  // A landmark whose scene has the reasoning quiz (its map event is the scene: docs/17 stage 2c-2).
  const special = (format: "B" | "C"): TemplateSpecial | undefined => content.landmarks.flatMap((landmark) => {
    if (landmark.cityId !== cityId) return [];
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
