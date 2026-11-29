import { useEffect, useMemo, useRef, useState } from "react";
import { glossaryTerms, localWords } from "../content";
import type { GameState } from "../domain/game";
import { metTerms, termsAdded, termsToShow } from "../domain/glossary";
import { playCue, sceneCuesQuiet } from "../audio/sound-effects";
import { cardReadingMs, type LineCard, type LineCardsCue } from "../components/LineCards";
import { lineMentions, termMentionNames, wordMentionNames, type MentionEntry } from "../content/mentions";
import { lineFrameOnScreen } from "../features/learning/local-words";
import type { useLocalWords } from "../features/learning/useLocalWords";
import type { useSeenMarks } from "./useSeenMarks";

import { t } from "../i18n";
/** What a line's text may name (its tabs, src/content/mentions.ts): every term, then every word. */
const MENTION_ENTRIES: readonly MentionEntry[] = [
  ...glossaryTerms.map((term) => ({ kind: "term" as const, id: term.id, names: termMentionNames(term) })),
  ...localWords.map((word) => ({ kind: "word" as const, id: word.id, names: wordMentionNames(word) })),
];

type LineFrame = ReturnType<typeof lineFrameOnScreen>;
type Added = { key: number; ids: string[]; line: object | null };

/**
 * The cards of the line on screen (LineCards, 2026-11-28 user decision: small, under the dialogue window, with the line;
 * GameApp provides `cue` through LineCardsContext): the terms the player's last action put in 旅の図鑑 (GameApp's commit
 * listener calls `termsAddedBy`), then the words the line taught (`learnedWords`), once the title card or a ride's art
 * (`covered`) has gone, and the line's tabs of what it names that was met before. They go with their line. `opened`: the
 * entry a card or a tab opened larger (LineEntryDialog), over the line, which waits under it; a term opened is seen
 * (`see`, useSeenMarks). Outside a story line, terms added say so under the header (`showToast`).
 */
export function useLineCards({ game, lineFrame, covered, learnedWords, see, showToast }: {
  game: GameState | null;
  lineFrame: LineFrame;
  covered: boolean;
  learnedWords: ReturnType<typeof useLocalWords>;
  see: ReturnType<typeof useSeenMarks>["see"];
  showToast: (text: string) => void;
}) {
  // 旅の図鑑's cards: the terms the player's last action put in 旅の図鑑 (`addedTerms`, with the line on screen then, its
  // frame), then the cards that show them under that line's window (`termCard`) once the line is known not to be passed by
  // 高速送り (below).
  const [addedTerms, setAddedTerms] = useState<Added | null>(null);
  const [termCard, setTermCard] = useState<Added | null>(null);
  /** A line's # term: just put terms in 旅の図鑑: their card shows, unless 高速送り passes the line (the effect below). */
  function termsAddedBy(previous: GameState, next: GameState) {
    const terms = termsAdded(previous, next);
    if (terms.length) setAddedTerms((last) => ({ key: (last?.key ?? 0) + 1, ids: terms, line: lineFrameOnScreen(next) }));
  }
  const termIdsShown = !covered && lineFrame && termCard?.line === lineFrame ? termCard.ids : [];
  const wordIdsShown = !covered && lineFrame && learnedWords.notice?.line === lineFrame ? learnedWords.notice.words.map((word) => word.id) : [];
  const lineCardsKey = [...termIdsShown, "|", ...wordIdsShown].join(" ");
  const lineCards = useMemo<LineCard[]>(() => [
    ...termIdsShown.map((id) => ({ kind: "term" as const, id })),
    ...wordIdsShown.map((id) => ({ kind: "word" as const, id })),
  // The cards as their ids say.
  // eslint-disable-next-line react-hooks/exhaustive-deps
  ], [lineCardsKey]);
  // The line's tabs (2026-11-28 user decision: a term met or a word learned before, looked up again the moment the line
  // names it; src/content/mentions.ts): not for a line marked # mention: off, nor for what its cards already show.
  const mentionsKey = (() => {
    const text = lineFrame?.text;
    if (covered || !game || !text || lineFrame.mentionOff) return "";
    const met = new Set(metTerms(game));
    const learnedIds = new Set(learnedWords.learned);
    const shownIds = new Set([...termIdsShown, ...wordIdsShown]);
    const known = MENTION_ENTRIES.filter((entry) => !shownIds.has(entry.id) && (entry.kind === "term" ? met.has(entry.id) : learnedIds.has(entry.id)));
    return lineMentions(text, known).map((entry) => `${entry.kind}:${entry.id}`).join(" ");
  })();
  // Which of the line's cards is large under the window (2026-11-28 user decision): the first, then, after its reading
  // time, the second, the first folding into a tab at the lower right (LineCards.tsx).
  // A flick on the large card turns to the other one (2026-11-29 user decision); from then on the line's cards wait for
  // the player (`byHand`), and the reading time turns them no more.
  const [cardTurn, setCardTurn] = useState<{ key: string; current: number; byHand?: boolean }>({ key: "", current: 0 });
  // The line's turn list changes with its cards and its names met before (LineCards.tsx turnItems).
  const turnKey = `${lineCardsKey}#${mentionsKey}`;
  const currentCard = cardTurn.key === turnKey ? cardTurn.current : 0;
  useEffect(() => {
    if (lineCards.length < 2) return;
    const key = turnKey;
    const timer = window.setTimeout(() => setCardTurn((turn) => (turn.key === key && turn.byHand ? turn : { key, current: 1 })),
      cardReadingMs(lineCards[0]));
    return () => window.clearTimeout(timer);
  }, [lineCards, turnKey]);
  const [opened, setOpened] = useState<LineCard | null>(null);
  const cue = useMemo<LineCardsCue>(() => ({
    cards: lineCards,
    current: currentCard,
    onTurn: (next) => setCardTurn({ key: turnKey, current: next, byHand: true }),
    mentions: mentionsKey ? mentionsKey.split(" ").map((key) => {
      const [kind, id] = key.split(":");
      return { kind: kind as LineCard["kind"], id };
    }) : [],
    onOpen: (card) => {
      setOpened(card);
      // A term opened here is seen: 旅の図鑑's 「NEW」 and its dot are for what has not been looked at.
      if (card.kind === "term") see("glossary", [card.id]);
    },
  }), [lineCards, turnKey, currentCard, mentionsKey, see]);
  // Each line's cards ring once as they show (card_new with a term, else local_word; not on a quiet line, nor during
  // 高速送り: playCue).
  const cardsRungFor = useRef<object | null>(null);
  useEffect(() => {
    if (!lineCards.length || !lineFrame || cardsRungFor.current === lineFrame) return;
    cardsRungFor.current = lineFrame;
    if (!lineFrame.quiet) playCue(lineCards[0].kind === "term" ? "card_new" : "local_word");
  }, [lineCards, lineFrame]);
  // The cards of the terms an action added wait for the line on screen to be drawn: 高速送り (and a scene a load brought
  // back) keeps them from showing (sceneCuesQuiet; the terms are in 旅の図鑑 all the same). The scene's own effects have
  // run by then (a child's before its parent's), so 高速送り that stops at this unread line lets the cards show.
  // Outside a story line (an outfit bought in free time with its termIds) there is no window to show them under: a short
  // notice under the header names them, with the cards' sound.
  useEffect(() => {
    const ids = addedTerms ? termsToShow(addedTerms.ids, sceneCuesQuiet()) : [];
    setTermCard(addedTerms?.line && ids.length ? { ...addedTerms, ids } : null);
    if (addedTerms && !addedTerms.line && ids.length) {
      const names = ids.flatMap((id) => glossaryTerms.find((term) => term.id === id)?.nameJa ?? []).map((name) => `「${name}」`);
      if (names.length) {
        showToast(t("旅の図鑑に{names}が入りました。", { names: names.join(t("、")) }));
        playCue("card_new");
      }
    }
  // Once for each action that added terms.
  // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [addedTerms]);
  return { cue, opened, close: () => setOpened(null), termsAddedBy };
}
