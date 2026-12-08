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
};

/** The view contains no game rules: all changes are committed by the caller. */
export function SceneScreen({ view, speed, reduceMotion, autoAdvanceEnabled = false, readSkip, onAdvance, onChoose, onFinish, onLogoComplete }: {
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
}) {
  // A remembered line's plate and window (`# remembered`).
  const showLogo = !!view.logo;
  const remembered = !!view.remembered;
  const staging = view.staging;
  const choosing = view.choices.length > 0;
  const talk = useConversation({
    scene: view.id,
    revision: view.revision,
    // The line's name plate for a moment (`# cutin: name`).
    line: { key: String(view.revision), speaker: loggedSpeaker({ name: view.speaker, remembered }), text: view.text, delivery: view.delivery,
      letterJa: view.staging?.letter?.translationJa, cutIn: view.cutIn, cutInHeld: showLogo },
    // The heroine from her first line (or reaction) and the one opposite her, each to the scene's end or until another comes in.
    stage: { line: view.stage.line, scene: view.stage.scene },
    reduceMotion,
    advance: { go: () => (view.ended ? onFinish() : onAdvance()), blocked: showLogo },
    auto: { can: !view.ended && !choosing && !showLogo, enabled: autoAdvanceEnabled, readSkip,
      lineId: view.text ? readLineId(view.sceneId ?? view.id, view.text) : null },
    tap: { choicesShown: choosing },
  });
  return (<>
    {view.logo && <CityArrivalLogo nameJa={view.logo.nameJa} reduceMotion={reduceMotion} onEnd={onLogoComplete ?? (() => undefined)} />}
    <ConversationScene talk={talk} dress={{ sceneId: view.sceneId, cityId: view.cityId }} className="encounter-scene" testId="encounter-screen"
      // Not under an arrival's title card, which holds the first line.
      hasChoices={choosing} minute={view.minute} staging={staging} itemOut={view.itemOut} itemsHeld={showLogo}
      picture={view.backgroundAsset ? <img className="encounter-background" src={served(view.backgroundAsset.path)} alt="" decoding="async" fetchPriority="high" />
        : <CanalScene backgroundId={view.background} />}
      atmosphere={view.staging}
      heading={<SceneHeading label={view.placeJa} badge={view.badgeJa} />}
      cast={{ shown: !!(talk.stage.heroine || talk.stage.opposite), opposite: true, heroine: view.stage.heroine,
        lookOf: (figure) => {
          // The enemy's expression and mark on their figure (or the stranger's) wherever it stands.
          const enemyLook = figureIsEnemy(figure, view.stage.scene) ? view.stage.enemy : undefined;
          return { emotion: enemyLook?.emotion ?? "neutral", mark: enemyLook?.mark };
        } }}
      plate={{ name: view.speaker, narration: view.narration, remembered }}
      window={{ className: "encounter-dialogue", label: t("寄り道の会話"), covered: showLogo }}
      // The replies float above the window, which keeps the line they answer (conversation-choices.css .vn-choices).
      choices={choosing && <ConversationChoices talk={talk} minigame={view.minigame} heroineEmotion={view.stage.heroine.emotion}>
        <Choices point={String(view.revision)} open={talk.ready} choices={view.choices} label={t("返答を選ぶ")} onChoose={onChoose} onTaken={talk.choice.leave} />
      </ConversationChoices>}>
      <ConversationLine talk={talk} frame={{ speaker: "narrator", ...staging, text: view.text, japanese: view.japanese, delivery: view.delivery,
        voiceId: view.voiceId, seId: view.seId }} names={view.phoneNames ?? {}} compact={choosing} speed={speed}
        next={!choosing && view.ended && { testId: "encounter-advance", label: view.finishLabel ?? t("街歩きへ") }} />
    </ConversationScene>
  </>);
}
