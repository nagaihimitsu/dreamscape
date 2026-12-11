import { GAME_STATE_VERSION, validateGameState, type GameState } from "../domain";
import { getJourneyForCity } from "../content/journeys";
import { language, t } from "../i18n";
import { LEARNING_KEY, LOCAL_WORDS_KEY, MEMORY_KEY, READ_LINES_KEY, SAVE_KEY, type StorageLike } from "./keys";

// The keys and the storage's shape live in keys.ts (light: the title and the journey lock read them without the game).
export { LEARNING_KEY, LOCAL_WORDS_KEY, MEMORY_KEY, READ_LINES_KEY, SAVE_KEY, type StorageLike } from "./keys";

/** The current format is validated, not automatically migrated from older versions. */
export const SUPPORTED_SAVE_VERSION = GAME_STATE_VERSION;


export type LoadResult =
  | { status: "empty" }
  | { status: "loaded"; state: GameState }
  | { status: "invalid"; kind: "storage" | "newer" | "legacy" | "corrupt" | "journey" | "language"; message: string; raw: string | null };

/**
 * A save kept for its owner, which this tab neither opens nor replaces: another journey's, or one made in the other
 * language (it opens when the game is played in that language; src/i18n).
 */
export const isKeptForOther = (loaded: LoadResult): boolean =>
  loaded.status === "invalid" && (loaded.kind === "journey" || loaded.kind === "language");

export type SaveResult = { ok: true } | { ok: false; message: string };

export function parseGameState(raw: string): GameState {
  return validateGameState(JSON.parse(raw) as unknown);
}

const otherLanguageMessage = (saved: string) => saved === "en"
  ? t("このセーブは英語で遊んだ旅です。言語を English にすると続きから遊べます。元のデータは変更せず保護しています。")
  : t("このセーブは日本語で遊んだ旅です。言語を日本語にすると続きから遊べます。元のデータは変更せず保護しています。");
const wrongJourneyMessage = t("保存先の旅行編と現在地の旅行編が一致しないか、現在地を確認できません。元のデータは変更せず保護しています。");

/** Check ownership without imposing a journey on isolated in-memory Debug storage. */
function belongsToSlot(storage: StorageLike, cityId: string): boolean {
  return !storage.journeyId || getJourneyForCity(cityId)?.id === storage.journeyId;
}

function foreignSnapshot(storage: StorageLike, value: unknown): boolean {
  if (!storage.journeyId || !value || typeof value !== "object") return false;
  if (!("schemaVersion" in value) || value.schemaVersion !== SUPPORTED_SAVE_VERSION || !("currentCityId" in value)) return false;
  return typeof value.currentCityId === "string" && !belongsToSlot(storage, value.currentCityId);
}

export function loadGame(storage: StorageLike): LoadResult {
  let raw: string | null;
  try {
    raw = storage.getItem(SAVE_KEY);
  } catch {
    return {
      status: "invalid",
      kind: "storage",
      message:
        t("このブラウザの保存領域を読み取れません。ブラウザの保存設定を確認してください。"),
      raw: null,
    };
  }
  if (raw === null) return { status: "empty" };
  let value: unknown;
  try {
    value = JSON.parse(raw) as unknown;
  } catch {
    return {
      status: "invalid",
      kind: "corrupt",
      message:
        t("セーブを読み込めませんでした。保存データの形式を確認できません。元のデータは残っています。"),
      raw,
    };
  }
  const version = typeof value === "object" && value !== null && "schemaVersion" in value
    ? value.schemaVersion : undefined;
  if (typeof version === "number" && Number.isInteger(version) && version > SUPPORTED_SAVE_VERSION) {
    return { status: "invalid", kind: "newer", raw,
      message: t("このセーブは新しいバージョンで作成されています。アプリを更新してください。元のデータは残っています。") };
  }
  // Older versions are not migrated. The version number alone cannot rule out
  // a damaged file, so the notice says so and keeps the original untouched.
  // Game saves never carry a top-level `kind`; a snapshot that does (e.g. a
  // journey-preparation draft) is not an old game save and falls through to "corrupt".
  const otherSnapshot = typeof value === "object" && value !== null && "kind" in value;
  if (!otherSnapshot && typeof version === "number" && Number.isInteger(version) && version >= 1 && version < SUPPORTED_SAVE_VERSION) {
    return { status: "invalid", kind: "legacy", raw,
      message: t("保存データの形式はバージョン{version}です。現在のバージョンでは読み込めません。データの破損によって読み込めない場合もあります。元のデータは残っています。", { version }) };
  }
  if (foreignSnapshot(storage, value)) return { status: "invalid", kind: "journey", raw, message: wrongJourneyMessage };
  try {
    const state = validateGameState(value);
    if ((state.language ?? "ja") !== language) return { status: "invalid", kind: "language", raw, message: otherLanguageMessage(state.language ?? "ja") };
    return { status: "loaded", state };
  } catch {
    return { status: "invalid", kind: "corrupt", raw,
      message: t("セーブを読み込めませんでした。データが壊れているか、このバージョンに対応していません。元のデータは残っています。") };
  }
}

function serialize(state: GameState): string {
  return JSON.stringify(validateGameState(state));
}

/** Compare validated snapshots in the same schema order used for saving. */
export function sameGameState(left: GameState, right: GameState): boolean {
  return serialize(left) === serialize(right);
}

/**
 * What this tab last wrote to a slot (or found there equal to what it would write): the state, its text and revision,
 * and the language and journey it was written under. While the slot still holds exactly that text, saveGame knows what
 * loading it would give (its canonical text is the text itself: loading what serialize wrote and serializing it again
 * gives the same text, which the comparison below has always relied on), so a save validates the new state only.
 */
type Written = { state: GameState; text: string; revision: number; language: string; journeyId: string | undefined };
const lastWritten = new WeakMap<StorageLike, Written>();

function remember(storage: StorageLike, state: GameState, text: string): void {
  lastWritten.set(storage, { state, text, revision: state.revision, language, journeyId: storage.journeyId });
}

/** The slot as saveGame compares it: unreadable, empty, or its canonical text and revision. */
function storedSnapshot(storage: StorageLike):
  | { status: "invalid" } | { status: "empty" } | { status: "loaded"; text: string; revision: number } {
  const written = lastWritten.get(storage);
  if (written && written.language === language && written.journeyId === storage.journeyId) {
    let raw: string | null = null;
    try { raw = storage.getItem(SAVE_KEY); } catch { /* loadGame below reports it */ }
    if (raw === written.text) return { status: "loaded", text: written.text, revision: written.revision };
  }
  const saved = loadGame(storage);
  if (saved.status !== "loaded") return saved.status === "empty" ? { status: "empty" } : { status: "invalid" };
  return { status: "loaded", text: serialize(saved.state), revision: saved.state.revision };
}

/** Compare with the last observed snapshot before writing; the UI commits only after success. */
export function saveGame(
  storage: StorageLike,
  state: GameState,
  expectedPrevious?: GameState | null,
): SaveResult {
  try {
    if (!belongsToSlot(storage, state.currentCityId)) return { ok: false, message: wrongJourneyMessage };
    const raw = serialize(state);
    const saved = storedSnapshot(storage);
    if (saved.status === "invalid") {
      return {
        ok: false,
        message: t("読み込めないセーブを保護するため、上書きしませんでした。"),
      };
    }
    const current = saved.status === "loaded" ? saved.text : null;
    // Re-saving the exact snapshot is harmless, including a repeated commit.
    if (current === raw) {
      remember(storage, state, raw);
      return { ok: true };
    }
    const written = lastWritten.get(storage);
    const previous = expectedPrevious === undefined || expectedPrevious === null ? null
      : written && written.state === expectedPrevious ? written.text : serialize(expectedPrevious);
    const conflict = expectedPrevious !== undefined && current !== previous;
    const stale =
      saved.status === "loaded" && state.revision <= saved.revision;
    if (conflict || stale) {
      return {
        ok: false,
        message:
          t("別のタブでセーブが更新されています。上書きせずに保護しました。ロードして最新の場面から再開してください。"),
      };
    }
    storage.setItem(SAVE_KEY, raw);
    remember(storage, state, raw);
    return { ok: true };
  } catch {
    return {
      ok: false,
      message:
        t("保存できませんでした。空き容量やブラウザの保存設定を確認して、もう一度お試しください。"),
    };
  }
}

/**
 * 「もう一度この旅を」: put the new journey `next` in the slot, only while it still holds `expectedPrevious` (the finished
 * journey this tab shows; another tab's save is refused). The revision starts again, so saveGame's check of a newer
 * revision does not apply here.
 */
export function replaceWithNewJourney(storage: StorageLike, next: GameState, expectedPrevious: GameState | null): SaveResult {
  try {
    if (!belongsToSlot(storage, next.currentCityId)) return { ok: false, message: wrongJourneyMessage };
    const saved = loadGame(storage);
    if (saved.status === "invalid") return { ok: false, message: t("読み込めないセーブを保護するため、上書きしませんでした。") };
    const current = saved.status === "loaded" ? serialize(saved.state) : null;
    if (current !== (expectedPrevious === null ? null : serialize(expectedPrevious)))
      return { ok: false, message: t("別のタブでセーブが更新されています。上書きせずに保護しました。ロードして最新の場面から再開してください。") };
    storage.setItem(SAVE_KEY, serialize(next));
    return { ok: true };
  } catch {
    return { ok: false, message: t("保存できませんでした。空き容量やブラウザの保存設定を確認して、もう一度お試しください。") };
  }
}

/** The slot's 旅の思い出 (MEMORY_KEY): none, one this version reads, or one it cannot (`raw` null: the storage could not be read). */
export type MemoryLoad =
  | { status: "empty" }
  | { status: "loaded"; state: GameState; raw: string }
  | { status: "invalid"; raw: string | null };

export function loadJourneyMemory(storage: StorageLike): MemoryLoad {
  let raw: string | null;
  try { raw = storage.getItem(MEMORY_KEY); } catch { return { status: "invalid", raw: null }; }
  if (raw === null) return { status: "empty" };
  try {
    const state = parseGameState(raw);
    return belongsToSlot(storage, state.currentCityId) ? { status: "loaded", state, raw } : { status: "invalid", raw };
  } catch {
    return { status: "invalid", raw };
  }
}

/**
 * Keep `finished` as the slot's 旅の思い出, in place of the one there, only while MEMORY_KEY still holds `expectedRaw` (what
 * the confirmation told the player it replaces: none, the earlier memory, or one this version cannot read).
 */
export function keepJourneyMemory(storage: StorageLike, finished: GameState, expectedRaw: string | null): SaveResult {
  try {
    if (!belongsToSlot(storage, finished.currentCityId)) return { ok: false, message: wrongJourneyMessage };
    if (!writeIfUnchanged(storage, MEMORY_KEY, expectedRaw, serialize(finished)))
      return { ok: false, message: t("別のタブで旅の思い出が更新されています。ページを読み込み直してからやり直してください。") };
    return { ok: true };
  } catch {
    return { ok: false, message: t("旅の思い出を保存できませんでした。空き容量やブラウザの保存設定を確認して、もう一度お試しください。") };
  }
}

/**
 * Put back the 旅の思い出 that keepJourneyMemory replaced (`expectedRaw`: the one it replaced, null for none) while it is
 * still the one kept (`finished`): 「もう一度この旅を」 whose new journey could not be written leaves the slot as it was
 * (2026-11-30: the memory was the finished journey already, the save still the finished one). Failures are ignored (the
 * notice says the start failed).
 */
export function restoreJourneyMemory(storage: StorageLike & { removeItem(key: string): void }, finished: GameState, expectedRaw: string | null): void {
  try {
    if (storage.getItem(MEMORY_KEY) !== serialize(finished)) return;
    if (expectedRaw === null) storage.removeItem(MEMORY_KEY);
    else storage.setItem(MEMORY_KEY, expectedRaw);
  } catch { /* the start's notice stands */ }
}

/** Write only while the observed slot still contains the expected snapshot. */
export function writeIfUnchanged(storage: StorageLike, key: string, expected: string | null, next: string): boolean {
  if (storage.getItem(key) !== expected) return false;
  storage.setItem(key, next);
  return true;
}

const BACKUP_PREFIX = `${SAVE_KEY}.backup.`;

/** A backup's key as backupAndCreate writes it: `<SAVE_KEY>.backup.<Date.now()>`, `.<n>` added when that key is taken. */
export function isSaveBackupKey(key: string): boolean {
  return saveBackupTime(key) !== null;
}

/** When a backup was made (the `Date.now()` in its key), or null for a key that is not a backup's. */
export function saveBackupTime(key: string): number | null {
  if (!key.startsWith(BACKUP_PREFIX)) return null;
  const stamp = /^(\d+)(?:\.\d+)?$/.exec(key.slice(BACKUP_PREFIX.length))?.[1];
  return stamp === undefined ? null : Number(stamp);
}

/** Explicit recovery only: retain the exact original before creating a new game. */
export function backupAndCreate(
  storage: StorageLike,
  state: GameState,
  expectedOriginal?: string | null,
): SaveResult {
  try {
    if (!belongsToSlot(storage, state.currentCityId)) return { ok: false, message: wrongJourneyMessage };
    const replacement = serialize(state);
    const original = storage.getItem(SAVE_KEY);
    const current = loadGame(storage);
    if (current.status === "invalid" && isKeptForOther(current)) return { ok: false, message: current.message };
    if (expectedOriginal !== undefined && original !== expectedOriginal)
      return { ok: false, message: t("別のタブでセーブが更新されています。ページを読み込み直してからやり直してください。") };
    if (original !== null) {
      const prefix = `${BACKUP_PREFIX}${Date.now()}`;
      let key = prefix;
      let suffix = 0;
      while (storage.getItem(key) !== null) key = `${prefix}.${++suffix}`;
      storage.setItem(key, original);
    }
    if (!writeIfUnchanged(storage, SAVE_KEY, original, replacement))
      return { ok: false, message: t("別のタブでセーブが更新されています。上書きせずに保護しました。") };
    return { ok: true };
  } catch {
    return {
      ok: false,
      message:
        t("元のセーブを残して新しく始める処理に失敗しました。ブラウザの保存設定を確認してください。"),
    };
  }
}

/**
 * Delete only the two active Dreamscape slots (only the game save when `sharedKept`: another save slot of the journey
 * holds a save, and the records below are shared with it) after checking the confirmed snapshot, then this journey's other play
 * records on the device: the words learned that the English notes show (LOCAL_WORDS_KEY) and the lines read
 * (READ_LINES_KEY; 2026-11-11 user decision: 「保存データの消去」 erases everything of the play). The slot's 旅の思い出 (MEMORY_KEY) goes either way. Only the tab that holds
 * the journey writes them (journey-lock.ts), and the game reloads right after. Presentation settings stay.
 */
export function deleteSaveData(
  storage: StorageLike & { removeItem(key: string): void },
  expected: { game: string | null; learning: string | null; sharedKept?: boolean },
): SaveResult {
  try {
    if (
      storage.getItem(SAVE_KEY) !== expected.game ||
      storage.getItem(LEARNING_KEY) !== expected.learning ||
      (storage.otherSlotsInUse?.() ?? false) !== (expected.sharedKept ?? false)
    )
      return {
        ok: false,
        message:
          t("別のタブで保存データが更新されました。ページを読み込み直してからやり直してください。"),
      };
    const current = loadGame(storage);
    if (current.status === "invalid" && isKeptForOther(current)) return { ok: false, message: current.message };
    // Another slot still plays the journey: only this slot's save goes; the records the slots share stay.
    if (expected.sharedKept) {
      storage.removeItem(SAVE_KEY);
      storage.removeItem(MEMORY_KEY);
      return { ok: true };
    }
    storage.removeItem(LEARNING_KEY);
    try {
      storage.removeItem(SAVE_KEY);
    } catch {
      if (expected.learning !== null && storage.getItem(LEARNING_KEY) === null)
        storage.setItem(LEARNING_KEY, expected.learning);
      throw new Error("Could not remove game save");
    }
    storage.removeItem(LOCAL_WORDS_KEY);
    storage.removeItem(READ_LINES_KEY);
    storage.removeItem(MEMORY_KEY);
    return { ok: true };
  } catch {
    return {
      ok: false,
      message:
        t("消去できませんでした。保存状態を確認してからやり直してください。一部のデータが消去されている場合があります。"),
    };
  }
}
