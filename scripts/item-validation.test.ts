import { describe, expect, it } from "vitest";
import journeyData from "../src/content/generated/content/progression/journey.json";
import { journeySchema } from "../src/content/journey-schemas";
import { validateItemContent } from "./item-validation";

const journey = journeySchema.parse(journeyData);
const item = (id: string, extra: object = {}) => ({ id, cityId: "milano", nameJa: "試験の品", descriptionJa: "試験の品。", ...extra });
const input = () => ({ items: [item("test_pick")], cityId: "milano", journey, sceneItems: { uses: ["test_pick"], sources: ["test_pick"] } });

describe("item content validation", () => {
  it("accepts an item with its source and its use", () => {
    expect(() => validateItemContent({ ...input(), hasNextCity: true })).not.toThrow();
  });

  it("refuses a duplicate item ID and an unknown city", () => {
    expect(() => validateItemContent({ ...input(), items: [item("test_pick"), item("test_pick")] })).toThrow("Duplicate item ID");
    expect(() => validateItemContent({ ...input(), items: [item("test_pick", { cityId: "unregistered_city" })] }))
      .toThrow("Unknown item city: test_pick/unregistered_city");
  });

  it("requires a source, and a use when the item may be left behind (not carried, a next city)", () => {
    expect(() => validateItemContent({ ...input(), sceneItems: { uses: ["test_pick"], sources: [] } })).toThrow("Item has no source: test_pick");
    const unused = { ...input(), sceneItems: { uses: [], sources: ["test_pick"] } };
    expect(() => validateItemContent({ ...unused, hasNextCity: true })).toThrow("Item has no use in its city: test_pick/milano");
    expect(() => validateItemContent(unused)).not.toThrow();
    expect(() => validateItemContent({ ...unused, hasNextCity: true, items: [item("test_pick", { carry: "journey" })] })).not.toThrow();
  });
});
