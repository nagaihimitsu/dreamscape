import { useEffect, useRef, useState, type FormEvent } from "react";
import { usePresentationSettings } from "../components/usePresentationSettings";
import { getJourney } from "../content/journeys";
import { DEFAULT_DIFFICULTY, type Difficulty } from "../domain/difficulty-levels";
import { JourneySelection, type SelectorFocus } from "../features/journey/JourneySelection";
import { titleArtTint } from "../features/journey/time-of-day";
import { useNameReading } from "../features/journey/useNameReading";
import type { StorageLike } from "../persistence/keys";
import { TitleScreen } from "./TitleScreen";

/** What the title shown before the game (EarlyTitle) hands to the game's own title: its fields and a press waiting. */
export type TitleDraft = {
  player: string; heroine: string; difficulty: Difficulty;
  /** The reading captured for the player's name as typed (useNameReading.ts), carried on with it. */
  reading?: string;
  difficultyOpen: boolean;
  /** 「旅をはじめる」 or 「出典・権利の一覧」 pressed before the game was in: the game does it as it comes. */
  request?: "begin" | "credits";
};

/**
 * The title of a journey without a save, shown before the game's files are in (2026-11-30: on a slow phone the title
 * waited about 4 s for them after the first screen). The same title (TitleScreen.tsx) with what needs no game: the
 * journey's choice, the names, the difficulty and the start. Once `ready`, it hands what was entered to the game's title
 * (GameApp `initialTitle`), which replaces it; while the keyboard is in one of its fields or buttons it waits (a name being
 * typed is not cut, nor its IME), unless a press waits. 「旅をはじめる」 says 「読み込み中…」 on its button until the game
 * begins the journey; 「出典・権利の一覧」 opens as the game comes. The way into 「オフラインで遊ぶ」 comes with the game, and so
 * would the save slots (it shows only for a journey with no save in any slot).
 */
export function EarlyTitle({ journeyId, storage, ready, selectorFocus, onSwitchJourney, onHandOver }: {
  journeyId: string; storage: StorageLike; ready: boolean; selectorFocus: SelectorFocus;
  onSwitchJourney: (id: string) => void; onHandOver: (draft: TitleDraft) => void;
}) {
  const [player, setPlayer] = useState("");
  const [heroine, setHeroine] = useState("");
  const [difficulty, setDifficulty] = useState<Difficulty>(DEFAULT_DIFFICULTY);
  const [request, setRequest] = useState<TitleDraft["request"]>();
  const reading = useNameReading();
  const settings = usePresentationSettings(storage);
  const [tint] = useState(() => titleArtTint(new Date().getHours()));
  const main = useRef<HTMLElement>(null);
  // A field or button left (focusout): look again once the next one has the focus.
  const [, setFocusMoves] = useState(0);
  useEffect(() => {
    if (!ready) return;
    const shell = main.current;
    const focused = document.activeElement;
    if (!request && shell && focused && focused !== shell && shell.contains(focused)) return;
    onHandOver({
      player, heroine, difficulty, reading: reading.read(player.trim()), request,
      difficultyOpen: !!shell?.querySelector<HTMLDetailsElement>("details.difficulty-fields")?.open,
    });
  });
  function begin(event: FormEvent) {
    event.preventDefault();
    setRequest("begin");
  }
  const journey = getJourney(journeyId);
  return <div className={`app-shell${settings.value.reduceMotion ? " reduce-motion" : ""}`}>
    <header className="masthead">
      <a href="#main" className="brand">
        Dreamscape<span>旅の余白</span>
      </a>
      <span className="edition" data-testid="journey-edition">{journey?.cities[0].nameJa}の旅</span>
    </header>
    <main id="main" ref={main} tabIndex={-1} onBlur={() => window.setTimeout(() => setFocusMoves((count) => count + 1))}>
      <TitleScreen art={{ artwork: journey?.titleArt, tint }} problem={null}
        journeyChoice={<JourneySelection value={journeyId} onChange={onSwitchJourney} restoreFocus={selectorFocus.restoreFocus}
          onFocusRestored={selectorFocus.onFocusRestored} />}
        start={{ action: request === "begin" ? "disabled" : "shown", waiting: request === "begin", player, heroine,
          onPlayer: setPlayer, onHeroine: setHeroine, playerRef: reading.ref, difficulty, onDifficulty: setDifficulty, journeyId,
          onBegin: begin }}
        autoSave={settings.value.autoSave} onCredits={() => setRequest((pressed) => pressed ?? "credits")} />
    </main>
    <footer>
      Dreamscape <span>·</span> 旅の余白に、ふたりの物語。
    </footer>
  </div>;
}
