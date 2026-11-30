import type { IconName } from "../../components/icons";
import type { GameState } from "../../domain/game";
import { t } from "../../i18n";
import { journeyHasSns } from "./sns";

/**
 * 操作の案内 (2026-11-30 user decision): chosen with a checkbox as a new journey starts, shown once over the first free
 * time, two pages a tap each. It shows how the screen is used (the finger's way over the real card, rings round the real
 * header's plates and tools) and asks nothing of the player: never 「できましたね！」.
 */
export type PlayGuidePage = "cards" | "tools";
export const PLAY_GUIDE_PAGES: readonly PlayGuidePage[] = ["cards", "tools"];

/** How the free time's cards are laid out now (PhotoCardFreeTime's arrangement): a row swiped, or a list pressed. */
export type PlayGuideCards = "row" | "list";

/** The chosen card of free time, the first page's ring the finger moves over (the row's and the list's alike). */
export const GUIDE_CARD_SELECTOR = ".photo-cards > li[data-selected] > .photo-card";
/** Whether the cards are a list (short screens, large text, sideways), not a row to swipe. */
export const GUIDE_LIST_SELECTOR = ".photo-cards.is-list";
/** The header's place and time, and its 旅行予算: the first page rings them too (they change as the player goes). */
export const GUIDE_CLOCK_SELECTORS: readonly string[] = ['[data-testid="journey-context"]', ".hud-wallet .travel-budget"];

/**
 * One of the header's tools the second page names, ringed where it is on screen (`selector`). One `whenShown` is named only
 * while it is on screen (「服」 comes with a second outfit, 「地図」 with free time's row); the others are named even before they show (「所持品」 comes
 * with the first item).
 */
export type PlayGuideTool = {
  id: "note" | "records" | "saveLoad" | "outfits" | "items" | "map" | "menu";
  icon: IconName; nameJa: string; lineJa: string; selector: string; whenShown?: boolean;
};

/** The first page's lines: a row is swiped and flicked up, a list is pressed; then what going costs. */
export function playGuideCardLines(cards: PlayGuideCards): string[] {
  return [
    ...(cards === "row"
      ? [t("札を横に払うと行き先が変わり、上へはじくと出発します。"), t("行き方は、札の下で選べます。")]
      : [t("行き先を押すと、その下に行き方と「行く」が出ます。")]),
    t("移動や観光で時刻が進み、旅行予算が減ります。21:00でその日は終わりです。"),
  ];
}

/**
 * The second page's tools, in the header's order: 「ノート」 (when the journey has one; `noteLabel`, its name there),
 * 「旅の記録」 (its SNS where the journey has one), 「セーブ・ロード」, 「服」, 「所持品」, free time's 「地図」 and
 * 「メニュー」.
 */
export function playGuideTools(game: Pick<GameState, "currentCityId">, noteLabel: string | null): PlayGuideTool[] {
  return [
    ...(noteLabel ? [{ id: "note" as const, icon: "note" as const, nameJa: noteLabel, lineJa: t("手がかりと旅の言葉を見返せます。"), selector: '[data-testid="hud-note"]' }] : []),
    { id: "records", icon: "phone", nameJa: t("旅の記録"),
      lineJa: journeyHasSns(game) ? t("夜、SNSに投稿やコメントが届きます。") : t("旅の写真と数字を見返せます。"),
      selector: '[data-testid="hud-records"]' },
    { id: "saveLoad", icon: "save", nameJa: t("セーブ・ロード"), lineJa: t("旅をセーブし、前のセーブに戻れます。"), selector: '[data-testid="hud-save-load"]' },
    { id: "outfits", icon: "hanger", nameJa: t("服"), lineJa: t("彼女の服を着替えられます。"), selector: '[data-testid="hud-outfits"]', whenShown: true },
    { id: "items", icon: "bag", nameJa: t("所持品"), lineJa: t("手に入れた品物です。使うのは会話の中です。"),
      selector: ".held-items > .held-item-button" },
    { id: "map", icon: "map", nameJa: t("地図"), lineJa: t("大きな地図から行き先を選べます。"), selector: '[data-testid="map-expand"]', whenShown: true },
    { id: "menu", icon: "menu", nameJa: t("メニュー"), lineJa: t("ゲームの設定と画面の出典です。"), selector: '[data-testid="hud-menu"]' },
  ];
}
