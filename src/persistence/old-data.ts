import { journeys } from "../content/journeys";
import { LEARNING_KEY, LOCAL_WORDS_KEY, MEMORY_KEY, READ_LINES_KEY, SAVE_KEY, isSaveBackupKey, loadGame, saveBackupTime } from "./index";
import { journeyPhysicalKey, parseJourneyPhysicalKey, type SaveSlot } from "./journey-storage";
import { runWithSlotLocks, slotLockName, type LockedRun, type LockManagerLike } from "./journey-lock";

import { t } from "../i18n";
/**
 * 「古い保存データの整理」 (Settings): which of this browser's Dreamscape keys the game no longer uses
 * and the player may remove, with what each one is and what removing it changes (AGENTS.md 「削除は
 * 対象キーと影響範囲を示し、明示確認と別タブ競合の保護を維持する」, docs/07 「古い保存データの整理」).
 *
 * Listed (each item = keys removed together):
 * - another journey's game save identified as an old version (loadGame `legacy`: from v1 to the one before GAME_STATE_VERSION);
 * - backups of unreadable saves (`….save.v1.backup.<time>[.<n>]`, as backupAndCreate names them),
 *   of every journey including this one;
 * - the keys Milan used before journeys had their own slots (`dreamscape.save.v1` with its backups,
 *   `dreamscape.learning.v1`);
 * - the keys of a journey this version does not have (its save with backups, its notes, its read
 *   lines (READ_LINES_KEY), its words learned (LOCAL_WORDS_KEY) and its 旅の思い出 (MEMORY_KEY, of every slot) each apart).
 * Each save slot (journey-storage.ts SAVE_SLOTS) of another journey is listed apart when it holds an old version.
 * Never listed: this journey's own save slots (the list of saves, its title and 「保存データの消去」 handle it), any game
 * save that loads in this version (also as a backup), another journey's save that is not an old
 * version (damaged, newer, preparation draft), the English notes, the read lines, the words learned and 旅の思い出 of a journey this version has,
 * the display settings, the remembered journey (`dreamscape.last-journey.v1`) and the journeys opened lately
 * (`dreamscape.recent-journeys.v1`), the journeys 「オフラインで遊ぶ」 keeps on the device (`dreamscape.offline.kept.v1`, a
 * hint for the title without a network), the Debug-mode switch, Debug's voice
 * speed and 撮影の形 (`dreamscape.debug-mode.v1`, `dreamscape.debug-voice-rate.v1`, `dreamscape.debug-shot.v1`, src/app/debug-mode.ts;
 * all per-device preferences), every key outside
 * the patterns above (other sites on the same origin included). Debug's play keeps its data in memory
 * only, so nothing of it is in browser storage.
 */

/** A journey of this version; a preparing one opens its 「公開をお待ちください」 page, not a game. */
export type KnownJourney = { id: string; nameJa: string; status: "available" | "preparing" };
export type OldDataContext = {
  journeys: readonly KnownJourney[];
  /** The journey open in this tab: its save slot is never listed and this tab already holds its lock. */
  currentJourneyId: string;
};

/**
 * The context the game lists with: every journey of this version, preparing ones included (their
 * preparation drafts and English notes belong to a journey this version has, so they are never
 * offered as 「この版にない旅行編」 keys), and the journey open in this tab.
 */
export function oldDataContext(currentJourneyId: string, catalog: readonly KnownJourney[] = journeys): OldDataContext {
  return { journeys: catalog, currentJourneyId };
}

export type OldDataKey = {
  key: string;
  /** What the key holds (Japanese, shown beside the key name). */
  noteJa: string;
  /** Characters of key and value: browser storage keeps them as UTF-16 (about 2 bytes each). */
  chars: number;
  /** When a backup was made (from its key), else null. */
  backedUpAt: number | null;
};
export type OldDataItem = {
  /**
   * What the item is: `old_version:<id>`, `backup:<id>`, `old_milano:save|learning`, `removed:<id>:save|learning|read_lines|local_words|memory`.
   * Stable for the same journey and kind; the keys under it may change between two readings.
   */
  id: string;
  titleJa: string;
  impactJa: string;
  keys: OldDataKey[];
  /**
   * The slot lock held while the keys are removed, so a tab that has the journey open (and may write
   * them) refuses the removal, and who would hold it (for that refusal); null when no tab of this
   * version can hold one (this tab already holds the current journey's lock; no version that used
   * the old Milan keys took a lock).
   */
  lock: { name: string; ownerJa: string } | null;
};

/** The browser storage the cleanup reads: every key of the origin and its value. */
export interface KeyedStorage {
  keys(): string[];
  getItem(key: string): string | null;
  removeItem(key: string): void;
}

export type OldDataListing = {
  context: OldDataContext;
  items: OldDataItem[];
  /** Every Dreamscape key's value when the list was read: removal checks that nothing changed since. */
  values: ReadonlyMap<string, string>;
};

const PREFIX = "dreamscape.";

/** Only `dreamscape.` keys are read; any other key of the origin is never looked at. */
export function readDreamscapeEntries(storage: KeyedStorage): Map<string, string> {
  const entries = new Map<string, string>();
  for (const key of storage.keys().filter((name) => name.startsWith(PREFIX)).sort()) {
    const value = storage.getItem(key);
    if (value !== null) entries.set(key, value);
  }
  return entries;
}

type SaveContent = { kind: "current" } | { kind: "old" | "newer"; version: number } | { kind: "unreadable" };

/** Read a game save as the game would (`journeyId` = the slot it is in; omitted = any journey). */
function describeSave(raw: string, journeyId?: string): SaveContent {
  const result = loadGame({ getItem: (key) => key === SAVE_KEY ? raw : null, setItem: () => { throw new Error("read only"); }, journeyId });
  // A save of the other language is a current save: it opens when the game is played in that language.
  if (result.status === "loaded" || (result.status === "invalid" && result.kind === "language")) return { kind: "current" };
  if (result.status === "invalid" && (result.kind === "legacy" || result.kind === "newer")) {
    const version = (JSON.parse(raw) as { schemaVersion: number }).schemaVersion;
    return { kind: result.kind === "legacy" ? "old" : "newer", version };
  }
  return { kind: "unreadable" };
}

const UNREADABLE_JA = t("読み込めないデータ");
/** A journey this version does not have: its save may be fine in a version that has the journey. */
const ABSENT_JOURNEY_SAVE_JA = t("この版では読み込めないセーブ");

function contentNote(content: SaveContent, unreadableJa = UNREADABLE_JA): string {
  switch (content.kind) {
    case "old": return t("バージョン{version}の旧版のセーブ", { version: content.version });
    case "newer": return t("新しい版（バージョン{version}）のセーブ", { version: content.version });
    default: return unreadableJa;
  }
}

/** A backup's time from its key: a journey slot's key is read back to the key the game wrote. */
const backupTime = (key: string): number | null => saveBackupTime(parseJourneyPhysicalKey(key)?.key ?? key);

const entry = (key: string, value: string, noteJa: string): OldDataKey =>
  ({ key, noteJa, chars: key.length + value.length, backedUpAt: backupTime(key) });

/** Game saves (slot or backup) that are not a save this version loads, with what each holds. */
function unusedSaves(entries: ReadonlyMap<string, string>, keys: readonly string[], unreadableJa = UNREADABLE_JA): OldDataKey[] {
  const listed: OldDataKey[] = [];
  for (const key of keys) {
    const value = entries.get(key)!;
    const content = describeSave(value);
    if (content.kind === "current") continue;
    const note = contentNote(content, unreadableJa);
    listed.push(entry(key, value, key.includes(".backup.") ? t("退避したデータ（{note}）", { note }) : note));
  }
  return listed;
}

/** What the player may remove now, in this order: the journeys of this version, Milan's old keys, removed journeys. */
export function listOldData(entries: ReadonlyMap<string, string>, context: OldDataContext): OldDataItem[] {
  const known = new Map(context.journeys.map((journey) => [journey.id, journey]));
  // `saves`: each save slot's game save, by slot (journey-storage.ts SAVE_SLOTS), slot 1 first.
  type JourneyKeys = { saves: Map<SaveSlot, string>; backups: string[]; learning?: string; readLines?: string; localWords?: string; memories: string[] };
  const byJourney = new Map<string, JourneyKeys>();
  for (const key of [...entries.keys()].sort((a, b) => (parseJourneyPhysicalKey(a)?.slot ?? 1) - (parseJourneyPhysicalKey(b)?.slot ?? 1))) {
    const parsed = parseJourneyPhysicalKey(key);
    if (!parsed) continue;
    const slot: JourneyKeys = byJourney.get(parsed.journeyId) ?? { saves: new Map(), backups: [], memories: [] };
    if (parsed.key === SAVE_KEY) slot.saves.set(parsed.slot, key);
    else if (parsed.key === LEARNING_KEY) slot.learning = key;
    else if (parsed.key === READ_LINES_KEY) slot.readLines = key;
    else if (parsed.key === LOCAL_WORDS_KEY) slot.localWords = key;
    else if (parsed.key === MEMORY_KEY) slot.memories.push(key);
    else if (isSaveBackupKey(parsed.key)) slot.backups.push(key);
    else continue;
    byJourney.set(parsed.journeyId, slot);
  }
  const items: OldDataItem[] = [];

  for (const journey of context.journeys) {
    const slot = byJourney.get(journey.id);
    if (!slot) continue;
    const current = journey.id === context.currentJourneyId;
    const lock = current ? null : { name: slotLockName(journeyPhysicalKey(journey.id, SAVE_KEY)), ownerJa: journey.nameJa };
    for (const [saveSlot, saveKey] of current ? [] : slot.saves) {
      const raw = entries.get(saveKey)!;
      const content = describeSave(raw, journey.id);
      // Slot 1 keeps the names of the time before slots (one save per journey); the others say their slot.
      const slotJa = saveSlot === 1 ? "" : String(saveSlot);
      if (content.kind === "old") items.push({
        id: saveSlot === 1 ? `old_version:${journey.id}` : `old_version:${journey.id}:slot${saveSlot}`, lock,
        titleJa: t("{journey}のセーブ{slot}（旧版）", { journey: journey.nameJa, slot: slotJa }),
        impactJa: t("{format}{effect}{learning}", {
          format: t("バージョン{version}の形式のため、今の版では再開できません。", { version: content.version }),
          effect: journey.status !== "available"
            ? t("{journey}は準備中で、今は遊べません。消去すると、遊べるようになったとき新しい旅から始まります。", { journey: journey.nameJa })
            : saveSlot === 1 ? t("消去すると、{journey}は次に開いたとき新しい旅から始まります。", { journey: journey.nameJa })
              : t("消去すると、{journey}のセーブ{slot}は次に開いたとき新しい旅から始まります。", { journey: journey.nameJa, slot: saveSlot }),
          learning: t("クイズと旅のことばの記録は消えません。"),
        }),
        keys: [entry(saveKey, raw, contentNote(content))],
      });
    }
    const backups = unusedSaves(entries, slot.backups);
    if (backups.length) items.push({
      id: `backup:${journey.id}`, lock,
      titleJa: t("{journey}のバックアップ（{count}件）", { journey: journey.nameJa, count: backups.length }),
      impactJa: t("読み込めなかったセーブを、新しく始める前に退避したものです。ゲームはバックアップを読み込みません。消去すると元のデータは取り出せなくなります。今のセーブとクイズと旅のことばの記録は消えません。"),
      keys: backups,
    });
  }

  // Milan before journeys had their own slots (no version that wrote these keys took a lock).
  const rootSaves = unusedSaves(entries, [...entries.keys()].filter((key) => key === SAVE_KEY || isSaveBackupKey(key)));
  if (rootSaves.length) items.push({
    id: "old_milano:save", lock: null,
    titleJa: t("以前のミラノ編のセーブ"),
    impactJa: t("旅行編ごとに保存先を分ける前の、ミラノ編のセーブです。今のゲームは読み込みません。今のミラノ編のセーブとクイズと旅のことばの記録は消えません。"),
    keys: rootSaves,
  });
  const rootNotes = entries.get(LEARNING_KEY);
  if (rootNotes !== undefined) items.push({
    id: "old_milano:learning", lock: null,
    titleJa: t("以前のミラノ編のクイズと旅のことばの記録"),
    impactJa: t("旅行編ごとに保存先を分ける前のクイズと旅のことばの記録です。今のゲームは読み込みません。消去すると、その記録と復習の印は戻せません。今のミラノ編のクイズと旅のことばの記録は消えません。"),
    keys: [entry(LEARNING_KEY, rootNotes, t("クイズと旅のことばの記録"))],
  });

  for (const [journeyId, slot] of [...byJourney].filter(([id]) => !known.has(id)).sort(([a], [b]) => a.localeCompare(b))) {
    const name = t("旅行編「{id}」", { id: journeyId });
    const lock = { name: slotLockName(journeyPhysicalKey(journeyId, SAVE_KEY)), ownerJa: name };
    const saves = unusedSaves(entries, [...slot.saves.values(), ...slot.backups], ABSENT_JOURNEY_SAVE_JA);
    if (saves.length) items.push({
      id: `removed:${journeyId}:save`, lock,
      titleJa: t("この版にない{name}のセーブ", { name }),
      impactJa: t("この版のゲームにない旅行編のため、読み込みません。その旅行編がある版で開くと使われることがあります。消去すると戻せません。"),
      keys: saves,
    });
    if (slot.learning !== undefined) items.push({
      id: `removed:${journeyId}:learning`, lock,
      titleJa: t("この版にない{name}のクイズと旅のことばの記録", { name }),
      impactJa: t("この版のゲームにない旅行編のクイズと旅のことばの記録です。今のゲームは読み込みません。消去すると、その記録と復習の印は戻せません。"),
      keys: [entry(slot.learning, entries.get(slot.learning)!, t("クイズと旅のことばの記録"))],
    });
    if (slot.readLines !== undefined) items.push({
      id: `removed:${journeyId}:read_lines`, lock,
      titleJa: t("この版にない{name}の既読の記録", { name }),
      impactJa: t("この版のゲームにない旅行編で読んだ台詞の記録です（高速送りが止まる所を決めます）。今のゲームは読み込みません。消去すると戻せません。"),
      keys: [entry(slot.readLines, entries.get(slot.readLines)!, t("既読の記録"))],
    });
    if (slot.localWords !== undefined) items.push({
      id: `removed:${journeyId}:local_words`, lock,
      titleJa: t("この版にない{name}の覚えたその国の言葉", { name }),
      impactJa: t("この版のゲームにない旅行編で覚えた、その国の言葉の記録です。今のゲームは読み込みません。消去すると戻せません。"),
      keys: [entry(slot.localWords, entries.get(slot.localWords)!, t("覚えたその国の言葉"))],
    });
    if (slot.memories.length) items.push({
      id: `removed:${journeyId}:memory`, lock,
      titleJa: t("この版にない{name}の旅の思い出", { name }),
      impactJa: t("この版のゲームにない旅行編で、終えた旅を残したものです。今のゲームは読み込みません。消去すると戻せません。"),
      keys: slot.memories.map((key) => entry(key, entries.get(key)!, t("旅の思い出"))),
    });
  }
  return items;
}

/** Read the list from browser storage; throws when the storage cannot be read. */
export function readOldData(storage: KeyedStorage, context: OldDataContext): OldDataListing {
  const values = readDreamscapeEntries(storage);
  return { context, items: listOldData(values, context), values };
}

/** The slot locks to hold while removing `items` (each once). */
export function oldDataLockNames(items: readonly OldDataItem[]): string[] {
  return [...new Set(items.flatMap((item) => item.lock === null ? [] : [item.lock.name]))].sort();
}

export type OldDataRemoval =
  | { ok: true; removedKeys: string[] }
  | { ok: false; message: string; removedKeys: string[] };

/**
 * Remove the chosen items' keys. All of them are checked first: if any key no longer holds the value
 * listed or is no longer listed as removable (another tab or screen may have written it since),
 * nothing is removed. Then the keys are removed in order; one that cannot be removed stops the rest,
 * and the result names it and the keys removed before it. Call it while holding `oldDataLockNames`
 * of the chosen items.
 */
export function removeOldData(storage: KeyedStorage, listing: OldDataListing, chosenIds: readonly string[]): OldDataRemoval {
  const chosen = listing.items.filter((item) => chosenIds.includes(item.id));
  if (!chosen.length) return { ok: false, message: t("消去するデータを選んでください。"), removedKeys: [] };
  const keys = chosen.flatMap((item) => item.keys.map((key) => key.key));
  try {
    const now = readDreamscapeEntries(storage);
    const removable = new Set(listOldData(now, listing.context).flatMap((item) => item.keys.map((key) => key.key)));
    if (keys.some((key) => now.get(key) !== listing.values.get(key) || !removable.has(key)))
      return { ok: false, removedKeys: [],
        message: t("一覧を開いた後に保存データが変わったため、何も消去しませんでした。一覧を読み直しました。選んだ内容を確かめてからやり直してください。") };
  } catch {
    return { ok: false, removedKeys: [], message: t("保存データを読み取れなかったため、何も消去しませんでした。ブラウザの保存設定を確認してください。") };
  }
  const removedKeys: string[] = [];
  for (const key of keys) {
    try {
      storage.removeItem(key);
    } catch {
      return { ok: false, removedKeys,
        message: t("{key} を消去できませんでした。{done}一覧を読み直したので、残っているものを確かめてください。", { key,
          done: removedKeys.length ? t("その前の{count}個のキーは消去しました。", { count: removedKeys.length }) : t("何も消去していません。") }) };
    }
    removedKeys.push(key);
  }
  return { ok: true, removedKeys };
}

/**
 * Remove the chosen items while this page holds the slot locks of those items only (oldDataLockNames):
 * a journey open in another tab refuses only a removal that touches its keys ("busy", nothing removed);
 * "unsupported" without Web Locks.
 */
export function removeChosenOldData(storage: KeyedStorage, locks: LockManagerLike | undefined, listing: OldDataListing,
  chosenIds: readonly string[]): Promise<LockedRun<OldDataRemoval>> {
  const chosen = listing.items.filter((item) => chosenIds.includes(item.id));
  return runWithSlotLocks(locks, oldDataLockNames(chosen), () => removeOldData(storage, listing, chosenIds));
}

/** Approximate size as the list shows it (UTF-16, rounded up to 0.1 KB). */
export function formatOldDataSize(chars: number): string {
  const tenths = Math.max(1, Math.ceil((chars * 2) / 102.4));
  return t("約{size} KB", { size: (tenths / 10).toFixed(1) });
}
