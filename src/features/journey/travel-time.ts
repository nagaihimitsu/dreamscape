import type { TravelEvent } from "../../content/travel-schemas";

/**
 * A way's time as every screen writes it (2026-11-29: one way): an estimate, so always 「約12分」, after the way's name
 * with a space (「地下鉄 約12分」「徒歩 約5分」). A visit's own length (「60分」) and a wait (「30分待つ」) are not estimates.
 */
export const aboutMinutes = (minutes: number) => `約${minutes}分`;
export const wayMinutes = (way: string, minutes: number) => `${way} ${aboutMinutes(minutes)}`;

/** A clock time as every screen writes it (2026-11-29: one way): the hour without a leading zero, 「9:05」「21:00」. */
export const formatTravelTime = (minute: number) => `${Math.floor(minute / 60)}:${String(minute % 60).padStart(2, "0")}`;

export function formatEndingWindows(windows: NonNullable<TravelEvent["endWindows"]>): string {
  return windows.length === 1 && windows[0].start === 0
    ? `${formatTravelTime(windows[0].end)}まで`
    : windows.map((window) => `${formatTravelTime(window.start)}〜${formatTravelTime(window.end)}`).join("・");
}
