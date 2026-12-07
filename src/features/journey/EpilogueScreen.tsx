import { useEffect } from "react";
import { battles, dialogueExpressions, dialogueReactions, episodes, getCityContent, storyState } from "../../content";
import { resolveDialogueExpression } from "../../content/dialogue-expressions";
import { resolveDialogueReaction } from "../../content/dialogue-reactions";
import { activeEpilogueStoryId, epilogueScene } from "../../domain/epilogue";
import { scenePerson } from "../../domain/scene-person";
import { getNextCity } from "../../domain/city-travel";
import { tourLegUnderway } from "../../domain/tour";
import { getJourneyForCity } from "../../content/journeys";
import type { GameState } from "../../domain/game";
import { itemOutCard } from "../../components/ItemOut";
import { CanalScene } from "../../components/CanalScene";
import { figureIsEnemy, sceneStageOf, stageLine } from "../../components/scene-stage";
import { loggedSpeaker, nameCutIn, speakerPlate } from "../../components/speaker-plate";
import "./encounter.css";
import { readLineId, type ReadSkip } from "../../components/read-skip";
import { useConversation } from "../../components/useConversation";
import { CityArrivalLogo } from "./CityArrivalLogo";
import { SceneChoices, type SceneChoiceView } from "../../components/SceneChoices";
import { ConversationChoices, ConversationLine, ConversationScene } from "../conversation/ConversationScene";
import { t } from "../../i18n";

export function EpilogueScreen({
  game,
  speed,
  reduceMotion,
  autoAdvanceEnabled = false,
  readSkip,
  onAdvance,
  onLogoComplete,
  choices = [],
  onChoose,
}: {
  game: GameState;
  speed: number;
  reduceMotion: boolean;
  onSpeed: (value: number) => void;
  autoAdvanceEnabled?: boolean;
  /** This device's read lines: 高速送り stops at a line not read before (read-skip.ts). */
  readSkip?: ReadSkip;
  onAdvance: () => void;
  onLogoComplete?: () => void;
  /** The shown choices of the open choice point (stage 3a; hidden ones are left out by the caller). */
  choices?: SceneChoiceView[];
  onChoose?: (index: number) => void;
}) {
  const active = game.activeEpilogue!;
  const arrival = active.kind === "arrival";
  // A tour leg's narration (tour stage 2b) is read here too: its leg names it, and its end goes on with the tour.
  const leg = active.kind === "tour_leg" ? tourLegUnderway(game) : undefined;
  const showLogo = arrival && !active.logoComplete;
  const city = getCityContent(game.currentCityId).city;
  const nextCity = getJourneyForCity(game.currentCityId)?.cityTransition === "after_epilogue" ? getNextCity(game) : undefined;
  const frame = active.frame;
  const episode = episodes.find((item) => item.id === active.episodeId);
  const storyId = activeEpilogueStoryId(active) ?? episode?.epilogueStoryId ?? "";
  const reaction = resolveDialogueReaction(dialogueReactions, storyId, frame, "heroine");
  const heroineEmotion = reaction?.expression ?? resolveDialogueExpression(dialogueExpressions, storyId, frame);
  // The scene's person with a portrait (# person:) stands opposite her from their first line or reaction.
  const person = scenePerson(storyState.people, epilogueScene(active)?.people);
  const personReaction = person ? resolveDialogueReaction(dialogueReactions, storyId, frame, "enemy") : undefined;
  const stageScene = sceneStageOf(active.kind ?? "epilogue", person?.characterId);
  // The scene's person's expression and mark, on their figure wherever it stands (the other people have one picture each).
  const personEmotion = personReaction?.expression ?? (frame.speaker === "enemy" ? frame.emotion : "neutral");
  const finaleOpponent = battles.find((battle) => battle.id === episode?.battleId);
  const enemyName = person?.nameJa ?? finaleOpponent?.enemyNameJa;
  const plate = speakerPlate(frame, { heroine: game.heroineName, player: game.playerName, enemy: enemyName }, storyState.people);
  // A line's `# cutin: name` shows its speaker's name plate for a moment (NameCutIn): for `# speaker: enemy`, the scene's
  // person, else the city finale's opponent (as its plate names them). The city's title card over an arrival holds it.
  const enemyCut = person ? { nameJa: person.nameJa, ...(person.titleJa ? { titleJa: person.titleJa } : {}) }
    : finaleOpponent && { nameJa: finaleOpponent.enemyNameJa, titleJa: finaleOpponent.enemyTitleJa };
  const choosing = frame.choices.length > 0;
  const talk = useConversation({
    scene: active.episodeId,
    revision: game.revision,
    line: { key: active.storyState, speaker: loggedSpeaker(plate), text: frame.text, delivery: frame.delivery, letterJa: frame.letter?.translationJa,
      cutIn: nameCutIn(frame, enemyCut, storyState.people), cutInHeld: showLogo },
    // She stands from the start; opposite her, the scene's person from their first line or reaction, and a person with a
    // figure who speaks in their own name from that line, each until the other comes in (scene-stage.ts). A line's
    // `# leave:` takes her or them off until they come again (her next line or reaction, their next line or reaction).
    // Only who stands there is drawn.
    stage: { line: stageLine(frame, storyState.people, { heroine: !!reaction, enemy: !!personReaction }), scene: stageScene },
    reduceMotion,
    advance: { go: onAdvance, blocked: showLogo },
    auto: { can: !frame.ended && !choosing && !showLogo, enabled: autoAdvanceEnabled, readSkip,
      lineId: frame.text ? readLineId(storyId || active.episodeId, frame.text) : null },
    tap: { choicesShown: choosing },
    scrollKey: active.storyState,
  });
  const label = active.kind === "tour_leg"
    ? { eyebrow: t("ツアー"), heading: leg?.labelJa ?? t("ツアーの移動"), region: t("ツアーの移動の語り"), next: t("ツアーを続ける"), testId: "tour-leg-screen" }
    : arrival ? { eyebrow: t("旅のはじまり"), heading: t("{city}に到着", { city: city.nameJa }), region: t("到着の会話"), next: t("街を見に行く"), testId: "city-arrival-screen" }
      : { eyebrow: t("都市エピローグ"), heading: episode?.clearTitleJa ?? "", region: t("都市エピローグ"),
        next: nextCity ? t("{city}へ進む", { city: nextCity.city.nameJa }) : t("ふたりの街歩きへ"), testId: "city-epilogue-screen" };
  useEffect(() => {
    document
      .getElementById("city-epilogue-screen")
      ?.scrollIntoView({ block: "start" });
  }, []);
  return (
    <div id="city-epilogue-screen" data-testid={label.testId}>
      {showLogo && <CityArrivalLogo nameJa={city.nameJa} reduceMotion={reduceMotion} onEnd={onLogoComplete ?? (() => undefined)} />}
      <ConversationScene talk={talk} dress={{ sceneId: active.episodeId, cityId: episode?.cityId ?? game.currentCityId }} hasChoices={choosing}
        picture={<CanalScene backgroundId={frame.background} />} minute={game.travel.minute} staging={frame}
        // Not under an arrival's title card, which holds the first line.
        itemOut={itemOutCard(game, frame.itemOut)} itemsHeld={showLogo}
        cast={{ heroine: { emotion: heroineEmotion, mark: reaction?.mark },
          lookOf: (figure) => (figureIsEnemy(figure, stageScene) ? { emotion: personEmotion, mark: personReaction?.mark } : { emotion: "neutral" }) }}
        plate={plate} window={{ className: "story-paper", label: label.region, covered: showLogo }}
        choices={choosing && onChoose && (
          <ConversationChoices talk={talk} minigame={frame.minigame} heroineEmotion={heroineEmotion}>
            <SceneChoices choices={choices} disabled={!talk.ready} onChoose={onChoose} testId="epilogue-choice" />
          </ConversationChoices>
        )}>
        {/* The scene label names the scene (an arrival's city also has its title card): the heading stays for
            screen readers and for the focus only, in an arrival, an epilogue and a tour leg (2026-11-11 user decision). */}
        <p className="eyebrow sr-only">{label.eyebrow}</p>
        {/* Takes a lost focus when the talk opens (scene-focus.ts); inert under an arrival's title card. */}
        <h1 className="sr-only" tabIndex={-1}>{label.heading}</h1>
        <ConversationLine talk={talk} frame={frame} names={{ heroine: game.heroineName, player: game.playerName, enemy: enemyName }} compact={choosing}
          speed={speed} next={frame.ended && { testId: arrival ? "arrival-advance" : "epilogue-advance", label: label.next }} />
      </ConversationScene>
    </div>
  );
}
