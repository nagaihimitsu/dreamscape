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
  GUIDE_LIST_SELECTOR, PLAY_GUIDE_PAGES, playGuideLines, playGuideRings, playGuideTalkTools, playGuideTitle, playGuideTools,
  type PlayGuideCards, type PlayGuideKind, type PlayGuidePage, type PlayGuideTool,
} from "./play-guide";
import "./play-guide.css";

/** A part of the screen the guide rings: where it is (the viewport's pixels) and its corner. */
type Hole = { x: number; y: number; width: number; height: number; radius: number };

/** How far a ring stands off what it rings (pixels: --ds-space-1). */
const RING_ROOM = 4;
/** The corner of a ring round what has none of its own (pixels: --ds-radius-control). */
const ROUND_CORNER = 16;

function holeOf(element: Element | null): Hole | null {
  if (!element) return null;
  const box = element.getBoundingClientRect();
  if (!box.width || !box.height) return null;
  // A pane whose glass is its ::before (the talk's window) has its corner there; a group without one takes a control's.
  const radius = Number.parseFloat(getComputedStyle(element).borderTopLeftRadius)
    || Number.parseFloat(getComputedStyle(element, "::before").borderTopLeftRadius) || ROUND_CORNER;
  return { x: box.left - RING_ROOM, y: box.top - RING_ROOM, width: box.width + 2 * RING_ROOM, height: box.height + 2 * RING_ROOM, radius: radius + RING_ROOM };
}

/** What the guide's page rings now, where its words go, and how the cards lie. */
type Shape = {
  /** The rings of what the page names (those on screen). */
  holes: Hole[];
  /** The ring the finger moves over, when the page has one on screen. */
  finger: Hole | null;
  /** The tools' selectors on screen now (a tool named only while shown is left out when not). */
  shown: ReadonlySet<string>;
  /** The page's words go where there is more room: under what it rings, or over it. */
  place: "top" | "bottom";
  cards: PlayGuideCards;
  width: number; height: number;
};
const NO_SHAPE: Shape = { holes: [], finger: null, shown: new Set(), place: "bottom", cards: "row", width: 0, height: 0 };

function measure(page: PlayGuidePage, toolSelectors: readonly string[]): Shape {
  const cards: PlayGuideCards = document.querySelector(GUIDE_LIST_SELECTOR) ? "list" : "row";
  const ring = (selector: string) => holeOf(document.querySelector(selector));
  const { rings, finger } = playGuideRings(page, toolSelectors);
  const found = rings.map((selector) => [selector, ring(selector)] as const).filter((entry): entry is readonly [string, Hole] => !!entry[1]);
  const holes = found.map(([, hole]) => hole);
  const height = window.innerHeight;
  // Room over the rings (under the header's) and under them: the words take the larger.
  const top = Math.min(...holes.map((hole) => hole.y), height);
  const bottom = Math.max(...holes.map((hole) => hole.y + hole.height), 0);
  const header = document.querySelector(".journey-hud")?.getBoundingClientRect().bottom ?? 0;
  const ringsHeader = holes.some((hole) => hole.y < header);
  return {
    holes, finger: finger ? ring(finger.selector) : null, shown: new Set(found.map(([selector]) => selector)),
    place: !ringsHeader && top - header > height - bottom ? "top" : "bottom", cards,
    width: window.innerWidth, height,
  };
}

function ToolList({ tools, className }: { tools: readonly PlayGuideTool[]; className: string }) {
  return <ul className={className}>
    {tools.map((tool) => <li key={tool.id}>
      <Icon name={tool.icon} />
      <span><strong>{tool.nameJa}</strong>{tool.lineJa}</span>
    </li>)}
  </ul>;
}

/**
 * 操作の案内 (2026-11-30 user decisions: for whoever wants it, over in a tap or two; it shows how, it does not make the
 * player do it), over the real screen, dimmed but for what each page names, ringed (play-guide.ts):
 * - 会話を読む (the first talk): the window, a finger tapping on it, and its tools 隠す・ログ・高速送り;
 * - 行き先を選ぶ (the first free time): the chosen card, a finger over it swiping sideways and then flicking up (a row; a
 *   list is pressed), and the header's place and time and its 旅行予算; then 旅の道具: every tool of the header;
 * - クイズに答える (the first quiz in English): the question and the choices, a finger tapping a word.
 * Its words go on a pane of the light glass over or under what it rings, where there is more room. A tap anywhere (or
 * Enter, Space, →) turns to the next page, and on the last closes; 「× 閉じる」 or Esc closes at once. Outside the app
 * shell (as 前回までのあらすじ), which is inert meanwhile, so the screen's gestures and keys never see it; the talk under it
 * waits (`data-obstructs-dialogue`: no typing, auto-advance or reading on). Nothing of it is saved.
 */
export function PlayGuide({ kind, game, noteLabel, reduceMotion, onClose }: {
  kind: PlayGuideKind;
  game: Pick<GameState, "currentCityId">;
  /** 「ノート」's name in the header, or null when the journey has none. */
  noteLabel: string | null;
  reduceMotion: boolean;
  onClose: () => void;
}) {
  const pages = PLAY_GUIDE_PAGES[kind];
  const [pageIndex, setPageIndex] = useState(0);
  const page = pages[pageIndex];
  const last = pageIndex === pages.length - 1;
  const [reduced] = useState(() => reducedMotionNow(reduceMotion));
  const tools = playGuideTools(game, noteLabel);
  const selectors = tools.flatMap((tool) => (tool.selector ? [tool.selector] : [])).join("\n");
  const [shape, setShape] = useState<Shape>(NO_SHAPE);
  const section = useRef<HTMLElement>(null);
  const maskId = useId();
  const onCloseRef = useRef(onClose);
  onCloseRef.current = onClose;

  // The rings follow the screen: as the page turns, as the window changes, and once what came in has settled.
  useLayoutEffect(() => {
    const update = () => setShape(measure(page, selectors.split("\n")));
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
    // The next page comes under the finger: the second tap of a double tap does not close it.
    holdTaps();
    setPageIndex((index) => Math.min(index + 1, pages.length - 1));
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
  const motion = playGuideRings(page, []).finger?.motion;
  const at = shape.finger;
  const finger: CSSProperties | undefined = at && motion && !(motion === "swipe" && shape.cards === "list") ? {
    left: at.x + at.width / 2, top: at.y + at.height / 2,
    ["--play-guide-swipe" as string]: `${Math.round(-at.width * 0.6)}px`,
    ["--play-guide-flick" as string]: `${Math.round(-at.height * 0.45)}px`,
  } : undefined;
  const lines = playGuideLines(page, shape.cards);
  const titleId = `${maskId}-title`;
  return createPortal(<section ref={section} className={`play-guide${reduced ? " is-reduced" : ""}`} role="dialog" aria-modal="true"
    aria-labelledby={titleId} tabIndex={-1} data-testid="play-guide" data-page={page} data-place={shape.place} data-obstructs-dialogue=""
    onClick={onTap}>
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
    {finger && <span key={page} className="play-guide-finger" data-motion={motion} style={finger} aria-hidden="true" />}
    <div className="play-guide-card">
      <div className="play-guide-head">
        <h2 id={titleId}>{playGuideTitle(page)}</h2>
        <CloseButton onClose={close} label={t("操作の案内を閉じる")} className="play-guide-close" testId="play-guide-close" />
      </div>
      {lines.length > 0 && <ul className="play-guide-lines">
        {lines.map((line) => <li key={line}>{line}</li>)}
      </ul>}
      {page === "talk" && <ToolList className="play-guide-tools is-row" tools={playGuideTalkTools()} />}
      {page === "tools" && <ToolList className="play-guide-tools"
        tools={tools.filter((tool) => !tool.whenShown || (tool.selector !== undefined && shape.shown.has(tool.selector)))} />}
      {(pages.length > 1 || !last) && <div className="play-guide-foot">
        {pages.length > 1 && <p className="play-guide-step">{t("{page} / {count}", { page: pageIndex + 1, count: pages.length })}</p>}
        {!last && <button type="button" className="primary arrow-only play-guide-next" data-testid="play-guide-next" aria-label={t("次へ")} onClick={next}>
          <span aria-hidden="true">→</span>
        </button>}
      </div>}
    </div>
  </section>, document.body);
}
