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
import { itemOutCard } from "../../components/ItemOut";
import { CanalScene } from "../../components/CanalScene";
import { sceneStageOf, stageLine } from "../../components/scene-stage";
import { loggedSpeaker, nameCutIn, speakerPlate } from "../../components/speaker-plate";
import { readLineId, type ReadSkip } from "../../components/read-skip";
import { SceneChoices, type SceneChoiceView } from "../../components/SceneChoices";
import { SceneHeading } from "../../components/SceneHeading";
import { useConversation } from "../../components/useConversation";
import { ConversationChoices, ConversationLine, ConversationScene } from "../conversation/ConversationScene";
import { ObservationViewer } from "./ObservationViewer";
import { ClueDetails } from "./ClueDetails";
import { guideEndLabel } from "./guide-end";
import "./tourism.css";
import "../journey/encounter.css";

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
    scrollKey: active.storyState,
    band: { shown: !!frame },
  });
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
      className={`tourism-screen${guiding ? " guide-active" : ""}`}
      id="tourism-screen"
      data-testid="tourism-screen"
      {...talk.sceneTap.props}
    >
      {guiding && <SceneHeading label={landmark.nameJa} badge={tourSceneBadge(game)} />}
      {(guiding ? asset : photo).isPlaceholder && (
        <p className="image-placeholder-note">
          {t("仮画像です。実物の細部を再現した資料ではありません。")}
        </p>
      )}
      {guiding && frame ? (
        <ConversationScene talk={talk} dress={{ sceneId: landmark.id, cityId: landmark.cityId }} className="tourism-guide-scene" tapsHere={false}
          hasChoices={choosing} picture={<CanalScene backgroundId={frame.background} imageAssetId={landmark.imageAssetId} />}
          minute={game.travel.minute} staging={frame} itemOut={itemOutCard(game, frame.itemOut)} pictureAlt={asset.altJa}
          cast={{ heroine: { emotion: heroineEmotion, mark: reaction?.mark } }} plate={plate}
          window={{ className: "tourism-guide", testId: "tourism-guide" }}
          choices={choosing && onChooseGuide && (
            <ConversationChoices talk={talk} minigame={frame.minigame} heroineEmotion={heroineEmotion}>
              <SceneChoices choices={guideChoices} disabled={!talk.ready} onChoose={onChooseGuide} testId="guide-choice" />
            </ConversationChoices>
          )}>
          <ConversationLine talk={talk} frame={frame} names={{ heroine: game.heroineName, player: game.playerName }} compact={choosing} speed={speed}
            next={frame.ended && { testId: "tourism-advance", label: endLabel }} />
        </ConversationScene>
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
