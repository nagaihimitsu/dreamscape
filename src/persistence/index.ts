import { GAME_STATE_VERSION, validateGameState, type GameState } from "../domain";
import { getJourneyForCity } from "../content/journeys";

/** Logical slot names. Browser journeys map them to per-journey keys (journey-storage.ts);
 * isolated Debug/test storage uses them as they are. schemaVersion controls compatibility. */
export const SAVE_KEY = "dreamscape.save.v1";
export const LEARNING_KEY = "dreamscape.learning.v1";
/** The lines this device has read (read-skip, src/components/read-skip.ts): a per-device record apart from the save and notes. */
export const READ_LINES_KEY = "dreamscape.read-lines.v1";
/**
 * The words of the country this device has learned (`# local_word:`, src/features/learning/local-words.ts): a per-device
 * record apart from the save, shown in the English notes and removed with them by 「保存データの消去」.
 */
export const LOCAL_WORDS_KEY = "dreamscape.local-words.v1";
/**
 * 旅の思い出 (2026-11-19 user decision; docs/01 「クリア後・難易度・複数のセーブ」): the journey last finished in this slot,
 * kept as it was when 「もう一度この旅を」 started a new one, so its end roll, album, music room and numbers can be seen again.
 * One per save slot (a later finish replaces it); removed with the slot's save by 「保存データの消去」.
 */
export const MEMORY_KEY = "dreamscape.memory.v1";
/** The current format is validated, not automatically migrated from older versions. */
export const SUPPORTED_SAVE_VERSION = GAME_STATE_VERSION;

export interface StorageLike {
  getItem(key: string): string | null;
  setItem(key: string, value: string): void;
  physicalKey?(key: string): string;
  /** Absent for isolated debug/test storage; browser journey slots always set it. */
  journeyId?: string;
  /**
   * Whether another save slot of the journey holds a save (journey-storage.ts); absent for a storage of one slot. Its
   * English notes, read lines and words learned are shared by the slots, so deleting one slot's save keeps them then.
   */
  otherSlotsInUse?(): boolean;
}

export type LoadResult =
  | { status: "empty" }
  | { status: "loaded"; state: GameState }
  | { status: "invalid"; kind: "storage" | "newer" | "legacy" | "corrupt" | "journey"; message: string; raw: string | null };

export type SaveResult = { ok: true } | { ok: false; message: string };

export function parseGameState(raw: string): GameState {
  return validateGameState(JSON.parse(raw) as unknown);
}

const wrongJourneyMessage = "保存先の旅行編と現在地の旅行編が一致しないか、現在地を確認できません。元のデータは変更せず保護しています。";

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
        "このブラウザの保存領域を読み取れません。ブラウザの保存設定を確認してください。",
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
        "セーブを読み込めませんでした。保存データの形式を確認できません。元のデータは残っています。",
      raw,
    };
  }
  const version = typeof value === "object" && value !== null && "schemaVersion" in value
    ? value.schemaVersion : undefined;
  if (typeof version === "number" && Number.isInteger(version) && version > SUPPORTED_SAVE_VERSION) {
    return { status: "invalid", kind: "newer", raw,
      message: "このセーブは新しいバージョンで作成されています。アプリを更新してください。元のデータは残っています。" };
  }
  // Older versions are not migrated. The version number alone cannot rule out
  // a damaged file, so the notice says so and keeps the original untouched.
  // Game saves never carry a top-level `kind`; a snapshot that does (e.g. a
  // journey-preparation draft) is not an old game save and falls through to "corrupt".
  const otherSnapshot = typeof value === "object" && value !== null && "kind" in value;
  if (!otherSnapshot && typeof version === "number" && Number.isInteger(version) && version >= 1 && version < SUPPORTED_SAVE_VERSION) {
    return { status: "invalid", kind: "legacy", raw,
      message: `保存データの形式はバージョン${version}です。現在のバージョンでは読み込めません。データの破損によって読み込めない場合もあります。元のデータは残っています。` };
  }
  if (foreignSnapshot(storage, value)) return { status: "invalid", kind: "journey", raw, message: wrongJourneyMessage };
  try {
    return { status: "loaded", state: validateGameState(value) };
  } catch {
    return { status: "invalid", kind: "corrupt", raw,
      message: "セーブを読み込めませんでした。データが壊れているか、このバージョンに対応していません。元のデータは残っています。" };
  }
}

function serialize(state: GameState): string {
  return JSON.stringify(validateGameState(state));
}

/** Compare validated snapshots in the same schema order used for saving. */
export function sameGameState(left: GameState, right: GameState): boolean {
  return serialize(left) === serialize(right);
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
    const saved = loadGame(storage);
    if (saved.status === "invalid") {
      return {
        ok: false,
        message: "読み込めないセーブを保護するため、上書きしませんでした。",
      };
    }
    const current = saved.status === "loaded" ? serialize(saved.state) : null;
    // Re-saving the exact snapshot is harmless, including a repeated commit.
    if (current === raw) return { ok: true };
    const conflict =
      expectedPrevious !== undefined && current !== (expectedPrevious === null ? null : serialize(expectedPrevious));
    const stale =
      saved.status === "loaded" && state.revision <= saved.state.revision;
    if (conflict || stale) {
      return {
        ok: false,
        message:
          "別のタブでセーブが更新されています。上書きせずに保護しました。ロードして最新の場面から再開してください。",
      };
    }
    storage.setItem(SAVE_KEY, raw);
    return { ok: true };
  } catch {
    return {
      ok: false,
      message:
        "保存できませんでした。空き容量やブラウザの保存設定を確認して、もう一度お試しください。",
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
    if (saved.status === "invalid") return { ok: false, message: "読み込めないセーブを保護するため、上書きしませんでした。" };
    const current = saved.status === "loaded" ? serialize(saved.state) : null;
    if (current !== (expectedPrevious === null ? null : serialize(expectedPrevious)))
      return { ok: false, message: "別のタブでセーブが更新されています。上書きせずに保護しました。ロードして最新の場面から再開してください。" };
    storage.setItem(SAVE_KEY, serialize(next));
    return { ok: true };
  } catch {
    return { ok: false, message: "保存できませんでした。空き容量やブラウザの保存設定を確認して、もう一度お試しください。" };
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
      return { ok: false, message: "別のタブで旅の思い出が更新されています。ページを読み込み直してからやり直してください。" };
    return { ok: true };
  } catch {
    return { ok: false, message: "旅の思い出を保存できませんでした。空き容量やブラウザの保存設定を確認して、もう一度お試しください。" };
  }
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
    if (current.status === "invalid" && current.kind === "journey") return { ok: false, message: wrongJourneyMessage };
    if (expectedOriginal !== undefined && original !== expectedOriginal)
      return { ok: false, message: "別のタブでセーブが更新されています。ページを読み込み直してからやり直してください。" };
    if (original !== null) {
      const prefix = `${BACKUP_PREFIX}${Date.now()}`;
      let key = prefix;
      let suffix = 0;
      while (storage.getItem(key) !== null) key = `${prefix}.${++suffix}`;
      storage.setItem(key, original);
    }
    if (!writeIfUnchanged(storage, SAVE_KEY, original, replacement))
      return { ok: false, message: "別のタブでセーブが更新されています。上書きせずに保護しました。" };
    return { ok: true };
  } catch {
    return {
      ok: false,
      message:
        "元のセーブを残して新しく始める処理に失敗しました。ブラウザの保存設定を確認してください。",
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
          "別のタブで保存データが更新されました。ページを読み込み直してからやり直してください。",
      };
    const current = loadGame(storage);
    if (current.status === "invalid" && current.kind === "journey") return { ok: false, message: wrongJourneyMessage };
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
        "消去できませんでした。保存状態を確認してからやり直してください。一部のデータが消去されている場合があります。",
    };
  }
}
