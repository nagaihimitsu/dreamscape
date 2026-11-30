import { useCallback, useEffect, useMemo, useRef, useState, type ReactNode } from "react";
import { defaultJourneyId, firstJourneyId, getJourney, journeys } from "../content/journeys";
import { SAVE_SLOTS, journeyStorage, type SaveSlot } from "../persistence/journey-storage";
import { SAVE_KEY } from "../persistence/keys";
import { readLastSlot, rememberSlot } from "./last-slot";
import { readLastJourney, readRecentJourneys, rememberJourney, titleJourneyId } from "./last-journey";
import { readKeptJourneys } from "../offline/kept-journeys";
import { useJourneyLock } from "../persistence/useJourneyLock";
import { journeyLockNotice, needsJourneyLock, type JourneyLockNotice } from "../persistence/journey-lock";
import { focusIsLost, focusQuietly } from "../components/scene-focus";
import { UnavailableJourney } from "../features/journey/UnavailableJourney";
import { JourneySelection, type SelectorFocus } from "../features/journey/JourneySelection";
import { holdTaps } from "../components/tap-hold";
import { loadGame, loadPlayScreens, PlayScreensGate } from "./play-screens";
import { JourneyContentGate } from "./JourneyContentGate";
import { browserKeyedStorage, browserStorage, type AppProps} from "./app-storage";

import { t } from "../i18n";
export default function App(props: AppProps = {}) {
  const baseStorage = props.storage ?? browserStorage;
  // The title opens the journey last opened on this device; without a network on a device that keeps journeys for
  // 「オフラインで遊ぶ」, a kept one (last-journey.ts titleJourneyId; the choice is not remembered). Debug (isolated
  // storage, its own scene) neither reads nor writes that preference.
  const [journeyId, setJourneyId] = useState(() => props.debug ? defaultJourneyId : titleJourneyId({
    remembered: readLastJourney(baseStorage), recent: readRecentJourneys(baseStorage), kept: readKeptJourneys(baseStorage),
    online: typeof navigator === "undefined" || navigator.onLine !== false,
  }, journeys, firstJourneyId));
  // A switch rebuilds the screen (key={journeyId}); the new screen's journey
  // selector takes the keyboard focus back (see JourneySelection). The other
  // journey's screen, perhaps its saved story scene, appears under the finger:
  // the second tap of a double tap on 「切り替える」 must not press or read it
  // (tap-hold.ts; the new GameApp starts with that scene, so it sees no start).
  const [restoreSelectorFocus, setRestoreSelectorFocus] = useState(false);
  // The save slot played (save-slots.ts): the one this device played last in the journey, read again on a switch.
  const [saveSlot, setSaveSlot] = useState<SaveSlot>(() => readLastSlot(baseStorage, journeyId));
  // What the title shown before the game took (JourneyContentGate's `initialTitle`: names, a press waiting) is for the
  // game opened as the page opened: a switch of slot builds a new GameApp, which must not take it again (a 「旅をはじめる」
  // pressed then would start a new journey over the other slot's save). A switch of journey starts the gate, and its
  // draft, again.
  const [titleTaken, setTitleTaken] = useState(false);
  const switchJourney = useCallback((id: string) => {
    holdTaps();
    setRestoreSelectorFocus(true);
    setJourneyId(id);
    setSaveSlot(readLastSlot(baseStorage, id));
    if (!props.debug) rememberJourney(baseStorage, getJourney(id));
  }, [props.debug, baseStorage]);
  // Another slot of the same journey: the game's screen is rebuilt on it (key below), as a journey switch rebuilds it.
  const switchSlot = useCallback((slot: SaveSlot) => {
    holdTaps();
    setTitleTaken(true);
    setSaveSlot(slot);
    rememberSlot(baseStorage, journeyId, slot);
  }, [baseStorage, journeyId]);
  const selectorFocusRestored = useCallback(() => setRestoreSelectorFocus(false), []);
  const selectorFocus: SelectorFocus = { restoreFocus: restoreSelectorFocus, onFocusRestored: selectorFocusRestored };
  const scopedStorage = useMemo(() => journeyStorage(baseStorage, journeyId, saveSlot), [baseStorage, journeyId, saveSlot]);
  const [lockAttempt, setLockAttempt] = useState(0);
  // 「もう一度試す」 rebuilds the screen like a switch: the selector keeps the focus
  // while the lock is checked again, and the new screen takes it at the end;
  // taps are held as for a switch.
  const retryLock = useCallback(() => {
    holdTaps();
    setRestoreSelectorFocus(true);
    setLockAttempt((value) => value + 1);
  }, []);
  const journey = getJourney(journeyId);
  const lockStatus = useJourneyLock(journeyId, scopedStorage, lockAttempt, needsJourneyLock(journey, !!props.debug));
  // A playable journey's game starts loading at once, while the lock is checked (JourneyContentGate waits for it): for a
  // slot with a save, with its screens and its content; for one without, the game only (its title fetches the rest).
  const playable = !props.debug && journey?.status === "available";
  const slotHasSave = hasSave(scopedStorage);
  useEffect(() => {
    if (!playable) return;
    if (slotHasSave) loadPlayScreens().then((screens) => screens.content.loadJourneyContent(journeyId)).catch(() => undefined);
    else loadGame().catch(() => undefined);
  }, [playable, journeyId, slotHasSave]);
  // Debug supplies an isolated, pre-populated game; do not alter its storage.
  if (props.debug) return <PlayScreensGate>{({ GameApp }) => <GameApp {...props} />}</PlayScreensGate>;
  const lockNotice = journeyLockNotice(lockStatus);
  if (lockNotice) return <JourneyLockScreen journeyName={journey?.nameJa ?? t("旅行編")} notice={lockNotice} onRetry={retryLock}
    selector={<JourneySelection value={journeyId} onChange={switchJourney} restoreFocus={restoreSelectorFocus}
      onFocusRestored={lockStatus === "loading" ? undefined : selectorFocusRestored} />} />;
  if (journey?.status === "preparing") return <UnavailableJourney journey={journey} onSwitchJourney={switchJourney} selectorFocus={selectorFocus} />;
  // 「古い保存データの整理」 reads the browser's own storage; a page given another storage has none.
  const oldDataStorage = props.storage ? undefined : browserKeyedStorage;
  return <JourneyContentGate key={journeyId} journeyId={journeyId} hasSave={slotHasSave}
    earlyTitle={SAVE_SLOTS.every((slot) => !hasSave(journeyStorage(baseStorage, journeyId, slot)))} storage={scopedStorage} onSwitchJourney={switchJourney}
    selectorFocus={selectorFocus}>
    {({ GameApp }, journeyReady, initialTitle) => <GameApp key={saveSlot} {...props} storage={scopedStorage} journeyId={journeyId}
      journeyReady={journeyReady} initialTitle={titleTaken ? undefined : initialTitle} onSwitchJourney={switchJourney}
      selectorFocus={selectorFocus} oldDataStorage={oldDataStorage} saves={{ journeyId, slot: saveSlot, base: baseStorage, onSwitch: switchSlot }} />}
  </JourneyContentGate>;
}

/** Whether the slot holds anything to open (a save to check against its journey's content); unreadable storage counts. */
function hasSave(storage: Pick<Storage, "getItem">): boolean {
  try {
    return storage.getItem(SAVE_KEY) !== null;
  } catch {
    return true;
  }
}

/**
 * The journey cannot open here (journey-lock.ts): it is being checked, another tab has it, or
 * the browser cannot protect its save. Once the answer stays (not while checking), the heading
 * takes a lost focus (UI redesign §3.7 K; a page opened on this screen leaves it on the body):
 * one Tab then reaches 「もう一度試す」. A switch or 「もう一度試す」 keeps it on the journey selector.
 */
function JourneyLockScreen({ journeyName, notice, selector, onRetry }: {
  journeyName: string; notice: JourneyLockNotice; selector: ReactNode; onRetry: () => void;
}) {
  const heading = useRef<HTMLHeadingElement>(null);
  const settled = notice.role === "alert";
  useEffect(() => {
    if (settled && heading.current && focusIsLost(null)) focusQuietly(heading.current);
  }, [settled]);
  return <div className="app-shell"><main id="main"><section className="paper intro">
    {selector}
    <h1 ref={heading} tabIndex={-1}>{journeyName}</h1>
    <p role={notice.role}>{notice.message}</p>
    {notice.retry && <button type="button" className="secondary" onClick={onRetry}>{t("もう一度試す")}</button>}
  </section></main></div>;
}
