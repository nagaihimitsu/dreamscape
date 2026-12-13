import type { ListedExhibit } from "../../content/exhibits";
import { t } from "../../i18n";

// 「旅の展示室」 (the note's page, 2026-12-13 user decision; ExhibitsPage.tsx): a journey's exhibits as a grid of cards, the ones
// the save has met and the ones it has not, and how far it has come. Pure, so it is tested without a browser.

/** One card of 旅の展示室: its exhibit, whether the save has met it, and whether it came since 旅の展示室 was last opened. */
export type ExhibitCard = { exhibit: ListedExhibit; met: boolean; isNew: boolean };
/** 旅の展示室 of a journey: its cards, and how many of its exhibits are met of how many. */
export type ExhibitBook = { cards: ExhibitCard[]; met: number; total: number };

/**
 * 旅の展示室 of a journey's exhibits (`exhibits`, in its gallery/exhibits.json order: its scenarios' blocks), so a card keeps
 * its place whether it is met or not. `met`: the save's 旅の展示室; `newIds`: the exhibits met since 旅の展示室 was last opened
 * (their 「NEW」). A met ID the journey does not have counts for nothing.
 */
export function exhibitBook(exhibits: readonly ListedExhibit[], met: readonly string[], newIds: readonly string[] = []): ExhibitBook {
  const metIds = new Set(met);
  const fresh = new Set(newIds);
  const cards = exhibits.map((exhibit) => ({ exhibit, met: metIds.has(exhibit.id), isNew: metIds.has(exhibit.id) && fresh.has(exhibit.id) }));
  return { cards, met: cards.filter((card) => card.met).length, total: exhibits.length };
}

/** How far 旅の展示室 has come, as its head shows it: 「3 / 12」. */
export const exhibitProgress = (book: Pick<ExhibitBook, "met" | "total">) => `${book.met} / ${book.total}`;
/** The same, as a reader hears it. */
export const exhibitProgressSpoken = (book: Pick<ExhibitBook, "met" | "total">) =>
  t("{total}点の展示のうち{met}点に出会いました", { total: book.total, met: book.met });
