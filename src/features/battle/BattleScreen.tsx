import { t } from "../../i18n";
import { systemMotionReduced } from "../../components/reduced-motion";
import { useEffect, useLayoutEffect, useRef, useState } from "react";
import { tourSceneBadge } from "../../domain/tour";
import { dialogueExpressions, dialogueReactions, episodes, landmarks, storyState, tourismAssets } from "../../content";
import { resolveDialogueExpression } from "../../content/dialogue-expressions";
import { resolveDialogueReaction } from "../../content/dialogue-reactions";
import type { GameState } from "../../domain/game";
import { battleBackgroundId, battleChrome, getActiveBattleContent, getBattleOutcome } from "../../domain/battle";
import { Choices, type ChoiceView } from "../conversation/Choices";
import { SceneTint, WeatherLayer } from "../../components/SceneAtmosphere";
import { itemOutCard } from "../../components/ItemOut";
import { sceneTimeTint } from "../journey/time-of-day";
import { playSe } from "../../audio/sound-effects";
import { readLineId, type ReadSkip } from "../../components/read-skip";
import { CanalScene } from "../../components/CanalScene";
import { SceneHeading } from "../../components/SceneHeading";
import { CharacterPortrait, characterForBattle } from "../../components/CharacterPortrait";
import { SceneDress } from "../../components/scene-dress";
import { figureIsEnemy, sceneStageOf, stageLine, type StageLine } from "../../components/scene-stage";
import { loggedSpeaker, nameCutIn, speakerPlate } from "../../components/speaker-plate";
import { useConversation } from "../../components/useConversation";
import { ConversationChoices, ConversationLine, ConversationScene, NextButton } from "../conversation/ConversationScene";
import { EnemyPortrait } from "./EnemyPortrait";
import { clearedEpisodeOf } from "../journey/EpisodeClear";
import { ReasoningPanel } from "./ReasoningPanel";
import { ReasoningCutIn } from "./ReasoningCutIn";
import { QuizCutIn } from "./QuizCutIn";
import { battleCutInView, shouldShowQuizCutIn } from "./quiz-cutin";
import { BattleResult, type ResultWay } from "./BattleResult";
import { HeroineNote } from "./HeroineNote";
import { QuizChoices } from "./QuizChoices";
import { LandmarkReveal } from "./LandmarkReveal";
import { DOUBLE_TAP_WINDOW_MS, isSecondTap } from "../../components/double-tap";
import { answerBeat, CORRECT_HOLD_MS } from "./answer-beat";
import { showIgnoredTap } from "../../components/ignored-tap";
import { focusSceneHeading } from "../../components/scene-focus";
import "./battle.css";

interface Props {
  game: GameState;
  speed: number;
  autoAdvanceEnabled?: boolean;
  /** This device's read lines: 高速送り stops at a line not read before (read-skip.ts). */
  readSkip?: ReadSkip;
  reduceMotion: boolean;
  /** An episode's title card waits or shows over the opening (GameApp's useJourneyMoments): a name plate comes after it. */
  introHeld?: boolean;
  onSpeed: (speed: number) => void;
  onAdvance: () => void;
  /** The shown choices of a battle's conversation, and choosing one. */
  choices?: ChoiceView[];
  onChoose?: (index: number) => boolean;
  onAnswer: (id: string) => boolean;
  onLeave?: () => void;
  /** The leave button's words when it leads somewhere else than free time (a battle whose head says then: epilogue: 「エピローグへ進む」). */
  leaveLabel?: string;
  onNotebook?: () => void;
  onPress: () => void;
  onSubmitEvidence: () => void;
  onNextEpisode?: () => void;
  nextIsFinale?: boolean;
  onEpilogue?: () => void;
  nextStoryBattle?: { battleId: string; descriptionJa: string; actionLabelJa: string };
  onNextStoryBattle?: () => void;
}

export function BattleScreen({
  game,
  speed,
  reduceMotion,
  introHeld = false,
  autoAdvanceEnabled = false,
  readSkip,
  onAdvance,
  choices = [],
  onChoose,
  onAnswer,
  onLeave,
  leaveLabel,
  onNotebook,
  onPress,
  onSubmitEvidence,
  onNextEpisode,
  nextIsFinale,
  onEpilogue,
  nextStoryBattle,
  onNextStoryBattle,
}: Props) {
  const active = game.activeBattle!;
  const { battle, quiz } = getActiveBattleContent(active);
  const question = quiz.questions[active.roundIndex];
  const answer = active.answers[active.roundIndex];
  const outcome = getBattleOutcome(active.score, quiz.questions.length);
  const clearedEpisode = active.phase === "result" ? clearedEpisodeOf(game) : undefined;
  const perfectAnswer = active.phase === "feedback" && !!answer?.correct &&
    active.answers.length === quiz.questions.length && active.score === quiz.questions.length;
  const record = game.battleRecords.find((item) => item.battleId === battle.id);
  // The rebuttal is lines of the battle's flow (saved, decision 1). The cut-in plays as the flow first reaches its
  // stop point in this mounted screen: mounting directly in reasoning (a reload) never replays it, and a different
  // run cannot inherit the prior transition. 「Quiz」 (QuizCutIn) plays the same way as the flow first moves from the
  // talk to the run's first question (shouldShowQuizCutIn). Both read the view this screen showed before (previousBattle).
  const previousBattle = useRef(battleCutInView(active));
  const [cutIn, setCutIn] = useState<"contradiction" | "connection" | null>(null);
  const [quizCutIn, setQuizCutIn] = useState(false);
  useLayoutEffect(() => {
    const previous = previousBattle.current;
    const current = battleCutInView(active);
    previousBattle.current = current;
    if (previous.runId !== active.runId || active.phase !== "reasoning") setCutIn(null);
    const config = battle.reasoning;
    if (config && previous.runId === active.runId && previous.phase === "dialogue" && !previous.proof && active.phase === "reasoning" && active.reasoning)
      setCutIn(config.kind);
    if (shouldShowQuizCutIn(previous, current)) setQuizCutIn(true);
    else if (active.phase !== "question") setQuizCutIn(false);
  }, [active.runId, active.phase, active.roundIndex, active.answers.length, active.reasoning, battle]);
  // The battle under a cut-in: hidden from screen readers and taking no focus or press while it shows.
  const coveredByCutIn = !!cutIn || quizCutIn;
  // The reasoning's panel (the talk's window: its conversation's bodyRef).
  const readingArea = useRef<HTMLElement>(null);
  const displayedStoryState = active.phase === "dialogue" ? active.storyState : null;
  // Only animate an answer saved in this mounted screen. A restored feedback
  // frame is already final and must never be scored or animated again.
  const [animatedAnswer, setAnimatedAnswer] = useState<string | null>(null);
  // When this screen last saved an answer; a tap right after it is the answer's double tap.
  const answeredAt = useRef<number | null>(null);
  // Shown as data-answer-settling while such taps are ignored (tests wait for it to end).
  const [answerSettling, setAnswerSettling] = useState(false);
  useEffect(() => {
    if (!answerSettling) return;
    const timer = window.setTimeout(() => setAnswerSettling(false), DOUBLE_TAP_WINDOW_MS);
    return () => window.clearTimeout(timer);
  }, [answerSettling]);
  const [effectAnswer, setEffectAnswer] = useState<string | null>(null);
  const answerKey = `${battle.id}:${active.roundIndex}:${answer?.optionId}`;
  // ためと決め (CORRECT_HOLD_MS): the right answer being held still (its key), then the one whose option gives its gold
  // pulse. Presentation only: the answer is saved and scored before either; a restored feedback has neither.
  const [heldAnswer, setHeldAnswer] = useState<string | null>(null);
  const [glowAnswer, setGlowAnswer] = useState<string | null>(null);
  const holding = active.phase === "feedback" && heldAnswer === answerKey;
  useEffect(() => {
    if (!heldAnswer) return;
    const timer = window.setTimeout(() => {
      setHeldAnswer(null);
      setGlowAnswer(heldAnswer);
      setEffectAnswer(heldAnswer);
    }, CORRECT_HOLD_MS);
    return () => window.clearTimeout(timer);
  }, [heldAnswer]);
  // The answer's sound, once, for an answer saved in this mounted screen (a restored feedback is silent, as it does not
  // animate): quiz_correct or quiz_incorrect, and quiz_perfect in place of quiz_correct for the last answer of a full score.
  // A right answer's comes as its hold ends, with its pulse.
  const soundedAnswer = useRef<string | null>(null);
  useEffect(() => {
    if (active.phase !== "feedback" || !answer || animatedAnswer !== answerKey || holding || soundedAnswer.current === answerKey) return;
    soundedAnswer.current = answerKey;
    playSe(perfectAnswer ? "quiz_perfect" : answer.correct ? "quiz_correct" : "quiz_incorrect");
  }, [active.phase, answer, animatedAnswer, answerKey, perfectAnswer, holding]);
  // The result's sound as the result comes in this mounted screen (a restored result is silent), the same whatever the
  // score; the result of a city finale that completes its city (EpisodeClear) rings city_clear instead.
  const shownPhase = useRef(active.phase);
  useEffect(() => {
    const before = shownPhase.current;
    shownPhase.current = active.phase;
    if (active.phase !== "result" || before === "result") return;
    const episode = episodes.find((item) => item.battleId === active.battleId);
    playSe(episode?.kind === "city_finale" && game.completedEpisodeIds.includes(episode.id) ? "city_clear" : "quiz_result");
  }, [active.phase, active.battleId, game.completedEpisodeIds]);
  useEffect(() => {
    if (!effectAnswer) return;
    const media = window.matchMedia("(prefers-reduced-motion: reduce)");
    if (active.phase !== "feedback" || effectAnswer !== answerKey || reduceMotion || document.hidden || media.matches) {
      setEffectAnswer(null);
      return;
    }
    const dismiss = () => setEffectAnswer(null);
    const timer = window.setTimeout(dismiss, perfectAnswer ? 1300 : 900);
    const onVisibility = () => { if (document.hidden) dismiss(); };
    const onMotionChange = () => { if (media.matches) dismiss(); };
    document.addEventListener("pointerdown", dismiss, true);
    document.addEventListener("keydown", dismiss, true);
    document.addEventListener("visibilitychange", onVisibility);
    if (media.addEventListener) media.addEventListener("change", onMotionChange);
    else media.addListener(onMotionChange);
    return () => {
      window.clearTimeout(timer);
      document.removeEventListener("pointerdown", dismiss, true);
      document.removeEventListener("keydown", dismiss, true);
      document.removeEventListener("visibilitychange", onVisibility);
      if (media.removeEventListener) media.removeEventListener("change", onMotionChange);
      else media.removeListener(onMotionChange);
    };
  }, [active.phase, answerKey, effectAnswer, perfectAnswer, reduceMotion]);
  useEffect(() => {
    // The feedback is not on the page while its right answer is held (it comes, and is focused, after).
    if (active.phase !== "feedback" || holding) return;
    // The explanation stands in the window in the question's place (screen readers read on from it), its start shown:
    // the window's reading area back at its top, and where the page scrolls instead (below 500 px of portrait height,
    // battle.css) the page brought to it when it starts below the screen; the marked options above stay where they are.
    const focusFeedback = () => {
      const feedback = document.getElementById("battle-feedback");
      if (!feedback) return;
      feedback.closest(".vn-window-body")?.scrollTo({ top: 0 });
      feedback.focus({ preventScroll: true });
      const explanation = feedback.querySelector(".quiz-explanation");
      if (explanation && explanation.getBoundingClientRect().top > window.innerHeight - 48) explanation.scrollIntoView({ block: "nearest" });
    };
    // A newly saved answer gets a short, optional visual beat. Restored frames,
    // hidden tabs and reduced-motion preferences never wait for an animation.
    if (animatedAnswer !== answerKey || reduceMotion || document.hidden ||
        systemMotionReduced()) {
      focusFeedback();
      return;
    }
    const timer = window.setTimeout(focusFeedback, 420);
    const cancel = () => window.clearTimeout(timer);
    const onVisibility = () => {
      if (document.hidden) {
        cancel();
        focusFeedback();
      }
    };
    // A player who starts interacting should keep their chosen focus.
    document.addEventListener("pointerdown", cancel, true);
    document.addEventListener("keydown", cancel, true);
    document.addEventListener("visibilitychange", onVisibility);
    return () => {
      cancel();
      document.removeEventListener("pointerdown", cancel, true);
      document.removeEventListener("keydown", cancel, true);
      document.removeEventListener("visibilitychange", onVisibility);
    };
  }, [active.phase, active.roundIndex, animatedAnswer, answerKey, reduceMotion, holding]);
  const frame = active.frame;
  const isDialogue = active.phase === "dialogue";
  // A question and its explanation (2026-11-28 user decision): a part of the talk, not a card over it. The opponent asks in
  // the talk's window, the options float above it as the talk's choices do, and the explanation comes in the window in
  // the question's place (QuizChoices). The talk and the quiz are one conversation's scene (ConversationScene); the
  // reasoning and the result keep a layout of their own (battle.css).
  const quizCard = active.phase === "question" || active.phase === "feedback";
  const inTalk = isDialogue || quizCard;
  // The line's scene tags (LineStage), only while the talk shows its line.
  const staging = isDialogue && frame ? frame : undefined;
  // The scene's weather and tint (# weather:, # tint:) in every phase: its frame's, or what the battle keeps over a call.
  const atmosphere = frame ?? active;
  // What the line's screen shows: the next button at the end of a part, the conversation's choices, and what a rebuttal line hides.
  const chrome = battleChrome(active, battle);
  const choosing = chrome.choosing;
  const partEnd = !!chrome.advance;
  // The line's background; over a quiz, the reasoning and the result the one its last line showed (battleBackgroundId).
  const backgroundId = battleBackgroundId(active, battle);
  const landmark = landmarks.find((item) => item.id === battle.landmarkId);
  // Keep the same registered location photograph across dialogue, questions
  // and results. A city-wide finale has no landmark: its story's background.
  const landmarkAsset = tourismAssets.find((asset) => asset.id === landmark?.imageAssetId);
  // An answer's reveal: the landmark's photo, or another of its observation photos the question names.
  const revealPhoto = (assetId: string | undefined) => assetId ? tourismAssets.find((asset) => asset.id === assetId) : landmarkAsset;
  // The city that dresses the figures here, with the battle (SceneDress: her portrait and her face by the quiz card, the
  // opponent's portrait, the figures of a mini-game).
  const cityId = battle.cityId ?? landmark?.cityId;
  const storyId = battle.storyId;
  // Reactions belong to their target, independently of the current speaker.
  // Unannotated frames retain the existing Ink and expression behavior.
  const heroineReaction = isDialogue && frame
    ? resolveDialogueReaction(dialogueReactions, storyId, frame, "heroine")
    : undefined;
  const enemyReaction = isDialogue && frame
    ? resolveDialogueReaction(dialogueReactions, storyId, frame, "enemy")
    : undefined;
  const heroineEmotion = heroineReaction?.expression ?? (frame && frame.speaker !== "enemy"
    ? resolveDialogueExpression(dialogueExpressions, storyId, frame)
    : "neutral");
  // The opponent stands from the start; a person with a figure who speaks in their own name takes their place from that
  // line until the opponent speaks or reacts again, or the talk gives way to a question, where the opponent asks
  // (scene-stage.ts). She stands in the talk. A line's `# leave:` takes her or the one opposite off until they come
  // again (her next line or reaction; the opponent's next line or reaction, or their question); the place opposite stays
  // empty meanwhile. Only who stands there is drawn. A person line whose figure is the opponent's own is the opponent
  // speaking under the name the heroine knows them by before they give theirs (an alias of progression/story.json people,
  // 2026-11-11): their figure, expression and reaction stay the opponent's.
  const opponentFigure = characterForBattle(battle.id);
  const stageScene = sceneStageOf("battle", opponentFigure);
  // Over a question the opponent asks: they speak (their name band over them, she listens); over its explanation, the
  // narration, no one does.
  const line: StageLine = isDialogue && frame ? stageLine(frame, storyState.people, { heroine: !!heroineReaction, enemy: !!enemyReaction })
    : active.phase === "question" || holding ? { speaker: "enemy", enemyCue: true } : { enemyCue: true };
  const plate = speakerPlate(frame ?? { speaker: "narrator" }, { heroine: game.heroineName, player: game.playerName, enemy: battle.enemyNameJa },
    storyState.people);
  // A remembered line's plate and window (`# remembered`): in the talk only (a quiz shows no line).
  const remembered = isDialogue && plate.remembered;
  // The explanation stands where the line would: a tap on the scene goes on to the opponent's reaction, as its 「→」 does
  // (the wayside quiz's way, 2026-11-16 user decision). While a right answer is held still nothing reads on.
  const feedbackShown = active.phase === "feedback" && !!answer && !holding;
  const talk = useConversation({
    scene: `${battle.id}:${record?.attempts ?? 0}`,
    // Each part of the battle's talk opens on its establishing shot (the camera comes in with its next line; stage-cast.css);
    // its questions and their explanations are seen as near as the talk.
    shot: isDialogue ? `${battle.id}:${active.phase}` : false,
    revision: game.revision,
    // A line's `# cutin: name` shows its speaker's name plate over the scene for a moment (NameCutIn): the opponent's
    // heading (role, name, the quote when written), or a person's. An episode's title card over the opening holds it.
    line: { key: displayedStoryState ?? "", speaker: loggedSpeaker(plate), text: frame?.text ?? "", delivery: frame?.delivery,
      letterJa: frame?.letter?.translationJa, cutInHeld: introHeld,
      cutIn: isDialogue && frame
        ? nameCutIn(frame, { titleJa: battle.enemyTitleJa, nameJa: battle.enemyNameJa, ...(battle.enemyQuoteJa ? { quoteJa: battle.enemyQuoteJa } : {}) },
          storyState.people)
        : undefined },
    // In the talk, those who stay walk to their new places as someone comes or goes (useStageGlide); the quiz's stage changes
    // at once. Outside the talk the opponent stands alone opposite her (two or three in a stretch of `# together:` give way
    // to the one who asks).
    stage: { line, scene: stageScene, glide: isDialogue, only: isDialogue ? undefined : (figure) => figureIsEnemy(figure, stageScene) },
    reduceMotion,
    // Outside the talk (an answer's explanation) there is no line to wait for.
    advance: { go: onAdvance, blocked: coveredByCutIn || choosing, needsReady: isDialogue },
    auto: { can: isDialogue && !!frame && !partEnd && !choosing, enabled: autoAdvanceEnabled, readSkip,
      lineId: isDialogue && frame?.text ? readLineId(battle.id, frame.text) : null },
    tap: { active: isDialogue || feedbackShown, choicesShown: isDialogue && choosing, result: { shown: feedbackShown } },
    band: { shown: inTalk },
  });
  // Start each new scene at the top of its own reading area (the talk's window, the reasoning's panel), without moving
  // the page or disturbing a question when a notebook opens.
  useLayoutEffect(() => {
    if (active.phase !== "feedback") (inTalk ? talk.bodyRef.current : readingArea.current)?.scrollTo({ top: 0 });
  }, [active.phase, active.roundIndex, displayedStoryState]);
  const opponentSpeaks = frame?.speaker === "enemy" || line.personFigure === opponentFigure;
  const enemyEmotion = enemyReaction?.expression ?? (opponentSpeaks && frame ? frame.emotion : "neutral");
  // The opponent drawn while their figure has no picture (none for an abstract one).
  const enemyFallback = battle.portrait === "abstract" ? undefined
    : <EnemyPortrait emotion={enemyEmotion} variant={battle.format} portrait={battle.portrait} />;
  const { show } = talk.window;
  useEffect(() => {
    if (!isDialogue) show();
  }, [isDialogue, show]);
  const isResult = active.phase === "result";
  // What the options show of the answer: nothing yet while a right answer is held (they stay as they were tapped).
  const shownAnswer = holding ? undefined : answer;
  const isSpecial = !!battle.reasoning;
  // The result's ways on (BattleResult): one is taken by a tap anywhere, several are buttons.
  const resultWays: ResultWay[] = isResult ? [
    ...(nextStoryBattle && onNextStoryBattle ? [{ labelJa: nextStoryBattle.actionLabelJa, onPress: onNextStoryBattle,
      testId: `next-story-battle-${nextStoryBattle.battleId}`, note: nextStoryBattle.descriptionJa }] : []),
    ...(onEpilogue ? [{ labelJa: t("エピローグへ進む"), onPress: onEpilogue, testId: "city-epilogue-start" }] : []),
    ...(onLeave ? [{ labelJa: leaveLabel ?? (isSpecial ? t("街歩きへ戻る") : t("街歩きへ進む")), onPress: onLeave }] : []),
    ...(onNextEpisode ? [{ labelJa: nextIsFinale ? t("都市ボスに挑む") : t("次の観光地へ進む"), onPress: onNextEpisode, testId: "next-tourism" }] : []),
  ] : [];

  // The battle's picture: its landmark's photo, or its story's background.
  const picture = <CanalScene backgroundId={backgroundId} imageAssetId={landmarkAsset?.id} />;
  // The battle's heading in every phase (S5): its landmark, or the battle's title for a city finale; 手がかり帳 is in the
  // header, shown at a choice: the talk's choices, a question, the reasoning stop (whose panel also has its own 「手がかり帳を開く」).
  const heading = <SceneHeading label={landmark?.nameJa ?? battle.titleJa} badge={tourSceneBadge(game)} />;

  if (!inTalk) return (
    // The reasoning and the result: the opponent's heading and figure over the place's picture, and the panel under them.
    <SceneDress sceneId={battle.id} cityId={cityId}>
      <div className="battle-screen" data-phase={active.phase}>
        <div className="battle-backdrop">
          {picture}
          <SceneTint color={sceneTimeTint(game.travel.minute, atmosphere.tint === "off")} />
        </div>
        <WeatherLayer weather={atmosphere.weather} />
        {heading}
        <div className={`battle-stage battle-stage-compact${battle.scope === "city_finale" ? " finale-stage" : ""}`}>
          <div className="battle-enemy-info">
            <p className="eyebrow">{battle.titleJa}</p>
            <p className="enemy-title">{battle.enemyTitleJa}</p>
            <h2>{battle.enemyNameJa}</h2>
            <p className="enemy-detail">{battle.enemyDescriptionJa}</p>
          </div>
          <div className="battle-characters">
            <div className="battle-character-slot battle-enemy">
              <CharacterPortrait characterId={opponentFigure} emotion={enemyEmotion} fallback={enemyFallback} />
            </div>
          </div>
        </div>
        <section ref={readingArea} className="paper battle-paper" aria-label={t("クイズ")} aria-hidden={coveredByCutIn || undefined}
          inert={coveredByCutIn || undefined}>
          {isResult ? (
            <BattleResult outcome={outcome} score={active.score} total={quiz.questions.length} clearedEpisode={clearedEpisode}
              reduceMotion={reduceMotion} ways={resultWays} />
          ) : (
            <ReasoningPanel game={game} onPress={onPress} onSubmit={onSubmitEvidence} onNotebook={onNotebook} />
          )}
        </section>
        {cutIn && <ReasoningCutIn kind={cutIn} reduceMotion={reduceMotion} onComplete={() => {
          setCutIn(null);
          window.requestAnimationFrame(() =>
            readingArea.current?.querySelector<HTMLButtonElement>('[data-testid="reasoning-notebook"]')?.focus({ preventScroll: true }),
          );
        }} />}
      </div>
    </SceneDress>
  );

  // The stamp over the scene: a special battle's answer and the last answer of a full score. An ordinary quiz's right
  // answer has its 「○ 正解！」 on the option itself (QuizChoices; 2026-11-28 user decision).
  const answerEffect = active.phase === "feedback" && answer && effectAnswer === answerKey && (isSpecial || perfectAnswer) && (
    <div
      className={`answer-effect ${answer.correct ? "answer-effect-correct" : "answer-effect-incorrect"}${perfectAnswer ? " answer-effect-perfect" : ""}`}
      data-testid="answer-effect"
      data-result={answer.correct ? "correct" : "incorrect"}
      data-perfect={perfectAnswer || undefined}
      aria-hidden="true"
    >
      <div className="answer-effect-rays">
        {Array.from({ length: 8 }, (_, index) => <i key={index} />)}
      </div>
      <div className="answer-effect-stamp">
        {perfectAnswer ? <><span className="answer-effect-perfect-title">Perfect</span><strong>{t("全問正解")}</strong></> : <>
          <span className="answer-effect-symbol">{answer.correct ? "○" : "×"}</span>
          <strong>{answer.correct ? t("正解！") : t("不正解")}</strong>
        </>}
      </div>
    </div>
  );
  // The options float above the window, which keeps the question they answer, as the talk's choices do; her whisper (the
  // hint) above them, and after a right answer her line in its place (HeroineNote).
  const quizChoices = question && <div className="vn-choices battle-quiz-choices">
    {/* The hint as the heroine's whisper: her words when the question has them (hintHeroineJa), else its hint (hintJa,
        plain narration: shown as her note, not quoted as her words). Always shown over the options, with no button to
        open or close it (user decision 2026-11-11). */}
    {(active.phase === "question" || holding) && (
      <HeroineNote
        className="hint-whisper"
        label={t("{name}の耳打ち", { name: game.heroineName })}
        hideLabel
        text={question.hintHeroineJa ?? question.hintJa}
        emotion="smile"
      />
    )}
    {/* Her short line on a right answer, only where the question has one (heroineCorrectJa). */}
    {feedbackShown && answer?.correct && question.heroineCorrectJa && (
      <HeroineNote
        label={game.heroineName}
        text={question.heroineCorrectJa}
        emotion="happy"
        testId="heroine-correct"
      />
    )}
    <QuizChoices
      question={question}
      answer={shownAnswer}
      disabled={active.phase !== "question"}
      chosenId={answer?.optionId}
      glowing={!holding && active.phase === "feedback" && glowAnswer === answerKey}
      popping={active.phase === "feedback" && effectAnswer === answerKey}
      animateLeaving={animatedAnswer === answerKey && !reduceMotion}
      onAnswer={(optionId) => {
        if (onAnswer(optionId)) {
          answeredAt.current = performance.now();
          setAnswerSettling(true);
          const key = `${battle.id}:${active.roundIndex}:${optionId}`;
          setAnimatedAnswer(key);
          const moving = !reduceMotion && !document.hidden && !systemMotionReduced();
          // A right answer: held still first (its pulse, sound, mark and explanation come after); under reduced
          // motion no hold, its glow at once. A wrong one of a special battle: its stamp.
          const beat = answerBeat({ right: optionId === question.correctOptionId, moving, special: isSpecial });
          if (beat === "hold") setHeldAnswer(key);
          else if (beat === "glow") setGlowAnswer(key);
          else if (beat === "stamp") setEffectAnswer(key);
        }
      }}
    />
  </div>;

  return (
    <ConversationScene talk={talk} dress={{ sceneId: battle.id, cityId }}
      className={`battle-talk${answer && animatedAnswer === answerKey ? " answer-animating" : ""}`}
      root={{
        // The second tap of a double tap on an answer is ignored, whatever moved under it.
        onClickCapture: (event) => {
          if (answeredAt.current !== null && isSecondTap(performance.now() - answeredAt.current)) {
            event.preventDefault();
            event.stopPropagation();
            // Heard and ignored: a faint ring where it landed (2026-11-13).
            if (event.detail > 0) showIgnoredTap(event.clientX, event.clientY);
          }
        },
        "data-phase": active.phase,
        "data-answer-settling": answerSettling || undefined,
        // ためと決め: the right answer held still (battle.css keeps the options as they were tapped, the chosen one pressed).
        "data-answer-held": holding || undefined,
        "data-effect-active": active.phase === "feedback" && effectAnswer === answerKey || undefined,
        // An ordinary quiz's wrong answer, saved in this screen, plays no stamp: the option chosen gives a small shake (battle.css).
        "data-answer-missed": active.phase === "feedback" && !!answer && !answer.correct && !isSpecial && animatedAnswer === answerKey || undefined,
      }}
      hasChoices={quizCard || choosing} picture={picture} minute={game.travel.minute} staging={staging} atmosphere={atmosphere}
      itemOut={itemOutCard(game, staging?.itemOut)} heading={heading}
      cast={{ opposite: true, heroine: { emotion: heroineEmotion, mark: heroineReaction?.mark },
        // The opponent's expression, mark and drawn figure wherever they stand; a person's one picture as it is.
        lookOf: (figure) => figureIsEnemy(figure, stageScene) ? { emotion: enemyEmotion, mark: enemyReaction?.mark, fallback: enemyFallback } : undefined }}
      // Over a question the opponent asks, a small 「Quiz」 by their name (the options above are scored, a talk's choices
      // never are; 2026-11-28 user decision); the explanation is no one's words, with no name over it.
      plate={quizCard ? {
        name: <>{battle.enemyNameJa}<span className="speaker-tag" data-testid="quiz-mark">
          <span className="sr-only">（</span><span lang="en">Quiz</span><span className="sr-only">）</span>
        </span></>,
        narration: feedbackShown,
      } : { name: plate.name, narration: !!frame && plate.narration, remembered }}
      window={{ label: t("クイズ"), testId: chrome.rebuttal ? "reasoning-rebuttal" : undefined, covered: coveredByCutIn }}
      choices={quizCard ? quizChoices : frame && choosing && onChoose && <ConversationChoices talk={talk} minigame={frame.minigame} heroineEmotion={heroineEmotion}>
        <Choices point={String(game.revision)} open={talk.ready} choices={choices} onChoose={onChoose} onTaken={talk.choice.leave} testId="battle-choice" />
      </ConversationChoices>}
      // No talk's tools (隠す・ログ・高速送り) over a question and its explanation (2026-11-28 user decision).
      tools={isDialogue}
      over={<>
        {answerEffect}
        {quizCutIn && <QuizCutIn reduceMotion={reduceMotion} onComplete={() => {
          setQuizCutIn(false);
          // The talk's line or button that had the focus went with the talk: once the question takes it again, a lost
          // focus goes where a new screen's does (the scene's heading, scene-focus.ts), never left on the page body. A
          // focus placed meanwhile (the header's ≡メニュー) stays.
          window.requestAnimationFrame(() => focusSceneHeading(document.getElementById("main")));
        }} />}
      </>}>
      {isDialogue ? frame && (
        <ConversationLine talk={talk} frame={frame} names={{ heroine: game.heroineName, player: game.playerName, enemy: battle.enemyNameJa }}
          compact={choosing} speed={speed} next={chrome.advance ?? false} />
      ) : feedbackShown && answer ? <>
        <div className="quiz-feedback" data-testid="battle-feedback" id="battle-feedback" tabIndex={-1}>
          <h3 className="sr-only" role="status">{answer.correct ? t("正解") : t("不正解")}</h3>
          {/* After a wrong answer the right option shows it (its mark, QuizChoices); screen readers hear it here, read on
              from the explanation. */}
          {!answer.correct && (
            <p className="sr-only" data-testid="correct-answer">
              {t("正しい答え：")}
              {question.options.find((option) => option.id === question.correctOptionId)?.textJa}
            </p>
          )}
          {/* The explanation as the narration (2026-11-28 user decision: no one's words, so she is no teacher). */}
          <p className="quiz-explanation">{answer.correct ? question.correctExplanationJa : question.incorrectExplanationJa}</p>
          {/* The reveal on the landmark photo, only where the question has a region (revealRegion); on another of its
              observation photos where the question names one (revealImageAssetId, 2026-11-30). */}
          {question.revealRegion && revealPhoto(question.revealImageAssetId) && (
            <LandmarkReveal
              key={question.id}
              asset={revealPhoto(question.revealImageAssetId)!}
              region={question.revealRegion}
              captionJa={question.revealCaptionJa}
            />
          )}
          {/* Its sources, with the answer chosen, are in ≡メニュー's 「画面の出典」 while it shows (2026-11-20 user decision). */}
        </div>
        <NextButton testId="battle-advance" label={t("相手の反応を見る")} onPress={talk.advance} />
      </> : (
        <div className="question-area" data-testid="battle-question">
          {/* The battle's progress, for screen readers only (no question count on the screen). */}
          <p className="sr-only">{t("第{number}問 / 全{total}問", { number: active.roundIndex + 1, total: quiz.questions.length })}</p>
          <h2 className="quiz-question">{question.questionJa}</h2>
        </div>
      )}
    </ConversationScene>
  );
}
