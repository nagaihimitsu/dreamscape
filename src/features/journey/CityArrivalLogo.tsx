import { useEffect } from "react";
import { playCue } from "../../audio/sound-effects";
import "./city-arrival.css";
import { FitText } from "../../components/FitText";
import { useMotionReduced } from "../../components/reduced-motion";
import { t } from "../../i18n";

/**
 * A short decorative title; completing it only records the presentation boundary. It ends by itself (1.8 s; reduced
 * motion 0.2 s), or with a tap anywhere on it (2026-11-13: the scene's start held the taps a moment before).
 */
export function CityArrivalLogo({ nameJa, reduceMotion, onEnd }: {
  nameJa: string; reduceMotion: boolean; onEnd: () => void;
}) {
  // Its sound as it comes (not when a load brings the arrival back: playCue).
  useEffect(() => playCue("city_arrive"), []);
  const reduced = useMotionReduced(reduceMotion);
  return <div className={`city-arrival-logo${reduced ? " is-reduced" : ""}`} data-testid="arrival-logo"
    onClick={onEnd}
    onAnimationEnd={(event) => { if (event.target === event.currentTarget) onEnd(); }}>
    <div className="city-arrival-mark" role="status" aria-label={t("{city}に到着", { city: nameJa })}>
      <svg viewBox="0 0 180 64" aria-hidden="true"><path pathLength="1" d="M10 58H170M40 58V34Q40 12 62 12H118Q140 12 140 34V58M60 58V36Q60 25 90 8Q120 25 120 36V58M82 58V42Q90 31 98 42V58" /></svg>
      <strong><FitText text={nameJa} /></strong>
      <span className="city-arrival-line" aria-hidden="true" />
    </div>
  </div>;
}
