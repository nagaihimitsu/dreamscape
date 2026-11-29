import type { TravelEvent } from "../../content/travel-schemas";

/** A clock time as every screen writes it (2026-11-29: one way): the hour without a leading zero, 「9:05」「21:00」. */
export const formatTravelTime = (minute: number) => `${Math.floor(minute / 60)}:${String(minute % 60).padStart(2, "0")}`;

export function formatEndingWindows(windows: NonNullable<TravelEvent["endWindows"]>): string {
  return windows.length === 1 && windows[0].start === 0
    ? `${formatTravelTime(windows[0].end)}まで`
    : windows.map((window) => `${formatTravelTime(window.start)}〜${formatTravelTime(window.end)}`).join("・");
}
