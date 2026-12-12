import { describe, expect, it } from "vitest";
import { mergeCatalog } from "./catalog-merge";
import { CORE_LAYER, provenanceOwners, splitValue } from "./catalog-split";
import { addCatalogPart, type CatalogRule, type FieldRule } from "../src/content/catalog-rules";

const RULE = {
  kind: "test/catalog.json",
  fields: {
    schemaVersion: { mode: "same" },
    items: { mode: "concat" },
    words: { mode: "record", equalDuplicates: true },
    play: { mode: "layers" },
    wardrobe: { mode: "nested", fields: { regions: { mode: "core" }, cities: { mode: "record" } } },
  },
} as const satisfies CatalogRule;
const TOP: FieldRule = { mode: "nested", fields: RULE.fields };

const sources = [
  { file: "content/test/catalog.json", core: true, layer: CORE_LAYER, data: {
    schemaVersion: 1, items: [{ id: "shared" }], words: { hello: "こんにちは" }, play: { title: "a" }, wardrobe: { regions: { x: 1 }, cities: {} },
  } },
  { file: "journeys/india/content/test/catalog.json", core: false, layer: "india", data: {
    schemaVersion: 1, items: [{ id: "red_fort" }, { id: "taj" }], words: { namaste: "ナマステ", hello: "こんにちは" }, play: { title: "b" },
    wardrobe: { cities: { delhi: ["kurta"] } },
  } },
  { file: "journeys/milano/content/test/catalog.json", core: false, layer: "milano", data: { schemaVersion: 1, items: [{ id: "duomo" }] } },
];
const layerOfFile = (file: string) => /^journeys\/([^/]+)\//u.exec(file)?.[1] ?? CORE_LAYER;

describe("splitting a catalog into the shared part and each journey's part (stage 2a)", () => {
  const merged = mergeCatalog(RULE, sources)!;
  const split = splitValue(merged.value, TOP, provenanceOwners(RULE.kind, merged, layerOfFile));

  it("keeps the shared part's single values and lists, and gives each journey only what it gives", () => {
    expect(split.shared).toEqual({
      schemaVersion: 1, items: [{ id: "shared" }], words: { hello: "こんにちは" }, play: { core: { title: "a" } },
      wardrobe: { regions: { x: 1 }, cities: {} },
    });
    expect(split.journeys.get("india")).toEqual({
      items: [{ id: "red_fort" }, { id: "taj" }], words: { namaste: "ナマステ", hello: "こんにちは" }, play: { india: { title: "b" } },
      wardrobe: { cities: { delhi: ["kurta"] } },
    });
    expect(split.journeys.get("milano")).toEqual({ items: [{ id: "duomo" }] });
  });

  it("gives the merged catalog again when the journeys' parts are added to the shared part in layer order", () => {
    const value = structuredClone(split.shared);
    for (const layer of ["india", "milano"]) addCatalogPart(value, structuredClone(split.journeys.get(layer)), TOP);
    expect(value).toEqual(merged.value);
  });

  it("adds a journey's part in place: what reads a list keeps the same list", () => {
    const value = structuredClone(split.shared) as { items: unknown[] };
    const items = value.items;
    addCatalogPart(value, split.journeys.get("milano"), TOP);
    expect(value.items).toBe(items);
    expect(items).toEqual([{ id: "shared" }, { id: "duomo" }]);
  });

  it("places what a check adds after the merged items by the layer it names, and stops at an item it cannot place", () => {
    const written = { ...(merged.value as object), items: [...(merged.value as { items: unknown[] }).items, { id: "inserted", layer: "milano" }] };
    const owners = provenanceOwners(RULE.kind, merged, layerOfFile, { item: (_name, _index, item) => (item as { layer: string }).layer });
    expect(splitValue(written, TOP, owners).journeys.get("milano")).toEqual({ items: [{ id: "duomo" }, { id: "inserted", layer: "milano" }] });
    expect(() => splitValue(written, TOP, provenanceOwners(RULE.kind, merged, layerOfFile))).toThrow("cannot tell which layer gives items[4]");
    const moved = { ...(merged.value as object), items: [{ id: "taj" }, { id: "shared" }, { id: "red_fort" }, { id: "duomo" }] };
    expect(() => splitValue(moved, TOP, provenanceOwners(RULE.kind, merged, layerOfFile))).toThrow("items[0] is taj in the written catalog but shared");
  });
});
