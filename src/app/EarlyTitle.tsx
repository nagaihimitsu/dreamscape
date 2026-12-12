import { useEffect, useRef, useState, type FormEvent } from "react";
import { useGameMotionSetting } from "../components/reduced-motion";
import { usePresentationSettings } from "../components/usePresentationSettings";
import { getJourney } from "../content/journeys";
import { DEFAULT_DIFFICULTY, type Difficulty } from "../domain/difficulty-levels";
import { JourneySelection, type SelectorFocus } from "../features/journey/JourneySelection";
import { titleArtTint } from "../features/journey/time-of-day";
import { useNameReading } from "../features/journey/useNameReading";
import type { StorageLike } from "../persistence/keys";
import { TitleScreen } from "./TitleScreen";

import { t } from "../i18n";
/** What the title shown before the game (EarlyTitle) hands to the game's own title: its fields and a press waiting. */
export type TitleDraft = {
  player: string; heroine: string; difficulty: Difficulty;
  /** 「操作の案内を見る」 as checked. */
  guide: boolean;
  /** The reading captured for the player's name as typed (useNameReading.ts), carried on with it. */
  reading?: string;
  difficultyOpen: boolean;
  /** 「旅をはじめる」 or 「出典・権利の一覧」 pressed before the game was in: the game does it as it comes. */
  request?: "begin" | "credits";
  /** The control that had the keyboard (focusSelector) and a text field's selection: the game's title gives it back. */
  focus?: { selector: string; start?: number | null; end?: number | null };
};

/** How the game's title finds the control that had the keyboard in this one (the same title, so the same controls). */
function focusSelector(element: Element | null): string | undefined {
  if (!element) return undefined;
  const name = element.getAttribute("name");
  if (name) return `[name="${name}"]`;
  const testId = element.getAttribute("data-testid");
  if (testId) return `[data-testid="${testId}"]`;
  return [`select[aria-label="${t("旅行編")}"]`, "details.difficulty-fields > summary", "button.credits-entry"].find((selector) => element.matches(selector));
}

/**
 * The title of a journey without a save, shown before the game's files are in (2026-11-30: on a slow phone the title
 * waited about 4 s for them after the first screen). The same title (TitleScreen.tsx) with what needs no game: the
 * journey's choice, the names, the difficulty, 「操作の案内を見る」 and the start. Once `ready`, it hands what was entered to the game's title
 * (GameApp `initialTitle`), which replaces it with the keyboard on the same control (a text field's caret where it was);
 * a name being composed in its IME waits for the composition's end, and a press under way for its release. 「旅をはじめる」 says 「読み込み中…」 on its button until the game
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
  const [guide, setGuide] = useState(false);
  const [request, setRequest] = useState<TitleDraft["request"]>();
  const reading = useNameReading();
  const settings = usePresentationSettings(storage);
  // 「演出を短縮する」 reduces motion on the whole page (the root's .reduce-motion), as the system's setting does.
  useGameMotionSetting(settings.value.reduceMotion);
  const [tint] = useState(() => titleArtTint(new Date().getHours()));
  const main = useRef<HTMLElement>(null);
  // A name being composed (its IME) waits for its end, and a press under way (a finger down) for its release: the game's
  // title takes over between them, never under a keystroke or a tap (the button pressed would be another by its release).
  const composing = useRef(false);
  const pressing = useRef(false);
  const [, setWaits] = useState(0);
  const waitOver = () => setWaits((count) => count + 1);
  // The release anywhere (a finger can leave the title before it lifts); after its click, so a press is counted first.
  useEffect(() => {
    const released = () => {
      if (!pressing.current) return;
      pressing.current = false;
      window.setTimeout(waitOver);
    };
    window.addEventListener("pointerup", released);
    window.addEventListener("pointercancel", released);
    return () => {
      window.removeEventListener("pointerup", released);
      window.removeEventListener("pointercancel", released);
    };
  }, []);
  useEffect(() => {
    if (!ready || composing.current || pressing.current) return;
    const shell = main.current;
    const focused = document.activeElement;
    const inside = !!shell && !!focused && focused !== shell && shell.contains(focused);
    const field = inside && focused instanceof HTMLInputElement ? focused : null;
    const selector = inside ? focusSelector(focused) : undefined;
    onHandOver({
      player, heroine, difficulty, guide, reading: reading.read(player.trim()), request,
      difficultyOpen: !!shell?.querySelector<HTMLDetailsElement>("details.difficulty-fields")?.open,
      ...(selector ? { focus: { selector, start: field?.selectionStart, end: field?.selectionEnd } } : {}),
    });
  });
  function begin(event: FormEvent) {
    event.preventDefault();
    setRequest("begin");
  }
  const journey = getJourney(journeyId);
  return <div className="app-shell">
    <header className="masthead">
      <a href="#main" className="brand">
        Dreamscape<span>{t("旅の余白")}</span>
      </a>
      <span className="edition" data-testid="journey-edition">{t("{city}の旅", { city: journey?.cities[0].nameJa ?? "" })}</span>
    </header>
    <main id="main" ref={main} tabIndex={-1} onCompositionStart={() => { composing.current = true; }}
      onCompositionEnd={() => { composing.current = false; waitOver(); }}
      onPointerDown={() => { pressing.current = true; }}>
      <TitleScreen art={{ artwork: journey?.titleArt, tint }} problem={null}
        journeyChoice={<JourneySelection value={journeyId} onChange={onSwitchJourney} restoreFocus={selectorFocus.restoreFocus}
          onFocusRestored={selectorFocus.onFocusRestored} />}
        start={{ action: request === "begin" ? "disabled" : "shown", waiting: request === "begin", player, heroine,
          onPlayer: setPlayer, onHeroine: setHeroine, playerRef: reading.ref, difficulty, onDifficulty: setDifficulty, journeyId,
          guide, onGuide: setGuide, onBegin: begin }}
        autoSave={settings.value.autoSave} onCredits={() => setRequest((pressed) => pressed ?? "credits")} />
    </main>
    <footer>
      Dreamscape <span>·</span> {t("旅の余白に、ふたりの物語。")}
    </footer>
  </div>;
}
