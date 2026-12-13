import type { Story } from "inkjs";
import { DEFAULT_BACKGROUND_ID } from "../content/default-background";
import type { DialogueReaction, ReactionTarget } from "../content/dialogue-reactions";
import { BGM_DEFAULT } from "../content/music";
import type { LineExhibit } from "../content/exhibits";
import type { MiniGameTag } from "../minigames/tag";
import {
  parseStoryTags, photoShowsLarge, WEATHER_STOP, type CutInKind, type ItemOutTag, type LetterKind, type LineDelivery, type PhoneSide, type QuietSpan,
  type StandPosition, type StoryCall, type StoryPhoto, type TagContext, type WeatherKind,
} from "../content/tags";

// How a story's next line becomes the frame on screen (runtime.ts), in a light module (no content loading).

/** "person": a person of progression/story.json people says the line (`# speaker: <person ID>`; 2026-11-11). */
export type Speaker = "narrator" | "heroine" | "player" | "enemy" | "person";
/** A message a phone's screen shows above the line on screen (an earlier line of the same run of `# phone:` lines). */
export interface PhoneMessage {
  side: PhoneSide;
  speaker: Speaker;
  /** With speaker "person": who wrote it (the person's ID). */
  personId?: string;
  text: string;
}
/** A line's `# phone:`: its side, below the earlier messages of the same run (oldest first). */
export interface PhoneLine {
  side: PhoneSide;
  earlier?: PhoneMessage[];
}
/** An earlier line of a sheet: its text, or, for a line with a `# translation:`, its text (English) and that Japanese. */
export type LetterEarlier = string | { text: string; translationJa: string };
/** A line's `# letter:`: its paper, below the earlier lines written on the same sheet (oldest first). */
export interface LetterLine {
  kind: LetterKind;
  /** The line's `# translation:` (2026-11-15): its text is English, shown with this Japanese under it. */
  translationJa?: string;
  earlier?: LetterEarlier[];
}
/** The earlier messages or lines a phone's screen or a sheet keeps at most (the oldest go first; it bounds the saved frame). */
export const STACK_MAX = 40;
export interface StoryFrame {
  text: string;
  /** In English play, the line's Japanese (`# ja:`, 2026-11-30): 「日本語訳あり」 shows it when the line is tapped. */
  japanese?: string;
  speaker: Speaker;
  /** With speaker "person": who says the line (the person's ID). */
  speakerPersonId?: string;
  background: string;
  emotion: string;
  /** Optional because frames saved before inline presentation have no flag. */
  emotionExplicit?: true;
  reactions?: Partial<Record<ReactionTarget, DialogueReaction>>;
  /** The line's `# pause:`, `# shake:` and `# size:` (how its text is shown; only the line it is written on). */
  delivery?: LineDelivery;
  /** The line's `# photo:` (and `# photo_caption:`): the photo it puts in the album when shown (only the line it is written on). */
  photo?: StoryPhoto;
  /** The line's `# local_word:` words (only the line it is written on): GameApp learns them as the line is shown. */
  localWordIds?: string[];
  /**
   * The line's `# term:` terms (only the line it is written on): the game puts each not yet in the save's 旅の図鑑 there as
   * the line is shown, and GameApp shows its card (src/domain/glossary.ts).
   */
  termIds?: string[];
  /**
   * The line's `# exhibit:` with its `# exhibit_focus:` (旅の展示室, 2026-12-13; only the line it is written on): the exhibit
   * shown large above the window (ExhibitShowLayer), put in the save's 旅の展示室 as the line is shown (src/domain/exhibits.ts).
   */
  exhibit?: LineExhibit;
  /** The line's `# mention: off` (only the line it is written on): no tab of a known term or word its text names. */
  mentionOff?: true;
  /** The line's `# recall:` (only the line it is written on): the album image shown faintly behind it. */
  recall?: string;
  /**
   * The line before (in the same scene) recalled the same picture (2026-11-16): it stays up from there, and its sound
   * (line-staging.ts lineCues) does not ring again. Written on several lines in a row, a picture rings once.
   */
  recallKept?: true;
  /** The line's `# phone:`: a message on a phone's screen, after the earlier ones of an unbroken run of phone lines. */
  phone?: PhoneLine;
  /** The line's `# letter:`: written on a sheet, after the earlier lines of the same kind right before it. */
  letter?: LetterLine;
  /** `# quiet:`: "line" for that line, "scene" from its line to the scene's end. */
  quiet?: QuietSpan;
  /** `# stand:`: where the heroine stands, from its line on until another `# stand:` or the scene's end. */
  stand?: StandPosition;
  /** The line's `# cutin:` (only the line it is written on): its speaker's name plate over the scene for a moment. */
  cutin?: CutInKind;
  /** The line's `# introduce:` (only the line it is written on; docs/17 stage 2c): the person introduced over the scene for a moment. */
  introduce?: string;
  /**
   * The line's `# remembered` (only the line it is written on; 2026-11-16): words its speaker said before, heard again in
   * someone's head. Its plate shows 「回想」 beside the name (speaker-plate.ts), its speaker does not come on stage
   * (src/components/scene-stage.ts) and the window takes a memory's tone (line-stage.css).
   */
  remembered?: true;
  /**
   * `# unnamed` (2026-11-27), with the `# speaker:` it is written beside, to the next `# speaker:`: the person speaking has
   * not given their name yet, so the plate shows their call (`callJa`; speaker-plate.ts).
   */
  unnamed?: true;
  /**
   * The line's `# leave:` (only the line it is written on): who goes off the scene's stage at it (heroine, enemy or a
   * person's ID, as written); src/components/scene-stage.ts keeps them off until they come on again.
   */
  leave?: string[];
  /**
   * The line's `# together:` (only the line it is written on; 2026-11-15, three 2026-11-20): the two or three who stand
   * opposite the heroine from it (enemy or a person's ID, as written); src/components/scene-stage.ts keeps as many places
   * opposite her from there.
   */
  together?: string[];
  /** The line's `# voice:` (only the line it is written on): its recording, played as its text starts (useVoice.ts). */
  voiceId?: string;
  /** The line's `# se:` (only the line it is written on): its sound effect, played as its text starts (src/audio/sound-effects.ts). */
  seId?: string;
  /**
   * `# bgm:`: the scene's music from its line on (a track's ID, or `stop` for silence) until another `# bgm:` or the
   * scene's end; absent, the scene's usual track (`# bgm: default` takes it away). src/audio/scene-music.ts reads it.
   */
  bgm?: string;
  /** The line's `# item_show:` (only the line it is written on): the item's card over the scene (ItemShowLayer). */
  itemShow?: string;
  /**
   * The line's `# item_out:` (only the line it is written on): the item taken out, on a card with its lines (ItemOutLayer);
   * `line`, the shown line it reads (highlighted).
   */
  itemOut?: ItemOutTag;
  /** `# weather:`: the scene's weather from its line on until another `# weather:`, `# weather: stop` or the scene's end. */
  weather?: WeatherKind;
  /** `# tint: off`: no colour of the time of day over the scene's picture, from its line on until `# tint: on` or the scene's end. */
  tint?: "off";
  /**
   * `# ambience:`: the scene's ambience from its line on (a track's ID, or `stop` for silence) until another
   * `# ambience:` or the scene's end; absent, the place's own (`# ambience: default` takes it away). src/audio/scene-ambience.ts reads it.
   */
  ambience?: string;
  /**
   * The line's `# minigame:` (only the line it is written on; content:build checks a choice set of the game's outcomes
   * follows it): the screen plays the game instead of showing the choices, and takes the choice of its outcome.
   */
  minigame?: MiniGameTag;
  /** A battle's call (`# call:`, stage 5) is a choice the game takes itself: its screen shows no choice. */
  choices: { index: number; text: string; optionId?: string; call?: StoryCall }[];
  ended: boolean;
}
export interface StoryStep {
  storyState: string;
  frame: StoryFrame;
  /** Whether a new line was read (else the frame keeps the previous text: the story stopped at a choice, a call or its end first). */
  lineRead: boolean;
  /** Read with an origin knot: whether the line's text came from inside that knot (a special battle's claim, stage 5). */
  inKnot?: boolean;
}

/**
 * Run `read` and say whether the first text it outputs comes from inside `knot` (on the call stack as Ink outputs it).
 * The saved state after a line cannot tell: when a choice follows the line, Ink has already read on past the knot's end.
 * A special battle's claim (its helper knot) is told from the lines around it this way.
 */
function withLineOrigin<T>(story: Story, knot: string | undefined, read: () => T): { result: T; inKnot?: boolean } {
  if (!knot) return { result: read() };
  type Host = { Step: () => void; state: { inExpressionEvaluation: boolean; currentPointer: { Resolve(): unknown };
    callStack: { elements: { currentPointer: { path: { toString(): string } | null } }[] } } };
  const host = story as unknown as Host;
  const step = host.Step;
  let inKnot: boolean | undefined;
  host.Step = function () {
    if (inKnot === undefined && !host.state.inExpressionEvaluation) {
      const content = host.state.currentPointer.Resolve() as { value?: unknown } | null;
      if (content && typeof content.value === "string" && "isNewline" in content && content.value.trim())
        inKnot = host.state.callStack.elements.some((element) => {
          const path = element.currentPointer.path?.toString();
          return path === knot || !!path?.startsWith(`${knot}.`);
        });
    }
    step.call(host);
  };
  try { return { result: read(), inKnot }; } finally { host.Step = step; }
}

/** The battle call the frame stops at (its only choice), if any (stage 5). */
export const frameCall = (frame: Pick<StoryFrame, "choices"> | null | undefined): StoryCall | undefined =>
  frame?.choices.length === 1 ? frame.choices[0].call : undefined;

function readTags(
  tags: readonly string[],
  frame: StoryFrame,
  context: TagContext,
) {
  const parsed = parseStoryTags(tags, context);
  if (parsed.speaker) {
    frame.speaker = parsed.speaker;
    if (parsed.speakerPersonId) frame.speakerPersonId = parsed.speakerPersonId;
    else delete frame.speakerPersonId;
    // `# remembered` goes with the `# speaker:` beside it (parseStoryTags refuses it alone): a later speaker's line is not remembered.
    if (parsed.remembered) frame.remembered = true;
    else delete frame.remembered;
    // `# unnamed` goes with the `# speaker:` beside it too, and lasts as long as that speaker does (to the next `# speaker:`).
    if (parsed.unnamed) frame.unnamed = true;
    else delete frame.unnamed;
  }
  if (parsed.japanese) frame.japanese = parsed.japanese;
  if (parsed.background) frame.background = parsed.background;
  if (parsed.emotion) {
    frame.emotion = parsed.emotion;
    frame.emotionExplicit = true;
  }
  if (parsed.reactions) {
    for (const target of ["heroine", "enemy"] as const) {
      if (parsed.reactions[target] && frame.reactions?.[target]) throw new Error(`Duplicate reaction target: ${target}`);
    }
    frame.reactions = { ...frame.reactions, ...parsed.reactions };
  }
  if (parsed.delivery) frame.delivery = { ...frame.delivery, ...parsed.delivery };
  if (parsed.photo) frame.photo = parsed.photo;
  if (parsed.recall) frame.recall = parsed.recall;
  // A line is a phone message or a letter (parseStoryTags refuses both on one line; the last read wins here).
  if (parsed.phone) {
    frame.phone = { side: parsed.phone };
    delete frame.letter;
  }
  if (parsed.letter) {
    // A letter's line may carry its translation (`# translation:`; a choice has none: docs/16 stage 4b-3).
    frame.letter = { kind: parsed.letter, ...(parsed.translationJa ? { translationJa: parsed.translationJa } : {}) };
    delete frame.phone;
  }
  if (parsed.quiet) frame.quiet = parsed.quiet;
  if (parsed.stand) frame.stand = parsed.stand;
  if (parsed.cutin) frame.cutin = parsed.cutin;
  if (parsed.introduce) frame.introduce = parsed.introduce;
  if (parsed.leave) frame.leave = [...new Set([...(frame.leave ?? []), ...parsed.leave])];
  if (parsed.together) frame.together = parsed.together;
  if (parsed.voiceId) frame.voiceId = parsed.voiceId;
  if (parsed.seId) frame.seId = parsed.seId;
  if (parsed.bgm === BGM_DEFAULT) delete frame.bgm;
  else if (parsed.bgm) frame.bgm = parsed.bgm;
  // A line shows an item or takes one out (parseStoryTags and content:build refuse both on one line; the last read wins
  // here, as for a choice's tags and its line's).
  if (parsed.itemShow) {
    frame.itemShow = parsed.itemShow;
    delete frame.itemOut;
  }
  if (parsed.itemOut) {
    frame.itemOut = parsed.itemOut;
    delete frame.itemShow;
  }
  if (parsed.weather === WEATHER_STOP) delete frame.weather;
  else if (parsed.weather) frame.weather = parsed.weather;
  if (parsed.tint === "on") delete frame.tint;
  else if (parsed.tint === "off") frame.tint = "off";
  if (parsed.minigame) frame.minigame = parsed.minigame;
  if (parsed.ambience === BGM_DEFAULT) delete frame.ambience;
  else if (parsed.ambience) frame.ambience = parsed.ambience;
  if (parsed.localWordIds) frame.localWordIds = [...new Set([...(frame.localWordIds ?? []), ...parsed.localWordIds])];
  if (parsed.termIds) frame.termIds = [...new Set([...(frame.termIds ?? []), ...parsed.termIds])];
  // A line's own `# exhibit:` comes after its choice's (the last read wins, as for the item cards).
  if (parsed.exhibit) frame.exhibit = parsed.exhibit;
  if (parsed.mentionOff) frame.mentionOff = true;
}

/** What the scene tags put on a frame. */
export type FrameStaging = Pick<StoryFrame, "recall" | "recallKept" | "remembered" | "phone" | "letter" | "quiet" | "stand" | "itemShow" | "itemOut" | "leave"
  | "together" | "exhibit">;

/**
 * The parts of a frame that last from their line to the scene's end (`# bgm:`, `# weather:`, `# tint:`, `# ambience:`):
 * each frame of a scene starts with the frame's before it (a scene's quiz call returns to the frame it stopped at).
 */
export const STICKY_KEYS = ["bgm", "weather", "tint", "ambience"] as const;
export type FrameSticky = Pick<StoryFrame, (typeof STICKY_KEYS)[number]>;

/** The sticky parts of a frame (or of what keeps them, a battle over its call), the absent ones left out. */
export function stickyOf(from: FrameSticky | null | undefined): FrameSticky {
  const sticky: FrameSticky = {};
  if (!from) return sticky;
  for (const key of STICKY_KEYS) {
    const value = from[key];
    if (value !== undefined) Object.assign(sticky, { [key]: value });
  }
  return sticky;
}

/**
 * The staging of a frame from its own scene tags (`tagged`: what its tags read, a phone or a letter without earlier
 * lines) and the frame before it in the same scene (none at a scene's start, nor after a battle's call):
 * - `# stand:` lasts until the next one, `# quiet: scene` to the scene's end (`# quiet: line` then adds nothing);
 * - a phone message comes after the messages of the frame before it when that was one too (an unbroken run of phone
 *   lines: a line without `# phone:` ends it), a letter's line after the lines of the frame before it when that was
 *   written on the same kind of paper; the oldest go first beyond STACK_MAX;
 * - a `# recall:` of the same picture as the frame before it is kept (`recallKept`: the picture stays up, its sound
 *   does not ring again; 2026-11-16);
 * - when no new line was read (the story stopped at a choice or its end first), the line on screen is the previous
 *   one: it keeps that line's recall, whether it is remembered (`# remembered`), phone, letter, quiet, item cards
 *   (`# item_show:`, `# item_out:`), exhibit (`# exhibit:`), who left at it (`# leave:`) and who stood together from it (`# together:`).
 */
export function stageFrame(tagged: FrameStaging, previous: (FrameStaging & Pick<StoryFrame, "speaker" | "speakerPersonId" | "text">) | undefined,
  lineRead: boolean): FrameStaging {
  const stand = tagged.stand ?? previous?.stand;
  const shown = (staging: FrameStaging): FrameStaging => Object.fromEntries(Object.entries({ ...staging, stand })
    .filter(([, value]) => value !== undefined)) as FrameStaging;
  if (!lineRead && previous)
    return shown({ recall: previous.recall, recallKept: previous.recallKept, remembered: previous.remembered, phone: previous.phone,
      letter: previous.letter, quiet: previous.quiet, itemShow: previous.itemShow, itemOut: previous.itemOut, leave: previous.leave,
      together: previous.together, exhibit: previous.exhibit });
  const before = previous?.text ? previous : undefined;
  const phoneEarlier = tagged.phone && before?.phone
    ? [...(before.phone.earlier ?? []), { side: before.phone.side, speaker: before.speaker,
      ...(before.speakerPersonId ? { personId: before.speakerPersonId } : {}), text: before.text }].slice(-STACK_MAX) : [];
  const letterEarlier: LetterEarlier[] = tagged.letter && before?.letter?.kind === tagged.letter.kind
    ? [...(before.letter.earlier ?? []),
      before.letter.translationJa ? { text: before.text, translationJa: before.letter.translationJa } : before.text].slice(-STACK_MAX) : [];
  return shown({
    recall: tagged.recall,
    recallKept: tagged.recall !== undefined && before?.recall === tagged.recall ? true : undefined,
    remembered: tagged.remembered,
    phone: tagged.phone && { side: tagged.phone.side, ...(phoneEarlier.length ? { earlier: phoneEarlier } : {}) },
    letter: tagged.letter && { kind: tagged.letter.kind, ...(tagged.letter.translationJa ? { translationJa: tagged.letter.translationJa } : {}),
      ...(letterEarlier.length ? { earlier: letterEarlier } : {}) },
    quiet: previous?.quiet === "scene" ? "scene" : tagged.quiet,
    itemShow: tagged.itemShow,
    itemOut: tagged.itemOut,
    leave: tagged.leave,
    together: tagged.together,
    exhibit: tagged.exhibit,
  });
}

/** Read the story to its next line (the frame keeps the previous frame's text, speaker, background, music, weather, tint and ambience). */
export function readStoryFrame(
  story: Story,
  context: TagContext,
  previous?: StoryFrame,
  choiceTags: readonly string[] = [],
  initialBackground = DEFAULT_BACKGROUND_ID,
  /** Say whether the line came from inside this knot (StoryStep.inKnot). */
  originKnot?: string,
  /** The sticky parts of a fresh frame (no `previous`): `# bgm:`, `# weather:`… kept over a call. */
  initialSticky?: FrameSticky,
): StoryStep {
  const frame: StoryFrame = {
    text: previous?.text ?? "",
    speaker: previous?.speaker ?? "narrator",
    ...(previous?.speakerPersonId ? { speakerPersonId: previous.speakerPersonId } : {}),
    ...(previous?.unnamed ? { unnamed: true as const } : {}),
    ...stickyOf(previous ?? initialSticky),
    background: previous?.background ?? initialBackground,
    emotion: "neutral",
    choices: [],
    ended: false,
  };
  readTags(choiceTags, frame, context);
  // Ink may emit metadata-only lines. Read those without adding an empty UI step.
  let iterations = 0;
  let lineRead = false;
  let inKnot: boolean | undefined;
  while (story.canContinue) {
    if (++iterations > 200)
      throw new Error("シナリオの進行を確認してください。");
    const read = withLineOrigin(story, originKnot, () => story.Continue()?.trim() ?? "");
    const text = read.result;
    readTags(story.currentTags ?? [], frame, context);
    if (text) {
      frame.text = text;
      lineRead = true;
      inKnot = read.inKnot;
      break;
    }
  }
  // No new line: the line on screen is the previous one, whose voice and sound have played already.
  if (!lineRead) {
    delete frame.voiceId;
    delete frame.seId;
    // The line on screen keeps its Japanese.
    if (previous?.japanese) frame.japanese = previous.japanese;
  }
  const staging = stageFrame(frame, previous, lineRead);
  for (const key of ["recall", "recallKept", "remembered", "phone", "letter", "quiet", "stand", "itemShow", "itemOut", "leave", "together", "exhibit"] as const)
    delete frame[key];
  Object.assign(frame, staging);
  // A line's large photo takes the place of its item card (2026-11-25 user request: the card covered the print, and a card
  // kept on the next line outlived it, so the photo was never seen): the line shows the photo alone, and a card the next
  // line keeps comes then (an item taken out goes back into the bag as the photo's line comes).
  if (lineRead && photoShowsLarge(frame.photo)) {
    delete frame.itemShow;
    delete frame.itemOut;
  }
  // A line's exhibit (旅の展示室, 2026-12-13) shows above the window where a large photo would: the line shows the exhibit,
  // its photo goes to the small card (still into the album) and its item cards wait, as for a large photo.
  if (lineRead && frame.exhibit) {
    if (photoShowsLarge(frame.photo)) frame.photo = { ...frame.photo, show: "small" };
    delete frame.itemShow;
    delete frame.itemOut;
  }
  frame.choices = storyChoicesOf(story, context);
  if (frame.choices.some((choice) => choice.call) && frame.choices.length !== 1)
    throw new Error("バトルの呼び口は、ほかの選択肢と一緒に出せません。");
  frame.ended = !story.canContinue && frame.choices.length === 0;
  return { storyState: story.state.ToJson(), frame, lineRead, ...(originKnot ? { inKnot: inKnot ?? false } : {}) };
}

/** Choice tags are presentation/identity metadata. Old choices keep their original shape. */
export function storyChoicesOf(story: Story, context: TagContext): StoryFrame["choices"] {
  return story.currentChoices.map(({ index, text, tags }) => {
    const parsed = parseStoryTags(tags ?? [], context);
    return {
      index,
      text: text.trim(),
      ...(parsed.optionId ? { optionId: parsed.optionId } : {}),
      ...(parsed.call ? { call: parsed.call } : {}),
    };
  });
}
