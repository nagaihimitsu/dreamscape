import { useEffect, useRef, useState, type PointerEvent } from "react";
import { exhibits, tourismAssets } from "../../content";
import type { ExhibitFocus, LineExhibit, ListedExhibit } from "../../content/exhibits";
import { Modal, ModalTitle } from "../../components/Modal";
import { served } from "../../components/served";
import {
  constrainView, fittedSize, focusRegion, INITIAL_VIEW, MAX_SCALE, MIN_SCALE, transformGesture, type Point, type Size, type ViewTransform,
} from "../tourism/viewport";
import { motionReduced } from "../../components/reduced-motion";
import "../../components/exhibit-show.css";
import { t } from "../../i18n";

// An exhibit of 旅の展示室 opened larger (2026-12-13 user decision: a tap to see it larger and look at its details): from its frame over
// a line (ExhibitShow.tsx, with the part the line points at) or from its card in 旅の展示室 (ExhibitsPage.tsx). The picture
// is zoomed and moved as an observation's (viewport.ts: two fingers or ＋ − to zoom, a finger or the arrow keys to move,
// 全体 for the whole), with the name, where it is shown and the writer's description. Opened from a line that outlines a
// part of it, it moves in from the whole picture to that part (2026-12-13 user decision 「寄る」; 全体 goes back). The picture's credit is not shown
// here (as 旅の図鑑's, 2026-11-15 user decision): ゲームの設定 → 出典・権利の一覧 lists it with every tourism photo.

const distance = (a: Point, b: Point) => Math.hypot(a.x - b.x, a.y - b.y);
const midpoint = (a: Point, b: Point): Point => ({ x: (a.x + b.x) / 2, y: (a.y + b.y) / 2 });
/** How much a press of ＋ or − (and a key's + or -) zooms, as an observation's. */
const ZOOM_STEP = 1.4;
/** How far an arrow key moves the picture (px), as an observation's. */
const KEY_STEP = 60;

/** The part `focus` of a picture shown at `view`, in the viewport's px (its outline's place). */
export function focusBox(focus: ExhibitFocus, view: ViewTransform, image: Size, viewport: Size) {
  const fitted = fittedSize(image, viewport);
  const width = fitted.width * view.scale;
  const height = fitted.height * view.scale;
  const left = viewport.width / 2 + view.x - width / 2;
  const top = viewport.height / 2 + view.y - height / 2;
  return { left: left + focus.x * width, top: top + focus.y * height, width: focus.width * width, height: focus.height * height };
}

/**
 * The picture to look at closely: zoomed and moved with fingers, the keys or the tools under it. With `focus`, it shows the
 * whole first, then moves in to that part (`aiming`: the picture and its outline glide there; at once where motion is
 * reduced). A finger, a key or a tool stops the glide where it is.
 */
function ExhibitPicture({ asset, focus }: { asset: Size & { path: string; altJa: string }; focus?: ExhibitFocus }) {
  const viewportRef = useRef<HTMLDivElement>(null);
  const [viewport, setViewport] = useState<Size>({ width: 0, height: 0 });
  const viewportSize = useRef(viewport);
  const [view, setView] = useState<ViewTransform>(INITIAL_VIEW);
  const currentView = useRef(view);
  const pointers = useRef(new Map<number, Point>());
  const [aiming, setAiming] = useState(false);
  const aimed = useRef(false);
  const update = (next: ViewTransform) => {
    currentView.current = next;
    setView(next);
  };
  /** The view the player sets: the glide to the part stops. */
  const steer = (next: ViewTransform) => {
    setAiming(false);
    update(next);
  };
  useEffect(() => {
    const element = viewportRef.current!;
    const measure = () => {
      const next = { width: element.clientWidth, height: element.clientHeight };
      viewportSize.current = next;
      setViewport(next);
      update(constrainView(currentView.current, asset, next));
      // The part the line points at: once, after the whole picture has been on the screen (the dialog may open before
      // the picture has its size).
      if (focus && !aimed.current && next.width && next.height) {
        aimed.current = true;
        frame = requestAnimationFrame(() => { frame = requestAnimationFrame(aim); });
      }
    };
    let frame = 0;
    const aim = () => {
      setAiming(!motionReduced());
      update(focusRegion(focus!, asset, viewportSize.current));
    };
    measure();
    const observer = new ResizeObserver(measure);
    observer.observe(element);
    return () => {
      cancelAnimationFrame(frame);
      observer.disconnect();
    };
  }, [asset.width, asset.height]);

  const localPoint = (event: PointerEvent<HTMLDivElement>): Point => {
    const rect = event.currentTarget.getBoundingClientRect();
    return { x: event.clientX - rect.left, y: event.clientY - rect.top };
  };
  const zoom = (ratio: number) => {
    const size = viewportSize.current;
    const center = { x: size.width / 2, y: size.height / 2 };
    steer(transformGesture(currentView.current, asset, size, center, center, ratio));
  };
  const release = (event: PointerEvent<HTMLDivElement>) => {
    pointers.current.delete(event.pointerId);
    if (event.currentTarget.hasPointerCapture(event.pointerId)) event.currentTarget.releasePointerCapture(event.pointerId);
  };
  const fitted = fittedSize(asset, viewport);
  const box = focus && viewport.width ? focusBox(focus, view, asset, viewport) : undefined;
  return <>
    <div ref={viewportRef} className="ds-zoom-view exhibit-viewport" data-testid="exhibit-viewport" data-scale={view.scale} data-aiming={aiming || undefined}
      tabIndex={0} role="region"
      aria-label={t("展示の写真")} aria-describedby="exhibit-viewport-help"
      onPointerDown={(event) => {
        if (event.pointerType === "mouse" && event.button !== 0) return;
        setAiming(false);
        pointers.current.set(event.pointerId, localPoint(event));
        event.currentTarget.setPointerCapture(event.pointerId);
      }}
      onPointerMove={(event) => {
        const previous = pointers.current.get(event.pointerId);
        if (!previous) return;
        const before = [...pointers.current.values()].slice(0, 2);
        pointers.current.set(event.pointerId, localPoint(event));
        const after = [...pointers.current.values()].slice(0, 2);
        update(before.length === 2
          ? transformGesture(currentView.current, asset, viewportSize.current, midpoint(before[0], before[1]), midpoint(after[0], after[1]),
            distance(after[0], after[1]) / Math.max(1, distance(before[0], before[1])))
          : transformGesture(currentView.current, asset, viewportSize.current, previous, localPoint(event), 1));
      }}
      onPointerUp={release} onPointerCancel={release} onLostPointerCapture={(event) => pointers.current.delete(event.pointerId)}
      onKeyDown={(event) => {
        if (event.target !== event.currentTarget) return;
        const steps: Record<string, Point> = {
          ArrowLeft: { x: KEY_STEP, y: 0 }, ArrowRight: { x: -KEY_STEP, y: 0 }, ArrowUp: { x: 0, y: KEY_STEP }, ArrowDown: { x: 0, y: -KEY_STEP },
        };
        const step = steps[event.key];
        if (step) steer(constrainView({ ...currentView.current, x: currentView.current.x + step.x, y: currentView.current.y + step.y }, asset, viewportSize.current));
        else if (event.key === "+" || event.key === "=") zoom(ZOOM_STEP);
        else if (event.key === "-") zoom(1 / ZOOM_STEP);
        else if (event.key === "0") steer(INITIAL_VIEW);
        else return;
        event.preventDefault();
      }}>
      <img className="ds-zoom-image" data-testid="exhibit-entry-photo" src={served(asset.path)} alt={asset.altJa}
        style={{ width: fitted.width * view.scale, height: fitted.height * view.scale, left: `calc(50% + ${view.x}px)`, top: `calc(50% + ${view.y}px)` }}
        onTransitionEnd={() => setAiming(false)} />
      {box && <span className="exhibit-focus" aria-hidden="true" style={box} />}
    </div>
    <p id="exhibit-viewport-help" className="sr-only">{t("2本指で拡大、ドラッグで移動。キーボードでは矢印キーで移動できます。")}</p>
    <div className="ds-zoom-tools" aria-label={t("画像の拡大と縮小")}>
      <button type="button" className="ds-icon-button" data-testid="exhibit-zoom-out" aria-label={t("画像を縮小")} disabled={view.scale <= MIN_SCALE}
        onClick={() => zoom(1 / ZOOM_STEP)}>−</button>
      <output aria-label={t("画像の倍率")}>{t("{scale}倍", { scale: view.scale.toFixed(1) })}</output>
      <button type="button" className="ds-icon-button" data-testid="exhibit-zoom-in" aria-label={t("画像を拡大")} disabled={view.scale >= MAX_SCALE}
        onClick={() => zoom(ZOOM_STEP)}>＋</button>
      <button type="button" className="ds-icon-button ds-zoom-reset" data-testid="exhibit-zoom-reset" aria-label={t("画像全体を見る")}
        onClick={() => steer(INITIAL_VIEW)}>{t("全体")}</button>
    </div>
    <p className="ds-zoom-key-hint" aria-hidden="true">{t("矢印キーで移動できます。")}</p>
  </>;
}

/**
 * An exhibit opened larger: where it is shown over its name, its picture to look at closely (with the part `focus` a line
 * points at), the note on the picture (`photoNoteJa`) and the description. `met` false (Debug's view of an exhibit not met
 * yet) says so. A modal: the story under it waits, and closing it goes back to the line as it was.
 */
export function ExhibitEntryDialog({ exhibit, focus, met = true, onClose }: { exhibit: ListedExhibit; focus?: ExhibitFocus; met?: boolean; onClose: () => void }) {
  const photo = tourismAssets.find((asset) => asset.id === exhibit.imageId);
  return <Modal labelledBy="exhibit-entry-title" className="exhibit-entry is-wide" onClose={onClose} closeOnBackdrop>
    <ModalTitle id="exhibit-entry-title" eyebrow={exhibit.placeJa} onClose={onClose} closeTestId="exhibit-entry-close">{exhibit.nameJa}</ModalTitle>
    {photo && <ExhibitPicture asset={photo} focus={focus} />}
    {photo && exhibit.photoNoteJa && <p className="exhibit-entry-photo-note" data-testid="exhibit-entry-photo-note">{`（${exhibit.photoNoteJa}）`}</p>}
    {exhibit.descriptionJa.map((paragraph, index) => <p key={index} className="exhibit-entry-description">{paragraph}</p>)}
    {!met && <p className="fine-print">{t("Debug：この展示には、まだ出会っていません。")}</p>}
  </Modal>;
}

/** The exhibit a line's frame opens (GameApp), with the part the line points at; nothing for one the content does not have. */
export function LineExhibitDialog({ shown, onClose }: { shown: LineExhibit; onClose: () => void }) {
  const exhibit = exhibits.find((item) => item.id === shown.id);
  return exhibit ? <ExhibitEntryDialog exhibit={exhibit} focus={shown.focus} onClose={onClose} /> : null;
}
