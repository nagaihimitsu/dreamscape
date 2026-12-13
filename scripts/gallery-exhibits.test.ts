import path from "node:path";
import { describe, expect, it } from "vitest";
import type { Exhibit, ListedExhibit } from "../src/content/exhibits";
import type { ContentSources } from "./content-sources";
import { checkExhibitTags, exhibitsOf, exhibitWarnings } from "./gallery-exhibits";

// content:build's checks of 旅の展示室 (2026-12-13 user decision): only what would break the screen or the save (an unknown
// exhibit, another journey's, an unregistered picture, a focus outside the picture or with no exhibit, an ID twice), and the
// note of an exhibit no line shows.

const root = path.resolve("/repo");
const folder = (id: string) => path.join(root, "journeys", id, "content");
const layers = [{ id: "core", directory: path.join(root, "content") }, { id: "sample_trip", directory: folder("sample_trip") },
  { id: "milano", directory: folder("milano") }];
const exhibit = (id: string, imageId = "smp_img_stone"): Exhibit =>
  ({ id, nameJa: "扉石", placeJa: "時計塔の扉の上", descriptionJa: ["石の板です。"], imageId });
const sourcesOf = (files: string[]) => ({ root, layers, catalogs: { "gallery/exhibits.json": { provenance: { items: { exhibits: files } } } } }) as
  unknown as Pick<ContentSources, "root" | "layers" | "catalogs">;
const SAMPLE_FILE = path.join(folder("sample_trip"), "cities/mihon/mihon.ink");
const MILANO_FILE = path.join(folder("milano"), "cities/milano/milano.ink");

describe("the exhibits of the catalogs", () => {
  it("are listed with the journey whose folder writes them", () => {
    expect(exhibitsOf(sourcesOf([SAMPLE_FILE, MILANO_FILE]), [exhibit("smp_exhibit_stone"), exhibit("mil_exhibit_supper", "mil_img_supper")],
      new Set(["smp_img_stone", "mil_img_supper"]))).toEqual([
      { ...exhibit("smp_exhibit_stone"), journeyId: "sample_trip" },
      { ...exhibit("mil_exhibit_supper", "mil_img_supper"), journeyId: "milano" },
    ]);
  });

  it("stop the build for an ID twice (also in two journeys) and a picture tourism/catalog.json does not register", () => {
    expect(() => exhibitsOf(sourcesOf([SAMPLE_FILE, MILANO_FILE]), [exhibit("smp_exhibit_stone"), exhibit("smp_exhibit_stone")],
      new Set(["smp_img_stone"]))).toThrow("同じIDの展示が2つあります");
    expect(() => exhibitsOf(sourcesOf([SAMPLE_FILE]), [exhibit("smp_exhibit_stone", "smp_img_gone")], new Set(["smp_img_stone"])))
      .toThrow("展示の写真が登録されていません：journeys/sample_trip/content/cities/mihon/mihon.ink の \"smp_exhibit_stone\" の image \"smp_img_gone\"");
  });
});

describe("the # exhibit: and # exhibit_focus: tags of a story", () => {
  const journeys = new Map([["smp_exhibit_stone", "sample_trip"], ["mil_exhibit_supper", "milano"]]);
  const check = (source: string) => () => checkExhibitTags(`=== smp_k ===\n${source}\n-> END\n`, "sample_trip", journeys);

  it("pass an exhibit of the journey, with a focus on its line (the same tag line or another before the text) or none", () => {
    expect(check("# exhibit: smp_exhibit_stone # exhibit_focus: 0.1 0.2 0.3 0.4\n石の板。")).not.toThrow();
    expect(check("# exhibit: smp_exhibit_stone\n# exhibit_focus: 0 0 1 1\n石の板。\n# exhibit: smp_exhibit_stone\n文字。")).not.toThrow();
    expect(check("石の板。 # exhibit: smp_exhibit_stone # exhibit_focus: 0.5 0.5 0.5 0.5")).not.toThrow();
  });

  it("stop the build for an exhibit missing, unknown or another journey's", () => {
    expect(check("# exhibit:\n石の板。")).toThrow("展示の ID がありません：knot smp_k の2行目");
    expect(check("# exhibit: smp_exhibit_gone\n石の板。")).toThrow("旅の展示室の展示がありません");
    expect(check("# exhibit: mil_exhibit_supper\n晩餐。")).toThrow("ほかの旅行編の展示です");
    expect(check("# exhibit: smp_exhibit_stone\n# exhibit: smp_exhibit_stone\n石の板。")).toThrow("1つの行に # exhibit: が2つあります");
    expect(check("# exhibit: smp_exhibit_stone # exhibit_focus: 0 0 1 1 # exhibit_focus: 0 0 1 1\n石の板。"))
      .toThrow("1つの行に # exhibit_focus: が2つあります");
  });

  it("stop the build for a focus that is not four numbers inside the picture, or has no exhibit on its line", () => {
    expect(check("# exhibit: smp_exhibit_stone # exhibit_focus: 0.1 0.2 0.3\n石の板。")).toThrow("4つの数");
    expect(check("# exhibit: smp_exhibit_stone # exhibit_focus: 0.8 0.2 0.3 0.4\n石の板。")).toThrow("写真の外");
    expect(check("# exhibit_focus: 0.1 0.2 0.3 0.4\n石の板。")).toThrow("展示のない # exhibit_focus: です");
    expect(check("# exhibit: smp_exhibit_stone\n石の板。\n# exhibit_focus: 0.1 0.2 0.3 0.4\n文字。")).toThrow("展示のない # exhibit_focus: です");
  });
});

describe("the notes of 旅の展示室", () => {
  it("name an exhibit no line of its journey shows (a tag in another journey's story does not count)", () => {
    const listed = (id: string, journeyId: string): ListedExhibit => ({ ...exhibit(id), journeyId });
    const sources = { storyFiles: [{ layer: "sample_trip", source: "# exhibit: smp_exhibit_stone\n石の板。" },
      { layer: "milano", source: "# exhibit: smp_exhibit_door\n扉。" }] } as unknown as Pick<ContentSources, "storyFiles">;
    expect(exhibitWarnings(sources, [listed("smp_exhibit_stone", "sample_trip"), listed("smp_exhibit_door", "sample_trip")]))
      .toEqual([expect.objectContaining({ kind: "exhibit", message: expect.stringContaining("どの行にも札がない展示です：旅行編 sample_trip の \"smp_exhibit_door\"") })]);
  });
});
