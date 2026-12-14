import { useSyncExternalStore } from "react";
import { NOTICE } from "../components/motion";

/**
 * A short word that something went as asked (「現在の場面を保存しました。」, 「保存した場面から再開しました。」, a tour's
 * end): shown for a moment under the header and gone by itself, never pushing the screen down (2026-11-14 user
 * decision). `key` is new for each one, so the same words said twice show twice. What went wrong stays in
 * useGameSession's `notice`.
 */
export type SessionToast = { key: number; text: string };
/** How long a SessionToast stays (milliseconds; hud-effects.css plays its coming and going in that time). */
export const SESSION_TOAST_MS = NOTICE.short;

/** One word that a clue was recorded (clueRecordedNotice), waiting in the queue (ClueRecordedNotice shows its head). */
export type ClueNoticeWord = { key: number; text: string };

/** The notices under the header as they are now. A new object for each change (useSyncExternalStore compares it). */
export type Notices = {
  /** The session's word for a moment; it goes by itself after SESSION_TOAST_MS. */
  readonly toast: SessionToast | null;
  /** The clue words waiting, in their order (ClueRecordedNotice drops its head once shown: `dropClueWord`). */
  readonly clueWords: readonly ClueNoticeWord[];
  /** The count of saves that drops the ribbon onto 「セーブ・ロード」 (HudRecordTools). */
  readonly saveMark: number;
};

/**
 * Where the notices under the header live (the session's word, the clue words, the save's ribbon), outside GameApp's
 * state: showing or dropping one draws again only what shows it (JourneyHud's notices, read with `useNotices`), not the
 * whole game screen. One store for each GameApp (created with it, never shared: a Debug session plays its own). Its
 * functions never change, so GameApp hands them on without drawing again.
 */
export type NoticeStore = {
  subscribe(listener: () => void): () => void;
  getSnapshot(): Notices;
  /** Shows the session's word; a new one takes the place of the last and its time starts again. */
  showToast(text: string): void;
  /** Puts a clue's word at the end of the queue. */
  pushClueWord(text: string): void;
  /** Drops the clue word `key` once it has shown its time (only while it is still the head). */
  dropClueWord(key: number): void;
  /** The words waiting belong to the play before a load (or Debug's return): they go. */
  clearClueWords(): void;
  /** A save that succeeded: its ribbon drops onto 「セーブ・ロード」. */
  markSaved(): void;
  /**
   * Runs the store's timer while a screen uses it (GameApp's effect): returns its stop, which clears the pending timer.
   * Started again (React's development remount), a word still showing gets its full time again.
   */
  run(): () => void;
};

const EMPTY: Notices = { toast: null, clueWords: [], saveMark: 0 };

export function createNoticeStore(): NoticeStore {
  let notices = EMPTY;
  let lastToastKey = 0;
  let lastWordKey = 0;
  let toastTimer: ReturnType<typeof setTimeout> | undefined;
  const listeners = new Set<() => void>();

  function set(next: Notices) {
    if (next === notices) return;
    notices = next;
    for (const listener of listeners) listener();
  }
  function stopToastTimer() {
    if (toastTimer === undefined) return;
    clearTimeout(toastTimer);
    toastTimer = undefined;
  }
  function startToastTimer() {
    stopToastTimer();
    const key = notices.toast?.key;
    if (key === undefined) return;
    toastTimer = setTimeout(() => {
      toastTimer = undefined;
      if (notices.toast?.key === key) set({ ...notices, toast: null });
    }, SESSION_TOAST_MS);
  }
  return {
    subscribe(listener) {
      listeners.add(listener);
      return () => { listeners.delete(listener); };
    },
    getSnapshot: () => notices,
    showToast(text) {
      set({ ...notices, toast: { key: ++lastToastKey, text } });
      startToastTimer();
    },
    pushClueWord(text) {
      set({ ...notices, clueWords: [...notices.clueWords, { key: ++lastWordKey, text }] });
    },
    dropClueWord(key) {
      if (notices.clueWords[0]?.key === key) set({ ...notices, clueWords: notices.clueWords.slice(1) });
    },
    clearClueWords() {
      if (notices.clueWords.length) set({ ...notices, clueWords: [] });
    },
    markSaved() {
      set({ ...notices, saveMark: notices.saveMark + 1 });
    },
    run() {
      if (toastTimer === undefined) startToastTimer();
      return stopToastTimer;
    },
  };
}

/** What waits under the header and what may show now (one at a time). */
export type NoticeHolds = {
  /** The clue word at the head of the queue (shown unless `clueHeld`). */
  clueWord: ClueNoticeWord | null;
  clueHeld: boolean;
  /** Whether 「…を手に入れました」 waits (ItemGainNotice's `hold`). */
  itemHeld: boolean;
};

/**
 * The order of the notices under the header, read from one snapshot: the session's word first, then the clue's, then
 * 「…を手に入れました」. `held`: something else holds them all (a 写真の札, a line's item card, a cover, a quiet line).
 * A clue word that waits still holds the item notices behind it.
 */
export function noticeHolds(notices: Notices, held: boolean): NoticeHolds {
  const clueWord = notices.clueWords[0] ?? null;
  return { clueWord, clueHeld: held || !!notices.toast, itemHeld: held || !!notices.toast || !!clueWord };
}

/** The notices as they change (draws again only the component that reads them). */
export function useNotices(store: NoticeStore): Notices {
  return useSyncExternalStore(store.subscribe, store.getSnapshot, store.getSnapshot);
}

/** The save's ribbon count alone (「セーブ・ロード」 draws again only for a save). */
export function useSaveMark(store: NoticeStore): number {
  return useSyncExternalStore(store.subscribe, () => store.getSnapshot().saveMark, () => store.getSnapshot().saveMark);
}
