import { CanalScene } from "../../components/CanalScene";
import { SceneHeading } from "../../components/SceneHeading";
import { type ItemOutCard } from "../../components/ItemOut";
import { type PhoneNames } from "../../components/line-staging";
import { readLineId, type ReadSkip } from "../../components/read-skip";
import { useConversation } from "../../components/useConversation";
import type { MiniGameTag } from "../../minigames/tag";
import { figureIsEnemy, type StageLine, type StageScene } from "../../components/scene-stage";
import { loggedSpeaker, type NameCutIn } from "../../components/speaker-plate";
import type { ReactionMark } from "../../content/dialogue-reactions";
import type { LineDelivery } from "../../content/tags";
import type { FrameStaging, Speaker, StoryFrame } from "../../story/frame-reader";
import type { TourismAsset } from "../../content/tourism-schemas";
import { Choices, type ChoiceView } from "../conversation/Choices";
import { ConversationChoices, ConversationLine, ConversationScene } from "../conversation/ConversationScene";
import "./encounter.css";
import { served } from "../../components/served";
import { CityArrivalLogo } from "./CityArrivalLogo";
import { t } from "../../i18n";
import { useLayoutEffect, useRef, useState } from "react";
import type { BattleQuestion } from "../../content/schemas";
import { SceneTint, WeatherLayer } from "../../components/SceneAtmosphere";
import { sceneTimeTint } from "./time-of-day";
import { NextButton } from "../conversation/ConversationScene";
import { HeroineNote } from "../battle/HeroineNote";
import { QuizChoices } from "../battle/QuizChoices";
import { LandmarkReveal } from "../battle/LandmarkReveal";
import { QuizCutIn } from "../battle/QuizCutIn";
import { ReasoningCutIn } from "../battle/ReasoningCutIn";
import { ReasoningPanel, type ReasoningPanelView } from "../battle/ReasoningPanel";
import { useAnswerBeat } from "../battle/useAnswerBeat";
import { focusSceneHeading } from "../../components/scene-focus";
import "../battle/battle.css";

export type SceneScreenView = {
  id: string;
  revision: number;
  /** The scene's heading: the name of the place where it happens (unified event design, decision 1). */
  placeJa: string;
  background: string;
  /** The place's registered photo, shown as the background (≡メニュー's 画像の出典 opens its credits). */
  backgroundAsset?: TourismAsset;
  speaker: string;
  /** The line is the narration (「旅の風景」), no one's words. */
  narration: boolean;
  /** The line is remembered (`# remembered`, speakerPlate): 「回想」 beside the name, the window in a memory's tone. */
  remembered?: boolean;
  text: string;
  /** In English play, the line's Japanese (「日本語訳あり」: DialogueText). */
  japanese?: string;
  /** The line's `# pause:`, `# shake:` and `# size:`. */
  delivery?: LineDelivery;
  /** The line's `# voice:`: its recording, played as its text starts. */
  voiceId?: string;
  /** The line's `# se:`: its sound, played as its text starts. */
  seId?: string;
  /**
   * The line's scene tags (`# recall:`, `# phone:`, `# letter:`, `# quiet:`, `# stand:`, `# item_show:`), its photo
   * (`# photo_show:`), the scene's weather and tint (`# weather:`, `# tint:`) and who speaks it.
   */
  staging?: FrameStaging & Pick<StoryFrame, "photo" | "weather" | "tint"> & { speaker: Speaker; speakerPersonId?: string };
  /** The line's `# item_out:` card, with what is written on the item now (itemOutCard). */
  itemOut?: ItemOutCard;
  /** The game clock (minutes from midnight): the colour of the time of day over the scene's picture. */
  minute: number;
  /** The names a phone's messages show (LineStage). */
  phoneNames?: PhoneNames;
  /** The line's choices, with their prices where one costs money (sceneScreenView). */
  choices: ChoiceView[];
  /** The line's `# minigame:`: played in place of the choices (ChoicePoint, docs/13 1.5). */
  minigame?: MiniGameTag;
  ended: boolean;
  finishLabel?: string;
  /** The heading's tag (a running tour's 「ツアー・見学」). */
  badgeJa?: string;
  /**
   * Who may stand on the scene's stage (scene-stage.ts): the line as the stage reads it, the scene's figures, and how the
   * heroine and the scene's enemy look on this line (their expression and reaction mark).
   */
  stage: { line: StageLine; scene: StageScene; heroine: { emotion: string; mark?: ReactionMark }; enemy: { emotion: string; mark?: ReactionMark } };
  /** The line's name plate (`# cutin: name`, nameCutIn): shown for a moment (useNameCutIn). */
  cutIn?: NameCutIn;
  cityId: string;
  sceneId?: string;
  /**
   * An arrival's city-name logo over the scene (a city reached for the first time; docs/17 1-3): it holds the first line's
   * name plate and items, covers the window, and the scene waits until it ends.
   */
  logo?: { nameJa: string };
  /** The scene's quiz on screen (docs/17 stage 2): its question, or its answer's explanation. */
  quiz?: SceneQuizView;
  /** The scene's reasoning quiz waiting at its stop (the panel). */
  reasoning?: ReasoningPanelView;
  /** The scene's reasoning quiz has begun (its stop was reached): its cut-in plays only as it is first reached. */
  proof: boolean;
  /** The heroine's name (her whisper's heading over a question). */
  heroineName: string;
};

/** A question of the scene's quiz on screen, or its answer's explanation (scene-view.ts). */
export type SceneQuizView = {
  phase: "question" | "feedback";
  question: BattleQuestion;
  /** The question's number in the scene (from 0) and the scene's questions. */
  round: number;
  total: number;
  answer?: { optionId: string; correct: boolean };
  /** The answer is the last of a full score (its stamp). */
  perfect: boolean;
  /** The scene has a reasoning quiz (its answers' stamp, as a special quiz's). */
  special: boolean;
  /** Who asks (the plate's name before 「Quiz」), when the scene names someone. */
  askerJa?: string;
  /** The answer's reveal photo (the question's `reveal_photo:`). */
  revealAsset?: TourismAsset;
};

/** The view contains no game rules: all changes are committed by the caller. */
export function SceneScreen({ view, speed, reduceMotion, autoAdvanceEnabled = false, readSkip, onAdvance, onChoose, onFinish, onLogoComplete,
  onAnswer, onPress, onSubmitEvidence, onNotebook }: {
  view: SceneScreenView;
  speed: number;
  reduceMotion: boolean;
  autoAdvanceEnabled?: boolean;
  /** This device's read lines: 高速送り stops at a line not read before (read-skip.ts). */
  readSkip?: ReadSkip;
  onAdvance: () => void;
  onChoose: (index: number) => boolean;
  onFinish: () => void;
  /** The arrival's city-name logo ended (by itself or a tap). */
  onLogoComplete?: () => void;
  /** The scene's quiz: an answer (saved: true). */
  onAnswer: (optionId: string) => boolean;
  /** The reasoning quiz's 追及, its evidence, and its 手がかり帳. */
  onPress: () => void;
  onSubmitEvidence: () => void;
  onNotebook?: () => void;
}) {
  // A remembered line's plate and window (`# remembered`).
  const showLogo = !!view.logo;
  const remembered = !!view.remembered;
  const quiz = view.quiz;
  const feedback = quiz?.phase === "feedback";
  // The line's scene tags, only while the talk shows its line (a quiz's question and its explanation show none).
  const staging = quiz ? undefined : view.staging;
  const choosing = !quiz && view.choices.length > 0;
  // 「Quiz」 as the scene's talk first gives way to its first question in this mounted screen, and the reasoning's cut-in as its
  // stop is first reached (never for a screen that mounts on them: a reload, a resumed save).
  const shown = useRef({ quiz: !!quiz, proof: view.proof });
  const [quizCutIn, setQuizCutIn] = useState(false);
  const [reasoningCutIn, setReasoningCutIn] = useState<"contradiction" | "connection" | null>(null);
  useLayoutEffect(() => {
    const before = shown.current;
    shown.current = { quiz: !!quiz, proof: view.proof };
    if (!before.quiz && quiz?.phase === "question" && quiz.round === 0) setQuizCutIn(true);
    else if (quiz?.phase !== "question") setQuizCutIn(false);
    if (!before.proof && view.reasoning) setReasoningCutIn(view.reasoning.kind);
    else if (!view.reasoning) setReasoningCutIn(null);
  }, [quiz, view.proof, view.reasoning]);
  const coveredByCutIn = quizCutIn || !!reasoningCutIn;
  const answer = quiz?.answer;
  const beat = useAnswerBeat({ feedback, answerKey: `${view.id}:${quiz?.round}:${answer?.optionId}`, answer, perfect: !!quiz?.perfect,
    special: !!quiz?.special, reduceMotion });
  const holding = beat.holding;
  // The explanation stands where the line would: a tap on the scene goes on, as its 「→」 does. While a right answer is held
  // still nothing reads on.
  const feedbackShown = feedback && !!answer && !holding;
  const talk = useConversation({
    scene: view.id,
    // A quiz's question and its explanation are seen as near as the talk.
    ...(quiz ? { shot: false as const } : {}),
    revision: view.revision,
    // The line's name plate for a moment (`# cutin: name`).
    line: { key: String(view.revision), speaker: loggedSpeaker({ name: view.speaker, remembered }), text: view.text, delivery: view.delivery,
      letterJa: view.staging?.letter?.translationJa, cutIn: quiz ? undefined : view.cutIn, cutInHeld: showLogo },
    // The heroine from her first line (or reaction) and the one opposite her, each to the scene's end or until another comes in.
    stage: { line: view.stage.line, scene: view.stage.scene },
    reduceMotion,
    advance: { go: () => (view.ended ? onFinish() : onAdvance()), blocked: showLogo || coveredByCutIn, needsReady: !quiz },
    auto: { can: !quiz && !view.ended && !choosing && !showLogo, enabled: autoAdvanceEnabled, readSkip,
      lineId: !quiz && view.text ? readLineId(view.sceneId ?? view.id, view.text) : null },
    tap: { active: !quiz || feedbackShown, choicesShown: choosing, ...(quiz ? { result: { shown: feedbackShown } } : {}) },
  });
  const picture = view.backgroundAsset ? <img className="encounter-background" src={served(view.backgroundAsset.path)} alt="" decoding="async" fetchPriority="high" />
    : <CanalScene backgroundId={view.background} />;
  const heading = <SceneHeading label={view.placeJa} badge={view.badgeJa} />;
  // The reasoning quiz's stop: the place's picture and the panel under it (a layout of its own, as a battle's: battle.css).
  const readingArea = useRef<HTMLElement>(null);
  if (view.reasoning) return (
    <div className="battle-screen" data-phase="reasoning" data-testid="encounter-screen">
      <div className="battle-backdrop">
        {picture}
        <SceneTint color={sceneTimeTint(view.minute, view.staging?.tint === "off")} />
      </div>
      <WeatherLayer weather={view.staging?.weather} />
      {heading}
      <section ref={readingArea} className="paper battle-paper" aria-label={t("推理クイズ")} aria-hidden={coveredByCutIn || undefined}
        inert={coveredByCutIn || undefined}>
        <ReasoningPanel view={view.reasoning} onPress={onPress} onSubmit={onSubmitEvidence} onNotebook={onNotebook} />
      </section>
      {reasoningCutIn && <ReasoningCutIn kind={reasoningCutIn} reduceMotion={reduceMotion} onComplete={() => {
        setReasoningCutIn(null);
        window.requestAnimationFrame(() =>
          readingArea.current?.querySelector<HTMLButtonElement>('[data-testid="reasoning-notebook"]')?.focus({ preventScroll: true }));
      }} />}
    </div>
  );
  // The stamp over the scene: a reasoning quiz's scene's answer and the last answer of a full score (as a battle's).
  const answerEffect = quiz && answer && beat.effect && (quiz.special || quiz.perfect) && (
    <div className={`answer-effect ${answer.correct ? "answer-effect-correct" : "answer-effect-incorrect"}${quiz.perfect ? " answer-effect-perfect" : ""}`}
      data-testid="answer-effect" data-result={answer.correct ? "correct" : "incorrect"} data-perfect={quiz.perfect || undefined} aria-hidden="true">
      <div className="answer-effect-rays">{Array.from({ length: 8 }, (_, index) => <i key={index} />)}</div>
      <div className="answer-effect-stamp">
        {quiz.perfect ? <><span className="answer-effect-perfect-title">Perfect</span><strong>{t("全問正解")}</strong></> : <>
          <span className="answer-effect-symbol">{answer.correct ? "○" : "×"}</span>
          <strong>{answer.correct ? t("正解！") : t("不正解")}</strong>
        </>}
      </div>
    </div>
  );
  // The options float above the window, which keeps the question they answer; her whisper (the hint) above them, and after a
  // right answer her line in its place (as a battle's: BattleScreen).
  const question = quiz?.question;
  const quizChoices = quiz && question && <div className="vn-choices battle-quiz-choices">
    {(quiz.phase === "question" || holding) && <HeroineNote className="hint-whisper" label={t("{name}の耳打ち", { name: view.heroineName })} hideLabel
      text={question.hintHeroineJa ?? question.hintJa} emotion="smile" />}
    {feedbackShown && answer?.correct && question.heroineCorrectJa &&
      <HeroineNote label={view.heroineName} text={question.heroineCorrectJa} emotion="happy" testId="heroine-correct" />}
    <QuizChoices question={question} answer={holding ? undefined : answer} disabled={quiz.phase !== "question"} chosenId={answer?.optionId}
      glowing={beat.glowing} popping={beat.effect} animateLeaving={beat.animated && !reduceMotion}
      onAnswer={(optionId) => { if (onAnswer(optionId)) beat.answered(`${view.id}:${quiz.round}:${optionId}`, optionId === question.correctOptionId); }} />
  </div>;
  return (<>
    {view.logo && <CityArrivalLogo nameJa={view.logo.nameJa} reduceMotion={reduceMotion} onEnd={onLogoComplete ?? (() => undefined)} />}
    <ConversationScene talk={talk} dress={{ sceneId: view.sceneId, cityId: view.cityId }}
      className={`encounter-scene${quiz ? " battle-talk" : ""}${answer && beat.animated ? " answer-animating" : ""}`} testId="encounter-screen"
      root={quiz ? {
        // The second tap of a double tap on an answer is ignored, whatever moved under it.
        onClickCapture: beat.onClickCapture,
        "data-phase": quiz.phase,
        "data-answer-settling": beat.settling || undefined,
        "data-answer-held": holding || undefined,
        "data-effect-active": beat.effect || undefined,
        "data-answer-missed": feedback && !!answer && !answer.correct && !quiz.special && beat.animated || undefined,
      } : undefined}
      // Not under an arrival's title card, which holds the first line.
      hasChoices={choosing || !!quiz} minute={view.minute} staging={staging} itemOut={quiz ? undefined : view.itemOut} itemsHeld={showLogo}
      picture={picture}
      atmosphere={view.staging}
      heading={heading}
      cast={{ shown: !!(talk.stage.heroine || talk.stage.opposite), opposite: true, heroine: view.stage.heroine,
        lookOf: (figure) => {
          // The enemy's expression and mark on their figure (or the stranger's) wherever it stands.
          const enemyLook = figureIsEnemy(figure, view.stage.scene) ? view.stage.enemy : undefined;
          return { emotion: enemyLook?.emotion ?? "neutral", mark: enemyLook?.mark };
        } }}
      // Over a question, a small 「Quiz」 by the asker's name (its options are scored, a talk's choices never are); the explanation
      // is no one's words, with no name over it.
      plate={quiz ? {
        name: <>{quiz.askerJa}<span className="speaker-tag" data-testid="quiz-mark">
          <span className="sr-only">（</span><span lang="en">Quiz</span><span className="sr-only">）</span>
        </span></>,
        narration: feedbackShown,
      } : { name: view.speaker, narration: view.narration, remembered }}
      window={{ className: "encounter-dialogue", label: quiz ? t("クイズ") : t("寄り道の会話"), covered: showLogo || coveredByCutIn }}
      // The replies float above the window, which keeps the line they answer (conversation-choices.css .vn-choices).
      choices={quiz ? quizChoices : choosing && <ConversationChoices talk={talk} minigame={view.minigame} heroineEmotion={view.stage.heroine.emotion}>
        <Choices point={String(view.revision)} open={talk.ready} choices={view.choices} label={t("返答を選ぶ")} onChoose={onChoose} onTaken={talk.choice.leave} />
      </ConversationChoices>}
      // No talk's tools (隠す・ログ・高速送り) over a question and its explanation.
      tools={!quiz}
      over={<>
        {answerEffect}
        {quizCutIn && <QuizCutIn reduceMotion={reduceMotion} onComplete={() => {
          setQuizCutIn(false);
          window.requestAnimationFrame(() => focusSceneHeading(document.getElementById("main")));
        }} />}
      </>}>
      {!quiz ? <ConversationLine talk={talk} frame={{ speaker: "narrator", ...staging, text: view.text, japanese: view.japanese, delivery: view.delivery,
        voiceId: view.voiceId, seId: view.seId }} names={view.phoneNames ?? {}} compact={choosing} speed={speed}
        next={!choosing && view.ended && { testId: "encounter-advance", label: view.finishLabel ?? t("街歩きへ") }} />
      : feedbackShown && answer && question ? <>
        <div className="quiz-feedback" data-testid="battle-feedback" id="battle-feedback" tabIndex={-1}>
          <h3 className="sr-only" role="status">{answer.correct ? t("正解") : t("不正解")}</h3>
          {!answer.correct && <p className="sr-only" data-testid="correct-answer">
            {t("正しい答え：")}{question.options.find((option) => option.id === question.correctOptionId)?.textJa}
          </p>}
          {/* The explanation as the narration (no one's words). */}
          <p className="quiz-explanation">{answer.correct ? question.correctExplanationJa : question.incorrectExplanationJa}</p>
          {question.revealRegion && quiz.revealAsset && <LandmarkReveal key={question.id} asset={quiz.revealAsset} region={question.revealRegion}
            captionJa={question.revealCaptionJa} />}
        </div>
        <NextButton testId="battle-advance" label={t("次へ")} onPress={talk.advance} />
      </> : question && (
        <div className="question-area" data-testid="battle-question">
          <p className="sr-only">{t("第{number}問 / 全{total}問", { number: quiz.round + 1, total: quiz.total })}</p>
          <h2 className="quiz-question">{question.questionJa}</h2>
        </div>
      )}
    </ConversationScene>
  </>);
}
