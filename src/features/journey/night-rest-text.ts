import type { NightAction } from "../../domain/day-end";
import { t } from "../../i18n";

/** The line of the day's end card (NightRest): the game has rested at the hotel by itself at 21:00 (no night action open). */
export const DAY_END_REST_JA = t("夜も更けたので、ホテルで休みました。");
/** The night screen's line (NightScreen): free time at 21:00 or later with night actions open. */
export const NIGHT_SCREEN_JA = t("夜も更けました。");
/** The night screen's line once its 「休む」 has slept (it fades to the morning). */
export const NIGHT_RESTED_JA = t("ホテルで休みました。");
/** The night screen's rest. */
export const NIGHT_REST_BUTTON_JA = t("休む");

/** A night action's button on the night screen (the same flow as its control in free time). */
export function nightActionLabelJa(action: NightAction, about: { nextCityNameJa?: string }): string {
  switch (action) {
    case "read_epilogue": return t("エピローグを読む");
    case "depart": return t("{city}へ出発", { city: about.nextCityNameJa ?? t("次の街") });
    case "book_tour": return t("ツアーを見る");
    case "cancel_tour": return t("ツアーの予約を取り消す");
  }
}
