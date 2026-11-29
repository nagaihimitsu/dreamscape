import { useEffect, useState, type ReactNode } from "react";

// The play's screens (a date, a quiz, a guide, free time, an encounter, an epilogue) are files of their own, so the
// title's first files stay small (2026-11-29: the title read about 2.4 MB before it showed). They load together with the
// journey's content (JourneyContentGate) and the game shows once both are in: no screen ever waits on screen for its file.
type PlayScreens = {
  RomanceScene: typeof import("../features/romance/RomanceScene").RomanceScene;
  BattleScreen: typeof import("../features/battle/BattleScreen").BattleScreen;
  TourismScreen: typeof import("../features/tourism/TourismScreen").TourismScreen;
  FreeTimeHub: typeof import("../features/journey/FreeTimeHub").FreeTimeHub;
  EncounterScreen: typeof import("../features/journey/EncounterScreen").EncounterScreen;
  EpilogueScreen: typeof import("../features/journey/EpilogueScreen").EpilogueScreen;
};

let loaded: PlayScreens | undefined;
let loading: Promise<PlayScreens> | undefined;

/** Loads the play screens' files once (a failed load is tried again on the next call). */
export function loadPlayScreens(): Promise<PlayScreens> {
  if (loaded) return Promise.resolve(loaded);
  loading ??= Promise.all([
    import("../features/romance/RomanceScene"), import("../features/battle/BattleScreen"),
    import("../features/tourism/TourismScreen"), import("../features/journey/FreeTimeHub"),
    import("../features/journey/EncounterScreen"), import("../features/journey/EpilogueScreen"),
  ]).then(([romance, battle, tourism, freeTime, encounter, epilogue]) => (loaded = {
    RomanceScene: romance.RomanceScene, BattleScreen: battle.BattleScreen, TourismScreen: tourism.TourismScreen,
    FreeTimeHub: freeTime.FreeTimeHub, EncounterScreen: encounter.EncounterScreen, EpilogueScreen: epilogue.EpilogueScreen,
  })).catch((error: unknown) => { loading = undefined; throw error; });
  return loading;
}

export const playScreensLoaded = (): boolean => !!loaded;

/** The loaded play screens: only after loadPlayScreens has resolved (JourneyContentGate, PlayScreensGate). */
export function playScreens(): PlayScreens {
  if (!loaded) throw new Error("The play screens are not loaded yet.");
  return loaded;
}

/** For a game shown without JourneyContentGate (a Debug session): its children once the play screens are loaded. */
export function PlayScreensGate({ children }: { children: ReactNode }) {
  const [ready, setReady] = useState(playScreensLoaded);
  useEffect(() => {
    if (ready) return;
    let current = true;
    loadPlayScreens().then(() => { if (current) setReady(true); }, () => undefined);
    return () => { current = false; };
  }, [ready]);
  return ready ? children : null;
}
