import { afterEach, beforeEach, describe, expect, it } from "vitest";
import { mkdtemp, readFile, rm, writeFile } from "node:fs/promises";
import { tmpdir } from "node:os";
import path from "node:path";
import { Story } from "inkjs";
import { buildContent } from "../../scripts/content-pipeline";
import { changeCatalogEntry, placeKnot, prepareContentFixture, replaceFixtureFile, sceneStory, storySourceFile } from "./test-fixtures";
import catalogData from "./generated/content/tourism/catalog.json";
import type { TourismCatalog } from "./tourism-schemas";
import { resolvePublicFile } from "../../scripts/public-assets";

let fixture: string;
// The Last Supper's guide: a plain knot of its place file that the landmark's scene calls (docs/17 stage 3b).
const guidePath = storySourceFile("places/milano_last_supper");
const guideKnot = "last_supper_guide";
// The Last Supper landmark, its first clues and an image asset.
const assetId = "darsena_finale_photo";
const landmarkId = "last_supper";
const clueIds = ["last_supper_perspective", "last_supper_apostle_groups", "last_supper_technique_card"] as const;
beforeEach(async () => {
  fixture = await mkdtemp(path.join(tmpdir(), "dreamscape-tourism-content-"));
  await prepareContentFixture(fixture);
});
afterEach(async () => {
  await rm(fixture, { recursive: true, force: true });
});

type Asset = TourismCatalog["assets"][number];
type Landmark = TourismCatalog["landmarks"][number];
type Clue = TourismCatalog["clues"][number];
/** Change one tourism entry, starting again from the repository's catalog. */
function changeEntry(key: "assets", id: string, change: (entry: Asset, catalog: TourismCatalog) => void): Promise<void>;
function changeEntry(key: "landmarks", id: string, change: (entry: Landmark, catalog: TourismCatalog) => void): Promise<void>;
function changeEntry(key: "clues", id: string, change: (entry: Clue, catalog: TourismCatalog) => void): Promise<void>;
function changeEntry(key: string, id: string, change: (entry: never, catalog: TourismCatalog) => void) {
  return changeCatalogEntry(fixture, "tourism/catalog.json", key, id, change);
}
const clue = (catalog: TourismCatalog, id: string) => catalog.clues.find((entry) => entry.id === id)!;

describe("tourism content contract", () => {
  it("compiles a short guide in the landmark's scene, four visual discoveries and three unpositioned research cards", async () => {
    const result = await buildContent(fixture);
    expect(result.routes).toBeGreaterThanOrEqual(105);
    expect(
      result.tourism.clues.filter(
        (clue) => clue.landmarkId === "last_supper" && clue.kind === "hotspot",
      ),
    ).toHaveLength(4);
    expect(
      result.tourism.clues.filter(
        (clue) => clue.landmarkId === "last_supper" && clue.kind === "document",
      ),
    ).toEqual([
      // The technique card, and the two cards for what the photo cannot show (the room's windows, Matthew's gesture; 2026-11-13).
      expect.objectContaining({ id: "last_supper_technique_card", region: null }),
      expect.objectContaining({ id: "last_supper_real_windows", region: null }),
      expect.objectContaining({ id: "last_supper_matthew", region: null }),
    ]);
    // The landmark's scene, started at its knot as the game starts it, reads its guide first (-> last_supper_guide ->) and stops at
    // its observation (-> observe ->: the call's choice).
    const knot = result.tourism.landmarks.find((landmark) => landmark.id === landmarkId)!.sceneId!;
    const story = new Story(sceneStory(result, knot));
    story.ChoosePathString(knot);
    story.variablesState.$("heroine_name", "紫乃");
    story.variablesState.$("player_address", "航さん");
    const lines: string[] = [];
    while (story.canContinue) lines.push(story.Continue() ?? "");
    expect(lines.join("\n")).toContain("紫乃");
    // The current guide does not address the player in every scene, but the
    // user-selected name remains available to any line that uses it.
    expect(story.variablesState.$("player_address")).toBe("航さん");
    expect(lines.length).toBeLessThanOrEqual(8);
    expect(story.currentChoices.map((choice) => choice.text)).toEqual(["observe"]);

  });

  it("requires image credits, a source, rights and a checked date", async () => {
    await changeEntry("assets", assetId, (asset) => {
      asset.licenseName = "";
    });
    await expect(buildContent(fixture, false)).rejects.toThrow(/licenseName[\s\S]*Too small: expected string to have >=1 characters/);
    await changeEntry("assets", assetId, (asset) => {
      asset.sourceUrl = "not-a-source";
    });
    await expect(buildContent(fixture, false)).rejects.toThrow(/sourceUrl[\s\S]*Invalid URL/);
    await changeEntry("assets", assetId, (asset) => {
      asset.checkedAt = "unknown";
    });
    await expect(buildContent(fixture, false)).rejects.toThrow(/checkedAt[\s\S]*Invalid ISO date/);
  });

  it("rejects image dimensions that disagree with the registered file", async () => {
    await changeEntry("assets", assetId, (asset) => {
      asset.width += 1;
    });
    await expect(buildContent(fixture, false)).rejects.toThrow("Tourism image dimensions do not match");
  });

  it("rejects unsafe image paths and missing or non-image assets", async () => {
    await changeEntry("assets", assetId, (asset) => {
      asset.path = "../README.md";
    });
    await expect(buildContent(fixture, false)).rejects.toThrow(/must match pattern \/\^assets/);
    await changeEntry("assets", assetId, (asset) => {
      asset.path = "assets/tourism/missing.webp";
    });
    await expect(buildContent(fixture, false)).rejects.toThrow("Missing public file: assets/tourism/missing.webp（journeys/milano/content/photos/tourism/missing.webp、その都市だけの写真なら journeys/milano/content/cities/<都市>/photos/tourism/missing.webp に置いてください）");
    await changeEntry("assets", assetId, () => {});
    await replaceFixtureFile(
      resolvePublicFile(fixture, catalogData.assets.find((asset) => asset.id === assetId)!.path),
      "not an image",
    );
    await expect(buildContent(fixture, false)).rejects.toThrow(
      "Invalid tourism image",
    );
  });

  it("rejects regions outside the image and zero-sized regions", async () => {
    await changeEntry("clues", clueIds[0], (clue) => {
      clue.region!.x = 0.9;
    });
    await expect(buildContent(fixture, false)).rejects.toThrow(
      "exceeds image bounds",
    );
    await changeEntry("clues", clueIds[0], (clue) => {
      clue.region!.width = 0;
    });
    await expect(buildContent(fixture, false)).rejects.toThrow(/width[\s\S]*Too small: expected number to be >0/);
  });

  it("keeps nonvisual research cards separate from image hotspots", async () => {
    await changeEntry("clues", clueIds[2], (card, catalog) => {
      card.region = clue(catalog, clueIds[0]).region;
    });
    await expect(buildContent(fixture, false)).rejects.toThrow(
      "document cards must not have one",
    );
    await changeEntry("clues", clueIds[0], (clue) => {
      clue.region = null;
    });
    await expect(buildContent(fixture, false)).rejects.toThrow(
      "Hotspots need a region",
    );
  });

  it.each(["id", "factId"] as const)(
    "rejects duplicate clue %s",
    async (field) => {
      await changeEntry("clues", clueIds[1], (second, catalog) => {
        second[field] = clue(catalog, clueIds[0])[field];
      });
      await expect(buildContent(fixture, false)).rejects.toThrow(
        "Duplicate tourism",
      );
    },
  );

  it("rejects unknown city, image and quiz scene references", async () => {
    for (const [field, message] of [
      ["cityId", "Unknown tourism city/landmark"],
      ["imageAssetId", "Unknown tourism imageAssetId: last_supper"],
      ["sceneId", "A landmark's scene: names a # scene without # at: of its city: last_supper names missing"],
    ] as const) {
      await changeEntry("landmarks", landmarkId, (landmark) => {
        landmark[field] = "missing";
      });
      await expect(buildContent(fixture, false)).rejects.toThrow(message);
    }
  });

  it("requires each clue to belong to its registered landmark", async () => {
    await changeEntry("landmarks", landmarkId, (landmark) => {
      landmark.clueIds.push("missing");
    });
    await expect(buildContent(fixture, false)).rejects.toThrow(
      "Unknown or mismatched tourism clue",
    );
    await changeEntry("landmarks", landmarkId, (landmark) => {
      landmark.clueIds.pop();
    });
    await expect(buildContent(fixture, false)).rejects.toThrow(
      "Unlisted tourism clue",
    );
    await changeEntry("clues", clueIds[0], (clue) => {
      clue.landmarkId = "elsewhere";
    });
    await expect(buildContent(fixture, false)).rejects.toThrow(
      "Unknown or mismatched tourism clue",
    );
  });

  it("checks related quiz question references without changing the quiz answers", async () => {
    await changeEntry("clues", clueIds[0], (clue) => {
      clue.relatedQuestionIds = ["missing_question"];
    });
    await expect(buildContent(fixture, false)).rejects.toThrow(
      "Unknown related tourism question",
    );
  });

  it("warns about an explanation without Japanese (data-language) and requires a known claim classification", async () => {
    await changeEntry("clues", clueIds[0], (clue) => {
      clue.descriptionJa = "Just look here.";
    });
    const warnings = (await buildContent(fixture, false)).warnings.filter((warning) => warning.kind === "data-language");
    expect(warnings).toHaveLength(1);
    expect(warnings[0].message).toMatch(/^日本語の欄に日本語がありません：.+ の clues\[\d+\]\.descriptionJa「Just look here\.」/u);
    await changeEntry("clues", clueIds[0], (clue) => {
      (clue.sources[0] as { claimType: string }).claimType = "maybe_true";
    });
    await expect(buildContent(fixture, false)).rejects.toThrow(/claimType[\s\S]*Invalid option/);
    await changeEntry("clues", clueIds[0], (clue) => {
      clue.sources = [];
    });
    await expect(buildContent(fixture, false)).rejects.toThrow(/sources[\s\S]*Too small: expected array to have >=1 items/);
  });

  it("forbids Ink effects in a guide's knot, accepts choices and English prose there (read in the landmark's scene)", async () => {
    // The guide's knot ends with ->-> (the landmark's scene calls it: -> last_supper_guide ->; docs/17 stage 3b): lines go before it.
    const original = await readFile(path.join(fixture, guidePath), "utf8");
    const { text } = placeKnot(original, guideKnot);
    const withGuideEnd = (lines: string) => original.replace(text, text.replace(/->->(\s*)$/u, `${lines}\n->->$1`));
    await writeFile(path.join(fixture, guidePath), withGuideEnd("# effect: common_date_first_playful\n余韻。"));
    // The place file's reader stops an effect tag on a line of the guide's knot (A7).
    await expect(buildContent(fixture, false)).rejects.toThrow(
      `# effect: common_date_first_playful is on an ordinary line of ${guideKnot}`,
    );
    await writeFile(path.join(fixture, guidePath), withGuideEnd("* [選ぶ]\n    次へ。\n-"));
    await expect(buildContent(fixture, false)).resolves.toBeDefined();
    await writeFile(path.join(fixture, guidePath), withGuideEnd("Look at this painting."));
    // Any language may be written (decision 28).
    await expect(buildContent(fixture, false)).resolves.toBeDefined();
  });
});
