import { useEffect, useRef, useState } from "react";
import { createGame, type GameState } from "../domain/game";
import { advanceCompletedJourneyCity } from "../domain/city-travel";
import { openOccasion } from "../domain/occasion";
import { recordAlbumPhoto } from "../domain/album";
import { recordGlossaryTerms } from "../domain/glossary";
import { recordExhibits } from "../domain/exhibits";
import { applyPlayerAction } from "../domain/player-action";
import { deleteSaveData, keepJourneyMemory, loadGame, replaceWithNewJourney, restoreJourneyMemory, saveGame, type StorageLike } from "../persistence";
import { isJourneyComplete } from "../domain/city-travel";
import { carryOver } from "../domain/carry-over";
import { checkDeleteRequest, type DeleteSnapshot } from "./save-deletion";
import { writeExplicitSave, writeNewGame, type BaselineResult } from "./save-recovery";
import { hasUnsavedProgress as unsavedProgress, leaveStep } from "./unsaved-progress";
import type { Difficulty } from "../domain/difficulty";
import { saveToAnotherSlot } from "./save-slots";
import { NOTICE } from "../components/motion";

import { t } from "../i18n";
export type GameChange = (state: GameState) => GameState;
export type GameStorage = StorageLike & { removeItem(key: string): void };

/** Called after every player action that changed the game (not after a load, a new game or a deletion). */
export type CommitListener = (previous: GameState, next: GameState) => void;

/**
 * A short word that something went as asked (「現在の場面を保存しました。」, 「保存した場面から再開しました。」, a tour's
 * end): shown for a moment under the header and gone by itself, never pushing the screen down (2026-11-14 user
 * decision). `key` is new for each one, so the same words said twice show twice. What went wrong stays in `notice`.
 */
export type SessionToast = { key: number; text: string };
/** How long a SessionToast stays (milliseconds; hud-effects.css plays its coming and going in that time). */
export const SESSION_TOAST_MS = NOTICE.short;
/** Where a refused write says why: the page's notice by default, or the place that asked (ゲームの設定). */
export type NoticeReport = (message: string) => void;

/** Owns the in-memory game and the snapshots used to protect persisted progress. */
export function useGameSession(storage: GameStorage, autoSave: boolean, onCommitted?: CommitListener) {
  const [loaded] = useState(() => loadGame(storage));
  const [game, setGame] = useState<GameState | null>(loaded.status === "loaded" ? loaded.state : null);
  const gameRef = useRef(game);
  // Manual play advances the game without changing the last observed save.
  const savedGameRef = useRef<GameState | null>(loaded.status === "loaded" ? loaded.state : null);
  // An unreadable original stays protected until an explicit save backs it up.
  const protectedOriginalRef = useRef<string | null>(null);
  // The game as 「セーブ・ロード」 last put it into another slot (saveTo): that play is not lost on leaving.
  const copiedGameRef = useRef<GameState | null>(null);
  const [invalid, setInvalid] = useState(loaded.status === "invalid" ? loaded.message : "");
  const [notice, setNotice] = useState("");
  const [toast, setToast] = useState<SessionToast | null>(null);
  // When this tab last wrote the game to the save (Date.now()), for the menu's line under セーブ・ロード; null until it has.
  const [savedAt, setSavedAt] = useState<number | null>(null);
  const showToast = (text: string) => setToast((last) => ({ key: (last?.key ?? 0) + 1, text }));
  useEffect(() => {
    if (!toast) return;
    const timer = window.setTimeout(() => setToast(null), SESSION_TOAST_MS);
    return () => window.clearTimeout(timer);
  }, [toast]);

  function getCurrent() { return gameRef.current; }
  function hasUnsavedProgress() {
    return unsavedProgress(gameRef.current, savedGameRef.current)
      && (!copiedGameRef.current || unsavedProgress(gameRef.current, copiedGameRef.current));
  }
  function adopt(next: GameState) {
    gameRef.current = next;
    setGame(next);
  }
  /** Save `next` first when saving is automatic (a refusal keeps the game and says why), then show it. */
  function adoptSaved(next: GameState) {
    if (autoSave) {
      const saved = saveGame(storage, next, savedGameRef.current);
      if (!saved.ok) { setNotice(saved.message); return false; }
      savedGameRef.current = next;
      setSavedAt(Date.now());
    }
    adopt(next);
    setNotice("");
    return true;
  }
  function commit(change: GameChange) {
    const previous = gameRef.current;
    if (!previous) return false;
    // The action and any automatic city departure form one saved snapshot.
    const next = applyPlayerAction(previous, change);
    if (next === previous) return false;
    if (!adoptSaved(next)) return false;
    onCommitted?.(previous, next);
    return true;
  }
  /**
   * Put `next` in place of the game as it is (Debug's 「移動画面に戻る」, src/app/free-time-return.ts):
   * saved as a commit is, but no player action runs on it and the commit listener is not called
   * (no relationship change, no travel art).
   */
  function replace(next: GameState) {
    if (!gameRef.current) return false;
    return adoptSaved(next);
  }
  useEffect(() => {
    const warnIfUnsaved = (event: BeforeUnloadEvent) => {
      if (leaveStep({ way: "close_page", autoSave }, hasUnsavedProgress()) !== "ask") return;
      event.preventDefault();
      event.returnValue = "";
    };
    window.addEventListener("beforeunload", warnIfUnsaved);
    return () => window.removeEventListener("beforeunload", warnIfUnsaved);
  }, [autoSave]);
  // A completed city may gain a published successor after the last save.
  useEffect(() => {
    if (game) commit((state) => advanceCompletedJourneyCity(state, state.revision));
  }, [game]);

  /** Keep what a successful write says this tab now knows about its slot; report a refusal. */
  function adoptBaseline(result: BaselineResult, report: NoticeReport = setNotice) {
    if (!result.ok) {
      if (result.message !== null) report(result.message);
      return false;
    }
    if (result.baseline.savedGame) setSavedAt(Date.now());
    savedGameRef.current = result.baseline.savedGame;
    protectedOriginalRef.current = result.baseline.protectedOriginal;
    return true;
  }
  /** A new journey with the names and the difficulty as the title's form gives them, and the reading captured with the player's (if any). */
  function begin(player: string, heroine: string, playerNameReading: string | undefined, journeyId: string, difficulty?: Difficulty) {
    const initial = createGame(player.trim(), heroine.trim(), { journeyId, playerNameReading, difficulty });
    // The new journey's arrival opens through the same entry as the others (4.2); a line it shows at once may take a photo
    // and name a term of 旅の図鑑 or show an exhibit of 旅の展示室 (none under the arrival's title card, which covers its first line).
    const next = recordExhibits(recordGlossaryTerms(recordAlbumPhoto(openOccasion(initial, { kind: "arrive" }, initial.revision))));
    if (!adoptBaseline(writeNewGame(storage, next, loaded, autoSave))) return;
    copiedGameRef.current = null;
    adopt(next);
    setInvalid("");
    setNotice("");
  }
  /**
   * 「もう一度この旅を」 (2026-11-19 user decision): over a finished journey, keep it as 旅の思い出 in place of the memory
   * the confirmation showed (`expectedMemory`: its raw value, null for none), then start the journey again with the same
   * names at the difficulty chosen there. The new journey is written at once in either saving mode (the finished one is in the memory), over the
   * save this tab last observed. False when either write is refused (the notice says why).
   */
  function beginAgain(journeyId: string, expectedMemory: string | null, difficulty?: Difficulty) {
    const finished = gameRef.current;
    if (!finished || !isJourneyComplete(finished)) return false;
    // What the finished journey collected stays (carry-over.ts): the album, 旅の図鑑 and 旅の展示室.
    const initial = carryOver(finished, createGame(finished.playerName, finished.heroineName, { journeyId, playerNameReading: finished.playerNameReading, difficulty }));
    const next = recordExhibits(recordGlossaryTerms(recordAlbumPhoto(openOccasion(initial, { kind: "arrive" }, initial.revision))));
    const kept = keepJourneyMemory(storage, finished, expectedMemory);
    if (!kept.ok) { setNotice(kept.message); return false; }
    const written = replaceWithNewJourney(storage, next, savedGameRef.current);
    if (!written.ok) {
      // The memory goes back as it was: the finished journey is still the save, and may be kept again (2026-11-30).
      restoreJourneyMemory(storage, finished, expectedMemory);
      setNotice(written.message);
      return false;
    }
    savedGameRef.current = next;
    protectedOriginalRef.current = null;
    copiedGameRef.current = null;
    setSavedAt(Date.now());
    adopt(next);
    setNotice("");
    return true;
  }
  /** Shared by manual save and enabling automatic saving (whose refusal ゲームの設定 shows: `report`). */
  function persistCurrent(report: NoticeReport = setNotice) {
    const current = gameRef.current;
    if (!current) return true;
    return adoptBaseline(writeExplicitSave(storage, current,
      { savedGame: savedGameRef.current, protectedOriginal: protectedOriginalRef.current }), report);
  }
  /** The manual save (the menu's セーブ); whether the scene was saved. */
  function save(): boolean {
    if (!gameRef.current || !persistCurrent()) return false;
    setNotice("");
    showToast(t("現在の場面を保存しました。"));
    return true;
  }
  /** 「セーブ・ロード」's セーブ into another slot (`target`, named `label`); play goes on in this one. Whether it was saved. */
  function saveTo(target: GameStorage, label: string): boolean {
    const current = gameRef.current;
    if (!current) return false;
    const result = saveToAnotherSlot(storage, target, current);
    if (!result.ok) { setNotice(result.message); return false; }
    copiedGameRef.current = current;
    setNotice("");
    showToast(t("{label}に保存しました。", { label }));
    return true;
  }
  function restore() {
    const restored = loadGame(storage);
    if (restored.status !== "loaded") {
      setNotice(restored.status === "invalid" ? restored.message : t("保存データがありません。"));
      return false;
    }
    savedGameRef.current = restored.state;
    protectedOriginalRef.current = null;
    copiedGameRef.current = null;
    adopt(restored.state);
    setNotice("");
    showToast(t("保存した場面から再開しました。"));
    return true;
  }
  /** Before 保存データの消去's confirmation: what it would delete, or why it cannot (said where it was asked: `report`). */
  function prepareDelete(report: NoticeReport = setNotice): DeleteSnapshot | null {
    const { notice: message, snapshot } = checkDeleteRequest(storage, {
      hasGame: !!gameRef.current, savedGame: savedGameRef.current,
      protectedOriginal: protectedOriginalRef.current, loaded,
    });
    if (message) report(message);
    return snapshot ?? null;
  }
  function deleteConfirmed(snapshot: DeleteSnapshot, report: NoticeReport = setNotice) {
    const result = deleteSaveData(storage, snapshot);
    if (!result.ok) { report(result.message); return false; }
    // Explicit deletion confirms that any unsaved in-memory progress is discarded.
    gameRef.current = null;
    return true;
  }
  return { game, loaded, invalid, notice, setNotice, toast, showToast, savedAt, getCurrent, hasUnsavedProgress,
    commit, replace, begin, beginAgain, persistCurrent, save, saveTo, restore, prepareDelete, deleteConfirmed };
}
