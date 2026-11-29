import { systemMotionReduced } from "../../components/reduced-motion";
import type { ChoiceDisplay } from "../../domain/scene-effects";
import { useEffect, useLayoutEffect, useRef, useState } from "react";
import { getCityContent, dateDestinations, dialogueExpressions, dialogueReactions, storyState } from "../../content";
import type { DateDefinition } from "../../content";
import { resolveDialogueExpression } from "../../content/dialogue-expressions";
import { resolveDialogueReaction } from "../../content/dialogue-reactions";
import type { GameState } from "../../domain/game";
import { CanalScene } from "../../components/CanalScene";
import { CharacterFigure, CharacterPortrait } from "../../components/CharacterPortrait";
import { oppositeFigures, sceneStageOf, stageCast, stageLine } from "../../components/scene-stage";
import { loggedSpeaker, nameCutIn, speakerPlate } from "../../components/speaker-plate";
import { NameCutInPlate, useNameCutIn } from "../../components/NameCutIn";
import { ComicEffect } from "../../components/ComicEffect";
import { DIALOGUE_WINDOW_ATTRIBUTE, DialogueText } from "../../components/DialogueText";
import { LineStage, PhotoShowLayer, RecallLayer } from "../../components/LineStage";
import { LineCards } from "../../components/LineCards";
import { SceneTint, WeatherLayer } from "../../components/SceneAtmosphere";
import { keepsAboveHeads } from "../../components/figures-top";
import { ItemShowLayer } from "../../components/ItemShow";
import { ItemOutLayer, itemOutCard } from "../../components/ItemOut";
import { sceneTimeTint } from "../journey/time-of-day";
import { lineCues, lineSpeed, showsSpeakerPlate } from "../../components/line-staging";
import { playSe } from "../../audio/sound-effects";
import { useDialogueLog } from "../../components/DialogueLog";
import { useDialogueScrollReset } from "../../components/useDialogueScrollReset";
import { useAutoAdvance } from "../../components/useAutoAdvance";
import { readLineId, type ReadSkip } from "../../components/read-skip";
import { DialogueControls, DialogueWindowHead } from "../../components/DialogueControls";
import { dialogueObstructed } from "../../components/dialogueObstructed";
import { DialogueWindowHide, DialogueWindowRestore, useDialogueWindow } from "../../components/DialogueWindowVisibility";
import { useSceneTap } from "../../components/useSceneTap";
import { useEstablishingShot } from "../../components/useEstablishingShot";
import { speakerSpot, useNameBand } from "../../components/name-band";
import { resolveRomancePresentation } from "./romance-presentation";
import { SceneHeading } from "../../components/SceneHeading";
import { ChoicePoint } from "../../minigames/host/ChoicePoint";
import { MiniGameSlot } from "../../minigames/host/MiniGameProvider";
import { stageLayout, useSceneStage } from "../../components/useSceneStage";
import { useStageGlide } from "../../components/useStageGlide";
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
  // She stands from the start; a person with a figure who speaks in their own name stands opposite her from that line
  // (scene-stage.ts); `# speaker: enemy` or its reaction (no one with a figure in a date) sends them off. A line's
  // `# leave:` takes her or them off until they come again (her next line or reaction, their next line). Only who
  // stands there is drawn.
  const { stage, focus, leaving } = useSceneStage(stageLine(frame, storyState.people,
    { heroine: !!reaction, enemy: !!resolveDialogueReaction(dialogueReactions, storyId, frame, "enemy") }), DATE_STAGE, "", reduceMotion);
  // Those who stay walk to their new places as someone comes or goes (useStageGlide).
  const stageLayer = useRef<HTMLDivElement>(null);
  useStageGlide(stageLayer, stageLayout(stage), { reduceMotion });
  const personId = stage.opposite?.figure;
  const cast = stageCast(stage);
  const plate = speakerPlate(frame, { heroine: game.heroineName, player: game.playerName }, storyState.people);
  const { name: speaker, narration, remembered } = plate;
  // A line's `# cutin: name` shows its speaker's name plate for a moment (NameCutIn; a person's: a date has no one opposite).
  const nameCut = useNameCutIn(nameCutIn(frame, undefined, storyState.people), active.storyState);
  const { ready, onReady, entries } = useDialogueLog(
    active.dateId,
    game.revision,
    loggedSpeaker(plate),
    frame.text,
    frame.delivery,
    frame.letter?.translationJa,
  );
  const windowVisibility = useDialogueWindow();
  const dialogueRef = useDialogueScrollReset<HTMLDivElement>(active.storyState);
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
  const [choiceReadyRevision, setChoiceReadyRevision] = useState<number | null>(
    null,
  );
  // A reveal tap or the previous advance tap must not leak into a new choice.
  // Native disabled buttons also protect keyboard and assistive input.
  useEffect(() => {
    if (!ready || !frame.choices.length) return;
    const timer = window.setTimeout(
      () => setChoiceReadyRevision(game.revision),
      300,
    );
    return () => window.clearTimeout(timer);
  }, [ready, frame.choices.length, game.revision]);
  const choiceLock = useRef(false);
  useEffect(() => {
    choiceLock.current = false;
  }, [game.revision]);
  /** Take a pressed choice; `text`: the pressed choice's, shown leaving. */
  function select(index: number, text?: string): boolean {
    if (choiceLock.current || windowVisibility.hidden || dialogueObstructed()) return false;
    choiceLock.current = true;
    pendingChoice.current = text === undefined ? null : { revision: game.revision, dateId: active.dateId, choiceCount: active.choiceCount, text };
    if (!onSelect(index, game.revision)) {
      choiceLock.current = false;
      pendingChoice.current = null;
      return false;
    }
    if (text !== undefined) playSe("ui_confirm");
    return true;
  }
  function advance() {
    if (!ready || frame.choices.length || windowVisibility.hidden || dialogueObstructed()) return;
    if (frame.ended) onFinish();
    else onAdvance();
  }
  const autoAdvance = useAutoAdvance({
    ready,
    canAdvance: !windowVisibility.hidden && !frame.ended && frame.choices.length === 0,
    text: frame.text,
    onAdvance: advance,
    defaultEnabled: autoAdvanceEnabled,
    readSkip,
    lineId: frame.text ? readLineId(active.dateId, frame.text) : null,
  });
  const sceneTap = useSceneTap({ active: true, lineShown: ready, choicesShown: frame.choices.length > 0, windowHidden: windowVisibility.hidden });
  const establishing = useEstablishingShot(active.dateId, game.revision);
  const band = useNameBand(speakerSpot(stage, focus), frame.speaker === "heroine", { sceneId: active.dateId, cityId: game.currentCityId });
  return (
    <div className="vn-scene romance-scene" data-testid="romance-scene" data-dialogue-hidden={windowVisibility.hidden || undefined} data-has-choices={frame.choices.length > 0} data-quiet={frame.quiet} data-establishing={establishing || undefined} {...sceneTap.props}>
      <div className="vn-background" data-testid="scene-picture">
        <CanalScene backgroundId={frame.background} />
        <SceneTint color={sceneTimeTint(game.travel.minute, frame.tint === "off")} />
      </div>
      <WeatherLayer weather={frame.weather} />
      <RecallLayer imageId={frame.recall} />
      <PhotoShowLayer photo={frame.photo} />
      <NameCutInPlate cutIn={nameCut} />
      <ItemShowLayer itemId={frame.itemShow} aboveHeads={keepsAboveHeads(frame.speaker)} quiet={!!frame.quiet} />
      <ItemOutLayer card={itemOutCard(game, frame.itemOut)} quiet={!!frame.quiet} />
      {/* The date's heading (D4): its destination, or 「デート」 when it has none. */}
      <SceneHeading label={destination ? `${getCityContent(destination.cityId).city.nameJa} ／ ${destination.nameJa}` : "デート"} />
      {destination?.referenceImage && (
        <aside className="date-reference" aria-label="訪問先の写真" data-no-advance>
          <span data-testid="destination-reference-note">{destination.referenceImage.backgroundNoteJa}</span>
          <a data-testid="destination-reference-link" href={destination.referenceImage.url} target="_blank" rel="noreferrer">
            {destination.referenceImage.labelJa} <span aria-hidden="true">↗</span>
          </a>
        </aside>
      )}
      {/* With a person on stage the two stand side by side (the encounter's slots), the person alone in the middle while
          she is off stage; her portrait keeps its place in the tree, so it is not drawn again when they come in. Two or
          three people opposite her (# together:) stand beside each other (stageCast; each keeps its portrait as another goes). */}
      <div ref={stageLayer} className={`vn-character-layer${personId ? " encounter-character-layer" : ""}`} data-two-characters={cast.two ? true : undefined}
        data-together={cast.together}>
        {stage.heroine && <div className={personId ? "encounter-character-slot encounter-character-heroine" : "vn-character-slot"}>
          <CharacterPortrait
            characterId="heroine"
            sceneId={active.dateId}
            cityId={game.currentCityId}
            emotion={emotion}
            focus={focus.heroine}
            stand={frame.stand}
            leaving={leaving.includes("heroine")}
          >
            {reaction?.mark && <ComicEffect effect={reaction.mark} reduceMotion={reduceMotion} cueKey={active.storyState} />}
          </CharacterPortrait>
        </div>}
        {oppositeFigures(stage, focus).map(({ figure, place, focus: at }) => (
          <div key={figure.figure} className={`encounter-character-slot encounter-character-${place === "opposite" ? "enemy" : place}`}>
            <CharacterPortrait characterId={figure.figure} focus={at} leaving={leaving.includes(figure.figure)} />
          </div>
        ))}
      </div>
      <section
        className="vn-dialogue paper story-paper"
        {...{ [DIALOGUE_WINDOW_ATTRIBUTE]: "" }}
        aria-label="デートの会話"
        data-has-choices={frame.choices.length > 0}
        data-remembered={remembered}
        inert={windowVisibility.hidden}
        aria-hidden={windowVisibility.hidden || undefined}
      >
        {exitingChoice && (
          <div
            className="vn-choice-exit"
            aria-hidden="true"
            onAnimationEnd={() => setExitingChoice(null)}
          >
            {exitingChoice}
          </div>
        )}
        <div className="vn-window">
          <DialogueWindowHead
            narration={narration}
            remembered={remembered}
            speaker={showsSpeakerPlate(frame) && speaker}
            band={band}
          />
          <div ref={dialogueRef} className="vn-window-body">
            <LineStage frame={frame} names={{ heroine: game.heroineName, player: game.playerName }} compact={frame.choices.length > 0}>
              <DialogueText
                key={game.revision}
                ref={sceneTap.line}
                text={frame.text}
                delivery={frame.delivery}
                voiceId={frame.voiceId}
                seId={frame.seId}
                cues={lineCues(frame, !!nameCut)}
                voice={autoAdvance.voice}
                speed={autoAdvance.fast ? 0 : lineSpeed(speed, frame)}
                onReady={onReady}
                onAdvance={advance}
              />
            </LineStage>
            {!frame.choices.length && frame.ended ? (
              // The scene's last step: only the right-aligned 「→」, its name for screen readers alone (2026-11-27 user decision: no words).
              <button disabled={!ready} className="next" data-testid="date-finish" onClick={advance}
                aria-label={date?.kind === "normal" ? "デートを終える" : "この時間を終える"}>
                <span aria-hidden="true">→</span>
              </button>
            ) : null}
          </div>
          <LineCards />
        </div>
        {/* The replies float above the window, which keeps the line they answer (romance-scene.css .vn-choices). */}
        {frame.choices.length ? (
          <div className="vn-choices">
            {/* A line's # minigame: plays instead of the choices; its outcome takes its choice (ChoicePoint). */}
            <ChoicePoint minigame={frame.minigame} ready={ready} cast={{
              // Her face on the line (it follows her reactions while the game plays), never a fixed one.
              heroine: { emotion, sceneId: active.dateId, cityId: game.currentCityId },
              ...(personId ? { person: <CharacterFigure characterId={personId} /> } : {}),
            }}>
              <div className="choices">
                {/* No heading over them (2026-11-25 user decision: 「あなたは、どう返す？」 went, as 「返答を選んでください」 did on
                    2026-11-11): the replies coming in one after another say it. */}
                {frame.choices.filter((choice) => choiceDisplay?.(choice.index).show !== "hidden").map((choice, index) => (
                  <button
                    disabled={!ready || choiceReadyRevision !== game.revision || choiceDisplay?.(choice.index).show === "grey"}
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
            </ChoicePoint>
          </div>
        ) : null}
      </section>
      {/* The talk's tools, at the scene's lower left corner (DialogueControls). */}
      <DialogueControls close={<DialogueWindowHide state={windowVisibility} />} entries={entries} auto={autoAdvance} hidden={windowVisibility.hidden} />
      <DialogueWindowRestore state={windowVisibility} />
      <MiniGameSlot />
    </div>
  );
}
