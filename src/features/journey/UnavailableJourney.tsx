import type { Journey } from "../../content/journey-catalog";
import { JourneySelection, type SelectorFocus } from "./JourneySelection";
import { t } from "../../i18n";

/** A journey not out yet (status preparing): it only says so (2026-11-29: no names stored ahead). */
export function UnavailableJourney({ journey, onSwitchJourney, selectorFocus }: { journey: Journey; onSwitchJourney: (id: string) => void; selectorFocus?: SelectorFocus }) {
  return <div className="app-shell">
    <header className="masthead">
      <a href="#main" className="brand">Dreamscape<span>{t("旅の余白")}</span></a>
      <span className="edition">{t("準備中")}</span>
    </header>
    <main id="main">
      <section className="paper intro journey-preparation">
        <p className="eyebrow">{t("旅のはじまり")}</p>
        <JourneySelection value={journey.id} onChange={onSwitchJourney} {...selectorFocus} />
        <h1>{journey.nameJa}</h1>
        <p className="lead">{journey.cities.map((city) => city.nameJa).join(" → ")}</p>
        <p role="status">{t("この旅行編は制作中です。")}<br />{t("公開をお待ちください。")}</p>
      </section>
    </main>
  </div>;
}
