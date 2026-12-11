import { scenes } from "../../src/content";
import { encounters } from "../../src/content/encounters";
import type { SceneEntry } from "../../src/content/scene-schemas";

/**
 * A fictional encounter of the test city (src/dev/test-cities.ts installTestCity copies none since docs/17 stage 1-1): Milan's
 * Galleria wish copied, as content:build would list it in the scene table, to a landmark of the test city and met from its
 * observation (`# at: observe`; docs/17 stage 3a). `gives`: an item of the test city its `# on_done: item` gives (registered here too). Returns its removal.
 */
export function addTestCityScene({ gives, ...extra }: Partial<SceneEntry> & { gives?: string } = {}): () => void {
  const source = scenes.find((scene) => scene.id === "mi_milano_galleria_fortune");
  if (!source) throw new Error("Milan's mi_milano_galleria_fortune is not loaded");
  const entry: SceneEntry = { ...structuredClone(source), id: "test_encounter", cityId: "test_city", at: [{ observe: "test_landmark" }],
    priority: 1, repeat: "once", done: gives ? { items: [gives] } : {}, ...extra };
  const item = gives ? { id: gives, cityId: entry.cityId!, nameJa: "試験の品", descriptionJa: "テスト用の品。" } : undefined;
  const list = scenes as SceneEntry[];
  list.push(entry);
  if (item) encounters.items.push(item);
  return () => {
    list.splice(list.indexOf(entry), 1);
    if (item) encounters.items.splice(encounters.items.indexOf(item), 1);
  };
}
