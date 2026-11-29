import { useEffect, useState, type ReactNode } from "react";

// The game (GameApp, the shared content and the rules) and the play's screens (a date, a quiz, a guide, free time, an
// encounter, an epilogue) are files of their own, so the title page's first files stay small (2026-11-29: the title read
// about 2.4 MB before it showed). A save's game shows once the game, its screens and the journey's part are all in
// (JourneyContentGate); a title without a save needs the game only, and fetches the screens and the part once it is on
// screen (2026-11-30: on a slow line they shared it with the files the title needs). No screen ever waits on screen for
// its file: a journey starts once they are in (GameApp journeyReady).
type GameFiles = {
  GameApp: typeof import("./GameApp").GameApp;
  content: Pick<typeof import("../content"), "loadJourneyContent" | "journeyContentLoaded">;
};
type ScreenFiles = {
  RomanceScene: typeof import("../features/romance/RomanceScene").RomanceScene;
  BattleScreen: typeof import("../features/battle/BattleScreen").BattleScreen;
  TourismScreen: typeof import("../features/tourism/TourismScreen").TourismScreen;
  FreeTimeHub: typeof import("../features/journey/FreeTimeHub").FreeTimeHub;
  EncounterScreen: typeof import("../features/journey/EncounterScreen").EncounterScreen;
  EpilogueScreen: typeof import("../features/journey/EpilogueScreen").EpilogueScreen;
};
export type PlayScreens = GameFiles & ScreenFiles;

/** Loads files once into `slot` (a failed load is tried again on the next call). */
function once<T>(load: () => Promise<T>) {
  let value: T | undefined;
  let pending: Promise<T> | undefined;
  return {
    get: () => value,
    load: (): Promise<T> => {
      if (value) return Promise.resolve(value);
      pending ??= load().then((loaded) => (value = loaded)).catch((error: unknown) => { pending = undefined; throw error; });
      return pending;
    },
  };
}
const game = once(() => Promise.all([import("./GameApp"), import("../content")]).then(([app, content]): GameFiles => ({
  GameApp: app.GameApp, content: { loadJourneyContent: content.loadJourneyContent, journeyContentLoaded: content.journeyContentLoaded },
})));
const screens = once(() => Promise.all([
  import("../features/romance/RomanceScene"), import("../features/battle/BattleScreen"), import("../features/tourism/TourismScreen"),
  import("../features/journey/FreeTimeHub"), import("../features/journey/EncounterScreen"), import("../features/journey/EpilogueScreen"),
]).then(([romance, battle, tourism, freeTime, encounter, epilogue]): ScreenFiles => ({
  RomanceScene: romance.RomanceScene, BattleScreen: battle.BattleScreen, TourismScreen: tourism.TourismScreen,
  FreeTimeHub: freeTime.FreeTimeHub, EncounterScreen: encounter.EncounterScreen, EpilogueScreen: epilogue.EpilogueScreen,
})));

/** Loads the game's files (a title without a save shows with them). */
export const loadGame = (): Promise<GameFiles> => game.load();
export const gameLoaded = (): boolean => !!game.get();
/** The loaded game: only after loadGame has resolved. */
export function gameFiles(): GameFiles {
  const loaded = game.get();
  if (!loaded) throw new Error("The game is not loaded yet.");
  return loaded;
}

/** Loads the game's files and the play screens' (a save's game, a journey started). */
export const loadPlayScreens = (): Promise<PlayScreens> => Promise.all([game.load(), screens.load()]).then(([files, views]) => ({ ...files, ...views }));
export const playScreensLoaded = (): boolean => !!game.get() && !!screens.get();
/** The loaded play screens: only after loadPlayScreens has resolved (JourneyContentGate, PlayScreensGate). */
export function playScreens(): PlayScreens {
  if (!playScreensLoaded()) throw new Error("The play screens are not loaded yet.");
  return { ...game.get()!, ...screens.get()! };
}

const notYet = () => null;
/**
 * The screens for GameApp's render: the loaded ones, or, before they are in, ones that draw nothing. A game exists only
 * once they are in (a save waits for them, a new journey starts once they are), and only a game draws a screen.
 */
export function screenViews(): ScreenFiles {
  return screens.get() ?? {
    RomanceScene: notYet, BattleScreen: notYet, TourismScreen: notYet, FreeTimeHub: notYet, EncounterScreen: notYet, EpilogueScreen: notYet,
  } as unknown as ScreenFiles;
}

/** Whether `loaded` files are in: false until `load` resolves (a failed load stays false). */
function useLoaded(loaded: () => boolean, load: () => Promise<unknown>): boolean {
  const [ready, setReady] = useState(loaded);
  useEffect(() => {
    if (ready) return;
    let current = true;
    load().then(() => { if (current) setReady(true); }, () => undefined);
    return () => { current = false; };
  }, [ready, load]);
  return ready;
}
/** Whether the game's files are in. */
export const useGameReady = (): boolean => useLoaded(gameLoaded, loadGame);
/** Whether the game's and the play screens' files are in. */
export const usePlayScreensReady = (): boolean => useLoaded(playScreensLoaded, loadPlayScreens);

/** For a game shown without JourneyContentGate (a Debug session): what `children` renders, once the files are loaded. */
export function PlayScreensGate({ children }: { children: (screens: PlayScreens) => ReactNode }) {
  return usePlayScreensReady() ? children(playScreens()) : null;
}
