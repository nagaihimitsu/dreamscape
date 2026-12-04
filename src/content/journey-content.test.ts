import { afterEach, beforeEach, describe, expect, it } from "vitest";
import { mkdtemp, readFile, rm, writeFile } from "node:fs/promises";
import { tmpdir } from "node:os";
import path from "node:path";
import { buildContent } from "../../scripts/content-pipeline";
import { changeCatalogEntry, placeKnot, prepareContentFixture, storySourceFile } from "./test-fixtures";
import { validateJourney } from "../../scripts/journey-validation";
import { journeySchema } from "./journey-schemas";
import { battleCatalogSchema } from "./schemas";
import { tourismCatalogSchema } from "./tourism-schemas";
import { getCities } from ".";
// Read-only data comes from the generated mirror; fixture edits use changeCatalogEntry.
import journeyData from "./generated/content/progression/journey.json";
import cityData from "./generated/content/cities/milano.json";
import battleData from "./generated/content/battles/catalog.json";
import tourismData from "./generated/content/tourism/catalog.json";

let fixture: string;
beforeEach(async () => {
  fixture = await mkdtemp(path.join(tmpdir(), "dreamscape-journey-content-"));
  await prepareContentFixture(fixture);
});
afterEach(async () => {
  await rm(fixture, { recursive: true, force: true });
});

type JourneyTestData = typeof journeyData;
const copyJourney = (): JourneyTestData => structuredClone(journeyData);

type Episode = JourneyTestData["episodes"][number];
/** The first Milan episode, edited wherever its content layer keeps it. */
const episodeId = "milano_duomo_episode";
function changeEpisode(change: (episode: Episode) => void) {
  return changeCatalogEntry(fixture, "progression/journey.json", "episodes", episodeId, change);
}

/** Route checks do not need to recompile every unrelated Ink file. */
function checkJourney(change: (data: JourneyTestData) => void): void {
  const data = copyJourney();
  data.episodes = data.episodes.filter((episode) => episode.cityId === cityData.id);
  const landmarkIds = new Set(cityData.landmarkIdsPlanned);
  data.storyBattles = data.storyBattles.filter((entry) => {
    const battle = battleData.battles.find((battle) => battle.id === entry.battleId);
    return !!battle?.landmarkId && landmarkIds.has(battle.landmarkId);
  });
  change(data);
  validateJourney(
    journeySchema.parse(data),
    cityData,
    tourismCatalogSchema.parse(tourismData).landmarks,
    battleCatalogSchema.parse(battleData).battles,
  );
}

describe("integrated journey content contract", () => {
  it("connects four ordered landmarks and a separate city finale", async () => {
    const result = await buildContent(fixture, false);
    const stops = result.journey.episodes.filter(
      (episode) => episode.cityId === cityData.id && episode.kind !== "city_finale",
    );
    // In the order the entries are written (docs/16 stage 4c-2): the play order is the map's.
    expect(stops.map((episode) => episode.landmarkId).sort()).toEqual([
      "castello_sforzesco", "duomo_milano", "galleria_vittorio_emanuele_ii", "last_supper",
    ]);
    // Milan's entries only: other journeys add their own story battles.
    const milanLandmarks = new Set(result.tourism.landmarks.filter((landmark) => landmark.cityId === cityData.id).map((landmark) => landmark.id));
    const milanBattles = new Set(result.battles.filter((battle) => battle.landmarkId ? milanLandmarks.has(battle.landmarkId) : battle.cityId === cityData.id)
      .map((battle) => battle.id));
    expect(result.journey.storyBattles.map((entry) => entry.battleId).filter((id) => milanBattles.has(id)).sort()).toEqual([
      "milano_brera_c01", "milano_la_scala_b01",
    ]);
    const finale = result.journey.episodes.find(
      (episode) => episode.cityId === cityData.id && episode.kind === "city_finale",
    )!;
    expect(finale.landmarkId).toBeNull();
    expect([...finale.requiredEpisodeIds].sort()).toEqual(stops.map((episode) => episode.id).sort());
    expect(finale.epilogueStoryId).toBe("places/milano_darsena.milano_epilogue");
    expect(result.tourismGuides).toBe(result.tourism.landmarks.filter((landmark) => landmark.guideStoryId).length);
    const cityConversations = result.journey.episodes.filter((episode) => episode.epilogueStoryId).length +
      getCities().filter((city) => city.arrivalStoryId).length;
    expect(result.epilogueScenarios).toBe(8 * cityConversations);
  });

  it("requires an episode of the city to start without prerequisites", () => {
    expect(() => checkJourney((data) => {
      data.episodes.forEach((episode, index) => {
        delete episode.when;
        episode.requiredEpisodeIds = [data.episodes[(index + 1) % data.episodes.length].id];
      });
    })).toThrow("Entry episode must begin the route without prerequisites");
  });

  it("rejects duplicate episodes and ambiguous shared battles", () => {
    expect(() => checkJourney((data) => {
      data.episodes.push({ ...data.episodes[0] });
    })).toThrow(
      "Duplicate episode ID",
    );
    expect(() => checkJourney((data) => {
      data.episodes.push({ ...data.episodes[0], id: "another_episode" });
    })).toThrow(
      "Duplicate episode battle",
    );
  });

  it.each([
    ["cityId", "Unknown journey city"],
    ["landmarkId", "Episode tourism/battle mismatch: milano_duomo_episode"],
    ["battleId", "Episode tourism/battle mismatch: milano_duomo_episode"],
  ] as const)(
    "rejects an unknown episode %s",
    async (field, message) => {
      await changeEpisode((episode) => {
        episode[field] = "missing";
      });
      await expect(buildContent(fixture, false)).rejects.toThrow(message);
    },
  );

  it("keeps city completion, mandatory discoveries and affection out of the journey integration contract", async () => {
    await changeEpisode((episode) => {
      (episode as { kind: string }).kind = "city_clear";
    });
    await expect(buildContent(fixture, false)).rejects.toThrow(/kind[\s\S]*Invalid option/);
    await changeEpisode((episode) => {
      Object.assign(episode, { requiredDiscoveredClueIds: ["last_supper_light"] });
    });
    await expect(buildContent(fixture, false)).rejects.toThrow(/Unrecognized key: .*requiredDiscoveredClueIds/);
    await changeEpisode((episode) => {
      Object.assign(episode, { affectionDelta: 1 });
    });
    await expect(buildContent(fixture, false)).rejects.toThrow(/Unrecognized key: .*affectionDelta/);
  });

  it("keeps episode descriptions in editable data, warning when one has no Japanese (data-language)", async () => {
    await changeEpisode((episode) => {
      episode.clearDescriptionJa = "The city is complete.";
    });
    const warnings = (await buildContent(fixture, false)).warnings.filter((warning) => warning.kind === "data-language");
    expect(warnings).toHaveLength(1);
    expect(warnings[0].message).toMatch(/^日本語の欄に日本語がありません：.+ の episodes\[\d+\]\.clearDescriptionJa「The city is complete…」/u);
  });
});

describe("the main parts' shape and the progression check in the build (unified event design stage 2b)", () => {
  const changeFinale = (change: (episode: Episode) => void) =>
    changeCatalogEntry(fixture, "progression/journey.json", "episodes", "milano_finale", change);

  it("stops a city whose finale's when can never be met (check 9), and warns of one cleared only through the romance", async () => {
    await changeFinale((episode) => {
      episode.requiredEpisodeIds = [];
      Object.assign(episode, { when: { battlesPlayed: { city: "milano", atLeast: 9 } } });
    });
    await expect(buildContent(fixture, false)).rejects.toThrow(/No way to clear city milano: the map condition of the finale milano_finale can never be met/);
    // Each change starts from the repository's file (changeCatalogEntry), so it writes both fields again.
    await changeFinale((episode) => Object.assign(episode, { requiredEpisodeIds: [], when: { couple: true } }));
    const warnings = (await buildContent(fixture, false)).warnings.map((warning) => warning.kind);
    expect(warnings).toContain("romance-only-city");
  });

  // The scene items the build passes to the check (sceneItemsOf; the item design §2.5 7): Delhi's Jama Masjid battle scene gives the
  // carried attar (# on_done: item), Delhi's epilogue scene the carried wedding invitation, Agra's finale battle scene the petha.
  // Each finale is in its city's files: one call each (each starts from the repository's file, changeCatalogEntry).
  const changeGtFinales = async (whens: Record<string, (required: string[]) => unknown>) => {
    for (const [cityId, when] of Object.entries(whens))
      await changeCatalogEntry(fixture, "progression/journey.json", "episodes", `gt_${cityId}_finale`, (episode: Episode) => {
        Object.assign(episode, { when: when(episode.requiredEpisodeIds), requiredEpisodeIds: [] });
      });
  };
  const allOf = (required: string[], ...more: unknown[]) => ({ all: [...required.map((id) => ({ episodeCompleted: id })), ...more] });

  it("reads the items the scenes give: a carried item an earlier city's main battle gives is held some day (no stop, no Debug-start warning)", async () => {
    await changeGtFinales({ agra: (required) => allOf(required, { item: { id: "gt_delhi_rain_attar", is: "held" } }) });
    const warnings = (await buildContent(fixture, false)).warnings.map((warning) => warning.kind);
    expect(warnings).not.toContain("earlier-item-start");
  });

  it("stops a finale that needs an item only its own battle, or an earlier city's epilogue that never comes, gives", async () => {
    await changeGtFinales({ agra: (required) => allOf(required, { item: { id: "gt_agra_anwar_petha", is: "held" } }) });
    await expect(buildContent(fixture, false)).rejects.toThrow(/No way to clear city agra: /);
    await changeGtFinales({ agra: (required) => allOf(required, { item: { id: "gt_delhi_aman_wedding_invitation", is: "held" } }),
      delhi: () => ({ battlesPlayed: { city: "delhi", atLeast: 99 } }) });
    await expect(buildContent(fixture, false)).rejects.toThrow(/No way to clear city agra: /);
  });

  it("builds a landmark without a guide, and stops an encounter met while observing at one without an observation", async () => {
    await changeCatalogEntry(fixture, "tourism/catalog.json", "landmarks", "last_supper", (landmark: { guideStoryId?: string }) => {
      delete landmark.guideStoryId;
    });
    // The guide is a knot of the Last Supper's place file: with no catalog pointing at it, it goes too.
    const placeFile = path.join(fixture, storySourceFile("places/milano_last_supper"));
    await writeFile(placeFile, placeKnot(await readFile(placeFile, "utf8"), "last_supper_guide").without);
    const result = await buildContent(fixture, false);
    expect(result.tourism.landmarks.find((landmark) => landmark.id === "last_supper")?.guideStoryId).toBeUndefined();
    // Each change starts from the repository's file (changeCatalogEntry): the Last Supper's guide and its knot come back.
    await writeFile(placeFile, await readFile(path.resolve(storySourceFile("places/milano_last_supper")), "utf8"));
    await changeCatalogEntry(fixture, "tourism/catalog.json", "landmarks", "brera_case", (landmark: { observation?: boolean }) => {
      landmark.observation = false;
    });
    // The Brera student is a knot of Brera's place file, met after the observation (# priority: after observe).
    await expect(buildContent(fixture, false)).rejects.toThrow("# priority: after observe needs a landmark with a observation: brera_sitter at brera_case (A2)");
  });
});
