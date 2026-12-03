import { t } from "../../i18n";
import { useEffect, useLayoutEffect, useRef, useState } from "react";
import { tourSceneBadge } from "../../domain/tour";
import {
  landmarks,
  tourismAssets,
  tourismClues,
  dialogueExpressions,
  dialogueReactions,
  storyState,
} from "../../content";
import { resolveDialogueExpression } from "../../content/dialogue-expressions";
import { resolveDialogueReaction } from "../../content/dialogue-reactions";
import { activeGuideStoryId, observationHotspots } from "../../domain/tourism";
import { clueImageAssetId, observationPhotoIds } from "../../content/tourism-schemas";
import type { GameState } from "../../domain/game";
import { DIALOGUE_WINDOW_ATTRIBUTE} from "../../components/DialogueText";
import { LineStage} from "../../components/LineStage";
import { LineCards } from "../../components/LineCards";
import { SceneTint} from "../../components/SceneAtmosphere";
import { keepsAboveHeads } from "../../components/figures-top";
import { itemOutCard } from "../../components/ItemOut";
import { sceneTimeTint } from "../journey/time-of-day";
import { showsSpeakerPlate } from "../../components/line-staging";
import { CanalScene } from "../../components/CanalScene";
import { CharacterFigure, CharacterPortrait } from "../../components/CharacterPortrait";
import { SceneDress } from "../../components/scene-dress";
import { ChoicePoint } from "../../minigames/host/ChoicePoint";
import { MiniGameSlot } from "../../minigames/host/MiniGameProvider";
import { oppositeFigures, sceneStageOf, stageCast, stageLine } from "../../components/scene-stage";
import { stageLayout, useSceneStage } from "../../components/useSceneStage";
import { useStageGlide } from "../../components/useStageGlide";
import { loggedSpeaker, nameCutIn, speakerPlate } from "../../components/speaker-plate";
import { useNameCutIn } from "../../components/NameCutIn";
import { ComicEffect } from "../../components/ComicEffect";
import { useDialogueLog } from "../../components/DialogueLog";
import { useDialogueScrollReset } from "../../components/useDialogueScrollReset";
import { useAutoAdvance } from "../../components/useAutoAdvance";
import { readLineId, type ReadSkip } from "../../components/read-skip";
import { DialogueControls, DialogueWindowHead } from "../../components/DialogueControls";
import { SceneChoices, type SceneChoiceView } from "../../components/SceneChoices";
import { useEstablishingShot } from "../../components/useEstablishingShot";
import { nameBandAt, speakerSpot } from "../../components/name-band";
import { dialogueObstructed } from "../../components/dialogueObstructed";
import { DialogueWindowHide, DialogueWindowRestore, useDialogueWindow } from "../../components/DialogueWindowVisibility";
import { SceneHeading } from "../../components/SceneHeading";
import { useSceneTap } from "../../components/useSceneTap";
import { ObservationViewer } from "./ObservationViewer";
import { ClueDetails } from "./ClueDetails";
import { guideEndLabel } from "./guide-end";
import "./tourism.css";
import "../journey/encounter.css";
import { SceneOverlays } from "../../components/SceneOverlays";
import { SceneLine } from "../../components/SceneLine";

/** A guide's stage: she stands from the start; no one stands for `# speaker: enemy`. */
const GUIDE_STAGE = sceneStageOf("guide");

const COMPACT_OBSERVATION = "(max-width: 600px) and (min-height: 501px)";

interface Props {
  game: GameState;
  speed: number;
  reduceMotion: boolean;
  onSpeed: (speed: number) => void;
  onAdvance: () => void;
  onDiscover: (id: string) => boolean;
  onNotebook: () => void;
  onBattle: () => void;
  onReplayGuide: () => void;
  autoAdvanceEnabled?: boolean;
  /** This device's read lines: 高速送り stops at a line not read before (read-skip.ts). */
  readSkip?: ReadSkip;
  /** The guide's shown choices (stage 3a; hidden ones are left out by the caller) and choosing one. */
  guideChoices?: SceneChoiceView[];
  onChooseGuide?: (index: number) => void;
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
  onBattle,
  onReplayGuide,
  guideChoices = [],
  onChooseGuide,
}: Props) {
  const active = game.activeTourism!;
  const windowVisibility = useDialogueWindow();
  const dialogueRef = useDialogueScrollReset<HTMLDivElement>(active.storyState);
  const landmark = landmarks.find((item) => item.id === active.landmarkId)!;
  const asset = tourismAssets.find(
    (item) => item.id === landmark.imageAssetId,
  )!;
  const clues = landmark.clueIds.map((id) =>
    tourismClues.find((item) => item.id === id)!,
  );
  // The observation's photos (2026-11-30): the landmark's, then its observationImageAssetIds. The one shown is this visit's
  // (not saved; a visit opens on the first), and only the hotspots on it are marked.
  const photoIds = observationPhotoIds(landmark);
  const [photoAt, setPhotoAt] = useState({ landmarkId: landmark.id, index: 0 });
  const photoIndex = photoAt.landmarkId === landmark.id ? Math.min(photoAt.index, photoIds.length - 1) : 0;
  const photo = tourismAssets.find((item) => item.id === photoIds[photoIndex]) ?? asset;
  const points = observationHotspots(landmark.id)
    .filter((clue) => clueImageAssetId(clue, landmark) === photo.id)
    .map((clue) => ({
      id: clue.id,
      titleJa: clue.titleJa,
      region: clue.region!,
    }));
  const [selectedId, setSelectedId] = useState<string | null>(null);
  const [detailOpen, setDetailOpen] = useState(false);
  const [compactObservation, setCompactObservation] = useState(
    () => window.matchMedia(COMPACT_OBSERVATION).matches,
  );
  const [focusRequest, setFocusRequest] = useState(0);
  const shouldScrollToSelection = useRef(true);
  const selected = clues.find((clue) => clue.id === selectedId);
  const frame = active.frame;
  const guideStoryId = activeGuideStoryId(active) ?? landmark.guideStoryId ?? "";
  const endLabel = guideEndLabel(landmark, !!active.replay);
  const reaction = frame && active.phase === "guide"
    ? resolveDialogueReaction(dialogueReactions, guideStoryId, frame, "heroine")
    : undefined;
  // She stands from the guide's start; a person with a figure who speaks in their own name stands opposite her from that line
  // (scene-stage.ts). A guide read again starts with her alone. A line's `# leave:` takes her or them off until they
  // come again (her next line or reaction, their next line). Only who stands there is drawn.
  const { stage, focus, leaving } = useSceneStage(active.phase === "guide" ? stageLine(frame, storyState.people, { heroine: !!reaction }) : {},
    GUIDE_STAGE, active.phase, reduceMotion);
  // Those who stay walk to their new places as someone comes or goes (useStageGlide).
  const stageLayer = useRef<HTMLDivElement>(null);
  useStageGlide(stageLayer, stageLayout(stage), { reduceMotion });
  const personId = stage.opposite?.figure;
  const cast = stageCast(stage);
  const plate = speakerPlate(frame ?? { speaker: "narrator" }, { heroine: game.heroineName, player: game.playerName }, storyState.people);
  const speaker = plate.name;
  // A line's `# cutin: name` shows its speaker's name plate for a moment (NameCutIn; a person's: a guide has no one opposite).
  const nameCut = useNameCutIn(frame ? nameCutIn(frame, undefined, storyState.people) : undefined, active.storyState ?? "");
  const { ready, onReady, entries } = useDialogueLog(
    `${active.landmarkId}:${active.phase}`,
    game.revision,
    loggedSpeaker(plate),
    frame?.text ?? "",
    frame?.delivery,
    frame?.letter?.translationJa,
  );
  const advanceSafely = () => {
    if (ready && !windowVisibility.hidden && !dialogueObstructed()) onAdvance();
  };
  const autoAdvance = useAutoAdvance({
    ready,
    canAdvance: active.phase === "guide" && !!frame && !frame.ended && !frame.choices.length && !windowVisibility.hidden,
    text: frame?.text ?? "",
    onAdvance: advanceSafely,
    defaultEnabled: autoAdvanceEnabled,
    readSkip,
    lineId: active.phase === "guide" && frame?.text ? readLineId(guideStoryId || active.landmarkId, frame.text) : null,
  });
  const sceneTap = useSceneTap({ active: active.phase === "guide" && !!frame, lineShown: ready, choicesShown: !!frame?.choices.length, windowHidden: windowVisibility.hidden });
  const establishing = useEstablishingShot(active.landmarkId, game.revision);
  const band = nameBandAt(frame ? speakerSpot(stage, focus) : undefined);
  useEffect(() => {
    const media = window.matchMedia(COMPACT_OBSERVATION);
    const update = () => setCompactObservation(media.matches);
    media.addEventListener("change", update);
    return () => media.removeEventListener("change", update);
  }, []);

  useEffect(() => {
    document
      .getElementById("tourism-screen")
      ?.scrollIntoView({ block: "start" });
  }, [active.landmarkId]);

  useEffect(() => {
    if (!focusRequest || !shouldScrollToSelection.current || compactObservation) return;
    document
      .querySelector('[data-testid="observation-viewport"]')
      ?.scrollIntoView({ block: "start" });
  }, [focusRequest, selected?.kind, compactObservation]);

  // Another clue's explanation starts at its heading (the sheet scrolls on its own when it is long).
  const detailRef = useRef<HTMLElement>(null);
  useLayoutEffect(() => {
    if (detailRef.current) detailRef.current.scrollTop = 0;
  }, [selectedId]);

  useEffect(() => {
    if (!detailOpen) return;
    const closeOnEscape = (event: KeyboardEvent) => {
      if (event.key === "Escape" && !document.querySelector("dialog[open]"))
        setDetailOpen(false);
    };
    window.addEventListener("keydown", closeOnEscape);
    return () => window.removeEventListener("keydown", closeOnEscape);
  }, [detailOpen]);

  function selectClue(id: string, movePage = true) {
    if (onDiscover(id)) {
      // A marker is already in view; centering it must not also jump the page.
      shouldScrollToSelection.current = movePage;
      setSelectedId(id);
      setDetailOpen(true);
      setFocusRequest((value) => value + 1);
    }
  }


  return (
    <section
      className={`tourism-screen${active.phase === "guide" ? " guide-active" : ""}`}
      id="tourism-screen"
      data-testid="tourism-screen"
      {...sceneTap.props}
    >
      {active.phase === "guide" && <SceneHeading label={landmark.nameJa} badge={tourSceneBadge(game)} />}
      {(active.phase === "guide" ? asset : photo).isPlaceholder && (
        <p className="image-placeholder-note">
          {t("仮画像です。実物の細部を再現した資料ではありません。")}
        </p>
      )}
      {active.phase === "guide" && frame ? (
        <SceneDress sceneId={landmark.id} cityId={landmark.cityId}>
          <div className="vn-scene tourism-guide-scene" data-dialogue-hidden={windowVisibility.hidden || undefined} data-has-choices={frame.choices.length > 0}
            data-quiet={frame.quiet} data-establishing={establishing || undefined}>
            <div className="vn-background" data-testid="scene-picture">
              <CanalScene backgroundId={frame.background} imageAssetId={landmark.imageAssetId} />
              <SceneTint color={sceneTimeTint(game.travel.minute, frame.tint === "off")} />
            </div>
            <SceneOverlays weather={frame.weather} recall={frame.recall} photo={frame.photo} nameCut={nameCut} itemShow={frame.itemShow}
              aboveHeads={keepsAboveHeads(frame.speaker)} quiet={!!frame.quiet} itemOut={itemOutCard(game, frame.itemOut)} />
            <span className="sr-only">{asset.altJa}</span>
            {/* With a person on stage the two stand side by side (the encounter's slots), the person alone in the middle while
                she is off stage; her portrait keeps its place in the tree, so it is not drawn again when they come in. Two or
                three people opposite her (# together:) stand beside each other (stageCast; each keeps its portrait as another goes). */}
            <div ref={stageLayer} className={`vn-character-layer${personId ? " encounter-character-layer" : ""}`} data-two-characters={cast.two ? true : undefined}
              data-together={cast.together}>
              {stage.heroine && <div className={personId ? "encounter-character-slot encounter-character-heroine" : "vn-character-slot"}>
                <CharacterPortrait
                  characterId="heroine"
                  emotion={reaction?.expression ?? resolveDialogueExpression(dialogueExpressions, guideStoryId, frame)}
                  focus={focus.heroine}
                  stand={frame.stand}
                  leaving={leaving.includes("heroine")}
                >
                  {reaction?.mark && <ComicEffect effect={reaction.mark} reduceMotion={reduceMotion} cueKey={active.storyState ?? undefined} />}
                </CharacterPortrait>
              </div>}
              {oppositeFigures(stage, focus).map(({ figure, place, focus: at }) => (
                <div key={figure.figure} className={`encounter-character-slot encounter-character-${place === "opposite" ? "enemy" : place}`}>
                  <CharacterPortrait characterId={figure.figure} focus={at} leaving={leaving.includes(figure.figure)} />
                </div>
              ))}
            </div>
            <div
              className="tourism-guide paper vn-dialogue"
              {...{ [DIALOGUE_WINDOW_ATTRIBUTE]: "" }}
              data-testid="tourism-guide"
              data-has-choices={frame.choices.length > 0}
              data-remembered={plate.remembered}
              inert={windowVisibility.hidden}
              aria-hidden={windowVisibility.hidden || undefined}
            >
              <div className="vn-window">
                <DialogueWindowHead
                  speaker={showsSpeakerPlate(frame) && speaker}
                  narration={plate.narration}
                  remembered={plate.remembered}
                  band={band}
                />
                <div ref={dialogueRef} className="vn-window-body">
                  <LineStage frame={frame} names={{ heroine: game.heroineName, player: game.playerName }} compact={frame.choices.length > 0}>
                    <SceneLine revision={game.revision} frame={frame} lineRef={sceneTap.line} nameCut={!!nameCut} auto={autoAdvance} speed={speed}
                      onReady={onReady} onAdvance={advanceSafely} />
                  </LineStage>
                  {frame.ended && <button
                    className="next"
                    data-testid="tourism-advance"
                    disabled={!ready}
                    aria-label={endLabel}
                    onClick={advanceSafely}
                  >
                    <span aria-hidden="true">→</span>
                  </button>}
                </div>
                <LineCards />
              </div>
              {/* The choices float above the window, which keeps the line they answer (romance-scene.css .vn-choices). */}
              {frame.choices.length > 0 && onChooseGuide && <div className="vn-choices">
                <ChoicePoint minigame={frame.minigame} ready={ready} cast={{
                  heroineEmotion: reaction?.expression ?? resolveDialogueExpression(dialogueExpressions, guideStoryId, frame),
                  ...(personId ? { person: <CharacterFigure characterId={personId} /> } : {}),
                }}>
                  <SceneChoices choices={guideChoices} disabled={!ready} onChoose={onChooseGuide} testId="guide-choice" />
                </ChoicePoint>
              </div>}
            </div>
            {/* The talk's tools, at the scene's lower left corner (DialogueControls). */}
            <DialogueControls close={<DialogueWindowHide state={windowVisibility} />} entries={entries} auto={autoAdvance} hidden={windowVisibility.hidden} />
            <DialogueWindowRestore state={windowVisibility} />
            <MiniGameSlot />
          </div>
        </SceneDress>
      ) : (
        <div className="tourism-observation">
          <ObservationViewer
            asset={photo}
            points={points}
            photos={{
              index: photoIndex,
              count: photoIds.length,
              // Another photo closes the explanation of a point on the one before.
              onTurn: (step) => {
                setPhotoAt({ landmarkId: landmark.id, index: Math.max(0, Math.min(photoIds.length - 1, photoIndex + step)) });
                setDetailOpen(false);
                setSelectedId(null);
              },
            }}
            discoveredIds={game.discoveredClueIds}
            selectedId={selectedId}
            focusRequest={focusRequest}
            landmarkName={landmark.nameJa}
            onNotebook={onNotebook}
            onProceed={onBattle}
            onReplayGuide={landmark.guideStoryId ? onReplayGuide : undefined}
            onSelect={(id) => selectClue(id, false)}
          />
          {/* On a phone held upright, a sheet over the lower part of the observation (tourism.css): its heading and
              「説明を閉じる」 at its top, the explanation readable at once (2026-11-14, the phone UI audit). */}
          {selected && detailOpen && (
            <article
              ref={detailRef}
              className="discovery-detail observation-detail"
              data-testid="discovery-detail"
              aria-live="polite"
            >
              <span className="sr-only">{t("手がかり帳に記録しました。")}</span>
              {/* Found by this observation just now, whatever a scene may also give (heard: false). */}
              <ClueDetails clue={selected} heard={false} action={
                <button type="button" className="text-button" onClick={() => setDetailOpen(false)}>
                  {t("説明を閉じる")}
                </button>
              } />
            </article>
          )}
          <details className="tourism-credits">
            <summary>{t("画像の出典と利用条件")}</summary>
            {/* The photo shown (2026-11-30: one of the observation's photos). */}
            <p>{photo.creditJa}</p>
            <p>{photo.modificationJa}</p>
            <p><a href={photo.sourceUrl} target="_blank" rel="noreferrer">{t("画像の出典")}</a> · <a href={photo.licenseUrl} target="_blank" rel="noreferrer">{photo.licenseName}</a></p>
          </details>
        </div>
      )}
    </section>
  );
}
