import { snsImageIdOf } from "../src/content/sns";
import path from "node:path";
import { CATALOG_RULES, classifyContentFile, type FieldTable, type MergedKind } from "./content-layout";
import { localIssuePath } from "./catalog-merge";
import { albumTagsOf } from "./album-images";
import { miniGameArtIdsNamed } from "./minigame-art";
import { miniGameArtIdOf } from "../src/minigames/art";
import { albumImageIdOf } from "../src/content/album-images";
import { voiceTagsOf } from "./voice-files";
import { voiceIdOf } from "../src/content/voice-files";
import { soundIdOf } from "../src/content/sounds";
import { trackIdOf } from "../src/content/music";
import { ambienceIdOf } from "../src/content/ambience";
import { imageReferences, wordUses } from "./content-ownership";
import { CODE_IMAGE_FILES } from "../src/content/code-images";
import { displayPath, journeyFileOf, type ContentSources } from "./content-sources";
import { isObservationOnlyClue } from "../src/content/tourism-schemas";

// What content:build reports besides errors (pure, on the loaded sources):
// warnings about files and IDs that are probably mistakes but do not break
// the game, and what each journey folder provides. content:build prints the
// warnings as counts (details with --verbose) and one line per journey.

export type ContentWarningKind = "sns-reading" | "sns-night" | "unknown-file" | "unused-public-file" | "id-prefix" | "unused-transport-mode" | "tourism-photo" | "portrait"
  | "transit-walk-missing" | "transit-route-unsourced" | "never-offered" | "date-condition-trip"
  | "later-never-again" | "same-priority" | "repeat-without-until" | "data-language"
  | "never-met-again" | "romance-only-city" | "unfindable-clue" | "battle-after-epilogue" | "money-shortfall"
  | "scene-tag" | "recovery-date" | "epilogue-unreachable" | "then-loop" | "earlier-item-start" | "tour-note" | "sound" | "music"
  | "ambience" | "voice-changed" | "glossary" | "opening-movie" | "moment-quiz-landmark" | "moment-quiz-repeat-tags"
  | "english" | "scene-placement";
export type ContentWarning = { kind: ContentWarningKind; message: string };
/** How content:build counts each kind of warning. */
export const CONTENT_WARNING_LABELS: Record<ContentWarningKind, string> = {
  "sns-reading": "SNS post(s) with many comments (4 or more, or 2 or more # timing: later)",
  "sns-night": "SNS post(s), comment(s) or like(s) whose condition never holds at night, when the SNS arrives (time day)",
  "tour-note": "tour note(s) (schedule windows, offer places, sources, then: on a tour day)",
  "scene-tag": "scene tag note(s) (place files and choice tags)",
  "scene-placement": "scene(s) written in another city's folder or in the journey's scenario (docs/16_SCENARIO_FORMAT.md)",
  "recovery-date": "relationship repair date(s) whose repeats cannot rebuild the relationship (not repeatable, or rewardOnlyOnce)",
  "epilogue-unreachable": "city(ies) whose author-started epilogue may never start (then: epilogue out of reach in some or all plays)",
  "then-loop": "then: loop(s) left only when a condition turns false",
  "unknown-file": "unknown file(s) in journey folders",
  "unused-public-file": "unused public file(s)",
  "id-prefix": "ID(s) without the journey prefix",
  "unused-transport-mode": "declared transport mode(s) without routes",
  "tourism-photo": "tourism photo(s) to convert to WebP (npm run images:optimize)",
  "portrait": "portrait(s) served lossless, to make light (npm run images:optimize)",
  "transit-walk-missing": "city(ies) with a transit ledger and direction(s) without a walking route",
  "transit-route-unsourced": "city transport mode(s) with route(s) lacking a game-model estimate or a documented fact",
  "never-offered": "encounter(s) or date(s) whose condition can never be met where it is checked",
  "date-condition-trip": "date condition(s) reading the time, rides or money, which the trip to the date changes",
  "later-never-again": "encounter(s) whose 「また今度」 leads to no later moment",
  "same-priority": "group(s) of encounters sharing a priority at one moment (run in file-name order)",
  "repeat-without-until": "repeated encounter(s) without # until:",
  "data-language": "data field(s) whose text is not in the field's language (Japanese fields, the quizzes' English)",
  "never-met-again": "city(ies) whose finale condition may never be met again (money spent, an item given, a battle or date under not; no other way)",
  "earlier-item-start": "city(ies) whose clear needs an item or a clue only an optional scene of an earlier city gives (a Debug or walk start at that city may lack it)",
  "romance-only-city": "city(ies) that can be cleared only through the romance values",
  "unfindable-clue": "clue(s) that no observation, no scene's # clue: / # on_done: clue and no reasoning quiz's case evidence brings (or a scene's condition reading one)",
  "battle-after-epilogue": "battle(s) that may be left unplayable after the epilogue (the journey moves on after it)",
  "money-shortfall": "journey(s) whose budget may run short for a city's required main parts after the other events (not stopped)",
  "sound": "sound effect note(s) (a journey's sound nothing plays, system sounds missing from the shared list)",
  "music": "music note(s) (a track that no play value or # bgm: plays)",
  "ambience": "ambience note(s) (a journey's ambience track that no play.places value or # ambience: plays)",
  "glossary": "glossary note(s) (旅の図鑑: a term's line over 40 characters, a term no # term: names, a term tagged again where every path has passed its tag, or on a choice)",
  "voice-changed": "recorded line(s) whose text is no longer what their voice says, or not in recorded.json (record again; npm run voice:changes)",
  "moment-quiz-landmark": "moment quiz landmark(s) with a guide or an observation, which never run (no map event opens the visit)",
  "moment-quiz-repeat-tags": "moment quiz(zes) repeated always whose tags apply on the first play only",
  "english": "English version note(s) (English files without a source, English no longer in its source, emphasis left out)",
  "opening-movie": "opening movie note(s) (a movie without credits, or a credit whose licence is not CC BY, CC0 or public domain; scripts/opening-movie.ts)",
};

/**
 * IDs of journey folders that existed before the prefix warning and do not
 * follow the convention (they stay, because saves and other data use them).
 * Add nothing here for new content: give it the prefix instead.
 */
export const UNPREFIXED_ID_EXCEPTIONS: Readonly<Record<string, readonly string[]>> = {
  luang_prabang: ["luang_prabang_hotel_bg"],
};

type Entry = Record<string, unknown>;
const isObject = (value: unknown): value is Entry => typeof value === "object" && value !== null && !Array.isArray(value);
const list = (value: unknown): Entry[] => (Array.isArray(value) ? value.filter(isObject) : []);

/** Warnings of the loaded content: unknown files, unused public files, IDs without the journey prefix, transport modes without routes. */
export function contentWarnings(sources: ContentSources): ContentWarning[] {
  return [...unknownJourneyFiles(sources), ...unusedPublicFiles(sources), ...unprefixedIds(sources), ...unusedTransportModes(sources)];
}

/**
 * Transport modes a manifest declares (`transportModes`) that no route of
 * the journey's cities uses: a leftover or a typo, or routes still to come.
 * The game only shows a mode on its routes, so nothing breaks.
 */
export function unusedTransportModes(sources: ContentSources): ContentWarning[] {
  return sources.manifests.flatMap((manifest): ContentWarning[] => {
    const cityIds = new Set(list(manifest.data.cities).map((city) => city.id));
    const routed = new Set(sources.cities.filter((city) => cityIds.has(city.id))
      .flatMap((city) => list(isObject(city.travel) ? city.travel.routes : undefined).map((route) => route.mode)));
    return list(manifest.data.transportModes).map((mode) => mode.id).filter((id): id is string => typeof id === "string" && !routed.has(id))
      .map((id) => ({ kind: "unused-transport-mode", message: `Transport mode without routes: ${displayPath(sources.root, manifest.file)} ` +
        `declares "${id}" in transportModes, but no route of ${manifest.id}'s cities uses it (add its routes or remove the declaration)` }));
  });
}

/**
 * Files of a journey folder that content:build neither reads nor serves:
 * anything but `.json`/`.ink` data and `public/assets/` (notes `*.md` are fine).
 * They are probably misplaced (e.g. an image outside public/assets/).
 */
export function unknownJourneyFiles(sources: ContentSources): ContentWarning[] {
  const journeys = new Set(sources.manifests.map((manifest) => manifest.id));
  return [...sources.tree.files.keys()].sort().flatMap((treePath): ContentWarning[] => {
    const { journey, relative } = journeyFileOf(sources.tree, treePath) ?? {};
    if (!journey || !journeys.has(journey) || !relative || relative.endsWith(".md") || classifyContentFile(relative, "journey").type !== "other") return [];
    return [{ kind: "unknown-file", message: `Unknown file in a journey folder: ${treePath} (content:build reads only .json and .ink files ` +
      `and serves public/assets/; keep notes as .md, images in public/assets/, other material in journeys/${journey}/authoring/)` }];
  });
}

/**
 * Served files that neither content (tourism images, backgrounds, item
 * icons, character images, title art, city backdrops, the album images a
 * line's `# photo:` or `# recall:` names, the voices a line's `# voice:`
 * names, the sound effects a presentation/sounds.json registers, the tracks
 * a presentation/music.json or presentation/ambience.json registers, every
 * file inside the moving standing picture's folders a pose's `avatar` and
 * `avatarFace` name in presentation/characters.json, which the game reads by
 * the folder; the mini-game pictures a `# minigame:` tag's `art.<slot>` names) nor the
 * game's code (CODE_IMAGE_FILES) refers to: every file of a
 * journey's public/ folder and of the root public/assets/. The rest of the
 * root public/ (browser icons, the web app manifest) is linked from
 * index.html.
 */
export function unusedPublicFiles(sources: ContentSources): ContentWarning[] {
  const used = new Set([...imageReferences(sources).map((image) => path.posix.normalize(image.path)), ...CODE_IMAGE_FILES]);
  const namedAlbumIds = new Set(sources.storyFiles.flatMap((story) => albumTagsOf(story.source).map((tag) => tag.id)));
  // A mini-game picture a `# minigame:` tag names (`art.<slot> <ID>`; minigame-art.ts and the tag reader check the ID).
  const namedMiniGameArtIds = new Set(sources.storyFiles.flatMap((story) => miniGameArtIdsNamed(story.source)));
  // An empty `# voice:` names no file (content:build stops it).
  const namedVoiceIds = new Set(sources.storyFiles.flatMap((story) => voiceTagsOf(story.source).map((tag) => tag.id)).filter(Boolean));
  // A registered sound is played by a line, a transport mode or the game itself (sound-files.ts checks the list and the files).
  const soundCatalog = sources.catalogs["presentation/sounds.json"]?.value;
  const registeredSoundIds = new Set(list(isObject(soundCatalog) ? soundCatalog.sounds : undefined).map((sound) => sound.id)
    .filter((id): id is string => typeof id === "string"));
  // A registered track is played by a play value or a line (music-files.ts checks the list and the files).
  const musicCatalog = sources.catalogs["presentation/music.json"]?.value;
  const registeredTrackIds = new Set(list(isObject(musicCatalog) ? musicCatalog.tracks : undefined).map((track) => track.id)
    .filter((id): id is string => typeof id === "string"));
  // A registered ambience track is played by a place or a line (ambience-files.ts checks the list and the files).
  const ambienceCatalog = sources.catalogs["presentation/ambience.json"]?.value;
  const registeredAmbienceIds = new Set(list(isObject(ambienceCatalog) ? ambienceCatalog.tracks : undefined).map((track) => track.id)
    .filter((id): id is string => typeof id === "string"));
  // A pose's moving standing picture (`avatar`, a folder ending in "/", and `avatarFace`, the face's folder all costumes
  // share, 2026-11-20): the game reads their files by the folder (avatar.json, rig.json, built/; the face's drawings and
  // sprites.json), so every file inside them counts as used (character-assets.ts checks the fields' form).
  const characterCatalog = sources.catalogs["presentation/characters.json"]?.value;
  const avatarFolders = list(isObject(characterCatalog) ? characterCatalog.characters : undefined)
    .flatMap((character) => list(character.costumes)).flatMap((costume) => list(costume.poses)).flatMap((pose) => [pose.avatar, pose.avatarFace])
    .filter((folder): folder is string => typeof folder === "string" && folder.endsWith("/"));
  // An album image or SNS picture a post's # images: names (sns-posts.ts).
  const namedSnsIds = new Set((sources.postFiles ?? []).flatMap((posts) => [...posts.source.matchAll(/#\s*images\s*:\s*([^#\n]*)/gu)]
    .flatMap((match) => match[1].trim().split(/\s+/u))));
  const named = (assetPath: string) => namedAlbumIds.has(albumImageIdOf(assetPath) ?? "") || namedMiniGameArtIds.has(miniGameArtIdOf(assetPath) ?? "") || namedSnsIds.has(albumImageIdOf(assetPath) ?? snsImageIdOf(assetPath) ?? "") || namedVoiceIds.has(voiceIdOf(assetPath) ?? "") ||
    registeredSoundIds.has(soundIdOf(assetPath) ?? "") || registeredTrackIds.has(trackIdOf(assetPath) ?? "") ||
    registeredAmbienceIds.has(ambienceIdOf(assetPath) ?? "") || avatarFolders.some((folder) => assetPath.startsWith(folder));
  const checked = [path.join(sources.root, "public", "assets"), ...sources.layers.filter((layer) => layer.type === "journey")
    .map((layer) => path.join(layer.directory, "public"))].map((directory) => directory + path.sep);
  return [...sources.publicFiles].flatMap(([assetPath, file]): ContentWarning[] =>
    used.has(assetPath) || named(assetPath) || !checked.some((directory) => file.startsWith(directory)) ? []
      : [{ kind: "unused-public-file", message: `Unused public file: ${displayPath(sources.root, file)} (neither content nor the game's code ` +
        `refers to ${assetPath}; it would be published without being used)` }]);
}

/** An ID a journey folder defines, and where. `place` IDs name a location of a city. */
type Definition = { id: string; file: string; where: string; rule: "id" | "place" | "story" };
const ENTRY_IDS: [MergedKind, string, Definition["rule"]][] = [
  ["battles/catalog.json", "battles", "id"],
  ["encounters/catalog.json", "encounters", "id"],
  ["encounters/catalog.json", "items", "id"],
  ["glossary/terms.json", "terms", "id"],
  ["presentation/characters.json", "characters", "id"],
  ["presentation/music.json", "tracks", "id"],
  ["presentation/ambience.json", "tracks", "id"],
  ["presentation/sounds.json", "sounds", "id"],
  ["progression/journey.json", "episodes", "id"],
  ["romance/date_catalog.json", "dates", "id"],
  ["romance/date_destinations.json", "destinations", "place"],
  ["romance/effect_catalog.json", "effects", "id"],
  ["tourism/catalog.json", "assets", "id"],
  ["tourism/catalog.json", "landmarks", "place"],
  ["tourism/catalog.json", "clues", "id"],
];

/** Every ID the loaded content defines, with its file (layer) and position. */
function definitions(sources: ContentSources): Definition[] {
  const show = (file: string) => displayPath(sources.root, file);
  const found: Definition[] = [];
  const add = (id: unknown, file: string, where: string, rule: Definition["rule"] = "id") => {
    if (typeof id === "string") found.push({ id, file, where: `${show(file)} ${where}`, rule });
  };
  // Entries of a concatenated catalog key, each with its file and its position inside that file.
  const entriesOf = (kind: MergedKind, key: string, each: (entry: Entry, file: string, position: string) => void) => {
    const merged = sources.catalogs[kind];
    const entries = isObject(merged?.value) ? merged.value[key] : undefined;
    if (Array.isArray(entries)) entries.forEach((entry, index) => {
      if (isObject(entry)) each(entry, merged!.provenance.items[key][index], `${key}[${String(localIssuePath(merged!.provenance, [key, index])[1])}]`);
    });
  };
  for (const [kind, key, rule] of ENTRY_IDS) entriesOf(kind, key, (entry, file, position) => add(entry.id, file, position, rule));
  entriesOf("encounters/catalog.json", "encounters", (encounter, file, position) => {
    if (isObject(encounter.quiz) && isObject(encounter.quiz.question)) add(encounter.quiz.question.id, file, `${position}.quiz.question`);
  });
  const presentation = sources.catalogs["romance/presentation.json"];
  for (const key of ["backgrounds", "memories"])
    for (const [id, file] of Object.entries(presentation?.provenance.keys[key] ?? {})) add(id, file, key);
  const details = sources.catalogs["learning/details.json"];
  for (const [questionId, detail] of Object.entries(isObject(details?.value) && isObject(details.value.questions) ? details.value.questions : {}))
    list(isObject(detail) ? detail.topics : undefined).forEach((topic, index) =>
      add(topic.id, details!.provenance.keys.questions[questionId], `questions.${questionId}.topics[${index}]`));
  for (const story of sources.storyFiles) found.push({ id: story.id, file: story.file, where: show(story.file), rule: "story" });
  for (const quiz of sources.quizFiles.filter((item) => !item.example && isObject(item.data))) {
    const data = quiz.data as Entry;
    add(data.id, quiz.file, "id");
    list(data.questions).forEach((question, index) => add(question.id, quiz.file, `questions[${index}]`));
  }
  for (const tour of sources.tourFiles) if (isObject(tour.data)) add(tour.data.id, tour.file, "id");
  for (const city of sources.cities) {
    if (!isObject(city.travel)) continue;
    list(city.travel.places).forEach((place, index) => add(place.id, city.file, `travel.places[${index}]`, "place"));
    list(city.travel.events).forEach((event, index) => add(event.id, city.file, `travel.events[${index}]`));
  }
  return found;
}

/**
 * The first ID of the loaded content (a story by its file name) that starts
 * with `<prefix>_`: the ID family a new journey's prefix would join, whether
 * or not that journey declares authoring.eventPrefix (Milano does not).
 */
export function idWithPrefix(sources: ContentSources, prefix: string): { id: string; where: string } | undefined {
  const found = definitions(sources).find((item) => (item.rule === "story" ? item.id.split("/").at(-1)! : item.id).startsWith(`${prefix}_`));
  return found && { id: found.id, where: found.where };
}

/**
 * IDs of journey folders with `authoring.eventPrefix` in their manifest that
 * do not follow the convention of docs/02 (IDs share one namespace across all
 * journeys): an ID starts with `<prefix>_`; a place (landmark, date
 * destination, travel place) starts with one of the journey's city IDs and
 * `_`; a story's file name starts with `<prefix>_` or is a city ID (one story
 * per city, e.g. `arrivals/delhi`). UNPREFIXED_ID_EXCEPTIONS lists the
 * existing exceptions. Journeys without a prefix (Milano) are not checked. With `journeyId`, only that journey's IDs
 * (npm run journey:pack, which stops on them: scripts/journey-pack.ts).
 */
export function unprefixedIds(sources: ContentSources, journeyId?: string): ContentWarning[] {
  const rules = new Map(sources.manifests.flatMap((manifest) => {
    const prefix = isObject(manifest.data.authoring) ? manifest.data.authoring.eventPrefix : undefined;
    if (typeof prefix !== "string" || (journeyId !== undefined && manifest.id !== journeyId)) return [];
    const cities = list(manifest.data.cities).map((city) => city.id).filter((id): id is string => typeof id === "string");
    return [[manifest.directory + path.sep, { journey: manifest.id, prefix, cities }]];
  }));
  const seen = new Set<string>();
  const warnings: ContentWarning[] = [];
  for (const definition of definitions(sources)) {
    const rule = [...rules].find(([directory]) => definition.file.startsWith(directory))?.[1];
    if (!rule || UNPREFIXED_ID_EXCEPTIONS[rule.journey]?.includes(definition.id)) continue;
    const name = definition.rule === "story" ? definition.id.split("/").at(-1)! : definition.id;
    const followed = definition.rule === "place" ? rule.cities.some((city) => name.startsWith(`${city}_`))
      : name.startsWith(`${rule.prefix}_`) || (definition.rule === "story" && rule.cities.includes(name));
    const key = `${rule.journey}\0${definition.rule}\0${definition.id}`;
    if (followed || seen.has(key)) continue;
    seen.add(key);
    const convention = definition.rule === "place"
      ? `places of ${rule.journey} start with one of its city IDs (${rule.cities.map((city) => `${city}_`).join(", ")})`
      : definition.rule === "story"
        ? `story file names of ${rule.journey} start with "${rule.prefix}_" or are a city ID`
        : `IDs of ${rule.journey} start with "${rule.prefix}_", its authoring.eventPrefix`;
    warnings.push({ kind: "id-prefix", message: `ID without the journey prefix: ${definition.where} "${definition.id}" (${convention})` });
  }
  return warnings;
}

/** Words of a word-meanings file that no English text uses. */
export type UnusedWordMeanings = { file: string; words: string[] };

/**
 * Entries of the word meanings (the shared dictionary and journey fragments)
 * that no English text of the content uses (wordUses), per file. They do no
 * harm, so content:build reports them as a count (the list with --verbose)
 * for the authors to decide, not as a warning.
 */
export function unusedWordMeanings(sources: ContentSources): UnusedWordMeanings[] {
  const used = wordUses(sources);
  const byFile = new Map<string, string[]>();
  for (const [word, file] of Object.entries(sources.catalogs["learning/word-meanings.json"]?.provenance.keys.words ?? {}))
    if (!used.has(word)) byFile.set(file, [...(byFile.get(file) ?? []), word]);
  return [...byFile].map(([file, words]) => ({ file: displayPath(sources.root, file), words }));
}

/** What a journey folder provides: its cities, stories, quizzes and served files, and its entries of each catalog. */
export type JourneyContents = { id: string; nameJa?: string; status: unknown; counts: [string, number][] };

/** A short name for the entries of a catalog key: the key (`dates`, `wardrobe cities`), or the file for generic keys. */
function entryLabel(kind: MergedKind, key: string): string {
  // Groups of files, not files: "artworks 1" would read as one image.
  if (kind === "presentation/own-artwork.json") return "own artwork groups";
  // The sound effects and the works they come from (not "sources" alone, which would read as data sources).
  if (kind === "presentation/sounds.json") return key === "sources" ? "sound sources" : "sounds";
  if (kind === "presentation/music.json") return key === "sources" ? "music sources" : "music tracks";
  if (kind === "presentation/ambience.json") return key === "sources" ? "ambience sources" : "ambience tracks";
  // Not "words", the word meanings' label.
  if (kind === "learning/local-words.json") return "local words";
  const name = key === "questions" || key === "entries" ? path.posix.basename(kind, ".json").replaceAll("-", " ") : key;
  return name.replaceAll(".", " ").replace(/([a-z])([A-Z])/gu, "$1 $2").toLowerCase();
}

/** The merged keys of a catalog whose entries come from layers (concatenated arrays and records). */
function entryKeys(table: FieldTable, prefix = ""): string[] {
  return Object.entries(table).flatMap(([key, rule]) => rule.mode === "concat" || rule.mode === "record" ? [`${prefix}${key}`]
    : rule.mode === "nested" ? entryKeys(rule.fields, `${prefix}${key}.`) : []);
}

/**
 * The clues the files `own` accepts provide in the merged tourism catalog: how many are observation-only (no quiz question depends
 * on them, docs/07; not a clue a scene gives, `heard`, nor one of a landmark without an observation, such as a reasoning quiz's case
 * evidence; 2026-11-18) and how many a scene gives (conversation clues: `# clue:`, `# on_done: clue`).
 */
function clueCounts(sources: ContentSources, own: (file: string) => boolean, heard: ReadonlySet<string>): { observationOnly: number; conversation: number } {
  const catalog = sources.catalogs["tourism/catalog.json"];
  const files = catalog?.provenance.items.clues ?? [];
  const value = isObject(catalog?.value) ? catalog.value : undefined;
  const clues = (Array.isArray(value?.clues) ? value.clues : []).filter((clue, index) => own(files[index] ?? "") && isObject(clue)) as Record<string, unknown>[];
  const closed = new Set((Array.isArray(value?.landmarks) ? value.landmarks : [])
    .filter((landmark) => isObject(landmark) && landmark.observation === false).map((landmark) => (landmark as Record<string, unknown>).id));
  return {
    observationOnly: clues.filter((clue) => Array.isArray(clue.relatedQuestionIds) && isObservationOnlyClue({ relatedQuestionIds: clue.relatedQuestionIds }) &&
      !heard.has(String(clue.id)) && !closed.has(clue.landmarkId)).length,
    conversation: clues.filter((clue) => heard.has(String(clue.id))).length,
  };
}

/**
 * What each journey folder provides, in manifest order (zero counts are left
 * out for catalogs). After its clues comes how many of them are observation-only, then how many a scene gives (`heard`: the
 * scenes' `# clue:` and `# on_done: clue`).
 */
export function journeyContents(sources: ContentSources, heard: ReadonlySet<string> = new Set()): JourneyContents[] {
  return sources.manifests.map((manifest): JourneyContents => {
    const own = (file: string) => file.startsWith(manifest.directory + path.sep);
    const counts: [string, number][] = [
      ["cities", sources.cities.filter((city) => city.layer === manifest.id).length],
      ["stories", sources.storyFiles.filter((story) => story.layer === manifest.id).length],
      ["quizzes", sources.quizFiles.filter((quiz) => quiz.layer === manifest.id && !quiz.example).length],
      ["public files", [...sources.publicFiles.values()].filter(own).length],
    ];
    for (const rule of CATALOG_RULES) {
      if (!("fields" in rule)) continue;
      const provenance = sources.catalogs[rule.kind]?.provenance;
      for (const key of entryKeys(rule.fields)) {
        const files = [...(provenance?.items[key] ?? []), ...Object.values(provenance?.keys[key] ?? {})];
        const count = files.filter(own).length;
        if (count) counts.push([entryLabel(rule.kind, key), count]);
        if (rule.kind !== "tourism/catalog.json" || key !== "clues") continue;
        const clues = clueCounts(sources, own, heard);
        if (clues.observationOnly) counts.push(["observation-only clues", clues.observationOnly]);
        if (clues.conversation) counts.push(["conversation clues", clues.conversation]);
      }
    }
    const tours = sources.tourFiles.filter((tour) => tour.layer === manifest.id).length;
    if (tours) counts.push(["tours", tours]);
    return { id: manifest.id, ...(typeof manifest.data.nameJa === "string" ? { nameJa: manifest.data.nameJa } : {}), status: manifest.data.status, counts };
  });
}

/**
 * One line for content:build, headed by the journey's Japanese name and ID (as journey:readiness and
 * journey:transit head theirs), e.g. `Journey ミラノ編（milano） (available): cities 1, stories 14, …; battles 7, …`.
 */
export function formatJourneyContents(contents: JourneyContents): string {
  const [files, entries] = [contents.counts.slice(0, 4), contents.counts.slice(4)];
  const text = (counts: [string, number][]) => counts.map(([label, count]) => `${label} ${count}`).join(", ");
  const name = contents.nameJa ? `${contents.nameJa}（${contents.id}）` : contents.id;
  return `Journey ${name} (${String(contents.status)}): ${text(files)}${entries.length ? `; ${text(entries)}` : ""}`;
}
