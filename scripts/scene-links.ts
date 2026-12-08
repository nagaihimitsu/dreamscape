import type { SceneEntry } from "../src/content/scene-schemas";

/**
 * The links between scenes of docs/17 stage 2b, checked by content:build: a scene without `# at:` is started from the map (a map
 * event of its ID), by another scene's `# then: <scene>`, by its landmark's visit (a landmark's quiz scene, docs/17 stage 2c-2) or
 * by a city finale's map event (its scene, 2c-3a); a `# then: <scene>` and an `# at: scene <scene>` name such a scene of
 * the same city. Each problem stops the build (a scene nothing starts would never be played; a link to nothing would stall it).
 */
export type SceneLinkInput = {
  scenes: readonly SceneEntry[];
  /** The map events of each city (`travel.events`), by city. */
  mapEvents: ReadonlyMap<string, readonly { id: string }[]>;
  /** The quiz scenes a main event starts: the landmarks' (`scene:`, started by their visits) and the city finales' (by their map events). */
  quizSceneIds?: ReadonlySet<string>;
};

const withoutMoment = (scene: SceneEntry | undefined) => !!scene && scene.kind === "scene" && !scene.at.length;

export function sceneLinkErrors({ scenes, mapEvents, quizSceneIds = new Set() }: SceneLinkInput): string[] {
  const errors: string[] = [];
  const byId = new Map(scenes.map((scene) => [scene.id, scene]));
  const mapCity = new Map([...mapEvents].flatMap(([cityId, events]) => events.map((event) => [event.id, cityId] as const)));
  const thenTargets = new Set<string>();
  for (const scene of scenes) for (const [then, where] of [[scene.then, "頭"], ...scene.options.map((option) => [option.then, `選択肢 ${option.id}`] as const)] as const) {
    if (!then || !("scene" in then)) continue;
    thenTargets.add(then.scene);
    const target = byId.get(then.scene);
    if (!target) errors.push(`# then: ${then.scene} の場面がありません：${scene.id} の${where}（# then: names no scene）。`);
    else if (!withoutMoment(target))
      errors.push(`# then: で続ける場面には # at: を書きません：${scene.id} の${where}が ${then.scene} へ続きますが、${then.scene} は` +
        `${target.kind === "scene" ? " # at: のある場面" : `# scene: ${target.kind}`}です（a # then: <scene> goes on to a scene without # at:）。`);
    else if (target.cityId !== scene.cityId)
      errors.push(`# then: で続ける場面は同じ都市の場面です：${scene.id}（${scene.cityId ?? "旅行編"}）の${where}が ${then.scene}（${target.cityId}）へ続きます` +
        "（a # then: <scene> stays in its city）。");
  }
  for (const scene of scenes) {
    for (const moment of scene.at) {
      if (!("scene" in moment)) continue;
      const target = byId.get(moment.scene);
      if (!withoutMoment(target))
        errors.push(`# at: scene ${moment.scene} は、地図から行く場面か # then: で続く場面（# at: のない場面）を名指します：${scene.id}` +
          `${target ? "" : `（${moment.scene} の場面がありません）`}（# at: scene names a scene without # at:）。`);
      else if (target!.cityId !== scene.cityId)
        errors.push(`# at: scene ${moment.scene} は同じ都市の場面を名指します：${scene.id}（${scene.cityId}）、${moment.scene}（${target!.cityId}）` +
          "（# at: scene names a scene of its own city）。");
    }
    if (!withoutMoment(scene)) continue;
    const city = mapCity.get(scene.id);
    if (city !== undefined && city !== scene.cityId)
      errors.push(`地図の出来事 ${scene.id} は都市 ${city} の地図にありますが、場面は都市 ${scene.cityId} の場面です（a map scene is on its own city's map）。`);
    if (city === undefined && !thenTargets.has(scene.id) && !quizSceneIds.has(scene.id))
      errors.push(`場面 ${scene.id} には # at: がなく、地図の出来事（データファイルの travel の events に同じID）も、ほかの場面の # then: ${scene.id} もありません。` +
        "このままでは始まりません（a scene without # at: is started from the map or by a # then: <scene>）。");
  }
  // A map event of a scene that runs at a moment: it would start it twice over.
  for (const [eventId] of mapCity) {
    const scene = byId.get(eventId);
    if (scene && scene.kind === "scene" && scene.at.length)
      errors.push(`地図の出来事 ${eventId} の場面には # at: を書けません（地図から行く場面は、行ったときに始まります）。# at: を消してください` +
        "（a map scene takes no # at:）。");
  }
  return errors;
}
