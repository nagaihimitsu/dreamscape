import { Story } from "inkjs";
import { SimpleJson } from "inkjs/engine/SimpleJson";
import { z } from "zod";
import { presentation, scenes, stories, tagContext } from "../content";
import { splitStoryAddress, storyFileOf } from "../content/story-address";
import { fnvHash } from "../content/fingerprint";
import {
  CUTIN_KINDS, ITEM_ID, LEAVE_WHO, LETTER_KINDS, LINE_PAUSE_MS, parseStoryTags, PHONE_SIDES, PHOTO_SHOWS, QUIET_SPANS, SCENE_SHAKE_SIZES, STAND_POSITIONS, STORY_CALLS,
  TOGETHER_MAX, WEATHER_KINDS, type StoryCall,
} from "../content/tags";
import { readStoryFrame, STACK_MAX, storyChoicesOf, type FrameSticky, type Speaker, type StoryStep } from "./frame-reader";
import { DEFAULT_BACKGROUND_ID } from "../content/default-background";
import { bindMemoryReader } from "./memory";
import { bindItemReader, type ItemStatus } from "./items";
import { encounters } from "../content/encounters";
import { REACTION_MARKS } from "../content/dialogue-reactions";
import { ALBUM_IMAGE_ID } from "../content/album-images";
import { TERM_ID } from "../content/glossary";
import { VOICE_ID } from "../content/voice-files";
import { SOUND_ID } from "../content/sounds";
import { MINI_GAME_ID, MINI_GAME_OUTCOME_ID } from "../minigames/contract";
import { isValidMiniGameTag, MINI_GAME_KEY, MINI_GAME_PREFIX } from "../minigames/tag";
import { MINI_GAME_ART_ID } from "../minigames/art";
import { playerLatinName } from "../domain/name-romaji";

export type { Speaker, StoryFrame } from "./frame-reader";
import type { StoryFrame } from "./frame-reader";
const speakerSchema = z.enum(["narrator", "heroine", "player", "enemy", "person"]);
const imageIdSchema = z.string().regex(/^[a-z][a-z0-9_]*$/u);
/** A line's album image (`# photo:`, `# recall:`): its file name, which may start with a digit (src/content/album-images.ts). */
const albumImageIdSchema = z.string().regex(ALBUM_IMAGE_ID);
export const storyFrameSchema = z
  .object({
    text: z.string(),
    japanese: z.string().min(1).optional(),
    speaker: speakerSchema,
    speakerPersonId: z.string().regex(/^[a-z][a-z0-9_]*$/u).optional(),
    background: z.string(),
    emotion: z.string(),
    emotionExplicit: z.literal(true).optional(),
    reactions: z.object({
      heroine: z.object({ expression: z.string().optional(), mark: z.enum(REACTION_MARKS).optional() }).strict().optional(),
      enemy: z.object({ expression: z.string().optional(), mark: z.enum(REACTION_MARKS).optional() }).strict().optional(),
    }).strict().optional(),
    delivery: z.object({
      pauseMs: z.number().int().min(LINE_PAUSE_MS.min).max(LINE_PAUSE_MS.max).optional(),
      shake: z.literal(true).optional(),
      sceneShake: z.enum(SCENE_SHAKE_SIZES).optional(),
      large: z.literal(true).optional(),
      // `# em:` and `# em_shake:` (2026-11-13): the words of the line shown emphasised and trembling.
      em: z.string().min(1).optional(),
      emShake: z.string().min(1).optional(),
    }).strict().optional(),
    photo: z.object({
      imageId: albumImageIdSchema,
      caption: z.string().min(1).optional(),
      show: z.enum(PHOTO_SHOWS).optional(),
    }).strict().optional(),
    localWordIds: z.array(z.string().regex(/^[a-z][a-z0-9_]*$/u)).min(1).optional(),
    // `# term:` (旅の図鑑, 2026-11-13): the terms the line names first.
    termIds: z.array(z.string().regex(TERM_ID)).min(1).optional(),
    // `# mention: off` (2026-11-28): no tab of a known term or word the line's text names.
    mentionOff: z.literal(true).optional(),
    // The scene tags (frame-reader.ts stageFrame): presentation only.
    recall: albumImageIdSchema.optional(),
    // The line before recalled the same picture (2026-11-16): it stays up, no new sound.
    recallKept: z.literal(true).optional(),
    // `# remembered` (2026-11-16): the line is its speaker's earlier words, heard again.
    remembered: z.literal(true).optional(),
    // `# unnamed` (2026-11-27): the speaking person has not given their name yet (the plate shows their call).
    unnamed: z.literal(true).optional(),
    phone: z.object({
      side: z.enum(PHONE_SIDES),
      earlier: z.array(z.object({ side: z.enum(PHONE_SIDES), speaker: speakerSchema, personId: imageIdSchema.optional(), text: z.string().min(1) }).strict()).min(1).max(STACK_MAX).optional(),
    }).strict().optional(),
    letter: z.object({
      kind: z.enum(LETTER_KINDS),
      // A line's `# translation:` (2026-11-15): the Japanese under its English; an earlier line with one keeps it.
      translationJa: z.string().min(1).optional(),
      earlier: z.array(z.union([z.string().min(1), z.object({ text: z.string().min(1), translationJa: z.string().min(1) }).strict()]))
        .min(1).max(STACK_MAX).optional(),
    }).strict().optional(),
    quiet: z.enum(QUIET_SPANS).optional(),
    stand: z.enum(STAND_POSITIONS).optional(),
    cutin: z.enum(CUTIN_KINDS).optional(),
    // `# leave:` (2026-11-13): who goes off the scene's stage at the line, as written (heroine, enemy or a person's ID).
    leave: z.array(imageIdSchema).min(1).optional(),
    // `# together:` (2026-11-15, three 2026-11-20): the two or three who stand opposite the heroine from the line, as written (enemy or a person's ID).
    together: z.array(imageIdSchema).min(2).max(TOGETHER_MAX).optional(),
    voiceId: z.string().regex(VOICE_ID).optional(),
    seId: z.string().regex(SOUND_ID).optional(),
    // `# bgm:` (a track's ID or `stop`), kept to the scene's end (frame-reader.ts); a frame saved without it has the scene's usual track.
    bgm: z.string().regex(SOUND_ID).optional(),
    // The scene's atmosphere (2026-11-13; presentation only): a line's item card, and the weather, the tint switched off
    // and the ambience kept to the scene's end like `# bgm:` (frame-reader.ts).
    itemShow: z.string().regex(ITEM_ID).optional(),
    // `# item_out:` (2026-11-15; presentation only): the item taken out on the line, and the shown line it reads.
    itemOut: z.object({ itemId: z.string().regex(ITEM_ID), line: z.number().int().min(1).optional() }).strict().optional(),
    weather: z.enum(WEATHER_KINDS).optional(),
    tint: z.literal("off").optional(),
    ambience: z.string().regex(SOUND_ID).optional(),
    // A line's `# minigame:` (docs/13 4.6): the game the screen plays instead of showing the choices after it, its keys as
    // written (params and art only when the tag has them); validateStorySnapshot reads it again with the tag reader.
    minigame: z.object({
      id: z.string().regex(MINI_GAME_ID),
      auto: z.string().regex(MINI_GAME_OUTCOME_ID),
      prefix: z.string().regex(MINI_GAME_PREFIX).optional(),
      bg: imageIdSchema.optional(),
      art: z.record(z.string().regex(MINI_GAME_KEY), z.string().regex(MINI_GAME_ART_ID)).optional(),
      params: z.record(z.string().regex(MINI_GAME_KEY), z.string().regex(/^\S+$/u)).optional(),
      retry: z.literal(true).optional(),
    }).strict().optional(),
    choices: z
      .array(
        z
          .object({
            index: z.number().int().nonnegative(),
            text: z.string().min(1),
            optionId: z.string().regex(/^[a-z][a-z0-9_]*$/u).optional(),
            translationJa: z.string().min(1).optional(),
            call: z.enum(STORY_CALLS).optional(),
          })
          .strict(),
      ),
    ended: z.boolean(),
  })
  .strict();
export type { StoryStep } from "./frame-reader";
export { frameCall } from "./frame-reader";

/**
 * Detect incompatible in-progress saves instead of loading old pointers into edited Ink. A story
 * file's fingerprint is its compiled text's; a place file's knot has the scene's own (the file's
 * declarations, the scene's knots and data, content:build scene-table.ts), so editing another
 * scene of the file keeps a save inside this one.
 */
export function storyFingerprint(address: string): string {
  const { storyId, path } = splitStoryAddress(address);
  const source = stories[storyId];
  if (!source) throw new Error("シナリオが見つかりません。");
  if (path !== undefined) {
    const knot = path.split(".")[0];
    const scene = scenes.find((item) => item.story.storyId === storyId && item.story.knot === knot);
    if (!scene) throw new Error("シナリオが見つかりません。");
    return scene.fingerprint;
  }
  return fnvHash(source);
}

/**
 * A scene's `cond("…")`: whether the condition written as text holds now (src/domain/scene-conditions.ts
 * judges it; Ink gets true or false only). A scene that calls cond without a reader stops: content:build
 * refuses cond in the stories that are not scenes (English-note explanations).
 */
export type StoryConditionReader = (text: string) => boolean;
const noConditions: StoryConditionReader = (text) => { throw new Error(`この会話では条件を読めません: ${text}`); };

/**
 * A story file's compiled JSON as Ink reads it (its own reader, which keeps a whole-number float such as 1.0 a float),
 * read once per file: every step of a scene builds its story from it again (2026-11-29: reading the text was most of a
 * tap's work on a slow phone). Ink builds its runtime from the object without changing it.
 */
const readStories = new Map<string, { text: string; read: Record<string, unknown> }>();
function compiledStory(file: string): Record<string, unknown> {
  const compiled = stories[file];
  if (!compiled) throw new Error("シナリオが見つかりません。");
  // Read again when the file's text is another (the tests put their own stories in place of the game's).
  const known = readStories.get(file);
  if (known?.text === compiled) return known.read;
  const read = SimpleJson.TextToDictionary(compiled);
  readStories.set(file, { text: compiled, read });
  return read;
}

function runtime(address: string, saved?: string, memoryIds: readonly string[] = [], inventory: Readonly<Record<string, ItemStatus>> = {},
  conditions: StoryConditionReader = noConditions): Story {
  const story = new Story(compiledStory(storyFileOf(address)));
  bindMemoryReader(story, memoryIds, Object.keys(presentation.memories));
  bindItemReader(story, inventory, encounters.items.map((item) => item.id));
  // Read-only and the same for the same state, so Ink may read it ahead (like has_memory).
  story.BindExternalFunction("cond", (text: unknown) => {
    if (typeof text !== "string") throw new Error("条件の書き方が正しくありません。");
    return conditions(text);
  }, true);
  story.onError = (message) => {
    throw new Error(message);
  };
  if (saved) {
    try {
      story.state.LoadJson(saved);
    } catch (error) {
      // inkjs reports a broken snapshot in English ("ink save format incorrect").
      throw new Error("保存された会話の途中データを読み込めません。", { cause: error });
    }
  }
  return story;
}

const readFrame = (story: Story, previous?: StoryFrame, choiceTags: readonly string[] = [], initialBackground = DEFAULT_BACKGROUND_ID,
  originKnot?: string, initialSticky?: FrameSticky): StoryStep =>
  readStoryFrame(story, tagContext, previous, choiceTags, initialBackground, originKnot, initialSticky);
const storyChoices = (story: Story) => storyChoicesOf(story, tagContext);

/** The names a story is told: the game state's (the names as typed, and the reading of the player's name if known). */
export type StoryNames = Readonly<{ playerName: string; heroineName: string; playerNameReading?: string }>;

/**
 * The names as Ink's variables (src/story/modules.ink): player_name and heroine_name as typed, and player_name_latin, the
 * player's name in Latin letters (playerLatinName: a kana or Latin name's own, else its reading's when that fits; ""
 * when it has none).
 */
export function nameVariables(names: StoryNames): { player_name: string; heroine_name: string; player_name_latin: string } {
  return {
    player_name: names.playerName,
    heroine_name: names.heroineName,
    player_name_latin: playerLatinName(names.playerNameReading, names.playerName) ?? "",
  };
}

export function beginStory(
  storyId: string,
  names: StoryNames,
  variables: Record<string, string | number | boolean> = {},
  memoryIds: readonly string[] = [],
  inventory: Readonly<Record<string, ItemStatus>> = {},
  initialBackground = DEFAULT_BACKGROUND_ID,
  conditions?: StoryConditionReader,
  /** Say whether the first line came from inside this knot (a flow battle's claim). */
  originKnot?: string,
): StoryStep {
  const story = runtime(storyId, undefined, memoryIds, inventory, conditions);
  const { player_name, heroine_name, player_name_latin } = nameVariables(names);
  story.variablesState.$("player_name", player_name);
  story.variablesState.$("heroine_name", heroine_name);
  // The Latin name only where the story declares it (modules.ink does; a learning story's own VARs may not).
  setOptionalVariables(story, { player_name_latin, ...variables });
  // A place file's scene starts at its knot; its file's top runs nothing.
  const path = splitStoryAddress(storyId).path;
  if (path !== undefined) story.ChoosePathString(path);
  return readFrame(story, undefined, [], initialBackground, originKnot);
}

export function continueStory(
  storyId: string,
  saved: string,
  previous: StoryFrame,
  memoryIds: readonly string[] = [],
  optionalVariables: Record<string, string | number | boolean> = {},
  inventory: Readonly<Record<string, ItemStatus>> = {},
  conditions?: StoryConditionReader,
  originKnot?: string,
): StoryStep {
  const story = runtime(storyId, saved, memoryIds, inventory, conditions);
  setOptionalVariables(story, optionalVariables);
  if (!story.canContinue) throw new Error("会話を進められません。");
  return readFrame(story, previous, [], undefined, originKnot);
}

/** The next line a saved story reads, without changing it: whether there is one before a choice or the end, and whether it comes from `knot`. */
export function peekStoryLine(storyId: string, saved: string, memoryIds: readonly string[], inventory: Readonly<Record<string, ItemStatus>>,
  conditions: StoryConditionReader | undefined, knot: string): { line: boolean; inKnot: boolean } {
  const story = runtime(storyId, saved, memoryIds, inventory, conditions);
  if (!story.canContinue) return { line: false, inKnot: false };
  const step = readFrame(story, undefined, [], undefined, knot);
  return { line: step.lineRead, inKnot: step.lineRead && !!step.inKnot };
}

/** How far peekStory reads: the lines ahead, and after each choice it stops at (at most `choices` of them) its first lines. */
export type PeekReach = { lines: number; choices: number; choiceLines: number };

/** A saved story's lines ahead (peekStory): its next lines in order, and the first lines after each of its next choices. */
export type StoryPeek = { lines: StoryFrame[]; choices: StoryFrame[][] };

/**
 * Reads up to `count` lines from `story` (a throwaway copy) after `previous`, stopping at a choice or the end; the first
 * line with the tags of the choice just made (`choiceTags`), as the game reads it.
 */
function readAhead(story: Story, previous: StoryFrame, count: number, lines: StoryFrame[], choiceTags: readonly string[] = []): void {
  let frame = previous;
  while (lines.length < count && story.canContinue) {
    const step = readFrame(story, frame, lines.length ? [] : choiceTags);
    if (!step.lineRead) break;
    lines.push(step.frame);
    frame = step.frame;
    if (frame.choices.length) break;
  }
}

/**
 * The lines a saved story is about to show (2026-11-13, the background loading of their pictures and voices:
 * src/media/preload-ahead.ts), read on throwaway copies of it, so the story, its save and the game are not changed (each
 * step of the game reads a fresh copy of the saved state in the same way). From the line on screen (`previous`, with its
 * saved state `saved`): the next `reach.lines` lines up to a choice or the end; where they stop at choices (or the line on
 * screen does), the first `reach.choiceLines` lines after each of the first `reach.choices` choices, as if it were made (a
 * battle's call, which the game takes itself, is not). The effects of the lines and choices are not applied: a line that
 * depends on them may differ from what the game shows. Never throws: a story that cannot be read ahead gives what was read.
 */
export function peekStory(storyId: string, saved: string, previous: StoryFrame, memoryIds: readonly string[],
  inventory: Readonly<Record<string, ItemStatus>>, conditions: StoryConditionReader | undefined, reach: PeekReach): StoryPeek {
  const peek: StoryPeek = { lines: [], choices: [] };
  try {
    const story = runtime(storyId, saved, memoryIds, inventory, conditions);
    if (!previous.choices.length) readAhead(story, previous, reach.lines, peek.lines);
    const last = peek.lines.at(-1) ?? previous;
    if (!last.choices.length || last.choices.some((choice) => choice.call) || story.canContinue) return peek;
    const atChoices = story.state.ToJson();
    for (const choice of last.choices.slice(0, reach.choices)) {
      const branch = runtime(storyId, atChoices, memoryIds, inventory, conditions);
      const tags = branch.currentChoices.find((item) => item.index === choice.index)?.tags ?? [];
      branch.ChooseChoiceIndex(choice.index);
      const lines: StoryFrame[] = [];
      peek.choices.push(lines);
      readAhead(branch, { ...last, choices: [] }, reach.choiceLines, lines, tags);
    }
  } catch {
    // Reading ahead is a guess: a line it cannot read (a condition only the game's state answers) ends it there.
  }
  return peek;
}

// A variable a story does not declare is not set (inkjs refuses it): optional context, and the stories without it.
function setOptionalVariables(story: Story, variables: Record<string, string | number | boolean>): void {
  for (const [name, value] of Object.entries(variables)) {
    if (story.variablesState.GlobalVariableExistsWithName(name))
      story.variablesState.$(name, value);
  }
}

export function selectStoryChoice(
  storyId: string,
  saved: string,
  /** The frame the choice was made at; undefined starts a fresh one (a battle's call returns as a scene starts, stage 5). */
  previous: StoryFrame | undefined,
  index: number,
  memoryIds: readonly string[] = [],
  variables: Record<string, string | number | boolean> = {},
  optionalVariables: Record<string, string | number | boolean> = {},
  inventory: Readonly<Record<string, ItemStatus>> = {},
  /** Read on the state after the choice's effects, so the lines after the choice read the new values. */
  conditions?: StoryConditionReader,
  /** The background of a fresh frame (no `previous`). */
  initialBackground = DEFAULT_BACKGROUND_ID,
  originKnot?: string,
  /** The sticky parts of a fresh frame (no `previous`): a battle's `# bgm:`, `# weather:`, `# tint:` and `# ambience:` kept over its call. */
  initialSticky?: FrameSticky,
): StoryStep {
  const story = runtime(storyId, saved, memoryIds, inventory, conditions);
  for (const [name, value] of Object.entries(variables)) {
    if (!story.variablesState.GlobalVariableExistsWithName(name))
      throw new Error(`シナリオの変数が見つかりません: ${name}`);
    story.variablesState.$(name, value);
  }
  setOptionalVariables(story, optionalVariables);
  const choice = story.currentChoices.find((item) => item.index === index);
  if (!choice) throw new Error("選択肢が見つかりません。");
  const tags = choice.tags ?? [];
  story.ChooseChoiceIndex(index);
  return readFrame(story, previous, tags, initialBackground, originKnot, initialSticky);
}

/**
 * The lines of a helper knot read on their own (a special battle's claim and press for the clue
 * book; stage 5): from the knot to its `->->` (read alone it has nowhere to return to) or its end.
 */
export function readStoryKnotLines(
  address: string,
  variables: Record<string, string | number | boolean>,
  conditions?: StoryConditionReader,
  memoryIds: readonly string[] = [],
  inventory: Readonly<Record<string, ItemStatus>> = {},
): { text: string; speaker: Speaker }[] {
  const story = runtime(address, undefined, memoryIds, inventory, conditions);
  for (const [name, value] of Object.entries(variables))
    if (story.variablesState.GlobalVariableExistsWithName(name)) story.variablesState.$(name, value);
  let ended = false;
  story.onError = (message) => {
    if (!/tunnel onwards/u.test(message)) throw new Error(message);
    ended = true;
  };
  const path = splitStoryAddress(address).path;
  if (path === undefined) throw new Error("手伝いの knot の住所ではありません。");
  story.ChoosePathString(path);
  const lines: { text: string; speaker: Speaker }[] = [];
  let speaker: Speaker = "narrator";
  for (let count = 0; story.canContinue && !ended; count++) {
    if (count > 200) throw new Error("シナリオの進行を確認してください。");
    const text = story.Continue()?.trim() ?? "";
    const parsed = parseStoryTags(story.currentTags ?? [], tagContext);
    if (parsed.speaker) speaker = parsed.speaker;
    if (text && !ended) lines.push({ text, speaker });
  }
  // A choice it reaches (content:build stops such a knot) ends the read: what the screen shows never breaks it.
  return lines;
}

/** Where a saved story stops at a battle's call (stage 5): the call, its argument (call_arg) and Ink's turn; null when it does not. */
export function storyCallAt(address: string, saved: string): { call: StoryCall; arg: number; turn: number } | null {
  const story = runtime(address, saved);
  const choices = storyChoices(story);
  if (story.canContinue || choices.length !== 1 || !choices[0].call) return null;
  const arg = story.variablesState.$("call_arg");
  return { call: choices[0].call, arg: typeof arg === "number" ? arg : 0, turn: story.state.currentTurnIndex };
}

/** Story variables' saved values (undefined when not declared; stage 5: a flow battle's variables, checked on loading). */
export function storyVariables(address: string, saved: string, names: readonly string[]): Record<string, unknown> {
  const story = runtime(address, saved);
  return Object.fromEntries(names.map((name) => [name, story.variablesState.GlobalVariableExistsWithName(name) ? story.variablesState.$(name) : undefined]));
}

export function validateStorySnapshot(
  storyId: string,
  saved: string,
  frame: StoryFrame,
  expected: {
    playerName: string;
    heroineName: string;
    choiceCount: number;
    variables?: Record<string, string | number | boolean>;
  },
  memoryIds: readonly string[] = [],
  inventory: Readonly<Record<string, ItemStatus>> = {},
): void {
  const story = runtime(storyId, saved, memoryIds, inventory);
  if (
    !tagContext.backgroundIds.includes(frame.background) ||
    !tagContext.emotionIds.includes(frame.emotion) ||
    (frame.photo && !tagContext.photoIds.includes(frame.photo.imageId)) ||
    (frame.recall && !tagContext.photoIds.includes(frame.recall)) ||
    // A person's line names a declared person (and only a person's line names one).
    (frame.speaker === "person") !== (frame.speakerPersonId !== undefined) ||
    (frame.speakerPersonId !== undefined && !tagContext.personIds.includes(frame.speakerPersonId)) ||
    // An unnamed line is a person's with a call (as parseStoryTags reads `# unnamed`).
    (frame.unnamed !== undefined && !tagContext.calledPersonIds.includes(frame.speakerPersonId ?? "")) ||
    // Who leaves the stage at the line: the heroine, the scene's enemy or a declared person (as parseStoryTags reads `# leave:`).
    (frame.leave?.some((who) => !(LEAVE_WHO as readonly string[]).includes(who) && !tagContext.personIds.includes(who)) ?? false) ||
    // Who stands together from the line: the scene's enemy or declared people (as parseStoryTags reads `# together:`).
    (frame.together?.some((who) => who !== "enemy" && !tagContext.personIds.includes(who)) ?? false) ||
    // A line's # minigame: reads now as the tag reader reads it: a registered game, its outcome, keys and pictures (docs/13 4.6).
    (frame.minigame !== undefined && !isValidMiniGameTag(frame.minigame, tagContext))
  )
    throw new Error("保存された場面の情報が一致しません。");
  if (
    story.variablesState.$("player_name") !== expected.playerName ||
    story.variablesState.$("heroine_name") !== expected.heroineName
  )
    throw new Error("保存された名前が一致しません。");
  for (const [name, value] of Object.entries(expected.variables ?? {})) {
    if (story.variablesState.$(name) !== value)
      throw new Error("保存された会話の条件が一致しません。");
  }
  // Ink starts at turn -1 and increments once for each ChooseChoiceIndex call (and once for the knot a place file's scene starts at).
  const started = splitStoryAddress(storyId).path !== undefined ? 1 : 0;
  if (story.state.currentTurnIndex + 1 !== expected.choiceCount + started)
    throw new Error("保存された選択回数が一致しません。");
  const choices = storyChoices(story);
  if (JSON.stringify(choices) !== JSON.stringify(frame.choices))
    throw new Error("保存された選択肢が一致しません。");
  if (frame.ended !== (!story.canContinue && choices.length === 0))
    throw new Error("保存された会話位置が一致しません。");
  const currentText = story.currentText?.trim();
  if (currentText && currentText !== frame.text)
    throw new Error("保存された本文が一致しません。");
}
