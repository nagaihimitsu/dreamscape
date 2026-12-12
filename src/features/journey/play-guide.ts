import type { IconName } from "../../components/icons";
import type { GameState } from "../../domain/game";
import { t } from "../../i18n";
import { journeyHasSns } from "./sns";

/**
 * 操作の案内 (2026-11-30 user decisions): chosen with a checkbox as a new journey starts. Each guide shows once, the first
 * time its scene is on screen, a tap a page: the first talk (reading on and the window's tools) and the first free time
 * (the cards, then the header's tools; the quiz's, for its English words, went with the Japanese-only quizzes: docs/16
 * stage 4b). It shows how the
 * screen is used (a finger's way over the real screen, rings round the real parts) and asks nothing of the player: never
 * 「できましたね！」.
 */
export type PlayGuideKind = "talk" | "free";
/** The guides in the order a journey meets them. */
export const PLAY_GUIDE_KINDS: readonly PlayGuideKind[] = ["talk", "free"];

export type PlayGuidePage = "talk" | "cards" | "tools";
export const PLAY_GUIDE_PAGES: Readonly<Record<PlayGuideKind, readonly PlayGuidePage[]>> = {
  talk: ["talk"],
  free: ["cards", "tools"],
};

/** How the free time's cards are laid out now (PhotoCardFreeTime's arrangement): a row swiped, or a list pressed. */
export type PlayGuideCards = "row" | "list";

/** The chosen card of free time, the first page's ring the finger moves over (the row's and the list's alike). */
const CARD = ".photo-cards > li[data-selected] > .photo-card";
/** Whether the cards are a list (short screens, large text, sideways), not a row to swipe. */
export const GUIDE_LIST_SELECTOR = ".photo-cards.is-list";
/** The talk's window and its tools (隠す・ログ・高速送り), while they show (they are inert while the window is hidden). */
const TALK_WINDOW = ".vn-window";
const TALK_TOOLS = ".dialogue-controls:not([inert])";

/** What on screen says a guide's scene is there to be shown (PlayGuide waits for it, then shows over it). */
export const PLAY_GUIDE_READY: Readonly<Record<PlayGuideKind, string>> = {
  talk: TALK_TOOLS,
  free: '[data-testid="free-time-hub"]',
};

/** What a page rings (each that is on screen), and the one its finger moves over (`finger`: how). */
export function playGuideRings(page: PlayGuidePage, toolSelectors: readonly string[]): {
  rings: readonly string[]; finger?: { selector: string; motion: "swipe" | "tap" };
} {
  switch (page) {
    case "talk": return { rings: [TALK_WINDOW, TALK_TOOLS], finger: { selector: TALK_WINDOW, motion: "tap" } };
    case "cards": return { rings: [CARD, '[data-testid="journey-context"]', ".hud-wallet .travel-budget"], finger: { selector: CARD, motion: "swipe" } };
    case "tools": return { rings: toolSelectors };
  }
}

/** A page's heading. */
export function playGuideTitle(page: PlayGuidePage): string {
  switch (page) {
    case "talk": return t("会話を読む");
    case "cards": return t("行き先を選ぶ");
    case "tools": return t("旅の道具");
  }
}

/**
 * A tool a page names with its mark, ringed where it is on screen (`selector`, when it has one of its own). One `whenShown`
 * is named only while it is on screen (「服」 comes with a second outfit, 「地図」 with free time's row); the others are
 * named even before they show (「所持品」 comes with the first item).
 */
export type PlayGuideTool = {
  id: "hide" | "log" | "fast" | "note" | "records" | "saveLoad" | "outfits" | "items" | "map" | "menu";
  icon: IconName; nameJa: string; lineJa: string; selector?: string; whenShown?: boolean;
};

/** A page's lines: the cards' (a row is swiped and flicked up, a list is pressed; then what going costs) and the talk's. */
export function playGuideLines(page: PlayGuidePage, cards: PlayGuideCards): string[] {
  switch (page) {
    case "talk": return [t("画面のどこを押しても、台詞が進みます。")];
    case "cards": return [
      ...(cards === "row"
        ? [t("札を横に払うと行き先が変わり、上へはじくと出発します。"), t("行き方は、札の下で選べます。")]
        : [t("行き先を押すと、その下に行き方と「行く」が出ます。")]),
      t("移動や観光で時刻が進み、旅行予算が減ります。21:00でその日は終わりです。"),
    ];
    case "tools": return [];
  }
}

/** The talk's tools under its window, left to right (DialogueControls). */
export function playGuideTalkTools(): PlayGuideTool[] {
  return [
    { id: "hide", icon: "eye-off", nameJa: t("隠す"), lineJa: t("窓を隠して、場面の絵を見られます。") },
    { id: "log", icon: "log", nameJa: t("ログ"), lineJa: t("読んだ台詞を見返せます。") },
    { id: "fast", icon: "fast", nameJa: t("高速送り"), lineJa: t("読んだことのある台詞を速く送ります。") },
  ];
}

/**
 * The header's tools, in its order: 「ノート」 (when the journey has one; `noteLabel`, its name there), 「旅の記録」 (its SNS
 * where the journey has one), 「セーブ・ロード」, 「服」, 「所持品」, free time's 「地図」 and 「メニュー」.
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
