import { useEffect } from "react";
import { dialogueExpressions, dialogueReactions, episodes, storyState } from "../../content";
import { resolveDialogueExpression } from "../../content/dialogue-expressions";
import { resolveDialogueReaction } from "../../content/dialogue-reactions";
import { activeEpilogueStoryId, epilogueScene } from "../../domain/epilogue";
import { scenePerson } from "../../domain/scene-person";
import { sceneById } from "../../domain/scene-effects";
import { getNextCity } from "../../domain/city-travel";
import { getJourneyForCity } from "../../content/journeys";
import type { GameState } from "../../domain/game";
import { itemOutCard } from "../../components/ItemOut";
import { CanalScene } from "../../components/CanalScene";
import { figureIsEnemy, sceneStageOf, stageLine } from "../../components/scene-stage";
import { loggedSpeaker, nameCutIn, speakerPlate } from "../../components/speaker-plate";
import { readLineId, type ReadSkip } from "../../components/read-skip";
import { useConversation } from "../../components/useConversation";
import { Choices, type ChoiceView } from "../conversation/Choices";
import { ConversationChoices, ConversationLine, ConversationScene } from "../conversation/ConversationScene";
import { t } from "../../i18n";

export function EpilogueScreen({
  game,
  speed,
  reduceMotion,
  autoAdvanceEnabled = false,
  readSkip,
  onAdvance,
  choices = [],
  onChoose,
}: {
  game: GameState;
  speed: number;
  reduceMotion: boolean;
  autoAdvanceEnabled?: boolean;
  /** This device's read lines: 高速送り stops at a line not read before (read-skip.ts). */
  readSkip?: ReadSkip;
  onAdvance: () => void;
  /** The shown choices of the open choice point (stage 3a; hidden ones are left out by the caller). */
  choices?: ChoiceView[];
  onChoose?: (index: number) => boolean;
}) {
  const active = game.activeEpilogue!;
  const nextCity = getJourneyForCity(game.currentCityId)?.cityTransition === "after_epilogue" ? getNextCity(game) : undefined;
  const frame = active.frame;
  const episode = episodes.find((item) => item.id === active.episodeId);
  const storyId = activeEpilogueStoryId(active) ?? episode?.epilogueStoryId ?? "";
  const reaction = resolveDialogueReaction(dialogueReactions, storyId, frame, "heroine");
  const heroineEmotion = reaction?.expression ?? resolveDialogueExpression(dialogueExpressions, storyId, frame);
  // The scene's person with a portrait (# person:) stands opposite her from their first line or reaction.
  const person = scenePerson(storyState.people, epilogueScene(active)?.people);
  const personReaction = person ? resolveDialogueReaction(dialogueReactions, storyId, frame, "enemy") : undefined;
  const stageScene = sceneStageOf("epilogue", person?.characterId);
  // The scene's person's expression and mark, on their figure wherever it stands (the other people have one picture each).
  const personEmotion = personReaction?.expression ?? (frame.speaker === "enemy" ? frame.emotion : "neutral");
  // The city finale's opponent: the first person of its scene (docs/17 stage 2c-3a).
  const finaleOpponent = storyState.people.find((item) => !!episode?.sceneId && item.id === sceneById(episode.sceneId)?.people[0]);
  const enemyName = person?.nameJa ?? finaleOpponent?.nameJa;
  const plate = speakerPlate(frame, { heroine: game.heroineName, player: game.playerName, enemy: enemyName }, storyState.people);
  // A line's `# cutin: name` shows its speaker's name plate for a moment (NameCutIn): for `# speaker: enemy`, the scene's
  // person, else the city finale's opponent (as its plate names them).
  const enemyCut = person ? { nameJa: person.nameJa, ...(person.titleJa ? { titleJa: person.titleJa } : {}) }
    : finaleOpponent && { nameJa: finaleOpponent.nameJa, ...(finaleOpponent.titleJa ? { titleJa: finaleOpponent.titleJa } : {}) };
  const choosing = frame.choices.length > 0;
  const talk = useConversation({
    scene: active.episodeId,
    revision: game.revision,
    line: { key: active.storyState, speaker: loggedSpeaker(plate), text: frame.text, delivery: frame.delivery, letterJa: frame.letter?.translationJa,
      cutIn: nameCutIn(frame, enemyCut, storyState.people) },
    // She stands from the start; opposite her, the scene's person from their first line or reaction, and a person with a
    // figure who speaks in their own name from that line, each until the other comes in (scene-stage.ts). A line's
    // `# leave:` takes her or them off until they come again (her next line or reaction, their next line or reaction).
    // Only who stands there is drawn.
    stage: { line: stageLine(frame, storyState.people, { heroine: !!reaction, enemy: !!personReaction }), scene: stageScene },
    reduceMotion,
    advance: { go: onAdvance },
    auto: { can: !frame.ended && !choosing, enabled: autoAdvanceEnabled, readSkip,
      lineId: frame.text ? readLineId(storyId || active.episodeId, frame.text) : null },
    tap: { choicesShown: choosing },
  });
  const label = { eyebrow: t("都市エピローグ"), heading: episode?.clearTitleJa ?? "", region: t("都市エピローグ"),
    next: nextCity ? t("{city}へ進む", { city: nextCity.city.nameJa }) : t("ふたりの街歩きへ"), testId: "city-epilogue-screen" };
  useEffect(() => {
    document
      .getElementById("city-epilogue-screen")
      ?.scrollIntoView({ block: "start" });
  }, []);
  return (
    <div id="city-epilogue-screen" data-testid={label.testId}>
      <ConversationScene talk={talk} dress={{ sceneId: active.episodeId, cityId: episode?.cityId ?? game.currentCityId }} hasChoices={choosing}
        picture={<CanalScene backgroundId={frame.background} />} minute={game.travel.minute} staging={frame}
        itemOut={itemOutCard(game, frame.itemOut)}
        cast={{ heroine: { emotion: heroineEmotion, mark: reaction?.mark },
          lookOf: (figure) => (figureIsEnemy(figure, stageScene) ? { emotion: personEmotion, mark: personReaction?.mark } : { emotion: "neutral" }) }}
        plate={plate} window={{ label: label.region }}
        choices={choosing && onChoose && (
          <ConversationChoices talk={talk} minigame={frame.minigame} heroineEmotion={heroineEmotion}>
            <Choices point={String(game.revision)} open={talk.ready} choices={choices} onChoose={onChoose} onTaken={talk.choice.leave} testId="epilogue-choice" />
          </ConversationChoices>
        )}>
        {/* The scene label names the scene: the heading stays for screen readers and for the focus only (2026-11-11 user decision). */}
        <p className="eyebrow sr-only">{label.eyebrow}</p>
        {/* Takes a lost focus when the talk opens (scene-focus.ts). */}
        <h1 className="sr-only" tabIndex={-1}>{label.heading}</h1>
        <ConversationLine talk={talk} frame={frame} names={{ heroine: game.heroineName, player: game.playerName, enemy: enemyName }} compact={choosing}
          speed={speed} next={frame.ended && { testId: "epilogue-advance", label: label.next }} />
      </ConversationScene>
    </div>
  );
}
