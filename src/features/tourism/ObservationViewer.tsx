import { t } from "../../i18n";
import { useEffect, useRef, useState, type PointerEvent } from "react";
import {
  constrainView,
  fittedSize,
  focusRegion,
  INITIAL_VIEW,
  MAX_SCALE,
  MIN_SCALE,
  regionCenter,
  transformGesture,
  type ImageRegion,
  type Point,
  type Size,
  type ViewTransform,
} from "./viewport";
import { NotebookCueMarks } from "../../components/notebook-cue";
import "./observation.css";
import { served } from "../../components/served";
import { playSe } from "../../audio/sound-effects";
import { albumSwipeStep } from "../journey/album-pages";
import { FLICK_WINDOW_MS, flickSpeed, type SwipeSample } from "../journey/photo-cards";

interface ObservationPoint {
  id: string;
  titleJa: string;
  region: ImageRegion;
}

/**
 * The observation's photos (2026-11-30, a landmark's observationImageAssetIds): the one shown (`index`, from 0), how many,
 * and turning to the one before (-1) or after (+1).
 */
export interface ObservationPhotos {
  index: number;
  count: number;
  onTurn: (step: -1 | 1) => void;
}

interface Props {
  /** The photo shown; `points`: the hotspots on it. */
  asset: Size & { path: string; altJa: string };
  points: ObservationPoint[];
  /** More than one photo to look at: ‹ › over the photo, a dot per photo, and a swipe across the whole picture turn them. */
  photos?: ObservationPhotos;
  discoveredIds: string[];
  selectedId: string | null;
  focusRequest?: number;
  inert?: boolean;
  landmarkName: string;
  onNotebook: () => void;
  onProceed: () => void;
  /** 「観光案内をもう一度読む」, before 「進む」 (a landmark with a guide; 2026-11-13 user decision). */
  onReplayGuide?: () => void;
  onSelect: (id: string) => void;
}

const distance = (a: Point, b: Point) => Math.hypot(a.x - b.x, a.y - b.y);
const midpoint = (a: Point, b: Point): Point => ({
  x: (a.x + b.x) / 2,
  y: (a.y + b.y) / 2,
});
// Keep the surrounding artwork visible when a clue is selected. Players can
// still zoom closer themselves without the viewer changing their gesture.
const CLUE_FOCUS_SCALE = 1.2;

export function ObservationViewer({
  asset,
  points,
  discoveredIds,
  selectedId,
  focusRequest = 0,
  inert = false,
  landmarkName,
  onNotebook,
  onProceed,
  onReplayGuide,
  onSelect,
  photos,
}: Props) {
  const viewportRef = useRef<HTMLDivElement>(null);
  const [viewport, setViewport] = useState<Size>({ width: 0, height: 0 });
  const viewportSize = useRef(viewport);
  const [view, setView] = useState<ViewTransform>(INITIAL_VIEW);
  const [markersVisible, setMarkersVisible] = useState(true);
  const currentView = useRef(view);
  const pointers = useRef(new Map<number, Point>());
  const gesture = useRef({
    start: { x: 0, y: 0 },
    moved: false,
    pinched: false,
    clueId: null as string | null,
    /** The finger's last moments (a flick's speed) and the zoom it started at: a swipe turns the photo only when whole. */
    samples: [] as SwipeSample[],
    startScale: MIN_SCALE,
    touch: false,
  });
  /** The way the last turn went (+1: to the next), for the photo turned to to come in from its side (observation.css). */
  const [turn, setTurn] = useState<-1 | 0 | 1>(0);
  const prevButton = useRef<HTMLButtonElement>(null);
  const nextButton = useRef<HTMLButtonElement>(null);
  const many = !!photos && photos.count > 1;
  const canTurn = (step: -1 | 1) => many && (step === 1 ? photos!.index < photos!.count - 1 : photos!.index > 0);
  const pointsRef = useRef(points);
  pointsRef.current = points;
  // The clues found before this observation opened: a marker found here pops once (observation.css).
  const foundBefore = useRef(discoveredIds);

  function updateView(next: ViewTransform) {
    currentView.current = next;
    setView(next);
  }

  useEffect(() => {
    const element = viewportRef.current!;
    const measure = () => {
      const next = { width: element.clientWidth, height: element.clientHeight };
      viewportSize.current = next;
      setViewport(next);
      updateView(constrainView(currentView.current, asset, next));
    };
    measure();
    const observer = new ResizeObserver(measure);
    observer.observe(element);
    return () => observer.disconnect();
  }, [asset.width, asset.height]);

  // Another photo starts whole.
  useEffect(() => {
    updateView(INITIAL_VIEW);
  }, [asset.path]);

  useEffect(() => {
    const point = pointsRef.current.find((item) => item.id === selectedId);
    if (point)
      updateView(focusRegion(point.region, asset, viewportSize.current, CLUE_FOCUS_SCALE));
  }, [selectedId, focusRequest, asset.path, viewport.width, viewport.height]);

  function localPoint(event: PointerEvent<HTMLDivElement>): Point {
    const rect = event.currentTarget.getBoundingClientRect();
    return { x: event.clientX - rect.left, y: event.clientY - rect.top };
  }

  function pointerDown(event: PointerEvent<HTMLDivElement>) {
    if (event.pointerType === "mouse" && event.button !== 0) return;
    const point = localPoint(event);
    if (!pointers.current.size) {
      const target =
        event.target instanceof Element
          ? event.target.closest<HTMLElement>("[data-clue-id]")
          : null;
      gesture.current = {
        start: point,
        moved: false,
        pinched: false,
        clueId: target?.dataset.clueId ?? null,
        samples: [{ t: event.timeStamp, ...point }],
        startScale: currentView.current.scale,
        touch: event.pointerType !== "mouse",
      };
    } else {
      gesture.current.pinched = true;
    }
    pointers.current.set(event.pointerId, point);
    event.currentTarget.setPointerCapture(event.pointerId);
  }

  function pointerMove(event: PointerEvent<HTMLDivElement>) {
    const previousPoint = pointers.current.get(event.pointerId);
    if (!previousPoint) return;
    const point = localPoint(event);
    const sample = { t: event.timeStamp, ...point };
    gesture.current.samples = [...gesture.current.samples.filter((earlier) => sample.t - earlier.t <= FLICK_WINDOW_MS), sample];
    const before = [...pointers.current.values()].slice(0, 2);
    pointers.current.set(event.pointerId, point);
    const after = [...pointers.current.values()].slice(0, 2);
    if (before.length === 2) {
      gesture.current.pinched = true;
      updateView(
        transformGesture(
          currentView.current,
          asset,
          viewportSize.current,
          midpoint(before[0], before[1]),
          midpoint(after[0], after[1]),
          distance(after[0], after[1]) /
            Math.max(1, distance(before[0], before[1])),
        ),
      );
    } else {
      if (distance(point, gesture.current.start) > 6)
        gesture.current.moved = true;
      updateView(
        transformGesture(
          currentView.current,
          asset,
          viewportSize.current,
          previousPoint,
          point,
          1,
        ),
      );
    }
  }

  function selectPoint(id: string) {
    const point = pointsRef.current.find((item) => item.id === id);
    if (!point) return;
    updateView(focusRegion(point.region, asset, viewportSize.current, CLUE_FOCUS_SCALE));
    onSelect(id);
  }

  /** Turn to the photo before (-1) or after (+1). A button pressed that goes at the end hands the focus to the other one. */
  function turnPhoto(step: -1 | 1) {
    if (!photos || !canTurn(step)) return;
    const next = photos.index + step;
    if (next === 0 && document.activeElement === prevButton.current) nextButton.current?.focus({ preventScroll: true });
    if (next === photos.count - 1 && document.activeElement === nextButton.current) prevButton.current?.focus({ preventScroll: true });
    playSe("ui_page");
    setTurn(step);
    photos.onTurn(step);
  }

  function pointerUp(event: PointerEvent<HTMLDivElement>) {
    if (!pointers.current.has(event.pointerId)) return;
    pointers.current.delete(event.pointerId);
    const session = gesture.current;
    const end = localPoint(event);
    if (distance(end, session.start) > 6) session.moved = true;
    // A finger's sideways swipe or flick across the whole photo (not zoomed in: a drag then moves it) turns to the next one,
    // as the SNS's cards and 旅の記録's photos turn (albumSwipeStep). A mouse never swipes; it presses ‹ ›.
    if (!pointers.current.size && !session.pinched && session.touch && session.startScale <= MIN_SCALE && many) {
      const step = albumSwipeStep(end.x - session.start.x, end.y - session.start.y,
        flickSpeed([...session.samples, { t: event.timeStamp, ...end }], "x"));
      if (step) turnPhoto(step);
    }
    if (
      !pointers.current.size &&
      !session.moved &&
      !session.pinched &&
      session.clueId
    ) {
      selectPoint(session.clueId);
    }
    if (event.currentTarget.hasPointerCapture(event.pointerId)) {
      event.currentTarget.releasePointerCapture(event.pointerId);
    }
  }

  function cancelPointer(event: PointerEvent<HTMLDivElement>) {
    pointers.current.delete(event.pointerId);
    gesture.current.moved = true;
  }

  function zoom(ratio: number) {
    const size = viewportSize.current;
    const center = { x: size.width / 2, y: size.height / 2 };
    updateView(
      transformGesture(currentView.current, asset, size, center, center, ratio),
    );
  }

  const fitted = fittedSize(asset, viewport);
  const proceed = <button type="button" className="primary arrow-only observation-proceed" data-testid="observation-proceed" aria-label={t("進む")} onClick={onProceed}>
    <span aria-hidden="true">→</span>
  </button>;
  return (
    <div className="observation-viewer" inert={inert}>
      <div
        ref={viewportRef}
        className="observation-viewport"
        data-testid="observation-viewport"
        data-scale={view.scale}
        data-x={view.x}
        data-y={view.y}
        tabIndex={0}
        role="region"
        aria-label={t("観光画像の観察")}
        aria-describedby="observation-help"
        onPointerDown={pointerDown}
        onPointerMove={pointerMove}
        onPointerUp={pointerUp}
        onPointerCancel={cancelPointer}
        onLostPointerCapture={cancelPointer}
        onKeyDown={(event) => {
          if (event.target !== event.currentTarget) return;
          const steps: Record<string, Point> = {
            ArrowLeft: { x: 60, y: 0 },
            ArrowRight: { x: -60, y: 0 },
            ArrowUp: { x: 0, y: 60 },
            ArrowDown: { x: 0, y: -60 },
          };
          const step = steps[event.key];
          if (step) {
            event.preventDefault();
            updateView(
              constrainView(
                {
                  ...currentView.current,
                  x: currentView.current.x + step.x,
                  y: currentView.current.y + step.y,
                },
                asset,
                viewportSize.current,
              ),
            );
          } else if (event.key === "+" || event.key === "=") {
            event.preventDefault();
            zoom(1.4);
          } else if (event.key === "-") {
            event.preventDefault();
            zoom(1 / 1.4);
          } else if (event.key === "0") {
            event.preventDefault();
            updateView(INITIAL_VIEW);
          }
        }}
      >
        <div className="observation-overlay">
          <span className="observation-location">{landmarkName}</span>
          <button type="button" className="notebook-button fx-host" onPointerDown={(event) => event.stopPropagation()} onClick={onNotebook}>
            {t("手がかり帳")}<NotebookCueMarks />
          </button>
        </div>
        <img
          key={asset.path}
          className="observation-image"
          data-turn={turn === 1 ? "next" : turn === -1 ? "prev" : undefined}
          data-testid="observation-image"
          src={served(asset.path)}
          alt={asset.altJa}
          style={{
            width: fitted.width * view.scale,
            height: fitted.height * view.scale,
            left: `calc(50% + ${view.x}px)`,
            top: `calc(50% + ${view.y}px)`,
          }}
        />
        {markersVisible &&
          points.map((point, index) => {
            const position = regionCenter(point.region, view, asset, viewport);
            const found = discoveredIds.includes(point.id);
            return (
              <button
                key={point.id}
                type="button"
                className={`observation-hotspot ${found ? "is-found" : ""} ${found && !foundBefore.current.includes(point.id) ? "is-new" : ""} ${selectedId === point.id ? "is-selected" : ""}`}
                style={{ left: position.x, top: position.y }}
                data-testid={`hotspot-${point.id}`}
                data-clue-id={point.id}
                aria-label={t(found ? "{title}（発見済み）" : "{title}を調べる", { title: point.titleJa })}
                aria-pressed={selectedId === point.id}
                onClick={(event) => {
                  // Pointer taps are handled on release so a drag/pinch can never discover a clue.
                  if (event.detail === 0) selectPoint(point.id);
                }}
                onFocus={(event) => {
                  if (event.currentTarget.matches(":focus-visible")) {
                    updateView(
                      focusRegion(point.region, asset, viewportSize.current, CLUE_FOCUS_SCALE),
                    );
                  }
                }}
              >
                <span aria-hidden="true">{found ? "✓" : index + 1}</span>
              </button>
            );
          })}
        {/* More than one photo (2026-11-30): ‹ › at its sides (none at either end), as the SNS's cards, and a dot per photo. */}
        {many && <>
          <button ref={prevButton} type="button" className="observation-turn is-prev" data-testid="observation-photo-prev" hidden={!canTurn(-1)}
            onPointerDown={(event) => event.stopPropagation()} onClick={() => turnPhoto(-1)}>
            <span aria-hidden="true">‹</span><span className="sr-only">{t("前の写真")}</span>
          </button>
          <button ref={nextButton} type="button" className="observation-turn is-next" data-testid="observation-photo-next" hidden={!canTurn(1)}
            onPointerDown={(event) => event.stopPropagation()} onClick={() => turnPhoto(1)}>
            <span aria-hidden="true">›</span><span className="sr-only">{t("次の写真")}</span>
          </button>
          <span className="observation-dots" aria-hidden="true">
            {Array.from({ length: photos!.count }, (_, index) =>
              <span key={index} className={`observation-dot${index === photos!.index ? " is-on" : ""}`} />)}
          </span>
        </>}
      </div>
      {many && <p className="sr-only" aria-live="polite" data-testid="observation-photo-count">{t("写真 {index} / {count}", { index: photos!.index + 1, count: photos!.count })}</p>}
      <div className="observation-controls" aria-label={t("画像の拡大と縮小")}>
        <button
          type="button"
          data-testid="zoom-out"
          aria-label={t("画像を縮小")}
          disabled={view.scale <= MIN_SCALE}
          onClick={() => zoom(1 / 1.4)}
        >
          −
        </button>
        <output aria-label={t("画像の倍率")}>{t("{scale}倍", { scale: view.scale.toFixed(1) })}</output>
        <button
          type="button"
          data-testid="zoom-in"
          aria-label={t("画像を拡大")}
          disabled={view.scale >= MAX_SCALE}
          onClick={() => zoom(1.4)}
        >
          ＋
        </button>
        <button
          type="button"
          data-testid="zoom-reset"
          className="observation-reset"
          aria-label={t("画像全体を見る")}
          onClick={() => updateView(INITIAL_VIEW)}
        >
          {t("全体")}
        </button>
      </div>
      <div className="observation-options">
        <button
          type="button"
          data-testid="toggle-markers"
          className="observation-marker-toggle"
          aria-pressed={!markersVisible}
          onClick={() => setMarkersVisible((visible) => !visible)}
        >
          {markersVisible ? t("印を隠す") : t("印を表示")}
        </button>
      </div>
      {/* 「進む」 on a row of its own under the toolbar, the row's wide part (2026-11-14, the phone UI audit: it was the
          smallest button); a guide to read again puts its button before it. */}
      <div className="observation-next">
        {onReplayGuide && <button type="button" className="observation-replay" data-testid="guide-replay" onClick={onReplayGuide}>{t("観光案内をもう一度読む")}</button>}
        {proceed}
      </div>
      {/* For screen readers only (2026-11-11, the user's decision): on screen the numbered marks not yet found
          call for a tap with a ring that spreads as the observation opens (observation.css). */}
      <p id="observation-help" className="sr-only">
        {t("番号をタップ。2本指で拡大、ドラッグで移動。キーボードでは矢印キーで移動できます。")}
      </p>
      {/* On screen only while the picture itself has keyboard focus (2026-11-11, the user's decision); screen
          readers have the line above. */}
      <p className="observation-key-hint" aria-hidden="true">{t("矢印キーで移動できます。")}</p>
    </div>
  );
}
