import { t } from "../../i18n";
import { systemMotionReduced } from "../../components/reduced-motion";
import type { ChoiceDisplay } from "../../domain/scene-effects";
import { useEffect, useLayoutEffect, useRef, useState } from "react";
import { getCityContent, dateDestinations, dialogueExpressions, dialogueReactions, storyState } from "../../content";
import type { DateDefinition } from "../../content";
import { resolveDialogueExpression } from "../../content/dialogue-expressions";
import { resolveDialogueReaction } from "../../content/dialogue-reactions";
import type { GameState } from "../../domain/game";
import { CanalScene } from "../../components/CanalScene";
import { sceneStageOf, stageLine } from "../../components/scene-stage";
import { loggedSpeaker, nameCutIn, speakerPlate } from "../../components/speaker-plate";
import { itemOutCard } from "../../components/ItemOut";
import { playSe } from "../../audio/sound-effects";
import { readLineId, type ReadSkip } from "../../components/read-skip";
import { dialogueObstructed } from "../../components/dialogueObstructed";
import { useChoiceGuard } from "../../components/useChoiceGuard";
import { useConversation } from "../../components/useConversation";
import { resolveRomancePresentation } from "./romance-presentation";
import { SceneHeading } from "../../components/SceneHeading";
import { ConversationChoices, ConversationLine, ConversationScene } from "../conversation/ConversationScene";
import "./romance-scene.css";
import "../journey/encounter.css";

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
  choiceDisplay,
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
  /** How each choice shows (decision 43: a date written with tags hides or greys some); all open when left out. */
  choiceDisplay?: (index: number) => ChoiceDisplay;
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
  const pendingChoice = useRef<{
    revision: number;
    dateId: string;
    choiceCount: number;
    text: string;
  } | null>(null);
  const [exitingChoice, setExitingChoice] = useState<string | null>(null);
  // This is presentation only: the saved frame has already advanced. A
  // failed save never changes revision and cannot
  // trigger it; a reload has no pending visual state to replay.
  useLayoutEffect(() => {
    const choice = pendingChoice.current;
    if (!choice || choice.revision === game.revision) {
      setExitingChoice(null);
      return;
    }
    pendingChoice.current = null;
    if (
      active.dateId !== choice.dateId ||
      active.choiceCount !== choice.choiceCount + 1 ||
      reduceMotion ||
      document.hidden ||
      systemMotionReduced()
    ) {
      setExitingChoice(null);
      return;
    }
    setExitingChoice(choice.text);
    const timer = window.setTimeout(() => setExitingChoice(null), 240);
    return () => window.clearTimeout(timer);
  }, [game.revision, active.dateId, active.choiceCount, reduceMotion]);
  useEffect(() => {
    function clearWhenHidden() {
      if (document.hidden) setExitingChoice(null);
    }
    document.addEventListener("visibilitychange", clearWhenHidden);
    return () =>
      document.removeEventListener("visibilitychange", clearWhenHidden);
  }, []);
  // A reveal tap or the previous advance tap must not leak into a new choice (useChoiceGuard).
  const choiceGuard = useChoiceGuard(String(game.revision), talk.ready && choosing);
  /** Take a pressed choice; `text`: the pressed choice's, shown leaving. */
  const select = (index: number, text: string) => choiceGuard.take(() => {
    if (talk.window.hidden || dialogueObstructed()) return false;
    pendingChoice.current = { revision: game.revision, dateId: active.dateId, choiceCount: active.choiceCount, text };
    if (!onSelect(index, game.revision)) {
      pendingChoice.current = null;
      return false;
    }
    playSe("ui_confirm");
    return true;
  });
  return (
    <ConversationScene talk={talk} dress={{ sceneId: active.dateId, cityId: game.currentCityId }} className="romance-scene" testId="romance-scene"
      hasChoices={choosing} picture={<CanalScene backgroundId={frame.background} />} minute={game.travel.minute} staging={frame}
      itemOut={itemOutCard(game, frame.itemOut)}
      // The date's heading (D4): its destination, or 「デート」 when it has none.
      heading={<SceneHeading label={destination ? `${getCityContent(destination.cityId).city.nameJa} ／ ${destination.nameJa}` : t("デート")} />}
      cast={{ heroine: { emotion, mark: reaction?.mark } }} plate={plate}
      window={{ className: "story-paper", label: t("デートの会話"), chosen: exitingChoice && (
        <div className="vn-choice-exit" aria-hidden="true" onAnimationEnd={() => setExitingChoice(null)}>
          {exitingChoice}
        </div>
      ) }}
      choices={choosing && (
        <ConversationChoices talk={talk} minigame={frame.minigame} heroineEmotion={emotion}>
          <div className="choices">
            {/* No heading over them (2026-11-25 user decision: 「あなたは、どう返す？」 went, as 「返答を選んでください」 did on
                2026-11-11): the replies coming in one after another say it. */}
            {frame.choices.filter((choice) => choiceDisplay?.(choice.index).show !== "hidden").map((choice, index) => (
              <button
                disabled={!choiceGuard.armed || choiceDisplay?.(choice.index).show === "grey"}
                key={`${game.revision}-${choice.index}`}
                className="choice"
                data-testid="date-choice"
                onClick={() => select(choice.index, choice.text)}
              >
                <span className="choice-number">
                  {String(index + 1).padStart(2, "0")}
                </span>
                <span>{choice.text}</span>
              </button>
            ))}
          </div>
        </ConversationChoices>
      )}>
      <ConversationLine talk={talk} frame={frame} names={{ heroine: game.heroineName, player: game.playerName }} compact={choosing} speed={speed}
        // The scene's last step: only the right-aligned 「→」, its name for screen readers alone (2026-11-27 user decision: no words).
        next={!choosing && frame.ended && { testId: "date-finish", label: date?.kind === "normal" ? t("デートを終える") : t("この時間を終える") }} />
    </ConversationScene>
  );
}
