import React from "react";
import ReactDOM from "react-dom/client";
import App from "./app/App";
import { browserStorage } from "./app/app-storage";
import { readDebugMode } from "./app/debug-mode";
import { registerServiceWorker } from "./app/service-worker";
import { watchReducedMotion } from "./components/reduced-motion";
import "./app/styles.css";
import { language, t } from "./i18n";

// Debug's 「場面の確認」 (?debug, launch URLs) and the asset preview (?character-preview)
// run on their own page and never mount beside a normal game. They are loaded only
// when opened: lazy chunks the title page does not load (scripts/check-dist.ts). They open any
// journey's scenes, so every journey's content is loaded first (a production build loads a journey's
// part only when it opens; src/content/index.ts).
const loadAllJourneyContent = () => import("./content").then((content) => content.loadAllJourneyContent());
const CharacterPreview = React.lazy(() => loadAllJourneyContent().then(() => import("./dev/CharacterPreview")));
const DebugMode = React.lazy(() => loadAllJourneyContent().then(() => import("./dev/DebugMode")));
// The development server always offers Debug; a production build only on a device whose
// Debug mode is on (≡メニュー → ゲームの設定, password 「adminmode」, src/app/debug-mode.ts). With it off,
// ?debug… and ?character-preview open the normal title.
const debugAllowed = import.meta.env.DEV || readDebugMode(browserStorage);
const query = new URLSearchParams(window.location.search);
const showDebug = debugAllowed && query.has("debug");
const showCharacterPreview = debugAllowed && query.has("character-preview");
// Later visits read the game's files from the browser (production builds only; src/app/service-worker.ts). On the
// game's own page, a device that keeps a journey for 「オフラインで遊ぶ」 also looks for a newer build of it.
// No picture is ever dragged out of the game (2026-11-29: one rule for every picture, instead of each one's
// draggable={false}): a drag on a photo moves its card or turns the page; styles.css's img rule does the same in Safari.
// The page's language is the one played (src/i18n): screen readers and the fonts' line breaking follow it.
document.documentElement.lang = language;
// Reduced motion is one state, the page's root's `.reduce-motion` (src/components/reduced-motion.ts; 2026-12-13): on from
// the start when the system's setting is, before any screen comes, on every page (the game, Debug, the asset preview).
watchReducedMotion();
document.addEventListener("dragstart", (event) => {
  if (event.target instanceof HTMLImageElement) event.preventDefault();
});
if (import.meta.env.PROD) registerServiceWorker({ offline: !showDebug && !showCharacterPreview });
ReactDOM.createRoot(document.getElementById("root")!).render(
  <React.StrictMode>
    {showDebug ? (
      <React.Suspense fallback={<p>{t("読み込み中…")}</p>}>
        <DebugMode />
      </React.Suspense>
    ) : showCharacterPreview ? (
      <React.Suspense fallback={<p>{t("読み込み中…")}</p>}>
        <CharacterPreview />
      </React.Suspense>
    ) : (
      <App />
    )}
  </React.StrictMode>,
);
