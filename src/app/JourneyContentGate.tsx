import { useEffect, useState, type ReactNode } from "react";
import { JourneySelection, type SelectorFocus } from "../features/journey/JourneySelection";
import type { StorageLike } from "../persistence/keys";
import { EarlyTitle, type TitleDraft } from "./EarlyTitle";
import { gameFiles, gameLoaded, loadGame, loadPlayScreens, playScreens, playScreensLoaded, useGameReady, type PlayScreens } from "./play-screens";

/**
 * Shows `children` (the journey's game: its title, or its save as it was) once the play screens' files are in
 * (play-screens.tsx) and, for a slot with a save, the journey's content too (src/content/index.ts loadJourneyContent; a
 * production build loads each journey's part when it opens, the development server has them all; loaded alongside): a
 * save is checked against its journey's content. A slot without one shows its title before the content (2026-11-29: a
 * first visit waited for its journey's part, 2.8 MB for インド・ゴールデントライアングル編) and before the play screens' files
 * (2026-11-30), fetching both once it is on screen, with `journeyReady` false until they are in.
 * Meanwhile the journey selector and a status line, as while App checks the journey's lock (JourneyLockScreen). A part that cannot
 * be loaded (offline, or a newer version replaced it on the server) is said so, with a reload of the page.
 * App keys it by the journey, so a switch starts it again.
 */
export function JourneyContentGate({ journeyId, hasSave, earlyTitle, storage, onSwitchJourney, selectorFocus, children }: {
  journeyId: string; hasSave: boolean; onSwitchJourney: (id: string) => void; selectorFocus: SelectorFocus;
  /** No slot of the journey holds a save: its title may show before the game's files (EarlyTitle). */
  earlyTitle: boolean; storage: StorageLike;
  children: (game: Pick<PlayScreens, "GameApp">, journeyReady: boolean, initialTitle: TitleDraft | undefined) => ReactNode;
}) {
  // "ready": the game, its screens and the journey's part are in.
  const [status, setStatus] = useState<"loading" | "ready" | "failed">(() => playScreensLoaded() && playScreens().content.journeyContentLoaded(journeyId) ? "ready" : "loading");
  const gameReady = useGameReady();
  // A slot with a save fetches everything at once; one without shows its title with the game's files and fetches the
  // screens and the part once the title is on screen (this effect runs after that render).
  const fetchAll = hasSave || gameReady;
  useEffect(() => {
    if (status !== "loading") return;
    let current = true;
    const failed = () => { if (current) setStatus("failed"); };
    if (fetchAll) loadPlayScreens().then((screens) => screens.content.loadJourneyContent(journeyId)).then(() => { if (current) setStatus("ready"); }, failed);
    else loadGame().catch(failed);
    return () => { current = false; };
  }, [journeyId, status, fetchAll]);
  // Before the game's files, the title of a journey without a save shows already (EarlyTitle), as the page opens on it
  // (a switch finds the files in: the game's title at once); what is entered there goes on in the game's title.
  const [early] = useState(() => !gameLoaded());
  const [draft, setDraft] = useState<TitleDraft>();
  if (early && earlyTitle && !hasSave && !draft && status !== "failed")
    return <EarlyTitle journeyId={journeyId} storage={storage} ready={gameReady} selectorFocus={selectorFocus}
      onSwitchJourney={onSwitchJourney} onHandOver={setDraft} />;
  if (status === "ready" || (status === "loading" && gameReady && !hasSave)) return children(gameFiles(), status === "ready", draft);
  return <div className="app-shell"><main id="main"><section className="paper intro">
    <JourneySelection value={journeyId} onChange={onSwitchJourney} restoreFocus={selectorFocus.restoreFocus}
      onFocusRestored={status === "loading" ? undefined : selectorFocus.onFocusRestored} />
    {status === "loading"
      ? <p role="status">読み込み中…</p>
      : <>
        <p role="alert">旅行編のデータを読み込めませんでした。通信を確かめて、ページを読み込み直してください。</p>
        <button type="button" className="secondary" onClick={() => window.location.reload()}>ページを読み込み直す</button>
      </>}
  </section></main></div>;
}
