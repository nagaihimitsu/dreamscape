import { afterEach, beforeEach, describe, expect, it } from "vitest";
import { mkdtemp, rm } from "node:fs/promises";
import path from "node:path";
import { tmpdir } from "node:os";
import { buildContent } from "../../scripts/content-pipeline";
import { changeCatalogEntry, prepareContentFixture } from "./test-fixtures";

type Destination = {
  id: string; cityId: string; backgroundId: string;
  facts: { publisher: string; title: string; url: string; checkedAt: string; claimType: string; claimJa: string }[];
};
let fixture: string;
beforeEach(async () => {
  fixture = await mkdtemp(path.join(tmpdir(), "dreamscape-date-destination-"));
  await prepareContentFixture(fixture);
});
afterEach(async () => { await rm(fixture, { recursive: true, force: true }); });

// Each change starts again from the repository's copy of the layer file that
// holds the entry, so every edit below makes exactly one defect.
const editScalaDestination = (change: (destination: Destination, catalog: { destinations: Destination[] }) => void) =>
  changeCatalogEntry<Destination>(fixture, "romance/date_destinations.json", "destinations", "milano_la_scala", change);

describe("date destination content references", () => {
  it("accepts the three places without making them tourism/battle landmarks", async () => {
    const result = await buildContent(fixture, false);
    for (const id of ["milano_la_scala", "milano_brera", "milano_navigli"])
      expect(result.tourism.landmarks.some((landmark) => landmark.id === id)).toBe(false);
  });

  it("rejects duplicate destination IDs", async () => {
    await editScalaDestination((destination, catalog) => { catalog.destinations.push({ ...destination }); });
    await expect(buildContent(fixture, false)).rejects.toThrow("Duplicate date destination ID");
  });

  // Stage 4b: the date catalog is gone (a date is a scene), so no date names a destination; the destination itself is still checked.
  it("rejects a destination of an unknown city", async () => {
    await editScalaDestination((destination) => { destination.cityId = "unknown_city"; });
    await expect(buildContent(fixture, false)).rejects.toThrow("Unknown date destination city: milano_la_scala/unknown_city");
  });

  it("rejects an unregistered background", async () => {
    await editScalaDestination((destination) => { destination.backgroundId = "missing_background"; });
    await expect(buildContent(fixture, false)).rejects.toThrow("Unknown date destination background");
  });

  it("rejects malformed source URL, date and claim classification", async () => {
    await editScalaDestination((destination) => { destination.facts[0].url = "not-a-url"; });
    await expect(buildContent(fixture, false)).rejects.toThrow(/url[\s\S]*Invalid URL/);
    await editScalaDestination((destination) => { destination.facts[0].checkedAt = "not-a-date"; });
    await expect(buildContent(fixture, false)).rejects.toThrow(/checkedAt[\s\S]*Invalid ISO date/);
    await editScalaDestination((destination) => { destination.facts[0].claimType = "unknown"; });
    await expect(buildContent(fixture, false)).rejects.toThrow(/claimType[\s\S]*Invalid option/);
  });
});
