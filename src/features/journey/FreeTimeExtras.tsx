import type { GameState } from "../../domain/game";
import { getDepartureCity, getRoundTripCity } from "../../domain/city-travel";
import { departureAfterTour } from "../../domain/tour";
import "./free-time-hub.css";
import { t } from "../../i18n";

/** F21–F22: the city's remaining actions (「{次の都市}へ出発」, a booked tour's hold on the departure), one card. */
export function FreeTimeExtras({ game, nextCityName, onDepart }: {
  game: GameState;
  nextCityName?: string;
  onDepart: () => void;
}) {
  // A booked tour holds the departure (tour stage 2a): the line says what happens once it is over.
  const after = departureAfterTour(game, getDepartureCity(game)?.city.nameJa);
  // A round trip never starts by itself (getPlayerDeparture).
  const afterTour = after && { ...after, automatic: after.automatic && !getRoundTripCity(game) };
  if (!nextCityName && !afterTour) return null;
  return <div className="free-time-extras ds-glass ds-pane is-feathered is-tight">
    {nextCityName && <button type="button" className="secondary is-small" onClick={onDepart}>{t("{city}へ出発", { city: nextCityName })}</button>}
    {afterTour && <p className="free-time-tour-wait" data-testid="tour-departure-wait">
      {afterTour.automatic
        ? t("予約したツアーを終えるか取り消すと、{city}へ出発します。", { city: afterTour.cityNameJa })
        : t("予約したツアーを終えるか取り消すと、{city}へ出発できます。", { city: afterTour.cityNameJa })}</p>}
  </div>;
}

