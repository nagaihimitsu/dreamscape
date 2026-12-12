import type { StorageLike } from "./keys";

// A per-device record of IDs, apart from the save (the lines read, the words of the country learned):
// `{ "schemaVersion": 1, "ids": [...] }` in one storage key. A failing or unreadable storage never stops play: the record
// then lives in this tab's memory only, and a stored record this build does not read is never overwritten (AGENTS.md).

/**
 * The IDs of a stored record, in order (each matching `id`; with `unique`, none twice); an empty slot holds none. Null
 * for a text this build does not read (kept as it is).
 */
export function parseIdList(raw: string | null, id: RegExp, unique = false): string[] | null {
  if (raw === null) return [];
  try {
    const data: unknown = JSON.parse(raw);
    if (!data || typeof data !== "object" || Array.isArray(data)) return null;
    const { schemaVersion, ids, ...other } = data as Record<string, unknown>;
    if (schemaVersion !== 1 || Object.keys(other).length || !Array.isArray(ids) ||
        !ids.every((item): item is string => typeof item === "string" && id.test(item)) || (unique && new Set(ids).size !== ids.length)) return null;
    return ids;
  } catch {
    return null;
  }
}

/** The stored text of a record. */
export function serializeIdList(ids: readonly string[]): string {
  return JSON.stringify({ schemaVersion: 1, ids });
}

/**
 * Open the record at `key` in `storage` (a journey's scoped storage, or Debug's isolated memory: Debug never reaches the
 * normal record). An empty slot starts a new record; a storage that cannot be read, or a record this build does not
 * read, gives an empty record kept in memory only (`writable` false: never written over the stored one).
 */
export function openIdList(storage: StorageLike, key: string, id: RegExp, unique = false): { ids: string[]; writable: boolean } {
  let raw: string | null;
  try {
    raw = storage.getItem(key);
  } catch {
    return { ids: [], writable: false };
  }
  const ids = parseIdList(raw, id, unique);
  return ids ? { ids, writable: true } : { ids: [], writable: false };
}

/** Write the record at `key` (only when it is `writable`); a full or blocked storage keeps it in this tab's memory. */
export function writeIdList(storage: StorageLike, key: string, ids: readonly string[], writable: boolean): void {
  if (!writable) return;
  try {
    storage.setItem(key, serializeIdList(ids));
  } catch {
    // Full or blocked storage: the record stays in this tab's memory.
  }
}
