import { t } from "../../i18n";
import { useEffect } from "react";
import { tourSceneBadge } from "../../domain/tour";
import {
  landmarks,
  tourismAssets,
  dialogueExpressions,
  dialogueReactions,
  storyState,
} from "../../content";
import { resolveDialogueExpression } from "../../content/dialogue-expressions";
import { resolveDialogueReaction } from "../../content/dialogue-reactions";
import { activeGuideStoryId } from "../../domain/tourism";
import type { GameState } from "../../domain/game";
import { itemOutCard } from "../../components/ItemOut";
import { CanalScene } from "../../components/CanalScene";
import { sceneStageOf, stageLine } from "../../components/scene-stage";
import { loggedSpeaker, nameCutIn, speakerPlate } from "../../components/speaker-plate";
import { readLineId, type ReadSkip } from "../../components/read-skip";
import { Choices, type ChoiceView } from "../conversation/Choices";
import { SceneHeading } from "../../components/SceneHeading";
import { useConversation } from "../../components/useConversation";
import { ConversationChoices, ConversationLine, ConversationScene } from "../conversation/ConversationScene";
import { LandmarkObservation } from "./LandmarkObservation";
export { SceneObservationScreen } from "./LandmarkObservation";
import { guideEndLabel } from "./guide-end";
import "./tourism.css";

/** A guide's stage: she stands from the start; no one stands for `# speaker: enemy`. */
const GUIDE_STAGE = sceneStageOf("guide");

interface Props {
  game: GameState;
  speed: number;
  reduceMotion: boolean;
  onAdvance: () => void;
  onDiscover: (id: string) => boolean;
  onNotebook: () => void;
  onProceed: () => void;
  onReplayGuide: () => void;
  autoAdvanceEnabled?: boolean;
  /** This device's read lines: 高速送り stops at a line not read before (read-skip.ts). */
  readSkip?: ReadSkip;
  /** The guide's shown choices (stage 3a; hidden ones are left out by the caller) and choosing one. */
  guideChoices?: ChoiceView[];
  onChooseGuide?: (index: number) => boolean;
}

export function TourismScreen({
  game,
  speed,
  reduceMotion,
  autoAdvanceEnabled = false,
  readSkip,
  onAdvance,
  onDiscover,
  onNotebook,
  onProceed,
  onReplayGuide,
  guideChoices = [],
  onChooseGuide,
}: Props) {
  const active = game.activeTourism!;
  const landmark = landmarks.find((item) => item.id === active.landmarkId)!;
  const asset = tourismAssets.find(
    (item) => item.id === landmark.imageAssetId,
  )!;
  const frame = active.frame;
  const guideStoryId = activeGuideStoryId(active) ?? landmark.guideStoryId ?? "";
  const endLabel = guideEndLabel(landmark, !!active.replay);
  const guiding = active.phase === "guide";
  const reaction = frame && guiding
    ? resolveDialogueReaction(dialogueReactions, guideStoryId, frame, "heroine")
    : undefined;
  const heroineEmotion = frame && guiding ? reaction?.expression ?? resolveDialogueExpression(dialogueExpressions, guideStoryId, frame) : "neutral";
  const plate = speakerPlate(frame ?? { speaker: "narrator" }, { heroine: game.heroineName, player: game.playerName }, storyState.people);
  const choosing = !!frame?.choices.length;
  const talk = useConversation({
    scene: `${active.landmarkId}:${active.phase}`,
    shot: active.landmarkId,
    revision: game.revision,
    // A line's `# cutin: name` shows its speaker's name plate for a moment (NameCutIn; a person's: a guide has no one opposite).
    line: { key: active.storyState ?? "", speaker: loggedSpeaker(plate), text: frame?.text ?? "", delivery: frame?.delivery,
      letterJa: frame?.letter?.translationJa, cutIn: frame ? nameCutIn(frame, undefined, storyState.people) : undefined },
    // She stands from the guide's start; a person with a figure who speaks in their own name stands opposite her from that line
    // (scene-stage.ts). A guide read again starts with her alone. A line's `# leave:` takes her or them off until they
    // come again (her next line or reaction, their next line). Only who stands there is drawn.
    stage: { line: guiding ? stageLine(frame, storyState.people, { heroine: !!reaction }) : {}, scene: GUIDE_STAGE, key: active.phase },
    reduceMotion,
    advance: { go: onAdvance },
    auto: { can: guiding && !!frame && !frame.ended && !choosing, enabled: autoAdvanceEnabled, readSkip,
      lineId: guiding && frame?.text ? readLineId(guideStoryId || active.landmarkId, frame.text) : null },
    tap: { active: guiding && !!frame, choicesShown: choosing },
    band: { shown: !!frame },
  });
  useEffect(() => {
    document
      .getElementById("tourism-screen")
      ?.scrollIntoView({ block: "start" });
  }, [active.landmarkId]);


  return (
    <section
      className={`tourism-screen${guiding ? " guide-active" : ""}`}
      id="tourism-screen"
      data-testid="tourism-screen"
    >
      {/* (The observation shows its own photo's note: LandmarkObservation.) */}
      {guiding && frame && asset.isPlaceholder && (
        <p className="image-placeholder-note">
          {t("仮画像です。実物の細部を再現した資料ではありません。")}
        </p>
      )}
      {guiding && frame ? (
        <ConversationScene talk={talk} dress={{ sceneId: landmark.id, cityId: landmark.cityId }} className="tourism-guide-scene"
          // The guide's heading (S5): its landmark, in the scene as every conversation's (the scene alone takes its taps).
          heading={<SceneHeading label={landmark.nameJa} badge={tourSceneBadge(game)} />}
          hasChoices={choosing} picture={<CanalScene backgroundId={frame.background} imageAssetId={landmark.imageAssetId} />}
          minute={game.travel.minute} staging={frame} itemOut={itemOutCard(game, frame.itemOut)} pictureAlt={asset.altJa}
          cast={{ heroine: { emotion: heroineEmotion, mark: reaction?.mark } }} plate={plate}
          window={{ testId: "tourism-guide" }}
          choices={choosing && onChooseGuide && (
            <ConversationChoices talk={talk} minigame={frame.minigame} heroineEmotion={heroineEmotion}>
              <Choices point={String(game.revision)} open={talk.ready} choices={guideChoices} onChoose={onChooseGuide} onTaken={talk.choice.leave} testId="guide-choice" />
            </ConversationChoices>
          )}>
          <ConversationLine talk={talk} frame={frame} names={{ heroine: game.heroineName, player: game.playerName }} compact={choosing} speed={speed}
            next={frame.ended && { testId: "tourism-advance", label: endLabel }} />
        </ConversationScene>
      ) : (
        // The observation (docs/17 stage 3a: shared with a scene's `-> observe ->`).
        <LandmarkObservation game={game} landmarkId={landmark.id} onDiscover={onDiscover} onNotebook={onNotebook}
          onProceed={onProceed} onReplayGuide={onReplayGuide} />
      )}
    </section>
  );
}
