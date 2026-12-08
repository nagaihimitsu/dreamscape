// A quiz and a reasoning quiz inside a plain scene (docs/17 stage 2): the sample library's scene after its battle
// (smp_mihon_library_records). The answer shows its explanation and goes to Ink as the player goes on (quiz_correct,
// quiz_score); the reasoning quiz stops at -> reasoning -> with the claim read from <scene>_claim; pressing and a wrong
// evidence come back to the stop; the right one goes on. Every step goes through the save's own checks.
import { beforeAll, describe, expect, it } from "vitest";
import { getJourney } from "../../src/content/journeys";
import { cityStart, rollTickets, startInsertedScene } from "../../src/dev/scenario-builders";
import { advanceScene, chooseScene, sceneCanFinish } from "../../src/domain/scene";
import {
  answerSceneQuiz, canSubmitSceneEvidence, pressSceneClaim, sceneReasoningContext, selectSceneClue, submitSceneEvidence,
} from "../../src/domain/scene-quiz";
import { validateGameState, type GameState } from "../../src/domain/game";
import { listPlayerActions } from "../../src/domain/player-action";
import { loadGame, saveGame, type StorageLike } from "../../src/persistence";

const SCENE = "smp_mihon_library_records";
const DIARY = "smp_obs_mihon_library_diary";
const WEATHER = "smp_obs_mihon_library_weather";

class MemoryStorage implements StorageLike {
  private readonly values = new Map<string, string>();
  getItem(key: string) { return this.values.get(key) ?? null; }
  setItem(key: string, value: string) { this.values.set(key, value); }
  removeItem(key: string) { this.values.delete(key); }
}
const saved = (state: GameState) => validateGameState(JSON.parse(JSON.stringify(state)));
/** The next line, until `stop` holds. */
function readUntil(state: GameState, stop: (state: GameState) => boolean): GameState {
  let s = state;
  for (let step = 0; !stop(s); step++) {
    expect(step, "the scene did not reach the expected step").toBeLessThan(40);
    const next = advanceScene(s, s.revision);
    expect(next, "the scene did not move").not.toBe(s);
    s = saved(next);
  }
  return s;
}
const line = (state: GameState) => state.activeScene!.frame.text;
const atCall = (call: "question" | "feedback" | "reasoning") => (state: GameState) => state.activeScene?.call === call;

let opened: GameState;
beforeAll(() => {
  if (!getJourney("sample_trip")) throw new Error("見本の旅（sample_trip）が生成物にありません。npm run content:build -- --with-sample を実行してください。");
  opened = startInsertedScene(cityStart("mihon"), SCENE, rollTickets.positive);
});

describe("a scene's quiz (docs/17 stage 2)", () => {
  it("asks its question at the block, shows the explanation, and passes the answer to Ink as the player goes on", () => {
    expect(opened.activeScene?.sceneId).toBe(SCENE);
    const asked = readUntil(opened, atCall("question"));
    // Its controls are the question's answers; no choice of the call shows, and the scene cannot finish there.
    expect(listPlayerActions(asked).map((action) => action.kind)).toEqual(["scene_answer", "scene_answer", "scene_answer"]);
    expect(sceneCanFinish(asked)).toBe(false);
    expect(chooseScene(asked, 0, asked.revision)).toBe(asked);
    const answered = saved(answerSceneQuiz(asked, "B", asked.revision));
    expect(answered.activeScene).toMatchObject({ call: "feedback", answers: [{ questionId: `${SCENE}_q1`, optionId: "B", correct: true }] });
    // The same tap twice changes nothing.
    expect(answerSceneQuiz(answered, "A", asked.revision)).toBe(answered);
    expect(listPlayerActions(answered)).toEqual([{ kind: "scene_next" }]);
    const right = saved(advanceScene(answered, answered.revision));
    expect(right.activeScene?.call).toBeUndefined();
    expect(line(right)).toBe("三度たたく。……よく見ていましたね");
    // A wrong answer reads the other branch.
    const wrong = saved(advanceScene(saved(answerSceneQuiz(asked, "A", asked.revision)), asked.revision + 1));
    expect(line(wrong)).toBe("手を三度たたくんです。この街の鐘は、時刻を知らせませんから");
  });

  it("stops at -> reasoning -> with the claim; pressing and a wrong evidence come back to the stop, the right one goes on", () => {
    const asked = readUntil(opened, atCall("question"));
    const stop = readUntil(saved(answerSceneQuiz(asked, "B", asked.revision)), atCall("reasoning"));
    expect(stop.activeScene?.reasoning).toEqual({ selectedClueIds: [], submittedClueIds: [], pressed: false, status: "selecting" });
    expect(sceneReasoningContext(stop)).toMatchObject({ claimText: "時計は止まってからも、何度も直されてきたと聞いています。記録にも、きっと残っているはずです", pressedText: null });
    expect(listPlayerActions(stop).map((action) => action.kind)).toEqual(["scene_evidence_toggle", "scene_evidence_toggle", "scene_evidence_toggle", "scene_press"]);
    // 追及: its lines, then back to the stop, the pressed claim kept.
    const pressed = readUntil(saved(pressSceneClaim(stop, stop.revision)), atCall("reasoning"));
    expect(pressed.activeScene?.reasoning?.pressed).toBe(true);
    expect(sceneReasoningContext(pressed)?.pressedText).toContain("父が、そう言っていたんです");
    // A wrong evidence: its lines, then back to the stop (the score does not change).
    const chosen = saved(selectSceneClue(pressed, WEATHER, pressed.revision));
    expect(canSubmitSceneEvidence(chosen)).toBe(true);
    const failed = saved(submitSceneEvidence(chosen, chosen.revision));
    expect(line(failed)).toBe("それで、時計を直した記録がないと言えますか");
    expect(failed.activeScene?.reasoning).toMatchObject({ submittedClueIds: [WEATHER], status: "incorrect" });
    const again = readUntil(failed, atCall("reasoning"));
    // The right evidence: the scene reads on to the second question.
    const right = saved(submitSceneEvidence(saved(selectSceneClue(again, DIARY, again.revision)), again.revision + 1));
    expect(line(right)).toBe("町の日誌には、鐘の修理は何度も書いてありました。でも、時計を直した記録は一つもないんです");
    expect(right.activeScene?.reasoning?.status).toBe("accepted");
    const second = readUntil(right, atCall("question"));
    const done = readUntil(saved(answerSceneQuiz(second, "A", second.revision)), (state) => !state.activeScene?.call);
    // quiz_score counts the scene's right answers: both.
    expect(line(done)).toBe("二つとも正解です。……止めたままにした理由を、今度は街のみんなに聞いてみます");
  });

  it("saves and resumes at the question, the explanation and the evidence, and refuses an answer the save does not match", () => {
    const asked = readUntil(opened, atCall("question"));
    const answered = saved(answerSceneQuiz(asked, "B", asked.revision));
    const stop = readUntil(answered, atCall("reasoning"));
    for (const state of [asked, answered, saved(selectSceneClue(stop, DIARY, stop.revision))]) {
      const storage = new MemoryStorage();
      expect(saveGame(storage, state).ok).toBe(true);
      expect(loadGame(storage)).toEqual({ status: "loaded", state });
    }
    const active = answered.activeScene!;
    // A changed mark of the answer, an answer to another question, or a call its frame does not stop at.
    expect(() => validateGameState({ ...answered, activeScene: { ...active, answers: [{ ...active.answers![0], correct: false }] } })).toThrow();
    expect(() => validateGameState({ ...answered, activeScene: { ...active, answers: [{ ...active.answers![0], questionId: `${SCENE}_q2` }] } })).toThrow();
    expect(() => validateGameState({ ...answered, activeScene: { ...active, call: "reasoning" } })).toThrow();
    expect(() => validateGameState({ ...stop, activeScene: { ...stop.activeScene!, reasoning: undefined } })).toThrow();
  });
});
