import { storyFrom } from "./ink-story";
import type { GeneratedScenes, SceneEntry } from "../src/content/scene-schemas";
import { parseStoryTags, type TagContext } from "../src/content/tags";
import { bindItemReader } from "../src/story/items";
import { bindMemoryReader } from "../src/story/memory";
import { latinNameValues } from "./ink-validation";

// journey:readthrough (the unified event design, stage 3a, 3.3): a tool for reading a journey's
// script, not a build check. For every moment a scene is placed at (stage 4: a map scene, a date, the epilogue, the hotel, a
// trip, an observation…; docs/17 stage 3c-2: no landmark visits): the order table of its moment (the inserted
// scenes before the main part, the main part, those after it) and, for every
// scene in that order, its lines path by path (each choice taken; every cond("…") read false, then
// true; at most `maxPaths` paths a scene), so a reader can follow a play order and find what one
// scene says that another contradicts. Pure: it reads the generated scene list and stories.

export type ReadthroughInput = {
  scenes: GeneratedScenes["scenes"];
  stories: Readonly<Record<string, string>>;
  cityIds: readonly string[];
  /** The map events by place (stage 4: `place <place>` runs at the dates and the map scenes there). */
  events?: readonly MapEvent[];
  context: TagContext;
  maxPaths?: number;
};
/** A map event at a place: the date it is or the scene it starts (docs/17 stages 3c-1, 3c-2). */
export type MapEvent = { placeId: string; dateId?: string; sceneId?: string };

const position = (scene: SceneEntry) =>
  typeof scene.priority === "string" ? scene.priority : typeof scene.priority === "number" ? (scene.priority > 0 ? `+${scene.priority}` : String(scene.priority)) : "0";

/**
 * A scene's lines, path by path (choices labelled), with every cond text false and then true, and for each value of the
 * name in Latin letters the story reads (a stand-in, and "" for a name with none: latinNameValues). A path whose lines
 * are those of one already taken is left out (the "" name read again by a scene that never reads it: its place file's
 * other scenes do), so each path reads once.
 */
export function scenePaths(scene: SceneEntry, compiled: string, context: TagContext, maxPaths: number): string[][] {
  const paths: string[][] = [];
  const taken = new Set<string>();
  for (const latin of latinNameValues(compiled, "（主人公の名前のローマ字）")) for (const value of scene.conds.length ? [false, true] : [false]) {
    const make = () => {
      const story = storyFrom(compiled);
      story.onError = (message) => { throw new Error(message); };
      story.BindExternalFunction("cond", () => value, true);
      bindItemReader(story, {}, []);
      bindMemoryReader(story, [], []);
      return story;
    };
    const first = make();
    for (const [name, text] of Object.entries({ player_name: "（主人公）", player_name_latin: latin, heroine_name: "（ヒロイン）",
      player_address: "（主人公の呼び名）" }))
      if (first.variablesState.GlobalVariableExistsWithName(name)) first.variablesState.$(name, text);
    if (scene.story.knot) first.ChoosePathString(scene.story.knot);
    const walk = (saved: string, lines: string[], depth: number) => {
      if (paths.length >= maxPaths) return;
      const story = make();
      story.state.LoadJson(saved);
      const read = [...lines];
      let speaker = "narrator";
      for (let guard = 0; story.canContinue && guard < 1000; guard++) {
        const text = story.Continue()?.trim() ?? "";
        const tags = parseStoryTags(story.currentTags ?? [], context);
        // A person's line (# speaker: <person ID>) reads as that person's ID.
        speaker = tags.speakerPersonId ?? tags.speaker ?? speaker;
        if (text) read.push(`${speaker === "narrator" ? "" : `${speaker}: `}${text}`);
      }
      if (!story.currentChoices.length || depth > 20) {
        const key = JSON.stringify(read);
        if (!taken.has(key)) { taken.add(key); paths.push(read); }
        return;
      }
      const checkpoint = story.state.ToJson();
      for (const choice of story.currentChoices) {
        const branch = make();
        branch.state.LoadJson(checkpoint);
        branch.ChooseChoiceIndex(choice.index);
        walk(branch.state.ToJson(), [...read, `▶ ${choice.text.trim()}`], depth + 1);
      }
    };
    walk(first.state.ToJson(), [], 0);
  }
  return paths;
}

/** The readthrough of a journey's cities: order tables and every scene's paths, as text lines. */
export function journeyReadthrough(input: ReadthroughInput): string[] {
  const out: string[] = [];
  const max = input.maxPaths ?? 12;
  const events = input.events ?? [];
  // Stage 4: the moments of each city (a map scene, a date, the epilogue, the departure, an arrival, the hotel, a trip, a ticket
  // counter). `place <place>` runs at the dates and the map scenes there: it is listed in their tables.
  for (const cityId of input.cityIds) {
    const moments = new Map<string, SceneEntry[]>();
    for (const scene of input.scenes.filter((item) => item.cityId === cityId)) for (const at of scene.at) {
      const keys = "place" in at ? events.filter((event) => event.placeId === at.place).flatMap((event) =>
        event.dateId ? [`date ${event.dateId}`] : event.sceneId ? [`scene ${event.sceneId}`] : [])
        : [Object.entries(at).map(([name, value]) => `${name} ${value}`).join(" ")];
      for (const key of keys) if (!moments.get(key)?.includes(scene)) moments.set(key, [...(moments.get(key) ?? []), scene]);
    }
    const main: Record<string, string> = { date: "〔デート〕（告白なら「交際開始」の画面）", scene: "〔その場面〕", depart: "〔出発：品物を置いていく → 次の都市〕",
      arrive: "〔ロゴ〕→〔到着の会話〕", hotel: "〔眠る〕", trip: "〔移動〕", ticket: "〔入場〕",
      tour: "〔ツアーの行程：区間は移動の前の場面（番号の順）→ 移動、見学はその場面〕",
      observe: "〔観察の「進む」：場面は番号の順に1つずつ、終わると観察に戻る〕" };
    for (const [key, own] of moments) {
      const rank = (scene: SceneEntry) => (typeof scene.priority === "number" ? scene.priority : 0);
      const order = [...own].sort((left, right) => rank(left) - rank(right) || (left.story.storyId < right.story.storyId ? -1 : left.story.storyId > right.story.storyId ? 1 : left.order - right.order));
      out.push(`${cityId}  ${key}`);
      const show = (scene: SceneEntry) => out.push(`  ${position(scene).padStart(13)}  ${scene.id}  ${scene.kind}` +
        `${scene.when ? `  when: ${JSON.stringify(scene.when)}` : ""}${scene.then ? `  then: ${JSON.stringify(scene.then)}` : ""}${scene.repeat === "always" ? "  repeat: always" : ""}`);
      for (const scene of order.filter((item) => typeof item.priority === "number" && item.priority < 0)) show(scene);
      // A scene the map starts that opens an observation (`# observe:`; docs/17 stage 3a): the scenes met there are in its table.
      const observes = key.startsWith("scene ") ? input.scenes.find((scene) => scene.id === key.slice("scene ".length))?.observe : undefined;
      out.push(`              0  ${main[key.split(" ")[0]] ?? ""}` +
        `${observes ? `（観察：-> observe -> で「進む」まで止まる。そこで起きる場面は observe ${observes} の表）` : ""}`);
      for (const scene of order.filter((item) => item.priority === undefined)) show(scene);
      for (const scene of order.filter((item) => typeof item.priority === "string")) show(scene);
      for (const scene of order.filter((item) => typeof item.priority === "number" && item.priority > 0)) show(scene);
      out.push("");
      for (const scene of order) {
        const compiled = input.stories[scene.story.storyId];
        if (!compiled) continue;
        out.push(`  ── ${scene.id}（${scene.story.knot ?? scene.story.storyId}）`);
        scenePaths(scene, compiled, input.context, max).forEach((path, index) => out.push(`    〔道 ${index + 1}〕`, ...path.map((line) => `      ${line}`)));
        out.push("");
      }
    }
  }
  return out;
}
