import type { FieldRule } from "../src/content/catalog-rules";
import type { MergedCatalog } from "./catalog-merge";

// Splitting a value the game reads (a merged catalog as the generated mirror holds it, or a file content:build made from
// the catalogs) into the shared part and each journey's part (docs/15_JOURNEY_PACKS.md stage 2a): the game holds the
// shared part from its start and adds a journey's part when the journey opens (src/content/catalog-rules.ts
// addCatalogPart). The split follows the value's merge rule; which layer gives each item and key comes from `owners`.

/** The layer the shared part stands for (the core layer `content/`); a journey's layer is its ID. */
export const CORE_LAYER = "core";

/**
 * Which layers give what in a value: `name` is the dot-joined path of the list or record (as CatalogProvenance names
 * them), `index`/`key` the item's place in it.
 */
export type Owners = {
  /** The layer of the item at `index` of the list `name`. */
  item(name: string, index: number, item: unknown): string;
  /** The layers of `key` of the record `name` (more than one: each gives the same value). */
  key(name: string, key: string, value: unknown): readonly string[];
};

/** A value split by layer: the shared part (with every list and record of the value, empty when the core layer gives none of it) and each journey's. */
export type SplitValue = { shared: unknown; journeys: Map<string, unknown> };

const isRecord = (value: unknown): value is Record<string, unknown> => typeof value === "object" && value !== null && !Array.isArray(value);

/**
 * `value` split by `rule` and `owners`. A journey's part holds only what the journey gives (nothing: no part). Adding
 * each journey's part to the shared part in layer order (addCatalogPart) gives `value` again, its lists' items grouped
 * by layer (an item that a check added at the end, such as an encounter a place file inserts, comes with its own layer's).
 */
export function splitValue(value: unknown, rule: FieldRule, owners: Owners, name = ""): SplitValue {
  const journeys = new Map<string, unknown>();
  if (rule.mode === "concat") {
    if (!Array.isArray(value)) throw new Error(`Expected a list at ${name || "the top"}`);
    const shared: unknown[] = [];
    value.forEach((item, index) => {
      const layer = owners.item(name, index, item);
      if (layer === CORE_LAYER) shared.push(item);
      else {
        if (!journeys.has(layer)) journeys.set(layer, []);
        (journeys.get(layer) as unknown[]).push(item);
      }
    });
    return { shared, journeys };
  }
  if (rule.mode === "record" || rule.mode === "layers") {
    if (!isRecord(value)) throw new Error(`Expected a record at ${name || "the top"}`);
    const shared: Record<string, unknown> = {};
    for (const [key, entry] of Object.entries(value))
      for (const layer of rule.mode === "layers" ? [key] : owners.key(name, key, entry)) {
        const target = layer === CORE_LAYER ? shared : (journeys.get(layer) as Record<string, unknown> | undefined) ?? {};
        target[key] = entry;
        if (layer !== CORE_LAYER) journeys.set(layer, target);
      }
    return { shared, journeys };
  }
  if (rule.mode === "nested") {
    if (!isRecord(value)) throw new Error(`Expected an object at ${name || "the top"}`);
    const shared: Record<string, unknown> = {};
    for (const [key, entry] of Object.entries(value)) {
      const field = rule.fields[key];
      if (!field) throw new Error(`Unknown key ${name ? `${name}.` : ""}${key}`);
      const split = splitValue(entry, field, owners, name ? `${name}.${key}` : key);
      shared[key] = split.shared;
      for (const [layer, part] of split.journeys) {
        if (!journeys.has(layer)) journeys.set(layer, {});
        (journeys.get(layer) as Record<string, unknown>)[key] = part;
      }
    }
    return { shared, journeys };
  }
  // same, core: one value, the shared part's.
  return { shared: value, journeys };
}

/**
 * The owners of a merged catalog's value as its provenance gives them (`layerOfFile`: the layer of a source file). The
 * value may be the mirror's (an override, or the catalog in its schema's form): its lists keep the merged items in their
 * places (an item with an `id`, or an entry rule's `encounterId`, must keep its merged item's), and `extra` names the layer of what the override adds after
 * them or to a record. Throws for anything it cannot place.
 */
export function provenanceOwners(kind: string, merged: MergedCatalog, layerOfFile: (file: string) => string,
  extra: Partial<Owners> = {}): Owners {
  const { provenance } = merged;
  const mergedAt = (name: string): unknown => name.split(".").reduce<unknown>((node, key) => (isRecord(node) ? node[key] : undefined), merged.value);
  return {
    item(name, index, item) {
      const files = provenance.items[name] ?? [];
      if (index < files.length) {
        const before = (mergedAt(name) as unknown[] | undefined)?.[index];
        const id = (node: unknown) => (isRecord(node) ? [node.id, node.encounterId].find((key) => typeof key === "string") : undefined);
        if (id(item) !== undefined && id(before) !== undefined && id(item) !== id(before))
          throw new Error(`${kind}: ${name}[${index}] is ${id(item)} in the written catalog but ${id(before)} in the merged sources`);
        return layerOfFile(files[index]);
      }
      if (extra.item) return extra.item(name, index, item);
      throw new Error(`${kind}: cannot tell which layer gives ${name}[${index}]`);
    },
    key(name, key, value) {
      const file = provenance.keys[name]?.[key];
      if (file !== undefined) return [...new Set([file, ...(provenance.equalKeys?.[name]?.[key] ?? [])].map(layerOfFile))];
      if (extra.key) return extra.key(name, key, value);
      throw new Error(`${kind}: cannot tell which layer gives ${name}.${key}`);
    },
  };
}
