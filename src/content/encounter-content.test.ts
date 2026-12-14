import { beforeEach, afterEach, describe, expect, it } from "vitest";
import { mkdtemp, readFile, rm, writeFile } from "node:fs/promises";
import { tmpdir } from "node:os";
import path from "node:path";
import { buildContent } from "../../scripts/content-pipeline";
import { changeCatalogEntry, prepareContentFixture, storySourceFile } from "./test-fixtures";

let fixture: string;
beforeEach(async () => {
  fixture = await mkdtemp(path.join(tmpdir(), "dreamscape-encounter-content-"));
  await prepareContentFixture(fixture, { journeys: ["milano"] });
});
afterEach(async () => { await rm(fixture, { recursive: true, force: true }); });

describe("encounter build integration", () => {
  it("rejects an item icon that no public folder serves", async () => {
    await changeCatalogEntry(fixture, "encounters/catalog.json", "items", "mi_milano_blue_pick", (item) => {
      item.iconPath = "assets/items/missing.svg";
    });
    await expect(buildContent(fixture, false)).rejects.toThrow("encounter item mi_milano_blue_pick: Missing public file: assets/items/missing.svg（journeys/milano/content/photos/items/missing.svg、その都市だけの写真なら journeys/milano/content/cities/<都市>/photos/items/missing.svg に置いてください）");
  });

  it("rejects the item reader in a place file: its scenes read items with cond(\"item …\")", async () => {
    // The cafe date's place file (the query lands in its last knot, the Starbucks date). Since docs/17 stage 1-1 every scene is a
    // knot of a place file, and none receives the inventory through the item reader.
    const file = path.join(fixture, storySourceFile("places/mi_milano_roastery"));
    const source = await readFile(file, "utf8");
    await writeFile(file, `${source}\n{has_item_status("mi_milano_blue_pick", "gifted"): 持っています}\n`);
    await expect(buildContent(fixture, false)).rejects.toThrow(
      'A place file reads an item with cond("item <ID> held") (its condition), not with the item reader: places/mi_milano_roastery');
  });
});
