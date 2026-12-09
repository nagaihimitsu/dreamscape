// Registration blocks (docs/16 stage 4c-2): a catalog entry written in the scenario, near its scene, as a
// `::: <kind> <id>` block. The build reads the blocks out of the Ink (scripts/quiz-blocks.ts readScenarioBlocks leaves blank
// lines in their place) and makes them catalog entries; an entry may also be in a data file under the same ID, with the
// fields the block does not write (the numbers and records: sources, regions, English names…). The two make one entry;
// a field written in both places stops the build.
//
//   ::: observation cairo_citadel
//   name: シタデルとムハンマド・アリー・モスク
//   description: 丘の上の城塞と、オスマン朝風のモスク。
//   image_asset: eg_img_cairo_citadel
//   clues: eg_obs_cairo_citadel_clock eg_obs_cairo_citadel_gate
//   :::
//
// A field's name is its JSON key without `Ja` and `Id` (`Ids` becomes `s`), in lower case with `_`
// (`nameJa` → `name`, `clueIds` → `clues`), unless the field names itself (a clue's `observation:`, its `landmarkId`). What the
// place tells is not written: the city of a block in a city's folder (`cityId`, a date's `chapterId`), and the story of a date:
// the knot right below the block (only blank lines, comments and other blocks between) with the matching `# scene:`. An
// observation (docs/17 stage 3c-2; the catalog's `landmarks`) is opened by the scenes that name it (`# observe:`): its block
// names no scene.

import { isDeepStrictEqual } from "node:util";
import { combineWhenUntil, conditionText, parseConditionText } from "../src/content/condition-text";
import type { Condition } from "../src/content/condition-schemas";

/**
 * How a field is written. text: one line. texts: one line per text, the name repeated (one line with nothing after the
 * name: an empty list). ids: one line, the IDs apart by
 * spaces (nothing after the name: an empty list). number, boolean (`true`・`false`). when: one condition per line, all
 * of them hold (as a knot's `# when:`). until: one condition per line, any of them ends it (as `# until:`).
 */
export type BlockFieldType = "text" | "texts" | "ids" | "number" | "boolean" | "when" | "until";

type FieldSpec = {
  readonly key: string;
  readonly type: BlockFieldType;
  /** The field's name in a block when it is not the one its key gives (blockFieldName). */
  readonly name?: string;
  /** The value a block entry gets when neither the block nor the data file writes the field. */
  readonly absent?: null | readonly [];
};

export type RegistrationKind = {
  /** The block's kind: `::: <name> <id>`. */
  readonly name: string;
  readonly catalog: string;
  /** The catalog's list (or record, `record`) the entries are in. */
  readonly list: string;
  /** The entries are an object by ID, without an `id` key (romance/presentation.json's memories). */
  readonly record?: true;
  /** The key the block's ID is (default `id`). */
  readonly idKey?: string;
  /** The key a block in a city's folder gets the city in. */
  readonly cityKey?: string;
  /** The key the knot right below the block is, when that knot is this `# scene:`. */
  readonly scene?: { readonly key: string; readonly kind: string };
  /** The fields a block may write, in the entry's key order. */
  readonly fields: readonly FieldSpec[];
  /** The entry's other keys (written in the data file), in key order: an entry is put together in this order. */
  readonly dataKeys: readonly string[];
};

const t = (key: string): FieldSpec => ({ key, type: "text" });
const f = (key: string, type: BlockFieldType, absent?: null | readonly []): FieldSpec => ({ key, type, ...(absent !== undefined ? { absent } : {}) });

export const REGISTRATION_KINDS: readonly RegistrationKind[] = [
  {
    // An observation (docs/17 stage 3c-2; the landmark of before): its catalog list keeps its name (`landmarks`).
    name: "observation", catalog: "tourism/catalog.json", list: "landmarks", cityKey: "cityId",
    fields: [t("cityId"), t("nameJa"), t("descriptionJa"), t("imageAssetId"), f("clueIds", "ids")],
    dataKeys: ["nameEn", "observationImageAssetIds"],
  },
  {
    name: "clue", catalog: "tourism/catalog.json", list: "clues",
    fields: [{ key: "landmarkId", type: "text", name: "observation" }, t("kind"), t("imageAssetId"), t("titleJa"), t("descriptionJa")],
    dataKeys: ["factId", "relatedQuestionIds", "region", "sources"],
  },
  {
    name: "person", catalog: "progression/story.json", list: "people", cityKey: "cityId",
    fields: [t("cityId"), t("nameJa"), t("characterId"), t("callJa"), t("titleJa"), t("descriptionJa"), t("quoteJa")],
    dataKeys: ["sns"],
  },
  { name: "flag", catalog: "progression/story.json", list: "flags", fields: [t("noteJa")], dataKeys: [] },
  {
    name: "date", catalog: "romance/date_catalog.json", list: "dates", cityKey: "chapterId", scene: { key: "storyId", kind: "date" },
    fields: [t("kind"), t("chapterId"), t("titleJa"), t("descriptionJa"), t("clearTitleJa"), t("clearDescriptionJa"), f("minRomanceStage", "number"),
      t("storyId"), f("when", "when"), f("until", "until"), t("hintJa"), t("destinationId"), f("rewardOnlyOnce", "boolean"), t("backgroundId"),
      f("minAffection", "number"), f("repeatable", "boolean"), f("recovery", "boolean"), f("needsDeferred", "boolean"),
      f("choiceCount", "number"), f("effectCount", "number"), f("allowAfterEnding", "boolean")],
    dataKeys: ["validationContexts"],
  },
  {
    name: "destination", catalog: "romance/date_destinations.json", list: "destinations", cityKey: "cityId",
    fields: [t("cityId"), t("nameJa"), t("descriptionJa"), t("backgroundId")],
    dataKeys: ["nameEn", "facts"],
  },
  { name: "memory", catalog: "romance/presentation.json", list: "memories", record: true, fields: [t("titleJa"), t("descriptionJa")], dataKeys: [] },
  {
    name: "item", catalog: "encounters/catalog.json", list: "items", cityKey: "cityId",
    fields: [t("cityId"), t("nameJa"), t("descriptionJa"), t("iconPath"), f("linesJa", "texts"), t("carry")],
    dataKeys: [],
  },
  {
    name: "shop", catalog: "shop/catalog.json", list: "shops", cityKey: "cityId",
    fields: [t("cityId"), t("nameJa"), t("descriptionJa"), t("heroineLineJa"), f("outfitIds", "ids"), t("photoAssetId")],
    dataKeys: [],
  },
  {
    name: "outfit", catalog: "shop/catalog.json", list: "outfits",
    fields: [t("costume"), t("nameJa"), t("descriptionJa"), f("price", "number"), t("boughtLineJa"), f("termIds", "ids")],
    dataKeys: [],
  },
  {
    name: "word", catalog: "learning/local-words.json", list: "words", cityKey: "cityId",
    fields: [t("cityId"), f("mentionsJa", "texts"), t("word"), t("reading"), t("meaningJa"), t("noteJa")],
    dataKeys: ["sources"],
  },
  {
    name: "term", catalog: "glossary/terms.json", list: "terms",
    fields: [t("nameJa"), f("readingJa", "text", null), f("aliasJa", "text", null), t("category"), t("lineJa"), t("photoNoteJa"), t("imageId"),
      f("mentionsJa", "texts")],
    dataKeys: [],
  },
];

const KINDS = new Map(REGISTRATION_KINDS.map((kind) => [kind.name, kind]));

export function registrationKind(name: string): RegistrationKind | undefined {
  return KINDS.get(name);
}

/** Kinds of block that are gone, and where the author writes their parts now. */
const GONE_KINDS: Readonly<Record<string, string>> = {
  landmark: "観光地の欄（::: landmark）は、観察の欄になりました（docs/17 段階3c-2）。::: observation <ID> と書き、name:・description:・" +
    "image_asset:・clues: を書きます（IDはそのまま）。scene: は書きません（地図の出来事のIDが場面のIDです）。observation: false も要りません" +
    "（どの場面も開かない観察の欄は、手がかりをまとめるだけです）。手がかりの欄の landmark: は observation: と書きます",
  episode: "話の欄（::: episode）はなくなりました（docs/17 段階3c-1）。題は場面の頭の札 # title: に、地図に出る条件は場面の # when: に書きます。" +
    "地図の出来事のIDは場面のIDです（条件は done <場面>）。都市の話の数は、数える場面の頭に # on_done: count <名前> を書き、条件 count <名前> >= N で読みます",
};

/** Why a block of this kind can no longer be written (a kind that is gone), or undefined. */
export function goneBlockKind(name: string): string | undefined {
  return GONE_KINDS[name];
}

/** A field's name in a block: its key without `Ja` and `Id` (`Ids` → `s`), in lower case with `_`. */
export function blockFieldName(key: string): string {
  const base = key.replace(/Ja$/u, "").replace(/Ids$/u, "s").replace(/Id$/u, "");
  return base.replace(/[A-Z]/gu, (letter) => `_${letter.toLowerCase()}`);
}

/** The name a field is written under in a block: its own (`name`), else the one its key gives (blockFieldName). */
export const specFieldName = (spec: Pick<FieldSpec, "key" | "name">): string => spec.name ?? blockFieldName(spec.key);

/** A block as read: its kind, ID, lines and where it is (the knot right below it, with its `# scene:`). */
export type RegistrationBlock = {
  kind: string;
  id: string;
  line: number;
  fields: { key: string; value: string; line: number }[];
  /** The knot right below the block (only blank lines, comments and other blocks between), and its `# scene:`. */
  below?: { knot: string; scene?: string };
};

const conditionOf = (value: string, where: string): Condition => {
  try {
    return parseConditionText(value);
  } catch (error) {
    throw new Error(`条件が読めません（${(error as Error).message}）: ${where}`);
  }
};

/** The fields of a kind that are gone (docs/17 stage 3c-2), and where the author writes them now. */
const GONE_FIELDS: Readonly<Record<string, Readonly<Record<string, string>>>> = {
  observation: {
    scene: "観察の欄は場面を名指しません。地図の出来事は、同じIDの場面を始めます。観察は、場面の頭の # observe: <観察> と本文の -> observe -> で開きます",
    observation: "observation: false は要りません。どの場面も開かない観察の欄は、手がかりをまとめるだけです",
  },
  clue: { landmark: "手がかりの観察は observation: <観察> と書きます" },
};

/**
 * The entry a block writes (only its own fields, with what its place tells: the city of `cityId` and the address of the
 * scene below it, its knot's name: docs/16 stage 4c-3), its keys in the kind's order. `cityId`: the city of the block's folder.
 */
export function blockEntry(block: RegistrationBlock, file: string, place: { cityId?: string }): Record<string, unknown> {
  const kind = KINDS.get(block.kind);
  if (!kind) throw new Error(`知らない欄です（::: ${block.kind}）: ${file}:${block.line}`);
  const byName = new Map(kind.fields.map((field) => [specFieldName(field), field]));
  const values = new Map<string, { value: string; line: number }[]>();
  for (const field of block.fields) {
    const gone = GONE_FIELDS[block.kind]?.[field.key];
    if (gone) throw new Error(`${block.kind} の欄の「${field.key}:」はなくなりました（docs/17 段階3c-2）：${gone}: ${file}:${field.line}`);
    if (!byName.has(field.key))
      throw new Error(`${block.kind} の欄に知らない名前「${field.key}」があります（書ける名前：${[...byName.keys()].join("・")}。` +
        `ほかの項目はデータファイルの同じIDの項目に書きます）: ${file}:${field.line}`);
    values.set(field.key, [...(values.get(field.key) ?? []), field]);
  }
  const entry: Record<string, unknown> = {};
  for (const spec of kind.fields) {
    const name = specFieldName(spec);
    const found = values.get(name) ?? [];
    if (!found.length) continue;
    const repeated = spec.type === "texts" || spec.type === "when" || spec.type === "until";
    if (!repeated && found.length > 1) throw new Error(`${block.kind} の欄の「${name}:」が2つあります（${block.id}）: ${file}:${found[1].line}`);
    const where = `${file}:${found[0].line}`;
    const [first] = found;
    if (spec.type !== "ids" && spec.type !== "texts" && !first.value)
      throw new Error(`${block.kind} の欄の「${name}:」が空です（${block.id}）: ${where}`);
    switch (spec.type) {
      case "text": entry[spec.key] = first.value; break;
      // One line with nothing after the name: an empty list.
      case "texts": entry[spec.key] = found.length === 1 && !first.value ? [] : found.map((item) => {
        if (!item.value) throw new Error(`${block.kind} の欄の「${name}:」が空です（${block.id}）: ${file}:${item.line}`);
        return item.value;
      }); break;
      case "ids": entry[spec.key] = first.value ? first.value.split(/\s+/u) : []; break;
      case "number": {
        const number = Number(first.value);
        if (!/^-?\d+(\.\d+)?$/u.test(first.value) || !Number.isFinite(number))
          throw new Error(`${block.kind} の欄の「${name}:」は数です（${block.id}）: ${where}`);
        entry[spec.key] = number;
        break;
      }
      case "boolean":
        if (first.value !== "true" && first.value !== "false")
          throw new Error(`${block.kind} の欄の「${name}:」は true か false です（${block.id}）: ${where}`);
        entry[spec.key] = first.value === "true";
        break;
      case "when": entry[spec.key] = combineWhenUntil(found.map((item) => conditionOf(item.value, `${file}:${item.line}`)), []); break;
      case "until": {
        const parts = found.map((item) => conditionOf(item.value, `${file}:${item.line}`));
        entry[spec.key] = parts.length === 1 ? parts[0] : { any: parts };
        break;
      }
    }
  }
  if (kind.cityKey && place.cityId && entry[kind.cityKey] === undefined) entry[kind.cityKey] = place.cityId;
  if (kind.scene && entry[kind.scene.key] === undefined && block.below?.scene === kind.scene.kind)
    entry[kind.scene.key] = block.below.knot;
  return entry;
}

/**
 * One entry of a block and of a data file (either may be absent): the block's fields, the data file's, and the
 * absent values of the block's kind, in the kind's key order (the ID first; other keys after, in their order).
 * Stops at a field written in both.
 */
export function joinEntry(kind: RegistrationKind, id: string, block: Record<string, unknown> | undefined, data: Record<string, unknown> | undefined,
  where: string): Record<string, unknown> {
  const idKey = kind.idKey ?? "id";
  if (block && data) for (const key of Object.keys(block))
    if (key in data && key !== idKey)
      throw new Error(`${kind.name} ${id} の「${specFieldName(kind.fields.find((spec) => spec.key === key) ?? { key })}」（${key}）が、台本の欄とデータファイルの両方に書いてあります。` +
        `どちらか一方にしてください: ${where}`);
  const joined: Record<string, unknown> = { ...data, ...block };
  if (block) for (const spec of kind.fields) if (spec.absent !== undefined && !(spec.key in joined)) joined[spec.key] = structuredClone(spec.absent);
  const order = [idKey, ...kind.fields.map((spec) => spec.key), ...kind.dataKeys];
  const entry: Record<string, unknown> = kind.record ? {} : { [idKey]: id };
  for (const key of order) if (key !== idKey && key in joined) entry[key] = joined[key];
  for (const [key, value] of Object.entries(joined)) if (!(key in entry) && key !== idKey) entry[key] = value;
  return entry;
}

/** A field's lines in a block (`name: value`), or undefined when the block cannot write this value (it stays in the data file). */
function fieldLines(spec: FieldSpec, value: unknown): string[] | undefined {
  const name = specFieldName(spec);
  const oneLine = (text: unknown): text is string => typeof text === "string" && text.length > 0 && text === text.trim() && !/[\n\r]/u.test(text);
  switch (spec.type) {
    case "text": return oneLine(value) ? [`${name}: ${value}`] : undefined;
    case "texts": return !Array.isArray(value) || !value.every(oneLine) ? undefined : value.length ? value.map((item) => `${name}: ${item}`) : [`${name}:`];
    case "ids": return Array.isArray(value) && value.every((item) => oneLine(item) && !/\s/u.test(item))
      ? [value.length ? `${name}: ${value.join(" ")}` : `${name}:`] : undefined;
    case "number": return typeof value === "number" && Number.isFinite(value) ? [`${name}: ${value}`] : undefined;
    case "boolean": return typeof value === "boolean" ? [`${name}: ${value}`] : undefined;
    case "when": case "until": {
      if (!value || typeof value !== "object") return undefined;
      const group = (value as Record<string, unknown>)[spec.type === "when" ? "all" : "any"];
      const parts = Array.isArray(group) && group.length > 1 ? group as Condition[] : [value as Condition];
      const texts = parts.map(conditionText);
      return texts.every((text): text is string => text !== undefined) ? texts.map((text) => `${name}: ${text}`) : undefined;
    }
  }
}

/**
 * An entry written as a block: its lines (the opening `::: <kind> <id>` and the closing `:::` included) and the rest of
 * the entry, for the data file (the fields a block does not have, and the values it cannot write). What `place` tells is
 * left out: the city of its folder, and the scene of the knot right below the block (`scene`, its knot's name).
 */
export function registrationBlock(kind: RegistrationKind, id: string, entry: Record<string, unknown>,
  place: { cityId?: string; scene?: string } = {}): { lines: string[]; rest: Record<string, unknown> } {
  const idKey = kind.idKey ?? "id";
  const lines = [`::: ${kind.name} ${id}`];
  const rest: Record<string, unknown> = {};
  for (const [key, value] of Object.entries(entry)) {
    if (key === idKey) continue;
    const spec = kind.fields.find((field) => field.key === key);
    const told = (key === kind.cityKey && place.cityId !== undefined && value === place.cityId) || (key === kind.scene?.key && place.scene !== undefined && value === place.scene);
    const absent = spec?.absent !== undefined && isDeepStrictEqual(value, spec.absent);
    const own = spec && !told && !absent ? fieldLines(spec, value) : undefined;
    if (!spec || (!told && !absent && !own)) rest[key] = value;
    if (own) lines.push(...own);
  }
  lines.push(":::");
  return { lines, rest: Object.keys(rest).length && !kind.record ? { [idKey]: id, ...rest } : rest };
}

