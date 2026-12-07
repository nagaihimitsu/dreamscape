import { t } from "../../i18n";
import { getCityContent, dateDestinations, dialogueExpressions, dialogueReactions, storyState } from "../../content";
import type { DateDefinition } from "../../content";
import { resolveDialogueExpression } from "../../content/dialogue-expressions";
import { resolveDialogueReaction } from "../../content/dialogue-reactions";
import type { GameState } from "../../domain/game";
import { CanalScene } from "../../components/CanalScene";
import { sceneStageOf, stageLine } from "../../components/scene-stage";
import { loggedSpeaker, nameCutIn, speakerPlate } from "../../components/speaker-plate";
import { itemOutCard } from "../../components/ItemOut";
import { readLineId, type ReadSkip } from "../../components/read-skip";
import { dialogueObstructed } from "../../components/dialogueObstructed";
import { useConversation } from "../../components/useConversation";
import { resolveRomancePresentation } from "./romance-presentation";
import { SceneHeading } from "../../components/SceneHeading";
import { ConversationChoices, ConversationLine, ConversationScene } from "../conversation/ConversationScene";
import { Choices, type ChoiceView } from "../conversation/Choices";

/** A date's stage: she stands from the start; no one stands for `# speaker: enemy`. */
const DATE_STAGE = sceneStageOf("date");

export function RomanceScene({
  game,
  date,
  speed,
  autoAdvanceEnabled = false,
  readSkip,
  reduceMotion,
  onSelect,
  choices,
  onAdvance,
  onFinish,
}: {
  game: GameState;
  date: DateDefinition | undefined;
  speed: number;
  onSpeed: (speed: number) => void;
  autoAdvanceEnabled?: boolean;
  /** This device's read lines: 高速送り stops at a line not read before (read-skip.ts). */
  readSkip?: ReadSkip;
  reduceMotion: boolean;
  onSelect: (index: number, revision: number) => boolean;
  /** The replies as shown (decision 43: a date written with tags hides or greys some; shownSceneChoices). */
  choices: ChoiceView[];
  onAdvance: () => void;
  onFinish: () => void;
}) {
  const active = game.activeDate!;
  const frame = active.frame;
  // A restored save may still be reading the original Ink. Its annotations
  // and location belong to that script, not necessarily the replacement.
  const { storyId, destinationId } = resolveRomancePresentation(date, active);
  const destination = destinationId
    ? dateDestinations.find((item) => item.id === destinationId)
    : undefined;
  const reaction = resolveDialogueReaction(dialogueReactions, storyId, frame, "heroine");
  const emotion = reaction?.expression ?? resolveDialogueExpression(dialogueExpressions, storyId, frame);
  const plate = speakerPlate(frame, { heroine: game.heroineName, player: game.playerName }, storyState.people);
  const choosing = frame.choices.length > 0;
  const talk = useConversation({
    scene: active.dateId,
    revision: game.revision,
    // A line's `# cutin: name` shows its speaker's name plate for a moment (NameCutIn; a person's: a date has no one opposite).
    line: { key: active.storyState, speaker: loggedSpeaker(plate), text: frame.text, delivery: frame.delivery, letterJa: frame.letter?.translationJa,
      cutIn: nameCutIn(frame, undefined, storyState.people) },
    // She stands from the start; a person with a figure who speaks in their own name stands opposite her from that line
    // (scene-stage.ts); `# speaker: enemy` or its reaction (no one with a figure in a date) sends them off. A line's
    // `# leave:` takes her or them off until they come again (her next line or reaction, their next line). Only who
    // stands there is drawn.
    stage: { line: stageLine(frame, storyState.people,
      { heroine: !!reaction, enemy: !!resolveDialogueReaction(dialogueReactions, storyId, frame, "enemy") }), scene: DATE_STAGE },
    reduceMotion,
    advance: { go: () => (frame.ended ? onFinish() : onAdvance()), blocked: choosing },
    auto: { can: !frame.ended && !choosing, enabled: autoAdvanceEnabled, readSkip, lineId: frame.text ? readLineId(active.dateId, frame.text) : null },
    tap: { choicesShown: choosing },
    scrollKey: active.storyState,
  });
  return (
    <ConversationScene talk={talk} dress={{ sceneId: active.dateId, cityId: game.currentCityId }} className="romance-scene" testId="romance-scene"
      hasChoices={choosing} picture={<CanalScene backgroundId={frame.background} />} minute={game.travel.minute} staging={frame}
      itemOut={itemOutCard(game, frame.itemOut)}
      // The date's heading (D4): its destination, or 「デート」 when it has none.
      heading={<SceneHeading label={destination ? `${getCityContent(destination.cityId).city.nameJa} ／ ${destination.nameJa}` : t("デート")} />}
      cast={{ heroine: { emotion, mark: reaction?.mark } }} plate={plate}
      window={{ label: t("デートの会話") }}
      choices={choosing && (
        <ConversationChoices talk={talk} minigame={frame.minigame} heroineEmotion={emotion}>
          {/* No heading over them (2026-11-25 user decision: 「あなたは、どう返す？」 went, as 「返答を選んでください」 did on
              2026-11-11): the replies coming in one after another say it. A reply is taken only while the window shows
              and nothing lies over the talk. */}
          <Choices point={String(game.revision)} open={talk.ready} choices={choices} testId="date-choice" onTaken={talk.choice.leave}
            onChoose={(index) => !talk.window.hidden && !dialogueObstructed() && onSelect(index, game.revision)} />
        </ConversationChoices>
      )}>
      <ConversationLine talk={talk} frame={frame} names={{ heroine: game.heroineName, player: game.playerName }} compact={choosing} speed={speed}
        // The scene's last step: only the right-aligned 「→」, its name for screen readers alone (2026-11-27 user decision: no words).
        next={!choosing && frame.ended && { testId: "date-finish", label: date?.kind === "normal" ? t("デートを終える") : t("この時間を終える") }} />
    </ConversationScene>
  );
}
