import { t } from "../../i18n";
import { useEffect, useLayoutEffect, useRef, useState } from "react";
import { landmarks, tourismAssets, tourismClues } from "../../content";
import { observationHotspots } from "../../domain/tourism";
import { clueImageAssetId, observationPhotoIds } from "../../content/tourism-schemas";
import type { GameState } from "../../domain/game";
import { ObservationViewer } from "./ObservationViewer";
import { ClueDetails } from "./ClueDetails";
import "./tourism.css";

const COMPACT_OBSERVATION = "(max-width: 600px) and (min-height: 501px)";

interface Props {
  game: GameState;
  landmarkId: string;
  onDiscover: (id: string) => boolean;
  onNotebook: () => void;
  onProceed: () => void;
  /** 「観光案内をもう一度読む」: a visit's observation only (a landmark with a guide). */
  onReplayGuide?: () => void;
}

/**
 * A landmark's observation (the photos and their turning, the points to find, a found clue's explanation, the clue book and
 * 「進む」): a visit's (TourismScreen) and a scene's at its `-> observe ->` (SceneObservationScreen; docs/17 stage 3a). Its
 * placeholder note comes first, as the screen's first child.
 */
export function LandmarkObservation({ game, landmarkId, onDiscover, onNotebook, onProceed, onReplayGuide }: Props) {
  const landmark = landmarks.find((item) => item.id === landmarkId)!;
  const asset = tourismAssets.find((item) => item.id === landmark.imageAssetId)!;
  const clues = landmark.clueIds.map((id) => tourismClues.find((item) => item.id === id)!);
  // The observation's photos (2026-11-30): the landmark's, then its observationImageAssetIds. The one shown is this visit's
  // (not saved; a visit opens on the first), and only the hotspots on it are marked.
  const photoIds = observationPhotoIds(landmark);
  const [photoAt, setPhotoAt] = useState({ landmarkId: landmark.id, index: 0 });
  const photoIndex = photoAt.landmarkId === landmark.id ? Math.min(photoAt.index, photoIds.length - 1) : 0;
  const photo = tourismAssets.find((item) => item.id === photoIds[photoIndex]) ?? asset;
  const points = observationHotspots(landmark.id)
    .filter((clue) => clueImageAssetId(clue, landmark) === photo.id)
    .map((clue) => ({ id: clue.id, titleJa: clue.titleJa, region: clue.region! }));
  const [selectedId, setSelectedId] = useState<string | null>(null);
  const [detailOpen, setDetailOpen] = useState(false);
  const [compactObservation, setCompactObservation] = useState(() => window.matchMedia(COMPACT_OBSERVATION).matches);
  const [focusRequest, setFocusRequest] = useState(0);
  const shouldScrollToSelection = useRef(true);
  const selected = clues.find((clue) => clue.id === selectedId);

  useEffect(() => {
    const media = window.matchMedia(COMPACT_OBSERVATION);
    const update = () => setCompactObservation(media.matches);
    media.addEventListener("change", update);
    return () => media.removeEventListener("change", update);
  }, []);

  useEffect(() => {
    if (!focusRequest || !shouldScrollToSelection.current || compactObservation) return;
    document.querySelector('[data-testid="observation-viewport"]')?.scrollIntoView({ block: "start" });
  }, [focusRequest, selected?.kind, compactObservation]);

  // Another clue's explanation starts at its heading (the sheet scrolls on its own when it is long).
  const detailRef = useRef<HTMLElement>(null);
  useLayoutEffect(() => {
    if (detailRef.current) detailRef.current.scrollTop = 0;
  }, [selectedId]);

  useEffect(() => {
    if (!detailOpen) return;
    const closeOnEscape = (event: KeyboardEvent) => {
      if (event.key === "Escape" && !document.querySelector("dialog[open]")) setDetailOpen(false);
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
    <>
      {photo.isPlaceholder && (
        <p className="image-placeholder-note">
          {t("仮画像です。実物の細部を再現した資料ではありません。")}
        </p>
      )}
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
          onProceed={onProceed}
          onReplayGuide={landmark.guideStoryId ? onReplayGuide : undefined}
          onSelect={(id) => selectClue(id, false)}
        />
        {/* On a phone held upright, a sheet over the lower part of the observation (tourism.css): its heading and
            「説明を閉じる」 at its top, the explanation readable at once (2026-11-14, the phone UI audit). */}
        {selected && detailOpen && (
          <article ref={detailRef} className="discovery-detail observation-detail" data-testid="discovery-detail" aria-live="polite">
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
    </>
  );
}

interface SceneObservationProps {
  game: GameState;
  landmarkId: string;
  onDiscover: (id: string) => boolean;
  onNotebook: () => void;
  onProceed: () => void;
}

/**
 * A scene's observation (`-> observe ->`; docs/17 stage 3a): the landmark's observation on the screen of its own, as a visit's
 * (no 「観光案内をもう一度読む」). Its 「進む」 meets the observation's waiting scene, else the scene reads on.
 */
export function SceneObservationScreen({ game, landmarkId, onDiscover, onNotebook, onProceed }: SceneObservationProps) {
  useEffect(() => {
    document.getElementById("tourism-screen")?.scrollIntoView({ block: "start" });
  }, [landmarkId]);
  return (
    <section className="tourism-screen" id="tourism-screen" data-testid="scene-observation">
      <LandmarkObservation game={game} landmarkId={landmarkId} onDiscover={onDiscover} onNotebook={onNotebook} onProceed={onProceed} />
    </section>
  );
}
