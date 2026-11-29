import { aboutMinutes, formatTravelTime } from "./travel-time";
import { getCityContent, type Tour, type TourOffer } from "../../content";
import { tourSchedule } from "../../domain/tour";
import { t } from "../../i18n";

/** How the tour card writes a time of the day (9:00, 13:30). */
export const tourClock = formatTravelTime;

/** How long a step takes, as the itinerary says it: minutes up to 2 hours, then hours (「約60分」「約3時間」「約2時間30分」). */
export function tourDuration(minutes: number): string {
  if (minutes < 120) return aboutMinutes(minutes);
  const hours = Math.floor(minutes / 60);
  return minutes % 60 ? t("約{hours}時間{minutes}分", { hours, minutes: minutes % 60 }) : t("約{hours}時間", { hours });
}

/**
 * The tour card's itinerary (tour stage 2a): each step from 09:00 with its time, a visit with 「入場料込み」 when its event charges
 * admission (the tour's price includes it), and where it ends: 「9:00 車でファテープル・シークリーへ（約60分）」 … 「14:00ごろ解散」.
 */
export function tourItinerary(tour: Tour): { lines: string[]; end: string } {
  const { travel } = getCityContent(tour.cityId);
  const schedule = tourSchedule(tour);
  const lines = schedule.map(({ step, start, end }) => {
    if (step.kind === "leg") return t("{time} {label}（{duration}）", { time: tourClock(start), label: step.labelJa, duration: tourDuration(end - start) });
    const event = travel.events.find((item) => item.id === step.eventId);
    const label = step.labelJa ?? event?.titleJa ?? step.eventId;
    const duration = tourDuration(end - start);
    return (event?.admissionCost ?? 0) > 0
      ? t("{time} {label}（{duration}・入場料込み）", { time: tourClock(start), label, duration })
      : t("{time} {label}（{duration}）", { time: tourClock(start), label, duration });
  });
  return { lines, end: t("{time}ごろ解散", { time: tourClock(schedule.at(-1)?.end ?? 0) }) };
}

/** Who sells an offer, as its badge says it: 「Web予約」, 「窓口：ホテルのフロント」, 「紹介：…」. */
export function tourSellerBadge(offer: Pick<TourOffer, "channel" | "sellerJa">): string {
  return offer.channel === "web" ? t("Web予約") : offer.channel === "desk" ? t("窓口：{seller}", { seller: offer.sellerJa }) : t("紹介：{seller}", { seller: offer.sellerJa });
}
