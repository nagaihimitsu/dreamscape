/**
 * What the writer's tools call the scenes a city's map starts (Debug, the tests, balance:report, journey:readiness; pure over
 * the content passed in). The game tells none of them apart: a map event is one kind (docs/17 stage 5), and these names are
 * read from the scenes' shape only — a landmark's scene, the city's last map scene, the dates.
 */
import type { Condition } from "./condition-schemas";
import type { SceneEntry } from "./scene-schemas";
import type { TravelCatalog } from "./travel-schemas";

/** The scenes a condition needs done (its `done <scene>` parts, alone or in an `all`). */
export const doneScenesIn = (condition: Condition | undefined): string[] =>
  !condition ? [] : "all" in condition ? condition.all.flatMap(doneScenesIn) : "sceneDone" in condition ? [condition.sceneDone] : [];

/**
 * A landmark's scene (docs/17 stage 3c-2: no landmark names it): of the scenes the map starts (no `# at:`) at the landmark's
 * place, the one that opens its observation (`# observe:`), else the first in the map's order.
 */
export function landmarkMapScene(scenes: readonly SceneEntry[], travel: Pick<TravelCatalog, "places" | "events">, cityId: string,
  landmarkId: string): SceneEntry | undefined {
  const places = new Set(travel.places.filter((place) => place.landmarkIds?.includes(landmarkId)).map((place) => place.id));
  const mapScenes = travel.events.filter((event) => places.has(event.placeId)).flatMap((event) =>
    scenes.find((item) => item.id === event.id && item.kind === "scene" && item.cityId === cityId && !item.at.length) ?? []);
  return mapScenes.find((item) => item.observe === landmarkId) ?? mapScenes[0];
}

/**
 * A city's last map scene (docs/17 stage 3c-1: the game tells no city finale apart) and its epilogue (its scene with
 * `# on_done: clear`): the scene the map starts (a scene without `# at:`, a map event of its ID) after which the epilogue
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

/**
 * The dates of a city's map, in the map's order: the scenes its map events start (a scene without `# at:` of the event's ID)
 * that are neither a landmark's scene (landmarkMapScene) nor its last map scene (lastMapScene). Before docs/17 stage 5 a map
 * event said so itself (`category: "date"`); the same scenes, but for the sample's walk round the square (a scene of its own).
 */
export function dateMapSceneIds(scenes: readonly SceneEntry[], travel: Pick<TravelCatalog, "places" | "events">,
  landmarks: readonly { id: string; cityId: string }[], cityId: string): string[] {
  const named = new Set(landmarks.filter((landmark) => landmark.cityId === cityId)
    .flatMap((landmark) => landmarkMapScene(scenes, travel, cityId, landmark.id)?.id ?? []));
  const last = lastMapScene(scenes, travel.events, cityId)?.scene.id;
  if (last) named.add(last);
  return travel.events.filter((event) => !named.has(event.id) &&
    scenes.some((scene) => scene.id === event.id && scene.kind === "scene" && scene.cityId === cityId && !scene.at.length)).map((event) => event.id);
}
