import { createPortal } from "react-dom";
import { lazy, Suspense, useEffect, useLayoutEffect, useMemo, useRef, useState, type FormEvent, type ReactNode } from "react";
import {
  albumImages,
  balance,
  dates,
  getCityContent,
} from "../content";
import { defaultJourneyId, getJourney, getJourneyForCity, journeys } from "../content/journeys";
import { JourneySelection, type SelectorFocus } from "../features/journey/JourneySelection";
import { waitForTravel } from "../domain/travel-game";
import { rentTransport } from "../domain/transport";
import { bookTour, cancelTourBooking } from "../domain/tour";
import { buyOutfit, wearOutfit, wornCostume } from "../domain/outfits";
import { WornCostumeContext } from "../components/worn-costume";
import { JapaneseTapContext } from "../components/japanese-tap";
import { getPlayerDeparture, isJourneyComplete } from "../domain/city-travel";
import { closeRomanceEnding, enterShop, openOccasion } from "../domain/occasion";
import { resultExitLabel, screenFor } from "../domain/screen";
import {
  advanceDate,
  chooseDate,
  finishDate,
  setNames,
  setEnglishLevel,
} from "../domain/game";
import { useGameSession } from "./useGameSession";
import { titleSaveActions } from "./save-recovery";
import { LazyDialog } from "../components/LazyDialog";
import { offlineTitleHint, offlineTitleStatus } from "./offline-summary";
import type { KeyedStorage } from "../persistence/old-data";
import { CanalScene } from "../components/CanalScene";
import { secureRomanceRoll } from "../random/romance-source";
import { usePresentationSettings } from "../components/usePresentationSettings";
import { useVoiceRate } from "../components/useVoice";
import { usePreloadAhead } from "../media/preload-ahead";
import { effectiveVoiceRate } from "../audio/voice-rate";
import { holdSceneCues, playSe } from "../audio/sound-effects";
import { NotebookCueContext } from "../components/notebook-cue";
import { journeyMusicPlay, useSceneMusic } from "../audio/bgm";
import { sceneMusic, type MusicScreen } from "../audio/scene-music";
import { journeyAmbiencePlay, useSceneAmbience } from "../audio/ambience";
import { sceneAmbience } from "../audio/scene-ambience";
import { useReadLines } from "../components/useReadLines";
import { useMeasuredHeight } from "../components/useMeasuredHeight";
import { MiniGameProvider } from "../minigames/host/MiniGameProvider";
import { useLearning } from "../features/learning/useLearning";
import { ENGLISH_NOTE_SHOWN, NOTE_PAGE_NAMES, NoteDialog, noteName } from "./NoteDialog";
import { useLocalWords } from "../features/learning/useLocalWords";
import { lineFrameOnScreen } from "../features/learning/local-words";
import type { SeenCards } from "../features/journey/photo-cards";
import { nightButtons, NightScreen } from "../features/journey/NightScreen";
import { PhotoShowContext } from "../components/PhotoShow";
import { journeyNumbers } from "../features/journey/journey-numbers";
import { toggleSnsLike } from "../domain/sns";
import { freeTimePhotos, recapPhotos, ScreenCredits } from "../features/journey/PhotoCredits";
import { AlbumPhotoNotice } from "../features/journey/AlbumPhotoNotice";
import { OpeningMovie } from "../features/journey/OpeningMovie";
import { JourneyMemoriesScreen } from "../features/journey/JourneyMemories";
import { loadJourneyMemory, type MemoryLoad } from "../persistence";
import { titleArtTint } from "../features/journey/time-of-day";
import { LineCardsContext } from "../components/LineCards";
import { DEFAULT_DIFFICULTY, difficultyOf, isJapaneseOnly, type Difficulty } from "../domain/difficulty";
import { useNameReading } from "../features/journey/useNameReading";
import { nameOrDefault } from "../domain/player-names";
import { useTravelEffects } from "./useTravelEffects";
import { useJourneyMoments } from "./useJourneyMoments";
import { usePlayGuide } from "./usePlayGuide";
import { useItemShowLeave } from "./useItemShowLeave";
import { JourneyHud } from "./JourneyHud";
import { hudView } from "./hud-view";
import { advanceEncounter, chooseEncounter, answerEncounterQuiz, finishEncounter, proceedFromTourism, continueTourismEncounters, leaveBattleToFreeTime } from "../domain/encounter";
import { chooseCityEpilogue, epilogueChoiceDisplay } from "../domain/epilogue";
import { dateChoiceDisplay, type GameState } from "../domain/game";
import { chooseTourismGuide, guideChoiceDisplay } from "../domain/tourism";
import { shownSceneChoices } from "./scene-choices";
import { advanceCityEpilogue, completeArrivalLogo } from "../domain/epilogue";
import {
  getBattleResultExits,
  getNextEpisode,
  getNextStoryBattle,
} from "../domain/chapter";
import "../features/journey/journey.css";
import {
  advanceTourismGuide,
  discoverClue,
  replayTourismGuide,
} from "../domain/tourism";
import {
  advanceBattle,
  answerBattle,
  pressBattleClaim,
  submitBattleEvidence,
  battleChoiceDisplay,
  chooseBattle,
} from "../domain/battle";

import { browserStorage, type AppProps, type SaveSlots } from "./app-storage";
import { SaveSlotList } from "../features/journey/SaveSlots";
import { SettingsDialog } from "./SettingsDialog";
import { AgainDialog, ConfirmDialog, DepartureDialog } from "./ConfirmDialogs";
import { TitleScreen } from "./TitleScreen";
import type { TitleDraft } from "./EarlyTitle";
import { screenOnShow, storySceneChanged, storySceneOnScreen } from "./story-scene-change";
import { focusSceneHeading } from "../components/scene-focus";
import { holdTaps } from "../components/tap-hold";
import { screenViews } from "./play-screens";
import { DEBUG_PANEL_SLOT, useDebugMode, useDebugShot, useDebugVoiceRate } from "./debug-mode";
import { DebugModeSetting } from "./DebugModeSetting";
import { canReturnToFreeTime, freeTimeReturnState, nextFreeTimeReturn, type FreeTimeReturn } from "./free-time-return";
import { endIntroMovie, introChange, recordIntro, startIntroTiming, type IntroTiming } from "./intro-timing";
import { relationshipChange, type RelationshipChange } from "../domain/relationship-change";
import { RelationshipChangeNote } from "../components/RelationshipChangeNote";
import { sceneConditionTruths } from "../domain/scene-conditions";
import { PAGE_MARGIN_ATTRIBUTE } from "../components/scene-tap";
import { useSettingsEffects } from "./useSettingsEffects";
import { useOfflineEntries } from "./useOfflineEntries";
import { useClueNotices } from "./useClueNotices";
import { useSeenMarks } from "./useSeenMarks";
import { useLineCards } from "./useLineCards";
import { useDayEnd } from "./useDayEnd";
import { useNote } from "./useNote";
import { useSaveLoad } from "./useSaveLoad";
import { RecordsDialogs, useRecords } from "./RecordsDialogs";
import { usePhotoNotice } from "./usePhotoNotice";
import { useMiniGameEnvironment } from "./useMiniGameEnvironment";
import { clueBookOffered, sceneOnScreen } from "./scene-on-screen";
import { encounterScreenView } from "./encounter-view";
import { JourneyStage } from "./JourneyStage";
import { RomanceEnding } from "./RomanceEnding";
import { sceneClueBook } from "./scene-clue-book";
import { SaveLoadDialogs } from "./SaveLoadDialogs";
import { served } from "../components/served";

import { inEnglish, t } from "../i18n";
/** 最初の3分の計測's note (Debug mode only): its own chunk, loaded when ゲームの設定 shows it (scripts/dist-guard.ts). */
const IntroTimingNote = lazy(() => import("./IntroTimingNote"));
/** Debug's 台詞の声の速さ (Debug mode only): its own chunk, loaded when ゲームの設定 shows it (scripts/dist-guard.ts). */
const DebugVoiceRate = lazy(() => import("./DebugVoiceRate"));
/** Debug's 撮影の形 (Debug mode only): its own chunk, loaded when ゲームの設定 shows it (scripts/dist-guard.ts). */
const DebugShotSetting = lazy(() => import("./DebugShotSetting"));
/** Debug's 旅行予算を足す (Debug mode on in normal play only): its own chunk, loaded when ≡メニュー opens it (scripts/dist-guard.ts). */
const DebugBudgetDialog = lazy(() => import("./DebugBudget"));
// Dialogs opened from a button, each its own file, loaded when first opened (the title page and the scenes do not need
// them; LazyDialog shows nothing while one loads and says so if it cannot be loaded). 旅の記録's are in RecordsDialogs.tsx,
// 「古い保存データの整理」 in SaveLoadDialogs.tsx.
const CreditsDialog = lazy(() => import("./CreditsDialog").then((module) => ({ default: module.CreditsDialog })));
const OfflinePlayDialog = lazy(() => import("./OfflinePlayDialog").then((module) => ({ default: module.OfflinePlayDialog })));
const LineEntryDialog = lazy(() => import("../features/journey/LineEntryDialog").then((module) => ({ default: module.LineEntryDialog })));

/** Where a Debug relationship change shows (decision 23): the story scene on screen, else the map or free time until the next action. */
function changeScreenKey(state: GameState): string {
  return storySceneOnScreen(state) ?? `screen:${state.revision}`;
}

export function GameApp({
  storage = browserStorage,
  nextRomanceRoll = secureRomanceRoll,
  debug = false,
  debugPanel,
  debugAccess,
  debugShot,
  journeyId = defaultJourneyId,
  onSwitchJourney,
  selectorFocus,
  oldDataStorage,
  saves,
  journeyReady = true,
  initialTitle,
}: AppProps & { journeyId?: string; onSwitchJourney?: (id: string) => void; selectorFocus?: SelectorFocus; oldDataStorage?: KeyedStorage;
  /** The journey's save slots (save-slots.ts); absent in Debug, which plays isolated storage. */
  saves?: SaveSlots;
  /**
   * Whether the journey's content (its part, src/content/index.ts) is in. A slot without a save shows its title before it
   * (JourneyContentGate): a journey started meanwhile begins once it is in.
   */
  journeyReady?: boolean;
  /** What the title shown before the game (EarlyTitle.tsx) had: its fields, and a press it leaves to the game. */
  initialTitle?: TitleDraft }) {
  // Only Debug (src/dev/DebugMode.tsx) passes `debug`, on the dev server and, with Debug mode on, in production.
  const isDebug = debug;
  const displaySettings = usePresentationSettings(storage);
  // The lines this device has read in this journey (read-skip.ts): 高速送り stops at one not read before. In this storage,
  // so a Debug session keeps its own record in its isolated memory and never reads or writes the normal one.
  const readLines = useReadLines(storage, displaySettings.value.skipUnread);
  // The sounds, the voices, the vibration and reading aloud as ≡メニュー sets them (useSettingsEffects.ts).
  const { readAloudAvailable, readAloud, autoReadAloud, vibrationAvailable } = useSettingsEffects(displaySettings.value);
  // This device's Debug-mode switch (journeyStorage passes its key through unscoped).
  const debugMode = useDebugMode(storage);
  // Debug's 台詞の声の速さ (debug-mode.ts): this device's Debug preference, so read from the device's storage in a
  // Debug session too (whose game lives in memory). The voices play at it while Debug mode is on (always on Debug's
  // page) and at 1× with it off, whatever is stored (voice-rate.ts).
  const voiceRate = useDebugVoiceRate(browserStorage);
  useVoiceRate(effectiveVoiceRate(isDebug || debugMode.on, voiceRate.rate));
  // While Debug mode is on (always in a Debug session), a choice's relationship changes show above
  // its story scene until the scene ends or the next change (relationship-change.ts). Never saved
  // or logged. Read through a ref: a caller may hold an older `commit` (travel timers).
  const showChanges = isDebug || debugMode.on;
  const showChangesRef = useRef(showChanges);
  showChangesRef.current = showChanges;
  const [shownChange, setShownChange] = useState<{ scene: string; change: RelationshipChange } | null>(null);
  const { RomanceScene, BattleScreen, TourismScreen, FreeTimeHub, EncounterScreen, EpilogueScreen } = screenViews();
  useEffect(() => { if (!showChanges) setShownChange(null); }, [showChanges]);

  // The travel art of a then: move (set once useTravelEffects is ready below).
  const playMoveRef = useRef<((previous: GameState, next: GameState) => void) | null>(null);
  // The journey's moments a saved change starts (useJourneyMoments, set once it is ready below).
  const momentsRef = useRef<((previous: GameState, next: GameState) => void) | null>(null);
  // The notices' height under the header (--notices-h): an item card or a large photo starts below them (item-show.css).
  const noticesHeight = useMeasuredHeight("--notices-h");
  // A journey's opening movie (manifest openingMovie) between 「旅をはじめる」 and the new game, with the names it starts with.
  // `again`: 「もう一度この旅を」's start, with the 旅の思い出 its confirmation said it replaces (its raw value; null for none).
  const [opening, setOpening] = useState<{ videoPath: string; player: string; heroine: string; reading?: string; difficulty: Difficulty; again?: { memory: string | null } } | null>(null);
  // 最初の3分の計測 (Debug mode only; intro-timing.ts): from the last 「旅をはじめる」 in this tab, never saved; a load and
  // Debug's return end it.
  const introTiming = useRef<IntroTiming | null>(null);
  // The commit listener reads photos, lineCards and clues, hooks of this render further down: a commit only comes once the
  // render has run (an action, an effect, a timer), and each of their functions only sets their state.
  const session = useGameSession(storage, displaySettings.value.autoSave, (previous, next) => {
    // The player acted: the scene a load brought back is theirs again, and its cues sound (sound-effects.ts).
    holdSceneCues(false);
    playMoveRef.current?.(previous, next);
    momentsRef.current?.(previous, next);
    photos.taken(previous, next);
    lineCards.termsAddedBy(previous, next);
    clues.recorded(previous, next);
    // The action that ended a tour (tour stage 2a) says so in free time, for a moment under the header.
    if (!!previous.tour && !next.tour && next.completedTourIds.length > previous.completedTourIds.length) session.showToast(t("ツアーが終わりました。"));
    if (!showChangesRef.current) return;
    if (introTiming.current) introTiming.current = recordIntro(introTiming.current, performance.now(), introChange(previous, next));
    const change = relationshipChange(previous, next);
    // Above the story scene on screen, or (decision 23) above the map or free time until the next action.
    if (change) setShownChange({ scene: changeScreenKey(next), change });
  });
  const { game, loaded, invalid, notice, setNotice, commit, getCurrent } = session;
  // 「日本語のみ」 (the difficulty's English, 2026-11-19): a quiz shows its Japanese translation only, so nothing of it is read aloud.
  const englishOff = !!game && isJapaneseOnly(game);
  // The background loading (src/media/preload-ahead.ts): after each saved change, the pictures and voices of the lines
  // ahead; on the title, the new journey's arrival; nothing while the opening movie streams.
  usePreloadAhead(game, journeyId, !!opening || !journeyReady);
  // 「オフラインで遊ぶ」 (useOfflineEntries.ts): not in Debug, nor on a page given another storage (a test's).
  const offlineEntries = !isDebug && !!oldDataStorage;
  const offline = useOfflineEntries({ entries: offlineEntries, opening, inGame: !!game, showToast: session.showToast });
  // A game opened on its save (the page's start, a journey switch) shows its scene as it was: the scene's cues (a line's
  // phone, a city's title...) wait for the player's first action, as after 「ロード」 (loadSavedGame).
  useLayoutEffect(() => {
    holdSceneCues(!!getCurrent());
  // Once, as this game opens.
  // eslint-disable-next-line react-hooks/exhaustive-deps
  }, []);
  // Counts the loads (and Debug's returns) that put another game in place: the header makes no sound for what they bring.
  const [replacedGame, setReplacedGame] = useState(0);
  // 「手がかり帳に「…」を記録しました。」 and the notebook's gleam (useClueNotices.ts).
  const clues = useClueNotices(replacedGame);
  // Debug's 「移動画面に戻る（Debug）」 (free-time-return.ts): the last free-time state, in this tab's memory
  // only. Updated after each render, so the first render of another screen reads the free time before it.
  const debugOn = isDebug || debugMode.on;
  // Debug's 撮影の形 (debug-mode.ts useDebugShot): this device's Debug preference (a Debug session passes its page's own, which
  // a launch URL's shot=1 turns on). While it is on with Debug mode, the play screens leave out Debug's marks (`debugMarks`);
  // the relationship changes are still followed, so turning it off shows the scene's last one.
  const ownShot = useDebugShot(browserStorage);
  const shot = debugShot ?? ownShot;
  const debugMarks = debugOn && !shot.on;
  const freeTimeReturn = useRef<FreeTimeReturn | null>(null);
  // The cards free time's row has shown during this play, per city (photo-cards.ts newCardIds): a card it has not is
  // dealt in. In this tab's memory only, emptied by a new game, a load and Debug's return (what they bring is not new).
  const seenCards = useRef<SeenCards>(new Map());
  useEffect(() => {
    freeTimeReturn.current = nextFreeTimeReturn(freeTimeReturn.current, game, journeyId, debugOn);
  }, [game, journeyId, debugOn]);
  const [confirmReturn, setConfirmReturn] = useState(false);
  const [debugBudget, setDebugBudget] = useState(false);
  // The second tap of a double tap that starts or ends a story scene must not press the next
  // screen or read the new scene on (story-scene-change.ts).
  const storyScene = storySceneOnScreen(game);
  const shownStoryScene = useRef(storyScene);
  useLayoutEffect(() => {
    if (storySceneChanged(shownStoryScene.current, storyScene)) holdTaps();
    shownStoryScene.current = storyScene;
  }, [storyScene]);
  const titleActions = titleSaveActions(loaded);
  const learning = useLearning(game, storage, !isDebug);
  // The episode's title card (waiting or on screen) or a ride's or night's art covers the screen (set below, before paint, from
  // useJourneyMoments and useTravelEffects): what the scene under it brings of its own (旅の図鑑's card, a large photo, the
  // notices under the header) waits until it has gone (2026-11-25 user request: nothing shows before the title has shown).
  const [momentCovers, setMomentCovers] = useState(false);
  // The words of the country this device has learned in this journey (local-words.ts): the line on screen teaches its
  // # local_word: words. In this storage, so a Debug session keeps its own record in its isolated memory.
  // The line on screen (its frame): its cards and its photo show while it is.
  const lineFrame = lineFrameOnScreen(game);
  const learnedWords = useLocalWords(storage, lineFrame);
  // What the player has looked at during this play, and the dots of what is new (useSeenMarks.ts).
  const seen = useSeenMarks({ game, learning, learnedWords: learnedWords.learned });
  // The cards and tabs of the line on screen (useLineCards.ts).
  const lineCards = useLineCards({ game, lineFrame, covered: momentCovers, learnedWords, see: seen.see, showToast: session.showToast });
  const { travelToEvent, returnToHotel, restAtDayEnd, playMove, playing: travelEffectPlaying, nightLeaving, nightLeavingClock, riding, nightVisual, effects: travelEffects } = useTravelEffects({
    getCurrent, commit, nextRomanceRoll, reduceMotion: displaySettings.value.reduceMotion,
  });
  playMoveRef.current = playMove;
  // The day's end: the night screen, or the game's own rest (useDayEnd.ts).
  const { dayEnd, nightSns, nightScreen, forgetNight } = useDayEnd({ game, travelEffectPlaying, restAtDayEnd, notice, setNotice });
  // 「ノート」 (useNote.ts): its page, none while it is closed.
  // 手がかり帳 is its page while the scene on screen offers it (2026-11-29).
  const cluesOffered = clueBookOffered(game);
  const note = useNote({ game, journeyId, learning, learnedWords: learnedWords.learned, seen, clues: cluesOffered });
  const [confirmDeparture, setConfirmDeparture] = useState(false);
  const [settings, setSettings] = useState(false);
  // 「セーブ・ロード」 and the ways out of the game it holds (useSaveLoad.ts).
  const saveLoad = useSaveLoad({ session, saves, journeyId, isDebug, oldDataStorage, onSwitchJourney, displaySettings, offlineEntries, loadSavedGame });
  const [creditsOpen, setCreditsOpen] = useState(false);
  // This journey's screen is the end of a switch (or of the lock's 「もう一度試す」):
  // the title's selector has taken the focus back (child effects run first).
  // A resumed game has no selector, so its main area takes the focus instead
  // of leaving it on the page body, unless a scene has already taken it.
  const main = useRef<HTMLElement>(null);
  const restoreSelectorFocus = selectorFocus?.restoreFocus;
  const endSelectorFocus = selectorFocus?.onFocusRestored;
  useEffect(() => {
    if (!endSelectorFocus) return;
    if (restoreSelectorFocus && (!document.activeElement || document.activeElement === document.body))
      main.current?.focus({ preventScroll: true });
    endSelectorFocus();
  }, [restoreSelectorFocus, endSelectorFocus]);
  // 旅の記録 and what opens over it (RecordsDialogs.tsx).
  const records = useRecords(storage);
  // 「もう一度この旅を」's confirmation, with the memory it would replace (read as it opens).
  const [confirmAgain, setConfirmAgain] = useState<MemoryLoad | null>(null);
  // Its difficulty: the finished journey's at first, or another level (2026-11-19 user decision).
  const [againDifficulty, setAgainDifficulty] = useState<Difficulty>(DEFAULT_DIFFICULTY);
  function openAgain() {
    if (game) setAgainDifficulty(difficultyOf(game));
    setConfirmAgain(loadJourneyMemory(storage));
  }
  // 「画面の出典」 (2026-11-20: one item for 写真の出典 and 画像の出典).
  const [screenCreditsOpen, setScreenCreditsOpen] = useState(false);
  const [sceneEpoch, setSceneEpoch] = useState(0);
  const speed = displaySettings.value.dialogueSpeed;
  const setSpeed = (next: number) => displaySettings.update({ dialogueSpeed: next });
  // The title starts with empty fields (the default names are their placeholders); 設定 fills in the current names.
  const [player, setPlayer] = useState(initialTitle?.player ?? game?.playerName ?? "");
  const [heroine, setHeroine] = useState(initialTitle?.heroine ?? game?.heroineName ?? "");
  // The title's difficulty for a new journey (2026-11-19).
  const [difficulty, setDifficulty] = useState<Difficulty>(initialTitle?.difficulty ?? DEFAULT_DIFFICULTY);
  // The title's 「操作の案内を見る」 (2026-11-30): unchecked at first, for whoever wants it.
  const [guideWanted, setGuideWanted] = useState(initialTitle?.guide ?? false);
  // The reading of the player's name, captured as it is typed in the title's and the settings' forms (nothing shows it).
  const titleReading = useNameReading(initialTitle?.reading);
  const settingsReading = useNameReading(game?.playerNameReading);
  const notebookCue = { gleam: clues.gleam, unseen: seen.cluesNew };
  // The title art's colour of the device's time of day (2026-11-13), read once as the title opens (static, never animated).
  const [titleTint] = useState(() => titleArtTint(new Date().getHours()));

  function begin(event?: FormEvent) {
    event?.preventDefault();
    playSe("ui_confirm");
    const playerName = nameOrDefault(player, balance.defaultPlayerName);
    const heroineName = nameOrDefault(heroine, balance.defaultHeroineName);
    const reading = titleReading.read(playerName);
    playGuide.arm(guideWanted);
    // A journey with an opening movie plays it first (not in Debug); the game starts when it ends, so its first scene
    // (the arrival's title, its sounds) is not run under the movie.
    const movie = isDebug ? undefined : getJourney(journeyId)?.openingMovie;
    // Debug mode measures the first minutes from here (with and without the movie).
    introTiming.current = debugOn ? startIntroTiming(performance.now(), !!movie) : null;
    if (movie) setOpening({ videoPath: movie.videoPath, player: playerName, heroine: heroineName, reading, difficulty });
    else startJourney(playerName, heroineName, reading, difficulty);
  }
  function startJourney(playerName: string, heroineName: string, reading: string | undefined, chosen: Difficulty, again?: { memory: string | null }) {
    if (!journeyReady) {
      setWaitingStart({ playerName, heroineName, reading, chosen });
      return;
    }
    freeTimeReturn.current = null;
    seenCards.current = new Map();
    seen.forget();
    moments.restart(false);
    holdSceneCues(false);
    if (!again) session.begin(playerName, heroineName, reading, journeyId, chosen);
    else if (session.beginAgain(journeyId, again.memory, chosen)) {
      // A new journey under the finger of 「最初から始める」: its first scene takes no tap of the same press.
      holdTaps();
      setSceneEpoch((epoch) => epoch + 1);
    }
  }
  // A journey started on the title before its content was in (startJourney): it begins as the content comes.
  const [waitingStart, setWaitingStart] = useState<{ playerName: string; heroineName: string; reading?: string; chosen: Difficulty } | null>(null);
  useEffect(() => {
    if (!journeyReady || !waitingStart) return;
    setWaitingStart(null);
    startJourney(waitingStart.playerName, waitingStart.heroineName, waitingStart.reading, waitingStart.chosen);
  });
  // The press the title before the game left to it (EarlyTitle.tsx), done once as the game opens.
  const titleRequest = useRef(initialTitle?.request);
  const titleFocus = useRef(initialTitle?.focus);
  useEffect(() => {
    const pressed = titleRequest.current;
    titleRequest.current = undefined;
    // The control that had the keyboard in the title before the game takes it again here (its caret where it was).
    const focus = titleFocus.current;
    titleFocus.current = undefined;
    const target = focus && !pressed ? main.current?.querySelector<HTMLElement>(focus.selector) : null;
    if (target) {
      target.focus({ preventScroll: true });
      if (target instanceof HTMLInputElement && typeof focus?.start === "number" && typeof focus.end === "number")
        target.setSelectionRange(focus.start, focus.end);
    }
    if (pressed === "begin") begin();
    else if (pressed === "credits") {
      // The pressed button went with the title before the game: the list opens from this title's own, which takes the
      // focus first, so closing the list gives it back there.
      main.current?.querySelector<HTMLButtonElement>("button.credits-entry")?.focus({ preventScroll: true });
      setCreditsOpen(true);
    }
  });
  /** 「もう一度この旅を」's 「最初から始める」 at the difficulty chosen there: the journey's opening movie first, as from the title (not in Debug). */
  function beginAgain(memory: string | null, chosen: Difficulty) {
    if (!game) return;
    playSe("ui_confirm");
    setConfirmAgain(null);
    playGuide.arm(false);
    const movie = isDebug ? undefined : getJourney(journeyId)?.openingMovie;
    introTiming.current = debugOn ? startIntroTiming(performance.now(), !!movie) : null;
    const again = { memory };
    if (movie) setOpening({ videoPath: movie.videoPath, player: game.playerName, heroine: game.heroineName, reading: game.playerNameReading, difficulty: chosen, again });
    else startJourney(game.playerName, game.heroineName, game.playerNameReading, chosen, again);
  }
  function loadSavedGame() {
    if (!session.restore()) return;
    // The restored scene's cues wait for the player's next action; the header makes no sound for what the load brings.
    holdSceneCues(true);
    setReplacedGame((count) => count + 1);
    // Debug's return point belonged to the play before the load, and so did a night screen seen tonight, the cards seen
    // and what was looked at (its marks start again from what the load brings).
    freeTimeReturn.current = null;
    seenCards.current = new Map();
    seen.forget();
    forgetNight();
    // The moments waiting belonged to the play before; the loaded game shows its recap. So did Debug's measure.
    moments.restart(true);
    playGuide.arm(false);
    introTiming.current = null;
    // A load can bring back the same date run (the same scene key): its earlier change is not shown again, nor its photo card.
    setShownChange(null);
    photos.clear();
    // A load replaces the screen under the finger like a scene start, also when the same scene
    // comes back (a date, battle or encounter is a new instance: sceneEpoch): the second tap of a
    // double tap on 「ロード」 or 「ロードする」 must not read the restored line on.
    holdTaps();
    setSceneEpoch((epoch) => epoch + 1);
    note.closeClues();
  }
  /** 「戻る」 of Debug's 「移動画面に戻りますか？」: the remembered free-time state replaces the game (saved as an action is). */
  function returnToFreeTime() {
    setConfirmReturn(false);
    const point = freeTimeReturn.current;
    const current = getCurrent();
    // A second press, or a scene that ended by itself meanwhile (auto-advance), finds free time: nothing to undo.
    if (!point || !current || !canReturnToFreeTime(point, current, journeyId, debugOn)) return;
    if (!session.replace(freeTimeReturnState(point, current))) return;
    moments.restart(false);
    introTiming.current = null;
    seenCards.current = new Map();
    seen.forget();
    setReplacedGame((count) => count + 1);
    // As after a load: the undone scene's relationship change goes, the clue book closes, and the
    // free-time screen that appears under the finger takes no tap for a moment.
    setShownChange(null);
    note.closeClues();
    holdTaps();
  }
  /**
   * Debug's bar (its flags and clock, src/dev/debug-edits.ts, only while no scene is open): `change(game)` replaces the game as
   * returnToFreeTime's state does, with the revision after the current one (no control of the screen before acts on it), saved
   * as an action is; the header makes no sound for what it brings. A throw of `change` (its reason) passes through.
   */
  function replaceForDebug(change: (state: GameState) => GameState): boolean {
    const current = getCurrent();
    if (!current) return false;
    const next = change(current);
    if (!session.replace({ ...next, revision: current.revision + 1 })) return false;
    setReplacedGame((count) => count + 1);
    setShownChange(null);
    return true;
  }
  useEffect(() => {
    if (!debugAccess) return;
    debugAccess.current = { game: getCurrent, replace: replaceForDebug };
    return () => { debugAccess.current = null; };
  });
  const active = game?.activeDate;
  // The 「交際開始」 screen is a step of the date's occasion (stage 3b, 3.9 (c)): saved, so a reload shows it again.
  const showRomanceEnding = !!game && screenFor(game) === "romance_ending";
  const conversationActive = !!(
    active ||
    game?.activeEncounter ||
    game?.activeEpilogue ||
    game?.activeTourism?.phase === "guide" ||
    (!game?.activeTourism && game?.activeBattle?.phase === "dialogue")
  );
  // 「写真の札」 and the print of a photo shown large (usePhotoNotice.ts).
  const photos = usePhotoNotice({ game, lineFrame, covered: momentCovers, conversation: conversationActive, replaced: replacedGame });
  // A line's item card (# item_show:, ItemShowLayer) and its way into the header's bag as the line goes: 「…を手に入れました」
  // waits until the card has gone.
  const lineItemId = lineFrameOnScreen(game)?.itemShow;
  const itemLeave = useItemShowLeave(lineItemId, game?.inventory, replacedGame);
  // A line's item taken out (# item_out:, ItemOutLayer) goes back into the bag the same way as its line goes (the same
  // item on the next line keeps its card); the notices wait for it too.
  const lineItemOutId = lineFrameOnScreen(game)?.itemOut?.itemId;
  const itemOutLeave = useItemShowLeave(lineItemOutId, game?.inventory, replacedGame);
  const mobilePlayActive = !!(
    conversationActive || (!game?.activeTourism && game?.activeBattle)
  );
  const mobileObservationActive = game?.activeTourism?.phase === "exploring";
  const idle =
    game &&
    !game.activeDate &&
    !game.activeEncounter &&
    !game.activeBattle &&
    !game.activeTourism &&
    !game.activeEpilogue;
  // Free time on show (its photos are in ≡メニュー's 「画面の出典」: creditPhotos below).
  const freeTimeShown = !!idle && !showRomanceEnding && !nightScreen;
  const nextEpisode = game ? getNextEpisode(game) : null;
  const nextStoryBattle = game ? getNextStoryBattle(game) : null;
  const frame = active?.frame;
  // What the mini-games are given, in the story and in ミニゲーム集 (useMiniGameEnvironment.tsx).
  const miniGames = useMiniGameEnvironment({ game, auto: displaySettings.value.miniGameAuto, reduceMotion: displaySettings.value.reduceMotion,
    debug: debugMarks, commit, nextRomanceRoll });
  // A new screen takes a lost focus on its visible heading (scene-focus.ts, UI redesign §3.7 E);
  // free time opens at the top of the page, not at the scroll position of the screen before it
  // (the title, scrolled to 「旅をはじめる」 on a short phone).
  const screen = nightScreen && game ? `night:${game.currentCityId}` : screenOnShow(game, { sceneEpoch, showRomanceEnding });
  // The title card, the recap, the packing and the credit roll (2026-11-11). A game opened on its save (not Debug) is resumed.
  const moments = useJourneyMoments({ game, screen, resumed: !isDebug && loaded.status === "loaded",
    reduceMotion: displaySettings.value.reduceMotion, effectPlaying: travelEffectPlaying, learnedWords: learnedWords.learned });
  momentsRef.current = moments.committed;
  // Before paint, so a card or notice of the scene under the title card or the art never shows for a frame (momentCovers).
  const covers = moments.titleHolding || travelEffectPlaying;
  // 操作の案内 over the first free time of a journey started with it, once nothing covers that screen (usePlayGuide).
  const playGuide = usePlayGuide({ game, noteLabel: note.pages.length ? noteName(note.pages) : null,
    covered: covers || !!moments.packingScene || !!moments.recapCard || !!opening, reduceMotion: displaySettings.value.reduceMotion });
  useLayoutEffect(() => setMomentCovers(covers), [covers]);
  // ≡メニュー's 「画面の出典」: the photos free time shows (the cards' and a backdrop photo's) and, in free time or on the night
  // screen, the recap card's place photo while it shows (2026-11-15: the card shows no credit of its own).
  const creditPhotos = useMemo(() => [
    ...recapPhotos(moments.recapPicture),
    ...(game && freeTimeShown ? freeTimePhotos(game) : []),
  ], [game, freeTimeShown, moments.recapPicture]);
  // The music of what this screen shows (src/audio/scene-music.ts): the journey's tracks (the game's own journey, also in
  // Debug), the scene's # bgm:, and the quiz's, a quiet line's and a ride's lowering. Never anything of the relationship.
  const musicJourneyId = (game && getJourneyForCity(game.currentCityId)?.id) ?? journeyId;
  const musicScreen: MusicScreen = {
    game, endRoll: moments.endRollShown, nightVisual, riding, packing: !!moments.packingScene,
    romanceEnding: showRomanceEnding, nightScreen: !!(nightScreen && dayEnd), opening: !!opening,
    ...(records.musicRoom && records.roomTrack ? { roomTrack: records.roomTrack } : {}), miniGameQuiet: miniGames.quiet,
    ...(miniGames.track ? { miniGameTrack: miniGames.track } : {}),
  };
  useSceneMusic(sceneMusic(journeyMusicPlay(musicJourneyId), musicScreen));
  // The ambience under it (src/audio/scene-ambience.ts): the scene's # ambience:, else its place's own, in story scenes only.
  useSceneAmbience(sceneAmbience(journeyAmbiencePlay(musicJourneyId), musicScreen));
  const shownScreen = useRef(screen);
  useEffect(() => {
    if (shownScreen.current === screen) return;
    shownScreen.current = screen;
    if (screen.startsWith("free:") || screen.startsWith("night:")) window.scrollTo({ top: 0, left: 0, behavior: "instant" });
    if (screen.startsWith("free:") && introTiming.current) introTiming.current = recordIntro(introTiming.current, performance.now(), { milestones: ["free"] });
    focusSceneHeading(main.current);
  }, [screen]);
  useEffect(() => {
    if (active?.dateId || showRomanceEnding)
      document.getElementById("main")?.scrollIntoView({ block: "start" });
  }, [active?.dateId, showRomanceEnding]);
  const currentDate = dates.find((date) => date.id === active?.dateId);
  // What the story scene on screen is, its photo and background (scene-on-screen.ts).
  const scene = sceneOnScreen(game, !!moments.packingScene);
  const { encounter, reasoningRule, currentLandmarkId } = scene;
  const currentCity = game ? getCityContent(game.currentCityId) : undefined;
  // Before the trip starts, the heading names the selected journey's first city.
  const editionCityName = currentCity?.city.nameJa ?? getJourney(journeyId)?.cities[0].nameJa;
  const currentTravelPlace = game
    ? currentCity!.travel.places.find((place) => place.id === game.travel.currentPlaceId)
    : undefined;
  const departure = game ? getPlayerDeparture(game) : undefined;
  const resultExits = game ? getBattleResultExits(game) : { epilogue: false, leave: false };
  /** 「服」's or the shop's change of clothes (outfits.ts wearOutfit): in free time only, with a short sound once she has changed. */
  function wear(outfitId: string | null): boolean {
    const changed = commit((state) => wearOutfit(state, outfitId, state.revision));
    if (changed) playSe("ui_confirm");
    return changed;
  }
  const { shownPhotoNotice, printFlight } = photos;
  return (
    <WornCostumeContext.Provider value={game ? wornCostume(game) : undefined}>
    <JapaneseTapContext.Provider value={inEnglish && displaySettings.value.japaneseOnTap}>
    <PhotoShowContext.Provider value={photos.photoShowCue}>
    <LineCardsContext.Provider value={lineCards.cue}>
    <div
      className={`app-shell${displaySettings.value.reduceMotion ? " reduce-motion" : ""}${conversationActive ? " conversation-active" : ""}${mobilePlayActive ? " mobile-play-active" : ""}${mobileObservationActive ? " mobile-observation-active" : ""}${freeTimeShown ? " free-time-active" : ""}${nightScreen || nightLeaving ? " night-active" : ""}`}
    >
      <header className="masthead">
        <a href="#main" className="brand">
          Dreamscape<span>{t("旅の余白")}</span>
        </a>
        <span className="edition" data-testid="journey-edition">{t("{city}の旅", { city: editionCityName ?? "" })}</span>
      </header>
      {game && <JourneyHud
        game={game}
        clock={nightLeavingClock}
        place={currentTravelPlace}
        sceneBackgroundId={scene.sceneBackgroundId}
        scenePlaceJa={scene.scenePlaceJa}
        view={hudView(game)}
        onRecords={() => records.openRecords()}
        onNote={note.pages.length ? note.open : undefined}
        noteLabel={noteName(note.pages)}
        onScreenCredits={() => setScreenCreditsOpen(true)}
        onSaveLoad={saveLoad.openSaveLoad}
        saveMark={saveLoad.saveMark}
        toast={session.toast}
        clueNotice={clues.word}
        onClueNoticeDone={clues.dropWord}
        replaced={replacedGame}
        seenItemIds={seen.marks?.items}
        onItemsSeen={(ids) => seen.see("items", ids)}
        noteNew={note.newPages.map((page) => NOTE_PAGE_NAMES[page])}
        noteGleam={clues.gleam}
        noteClues={cluesOffered}
        // 「…を手に入れました」 waits while the notices over a story scene show (one under the header at a time), and while a
        // line's item card (# item_show:, # item_out:) shows or flies into the bag, and under the title card or a ride's art.
        holdNotices={momentCovers || (!!shownPhotoNotice && !shownPhotoNotice.flown) || !!printFlight || !!lineItemId || !!itemLeave || !!lineItemOutId || !!itemOutLeave}
        itemFlight={itemLeave}
        photoFlight={printFlight}
        recordsNew={seen.albumNew || seen.snsNewIds.length > 0}
        itemOutFlight={itemOutLeave}
        onSettings={() => {
          setPlayer(game.playerName);
          setHeroine(game.heroineName);
          // Another tab may have turned Debug mode on or off, or changed Debug's speed of the voices or 撮影の形, meanwhile.
          debugMode.refresh();
          voiceRate.refresh();
          shot.refresh();
          setSettings(true);
        }}
        onWearOutfit={wear}
        onReturnToFreeTime={debugMarks && canReturnToFreeTime(freeTimeReturn.current, game, journeyId, debugOn) ? () => setConfirmReturn(true) : undefined}
        onDebugBudget={debugMarks && !isDebug ? () => setDebugBudget(true) : undefined}
      />}
      {game && <JourneyStage game={game} cityJa={currentCity!.city.nameJa} reasoning={!!reasoningRule} landmarkId={currentLandmarkId}
        idle={!!idle} nextStoryBattle={nextStoryBattle} />}
      {/* A tap on main's own margin beside a narrow story scene reads on (scene-tap.ts). The screens' 手がかり帳 buttons
          read their marks from NotebookCueContext. */}
      <NotebookCueContext.Provider value={notebookCue}>
      <MiniGameProvider value={miniGames.environment}>
      <main id="main" ref={main} tabIndex={-1} {...{ [PAGE_MARGIN_ATTRIBUTE]: "" }}>
        {debugMarks && <RelationshipChangeNote change={game && shownChange && shownChange.scene === changeScreenKey(game) ? shownChange.change : null}
          conditions={storyScene && game ? sceneConditionTruths(game) : []} />}
        {debugPanel && game && debugMarks && <DebugPanelSheet>{debugPanel(game)}</DebugPanelSheet>}
        {learning.error && (
          <div className="notice" role="status">
            {learning.error}
          </div>
        )}
        {notice && (
          <div className="notice" role="status">
            {notice}
            <button className="text-button" onClick={() => setNotice("")}>
              {t("閉じる")}
            </button>
          </div>
        )}
        {moments.recapCard}
        {playGuide.guide}
        {/* Only where a line can take a photo: a story scene of a build with album images. Its status region stays mounted
            through the scene, so a new notice is announced. */}
        {conversationActive && albumImages.length > 0 && (
          <div className="scene-notices" ref={noticesHeight}>
            {albumImages.length > 0 && <AlbumPhotoNotice notice={shownPhotoNotice} />}
          </div>
        )}
        {!game ? (
          <TitleScreen art={{ artwork: getJourney(journeyId)?.titleArt, tint: titleTint }}
            problem={invalid ? { loaded, message: invalid, deletion: titleActions.deletion, onDelete: saveLoad.requestDelete,
              onOldData: saveLoad.titleOldData ? () => saveLoad.setOldDataOpen(true) : undefined } : null}
            journeyChoice={!isDebug && onSwitchJourney && <>
              {/* The way into 「オフラインで遊ぶ」 sits beside the selector's caption (the title shows only without a game: a
                  player with a save finds it in ≡メニューの「セーブ・ロード」). */}
              <JourneySelection value={journeyId} onChange={saveLoad.requestJourneySwitch} restoreFocus={selectorFocus?.restoreFocus}
                aside={offlineEntries && offline.entryShown ? <button type="button" className="text-button offline-entry" data-testid="offline-entry"
                  onClick={() => offline.setOpen(true)}>{t("オフラインで遊ぶ")}{offline.mark && t("（{mark}）", { mark: offline.mark })}</button> : undefined} />
              {offlineEntries && offline.entryShown && <p role="status" className="sr-only" data-testid="offline-title-status">{offlineTitleStatus(offline.offline, journeys)?.text}</p>}
              {offlineEntries && offlineTitleHint(offline.offline, offline.online, journeyId) && <p className="fine-print offline-hint">{offlineTitleHint(offline.offline, offline.online, journeyId)}</p>}
            </>}
            // The other slots' saves are read against the journey's content: on a slot without a save the list waits for it
            // (before, a valid save read as unreadable, and the list reads them once).
            saveSlots={saves && journeyReady && <SaveSlotList saves={saves} onChoose={saveLoad.requestSlotSwitch} />}
            start={{ action: waitingStart ? "disabled" : titleActions.start, waiting: !!waitingStart, player, heroine, onPlayer: setPlayer, onHeroine: setHeroine, playerRef: titleReading.ref,
              difficulty, onDifficulty: setDifficulty, journeyId, guide: guideWanted, onGuide: setGuideWanted, onBegin: begin, difficultyOpen: initialTitle?.difficultyOpen }}
            autoSave={displaySettings.value.autoSave} onCredits={() => setCreditsOpen(true)} />
        ) : moments.packingScene ? moments.packingScene : encounter ? (
          <EncounterScreen
            autoAdvanceEnabled={displaySettings.value.autoAdvance}
            readSkip={readLines}
            key={`${encounter.active.runId}-${sceneEpoch}`}
            learning={learning}
            englishOff={englishOff}
            speed={speed}
            reduceMotion={displaySettings.value.reduceMotion}
            onSpeed={setSpeed}
            view={encounterScreenView(game, encounter)}
            onChoose={(index) => commit((state) => chooseEncounter(state, index, game.revision, nextRomanceRoll))}
            onAnswer={(index) => commit((state) => answerEncounterQuiz(state, encounter.definition.quiz!.question.options[index].id, game.revision))}
            onAdvance={() => {
              commit((state) => continueTourismEncounters(state, advanceEncounter(state, game.revision), nextRomanceRoll));
            }}
            onFinish={() => {
              commit((state) => continueTourismEncounters(state, finishEncounter(state, game.revision), nextRomanceRoll));
            }}
          />
        ) : game.activeEpilogue ? (
          <EpilogueScreen
            key={`${game.currentCityId}:${game.activeEpilogue.kind ?? "ending"}:${game.activeEpilogue.episodeId}`}
            autoAdvanceEnabled={displaySettings.value.autoAdvance}
            readSkip={readLines}
            game={game}
            speed={speed}
            reduceMotion={displaySettings.value.reduceMotion}
            onSpeed={setSpeed}
            onLogoComplete={() => commit((state) => completeArrivalLogo(state, game.revision))}
            onAdvance={() =>
              commit((state) => advanceCityEpilogue(state, game.revision))
            }
            choices={shownSceneChoices(game.activeEpilogue.frame.choices, (index) => epilogueChoiceDisplay(game, index), learning.data.alwaysTranslate)}
            onChoose={(index) => commit((state) => chooseCityEpilogue(state, index, game.revision, nextRomanceRoll))}
          />
        ) : game.activeTourism ? (
          <TourismScreen
            autoAdvanceEnabled={displaySettings.value.autoAdvance}
            readSkip={readLines}
            key={game.activeTourism.landmarkId}
            game={game}
            speed={speed}
            reduceMotion={displaySettings.value.reduceMotion}
            onSpeed={setSpeed}
            onAdvance={() =>
              commit((state) => advanceTourismGuide(state, game.revision))
            }
            onReplayGuide={() =>
              commit((state) => replayTourismGuide(state, game.revision))
            }
            guideChoices={shownSceneChoices(game.activeTourism.frame?.choices ?? [], (index) => guideChoiceDisplay(game, index), learning.data.alwaysTranslate)}
            onChooseGuide={(index) => commit((state) => chooseTourismGuide(state, index, game.revision, nextRomanceRoll))}
            onDiscover={(id) =>
              game.discoveredClueIds.includes(id) ||
              commit((state) => discoverClue(state, id, game.revision))
            }
            onNotebook={note.openClues}
            onBattle={() =>
              commit((state) => proceedFromTourism(state, game.revision, nextRomanceRoll))
            }
          />
        ) : game.activeBattle ? (
          <BattleScreen
            autoAdvanceEnabled={displaySettings.value.autoAdvance}
            readSkip={readLines}
            key={`${game.activeBattle.runId}-${sceneEpoch}`}
            reduceMotion={displaySettings.value.reduceMotion}
            readAloud={readAloud && !englishOff}
            autoReadAloud={autoReadAloud && !englishOff}
            englishOff={englishOff}
            introHeld={moments.titleHolding}
            learning={learning}
            onEnglish={ENGLISH_NOTE_SHOWN ? note.openEnglish : undefined}
            game={game}
            speed={speed}
            onSpeed={setSpeed}
            onNotebook={
              cluesOffered ? note.openClues : undefined
            }
            onAdvance={() =>
              commit((state) => advanceBattle(state, game.revision))
            }
            choices={shownSceneChoices(game.activeBattle.phase === "dialogue" ? game.activeBattle.frame?.choices.filter((choice) => !choice.call) ?? [] : [],
              (index) => battleChoiceDisplay(game, index), learning.data.alwaysTranslate)}
            onChoose={(index) => commit((state) => chooseBattle(state, index, game.revision, nextRomanceRoll))}
            onAnswer={(id) =>
              commit((state) => answerBattle(state, id, game.revision))
            }
            onPress={() =>
              commit((state) => pressBattleClaim(state, game.revision))
            }
            onSubmitEvidence={() =>
              commit((state) => submitBattleEvidence(state, game.revision))
            }
            onNextEpisode={undefined}
            nextIsFinale={nextEpisode?.kind === "city_finale"}
            nextStoryBattle={nextStoryBattle ?? undefined}
            onNextStoryBattle={undefined}
            onEpilogue={
              resultExits.epilogue
                ? () => commit((state) => openOccasion(state, { kind: "epilogue" }, game.revision, nextRomanceRoll))
                : undefined
            }
            // The battle's head then: epilogue (stage 3b): leaving the result goes to the epilogue (4.7).
            leaveLabel={resultExitLabel(game)}
            onLeave={resultExits.leave ? () => {
              commit((state) => leaveBattleToFreeTime(state, game.revision, nextRomanceRoll));
            } : undefined}
          />
        ) : active && frame ? (
          <RomanceScene
            autoAdvanceEnabled={displaySettings.value.autoAdvance}
            readSkip={readLines}
            key={`${active.dateId}-${sceneEpoch}`}
            game={game}
            date={currentDate}
            speed={speed}
            onSpeed={setSpeed}
            reduceMotion={displaySettings.value.reduceMotion}
            onSelect={(index, revision) =>
              commit((state) => chooseDate(state, index, revision))
            }
            choiceDisplay={(index) => dateChoiceDisplay(game, index)}
            onAdvance={() => {
              commit((state) => advanceDate(state, game.revision));
            }}
            onFinish={() => {
              // A confession that succeeded shows 「交際開始」 next: a step of the date's occasion (saved; 3.9 (c)).
              if (commit((state) => finishDate(state, game.revision)))
                document.getElementById("main")?.scrollIntoView({ block: "start" });
            }}
          />
        ) : showRomanceEnding ? (
          <RomanceEnding game={game} backgroundId={currentTravelPlace?.backgroundId}
            onClose={() => commit((state) => closeRomanceEnding(state, game.revision, nextRomanceRoll))} />
        ) : isJourneyComplete(game) ? (
          <>
            <CanalScene backgroundId={currentTravelPlace?.backgroundId} />
            <JourneyMemoriesScreen journeyJa={getJourney(journeyId)?.nameJa ?? ""} playerName={game.playerName} heroineName={game.heroineName}
              numbers={journeyNumbers(game, learnedWords.learned)} reduceMotion={displaySettings.value.reduceMotion}
              views={{ onEndRoll: moments.openEndRoll, onMusicRoom: () => records.setMusicRoom(true), onMiniGames: () => records.setMiniGamesOpen(true), onRecords: () => records.openRecords() }}
              onAgain={openAgain}
              selector={!isDebug && onSwitchJourney ? <JourneySelection value={journeyId} onChange={saveLoad.requestJourneySwitch} /> : undefined} />
          </>
        ) : nightScreen && dayEnd ? (
          <NightScreen
            key={`${game.currentCityId}:${game.travel.day}`}
            game={game}
            buttons={nightButtons(game, dayEnd.actions, departure?.city.nameJa)}
            sns={nightSns}
            onOpenSns={(postId) => records.openRecords(postId)}
            reduceMotion={displaySettings.value.reduceMotion}
            onAction={(kind) => {
              if (kind === "read_epilogue") {
                if (commit((state) => openOccasion(state, { kind: "epilogue" }, game.revision, nextRomanceRoll))) playSe("ui_confirm");
              }
              else if (kind === "depart") setConfirmDeparture(true);
              else restAtDayEnd(dayEnd.way, game.revision, { by: "night_screen", buttons: nightButtons(game, dayEnd.actions, departure?.city.nameJa) });
            }}
            onBookTour={(tourId, offerId) => commit((state) => bookTour(state, tourId, offerId, game.revision))}
            onCancelTour={() => commit((state) => cancelTourBooking(state, game.revision))}
          />
        ) : (
          <FreeTimeHub
            game={game}
            onEpilogue={() => commit((state) => openOccasion(state, { kind: "epilogue" }, game.revision, nextRomanceRoll))}
            onTravelEvent={(id, mode) => travelToEvent(id, mode, game.revision)}
            onRent={(modeId) => commit((state) => rentTransport(state, modeId, game.revision))}
            onBookTour={(tourId, offerId) => commit((state) => bookTour(state, tourId, offerId, game.revision))}
            onCancelTour={() => commit((state) => cancelTourBooking(state, game.revision))}
            onTravelWait={(minutes) => commit((state) => waitForTravel(state, minutes, game.revision))}
            onTravelSleep={(mode, viaPlaceId) => returnToHotel(mode, viaPlaceId, game.revision)}
            onBuyOutfit={(outfitId) => commit((state) => buyOutfit(state, outfitId, game.revision))}
            onWearOutfit={(outfitId) => wear(outfitId)}
            onEnterShop={() => commit((state) => enterShop(state, game.revision, nextRomanceRoll))}
            nextCityName={departure?.city.nameJa}
            onDepart={() => setConfirmDeparture(true)}
            seenCards={seenCards}
            debug={debugMarks}
          />
        )}
      </main>
      </MiniGameProvider>
      </NotebookCueContext.Provider>
      <footer>
        Dreamscape <span>·</span> {t("旅の余白に、ふたりの物語。")}
      </footer>
      {confirmDeparture && game && departure && <DepartureDialog game={game} cityJa={departure.city.nameJa}
        onStay={() => setConfirmDeparture(false)}
        onDepart={() => {
          if (commit((state) => openOccasion(state, { kind: "depart" }, game.revision, nextRomanceRoll))) {
            playSe("ui_confirm");
            setConfirmDeparture(false);
          }
        }} />}
      <RecordsDialogs records={records} game={game} learnedWords={learnedWords.learned} reduceMotion={displaySettings.value.reduceMotion}
        seen={seen} onLike={(postId) => { if (game) commit((state) => toggleSnsLike(state, postId, game.revision)); }}
        onEndRoll={moments.openEndRoll} isRead={readLines.isRead} bgmOn={displaySettings.value.bgm} voiceOn={displaySettings.value.voice}
        collectionPlay={miniGames.collectionPlay} />
      {lineCards.opened && game && <LazyDialog onClose={lineCards.close}>
        <LineEntryDialog entry={lineCards.opened} onClose={lineCards.close} />
      </LazyDialog>}
      {confirmAgain && game && <AgainDialog game={game} journeyId={journeyId} memory={confirmAgain}
        difficulty={againDifficulty} onDifficulty={setAgainDifficulty} onCancel={() => setConfirmAgain(null)} onBegin={beginAgain} />}

      {screenCreditsOpen && <ScreenCredits scenePhoto={scene.scenePhoto} photos={[...creditPhotos, ...scene.screenPhotos]} factSources={scene.explanationSources} answer={scene.screenAnswer}
        clues={scene.screenClues} onAllCredits={() => setCreditsOpen(true)}
        onClose={() => setScreenCreditsOpen(false)} />}
      {note.tab && game && note.pages.length > 0 && <NoteDialog pages={note.pages} tab={note.tab} onTab={note.openPage}
        game={game} learning={learning} learnedWords={learnedWords.learned} readAloud={readAloud}
        glossary={note.glossary && { ...note.glossary, revealAll: debugMarks }}
        clueBook={cluesOffered ? sceneClueBook(game, scene, commit, note.close) : undefined}
        newPages={note.newPages} onClose={note.close} />}
      <SaveLoadDialogs saveLoad={saveLoad} session={session} saves={saves} storage={storage} journeyId={journeyId} isDebug={isDebug}
        onSwitchJourney={onSwitchJourney} displaySettings={displaySettings} offline={offline} oldDataStorage={oldDataStorage} loadSavedGame={loadSavedGame} />
      {/* Opened from the menu's panel, as ロード's confirmation: it takes no press for a moment (settlePresses). */}
      {confirmReturn && game && <ConfirmDialog id="free-time-return-title" eyebrow="Debug" title="移動画面に戻りますか？" cancel="やめる"
        action="戻る" settlePresses onCancel={() => setConfirmReturn(false)} onAction={returnToFreeTime}>
        <p>この出来事で変わったことは、すべて元に戻ります。</p>
      </ConfirmDialog>}
      {debugBudget && game && debugOn && <Suspense fallback={null}>
        <DebugBudgetDialog game={game} replace={replaceForDebug} onClose={() => setDebugBudget(false)} />
      </Suspense>}
      {settings && game && <SettingsDialog game={game} display={displaySettings} learning={learning}
        readAloudAvailable={readAloudAvailable} vibrationAvailable={vibrationAvailable}
        names={active || game.activeEncounter || game.activeBattle || game.activeTourism || game.activeEpilogue ? null : {
          player, heroine, onPlayer: setPlayer, onHeroine: setHeroine, playerRef: settingsReading.ref,
          onSave: () => {
            const reading = settingsReading.read(player.trim());
            commit((state) => setNames(state, player.trim(), heroine.trim(), reading));
            setSettings(false);
          },
        }}
        onEnglishLevel={(level) => commit((state) => setEnglishLevel(state, level))}
        creator={!isDebug || debugOn ? { open: debugOn, children: <>
          {!isDebug && <DebugModeSetting debugMode={debugMode} />}
          {/* 撮影の形 (Debug mode only), loaded when shown. */}
          {debugOn && <Suspense fallback={null}><DebugShotSetting on={shot.on} onChange={shot.change} message={shot.message} /></Suspense>}
          {/* 最初の3分の計測 (Debug mode only), loaded when shown. */}
          {debugOn && <Suspense fallback={null}><IntroTimingNote timing={introTiming.current} /></Suspense>}
          {/* 台詞の声の速さ (Debug mode only), loaded when shown. */}
          {debugOn && <Suspense fallback={null}>
            <DebugVoiceRate rate={voiceRate.rate} onChange={voiceRate.change} voiceOn={displaySettings.value.voice} message={voiceRate.message} />
          </Suspense>}
        </> } : undefined}
        onClose={() => setSettings(false)} />}
      {/* From the title, or over 「画面の出典」 (closing goes back to it, where it was). */}
      {creditsOpen && <LazyDialog onClose={() => setCreditsOpen(false)}><CreditsDialog journeyReady={journeyReady} onClose={() => setCreditsOpen(false)} /></LazyDialog>}
      {opening && <OpeningMovie key={opening.videoPath} src={served(opening.videoPath)}
        muted={!displaySettings.value.bgm} onEnd={() => {
          if (introTiming.current) introTiming.current = endIntroMovie(introTiming.current, performance.now());
          setOpening(null);
          startJourney(opening.player, opening.heroine, opening.reading, opening.difficulty, opening.again);
        }} />}
      {/* From the title's selector, or over セーブ・ロード (closing goes back to it, where it was). Closing never stops a run. */}
      {offline.open && <LazyDialog onClose={() => offline.setOpen(false)}><OfflinePlayDialog onClose={() => offline.setOpen(false)} journeys={journeys} /></LazyDialog>}
      {travelEffects(moments.titleHolding)}
      {moments.overlays}
    </div>
    </LineCardsContext.Provider>
    </PhotoShowContext.Provider>
    </JapaneseTapContext.Provider>
    </WornCostumeContext.Provider>
  );
}

/** A Debug session's panels in the sheet under its bar (DEBUG_PANEL_SLOT), over the scene; where there is no sheet, in place. */
function DebugPanelSheet({ children }: { children: ReactNode }) {
  const slot = document.getElementById(DEBUG_PANEL_SLOT);
  return slot ? createPortal(children, slot) : <>{children}</>;
}
