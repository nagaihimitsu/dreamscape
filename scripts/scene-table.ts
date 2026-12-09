import { requiredLeaves, type Condition } from "../src/content/condition-schemas";
import { fnvHash } from "../src/content/fingerprint";
import { INSERTED_KINDS, type SceneAt, type SceneEntry, type SceneKind, type SceneMain, type SceneOption,
  type SceneReasoningData } from "../src/content/scene-schemas";
import type { SceneQuestion } from "../src/content/schemas";
import { choiceOption, moduleCalls, readHead, reachableKnots, withoutComments, type PlaceFile, type PlaceHead, type PlaceKnot } from "./place-files";
import type { ContentWarning } from "./content-report";

// The scene table of content:build (the unified event design, stage 3a, 3.3): the scenes of the
// place files with their option tables.
// Pure: the caller passes the read place files and the parsed catalogs.

/** Where the catalogs point at a main part: the address (a place file's knot) of each date. */
export type MainAddresses = { address: string; main: SceneMain; cityId: string; title: string; kind: SceneKind }[];

/** The fingerprint of a place-file scene: the file's declarations, the scene's knots and the scene's data (not its head). */
export function placeFingerprint(compiled: string, knots: readonly string[], data: unknown): string {
  const root = (JSON.parse(compiled) as { root: unknown[] }).root;
  const named = root[root.length - 1] as Record<string, unknown>;
  const functions = Object.keys(named).filter((name) => name !== "global decl" && !knots.includes(name) && name === "cond");
  return fnvHash(JSON.stringify([named["global decl"], ...knots.map((knot) => named[knot]), ...functions.map((name) => named[name]), data]));
}

export type PlaceTableInput = {
  file: PlaceFile;
  compiled: string;
  mains: MainAddresses;
  /** The city of each observation (`::: observation`; `# observe:`, `# at: observe`). */
  landmarkCity: (landmarkId: string) => string | undefined;
  /** The city of a transport place (`# at: place <place>`, `hotel <place>`, `ticket <place>`, `trip … from/to <place>`). */
  placeCity?: (placeId: string) => string | undefined;
  /** The city of a date (`# at: date <date>`). */
  dateCity?: (dateId: string) => string | undefined;
  /** Whether a city exists (`# at: epilogue|depart|arrive <city>`). */
  cityExists?: (cityId: string) => boolean;
  /** A tour's step (`# at: tour <tour> <step>`; tour stages 2b, 3): its tour's city and whether it is a leg or an event step. */
  tourStep?: (tourId: string, stepId: string) => { cityId: string; kind: "leg" | "event" } | undefined;
  /** The city of a shop (shop/catalog.json; `# at: shop <shop>`, 2026-11-26). */
  shopCity?: (shopId: string) => string | undefined;
  /**
   * The city whose folder holds the file (`cities/<city>/`; none for the journey's own scenario at its root): the city of
   * its scenes that name none (a bare `hotel`, a trip without places, `scene <scene>`; docs/16_SCENARIO_FORMAT.md).
   */
  folderCityId?: string;
  /**
   * The journey whose own scenario (journey.ink at its content folder's root) holds the file: its scenes that name no city are
   * the journey's, run in every city of it (docs/16_SCENARIO_FORMAT.md, stage 4a-2).
   */
  journeyId?: string;
  /** A scene's quiz (its knot's quiz blocks, with their sources) and its reasoning quiz (the data file's), by its knot (docs/17 stage 2). */
  sceneQuiz?: (knot: string) => { quiz?: SceneQuestion[]; reasoning?: SceneReasoningData };
};

/** A call of the reasoning quiz (modules.ink) and of a quiz (a quiz block, as the build writes it: scripts/quiz-blocks.ts). */
const REASONING_CALL = /->\s*reasoning\s*->/u;
const QUIZ_CALL = /->\s*quiz\s*\(/u;
/** A call of the scene's observation (modules.ink; docs/17 stage 3a). */
const OBSERVE_CALL = /->\s*observe\s*->/u;
/** The lines of a knot's body (comments blanked). */
const knotBody = (file: PlaceFile, item: PlaceKnot, lines = withoutComments(file.source).split("\n")) =>
  lines.slice(item.line, (file.knots.find((other) => other.line > item.line)?.line ?? lines.length + 1) - 1);

/**
 * The scene's observation (docs/17 stage 3a): `# observe: <observation>` in its head and `-> observe ->` in its knot or the helper knots
 * it calls (as many as it likes; the walk checks a path meets one). Stops a call without the head tag and the head tag without a call.
 */
function sceneObservation(file: PlaceFile, reached: readonly PlaceKnot[], head: PlaceHead, label: string, landmarkCity: (id: string) => string | undefined): void {
  const lines = withoutComments(file.source).split("\n");
  const calls = reached.filter((item) => knotBody(file, item, lines).some((line) => OBSERVE_CALL.test(line)));
  if (calls.length && head.observe === undefined)
    throw new Error(`-> observe -> needs # observe: <observation> in the scene's head: ${label} calls it in ${calls.map((item) => item.name).join(", ")} ` +
      "(the head names whose observation it opens; docs/17 stage 3a)");
  if (head.observe === undefined) return;
  if (!calls.length)
    throw new Error(`# observe: ${head.observe} needs -> observe -> in the scene: ${label} never calls it (write -> observe -> where the observation opens; docs/17 stage 3a)`);
  if (!landmarkCity(head.observe)) throw new Error(`Unknown observation in # observe: ${head.observe} (${label}; write its ::: observation block)`);
}
/**
 * The scene's reasoning quiz (docs/17 stage 2): the data file's (`reasoning` of its item) and its stop, `-> reasoning ->`, written
 * once in the scene's own knot; its roundIndex is how many quiz blocks come before it there (the walk checks every path meets it
 * after as many quizzes). Stops a stop without the data, the data without a stop, and a stop elsewhere.
 */
function sceneReasoning(file: PlaceFile, knot: PlaceKnot, reached: readonly PlaceKnot[], data: SceneReasoningData | undefined,
  label: string): (SceneReasoningData & { roundIndex: number }) | undefined {
  const lines = withoutComments(file.source).split("\n");
  const bodyOf = (item: PlaceKnot) => knotBody(file, item, lines);
  const body = bodyOf(knot);
  const stops = body.flatMap((line, index) => REASONING_CALL.test(line) ? [index] : []);
  const elsewhere = reached.find((item) => item !== knot && bodyOf(item).some((line) => REASONING_CALL.test(line)));
  if (elsewhere) throw new Error(`推理クイズの -> reasoning -> は、場面の knot に1つだけ書きます：${label} の手伝いの knot ${elsewhere.name} にあります` +
    "（the reasoning stop is written once, in the scene's own knot）。");
  if (stops.length > 1) throw new Error(`推理クイズの -> reasoning -> は、場面の knot に1つだけ書きます：${label} に${stops.length}つあります。` +
    "選び直しは - (stop) の印と -> stop で戻ります（the reasoning stop is written once）。");
  if (!data && stops.length) throw new Error(`${label} に -> reasoning -> がありますが、データファイルの "scenes" にこの場面の "reasoning"（資料と正解）がありません` +
    "（a reasoning stop needs its case in the data file）。");
  if (!data) return undefined;
  if (!stops.length) throw new Error(`データファイルの "scenes" の ${knot.name} に "reasoning" がありますが、${label} に -> reasoning -> がありません` +
    "（the reasoning's data needs its stop in the scene）。");
  return { ...data, roundIndex: body.slice(0, stops[0]).filter((line) => QUIZ_CALL.test(line)).length };
}

/** Every scene of one place file, with its head read and its options gathered (its knot and the helper knots it calls). */
export function placeScenes(input: PlaceTableInput): { entry: SceneEntry; head: PlaceHead }[] {
  const { file } = input;
  const result: { entry: SceneEntry; head: PlaceHead }[] = [];
  file.knots.forEach((knot, order) => {
    if (knot.isFunction) return;
    const head = readHead(knot);
    if (!head) return;
    const label = `${file.storyId} (${knot.name})`;
    const address = knot.name;
    const reached = reachableKnots(file, knot.name);
    const options: SceneOption[] = [];
    for (const item of reached) for (const choice of item.choices) {
      const option = choiceOption(choice);
      if (!option) continue;
      if (options.some((other) => other.id === option.id))
        throw new Error(`The option ID ${option.id} is written twice in the scene ${label} (with the knots it calls): one ID per choice (the save names it)`);
      options.push(option);
    }
    const inserted = INSERTED_KINDS.includes(head.kind);
    const main = input.mains.find((item) => item.address === address);
    if (inserted) {
      // A scene without # at: (docs/17 stage 2b) is started from the map (a map event of its ID) or by another scene's # then: <scene>
      // (the build checks one of them starts it: scene-links.ts); it has no moment, so no priority either.
      if (!head.at.length && head.priority !== undefined)
        throw new Error(`# priority: は # at: と一緒に書きます：${label} には # at: がありません（地図から行く場面と # then: で続く場面に順はありません）` +
          `（# priority: needs # at:）。`);
      if (head.at.length && head.priority === undefined) throw new Error(`The scene ${label} needs # priority: (-1 or +1)`);
      // A scene met from an observation goes back to it (docs/17 stage 3a): a then: would leave the observation behind.
      if (head.at.some((moment) => "observe" in moment) && (head.then || options.some((option) => option.then)))
        throw new Error(`A scene at # at: observe takes no # then: (${label}): it goes back to the observation it was met from (docs/17 stage 3a)`);
      if (main) throw new Error(`The ${head.kind} ${label} is also the main part ${JSON.stringify(main.main)} of a catalog; a catalog points at a date knot`);
    } else {
      for (const key of ["at", "priority", "repeat"] as const) if (knot.head.some((tag) => tag.key === key))
        throw new Error(`A main part's knot takes no # ${key}: (${label}): the catalog points at it, its order and repetition are the game's (A5)`);
      if (!main) throw new Error(`No catalog points at the ${head.kind} ${label}: write its address ${address} in the catalog (a date's storyId)`);
      if (main.kind !== head.kind) throw new Error(`The catalog points at ${label} as a ${main.kind}, its head says # scene: ${head.kind}`);
      if ((head.whenTexts.length || head.untilTexts.length) && head.kind !== "date")
        throw new Error(`Only a date's knot takes # when: and # until: as its map condition (${label}); ` +
          "a # scene with # at: reads its # when: and # until: when its turn comes instead");
    }
    // An inserted scene's city: its moments' (bare hotel and a trip without places: the city of the file's other scenes, settled below).
    const cities = inserted ? [...new Set(head.at.map((moment) => momentCity(input, moment, label)).filter((city): city is string => !!city))] : [main!.cityId];
    if (cities.length > 1) throw new Error(`The moments of ${label} are in different cities (${cities.join(", ")}); one scene belongs to one city`);
    const cityId: string | undefined = cities[0];
    // The helper knots, then the calls of modules.ink (a scene's -> quiz(n) -> and -> reasoning ->, stage 5).
    const knots = [...reached.map((item) => item.name), ...moduleCalls(file, reached)];
    const conds = [...new Set(reached.flatMap((item) => item.conds))];
    // A scene's quiz and reasoning quiz (docs/17 stage 2): only a `# scene`.
    const extra = input.sceneQuiz?.(knot.name) ?? {};
    if ((extra.quiz || extra.reasoning) && head.kind !== "scene")
      throw new Error(`クイズの欄と推理クイズは、場面（# scene）に書きます：${label} は # scene: ${head.kind} です` +
        `（a quiz block or a reasoning quiz in a ${head.kind}）。`);
    const reasoning = head.kind === "scene" ? sceneReasoning(file, knot, reached, extra.reasoning, label) : undefined;
    sceneObservation(file, reached, head, label, input.landmarkCity);
    if (head.observe !== undefined && cityId !== undefined && input.landmarkCity(head.observe) !== cityId)
      throw new Error(`# observe: ${head.observe} names an observation of another city (${label} is a scene of ${cityId})`);
    const data = { options, done: head.done, people: head.people, kind: head.kind, ...(extra.quiz ? { quiz: extra.quiz } : {}), ...(reasoning ? { reasoning } : {}),
      ...(head.observe ? { observe: head.observe } : {}), ...(head.confession ? { confession: head.confession } : {}) };
    result.push({ head, entry: {
      id: knot.name, kind: head.kind, ...(head.title ? { title: head.title } : main ? { title: main.title } : {}), ...(cityId ? { cityId } : {}),
      story: { storyId: file.storyId, knot: knot.name }, ...(main ? { main: main.main } : {}),
      at: inserted ? head.at : [],
      ...(inserted ? { priority: head.priority } : {}), order,
      repeat: head.repeat ?? "once", people: head.people, ...(head.when && inserted ? { when: head.when } : {}),
      options, done: head.done, ...(head.then ? { then: head.then } : {}), ...(head.sources ? { sources: head.sources } : {}),
      ...(extra.quiz ? { quiz: extra.quiz } : {}), ...(reasoning ? { reasoning } : {}), ...(head.observe ? { observe: head.observe } : {}),
      ...(head.confession ? { confession: head.confession } : {}), ...(head.hint && head.kind === "scene" ? { hint: head.hint } : {}),
      conds, knots, fingerprint: placeFingerprint(input.compiled, knots, data),
    } });
  });
  // A bare `hotel`, a trip without places or `scene <scene>` names no city: the scene is of the city whose folder holds its file; in
  // the journey's own scenario (journey.ink at its folder's root), of the journey: it runs in every city of it, as the scene of
  // the city the party is in (docs/16_SCENARIO_FORMAT.md, stage 4a-2).
  for (const item of result) if (item.entry.cityId === undefined) {
    if (input.folderCityId) {
      item.entry.cityId = input.folderCityId;
      if (item.entry.observe !== undefined && input.landmarkCity(item.entry.observe) !== input.folderCityId)
        throw new Error(`# observe: ${item.entry.observe} names an observation of another city (${file.storyId} (${item.entry.id}) is a scene of ${input.folderCityId})`);
      continue;
    }
    if (!input.journeyId)
      throw new Error(`都市を名指さない場面は、都市のフォルダ（cities/<都市>/）の台本か、旅行編の台本（journey.ink）に書いてください：${file.storyId} の ` +
        `${item.entry.id} は # at: ${item.entry.at.map(momentText).join(", ")} で、どの都市の場面か決まりません（A scene that names no city belongs to the city of its folder）。`);
    if (!item.entry.at.length)
      throw new Error(`# at: のない場面（地図から行く場面・# then: で続く場面）は、都市のフォルダ（cities/<都市>/）の台本に書いてください：` +
        `${file.storyId} の ${item.entry.id}（A scene without # at: belongs to a city's folder）。`);
    if (item.entry.observe)
      throw new Error(`旅行編の場面には # observe: を書けません：${file.storyId} の ${item.entry.id}（観察はどれか1つの都市のものです）` +
        `（A scene of the journey's scenario takes no # observe:）。`);
    // A then: moves within a city or starts its epilogue: a scene of every city has none (it would move or end wherever it ran).
    if (item.entry.then || item.entry.options.some((option) => option.then))
      throw new Error(`旅行編の場面には # then: を書けません：${file.storyId} の ${item.entry.id}（どの都市でも起きる場面なので、移る先や` +
        `エピローグが決まりません。都市を決めて、その都市のフォルダの台本に書いてください）（A scene of the journey's scenario takes no then:）。`);
    item.entry.journeyId = input.journeyId;
  }
  return result;
}

/**
 * The scenes as the checks of a city read them: a scene of the journey's scenario (journey.ink, `journeyId`; docs/16 stage 4a-2)
 * once for each city of its journey, as that city's scene (it runs in every one of them, as the scene of the city the party is
 * in); the others as they are. Only for checks: the game's scene list keeps one entry per scene.
 */
export function scenesByCity<Scene extends Pick<SceneEntry, "cityId" | "journeyId">>(scenes: readonly Scene[],
  journeyCities: (journeyId: string) => readonly string[]): (Scene & { cityId: string })[] {
  return scenes.flatMap((scene) => scene.cityId !== undefined ? [scene as Scene & { cityId: string }]
    : journeyCities(scene.journeyId ?? "").map((cityId) => ({ ...scene, cityId })));
}

/**
 * content:build's notes for scenes written where the placement rule does not put them (docs/16_SCENARIO_FORMAT.md): a scene
 * is written in the folder of the city its head names (`folderCityId`), and only a scene that names no city in the journey's
 * own scenario at the folder's root. Not stopped: where a scene is written never changes when it runs.
 */
export function scenePlacementWarnings(entries: readonly SceneEntry[], file: string, folderCityId: string | undefined): ContentWarning[] {
  return entries.filter((entry) => entry.cityId !== undefined && entry.cityId !== folderCityId).map((entry) => ({ kind: "scene-placement", message: folderCityId
    ? `場面 ${entry.id} は都市 ${entry.cityId} の場面ですが、都市 ${folderCityId} のフォルダの ${file} に書かれています。` +
      `cities/${entry.cityId}/ の台本に移してください（止めません。A scene of another city's folder）。`
    : `場面 ${entry.id} は都市 ${entry.cityId} の場面ですが、旅行編の台本 ${file} に書かれています。cities/${entry.cityId}/ の台本に移してください` +
      "（止めません。旅行編の台本には、どの都市も名指さない場面だけを書きます。A city's scene in the journey's scenario）。" }));
}

/**
 * The city of a moment (null: it names none, a bare `hotel`, a trip without places, `scene <scene>`); throws for an
 * unknown observation, place, date or city (A2).
 */
function momentCity(input: PlaceTableInput, moment: SceneAt, label: string): string | null {
  const known = (city: string | undefined, what: string) => {
    if (!city) throw new Error(`Unknown ${what} in # at: ${Object.entries(moment).map(([key, value]) => `${key} ${value}`).join(" ")} (${label})`);
    return city;
  };
  if ("place" in moment) return known(input.placeCity?.(moment.place), "place");
  if ("ticket" in moment) return known(input.placeCity?.(moment.ticket), "place");
  if ("hotel" in moment) return moment.hotel === "any" ? null : known(input.placeCity?.(moment.hotel), "place");
  if ("date" in moment) return known(input.dateCity?.(moment.date), "date");
  if ("trip" in moment) {
    const cities = [moment.from, moment.to].filter((place): place is string => !!place).map((place) => known(input.placeCity?.(place), "place"));
    if (new Set(cities).size > 1) throw new Error(`# at: trip from and to are places of different cities (${label})`);
    return cities[0] ?? null;
  }
  if ("tour" in moment) return known(input.tourStep?.(moment.tour, moment.step)?.cityId, "tour or tour step");
  if ("shop" in moment) return known(input.shopCity?.(moment.shop), "shop (shop/catalog.json)");
  // Around another scene (docs/17 stage 2b): of the city of the folder (scene-links.ts checks it is that scene's city).
  if ("scene" in moment) return null;
  // An observation (docs/17 stage 3a).
  if ("observe" in moment) return known(input.landmarkCity(moment.observe), "observation");
  const city = "depart" in moment ? moment.depart : moment.arrive;
  return known(input.cityExists?.(city) ? city : undefined, "city");
}

/** The words of a moment, for messages (`scene smp_mihon_main_clock_tower_battle`, `trip walk to mihon_market`). */
export const momentText = (moment: SceneAt) => Object.entries(moment).map(([key, value]) => `${key} ${value}`).join(" ");

/**
 * What the build's checks read of an inserted scene (the conditions' and the progression's: scripts/condition-validation.ts,
 * progression-check.ts): its city or journey, its story, its choices' items and 「また今度」, the item
 * its `# on_done: item` gives and whether it repeats. The game reads the scene table itself (src/domain/encounter.ts).
 */
export type InsertedSceneSummary = {
  id: string; cityId?: string; journeyId?: string; storyId: string; repeatable?: boolean; completionItemId?: string;
  options: { id: string; deferCompletion?: boolean; requiresItemId?: string; giftItemId?: string; consumeItemId?: string }[];
};
/** An inserted scene's head tags as the checks read them: its `# priority:` and `# when:`/`# until:`. */
export type InsertedSceneRule = { sceneId: string; priority?: SceneEntry["priority"]; when?: Condition };

/** An inserted place scene as the build's checks read it (InsertedSceneSummary) and its head tags (InsertedSceneRule). */
export function insertedSceneSummary(entry: SceneEntry): { encounter: InsertedSceneSummary; rule: InsertedSceneRule } {
  const cityId = entry.cityId;
  return {
    encounter: {
      id: entry.id, ...(cityId !== undefined ? { cityId } : { journeyId: entry.journeyId }),
      storyId: entry.story.knot!,
      options: entry.options.map((option) => {
        const spent = option.give?.item ?? option.use;
        return { id: option.id, ...(option.later ? { deferCompletion: true } : {}), ...(spent ? { requiresItemId: spent } : {}),
          ...(option.give ? { giftItemId: option.give.item } : {}), ...(option.use ? { consumeItemId: option.use } : {}) };
      }),
      ...(entry.done.items?.length === 1 ? { completionItemId: entry.done.items[0] } : {}),
      ...(entry.repeat === "always" ? { repeatable: true } : {}),
    },
    rule: { sceneId: entry.id, priority: entry.priority, ...(entry.when ? { when: entry.when } : {}) },
  };
}

/** The references a scene's options and done effects make, checked against the declared content. */
export type SceneReferences = {
  items: ReadonlyMap<string, string>;
  flags: ReadonlySet<string>;
  people: ReadonlySet<string>;
  memories: ReadonlySet<string>;
  profiles: ReadonlySet<string>;
  effects: ReadonlySet<string>;
  /** An item carried through the journey (`"carry": "journey"`) from a city before the scene's: held, given and used there too. */
  carriedInto?: (itemId: string, sceneCityId: string) => boolean;
  /** Whether an item is carried through the journey (`"carry": "journey"`): a journey's scene gives away and uses only such items. */
  carried?: (itemId: string) => boolean;
  /**
   * The clues of tourism/catalog.json (`# clue:`, `# on_done: clue`; 2026-11-18): each clue's journey, and the journey of a city.
   * A scene may give a clue of any city of its own journey (手がかり帳 shows the clues of the city or observation it is opened at).
   */
  clues: ReadonlyMap<string, string | undefined>;
  journeyOfCity: (cityId: string) => string | undefined;
};

/** Stop at an undeclared flag, person, item, memory, profile, effect or clue, at an item of another city (A2, A22) and at a clue of another journey. */
export function checkSceneReferences(scene: SceneEntry, refs: SceneReferences): void {
  const where = `${scene.story.storyId}${scene.story.knot ? ` (${scene.story.knot})` : ""}`;
  // `got`: the scene gives the item (# on_done: item, a choice's # item:), only in its own city; a carried one is held, given and used later too.
  const item = (id: string, what: string, got = false) => {
    const city = refs.items.get(id);
    if (!city) throw new Error(`Unknown item in ${what} of ${where}: ${id} (declare it in encounters/catalog.json items)`);
    // A journey's scene (journey.ink; docs/16 stage 4a-2) runs in every city: an item is got in its own city only, and only an item
    // carried through the journey is held there wherever the scene runs (from its city on).
    if (scene.cityId === undefined) {
      if (got) throw new Error(`旅行編の場面は品物を渡せません：${where} の ${what} が ${id}（${city} の品物）を渡します。品物はその都市で手に入るので、` +
        `この場面は cities/${city}/ の台本に書いてください（A scene of the journey's scenario gives no item）。`);
      if (!refs.carried?.(id) || refs.journeyOfCity(city) !== scene.journeyId)
        throw new Error(`旅行編の場面で贈る・使う品物は、その旅行編の、旅の間持ち歩く品物（"carry": "journey"）だけです：` +
          `${where} の ${what} の ${id} は ${city} の品物です（A scene of the journey's scenario gives away and uses only its journey's carried items）。`);
      return;
    }
    if (city !== scene.cityId && !(!got && refs.carriedInto?.(id, scene.cityId)))
      throw new Error(`An item of another city in ${what} of ${where}: ${id} belongs to ${city}, the scene is in ${scene.cityId} (A22; ` +
        `an item carried through the journey, "carry": "journey", is held, given and used in the journey's later cities)`);
  };
  const flag = (id: string, what: string) => {
    if (!refs.flags.has(id)) throw new Error(`Undeclared flag in ${what} of ${where}: ${id} (declare it in progression/story.json flags)`);
  };
  const clue = (id: string, what: string) => {
    if (!refs.clues.has(id)) throw new Error(`Unknown clue in ${what} of ${where}: ${id} (register it in tourism/catalog.json clues)`);
    const journey = refs.clues.get(id);
    const own = scene.journeyId ?? refs.journeyOfCity(scene.cityId ?? "");
    if (journey !== own)
      throw new Error(`A clue of another journey in ${what} of ${where}: ${id} belongs to ${journey ?? "no journey"}, the scene to ${own ?? "no journey"}`);
  };
  for (const person of scene.people) if (!refs.people.has(person))
    throw new Error(`Undeclared person in # person: of ${where}: ${person} (declare it in progression/story.json people)`);
  for (const option of scene.options) {
    const what = `the choice ${option.id}`;
    if (option.give) {
      item(option.give.item, `${what} (# give:)`);
      if (option.give.to !== "heroine" && !refs.people.has(option.give.to))
        throw new Error(`# give: names no one known in ${where} (${option.id}): ${option.give.to} (heroine, or a person of progression/story.json)`);
    }
    if (option.use) item(option.use, `${what} (# use:)`);
    for (const id of option.items ?? []) item(id, `${what} (# item:)`, true);
    for (const id of option.set ?? []) flag(id, `${what} (# set:)`);
    for (const id of option.clues ?? []) clue(id, `${what} (# clue:)`);
    for (const id of option.memory ?? []) if (!refs.memories.has(id)) throw new Error(`Unknown memory in ${what} of ${where}: ${id}`);
    if (option.profile && !refs.profiles.has(option.profile)) throw new Error(`Unknown reaction profile in ${what} of ${where}: ${option.profile}`);
    if (option.effect && !refs.effects.has(option.effect)) throw new Error(`Unknown effect in ${what} of ${where}: ${option.effect}`);
  }
  for (const id of scene.done.items ?? []) item(id, "# on_done: item", true);
  for (const id of scene.done.use ?? []) item(id, "# on_done: use");
  for (const id of scene.done.set ?? []) flag(id, "# on_done: set");
  for (const id of scene.done.clues ?? []) clue(id, "# on_done: clue");
}

/** The conditions of a scene (its head and its options' `# requires:`), for the condition checks. */
export function sceneConditionsOf(scene: SceneEntry): { field: string; condition: Condition }[] {
  return [
    ...(scene.when ? [{ field: "when", condition: scene.when }] : []),
    ...scene.options.flatMap((option) => (option.requires ?? []).map((condition) => ({ field: `# requires: of ${option.id}`, condition }))),
  ];
}

/** What the then: loop check reads of the journey besides the scenes (3.3 check 10; stage 4). */
export type ThenLoopContext = {
  /** A city's routes: the mode a `then: move` takes (`by`, else walking when a walk route joins the places, else the cheapest; 4.4). */
  routes?: (cityId: string) => readonly { fromPlaceId: string; toPlaceId: string; mode: string; cost: number; minutes: number }[];
  /** Whether a mode of the city is a rental (usable only once rented). Unknown: any other mode may be one. */
  rental?: (cityId: string, modeId: string) => boolean;
  /** Whether the city's departure opens (it has a next city). */
  departs?: (cityId: string) => boolean;
  /** The city's hotel (「休む」 is a trip there). */
  hotel?: (cityId: string) => string | undefined;
  /** The map scenes at the place, and whether each charges admission (its ticket counter opens then). */
  mapScenesAt?: (placeId: string) => readonly { id: string; admission: boolean }[];
};
type Loop = { sure: boolean; stops: boolean; text: string };
type Verdict = "yes" | "maybe" | "no";
const WALK = "walk";

/**
 * Whether a trip scene's head `then: move` makes its trip run it again: each place the trip may leave from is read on its own
 * (the party has not moved: the new trip leaves the same place). The move goes by `by`, else walking when a walk route joins
 * the places, else the cheapest it can use. "yes": from some place it surely goes by the trip's mode for no fare (its free leg
 * is cheaper than every other mode's); "maybe": it may (another mode is as cheap, so what is rented decides, or each round pays a
 * fare until the money runs out).
 */
function tripLoop(context: ThenLoopContext, cityId: string, moment: Extract<SceneAt, { trip: string }>, then: { move: string; by?: string }): Verdict {
  if (!context.routes) return then.by ? (then.by === moment.trip ? "yes" : "no") : "maybe";
  const all = context.routes(cityId);
  const froms = moment.from ? [moment.from] : [...new Set(all.map((route) => route.fromPlaceId))];
  let maybe = false;
  for (const from of froms) {
    // The trip's scene runs there only when a route of its mode leaves the place.
    if (from === then.move || !all.some((route) => route.fromPlaceId === from && route.toPlaceId !== from && route.mode === moment.trip)) continue;
    const legs = all.filter((route) => route.fromPlaceId === from && route.toPlaceId === then.move);
    const usable = then.by ? legs.filter((route) => route.mode === then.by) : legs.some((route) => route.mode === WALK) ? legs.filter((route) => route.mode === WALK) : legs;
    const own = usable.filter((route) => route.mode === moment.trip);
    if (!own.length) continue;
    // Its own mode is usable whenever its scene runs, and planThen takes the cheapest leg, the first listed on a tie (4.4): a free own
    // leg wins unless another free leg is listed before it. That one wins when it is a plain mode (no loop from here); when it is
    // a rental, renting it decides.
    const first = usable.findIndex((route) => route.mode === moment.trip && route.cost === 0);
    if (first >= 0) {
      const before = usable.slice(0, first).filter((route) => route.cost === 0);
      if (!before.length) return "yes";
      if (context.rental && before.some((route) => !context.rental!(cityId, route.mode))) continue;
    }
    maybe = true;
  }
  return maybe ? "maybe" : "no";
}

/**
 * Whether a trip scene runs on the way home of 「休む」 pressed at a place: its `from` allows the place and its mode is a way home there
 * that the player takes. "yes": walking home (a walk home there, and no free plain way home faster than it), or the only way home
 * there for no fare; "maybe": the player may rest by another mode, or that only way home charges a fare (each round pays it until
 * the money runs out); "no": the rest from there never runs it.
 */
function restTripRuns(context: ThenLoopContext, cityId: string, moment: Extract<SceneAt, { trip: string }>, place: string): Verdict {
  if (moment.from && moment.from !== place) return "no";
  const hotel = context.hotel?.(cityId);
  if (place === hotel) return "no";
  if (!context.routes || !hotel) return moment.trip === WALK ? "yes" : "maybe";
  const all = context.routes(cityId);
  // The ways home from there: a route to the hotel, or a ride and a walk to it (their fares and minutes added).
  const ways = all.filter((route) => route.fromPlaceId === place && route.toPlaceId !== place).flatMap((route) => route.toPlaceId === hotel ? [route]
    : route.mode === WALK ? [] : all.filter((walk) => walk.fromPlaceId === route.toPlaceId && walk.toPlaceId === hotel && walk.mode === WALK)
      .map((walk) => ({ ...route, cost: route.cost + walk.cost, minutes: route.minutes + walk.minutes })));
  const own = ways.filter((way) => way.mode === moment.trip);
  if (!own.length) return "no";
  if (moment.trip === WALK) {
    // 「休む」 also offers a faster way home (rule a): a free one of a plain mode is open to every player.
    const walk = Math.min(...own.map((way) => way.minutes));
    return ways.some((way) => way.mode !== WALK && way.cost === 0 && way.minutes < walk && context.rental && !context.rental(cityId, way.mode)) ? "maybe" : "yes";
  }
  if (ways.every((way) => way.mode === moment.trip)) return own.some((way) => way.cost === 0) ? "yes" : "maybe";
  return "maybe";
}

/** The city of a scene with a then: (a journey's scene, which has no city, takes no then:: placeScenes stops it). */
const thenCity = (scene: SceneEntry): string => scene.cityId ?? "";

/**
 * Whether the night of 「休む」 is dropped for good after a scene's `then: move` on the way home: the next 「休む」 leaves from where
 * the move left the party; a scene repeated always that runs on that way home (this one, or another) moves the party on again.
 * Followed from place to place until a place comes again (dropped: "yes" when every link is sure, else "maybe") or no such scene
 * runs there (the night comes: "no").
 */
function restChain(scenes: readonly SceneEntry[], context: ThenLoopContext, scene: SceneEntry, then: { move: string }): Verdict {
  const hotel = context.hotel?.(thenCity(scene));
  const movers = scenes.filter((item) => item.cityId === scene.cityId && item.repeat === "always" && item.then && "move" in item.then &&
    item.then.move !== hotel && item.at.some((at) => "trip" in at && (!at.to || at.to === hotel)));
  const seen = new Set<string>();
  let verdict: Verdict = "yes";
  for (let place = then.move; ;) {
    if (seen.has(place)) return verdict;
    seen.add(place);
    const links = movers.map((item) => {
      const runs = item.at.map((at) => ("trip" in at && (!at.to || at.to === hotel) ? restTripRuns(context, thenCity(item), at, place) : "no" as Verdict));
      const best: Verdict = runs.includes("yes") ? (item.when ? "maybe" : "yes") : runs.includes("maybe") ? "maybe" : "no";
      return { item, best };
    }).filter((link) => link.best !== "no");
    const link = links.find((item) => item.best === "yes") ?? links[0];
    if (!link) return "no";
    if (link.best === "maybe") verdict = "maybe";
    place = (link.item.then as { move: string }).move;
  }
}

/**
 * Whether a moment of a scene runs again after its head's `then: move` to the place (the place's moment, which the move opens
 * (docs/17 stage 3c-2), its ticket counter, or the trip there by the mode the move takes).
 */
function runsAtMoveTarget(scene: SceneEntry, moment: SceneAt, then: { move: string; by?: string }, context: ThenLoopContext): Verdict {
  const placeId = then.move;
  if ("place" in moment) return moment.place === placeId ? "yes" : "no";
  if ("ticket" in moment) return moment.ticket === placeId ? "yes" : "no";
  if (!("trip" in moment) || (moment.to && moment.to !== placeId) || moment.from === placeId) return "no";
  return tripLoop(context, thenCity(scene), moment, then);
}

/**
 * The then: loop a scene repeated always makes with its head (A12, 3.3 check 10), if any: a `then: move` to a place whose moment,
 * ticket counter or trip runs it again; a `then: move` from before a moment's main step the game needs (stage 4: the hotel's night,
 * also on the trip home of 「休む」, a map scene, also at its place and its ticket counter, the departure), which
 * drops that step each time the moment comes.
 */
function thenLoopOf(scenes: readonly SceneEntry[], scene: SceneEntry, context: ThenLoopContext): Loop | undefined {
  const then = scene.then;
  if (!then || scene.repeat !== "always") return undefined;
  const before = typeof scene.priority === "number" && scene.priority < 0;
  // A then: <scene> (docs/17 stage 2b) plays that scene next: each waits for the player's lines, so a chain of them never stalls the game.
  if ("scene" in then) return undefined;
  const verdicts = scene.at.map((moment) => runsAtMoveTarget(scene, moment, then, context));
  const again: Loop | undefined = verdicts.includes("yes") || verdicts.includes("maybe")
    ? { sure: verdicts.includes("yes"), stops: true, text: `${scene.id} moves to ${then.move} by its head's then:, where ${scene.at.map(momentText).join(", ")} ` +
      `runs it again${verdicts.includes("yes") ? "" : " when the move goes by the mode of its trip (walking when a walk route joins them, else the cheapest it can use)"}` } : undefined;
  if (again?.sure) return again;
  const dropped = droppedStep(scenes, scene, then, before, context);
  return dropped?.sure && dropped.stops ? dropped : again ?? dropped;
}

/** A scene before a main step the game needs that always moves elsewhere drops that step each time its moment comes (stage 4). */
function droppedStep(scenes: readonly SceneEntry[], scene: SceneEntry, then: { move: string }, before: boolean, context: ThenLoopContext): Loop | undefined {
  const hotel = context.hotel?.(thenCity(scene));
  const blocked = scene.at.flatMap((moment): { text: string; sure: boolean }[] => {
    if ("hotel" in moment) return before ? [{ text: "the night", sure: true }] : [];
    if ("depart" in moment) return context.departs?.(moment.depart) ?? true ? [{ text: `the departure from ${moment.depart}`, sure: true }] : [];
    // Before a map scene (docs/17 stage 2b), at its place or its ticket counter: the occasion ends at the move, so that scene never comes.
    const mapScenes = "place" in moment ? (before ? context.mapScenesAt?.(moment.place) ?? [] : [])
      : "ticket" in moment ? (context.mapScenesAt?.(moment.ticket) ?? []).filter((item) => item.admission) : [];
    if (mapScenes.length) return mapScenes.map((item) => ({ text: `the scene ${item.id}`, sure: true }));
    if ("scene" in moment) return before ? [{ text: `the scene ${moment.scene}`, sure: true }] : [];
    // The trip home of 「休む」 (to the hotel, or anywhere); a move to the hotel itself gets there (the night comes next time).
    if ("trip" in moment && then.move !== hotel && (!moment.to || moment.to === hotel)) {
      const rest = restChain(scenes, context, scene, then);
      return rest === "no" ? [] : [{ text: "the night (on the way home of 「休む」)", sure: rest === "yes" }];
    }
    return [];
  });
  // Stopped when a step the game needs surely never comes; else a warning (the player may avoid it).
  const stopping = blocked.filter((item) => item.sure);
  const named = stopping.length ? stopping : blocked;
  return blocked.length ? { sure: stopping.length > 0, stops: stopping.length > 0, text: `${scene.id} runs at ` +
    `${scene.at.map(momentText).join(", ")} before ${named.map((item) => item.text).join(", ")} and moves to ${then.move} by its head's then: each time, ` +
    `so ${named.length > 1 ? "they" : "it"} ${stopping.length ? "never" : "may never"} come${named.length > 1 || !stopping.length ? "" : "s"}` } : undefined;
}

/**
 * An unconditional loop of `then:` (A12, 3.3 check 10): a scene repeated always, with no `when`/`until` to stop it, whose head's
 * `then:` always moves on to a moment that runs it again (or drops a main step the game needs; stage 4), so the game cannot go on.
 */
export function thenLoopErrors(scenes: readonly SceneEntry[], context: ThenLoopContext = {}): string[] {
  return scenes.flatMap((scene) => {
    const loop = scene.when ? undefined : thenLoopOf(scenes, scene, context);
    return loop?.sure && loop.stops ? [`An endless then: loop: ${loop.text}, repeated always without # when: or # until: (A12)`] : [];
  });
}

/**
 * A `then:` loop that may not end (3.3 warning; not stopped): the loops of thenLoopErrors with a `# when:`/`# until:` (the loop ends
 * only when it turns false) and a loop that depends on the mode of the move.
 */
export function thenLoopWarnings(scenes: readonly SceneEntry[], context: ThenLoopContext = {}): string[] {
  return scenes.flatMap((scene) => {
    const loop = thenLoopOf(scenes, scene, context);
    if (!loop || (!scene.when && loop.sure && loop.stops)) return [];
    return [scene.when ? `A then: loop left only conditionally: ${loop.text} (repeated always); only its # when: / # until: turning false ends the loop`
      : `A then: loop that may not end: ${loop.text} (repeated always without # when: or # until:)`];
  });
}

/** What the warnings of the stage-4 moments read of the journey: the dates and map scenes at a place. */
export type MomentPlaces = {
  datesAt: (placeId: string) => readonly string[];
  /** The map scenes at the place: a place's scene runs at their moments, as a scene `# at: scene <it>` does. */
  scenesAt: (placeId: string) => readonly string[];
  /** Whether a scene is a map scene played once (no `# repeat: always`; docs/17 stage 3c-1): once done, it never comes again. */
  onceScene?: (sceneId: string) => boolean;
  /** Whether a scene clears its city (a city's epilogue, `# on_done: clear`; docs/17 stage 2c-3b): it comes once. */
  clearScene?: (sceneId: string) => boolean;
};
export type MomentWarning = { kind: "same-priority" | "repeat-without-until" | "later-never-again" | "never-offered"; message: string };

/**
 * The warnings of 2.5 and 2.6 at the moments (stage 4; the map scenes' too, from docs/17 stage 3c-2): inserted scenes of different files that share a priority at one moment (they run in file
 * name order), a scene repeated always without `# until:` (it runs every time its moment comes), 「また今度」 at moments that
 * come only once (the epilogue, an arrival, a departure, after a map scene played once), and a scene before a map scene played once
 * that needs that scene started, seen or done (never offered). Warnings only.
 */
export function momentWarnings(scenes: readonly SceneEntry[], places: MomentPlaces): MomentWarning[] {
  const shown = (priority: SceneEntry["priority"]) => (typeof priority === "number" && priority > 0 ? `+${priority}` : String(priority));
  /** The moments an `at` names here (`place` names the dates and the map scenes there). */
  const keysOf = (scene: SceneEntry, moment: SceneAt): { key: string; from?: string; to?: string }[] => {
    if ("place" in moment)
      return [...places.datesAt(moment.place).map((id) => ({ key: `date ${id}` })), ...places.scenesAt(moment.place).map((id) => ({ key: momentText({ scene: id }) }))];
    if ("hotel" in moment) return [{ key: `hotel ${scene.cityId}` }];
    if ("trip" in moment) return [{ key: `trip ${moment.trip} in ${scene.cityId}`, from: moment.from, to: moment.to }];
    return [{ key: momentText(moment) }];
  };
  // The scenes that run as a moment's turns.
  const inserted = scenes.filter((scene) => INSERTED_KINDS.includes(scene.kind) && scene.priority !== undefined);
  const groups = new Map<string, { scene: SceneEntry; from?: string; to?: string; key: string }[]>();
  for (const scene of inserted) for (const moment of scene.at) for (const item of keysOf(scene, moment)) {
    const group = `${item.key}\u0000${scene.priority}`;
    groups.set(group, [...(groups.get(group) ?? []), { ...item, scene }]);
  }
  // A trip's scenes share it only when their from and to can name the same trip.
  const meets = (a: { from?: string; to?: string }, b: { from?: string; to?: string }) => (!a.from || !b.from || a.from === b.from) && (!a.to || !b.to || a.to === b.to);
  const same = [...groups.values()].flatMap((group): MomentWarning[] => {
    const shared = [...new Map(group.filter((item) => group.some((other) => other.scene.story.storyId !== item.scene.story.storyId && meets(item, other)))
      .map((item) => [item.scene.id, item])).values()];
    const files = [...new Set(shared.map((item) => item.scene.story.storyId))];
    return files.length > 1 ? [{ kind: "same-priority", message: `Scenes share a priority: ${shared.map((item) => item.scene.id).join(", ")} have priority ` +
      `${shown(shared[0].scene.priority)} at ${shared[0].key}; they run in the order of their story files' names (${files.join(", ")})` }] : [];
  });
  // `# until:` becomes a `not` in the scene's when, like a `# when: not …`: either closes the repetition.
  const closes = (condition: Condition | undefined): boolean => !!condition && ("not" in condition || ("all" in condition && condition.all.some(closes)));
  const stageFour = (scene: SceneEntry) => scene.at.filter((moment) => keysOf(scene, moment).length > 0);
  // An observation's scene (`# at: observe`, docs/17 stage 3a) runs at most once in each occasion, as before.
  const observed = (scene: SceneEntry) => scene.at.some((moment) => "observe" in moment);
  const repeated = inserted.filter((scene) => scene.repeat === "always" && !closes(scene.when) && !observed(scene) && stageFour(scene).length)
    .map((scene): MomentWarning => ({ kind: "repeat-without-until", message: `Repeated scene without until: ${scene.id} (# repeat: always) has no # until:, ` +
      `so it runs every time ${stageFour(scene).map(momentText).join(", ")} comes` }));
  const afterMain = (scene: SceneEntry) => typeof scene.priority === "number" && scene.priority > 0;
  const onceScenesAt = (placeId: string) => places.scenesAt(placeId).length > 0 && places.scenesAt(placeId).every((id) => !!places.onceScene?.(id));
  const once = (scene: SceneEntry, moment: SceneAt) => "arrive" in moment || "depart" in moment || "tour" in moment ||
    ("scene" in moment && !!places.clearScene?.(moment.scene)) ||
    ((("scene" in moment && !!places.onceScene?.(moment.scene)) ||
      ("place" in moment && !places.datesAt(moment.place).length && onceScenesAt(moment.place))) &&
      afterMain(scene));
  const later = inserted.flatMap((scene): MomentWarning[] => {
    const option = scene.options.find((item) => item.later);
    return option && scene.at.length && scene.at.every((moment) => once(scene, moment))
      ? [{ kind: "later-never-again", message: `「また今度」 leads to no later moment: ${scene.id} (at ${scene.at.map(momentText).join(", ")}, priority ${shown(scene.priority)}) ` +
        `can be ended with 「また今度」 (option ${option.id}), but that moment comes only once, so it is never met again (add a moment where it can come back)` }]
      : [];
  });
  // A scene only before map scenes played once (`# at: scene <it>`, a negative priority) whose # when: needs such a scene started, seen
  // or done: before that scene's first run it is none of them, and the map never leads to it again (the Milan case of before: an
  // encounter before its landmark's main part that needed its scene done; docs/17 stage 3c-2).
  const ownScene = inserted.flatMap((scene): MomentWarning[] => {
    if (!scene.when || !(typeof scene.priority === "number" && scene.priority < 0) || !scene.at.length) return [];
    const needed = new Set(requiredLeaves(scene.when).flatMap((leaf) => ("sceneDone" in leaf ? [leaf.sceneDone] : "sceneSeen" in leaf ? [leaf.sceneSeen]
      : "sceneStarted" in leaf ? [leaf.sceneStarted] : [])));
    const own = scene.at.flatMap((moment) => ("scene" in moment && needed.has(moment.scene) && places.onceScene?.(moment.scene) ? [moment.scene] : []));
    return own.length && own.length === scene.at.length
      ? [{ kind: "never-offered", message: `Scene never offered: ${scene.id} runs only before ${own.join(", ")} (priority ${shown(scene.priority)}), ` +
        `but its # when: needs ${own.join(", ")} started, seen or done, which comes only with that scene, played once: the map never leads ` +
        `to it again (read another scene's progress, or place it after the scene with a positive # priority:)` }]
      : [];
  });
  return [...later, ...ownScene, ...same, ...repeated];
}

