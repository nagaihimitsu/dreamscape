import { useEffect } from "react";
import { CanalScene } from "../../components/CanalScene";
import { SceneHeading } from "../../components/SceneHeading";
import { type ItemOutCard } from "../../components/ItemOut";
import { type PhoneNames } from "../../components/line-staging";
import { playSe } from "../../audio/sound-effects";
import { readLineId, type ReadSkip } from "../../components/read-skip";
import { useChoiceGuard } from "../../components/useChoiceGuard";
import { useConversation } from "../../components/useConversation";
import type { MiniGameTag } from "../../minigames/tag";
import { figureIsEnemy, type StageLine, type StageScene } from "../../components/scene-stage";
import { loggedSpeaker, type NameCutIn } from "../../components/speaker-plate";
import type { ReactionMark } from "../../content/dialogue-reactions";
import type { LineDelivery } from "../../content/tags";
import type { FrameStaging, Speaker, StoryFrame } from "../../story/frame-reader";
import type { TourismAsset } from "../../content/tourism-schemas";
import { formatMoneyForCity } from "../../content/currency";
import { EncounterChoices, type EncounterChoiceView } from "./EncounterChoices";
import { ConversationChoices, ConversationLine, ConversationScene, NextButton } from "../conversation/ConversationScene";
import "../romance/romance-scene.css";
import "./encounter.css";
import { served } from "../../components/served";
import { t } from "../../i18n";

export type EncounterScreenView = {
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
  choices: EncounterChoiceView[];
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
  quiz?: {
    id: string;
    questionJa: string;
    options: EncounterChoiceView[];
    result?: string;
  };
};

/** The view contains no game rules: all changes are committed by the caller. */
export function EncounterScreen({ view, speed, reduceMotion, autoAdvanceEnabled = false, readSkip, onAdvance, onChoose, onAnswer, onFinish }: {
  view: EncounterScreenView;
  speed: number;
  reduceMotion: boolean;
  onSpeed: (value: number) => void;
  autoAdvanceEnabled?: boolean;
  /** This device's read lines: 高速送り stops at a line not read before (read-skip.ts). */
  readSkip?: ReadSkip;
  onAdvance: () => void;
  onChoose: (index: number) => boolean;
  onAnswer: (index: number) => boolean;
  onFinish: () => void;
}) {
  const quiz = view.quiz;
  // A remembered line's plate and window (`# remembered`): not over a quiz, which shows no line.
  const remembered = !quiz && !!view.remembered;
  // The quiz (its question, its feedback) shows no line: the line's staging waits for the next one.
  const staging = quiz ? undefined : view.staging;
  // The quiz's verdict and explanation, its options gone: 「続きを読む」 or a tap on the scene goes on (2026-11-16 user decision).
  const resultShown = !!quiz?.result;
  const choosing = view.choices.length > 0;
  const talk = useConversation({
    scene: view.id,
    revision: view.revision,
    // The line's name plate for a moment (`# cutin: name`; none over a quiz, which shows no line).
    line: { key: String(view.revision), speaker: loggedSpeaker({ name: view.speaker, remembered }), text: quiz ? "" : view.text, delivery: view.delivery,
      letterJa: view.staging?.letter?.translationJa, cutIn: quiz ? undefined : view.cutIn },
    // The heroine from her first line (or reaction) and the one opposite her, each to the scene's end or until another comes in.
    stage: { line: view.stage.line, scene: view.stage.scene },
    reduceMotion,
    advance: { go: () => (view.ended ? onFinish() : onAdvance()), blocked: choosing || !!quiz },
    auto: { can: !view.ended && !quiz && !choosing, enabled: autoAdvanceEnabled, readSkip,
      lineId: !quiz && view.text ? readLineId(view.sceneId ?? view.id, view.text) : null },
    tap: { choicesShown: (!!quiz && !resultShown) || choosing, result: { shown: resultShown, go: onAdvance } },
  });
  const { onReady } = talk;
  useEffect(() => {
    if (quiz) onReady(true);
  }, [quiz, onReady]);
  // The replies and the quiz's options take a press a moment after the line or the question shows (useChoiceGuard).
  const choiceGuard = useChoiceGuard(String(view.revision), talk.ready);
  const select = (action: (index: number) => boolean) => (index: number) => {
    choiceGuard.take(() => {
      if (!action(index)) return false;
      playSe("ui_confirm");
      return true;
    });
  };
  return (
    <ConversationScene talk={talk} dress={{ sceneId: view.sceneId, cityId: view.cityId }} className="encounter-scene" testId="encounter-screen"
      hasChoices={!!quiz || choosing} minute={view.minute} staging={staging} itemOut={quiz ? undefined : view.itemOut}
      picture={view.backgroundAsset ? <img className="encounter-background" src={served(view.backgroundAsset.path)} alt="" decoding="async" fetchPriority="high" />
        : <CanalScene backgroundId={view.background} />}
      // The scene's weather stays over its quiz too.
      atmosphere={view.staging}
      heading={<SceneHeading label={view.placeJa} badge={view.badgeJa} />}
      cast={{ shown: !quiz && !!(talk.stage.heroine || talk.stage.opposite), opposite: true, heroine: view.stage.heroine,
        lookOf: (figure) => {
          // The enemy's expression and mark on their figure (or the stranger's) wherever it stands.
          const enemyLook = figureIsEnemy(figure, view.stage.scene) ? view.stage.enemy : undefined;
          return { emotion: enemyLook?.emotion ?? "neutral", mark: enemyLook?.mark };
        } }}
      plate={{ name: view.speaker, narration: view.narration, remembered }}
      window={{ className: "story-paper encounter-dialogue", label: t("寄り道の会話") }}
      // The replies float above the window, which keeps the line or the question they answer (romance-scene.css .vn-choices).
      choices={quiz ? !quiz.result && <div className="vn-choices">
        <EncounterChoices formatMoney={(amount) => formatMoneyForCity(view.cityId, amount)} id={quiz.id} choices={quiz.options} onChoose={select(onAnswer)} disabled={!choiceGuard.armed} />
      </div> : choosing && <ConversationChoices talk={talk} minigame={view.minigame} heroineEmotion={view.stage.heroine.emotion}>
        <EncounterChoices formatMoney={(amount) => formatMoneyForCity(view.cityId, amount)} id={view.id} choices={view.choices} onChoose={select(onChoose)} disabled={!choiceGuard.armed} />
      </ConversationChoices>}>
      {quiz ? (
        <>
          <p className="encounter-quiz-prompt">{quiz.questionJa}</p>
          {quiz.result && <><p role="status">{quiz.result}</p><NextButton testId="encounter-advance" label={t("続きを読む")} onPress={talk.continueResult} /></>}
        </>
      ) : (
        <ConversationLine talk={talk} frame={{ speaker: "narrator", ...staging, text: view.text, japanese: view.japanese, delivery: view.delivery,
          voiceId: view.voiceId, seId: view.seId }} names={view.phoneNames ?? {}} compact={choosing} speed={speed}
          next={!choosing && view.ended && { testId: "encounter-advance", label: view.finishLabel ?? t("街歩きへ") }} />
      )}
    </ConversationScene>
  );
}
