import { useEffect, useLayoutEffect, useRef } from "react";
import type { GameState } from "../domain/game";
import { getDayEnd } from "../domain/day-end";
import { snsNightCard } from "../features/journey/sns";
import type { useTravelEffects } from "./useTravelEffects";

/**
 * The day's end (docs/02 「一日の終わり」; GameApp): free time at 21:00 or later is not shown. When control comes back to it
 * (after a move, a wait, a scene, a date or a tour, a load, the page's start), getDayEnd says what comes instead: with night
 * actions open or something new on the SNS tonight, the night screen (`nightScreen`); with neither, the game rests by itself
 * through the same action as 「休む」 (its cheapest way home) with its one night visual. Once the night screen has shown
 * tonight (this tab's memory; `forgetNight` after a load), it stays for its 「休む」 when its last action is done, so a night
 * never has two night visuals. A notice not read yet (`notice`, a refused save) stays over the game's own rest.
 */
export function useDayEnd({ game, travelEffectPlaying, restAtDayEnd, notice, setNotice }: {
  game: GameState | null;
  travelEffectPlaying: boolean;
  restAtDayEnd: ReturnType<typeof useTravelEffects>["restAtDayEnd"];
  notice: string;
  setNotice: (text: string) => void;
}) {
  const dayEnd = game ? getDayEnd(game) : null;
  const nightShown = useRef<{ cityId: string; day: number } | null>(null);
  const seen = nightShown.current;
  const nightSeen = !!game && !!seen && seen.cityId === game.currentCityId && seen.day === game.travel.day;
  // Something came on the SNS tonight (2026-11-27): the night screen shows, with its card, even with no night action open.
  const nightSns = game && dayEnd ? snsNightCard(game, { cityId: game.currentCityId, day: game.travel.day }) : null;
  const nightScreen = !!dayEnd && (dayEnd.actions.length > 0 || nightSeen || !!nightSns);
  useEffect(() => {
    if (game && nightScreen) nightShown.current = { cityId: game.currentCityId, day: game.travel.day };
  }, [game, nightScreen]);
  // The game's own rest: before paint, so that late free time is not shown first; after a ride's or a night's art that is still
  // playing (they cover only part of the screen). Once a night: the rest makes it the next morning (or the hotel's scenes), a
  // second call for the same state (StrictMode, a re-render) finds the effect queue busy or the revision moved on
  // (sleepAtHotel), and a refused rest (a failed save) is not tried again for the same state.
  useLayoutEffect(() => {
    if (!game || travelEffectPlaying || !dayEnd || nightScreen) return;
    // A notice not read yet (a refused save) stays: the commit clears it. (A load's or a tour's word is a toast of its own.)
    if (restAtDayEnd(dayEnd.way, game.revision, { by: "game" }) && notice) setNotice(notice);
  }, [game, travelEffectPlaying]);
  const forgetNight = () => { nightShown.current = null; };
  return { dayEnd, nightSns, nightScreen, forgetNight };
}
