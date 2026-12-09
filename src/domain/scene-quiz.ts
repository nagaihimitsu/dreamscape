import { tourismClues } from "../content";
import type { SceneEntry, SceneReasoning } from "../content/scene-schemas";
import { frameCall, nameVariables, readStoryKnotLines, selectStoryChoice, storyCallAt, storyVariables, type StoryStep } from "../story/runtime";
import { getPlayerAddress } from "./date-rules";
import type { GameState } from "./game";
import { scoreQuizAnswer } from "./quiz-answer";
import { relationshipTone } from "./romance-tone-scale";
import { sceneConditionReader } from "./scene-conditions";
import { sceneById } from "./scene-effects";
import type { ActiveScene, SceneAnswer, SceneReasoningState } from "./scene-state";

// A scene's quiz and reasoning quiz (docs/17 stage 2): its Ink calls `-> quiz(n) ->` (a quiz block, the n-th of its knot) and
// `-> reasoning ->` (modules.ink), and the scene waits there (`call`): the quiz's question, its answer's explanation, the
// reasoning's evidence. Going on passes the answer to Ink (quiz_correct, quiz_score), or the evidence (reasoning_action,
// evidence_result), and the scene reads on from the call as from a choice. Its answers are kept in the scene; the evidence never
// changes the score (decision 35). A scene's observation (`-> observe ->`; docs/17 stage 3a) waits the same way, at the
// landmark of its `# observe:` (scene.ts goes on from it).

/** The variables of the game a scene's Ink reads (as it starts, and on each step). */
export function sceneStoryVariables(state: GameState) {
  return { player_address: getPlayerAddress(state), romance_stage: state.romanceStage, ending_reached: state.endingReached, relationship_tone: relationshipTone(state) };
}

/** The variables a scene's Ink holds after the answers passed to it: the last answer's and the right answers so far. */
export function quizVariables(passed: readonly SceneAnswer[]) {
  const correct = passed.at(-1)?.correct ?? false;
  const score = passed.filter((answer) => answer.correct).length;
  return { quiz_correct: correct, answer_correct: correct, quiz_score: score, battle_score: score };
}

/** The scene of the running one, as saved (its fingerprint): it exists while a call of it is open. */
function runningScene(active: ActiveScene): SceneEntry {
  const scene = sceneById(active.sceneId);
  if (!scene || scene.fingerprint !== active.contentHash) throw new Error("場面の保存状態が一致しません。");
  return scene;
}

/** The answers Ink has been told (an answer on its explanation is passed as the player leaves it). */
const passedAnswers = (active: ActiveScene): SceneAnswer[] =>
  active.call === "feedback" ? (active.answers ?? []).slice(0, -1) : active.answers ?? [];

/** The scene without the marks of a call (it read on from it). */
function withoutCall(active: ActiveScene): ActiveScene {
  const { call: _call, ...rest } = active;
  return rest;
}

/** The scene stops at its frame's call: the quiz's question, the reasoning quiz's evidence, or its landmark's observation. */
export function enterSceneCall(active: ActiveScene, scene: SceneEntry): ActiveScene {
  const call = frameCall(active.frame);
  const answers = active.answers ?? [];
  // content:build checks a scene with `-> observe ->` names its landmark (`# observe:`).
  if (call === "observe") {
    if (!scene.observe) throw new Error("観察の呼び出しが一致しません。");
    return { ...active, call: "observe" };
  }
  if (call === "quiz") {
    // content:build checks that every path asks the knot's quiz blocks 1..n once, in order (A16).
    const at = storyCallAt(active.storyId, active.storyState);
    if (!at || at.arg !== answers.length + 1 || at.arg > (scene.quiz?.length ?? 0)) throw new Error("クイズの呼び出しの順が一致しません。");
    return { ...active, call: "question" };
  }
  const config = scene.reasoning;
  if (call !== "reasoning" || !config || answers.length !== config.roundIndex) throw new Error("推理の止まる所が一致しません。");
  const reasoning: SceneReasoningState = !active.reasoning ? { selectedClueIds: [], submittedClueIds: [], pressed: false, status: "selecting" }
    : active.reasoning.status === "accepted" ? { ...active.reasoning, submittedClueIds: [], status: "selecting" } : active.reasoning;
  return { ...active, call: "reasoning", reasoning };
}

/** After Ink moved: a line to show, or (no line before it) the call it stops at. */
export function settleSceneStep(active: ActiveScene, scene: SceneEntry, step: StoryStep): ActiveScene {
  if (step.effects.length) throw new Error("場面に未対応の効果があります。");
  const moved: ActiveScene = { ...withoutCall(active), storyState: step.storyState, frame: step.frame };
  return !step.lineRead && frameCall(step.frame) ? enterSceneCall(moved, scene) : moved;
}

/**
 * The state with the open scene as it moved: a scene that stops at its observation (`-> observe ->`; docs/17 stage 3a) records its
 * landmark's visit (the clues found there are the visit's).
 */
export function withSceneStep(state: GameState, active: ActiveScene): GameState {
  const landmarkId = active.call === "observe" ? runningScene(active).observe : undefined;
  return { ...state, activeScene: active,
    ...(landmarkId && !state.visitedLandmarkIds.includes(landmarkId) ? { visitedLandmarkIds: [...state.visitedLandmarkIds, landmarkId] } : {}) };
}

/** Pass the call's answer to Ink and read on from it (Ink counts it as a choice: `_call`). */
export function returnFromSceneCall(state: GameState, active: ActiveScene, variables: Record<string, string | number | boolean> = {}): GameState {
  const scene = runningScene(active);
  // Every answer so far, the one on its explanation included, is passed now.
  const step = selectStoryChoice(active.storyId, active.storyState, active.frame, 0, state.memories,
    { ...quizVariables(active.answers ?? []), ...variables }, sceneStoryVariables(state), state.inventory, sceneConditionReader(state));
  const chosen = [...active.chosen, { optionId: "_call" }];
  return withSceneStep({ ...state, revision: state.revision + 1 }, settleSceneStep({ ...withoutCall(active), chosen }, scene, step));
}

/** Answer the scene's quiz question: its explanation shows (the answer goes to Ink as the player goes on). */
export function answerSceneQuiz(state: GameState, optionId: string, expectedRevision: number): GameState {
  const active = state.activeScene;
  if (state.revision !== expectedRevision || active?.call !== "question") return state;
  const answers = active.answers ?? [];
  const question = runningScene(active).quiz?.[answers.length];
  const correct = question ? scoreQuizAnswer(question, optionId) : null;
  if (!question || correct === null) return state;
  return { ...state, revision: state.revision + 1,
    activeScene: { ...active, call: "feedback", answers: [...answers, { questionId: question.id, optionId, correct }] } };
}

/** The reasoning quiz of the open scene and its evidence, while it is open at the stop (or its rule, after). */
function openReasoning(state: GameState): { active: ActiveScene; rule: SceneReasoning; reasoning: SceneReasoningState } | undefined {
  const active = state.activeScene;
  const rule = active && runningScene(active).reasoning;
  return active && rule && active.call === "reasoning" && active.reasoning ? { active, rule, reasoning: active.reasoning } : undefined;
}

/** How many clues the evidence takes (B: 1, C: 2), as the panel and the clue book show it. */
export const sceneEvidenceCount = (rule: Pick<SceneReasoning, "correctClueIds">): number => rule.correctClueIds.length;

/**
 * The clue book's 「この証拠を選ぶ」／「外す」 for one clue of the case: a chosen clue can always be put back; B replaces its one
 * choice; C takes a new clue only while fewer than two are chosen.
 */
export function canToggleSceneClue(state: GameState, clueId: string): boolean {
  const open = openReasoning(state);
  if (!open || state.activeTourism || !open.rule.caseClueIds.includes(clueId)) return false;
  const selected = open.reasoning.selectedClueIds;
  return selected.includes(clueId) || selected.length < sceneEvidenceCount(open.rule) || open.rule.kind === "contradiction";
}

export function selectSceneClue(state: GameState, clueId: string, expectedRevision: number): GameState {
  if (state.revision !== expectedRevision || !canToggleSceneClue(state, clueId)) return state;
  const { active, rule, reasoning } = openReasoning(state)!;
  const selected = reasoning.selectedClueIds;
  const next = selected.includes(clueId) ? selected.filter((id) => id !== clueId) : rule.kind === "contradiction" ? [clueId] : [...selected, clueId];
  return { ...state, revision: state.revision + 1,
    activeScene: { ...active, reasoning: { ...reasoning, selectedClueIds: next, submittedClueIds: [], status: "selecting" } } };
}

/** The evidence button (ReasoningPanel): enabled once the chosen clues reach the count. */
export function canSubmitSceneEvidence(state: GameState): boolean {
  const open = openReasoning(state);
  return !!open && !state.activeTourism && open.reasoning.selectedClueIds.length === sceneEvidenceCount(open.rule);
}

/** 追及 (B): Ink reads on with reasoning_action "press" (its `<scene>_press` lines, then back to the stop when it says so). */
export function pressSceneClaim(state: GameState, expectedRevision: number): GameState {
  const open = openReasoning(state);
  if (state.revision !== expectedRevision || !open || state.activeTourism || open.rule.kind !== "contradiction") return state;
  return returnFromSceneCall(state, { ...open.active, reasoning: { ...open.reasoning, pressed: true } }, { reasoning_action: "press", evidence_result: "" });
}

const sameClues = (left: readonly string[], right: readonly string[]) => left.length === right.length && left.every((id) => right.includes(id));

/** Show the chosen evidence: Ink reads on with evidence_result "success" or "failure" (the score does not change; decision 35). */
export function submitSceneEvidence(state: GameState, expectedRevision: number): GameState {
  const open = openReasoning(state);
  if (state.revision !== expectedRevision || !canSubmitSceneEvidence(state)) return state;
  const { active, rule, reasoning } = open!;
  const accepted = sameClues(reasoning.selectedClueIds, rule.correctClueIds);
  return returnFromSceneCall(state, { ...active, reasoning: { ...reasoning, submittedClueIds: [...reasoning.selectedClueIds], status: accepted ? "accepted" : "incorrect" } },
    { reasoning_action: "evidence", evidence_result: accepted ? "success" : "failure" });
}

/**
 * The claim (and what pressing it brought out) of the open scene's reasoning quiz, always readable while it is open (the
 * panel and the clue book): its helper knots `<scene>_claim` and `<scene>_press` read on their own, with the variables as
 * the scene had them at its stop (a later answer does not rewrite the claim), the claim's spoken lines only.
 */
export function sceneReasoningContext(state: GameState): { claimText: string; pressedText: string | null; rule: SceneReasoning } | null {
  const active = state.activeScene;
  const scene = active && runningScene(active);
  const rule = scene?.reasoning;
  if (!active || !scene || !rule || !active.reasoning) return null;
  const variables = { ...quizVariables((active.answers ?? []).slice(0, rule.roundIndex)), ...nameVariables(state), player_address: getPlayerAddress(state) };
  const read = (knot: string, spokenOnly: boolean) => {
    const lines: string[] = [];
    let found: { text: string; speaker: string }[] = [];
    // The clue book never stops the screen: content:build stops a helper that errors or reaches a choice.
    try { found = readStoryKnotLines(knot, variables, sceneConditionReader(state), state.memories, state.inventory); }
    catch { found = []; }
    for (const line of found)
      if ((!spokenOnly || line.speaker === "enemy" || line.speaker === "person") && line.text !== lines.at(-1)) lines.push(line.text);
    return lines.join("\n");
  };
  let pressedText: string | null = null;
  if (active.reasoning.pressed && rule.kind === "contradiction") pressedText = read(`${scene.id}_press`, false) || null;
  return { claimText: read(`${scene.id}_claim`, true), pressedText, rule };
}

/** The clues of the open scene's reasoning quiz's case file (the clue book's 資料). */
export const sceneCaseClues = (rule: Pick<SceneReasoning, "caseClueIds">) => tourismClues.filter((clue) => rule.caseClueIds.includes(clue.id));

/**
 * A saved scene's quiz, reasoning and observation: its answers are its questions' (in order, scored as written), its story holds
 * them as passed (quiz_score, quiz_correct, call_arg), its call is where its frame stops, its evidence is the case's, and its
 * observation's landmark (`# observe:`) is visited.
 */
export function validateSceneCalls(active: ActiveScene, scene: SceneEntry, visitedLandmarkIds: readonly string[] = []): void {
  const fail = (): never => { throw new Error("保存されたクイズの進行が一致しません。"); };
  const answers = active.answers ?? [];
  const quiz = scene.quiz ?? [];
  if (answers.length > quiz.length) fail();
  answers.forEach((answer, index) => {
    const question = quiz[index];
    if (answer.questionId !== question.id || !question.options.some((option) => option.id === answer.optionId) ||
        answer.correct !== (question.correctOptionId === answer.optionId)) fail();
  });
  const call = frameCall(active.frame);
  if (active.call === "question" && (call !== "quiz" || answers.length >= quiz.length)) fail();
  if (active.call === "feedback" && (call !== "quiz" || !answers.length)) fail();
  if (active.call === "reasoning" && call !== "reasoning") fail();
  if (active.call === "observe" && (call !== "observe" || !scene.observe || !visitedLandmarkIds.includes(scene.observe))) fail();
  const passed = passedAnswers(active);
  const saved = storyVariables(active.storyId, active.storyState, ["quiz_score", "quiz_correct", "call_arg"]);
  const expected = quizVariables(passed);
  if ((saved.quiz_score !== undefined && saved.quiz_score !== expected.quiz_score) ||
      (saved.quiz_correct !== undefined && saved.quiz_correct !== expected.quiz_correct) ||
      (saved.call_arg !== undefined && saved.call_arg !== passed.length + (call === "quiz" ? 1 : 0))) fail();
  const rule = scene.reasoning;
  const proof = active.reasoning;
  if (!rule) {
    if (proof || active.call === "reasoning") fail();
    return;
  }
  if (!proof) {
    if (active.call === "reasoning" || answers.length > rule.roundIndex || (answers.length === rule.roundIndex && active.call === "question")) fail();
    return;
  }
  if (answers.length < rule.roundIndex || (active.call === "reasoning" && (answers.length !== rule.roundIndex || proof.status === "accepted"))) fail();
  for (const ids of [proof.selectedClueIds, proof.submittedClueIds])
    if (new Set(ids).size !== ids.length || ids.length > rule.correctClueIds.length || ids.some((id) => !rule.caseClueIds.includes(id))) fail();
  if (rule.kind === "connection" && proof.pressed) fail();
  if (proof.status === "selecting") {
    if (proof.submittedClueIds.length) fail();
  } else if (proof.submittedClueIds.length !== rule.correctClueIds.length || !sameClues(proof.selectedClueIds, proof.submittedClueIds) ||
      (proof.status === "accepted") !== sameClues(proof.submittedClueIds, rule.correctClueIds)) fail();
}
