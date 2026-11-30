import type { IconName } from "../../components/icons";
import type { GameState } from "../../domain/game";
import { t } from "../../i18n";
import { journeyHasSns } from "./sns";

/**
 * 操作の案内 (2026-11-30 user decision): chosen with a checkbox as a new journey starts, shown once over the first free
 * time, two pages a tap each. It shows how the screen is used (the finger's way over the real card, rings round the real
 * header tools) and asks nothing of the player: never 「できましたね！」.
 */
export type PlayGuidePage = "cards" | "tools";
export const PLAY_GUIDE_PAGES: readonly PlayGuidePage[] = ["cards", "tools"];

/** How the free time's cards are laid out now (PhotoCardFreeTime's arrangement): a row swiped, or a list pressed. */
export type PlayGuideCards = "row" | "list";

/** The chosen card of free time, the ring of the first page (the row's and the list's alike). */
export const GUIDE_CARD_SELECTOR = ".photo-cards > li[data-selected] > .photo-card";
/** Whether the cards are a list (short screens, large text, sideways), not a row to swipe. */
export const GUIDE_LIST_SELECTOR = ".photo-cards.is-list";

/** One of the header's tools the second page names, ringed where it is on screen (`selector`; none while it is not there). */
export type PlayGuideTool = { id: "items" | "records" | "note"; icon: IconName; nameJa: string; lineJa: string; selector: string };

/** The first page's lines: a row is swiped and flicked up, a list is pressed. */
export function playGuideCardLines(cards: PlayGuideCards): string[] {
  return cards === "row"
    ? [t("札を横に払うと、行き先が変わります。"), t("札を上へはじくと、出発します。"), t("行き方は、札の下で選べます。")]
    : [t("行き先を押すと、その下に行き方と「行く」が出ます。")];
}

/**
 * The second page's tools, in the header's order: 「ノート」 (when the journey has one; `noteLabel`, its name there),
 * 「旅の記録」 (its SNS where the journey has one) and 「所持品」 (said even before an item is held: it comes in the header).
 */
export function playGuideTools(game: Pick<GameState, "currentCityId">, noteLabel: string | null): PlayGuideTool[] {
  return [
    ...(noteLabel ? [{ id: "note" as const, icon: "note" as const, nameJa: noteLabel, lineJa: t("手がかりや、旅で出会った言葉を見返せます。"), selector: '[data-testid="hud-note"]' }] : []),
    { id: "records", icon: "phone", nameJa: t("旅の記録"),
      lineJa: journeyHasSns(game) ? t("夜になると、SNSに彼女の投稿や、出会った人のコメントが届きます。") : t("旅の写真や数字を見返せます。"),
      selector: '[data-testid="hud-records"]' },
    { id: "items", icon: "bag", nameJa: t("所持品"), lineJa: t("手に入れた品物は、上の帯に出ます。渡したり使ったりするのは、会話の中です。"),
      selector: ".held-items > .held-item-button" },
  ];
}
