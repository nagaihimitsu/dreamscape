import { afterEach, beforeEach, describe, expect, it } from "vitest";
import { cityContents, episodes, presentation, scenes, stories, tagContext } from "../content";
import { encounters } from "../content/encounters";
import { getEpisodeAvailability, isEpisodeUnlocked } from "./chapter";
import { isTravelEventUnlocked } from "./travel-game";
import { getObservationSceneAvailability, nextObservationScene, proceedFromObservation } from "./scene";
import { meetScene } from "../../tests/fixtures/scene-moment";
import { addTestCityScene } from "../../tests/fixtures/test-city-scene";
import { putKnotStory } from "../../tests/fixtures/knot-story";
import { createGame } from "./game";
import { installTestCity } from "../dev/test-cities";
import { openLandmarkObservation, openLandmarkScene, playFinale } from "../dev/scenario-builders";
import { getTourismAvailability } from "./tourism";

describe("city-specific progression", () => {
  let cleanup: () => void;
  // Milan's IDs below (scenes, landmarks, an encounter to copy) are part of the test.
  beforeEach(() => { cleanup = installTestCity({ templateCityId: "milano" }); });
  afterEach(() => cleanup());

  it("opens a finale by its own prerequisites, and each city's specials as its own map events", () => {
    const finale = episodes.find((item) => item.id === "test_finale")!;
    const initial = { ...createGame(), currentCityId: "test_city" };
    expect(isEpisodeUnlocked(initial, finale)).toBe(false);
    // A finale without when needs its prerequisites only, not the specials (docs/17 stage 2c-2).
    expect(isEpisodeUnlocked({ ...initial, completedEpisodeIds: ["test_episode"], doneSceneIds: ["test_battle"] }, finale)).toBe(true);
    // The specials are their landmarks' quiz scenes, map events of their own city only.
    expect(isTravelEventUnlocked(initial, "test_special_b")).toBe(true);
    expect(isTravelEventUnlocked(initial, "test_special_c")).toBe(true);
    expect(isTravelEventUnlocked(initial, "milano_la_scala_b01")).toBe(false);
    expect(isTravelEventUnlocked(createGame(), "test_special_b")).toBe(false);
  });

  it("rejects direct access to sightseeing from another city", () => {
    const milan = createGame();
    expect(getEpisodeAvailability(milan, "test_episode").available).toBe(false);
    expect(getTourismAvailability(milan, "test_landmark").available).toBe(false);
    const second = { ...milan, currentCityId: "test_city" };
    expect(getEpisodeAvailability(second, "test_episode").available).toBe(true);
    expect(getTourismAvailability(second, "test_landmark").available).toBe(true);
    expect(getEpisodeAvailability(second, "milano_duomo_episode").available).toBe(false);
    expect(getTourismAvailability(second, "duomo_milano").available).toBe(false);
  });

  it("starts another city's tourism encounter through observation and respects its item and completion rules", () => {
    const event = { id: "test_tourism_encounter" };
    const removeEncounter = addTestCityScene({ ...event, at: [{ observe: "test_special_b_landmark" }], when: { item: { id: "test_city_item", is: "held" } } });
    encounters.items.push({ id: "test_city_item", cityId: "test_city", nameJa: "試験の品", descriptionJa: "テスト用の品。" });
    try {
      const initial = createGame();
      const city = { ...initial, currentCityId: "test_city", visitedLandmarkIds: ["test_special_b_landmark"],
        travel: { ...initial.travel, currentPlaceId: "test_place", hotelPlaceId: "test_hotel" } };
      // The landmark's scene read to its observation (docs/17 stage 3b).
      expect(nextObservationScene(openLandmarkObservation(city, "test_special_b_landmark"))).toBeUndefined();
      const withItem = { ...city, inventory: { test_city_item: "held" as const } };
      const observing = openLandmarkObservation(withItem, "test_special_b_landmark");
      expect(nextObservationScene(observing)).toBe(event.id);
      expect(getObservationSceneAvailability(observing, event.id).available).toBe(true);
      const started = proceedFromObservation(observing, observing.revision);
      expect(started.activeScene?.sceneId).toBe(event.id);
      expect(started.occasion?.landmarkId).toBe("test_special_b_landmark");
      expect(getObservationSceneAvailability({ ...observing, doneSceneIds: [event.id] }, event.id).available).toBe(false);
    } finally {
      removeEncounter();
      encounters.items.pop();
    }
  });

  it("uses the current city's location background when its story has no background tag", () => {
    const source = 'VAR player_name = ""\nVAR heroine_name = ""\n街の会話です。\n-> END\n';
    // Each a knot of its own file (the scene's address is the knot's name): the copies share the template's place-file
    // knots, so point them at this test's stories (the landmark's quiz scene test_battle and the epilogue test_epilogue among them).
    // The landmark's scene opens its observation, where the encounter is met (docs/17 stage 3b): the call as modules.ink writes it.
    const observing = source.replace("-> END\n", "-> observe ->\n-> END\n=== observe ===\n+ [observe # call: observe]\n- ->->\n");
    const knots = ["test_city_battle", "test_city_encounter", "test_city_epilogue"];
    const storyIds = knots.map((knot, index) => putKnotStory(knot, index === 0 ? observing : source));
    Object.assign(scenes.find((item) => item.id === "test_battle")!, { story: { storyId: storyIds[0], knot: "test_city_battle" }, knots: ["test_city_battle"] });
    const removeEncounter = addTestCityScene({ story: { storyId: storyIds[1], knot: "test_city_encounter" }, knots: ["test_city_encounter"] });
    Object.assign(scenes.find((item) => item.id === "test_epilogue")!, { story: { storyId: storyIds[2], knot: "test_city_epilogue" }, knots: ["test_city_epilogue"] });
    const backgroundId = "test_city_view";
    presentation.backgrounds[backgroundId] = { ...presentation.backgrounds.milano_cafe, nameJa: "試験都市" };
    tagContext.backgroundIds.push(backgroundId);
    cityContents.test_city.travel.places.find((place) => place.id === "test_place")!.backgroundId = backgroundId;
    try {
      const initial = createGame();
      const state = { ...initial, currentCityId: "test_city", travel: { ...initial.travel, currentPlaceId: "test_place", hotelPlaceId: "test_hotel" } };
      // The landmark's scene (its guide in it; docs/17 stage 3b), as its visit starts it.
      expect(openLandmarkScene(state, "test_battle").activeScene?.frame.background).toBe(backgroundId);
      expect(meetScene(state, "test_encounter").activeScene?.frame.background).toBe(backgroundId);
      // The epilogue, as the finale's scene opens it by its # then: (docs/17 stage 2c-3b), the finale's quiz answered.
      const beforeFinale = { ...state, completedEpisodeIds: ["test_episode"], visitedLandmarkIds: ["test_landmark"],
        doneSceneIds: ["test_battle"], seenSceneIds: ["test_battle"] };
      const epilogue = playFinale(beforeFinale, "test_finale");
      expect(epilogue.activeScene?.sceneId).toBe("test_epilogue");
      expect(epilogue.activeScene?.frame.background).toBe(backgroundId);
    } finally {
      removeEncounter();
      for (const id of storyIds) delete stories[id];
      delete presentation.backgrounds[backgroundId];
      tagContext.backgroundIds.splice(tagContext.backgroundIds.indexOf(backgroundId), 1);
    }
  });
});
