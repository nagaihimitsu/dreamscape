import { storyFrom } from "./ink-story";
import type { Choice } from "inkjs/engine/Choice";
import { requiredLeaves, type Condition, type Leaf } from "../src/content/condition-schemas";
import { parseConditionText } from "../src/content/condition-text";
import type { SceneDone, SceneOption } from "../src/content/scene-schemas";
import { parseStoryTags, type LetterKind, type PhoneSide, type StoryTags, type TagContext } from "../src/content/tags";
import { availableOutcome } from "../src/minigames/fallback";
import { miniGameDefinition } from "../src/minigames/registry";
import { miniGameOptionId, miniGameOutcomeIds, type MiniGameTag } from "../src/minigames/tag";
import type { MiniGameUse } from "../src/minigames/uses";
import type { SceneKind, StoryStateCatalog } from "../src/content/scene-schemas";
import { sceneStageOf, stageAfter, stageExit, standsOnStage, stageLine, type Stage, type StageScene } from "../src/components/scene-stage";
import type { Speaker } from "../src/story/frame-reader";
import { bindItemReader } from "../src/story/items";
import { bindMemoryReader } from "../src/story/memory";
import { checkLinesWithoutChoice, latinNameValues } from "./ink-validation";
import { condWalk } from "./scene-conditions";
import type { DialogueObserver } from "./dialogue-line-validation";

// The full-branch walk of one scene (the unified event design, stage 3a, 3.3 check 6), for the
// scenes of the place files (each a knot; a story of one scene in its own file was removed in docs/16 stage 4c-5).
// It starts at the scene's knot, sets the scene's cond("…") texts true and
// false (all false, all true, each alone true: condWalk), takes every choice with both
// reaction results when a choice has a profile, and stops the build when:
// - a path stops without an end (no choice, no end) or reads 1,000 lines without a choice (A27);
// - a path meets two `then:` (the head's counts; A8);
// - a choice point can be reached in a state where no choice can be chosen (A10): a choice counts
//   when it needs nothing, or when what it needs is guaranteed (the head's `# when:` and the cond texts
//   read true on the path; minus the items given or used before on the path, and, for money, the
//   payments and gains of the choices before it on the path: docs/13 4.2, one rule for every need);
// - a choice without `# option:` has effects (readPlaceFile already stops it) or an option ID the
//   table does not know.
// The walk applies the scene's own effects as it goes: after `# give: X`, `item X held` reads false
// and `item X gifted` true; after `# set: F`, `flag F` true.
// - a line's `# minigame:` (docs/13 3.4) is not followed by a choice set right after its line, its choice set is not one
//   choice per outcome of the game (by option ID; a quiz's or reasoning's call is none), an outcome may not be choosable
//   there and the game's fallbacks reach no outcome that always is (checkMiniGameChoices), or 「おまかせ」 never leaves it
//   (its auto outcome, or a fallback おまかせ may take, comes back to the same game without another choice set). Every walk reads mini-games (TagContext.miniGames true); a confession date's walk passes
//   "confession", which refuses them (docs/13 1.4). The uses found go to `onMiniGame` (generated/minigame-uses.json).
// Warnings (not stopped): a choice point with only 「また今度」 and choices needing items not guaranteed there; a
// mini-game whose 「おまかせ」 outcome is a 「また今度」 choice (おまかせ then never finishes the scene).
//
// A scene's quiz and reasoning quiz (docs/17 stage 2, `calls`): the walk answers its calls as the game does (modules.ink): each
// `-> quiz(n) ->` (the n-th quiz block of the knot, read out by the build: scripts/quiz-blocks.ts) right and wrong, each `-> reasoning ->` with every action (B: press, evidence success and failure; C:
// success and failure), and stops the build when a path calls quiz out of order or not 1..n once each (A16), meets the
// reasoning stop elsewhere than after quiz(roundIndex) (the data file's "scenes" `reasoning`), ends without it, or when a state
// is reached from which the scene never ends (for example `-> stop` after the evidence's success too; decision 35). A path that comes
// back to a state already walked (the stop point after a press) is walked once. A scene's observation (`-> observe ->`; docs/17
// stage 3a) returns as the player goes on; a scene with `# observe:` must meet it on some path, and one without may not call it.

export type SceneWalkInput = {
  compiled: string;
  /** The knot (or knot.stitch) the scene starts at; the file's top when undefined. */
  start?: string;
  label: string;
  context: TagContext;
  /** The variables the game sets (only those the story declares are set). */
  variables: Record<string, string | number | boolean>;
  /** The cond texts the scene reads (the walk sets each true and false). */
  conds: readonly string[];
  options: readonly SceneOption[];
  /** The scene's head `# when:` (what it guarantees). */
  when?: Condition;
  /** The head's own `then:` (counted on every path). */
  headThen?: boolean;
  /** What the scene keeps back to pay when done (an inserted scene's `# on_done: money -X`). */
  done?: SceneDone;
  itemIds: readonly string[];
  memoryIds: readonly string[];
  observe?: DialogueObserver;
  /** Romance choice points: the knot whose choice points are counted (a date's own knot) and how many each path must meet (A14). */
  romanceChoices?: { knot: string; count: number };
  /**
   * A scene's quiz and reasoning quiz (docs/17 stage 2): how many quiz blocks it calls and its reasoning, if it has one; `observe`: it
   * has `# observe:` (its `-> observe ->` opens the landmark's observation; docs/17 stage 3a).
   */
  calls?: { quizzes: number; reasoning?: { kind: "contradiction" | "connection"; roundIndex: number }; observe?: boolean };
  onWarning?: (message: string) => void;
  /**
   * Who stands on the scene's stage (src/components/scene-stage.ts): its kind, the figure of `# speaker: enemy` (the
   * scene's `# person:` with a figure) and the people's figures. With it, a line's `# leave:` that
   * names someone not on the stage there is warned (walkStage).
   */
  stage?: { kind: SceneKind; enemyFigure?: string; people: StoryStateCatalog["people"] };
  /** The scene a mini-game use belongs to (its ID and kind, the story file), and where the walk reports each use it meets. */
  scene?: { id: string; kind: SceneKind; storyId: string };
  onMiniGame?: (use: MiniGameUse) => void;
};

/** Where a stopped story is: its choices' source and the tunnels they return through (a call's site, not only the call's knot). */
function stopKey(choices: readonly Choice[]): string {
  return choices.map((choice) => `${choice.sourcePath}@${(choice.threadAtGeneration?.callstack ?? [])
    .map((element) => `${element.currentPointer.path?.toString()}:${element.currentPointer.index}`).join(">")}`).join("/");
}

const sameLeaf = (left: Leaf, right: Leaf) => JSON.stringify(left) === JSON.stringify(right);

/**
 * A mini-game's choice set (`# minigame:`, 2026-11-13): one choice per outcome of the game, by option ID (the outcome, or
 * `<prefix>_<outcome>`), nothing else. The game ends on an outcome whatever the player has, so each outcome is always
 * choosable there (no `# requires:`, gift, use or payment that is not guaranteed there), or the game declares fallbacks for
 * it (definition `fallback`) that reach one that always is: the play then takes that one (docs/13 4.2). So at least one
 * outcome always is. Returns the option IDs 「おまかせ」 may take: its outcome's, and its fallbacks' up to an always choosable one.
 */
function checkMiniGameChoices(tag: MiniGameTag, choices: readonly { text: string; optionId?: string; choosable: boolean; later: boolean }[], label: string,
  warn: (message: string) => void): string[] {
  const outcomes = miniGameOutcomeIds(tag.id);
  const expected = outcomes.map((outcome) => miniGameOptionId(tag, outcome));
  const written = choices.map((choice) => choice.optionId);
  const missing = expected.filter((id) => !written.includes(id));
  const extra = choices.filter((choice) => !choice.optionId || !expected.includes(choice.optionId))
    .map((choice) => choice.optionId ?? `「${choice.text}」 (no # option:)`);
  if (missing.length || extra.length)
    throw new Error(`The choice set of # minigame: ${tag.id} in ${label} needs one choice per outcome, by # option: ${expected.join(", ")}` +
      `${missing.length ? `; missing: ${missing.join(", ")}` : ""}${extra.length ? `; not an outcome: ${extra.join(", ")}` : ""}`);
  const definition = miniGameDefinition(tag.id)!;
  const sure = outcomes.filter((outcome) => choices.find((choice) => choice.optionId === miniGameOptionId(tag, outcome))?.choosable);
  const stranded = outcomes.filter((outcome) => availableOutcome(definition, outcome, sure) === null);
  if (stranded.length) {
    const fallbacks = definition.outcomes.filter((outcome) => outcome.fallback).map((outcome) => `${outcome.id} → ${outcome.fallback}`);
    throw new Error(`An outcome of # minigame: ${tag.id} in ${label} may not be choosable (${stranded.map((outcome) => miniGameOptionId(tag, outcome)).join(", ")}), ` +
      `and ${fallbacks.length ? `the game's fallbacks (${fallbacks.join(", ")}) reach no outcome that always is` : "the game declares no fallback for it"}: ` +
      "the game ends on an outcome whatever the player has, so guarantee what that choice needs there (# requires:, # give:, # use:, a payment, a then: " +
      "move; by a # when: in the head or a cond(\"…\") on the way), or give the game's outcome a fallback (definition outcomes' fallback, docs/13 4.2)");
  }
  if (choices.some((choice) => choice.later && choice.optionId === miniGameOptionId(tag, tag.auto)))
    warn(`# minigame: ${tag.id} in ${label}: its 「おまかせ」 outcome ${tag.auto} is a 「また今度」 choice (# later), so with ⚙設定's おまかせ the scene never ` +
      "ends there; give auto another outcome if the story should go on");
  // 「おまかせ」 takes its outcome, or (when that one may be greyed) the fallbacks up to an always choosable one.
  const autoWay: string[] = [];
  for (let outcome: string | undefined = tag.auto; outcome !== undefined && !autoWay.includes(miniGameOptionId(tag, outcome));) {
    autoWay.push(miniGameOptionId(tag, outcome));
    outcome = sure.includes(outcome) ? undefined : definition.outcomes.find((item) => item.id === outcome)?.fallback;
  }
  return autoWay;
}

/** What a line's tags give its stage, gathered from its tag lines without text (frame-reader.ts reads them into the line after). */
type LineStaging = { leave: string[]; together?: string[]; phone?: PhoneSide; letter?: LetterKind; remembered?: boolean; heroineReaction: boolean;
  enemyReaction: boolean; emotion: boolean };
const noStaging = (): LineStaging => ({ leave: [], heroineReaction: false, enemyReaction: false, emotion: false });
function gatherStaging(staging: LineStaging, tags: StoryTags): void {
  staging.leave.push(...(tags.leave ?? []).filter((who) => !staging.leave.includes(who)));
  if (tags.together) staging.together = tags.together;
  // `# remembered` goes with the `# speaker:` beside it, as frame-reader.ts reads it.
  if (tags.speaker) staging.remembered = !!tags.remembered;
  if (tags.phone) staging.phone = tags.phone;
  if (tags.letter) staging.letter = tags.letter;
  staging.heroineReaction ||= !!tags.reactions?.heroine;
  staging.enemyReaction ||= !!tags.reactions?.enemy;
  staging.emotion ||= tags.emotion !== undefined;
}

/**
 * The stage after a line the walk reads (src/components/scene-stage.ts), warning about each `# leave:` naming someone
 * who does not stand there at the line (with the line's own comings: they may say the line they leave on). The cues are
 * the ones the screens read from the line's tags: her reaction (which brings her back after her `# leave:` in a scene
 * that has her from the start), the enemy's (in an arrival or epilogue only with a figure; a guide reads none), and in a
 * bare `# scene` an emotion on the narration (hers) or on the enemy's line (theirs). A reaction keyed by its text
 * in presentation/dialogue-reactions.json is not read here. A line's `# together:` (2026-11-15; three 2026-11-20) must
 * name two or three people who stand there: it stops the build for a person without a figure, the enemy where the scene
 * has none for them, and two names of one figure (checkTogether).
 */
function walkStage(previous: Stage | undefined, line: { speaker: Speaker; personId?: string; staging: LineStaging },
  stage: NonNullable<SceneWalkInput["stage"]>, scene: StageScene, warn: (problem: string) => void): Stage {
  const { kind } = stage;
  const { staging, speaker } = line;
  const talk = kind === "scene";
  const cues = {
    heroine: staging.heroineReaction || (talk && staging.emotion && speaker === "narrator"),
    enemy: talk ? staging.enemyReaction || (staging.emotion && speaker === "enemy")
      : kind !== "guide" && staging.enemyReaction && (kind === "date" || !!stage.enemyFigure),
  };
  if (staging.together) checkTogether(staging.together, stage.people, scene, kind);
  const frame = { speaker, ...(line.personId ? { speakerPersonId: line.personId } : {}),
    ...(staging.phone ? { phone: { side: staging.phone } } : {}), ...(staging.letter ? { letter: { kind: staging.letter } } : {}),
    ...(staging.remembered ? { remembered: true as const } : {}), ...(staging.together ? { together: staging.together } : {}) };
  const arrived = stageAfter(previous, stageLine(frame, stage.people, cues), scene);
  for (const who of staging.leave) {
    const exit = stageExit(who, stage.people);
    if (!exit) warn(`# leave: ${who}: the person has no figure (characterId in progression/story.json people), so never stands on the stage`);
    else if (!standsOnStage(arrived, exit, scene))
      warn(`# leave: ${who}: ${who === "enemy" ? "the scene's enemy" : who === "heroine" ? "the heroine" : "the person"} is not on the stage there, so the tag takes no one off`);
  }
  return stageAfter(previous, stageLine({ ...frame, leave: staging.leave }, stage.people, cues), scene);
}

const KIND_JA: Record<SceneKind, string> = { scene: "場面", date: "デート", guide: "観光案内" };

/**
 * Throws when a line's `# together:` names someone who cannot stand opposite her in this scene (2026-11-15; the tag's form,
 * two or three different IDs of enemy or declared people, is parseStoryTags'): a person without a figure (characterId in
 * progression/story.json people), the enemy where the scene has no figure for `# speaker: enemy` (a date, a guide, a
 * scene without a `# person:` with a figure), or two names of the same figure (a person's other name). Japanese first.
 */
function checkTogether(together: readonly string[], people: StoryStateCatalog["people"], scene: StageScene, kind: SceneKind): void {
  const figures = together.map((who) => {
    if (who === "enemy") {
      if (!scene.enemyFigure)
        throw new Error(`# together: の enemy は、この${KIND_JA[kind]}の場面では向かいに立ちません（${kind === "date" || kind === "guide"
          ? "デートと観光案内の enemy には絵がありません" : "場面の頭の # person: に絵のある人がいません"}）。その人の人物ID を書いてください` +
          `（# together: enemy: the scene's enemy has no figure here）。`);
      return scene.enemyFigure;
    }
    const figure = people.find((person) => person.id === who)?.characterId;
    if (!figure)
      throw new Error(`# together: の ${who} には絵がないので、向かいに立ちません。progression/story.json の people で characterId を付けるか、` +
        `絵のある人を書いてください（# together: ${who} has no figure）。`);
    return figure;
  });
  const twice = figures.findIndex((figure, index) => figures.indexOf(figure) !== index);
  if (twice >= 0) {
    const same = together.filter((_, index) => figures[index] === figures[twice]);
    throw new Error(`# together: の ${same.join(" と ")} は、同じ絵の人です（同じ人の別の呼び名など）。別々の人を書いてください` +
      `（# together: ${same.join(" ")} name one figure, ${figures[twice]}）。`);
  }
}

/** Walk every path of the scene; returns the number of paths. */
export function walkScene(walked: SceneWalkInput): number {
  // Every scene the walk reads may play a mini-game (docs/13 1.3), but a confession date (docs/13 1.4).
  const input = { ...walked, context: { ...walked.context, miniGames: walked.context.miniGames === "confession" ? "confession" as const : true } };
  const optionById = new Map(input.options.map((option) => [option.id, option]));
  const headLeaves = input.when ? requiredLeaves(input.when) : [];
  const reserveMoney = Math.max(0, -(input.done?.money ?? 0));
  /** The least money the leaves guarantee: their largest `money >= N`. */
  const moneyFloorOf = (leaves: readonly Leaf[]) => Math.max(0, ...leaves.flatMap((leaf) =>
    "money" in leaf && leaf.money.atLeast !== undefined ? [leaf.money.atLeast] : []));
  const parsedConds = new Map(input.conds.map((text) => [text, parseConditionText(text)]));
  const profiled = input.options.some((option) => option.profile);
  const { assignments } = condWalk(input.conds);
  let routes = 0;
  const warned = new Set<string>();
  const warn = (message: string) => { if (!warned.has(message)) { warned.add(message); input.onWarning?.(message); } };
  const stageScene = input.stage ? sceneStageOf(input.stage.kind, input.stage.enemyFigure) : undefined;

  // Each cond assignment, both reactions of a profiled choice, and each value of the name in Latin letters the story reads.
  const latinValues = latinNameValues(input.compiled);
  // Whether a path met the scene's observation (`-> observe ->`; docs/17 stage 3a).
  let observed = false;
  for (const assignment of assignments) for (const result of profiled ? ["positive", "negative"] : [undefined]) for (const latin of latinValues) {
    type Path = { saved: string;
      /** The choice to take once `saved` is loaded, after setting `variables` (the step from a choice point's checkpoint is
       * taken by the path's own story: building a story for the step alone doubled a walk's stories, 2026-11-30). */
      choose?: { index: number; variables?: Record<string, string | number | boolean> };
      overrides: Record<string, boolean>; trueTexts: string[]; spent: string[]; thens: number; romance: number; speaker: Speaker;
      /** The scene's quizzes called so far, its score and whether it reached its reasoning stop. */
      quizzes: number; score: number; reasoned: boolean;
      /** What the choices before on the path paid (negative) or gave (positive): money. */
      money: number;
      /** The mini-games passed since the last other choice set, each left by its 「おまかせ」 outcome (their choice points). */
      autoChain: string[];
      /** The person of the speaker's `# speaker: <person ID>`, kept as the frame keeps it; who stands on the stage (input.stage). */
      personId?: string; stage?: Stage };
    // A quiz scene's states (its stop points, by where they stop and what the path holds) and where each goes: every one must reach the end.
    const graph = new Map<string, { next: Set<string>; where: string }>();
    const edge = (from: string, to: string) => graph.get(from)?.next.add(to);
    const make = (overrides: Record<string, boolean>, trueTexts: string[]) => {
      const story = storyFrom(input.compiled);
      story.onError = (message) => { throw new Error(message); };
      bindMemoryReader(story, [], input.memoryIds);
      bindItemReader(story, {}, input.itemIds);
      story.BindExternalFunction("cond", (text: unknown) => {
        if (typeof text !== "string" || !Object.hasOwn(assignment, text)) throw new Error(`Unknown cond text: ${String(text)}`);
        const value = Object.hasOwn(overrides, text) ? overrides[text] : assignment[text];
        if (value && !trueTexts.includes(text)) trueTexts.push(text);
        return value;
      }, true);
      return story;
    };
    const first = make({}, []);
    for (const [name, value] of Object.entries({ player_name: "検証主人公", player_name_latin: latin, heroine_name: "検証ヒロイン", player_address: "検証主人公さん", ...input.variables }))
      if (first.variablesState.GlobalVariableExistsWithName(name)) first.variablesState.$(name, value);
    if (result && first.variablesState.GlobalVariableExistsWithName("romance_result")) first.variablesState.$("romance_result", result);
    if (input.start) first.ChoosePathString(input.start);
    const seen = new Set<string>();
    const quiz = input.calls;
    const visit = (path: Path, choiceTags: readonly string[], from = "") => {
      const trueTexts = [...path.trueTexts];
      const story = make(path.overrides, trueTexts);
      story.state.LoadJson(path.saved);
      if (path.choose) {
        for (const [name, value] of Object.entries(path.choose.variables ?? {})) story.variablesState.$(name, value);
        story.ChooseChoiceIndex(path.choose.index);
      }
      const metadata = parseStoryTags(choiceTags, input.context);
      let speaker = metadata.speaker ?? path.speaker;
      let personId = metadata.speaker ? metadata.speakerPersonId : path.personId;
      let explicitEmotion = metadata.emotion !== undefined;
      let lines = 0;
      // Who stands on the stage, line by line (a choice's tags belong to the line after it, as the frame reads them).
      let stage = path.stage;
      let staging = noStaging();
      gatherStaging(staging, metadata);
      // The last line's # minigame: (a tag line without text belongs to the next line, as the frame reads it).
      let game: { tag: MiniGameTag; line: string } | undefined;
      while (story.canContinue) {
        checkLinesWithoutChoice(++lines);
        const text = story.Continue()?.trim() ?? "";
        const tags = parseStoryTags(story.currentTags ?? [], input.context);
        if (tags.speaker) {
          speaker = tags.speaker;
          personId = tags.speakerPersonId;
        }
        if (tags.emotion !== undefined) explicitEmotion = true;
        gatherStaging(staging, tags);
        if (quiz && tags.effects.length) throw new Error(`A quiz scene's lines take no # effect: (${input.label}); a choice's tags say what it does`);
        if (text && game?.line) throw new Error(`# minigame: ${game.tag.id} in ${input.label} is on the line "${game.line}", but the line "${text}" comes ` +
          `after it: write # minigame: on the line right before the choice set it plays`);
        if (tags.minigame) game = { tag: tags.minigame, line: text };
        else if (text && game) game.line = text;
        if (text) { input.observe?.(text, speaker, explicitEmotion); explicitEmotion = false; }
        if (text && input.stage && stageScene) {
          const shown = text.length > 30 ? `${text.slice(0, 30)}…` : text;
          try {
            stage = walkStage(stage, { speaker, ...(personId ? { personId } : {}), staging }, input.stage, stageScene,
              (problem) => warn(`${problem} (${input.label}, the line "${shown}")`));
          } catch (error) {
            throw new Error(`${(error as Error).message}（${input.label} の行「${shown}」）`, { cause: error });
          }
        }
        if (text) staging = noStaging();
      }
      const choices = story.currentChoices;
      if (game && !choices.length)
        throw new Error(`# minigame: ${game.tag.id} in ${input.label} is not followed by a choice set (the line "${game.line}"): the game takes one of the choices right after its line`);
      if (choices.some((choice) => parseStoryTags(choice.tags ?? [], input.context).minigame))
        throw new Error(`# minigame: is written on a choice in ${input.label}: write it on the line right before the choice set`);
      const calls = choices.map((choice) => parseStoryTags(choice.tags ?? [], input.context).call);
      const gameAt = game ? stopKey(choices) : "";
      if (game) {
        if (calls.some(Boolean))
          throw new Error(`# minigame: ${game.tag.id} in ${input.label} comes right before a quiz's or reasoning's call: a mini-game takes a choice set ` +
            "of its outcomes; put it on a line before or after the quiz (docs/13 1.3)");
        if (path.autoChain.includes(gameAt))
          throw new Error(`「おまかせ」 never leaves # minigame: ${game.tag.id} in ${input.label}: its auto outcome ${game.tag.auto} comes back to the ` +
            "same game without another choice set on the way, so a player with ⚙設定's おまかせ cannot go on; give auto an outcome that leads on (docs/13 3.4)");
        const knot = choices[0].sourcePath?.split(".")[0];
        if (input.scene) input.onMiniGame?.({ sceneId: input.scene.id, kind: input.scene.kind, storyId: input.scene.storyId, ...(knot ? { knot } : {}),
          game: game.tag.id, auto: game.tag.auto, ...(game.tag.prefix ? { prefix: game.tag.prefix } : {}), ...(game.tag.bg ? { bg: game.tag.bg } : {}),
          ...(game.tag.art ? { art: { ...game.tag.art } } : {}), ...(game.tag.params ? { params: { ...game.tag.params } } : {}),
          ...(game.tag.retry ? { retry: true as const } : {}), ...(stage?.opposite ? { person: stage.opposite.figure } : {}), line: game.line });
      }
      if (calls.some(Boolean) && choices.length !== 1) throw new Error(`A quiz's call is offered with other choices in ${input.label}: write a quiz block and -> reasoning -> on their own lines`);
      if (!choices.length) {
        if (path.thens > 1) throw new Error(`A path of ${input.label} meets ${path.thens} then: (at most one per path, the head's counted; A8)`);
        if (input.romanceChoices && path.romance !== input.romanceChoices.count)
          throw new Error(`Expected ${input.romanceChoices.count} romance choice moments in ${input.label}; a path meets ${path.romance}`);
        if (quiz && path.quizzes !== quiz.quizzes)
          throw new Error(`A path of ${input.label} ends after ${path.quizzes ? `quiz(${path.quizzes})` : "no quiz"}: every path asks the knot's quiz blocks 1..${quiz.quizzes} once each, in order (A16)`);
        if (quiz?.reasoning && !path.reasoned)
          throw new Error(`A path of ${input.label} ends without -> reasoning ->: a reasoning quiz stops there after quiz(${quiz.reasoning.roundIndex}) on every path`);
        edge(from, "end");
        routes++;
        return;
      }
      const call = calls[0];
      if (call === "observe" && !quiz?.observe)
        throw new Error(`-> observe -> needs # observe: <landmark> in the scene's head: ${input.label} has none (docs/17 stage 3a)`);
      if (call && !quiz) throw new Error(`-> ${call === "quiz" ? "quiz(n)" : "reasoning"} -> is a call of a scene's quiz (a quiz block, -> reasoning ->): ${input.label} has none`);
      const key = quiz
        ? `${stopKey(choices)}|${JSON.stringify(path.overrides)}|${path.thens}|${path.quizzes}|${path.score}|${path.reasoned}|${path.money}|` +
          `${["reasoning_action", "evidence_result", "romance_result"].map((name) => String(story.variablesState.$(name))).join(",")}`
        : `${story.state.currentPathString}|${JSON.stringify(path.overrides)}|${path.thens}|${path.romance}|${path.money}|${choices.map((choice) => choice.text).join("/")}`;
      if (quiz) {
        edge(from, key);
        if (!graph.has(key)) graph.set(key, { next: new Set(), where: call === "quiz" ? `quiz(${path.quizzes + 1})` : call === "reasoning" ? `the reasoning stop` :
          call === "observe" ? "the observation" :
          `the choice "${choices[0].text.trim()}" after ${path.quizzes ? `quiz(${path.quizzes})` : "the start"}` });
      }
      if (seen.has(key)) { routes++; return; }
      seen.add(key);
      if (call && quiz) {
        const checkpoint = story.state.ToJson();
        const answer = (variables: Record<string, string | number | boolean>, next: Partial<Path>) => {
          // The game starts a fresh frame after a call; the opponent asks the quiz on the stage (a cue).
          visit({ ...path, ...next, saved: checkpoint, choose: { index: 0, variables }, speaker: "narrator", personId: undefined,
            ...(stageScene ? { stage: stageAfter(stage, { enemyCue: true }, stageScene) } : {}) }, [], key);
        };
        // The observation (docs/17 stage 3a): the scene reads on from it as the player goes on (no answer is passed).
        if (call === "observe") {
          observed = true;
          visit({ ...path, saved: checkpoint, choose: { index: 0 }, speaker: "narrator", personId: undefined, stage }, [], key);
          return;
        }
        if (call === "quiz") {
          const arg = story.variablesState.$("call_arg");
          if (arg !== path.quizzes + 1)
            throw new Error(`A path of ${input.label} calls quiz(${String(arg)}) where quiz(${path.quizzes + 1}) comes next: ask the knot's quiz blocks 1..${quiz.quizzes} once each, in order (A16)`);
          if (path.quizzes + 1 > quiz.quizzes)
            throw new Error(`A path of ${input.label} calls quiz(${path.quizzes + 1}), but its quiz has ${quiz.quizzes} questions (A16)`);
          if (quiz.reasoning && path.quizzes === quiz.reasoning.roundIndex && !path.reasoned)
            throw new Error(`A path of ${input.label} calls quiz(${path.quizzes + 1}) before -> reasoning ->: the scene's reasoning comes ` +
              `before question ${quiz.reasoning.roundIndex + 1} (roundIndex ${quiz.reasoning.roundIndex}), after quiz(${quiz.reasoning.roundIndex})`);
          for (const correct of [false, true])
            answer({ quiz_correct: correct, answer_correct: correct, quiz_score: path.score + Number(correct), battle_score: path.score + Number(correct) },
              { quizzes: path.quizzes + 1, score: path.score + Number(correct) });
          return;
        }
        if (!quiz.reasoning) throw new Error(`-> reasoning -> in ${input.label}: it has no reasoning (a scene's is in its data file's "scenes"; a reasoning quiz B or C stops there)`);
        if (path.quizzes !== quiz.reasoning.roundIndex)
          throw new Error(`A path of ${input.label} meets -> reasoning -> after ${path.quizzes ? `quiz(${path.quizzes})` : "no quiz"}: the scene's reasoning comes ` +
            `after quiz(${quiz.reasoning.roundIndex}) and before quiz(${quiz.reasoning.roundIndex + 1}) (roundIndex ${quiz.reasoning.roundIndex})`);
        const actions = [...(quiz.reasoning.kind === "contradiction" ? [{ reasoning_action: "press", evidence_result: "" }] : []),
          { reasoning_action: "evidence", evidence_result: "success" }, { reasoning_action: "evidence", evidence_result: "failure" }];
        for (const variables of actions) answer(variables, { reasoned: true });
        return;
      }
      const guaranteedLeaves: Leaf[] = [...headLeaves, ...trueTexts.flatMap((text) => {
        const condition = parsedConds.get(text);
        return condition ? requiredLeaves(condition) : [];
      })];
      const guaranteed = (leaf: Leaf) => guaranteedLeaves.some((other) => sameLeaf(other, leaf));
      // What the scene's start and the path's true conds guarantee, after the path's own payments and gains.
      const moneyFloor = moneyFloorOf(guaranteedLeaves) + path.money;
      const itemGuaranteed = (item: string) => !path.spent.includes(item) && guaranteed({ item: { id: item, is: "held" } });
      const options = choices.map((choice) => {
        const id = parseStoryTags(choice.tags ?? [], input.context).optionId;
        const option = id === undefined ? undefined : optionById.get(id);
        if (id !== undefined && !option) throw new Error(`Unknown choice option ${id} in ${input.label}`);
        return option;
      });
      const choosable = (option: SceneOption | undefined) => {
        if (!option) return true;
        if (option.requires?.some((condition) => !requiredLeaves(condition).length || requiredLeaves(condition).some((leaf) => !guaranteed(leaf)))) return false;
        for (const item of [option.give?.item, option.use].filter((value): value is string => !!value)) if (!itemGuaranteed(item)) return false;
        // An outfit is hidden once the party has it (choiceDisplay; a shop may sell it first): never sure (2026-11-30: a choice
        // point of outfits alone counted as open, and with every outfit bought it showed no choice and could not go on).
        if (option.outfit) return false;
        // The head's # when: and the path's true conds guarantee money (less what the path paid before); once a then: is decided
        // on the path (the head's or a choice's), or by this choice, what the then: keeps back may take it (2.3): only a choice
        // that spends nothing is sure then.
        const thenKeeps = path.thens > 0 || !!option.then;
        if ((option.money ?? 0) < 0 && -(option.money ?? 0) > (thenKeeps ? 0 : moneyFloor) - reserveMoney) return false;
        // A then: move is never sure (2.3, 4.2): even walking it greys when no way home gets back in time from there (before 21:00, home
        // by 21:00), or when the main part there opens and its admission or payments cannot be paid.
        if (option.then && "move" in option.then) return false;
        return true;
      };
      // The options 「おまかせ」 may take there: its outcome's, and its fallbacks' while that one may be greyed.
      const autoOptions = game ? checkMiniGameChoices(game.tag, choices.map((choice, index) => ({ text: choice.text.trim(),
        optionId: parseStoryTags(choice.tags ?? [], input.context).optionId, choosable: choosable(options[index]), later: !!options[index]?.later })),
      input.label, warn) : [];
      const open = options.filter(choosable);
      if (!open.length)
        throw new Error(`No choice can be chosen at a choice point of ${input.label} (line of "${choices[0].text.trim()}"): every choice needs ` +
          `something not guaranteed there (A10); ${path.thens > 0 || options.some((option) => option?.then)
            ? "after a then: is decided, what it keeps back (the fare home from where it goes, the payments there) may take the money a # when: in the head guarantees, so add a choice that needs nothing"
            : "add a choice that needs nothing, or a # when: in the head that guarantees it"}`);
      const needsItem = (option: SceneOption | undefined) => !!(option?.give || option?.use);
      if (options.every((option) => option?.later || needsItem(option)) && options.some(needsItem) && !open.some(needsItem))
        warn(`Only 「また今度」 and choices that need an item at a choice point of ${input.label} ("${choices[0].text.trim()}"); ` +
          `a # when: item … held in the head guarantees the item`);
      const romanceHere = input.romanceChoices && options.some((option) => option?.knot === input.romanceChoices!.knot) &&
        !options.some((option) => option && option.knot !== input.romanceChoices!.knot);
      const checkpoint = story.state.ToJson();
      choices.forEach((choice, index) => {
        const option = options[index];
        const overrides = { ...path.overrides };
        const spent = [...path.spent];
        for (const item of [option?.give?.item, option?.use].filter((value): value is string => !!value)) {
          spent.push(item);
          overrides[`item ${item} held`] = false;
          overrides[`item ${item} ${option?.give?.item === item ? "gifted" : "used"}`] = true;
        }
        for (const flag of option?.set ?? []) overrides[`flag ${flag}`] = true;
        // A clue the choice records (# clue:; 2026-11-18): a later cond("clue …") of the scene reads it as true.
        for (const id of option?.clues ?? []) overrides[`clue ${id}`] = true;
        visit({ ...path, saved: checkpoint, choose: { index: choice.index }, overrides, trueTexts, spent, thens: path.thens + (option?.then ? 1 : 0),
          autoChain: game && option && autoOptions.includes(option.id) ? [...path.autoChain, gameAt] : [],
          money: path.money + (option?.money ?? 0),
          romance: path.romance + (romanceHere ? 1 : 0), speaker, personId, stage }, choice.tags ?? [], key);
      });
    };
    if (quiz) graph.set("", { next: new Set(), where: "the start" });
    visit({ saved: first.state.ToJson(), overrides: {}, trueTexts: [], spent: [], thens: input.headThen ? 1 : 0, romance: 0, speaker: "narrator", autoChain: [], money: 0,
      quizzes: 0, score: 0, reasoned: false }, []);
    if (quiz) {
      // Every state the quiz scene reaches must still reach its end (a stop point that only comes back to itself would hold the player).
      const ends = new Set<string>(["end"]);
      for (let grown = true; grown;) {
        grown = false;
        for (const [node, { next }] of graph) if (!ends.has(node) && [...next].some((item) => ends.has(item))) { ends.add(node); grown = true; }
      }
      // The deepest such state walked (the start is one too, when every way from it is stuck).
      const stuck = [...graph].reverse().find(([node]) => !ends.has(node));
      if (stuck) throw new Error(`${input.label} never ends from ${stuck[1].where}: every way on from there comes back to it (a quiz scene ends on every path; ` +
        `for example, after the evidence's success the flow goes on instead of -> stop; decision 35)`);
    }
  }
  if (input.calls?.observe && !observed)
    throw new Error(`# observe: needs -> observe -> on some path of ${input.label}: no path meets it (docs/17 stage 3a)`);
  return routes;
}
