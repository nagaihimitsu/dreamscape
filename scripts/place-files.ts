import type { Condition } from "../src/content/condition-schemas";
import { combineWhenUntil, parseConditionText } from "../src/content/condition-text";
import { RELATIONSHIP_AXES } from "../src/content/condition-schemas";
import { type RelationshipDelta, type SceneAt, type SceneConfession, type SceneDone, type SceneKind, type SceneOption, type SceneThen } from "../src/content/scene-schemas";
import { EFFECT_TAG_GONE } from "../src/content/tags";

// The place files and the tags of scenes (the unified event design, stage 3a, 3.1): one Ink file
// holds every scene of a place, each a knot whose head tags (the tag lines right below the knot
// line) say what it is and, for an inserted scene, when it runs. The file starts with
// `INCLUDE modules.ink` and `-> DONE`: nothing runs from its top, the game starts a knot by name.
// content:build reads the heads and every choice's effect tags from the source (statically, so
// a tag inside a branch the walk does not take is read too), blanks the head tags (the line
// numbers stay) and compiles the file with the game's modules.ink.
//
// Light module (no content loading): unit tests use it directly.

export const PLACE_HEAD_TAGS = ["scene", "title", "at", "priority", "when", "until", "repeat", "person", "on_done", "then", "sources", "hint", "observe", "confession"] as const;
export const CHOICE_EFFECT_TAGS = ["requires", "give", "use", "rel", "profile", "memory", "effect", "set", "clue", "outfit", "item", "money", "then", "later", "withhold", "clear"] as const;
/**
 * Kinds a place file may hold (the moments' scenes, a city's arrival and epilogue among them, may be in any place file; a
 * tour's file, `places/<tourId>`, holds the scenes of its steps).
 */
export const PLACE_KINDS: readonly SceneKind[] = ["scene"];
/** The game's include line and the line after it (the file's top runs nothing). */
export const PLACE_TOP = ["INCLUDE modules.ink", "-> DONE"] as const;

type Tag = { key: string; value: string; line: number };
export type PlaceChoice = {
  line: number;
  knot: string;
  optionId?: string;
  /** The effect tags on the tag lines right after the choice. */
  tags: Tag[];
};
export type PlaceKnot = {
  name: string;
  line: number;
  isFunction: boolean;
  head: Tag[];
  stitches: string[];
  labels: string[];
  /** Divert, tunnel and thread targets (`-> x`, `-> x ->`, `<- x`), with their lines. */
  targets: { name: string; line: number }[];
  choices: PlaceChoice[];
  conds: string[];
};
export type PlaceFile = { storyId: string; knots: PlaceKnot[]; source: string };

const KNOT_LINE = /^\s*={2,}\s*(function\s+)?([A-Za-z_][A-Za-z0-9_]*)\s*(?:\([^)]*\))?\s*=*\s*$/u;
const STITCH_LINE = /^\s*=(?!=)\s*([A-Za-z_][A-Za-z0-9_]*)\s*(?:\([^)]*\))?\s*$/u;
const CHOICE_LINE = /^\s*(?:[*+]\s*)+/u;
const TAG_LINE = /^\s*#/u;
const LABEL = /^\s*(?:[*+-]\s*)+\(\s*([A-Za-z_][A-Za-z0-9_]*)\s*\)/u;
const TARGET = /(?:->|<-)\s*([A-Za-z_][A-Za-z0-9_]*(?:\.[A-Za-z_][A-Za-z0-9_]*)*)/gu;

/** The source with comments blanked (line numbers kept): `//` to the end of the line and `/* … *\/` blocks. */
export function withoutComments(source: string): string {
  return source.replace(/\/\*[\s\S]*?\*\//gu, (comment) => comment.replace(/[^\n]/gu, " ")).replace(/\/\/.*$/gmu, "");
}

/** A tag line's tags (`# key: value`, `# later`), in order. */
function tagsOf(line: string, number: number): Tag[] {
  return line.trim().slice(1).split("#").map((part) => part.trim()).filter(Boolean).map((part) => {
    const separator = part.indexOf(":");
    return separator < 0 ? { key: part, value: "", line: number } : { key: part.slice(0, separator).trim(), value: part.slice(separator + 1).trim(), line: number };
  });
}
const isHeadKey = (key: string) => (PLACE_HEAD_TAGS as readonly string[]).includes(key);
const isEffectKey = (key: string) => (CHOICE_EFFECT_TAGS as readonly string[]).includes(key);

/** The texts of `cond("…")` on a line (readSceneConditions checks their form for the whole file). */
function condTexts(line: string): string[] {
  return [...line.matchAll(/\bcond\s*\(\s*"([^"\\]*)"\s*\)/gu)].map((match) => match[1]);
}

/** The knots a story's Ink declares (not its functions), in written order: the scenes' addresses (docs/16 stage 4c-3). */
export function knotNamesOf(source: string): string[] {
  return withoutComments(source).split("\n").flatMap((line) => {
    const knot = KNOT_LINE.exec(line);
    return knot && !knot[1] ? [knot[2]] : [];
  });
}

/**
 * Read a place file: its top, its knots with their heads, choices, targets and conds. Returns the
 * source with the head tags blanked (what content:build compiles); a file with nothing but comments (and registration
 * blocks, blanked before) has no knot. Throws, with the line, for a
 * file that does not start with the two lines, a VAR, a head tag outside a head (`# then:` may
 * also follow a choice), an effect tag on a line that does not follow a choice (A7), and a
 * stitch right after a head.
 */
export function readPlaceFile(storyId: string, raw: string): PlaceFile {
  const lines = raw.split("\n");
  const code = withoutComments(raw).split("\n");
  const at = (index: number) => `line ${index + 1}`;
  const meaningful = code.map((line, index) => ({ line: line.trim(), index })).filter((item) => item.line);
  // A file of registration blocks only (cities/<city>/<city>.ink, journey.ink; docs/16 stage 4c-2): no scene, no top.
  if (!meaningful.length) return { storyId, knots: [], source: raw };
  if (meaningful[0]?.line !== PLACE_TOP[0] || meaningful[1]?.line !== PLACE_TOP[1])
    throw new Error(`A place file starts with the two lines "${PLACE_TOP[0]}" and "${PLACE_TOP[1]}" (the game starts each scene's knot by name; ` +
      `to preview one in Inky, change -> DONE to -> <knot> for a moment)`);
  const variable = code.findIndex((line) => /^\s*VAR\s/u.test(line));
  if (variable >= 0)
    throw new Error(`A place file declares no VAR (${at(variable)}): the game declares every variable it sets in modules.ink`);
  const kept = [...lines];
  const knots: PlaceKnot[] = [];
  let current: PlaceKnot | undefined;
  // The choice whose effect tag lines may follow (until the first other line).
  let openChoice: PlaceChoice | undefined;
  let inHead = false;
  let afterHead = false;
  for (let index = meaningful[1].index + 1; index < code.length; index++) {
    const line = code[index];
    if (!line.trim()) { inHead = false; continue; }
    const knot = KNOT_LINE.exec(line);
    if (knot) {
      current = { name: knot[2], line: index + 1, isFunction: !!knot[1], head: [], stitches: [], labels: [], targets: [], choices: [], conds: [] };
      knots.push(current);
      openChoice = undefined;
      inHead = !knot[1];
      afterHead = false;
      continue;
    }
    if (!current) throw new Error(`Write a place file's scenes in knots (=== name ===) after ${PLACE_TOP[1]} (${at(index)}): ${line.trim()}`);
    if (TAG_LINE.test(line)) {
      const tags = tagsOf(line, index + 1);
      const heads = tags.filter((tag) => isHeadKey(tag.key));
      if (inHead && heads.length) {
        if (heads.length !== tags.length) throw new Error(`Write each head tag on its own line (${at(index)}): ${line.trim()}`);
        for (const tag of tags) {
          if (/[{}]/u.test(tag.value)) throw new Error(`A head tag is plain text, without {…} (${at(index)}): # ${tag.key}: ${tag.value}`);
          // A bare `# scene` heads a scene of no other kind (docs/17 stage 1-2b), a bare `# confession` a confession (stage 4a); every
          // other head tag has a value.
          if (!tag.value && tag.key !== "scene" && tag.key !== "confession") throw new Error(`Empty head tag (${at(index)}): # ${tag.key}:`);
        }
        current.head.push(...heads);
        kept[index] = "";
        afterHead = true;
        continue;
      }
      if (openChoice) {
        for (const tag of tags) if (isEffectKey(tag.key)) openChoice.tags.push(tag);
        continue;
      }
      const misplaced = tags.find((tag) => isHeadKey(tag.key) || isEffectKey(tag.key));
      if (misplaced) {
        if (isHeadKey(misplaced.key) && misplaced.key !== "then")
          throw new Error(`Head tag outside the head (${at(index)}): write # ${misplaced.key}: right below the knot line (=== ${current.name} ===)`);
        if (misplaced.key === "effect") throw new Error(`${EFFECT_TAG_GONE} (${at(index)})`);
        throw new Error(`An effect tag follows a choice (${at(index)}): # ${misplaced.key}${misplaced.value ? `: ${misplaced.value}` : ""} ` +
          `is on an ordinary line of ${current.name}; write it on the line right after a choice, or as # on_done: in the knot's head (A7)`);
      }
      continue;
    }
    inHead = false;
    openChoice = undefined;
    const stitch = STITCH_LINE.exec(line);
    if (stitch) {
      if (afterHead) throw new Error(`A stitch right after the head of ${current.name} (${at(index)}): write the scene's first line before = ${stitch[1]}`);
      current.stitches.push(stitch[1]);
      continue;
    }
    afterHead = false;
    const label = LABEL.exec(line);
    if (label) current.labels.push(label[1]);
    for (const match of line.matchAll(TARGET)) current.targets.push({ name: match[1], line: index + 1 });
    current.conds.push(...condTexts(line).filter((text) => !current!.conds.includes(text)));
    if (CHOICE_LINE.test(line) && !/^\s*-/u.test(line)) {
      const bracket = /\[([^\]]*)\]/u.exec(line)?.[1] ?? "";
      const option = /#\s*option\s*:\s*([^#\]]+)/u.exec(bracket)?.[1].trim();
      if (bracket.includes("#")) for (const tag of tagsOf(`#${bracket.slice(bracket.indexOf("#") + 1)}`, index + 1))
        if (isEffectKey(tag.key)) throw new Error(`Write a choice's effect tags on the line after the choice, not inside [ ] (${at(index)}): # ${tag.key}`);
      openChoice = { line: index + 1, knot: current.name, ...(option ? { optionId: option } : {}), tags: [] };
      current.choices.push(openChoice);
    }
  }
  return { storyId, knots, source: kept.join("\n") };
}

/**
 * The knots of the game's modules.ink a scene may call (a scene's calls, stage 5): `-> quiz(n) ->` (a quiz block's place), `-> reasoning ->`,
 * `-> observe ->` (its `# observe:` landmark's observation; docs/17 stage 3a).
 */
export const MODULE_KNOTS = ["quiz", "reasoning", "observe"] as const;

/** Whether a story file includes the game's modules.ink (a place file does; stage 5). */
export const includesModules = (source: string) => /^\s*INCLUDE\s+modules\.ink\s*$/mu.test(withoutComments(source));

/**
 * Where a target goes from a knot: another knot, inside the knot (its stitch, label, a stitch's label), the end, a knot
 * of modules.ink (a scene's call), or nowhere known.
 */
export function resolveTarget(file: Pick<PlaceFile, "knots">, from: PlaceKnot, target: string): { knot: string } | { module: string } | "inside" | "end" | undefined {
  if (target === "DONE" || target === "END") return "end";
  const [first, second] = target.split(".");
  const knot = file.knots.find((item) => item.name === first);
  if (knot) {
    if (second !== undefined && !knot.stitches.includes(second) && !knot.labels.includes(second)) return undefined;
    return { knot: knot.name };
  }
  if (from.stitches.includes(first) || from.labels.includes(first)) return "inside";
  if (second === undefined && (MODULE_KNOTS as readonly string[]).includes(first)) return { module: first };
  return undefined;
}

/** The modules.ink knots the given knots call (they join a scene's fingerprint: editing modules.ink refuses a save inside it). */
export function moduleCalls(file: Pick<PlaceFile, "knots">, knots: readonly PlaceKnot[]): string[] {
  const called = new Set<string>();
  for (const knot of knots) for (const target of knot.targets) {
    const resolved = resolveTarget(file, knot, target.name);
    if (resolved && typeof resolved === "object" && "module" in resolved) called.add(resolved.module);
  }
  return [...called];
}

/** The knots a knot reaches (itself first), following knot targets; throws for a target that is not a knot, stitch, label or end (A2). */
export function reachableKnots(file: Pick<PlaceFile, "knots" | "storyId">, start: string): PlaceKnot[] {
  const seen: PlaceKnot[] = [];
  const queue = [start];
  while (queue.length) {
    const name = queue.shift()!;
    if (seen.some((item) => item.name === name)) continue;
    const knot = file.knots.find((item) => item.name === name);
    if (!knot) throw new Error(`Unknown knot ${name} in ${file.storyId}`);
    seen.push(knot);
    for (const target of knot.targets) {
      const resolved = resolveTarget(file, knot, target.name);
      if (resolved === undefined)
        throw new Error(`A divert goes to no knot, stitch or label: -> ${target.name} (line ${target.line} of ${knot.name}); ` +
          `write the knot's name (a variable target cannot be followed by the build's scene table and fingerprints, A2)`);
      if (typeof resolved === "object" && "knot" in resolved) queue.push(resolved.knot);
    }
  }
  return seen;
}

const signedInteger = (value: string, what: string): number => {
  if (!/^[+-](?:0|[1-9][0-9]*)$/u.test(value.trim())) throw new Error(`${what} takes a whole number with its sign, like +1 or -300: ${value}`);
  const number = Number(value.trim());
  if (!Number.isSafeInteger(number)) throw new Error(`${what} is too large: ${value}`);
  return number;
};

/** `affection +1, trust -1`: each axis with a signed whole number; the same axis twice adds up. */
export function parseRelationship(value: string, into: RelationshipDelta = {}): RelationshipDelta {
  const result: RelationshipDelta = { ...into };
  for (const part of value.split(",").map((item) => item.trim()).filter(Boolean)) {
    const [axis, amount, ...rest] = part.split(/\s+/u);
    if (!(RELATIONSHIP_AXES as readonly string[]).includes(axis) || amount === undefined || rest.length)
      throw new Error(`# rel: takes ${RELATIONSHIP_AXES.join("|")} with a signed number, like affection +1, trust -1: ${value}`);
    const key = axis as (typeof RELATIONSHIP_AXES)[number];
    result[key] = (result[key] ?? 0) + signedInteger(amount, `# rel: ${axis}`);
  }
  return result;
}

/**
 * `move <place> [by <mode>]`, or a scene's ID (docs/17 stage 2b: on to that scene). `epilogue` is gone (docs/17 stage 2c-3b: the
 * epilogue is a scene; write its ID).
 */
export function parseThen(value: string): SceneThen {
  const words = value.trim().split(/\s+/u);
  if (words.length === 1 && words[0] === "epilogue")
    throw new Error(`# then: epilogue is gone: write # then: <the epilogue's scene> (docs/17 stage 2c-3b): ${value}`);
  if (words[0] === "move" && /^[a-z][a-z0-9_]*$/u.test(words[1] ?? "") && (words.length === 2 || (words.length === 4 && words[2] === "by" && /^[a-z][a-z0-9_]*$/u.test(words[3]))))
    return { move: words[1], ...(words[3] ? { by: words[3] } : {}) };
  if (words.length === 1 && words[0] !== "move" && /^[a-z][a-z0-9_]*$/u.test(words[0])) return { scene: words[0] };
  throw new Error(`# then: takes move <place>, move <place> by <mode> or a scene's ID: ${value}`);
}

const condition = (text: string, tag: string): Condition => {
  try { return parseConditionText(text); }
  catch (error) { throw new Error(`# ${tag}: ${text}: ${error instanceof Error ? error.message : String(error)}`, { cause: error }); }
};
const ident = (value: string, what: string) => {
  if (!/^[a-z][a-z0-9_]*$/u.test(value)) throw new Error(`${what} takes an ID (lowercase letters, digits and _): ${value}`);
  return value;
};

/** The effects of one choice's tags (3.1 「選択肢の札」). */
export function choiceOption(choice: PlaceChoice): SceneOption | undefined {
  const option: SceneOption = { id: choice.optionId ?? "", knot: choice.knot };
  for (const tag of choice.tags) {
    const where = `(line ${tag.line})`;
    switch (tag.key) {
      case "requires": option.requires = [...(option.requires ?? []), condition(tag.value, "requires")]; break;
      case "give": {
        const [item, to, ...rest] = tag.value.split(/\s+/u);
        if (!item || !to || rest.length) throw new Error(`# give: takes <item> <person or heroine> ${where}: ${tag.value}`);
        if (option.give) throw new Error(`One # give: per choice ${where}`);
        option.give = { item: ident(item, "# give:"), to: ident(to, "# give:") };
        break;
      }
      case "use": if (option.use) throw new Error(`One # use: per choice ${where}`); option.use = ident(tag.value, "# use:"); break;
      case "rel": option.rel = parseRelationship(tag.value, option.rel); break;
      case "money": option.money = (option.money ?? 0) + signedInteger(tag.value, `# money: ${where}`); break;
      case "set": option.set = [...(option.set ?? []), ident(tag.value, "# set:")]; break;
      // A clue heard in conversation (2026-11-18): recorded in 手がかり帳 when the choice is chosen.
      case "clue": option.clues = [...(option.clues ?? []), ident(tag.value, "# clue:")]; break;
      // An outfit got with the choice (2026-11-26): bought with its # money:, or given.
      case "outfit": if (option.outfit) throw new Error(`One # outfit: per choice ${where}`); option.outfit = ident(tag.value, "# outfit:"); break;
      // An item got with the choice (2026-11-27): held from then on, as a scene's # on_done: item (an item recorded already stays as it is).
      case "item": option.items = [...(option.items ?? []), ident(tag.value, "# item:")]; break;
      case "memory": option.memory = [...(option.memory ?? []), ident(tag.value, "# memory:")]; break;
      case "profile": if (option.profile) throw new Error(`One # profile: per choice ${where}`); option.profile = ident(tag.value, "# profile:"); break;
      case "effect": throw new Error(`${EFFECT_TAG_GONE} ${where}`);
      case "later": if (tag.value) throw new Error(`# later takes no value ${where}`); option.later = true; break;
      case "withhold": if (tag.value) throw new Error(`# withhold takes no value ${where}`); option.withhold = true; break;
      // The scene's city is cleared with the choice (docs/17 stage 2b).
      case "clear": if (tag.value) throw new Error(`# clear takes no value ${where}`); option.clear = true; break;
      case "then": if (option.then) throw new Error(`One # then: per choice ${where}`); option.then = parseThen(tag.value); break;
    }
  }
  if (option.money === 0) delete option.money;
  const effects = Object.keys(option).filter((key) => !["id", "knot", "translated"].includes(key));
  if (!choice.optionId) {
    if (effects.length) throw new Error(`A choice with effects needs # option: <id> inside its [ ] (line ${choice.line}): the save names it (A6)`);
    return undefined;
  }
  ident(choice.optionId, "# option:");
  return option;
}

/** A head's `# on_done:` lines: what the scene does when it is done (main parts: the first time). */
export function parseDone(values: readonly string[]): SceneDone {
  const done: SceneDone = {};
  for (const value of values) {
    const [part, ...rest] = value.trim().split(/\s+/u);
    const one = () => {
      if (rest.length !== 1) throw new Error(`# on_done: ${part} takes one ID: ${value}`);
      return ident(rest[0], `# on_done: ${part}`);
    };
    if (part === "item") done.items = [...(done.items ?? []), one()];
    else if (part === "use") done.use = [...(done.use ?? []), one()];
    else if (part === "set") done.set = [...(done.set ?? []), one()];
    else if (part === "clue") done.clues = [...(done.clues ?? []), one()];
    else if (part === "rel") done.rel = parseRelationship(rest.join(" "), done.rel);
    else if (part === "money") done.money = (done.money ?? 0) + signedInteger(rest.join(" "), "# on_done: money");
    // docs/17 stage 2b: a count the conditions read (count <name> >= N), and the city cleared.
    else if (part === "count") done.counts = [...(done.counts ?? []), one()];
    else if (part === "clear") {
      if (rest.length) throw new Error(`# on_done: clear takes no value: ${value}`);
      done.clear = true;
    }
    else if (part === "ap" || part === "reward")
      throw new Error(`# on_done: ${part} は使えません。APとその報酬はゲームからなくなりました（2026-11-29）: ${value}`);
    else throw new Error(`Unknown # on_done: ${value} (item, use, set, clue, rel, money, count or clear)`);
  }
  if (done.money === 0) delete done.money;
  return done;
}

/** The moments of 2.3 (stage 4; tour stages 2b and 3 add a tour's steps; the visits went in docs/17 stage 3c-2). */
const AT_FORMS: { pattern: RegExp; read: (match: RegExpExecArray) => SceneAt }[] = [
  { pattern: /^place\s+([a-z][a-z0-9_]*)$/u, read: (match) => ({ place: match[1] }) },
  { pattern: /^depart\s+([a-z][a-z0-9_]*)$/u, read: (match) => ({ depart: match[1] }) },
  { pattern: /^arrive\s+([a-z][a-z0-9_]*)$/u, read: (match) => ({ arrive: match[1] }) },
  { pattern: /^hotel(?:\s+([a-z][a-z0-9_]*))?$/u, read: (match) => ({ hotel: match[1] ?? "any" }) },
  { pattern: /^ticket\s+([a-z][a-z0-9_]*)$/u, read: (match) => ({ ticket: match[1] }) },
  { pattern: /^tour\s+([a-z][a-z0-9_]*)\s+([a-z][a-z0-9_]*)$/u, read: (match) => ({ tour: match[1], step: match[2] }) },
  { pattern: /^shop\s+([a-z][a-z0-9_]*)$/u, read: (match) => ({ shop: match[1] }) },
  { pattern: /^scene\s+([a-z][a-z0-9_]*)$/u, read: (match) => ({ scene: match[1] }) },
  { pattern: /^observe\s+([a-z][a-z0-9_]*)$/u, read: (match) => ({ observe: match[1] }) },
  { pattern: /^trip\s+([a-z][a-z0-9_]*)((?:\s+(?:from|to)\s+[a-z][a-z0-9_]*)*)$/u, read: (match) => {
    const words = match[2].trim().split(/\s+/u).filter(Boolean);
    const at: SceneAt = { trip: match[1] };
    for (let index = 0; index < words.length; index += 2) {
      const key = words[index] as "from" | "to";
      if (key in at) throw new Error(`# at: trip names ${key} once: ${match[0]}`);
      Object.assign(at, { [key]: words[index + 1] });
    }
    return at;
  } },
];

/** One `# at:` value (2.3). */
export function parseAt(value: string): SceneAt {
  // docs/17 stage 2c-3a: the finale is a scene; the scenes around it are at that scene.
  if (/^finale\s/u.test(value.trim())) throw new Error(`# at: finale <city> is gone: write # at: scene <the finale's scene> (docs/17 stage 2c-3a): ${value}`);
  // docs/17 stage 2c-3b: the epilogue is a scene; the scenes around it are at that scene.
  if (/^epilogue\s/u.test(value.trim())) throw new Error(`# at: epilogue <city> is gone: write # at: scene <the epilogue's scene> (docs/17 stage 2c-3b): ${value}`);
  // docs/17 stage 4b: a date is a scene the map starts; the scenes around it are at that scene.
  if (/^date\s/u.test(value.trim()))
    throw new Error(`# at: date は使えません。デートは地図から行く場面なので、そのまわりは # at: scene <デートの場面> と書きます` +
      `（# at: date is gone: write # at: scene <the date's scene>; docs/17 stage 4b）: ${value}`);
  // docs/17 stage 3c-2: a landmark's visit is the scene its map event opens.
  if (/^visit(\s|$)/u.test(value.trim()))
    throw new Error(`# at: visit は使えません。地図の出来事が始める場面のまわりは # at: scene <場面>（地図の出来事と同じID）、その場所の出来事どれでもなら ` +
      `# at: place <場所> と書きます（# at: visit is gone: write # at: scene <scene> or # at: place <place>; docs/17 stage 3c-2）: ${value}`);
  for (const form of AT_FORMS) {
    const match = form.pattern.exec(value.trim());
    if (match) return form.read(match);
  }
  throw new Error(`# at: takes place <place>, depart <city>, ` +
    `arrive <city>, hotel [<place>], trip <mode> [from <place>] [to <place>], ticket <place>, tour <tour> <step>, shop <shop>, scene <scene> ` +
    `or observe <observation>: ${value}`);
}

/** The positions each moment has (2.3): whether it has a positive side. A2: a position the moment lacks stops. */
export function positionProblem(at: SceneAt, priority: number | undefined): string | undefined {
  const kind = Object.keys(at)[0] as string;
  const name = Object.entries(at).map(([key, value]) => `${key} ${value}`).join(" ");
  if (priority !== undefined && priority > 0 && (kind === "trip" || kind === "ticket" || kind === "depart"))
    return `# at: ${name} has no positive priority (A2; the scenes after it are written at the next moment's negative priority: the arrival's, the map event's)`;
  return undefined;
}

/** A knot head, read. */
export type PlaceHead = {
  kind: SceneKind;
  title?: string;
  at: SceneAt[];
  priority?: number;
  when?: Condition;
  whenTexts: string[];
  untilTexts: string[];
  repeat?: "once" | "always";
  people: string[];
  done: SceneDone;
  then?: SceneThen;
  sources?: "none";
  /** `# hint:` (2026-11-13; docs/17 stage 4b-1): a map scene's locked card's words in free time while its map condition does not hold. */
  hint?: string;
  /** `# observe: <observation>` (docs/17 stage 3a): the observation the scene's `-> observe ->` opens. */
  observe?: string;
  /** `# confession` / `# confession: answer` (docs/17 stage 4a): the scene decides the confession. */
  confession?: SceneConfession;
};

/** Read a knot's head tags; throws for a value of the wrong form and for a position its moment lacks (A2, positionProblem). */
export function readHead(knot: PlaceKnot): PlaceHead | undefined {
  if (!knot.head.length) return undefined;
  const values = (key: string) => knot.head.filter((tag) => tag.key === key).map((tag) => tag.value);
  const single = (key: string) => {
    const found = values(key);
    if (found.length > 1) throw new Error(`Write # ${key}: once in the head of ${knot.name}`);
    return found[0];
  };
  const written = single("scene");
  if (written === undefined) throw new Error(`The head of ${knot.name} needs # scene; a knot without a head is a helper knot`);
  if (written === "talk" || written === "encounter")
    throw new Error(`# scene: ${written} is now a bare # scene (${knot.name}; docs/17 stage 1-2b)`);
  if (written === "tour_leg")
    throw new Error(`# scene: tour_leg is now a bare # scene with a negative # priority: (${knot.name}; docs/17 stage 1-3: the scenes before a leg's move run in number order)`);
  if (written === "arrival")
    throw new Error(`# scene: arrival is now a bare # scene with # at: arrive <city> and a positive # priority: (${knot.name}; docs/17 stage 1-3: the city-name logo comes first)`);
  if (written === "guide")
    throw new Error(`# scene: guide is gone (${knot.name}; docs/17 stage 3b): a guide is read in a scene. Make it a plain ` +
      `knot without head tags (its # person: goes to the scene's head) and call it from the scene with -> ${knot.name} ->`);
  // docs/17 stage 4b: a date is a scene the map starts (its map event has the scene's ID).
  if (written === "date")
    throw new Error(`# scene: date は使えません。デートは # scene と書き、# when:・# until:・# hint:・# on_done: count dates などの札で書きます` +
      `（# scene: date is gone: a date is a bare # scene the map starts; docs/17 stage 4b）(${knot.name})`);
  // A bare `# scene` (the game places it at its # at:, or the map starts it).
  if (written !== "") throw new Error(`# scene: ${written} is not available in a place file (write a bare # scene) (${knot.name})`);
  const kind: SceneKind = "scene";
  const at = values("at").map((value) => parseAt(value));
  const priorityText = single("priority");
  let priority: PlaceHead["priority"];
  if (priorityText !== undefined) {
    // docs/17 stage 3a: the observation's scenes are a moment of their own, in number order.
    if (/^after\s+observe$/u.test(priorityText))
      throw new Error(`# priority: after observe is gone: write # at: observe <observation> and a number (# priority: +1, +2, …) (${knot.name}; docs/17 stage 3a)`);
    // docs/17 stage 3b: the guide is in the scene, no part of its own.
    if (/^after\s+guide$/u.test(priorityText))
      throw new Error(`# priority: after guide is gone: the guide is read in the scene; write a negative or a positive number (${knot.name}; docs/17 stage 3b)`);
    // docs/17 stage 3c-2: a landmark's scene is a map scene: the scenes after it are written by a positive number.
    if (/^after\s+battle$/u.test(priorityText))
      throw new Error(`# priority: after battle は使えません。地図の出来事が始める場面のあとは、正の数（# priority: +1）と書きます` +
        `（# priority: after battle is gone: write a positive number; docs/17 stage 3c-2）(${knot.name})`);
    // docs/17 stage 4b: a date is a scene the map starts: the scenes after it are written by a positive number.
    if (/^after\s+date$/u.test(priorityText))
      throw new Error(`# priority: after date は使えません。デートの場面のあとは、# at: scene <デートの場面> と正の数（# priority: +1）で書きます` +
        `（# priority: after date is gone; docs/17 stage 4b）(${knot.name})`);
    if (/^[+-]?[0-9]+$/u.test(priorityText)) {
      priority = Number(priorityText);
      if (priority === 0) throw new Error(`# priority: 0 is the main part itself (${knot.name}); write a negative or a positive number`);
      if (!Number.isSafeInteger(priority)) throw new Error(`# priority: ${priorityText} is too large`);
    } else throw new Error(`# priority: takes a whole number (${knot.name}): ${priorityText}`);
  }
  for (const moment of at) {
    const problem = positionProblem(moment, priority);
    if (problem) throw new Error(`${problem} (${knot.name})`);
  }
  const repeat = single("repeat");
  if (repeat !== undefined && repeat !== "once" && repeat !== "always") throw new Error(`Unknown # repeat: ${repeat} (once or always)`);
  const whenTexts = values("when");
  const untilTexts = values("until");
  const when = combineWhenUntil(whenTexts.map((text) => condition(text, "when")), untilTexts.map((text) => condition(text, "until")));
  const sources = single("sources");
  if (sources !== undefined && sources !== "none") throw new Error(`# sources: takes none (list a scene's sources in scenes/catalog.json): ${sources}`);
  const then = single("then");
  const hint = single("hint");
  const observe = single("observe");
  if (observe !== undefined) {
    ident(observe, "# observe:");
    if (at.some((moment) => "observe" in moment))
      throw new Error(`# observe: and # at: observe in one head (${knot.name}): a scene met from an observation opens none of its own (docs/17 stage 3a)`);
  }
  // `# confession` (a confession) and `# confession: answer` (her answer to a deferral; docs/17 stage 4a): a scene's.
  const confessionText = single("confession");
  let confession: SceneConfession | undefined;
  if (confessionText !== undefined) {
    if (confessionText !== "" && confessionText !== "answer")
      throw new Error(`# confession は、何も付けないか（告白）、answer（彼女の返事）と書きます：${knot.name} の # confession: ${confessionText}` +
        `（# confession, or # confession: answer）。`);
    confession = confessionText === "answer" ? "answer" : "confess";
  }
  // `# hint:` (2026-11-13; a scene's from docs/17 stage 4b-1): the words of the locked card of a scene the map starts.
  if (hint !== undefined && at.length > 0)
    throw new Error(`# hint: は、地図から行く場面（# at: のない # scene）の頭の札です：${knot.name} は # at: のある場面です` +
      `（# hint: is the head tag of a scene the map starts）。`);
  return {
    kind,
    ...(single("title") ? { title: single("title") } : {}),
    at, ...(priority !== undefined ? { priority } : {}),
    ...(when ? { when } : {}), whenTexts, untilTexts,
    ...(repeat ? { repeat } : {}),
    people: values("person").map((value) => ident(value, "# person:")),
    done: parseDone(values("on_done")),
    ...(then ? { then: parseThen(then) } : {}),
    ...(sources ? { sources } : {}),
    ...(hint ? { hint } : {}),
    ...(observe ? { observe } : {}),
    ...(confession ? { confession } : {}),
  };
}

/**
 * The map events that start a scene (docs/17 stage 2b): their ID is a knot whose head says `# scene` and no `# at:`, read from the
 * place files' sources (for the tools that do not build the scene table: journey:readiness), with the observation it opens
 * (`# observe:`) and whether it is a confession scene (`# confession`; docs/17 stage 4a).
 */
export function mapScenes(eventIds: readonly string[], source: (storyId: string) => string | undefined, knotFiles: ReadonlyMap<string, string>):
  { id: string; observe?: string; confession?: boolean; countsDates?: boolean }[] {
  return eventIds.flatMap((eventId) => {
    const storyId = knotFiles.get(eventId);
    const text = storyId === undefined ? undefined : source(storyId);
    if (storyId === undefined || text === undefined) return [];
    try {
      const head = readPlaceFile(storyId, text).knots.find((item) => item.name === eventId)?.head ?? [];
      if (!head.some((tag) => tag.key === "scene" && tag.value === "") || head.some((tag) => tag.key === "at")) return [];
      const observe = head.find((tag) => tag.key === "observe")?.value;
      const confession = head.some((tag) => tag.key === "confession");
      // `# on_done: count dates`: a date the romance stages and the confession count (docs/17 stage 4a).
      const countsDates = !!parseDone(head.filter((tag) => tag.key === "on_done").map((tag) => tag.value)).counts?.includes("dates");
      return [{ id: eventId, ...(observe ? { observe } : {}), ...(confession ? { confession } : {}), ...(countsDates ? { countsDates } : {}) }];
    } catch { return []; }
  });
}
