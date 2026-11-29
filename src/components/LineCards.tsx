import { createContext, useContext, useRef, useState, useSyncExternalStore, type PointerEvent } from "react";
import { glossaryTerms, localWords, tourismAssets } from "../content";
import { LINE_CARDS_SHOWN, termSubtitle } from "../content/glossary";
import { useSceneFastForward } from "../audio/sound-effects";
import { Icon, type IconName } from "./icons";
import { TOUCH } from "./touch";
import "./line-cards.css";
import { served } from "./served";

import { t } from "../i18n";
/** A card a line brings: a term it has just put in 旅の図鑑 (`# term:`), or a word of the country it has just taught (`# local_word:`). */
export type LineCard = { kind: "term" | "word"; id: string };

/**
 * What the line on screen shows of 旅の図鑑 and 旅のことば (GameApp): its cards (the terms its action put in 旅の図鑑, then
 * the words it taught), which of them is shown large under the window now (`current`: the first, then the second after
 * its reading time, cardReadingMs), its tabs (`mentions`: the terms met and words learned before that its text names,
 * src/content/mentions.ts), and what a press on one does (`onOpen`: the entry opens larger, LineEntryDialog). Empty on
 * every other line.
 */
export type LineCardsCue = {
  cards: readonly LineCard[];
  current: number;
  mentions: readonly LineCard[];
  onOpen?: (card: LineCard) => void;
  /** A flick on the large card turns to the card at `next` (2026-11-29 user decision). */
  onTurn?: (next: number) => void;
};
export const LineCardsContext = createContext<LineCardsCue>({ cards: [], current: 0, mentions: [] });

type CardContent = { mark: string; icon: IconName; name: string; subtitle: string | null; line: string;
  photo: { path: string; alt: string } | null };

/** What a card or a tab shows (null for one the content does not have). */
function cardContent(card: LineCard): CardContent | null {
  if (card.kind === "term") {
    const term = glossaryTerms.find((item) => item.id === card.id);
    if (!term) return null;
    const asset = tourismAssets.find((item) => item.id === term.imageId);
    return { mark: t("旅の図鑑"), icon: "lens", name: term.nameJa, subtitle: termSubtitle(term), line: term.lineJa,
      photo: asset ? { path: asset.path, alt: asset.altJa } : null };
  }
  const word = localWords.find((item) => item.id === card.id);
  if (!word) return null;
  return { mark: t("旅のことば"), icon: "book", name: word.word, subtitle: word.reading, line: word.meaningJa, photo: null };
}

const shownOf = (cards: readonly LineCard[]) => cards.flatMap((card) => {
  const content = cardContent(card);
  return content ? [{ card, content }] : [];
}).slice(0, LINE_CARDS_SHOWN);

/**
 * What may stand large under the window, in turn (2026-11-29 user decision: a flick brings up what waits at the lower
 * right, a name met before too): the line's cards, then the terms and words it names again (`mention`; not while 高速送り
 * runs). Without a card, nothing stands large: the names met before stay tabs, so the line reads on undisturbed.
 */
function turnItems(cards: readonly LineCard[], mentions: readonly LineCard[], fast: boolean) {
  const shown = shownOf(cards).map((item) => ({ ...item, mention: false }));
  if (!shown.length) return [];
  return [...shown, ...(fast ? [] : shownOf(mentions)).map((item) => ({ ...item, mention: true }))];
}

/** How long a line's first card stays large before the second takes its place (its words read at about 11 a second). */
export function cardReadingMs(card: LineCard | undefined): number {
  const content = card && cardContent(card);
  const length = content ? Array.from(`${content.name}${content.line}`).length : 0;
  return Math.min(6000, Math.max(3000, length * 90));
}

/**
 * Screens too low for a large card under the window (on a phone held upright, the room the window keeps under it is
 * less than a card at 620 px or less): every card is a tab there (styles.css uses the same height).
 */
export const LINE_CARDS_COMPACT_QUERY = "(max-height: 620px)";
/** Screens too narrow for two tabs beside the talk's controls (a 320-px phone): one tab at a time there. */
const ONE_TAB_QUERY = "(max-width: 360px)";
function useMedia(query: string): boolean {
  return useSyncExternalStore((listener) => {
    const list = window.matchMedia(query);
    list.addEventListener("change", listener);
    return () => list.removeEventListener("change", listener);
  }, () => window.matchMedia(query).matches, () => false);
}
const useCompact = () => useMedia(LINE_CARDS_COMPACT_QUERY);

/**
 * The line's large card under the dialogue window (2026-11-28 user decisions: small notes on the line's words, the window
 * never moving for them): one at a time, in the room the window always keeps under it (styles.css --line-card-room). With
 * two, the first shows for its reading time, then the second takes its place and the first folds into a tab at the lower
 * right (LineTabs). A term's photo small beside its name (with its reading or other name) and its line (two lines at
 * most; its whole entry opens on a press); a word's script, its reading and its meaning. A mark tells which (a lens for
 * 旅の図鑑, a book for 旅のことば; their names for readers). A button: a press opens the entry larger (`onOpen`), the line
 * waiting under it; a press elsewhere reads on. Put in the window (its last child, `.vn-window` or the battle's
 * `.battle-window`), it hangs under it. A flick on the card (TOUCH.flickPx; 2026-11-29 user decisions: sideways, then
 * up and down too, up being the way to bring up what waits at the lower right) turns to the next of the line's items
 * (turnItems: its cards, then the names met before that wait at the lower right; up or to the left the next, down or to
 * the right the one before), which comes in from the side the finger went to, and the turn by the reading time stops for that line (GameApp); the flick opens nothing. Small dots in its
 * upper right corner, one an item, say which shows. A status region, always there, so readers hear each card as it comes; on a screen too low for a card
 * (LINE_CARDS_COMPACT_QUERY) they hear its name there, and the cards are tabs.
 */
export function LineCards() {
  const { cards, mentions, current, onOpen, onTurn } = useContext(LineCardsContext);
  const compact = useCompact();
  const fast = useSceneFastForward();
  const shown = shownOf(cards);
  const items = turnItems(cards, mentions, fast);
  const at = Math.min(current, items.length - 1);
  const large = compact ? undefined : items[at];
  // Where the finger went down on the card, and when a flick last turned it (its click opens nothing).
  const press = useRef<{ x: number; y: number } | null>(null);
  const flickedAt = useRef(0);
  const [from, setFrom] = useState<"left" | "right" | "top" | "bottom" | null>(null);
  const down = (event: PointerEvent) => {
    press.current = { x: event.clientX, y: event.clientY };
  };
  const up = (event: PointerEvent) => {
    const start = press.current;
    press.current = null;
    if (!start || items.length < 2) return;
    const dx = event.clientX - start.x;
    const dy = event.clientY - start.y;
    // Up or to the left: the next item (it comes up from below, or in from the right); down or to the right: the one before.
    const sideways = Math.abs(dx) > Math.abs(dy);
    const way = sideways ? dx : dy;
    if (Math.abs(way) < TOUCH.flickPx) return;
    flickedAt.current = performance.now();
    setFrom(sideways ? (dx < 0 ? "right" : "left") : (dy < 0 ? "bottom" : "top"));
    onTurn?.((at + (way < 0 ? 1 : items.length - 1)) % items.length);
  };
  const open = () => {
    if (performance.now() - flickedAt.current < TOUCH.guardMs || !large) return;
    onOpen?.(large.card);
  };
  return (
    <div className="line-cards" role="status" data-testid="line-cards">
      {compact && shown.map(({ card, content }) => <span key={`${card.kind}-${card.id}`} className="sr-only">{content.mark}：{content.name}。{content.line}</span>)}
      {large && <button key={`${large.card.kind}-${large.card.id}`} type="button" className="line-card" data-kind={large.card.kind}
        data-testid="line-card" data-from={from ?? undefined} onClick={open} onPointerDown={down} onPointerUp={up}
        onPointerCancel={() => { press.current = null; }}>
        {large.content.photo && <img className="line-card-photo" src={served(large.content.photo.path)}
          alt={large.content.photo.alt} decoding="async" />}
        <span className="line-card-words">
          <span className="line-card-head">
            <Icon name={large.content.icon} />
            <span className="sr-only">{large.content.mark}：</span>
            <span className="line-card-name">{large.content.name}</span>
            {large.content.subtitle && <span className="line-card-subtitle"><span className="sr-only">（</span>{large.content.subtitle}<span className="sr-only">）</span></span>}
          </span>
          <span className="line-card-line">{large.content.line}</span>
        </span>
        {items.length > 1 && <span className="line-card-dots" aria-hidden="true">
          {items.map((item, index) => <span key={`${item.card.kind}-${item.card.id}`} data-on={index === at || undefined} />)}
        </span>}
      </button>}
    </div>
  );
}

/**
 * The line's tabs at the scene's lower right, beside the talk's controls (2026-11-28 user decision): one line each, the
 * mark and the name, at most two (one on a 320-px phone): the line's items not shown large (turnItems; the second card
 * waiting its turn, the first folded away, the names met before), in their turn's order from the one shown; on a screen
 * too low for a card, every card (the one in its turn first) and then the names met before; without a card, the names
 * met before (not while 高速送り runs). Each is a button that opens the entry larger. Rendered with the talk's controls
 * (DialogueControls), and hidden with them.
 */
export function LineTabs({ hidden = false }: { hidden?: boolean }) {
  const { cards, current, mentions, onOpen } = useContext(LineCardsContext);
  const compact = useCompact();
  const oneTab = useMedia(ONE_TAB_QUERY);
  const fast = useSceneFastForward();
  const shown = shownOf(cards);
  const named = fast ? [] : shownOf(mentions);
  const items = turnItems(cards, mentions, fast);
  const at = Math.min(current, items.length - 1);
  // Shown large, the item in its turn has no tab; the others follow it in their turn's order. On a screen too low for
  // cards, the card in its turn comes first.
  const turned = [...items.slice(at + 1), ...items.slice(0, at)];
  const tabs = (compact
    ? [...[...shown.slice(Math.min(current, shown.length - 1)), ...shown.slice(0, Math.min(current, shown.length - 1))]
      .map((tab) => ({ ...tab, folded: false })), ...named.map((tab) => ({ ...tab, folded: false }))]
    : items.length ? turned.map((tab) => ({ ...tab, folded: !tab.mention })) : named.map((tab) => ({ ...tab, folded: false })))
    .slice(0, oneTab ? 1 : LINE_CARDS_SHOWN);
  if (!tabs.length) return null;
  const mentionIds = new Set(named.map((item) => `${item.card.kind}-${item.card.id}`));
  return <div className="line-tabs" data-testid="line-tabs" inert={hidden || undefined} aria-hidden={hidden || undefined}>
    {tabs.map(({ card, content, folded }) => (
      <button key={`${card.kind}-${card.id}`} type="button" className="line-tab" data-kind={card.kind} data-folded={folded || undefined}
        data-testid={folded ? "line-card-tab" : mentionIds.has(`${card.kind}-${card.id}`) ? "line-mention" : "line-card-tab"} aria-label={`${content.mark}：${content.name}`} onClick={() => onOpen?.(card)}>
        <Icon name={content.icon} />
        <span className="line-tab-name">{content.name}</span>
      </button>
    ))}
  </div>;
}
