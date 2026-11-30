import { useEffect, useId, useLayoutEffect, useRef, useState, type CSSProperties, type MouseEvent as ReactMouseEvent } from "react";
import { createPortal } from "react-dom";
import { CloseButton } from "../../components/Modal";
import { Icon } from "../../components/icons";
import { MOTION } from "../../components/motion";
import { isPressKey } from "../../components/press-keys";
import { holdTaps } from "../../components/tap-hold";
import type { GameState } from "../../domain/game";
import { t } from "../../i18n";
import { reducedMotionNow } from "./NightRest";
import {
  GUIDE_CARD_SELECTOR, GUIDE_LIST_SELECTOR, PLAY_GUIDE_PAGES, playGuideCardLines, playGuideTools, type PlayGuideCards,
} from "./play-guide";
import "./play-guide.css";

/** A part of the screen the guide rings: where it is (the viewport's pixels) and its corner. */
type Hole = { x: number; y: number; width: number; height: number; radius: number };

/** How far a ring stands off what it rings (pixels: --ds-space-1). */
const RING_ROOM = 4;

function holeOf(element: Element | null): Hole | null {
  if (!element) return null;
  const box = element.getBoundingClientRect();
  if (!box.width || !box.height) return null;
  const radius = Number.parseFloat(getComputedStyle(element).borderTopLeftRadius) || 0;
  return { x: box.left - RING_ROOM, y: box.top - RING_ROOM, width: box.width + 2 * RING_ROOM, height: box.height + 2 * RING_ROOM, radius: radius + RING_ROOM };
}

/** Where the guide's page rings now: the chosen card, or the header's tools that are on screen; and how the cards lie. */
function measure(page: (typeof PLAY_GUIDE_PAGES)[number], selectors: readonly string[]): { holes: Hole[]; cards: PlayGuideCards } {
  const cards: PlayGuideCards = document.querySelector(GUIDE_LIST_SELECTOR) ? "list" : "row";
  const found = page === "cards" ? [holeOf(document.querySelector(GUIDE_CARD_SELECTOR))] : selectors.map((selector) => holeOf(document.querySelector(selector)));
  return { holes: found.filter((hole): hole is Hole => !!hole), cards };
}

/**
 * 操作の案内 over the first free time of a journey started with it (2026-11-30 user decision: for whoever wants it, over in
 * a tap or two; it shows how, it does not make the player do it). Two pages over the real screen, dimmed but for what each
 * page names, ringed:
 * - 行き先を選ぶ: the chosen card, a finger over it swiping sideways and then flicking up (a row; a list is pressed);
 * - 旅の道具: 「ノート」, 「旅の記録」 (its SNS) and 「所持品」 in the header, each with its line.
 * A tap anywhere (or Enter, Space, →) turns to the second page, and on it closes; 「× 閉じる」 or Esc closes at once. Outside
 * the app shell (as 前回までのあらすじ), which is inert meanwhile, so free time's gestures and keys never see it. Shown
 * once; nothing of it is saved.
 */
export function PlayGuide({ game, noteLabel, reduceMotion, onClose }: {
  game: Pick<GameState, "currentCityId">;
  /** 「ノート」's name in the header, or null when the journey has none. */
  noteLabel: string | null;
  reduceMotion: boolean;
  onClose: () => void;
}) {
  const [pageIndex, setPageIndex] = useState(0);
  const page = PLAY_GUIDE_PAGES[pageIndex];
  const last = pageIndex === PLAY_GUIDE_PAGES.length - 1;
  const [reduced] = useState(() => reducedMotionNow(reduceMotion));
  const tools = playGuideTools(game, noteLabel);
  const selectors = tools.map((tool) => tool.selector).join("\n");
  const [shape, setShape] = useState<{ holes: Hole[]; cards: PlayGuideCards; width: number; height: number }>(
    { holes: [], cards: "row", width: 0, height: 0 });
  const section = useRef<HTMLElement>(null);
  const maskId = useId();
  const onCloseRef = useRef(onClose);
  onCloseRef.current = onClose;

  // The rings follow the screen: as the page turns, as the window changes, and once the cards dealt in have settled.
  useLayoutEffect(() => {
    const update = () => setShape({ ...measure(page, selectors.split("\n")), width: window.innerWidth, height: window.innerHeight });
    update();
    const later = window.setTimeout(update, MOTION.slow);
    window.addEventListener("resize", update);
    return () => {
      window.clearTimeout(later);
      window.removeEventListener("resize", update);
    };
  }, [page, selectors]);

  // The screen under it takes no press nor key while it shows; the tap that led here presses nothing on it.
  useEffect(() => {
    holdTaps();
    const shell = document.querySelector<HTMLElement>(".app-shell");
    if (shell) shell.inert = true;
    section.current?.focus({ preventScroll: true });
    return () => {
      if (shell) shell.inert = false;
    };
  }, []);

  const close = () => {
    holdTaps();
    onCloseRef.current();
  };
  const next = () => {
    if (last) return close();
    // The second page comes under the finger: the second tap of a double tap does not close it.
    holdTaps();
    setPageIndex((index) => Math.min(index + 1, PLAY_GUIDE_PAGES.length - 1));
  };
  const nextRef = useRef(next);
  nextRef.current = next;
  useEffect(() => {
    const onKey = (event: KeyboardEvent) => {
      if (event.repeat) return;
      if (event.key === "Escape") onCloseRef.current();
      else if (event.key === "ArrowRight" || (isPressKey(event) && !(event.target instanceof HTMLButtonElement))) nextRef.current();
      else return;
      event.preventDefault();
      event.stopPropagation();
    };
    document.addEventListener("keydown", onKey, true);
    return () => document.removeEventListener("keydown", onKey, true);
  }, []);

  const onTap = (event: ReactMouseEvent) => {
    if (event.target instanceof Element && event.target.closest("button")) return;
    next();
  };
  const card = page === "cards" ? shape.holes[0] : undefined;
  const finger: CSSProperties | undefined = card && shape.cards === "row" ? {
    left: card.x + card.width / 2, top: card.y + card.height / 2,
    ["--play-guide-swipe" as string]: `${Math.round(-card.width * 0.6)}px`,
    ["--play-guide-flick" as string]: `${Math.round(-card.height * 0.45)}px`,
  } : undefined;
  const titleId = `${maskId}-title`;
  return createPortal(<section ref={section} className={`play-guide${reduced ? " is-reduced" : ""}`} role="dialog" aria-modal="true"
    aria-labelledby={titleId} tabIndex={-1} data-testid="play-guide" data-page={page} onClick={onTap}>
    <svg className="play-guide-shade" width={shape.width} height={shape.height} aria-hidden="true">
      <defs>
        <mask id={maskId}>
          <rect width="100%" height="100%" fill="white" />
          {shape.holes.map((hole, index) => <rect key={index} x={hole.x} y={hole.y} width={hole.width} height={hole.height} rx={hole.radius} fill="black" />)}
        </mask>
      </defs>
      <rect className="play-guide-dim" width="100%" height="100%" mask={`url(#${maskId})`} />
      {shape.holes.map((hole, index) => <rect key={index} className="play-guide-ring" x={hole.x} y={hole.y} width={hole.width} height={hole.height} rx={hole.radius} />)}
    </svg>
    {finger && <span key={page} className="play-guide-finger" style={finger} aria-hidden="true" />}
    <div className="play-guide-card">
      <div className="play-guide-head">
        <p className="play-guide-step">{t("{page} / {count}", { page: pageIndex + 1, count: PLAY_GUIDE_PAGES.length })}</p>
        <CloseButton onClose={close} label={t("操作の案内を閉じる")} className="play-guide-close" testId="play-guide-close" />
      </div>
      {page === "cards" ? <>
        <h2 id={titleId}>{t("行き先を選ぶ")}</h2>
        <ul className="play-guide-lines">
          {playGuideCardLines(shape.cards).map((line) => <li key={line}>{line}</li>)}
        </ul>
      </> : <>
        <h2 id={titleId}>{t("旅の道具")}</h2>
        <ul className="play-guide-tools">
          {tools.map((tool) => <li key={tool.id}>
            <Icon name={tool.icon} />
            <span><strong>{tool.nameJa}</strong>{tool.lineJa}</span>
          </li>)}
        </ul>
      </>}
      {!last && <button type="button" className="primary arrow-only play-guide-next" data-testid="play-guide-next" aria-label={t("次へ")} onClick={next}>
        <span aria-hidden="true">→</span>
      </button>}
    </div>
  </section>, document.body);
}
