import { describe, expect, it } from "vitest";
import { episodes, getCityContent } from "../content";
import { createGame, validateGameState, type GameState } from "./game";
import { advanceCompletedJourneyCity, departToNextCity } from "./city-travel";
import { completeArrivalLogo, openOccasion } from "./occasion";
import { advanceScene, chooseScene, continueAfterScene, finishScene, getSceneOptionAvailability, sceneCanFinish } from "./scene";
import { beginTravelEvent, sleepAtHotel, waitForTravel } from "./travel-game";
import { startEpisode } from "./chapter";
import { loadGame, saveGame } from "../persistence";
import { journeyStorage } from "../persistence/journey-storage";

/** A Golden Triangle journey placed at the city's hotel, as a first arrival there. */
function atCity(cityId: string): GameState {
  const initial = createGame("旅人", "同行者", { journeyId: "golden_triangle" });
  const { travelSettings } = getCityContent(cityId);
  return { ...initial, currentCityId: cityId, travel: { ...initial.travel,
    hotelPlaceId: travelSettings.hotelPlaceId, currentPlaceId: travelSettings.hotelPlaceId } };
}

/** One step in the open scene: its first open choice, else its next line, else its end (and the moment goes on). */
function sceneStep(state: GameState): GameState {
  const choice = state.activeScene!.frame.choices.find((item) => getSceneOptionAvailability(state, item.index).available);
  if (choice) return chooseScene(state, choice.index, state.revision, () => 0);
  return continueAfterScene(state, sceneCanFinish(state) ? finishScene(state, state.revision) : advanceScene(state, state.revision), () => 0);
}

/** The arrival's moment opened in the city and played (its scenes before the logo) until its conversation shows under the logo. */
function toConversation(cityId: string): GameState {
  const state = atCity(cityId);
  let current = openOccasion(state, { kind: "arrive" }, state.revision, () => 0);
  for (let step = 0; current.activeScene?.sceneId !== `gt_${cityId}_arrival`; step++) {
    expect(step).toBeLessThan(200);
    current = sceneStep(current);
  }
  return current;
}

describe("city arrival conversations (a scene at the arrival's moment, under the city-name logo; docs/17 1-3)", () => {
  it.each(["delhi", "agra", "jaipur"])("saves and resumes every %s line without any money, relationship or clock change (Delhi's gives Kamla's memo at its end)", (cityId) => {
    const items = new Map<string, string>();
    const storage = journeyStorage({ getItem: (key) => items.get(key) ?? null,
      setItem: (key, value) => { items.set(key, value); }, removeItem: (key) => { items.delete(key); } }, "golden_triangle");
    let current = toConversation(cityId);
    const start = current;
    // The logo lies over the conversation's first line: the scene waits under it, and a reload shows it again.
    expect(current.occasion).toMatchObject({ kind: "arrive", ran: ["logo"], logo: true });
    expect(advanceScene(current, current.revision)).toBe(current);
    expect(saveGame(storage, current).ok).toBe(true);
    expect(loadGame(storage)).toEqual({ status: "loaded", state: current });
    const logo = current;
    current = completeArrivalLogo(current, current.revision);
    expect(current.occasion?.logo).toBeUndefined();
    expect(completeArrivalLogo(current, logo.revision)).toBe(current);
    expect(completeArrivalLogo(current, current.revision)).toBe(current);
    for (let line = 0; current.activeScene?.sceneId === `gt_${cityId}_arrival`; line++) {
      // A guard against a loop that never ends, not a length rule (Delhi's arrival runs past 20 lines since the 2026-11-14 clarity pass).
      expect(line).toBeLessThan(40);
      // Delhi's arrival: Kamla (the knot's # person:) speaks as enemy, the hotel's owner by name; Agra's Samir, and Jaipur's
      // Aman and the woman at the front desk (since the 2026-11-15 polish, #136), by name (# speaker: <person ID>).
      const { frame } = current.activeScene;
      expect(["heroine", "narrator", "enemy", "person"]).toContain(frame.speaker);
      if (frame.speaker === "person")
        expect(({ delhi: ["gt_delhi_hotel_owner"], agra: ["gt_samir"], jaipur: ["gt_aman", "gt_jaipur_hotel_front"] } as Record<string, string[]>)[cityId]).toContain(frame.speakerPersonId);
      expect(frame.choices).toEqual([]);
      const prior = current;
      current = sceneStep(current);
      expect(current.revision).toBeGreaterThan(prior.revision);
      expect(current.travelBudget).toBe(start.travelBudget);
      expect([current.affection, current.trust, current.spark]).toEqual([start.affection, start.trust, start.spark]);
      expect(current.travel.minute).toBe(start.travel.minute);
      expect(saveGame(storage, current).ok).toBe(true);
      const loaded = loadGame(storage);
      expect(loaded).toEqual({ status: "loaded", state: current });
      if (loaded.status === "loaded") current = loaded.state;
    }
    // Seen once; the Delhi arrival's knot head gives Kamla's memo as the conversation ends (# on_done: item).
    expect(current.seenSceneIds).toContain(`gt_${cityId}_arrival`);
    expect(current.inventory.gt_delhi_kamla_memo).toBe(cityId === "delhi" ? "held" : undefined);
    // Reload and the normal automatic-progress pass cannot reintroduce the arrival.
    expect(advanceCompletedJourneyCity(current, current.revision)).toBe(current);
    expect(current.viewedEpilogueCityIds).toEqual([]);
  });

  it("blocks travel, sightseeing and departure while the arrival is playing", () => {
    const original = createGame("旅人", "同行者", { journeyId: "golden_triangle" });
    const state = openOccasion(original, { kind: "arrive" }, original.revision, () => 0);
    expect(state.occasion?.kind).toBe("arrive");
    const episode = episodes.find((episode) => episode.cityId === "delhi" && episode.kind === "episode")!;
    expect(startEpisode(state, episode.id)).toBe(state);
    expect(beginTravelEvent(state, episode.id, "auto_rickshaw", state.revision)).toBe(state);
    expect(waitForTravel(state, 30, state.revision)).toBe(state);
    expect(sleepAtHotel(state, "walk", state.revision)).toBe(state);
    expect(departToNextCity(state, state.revision)).toBe(state);
  });

  it("leaves Milan unchanged and rejects a logo the moment did not show", () => {
    const milan = createGame();
    expect(openOccasion(milan, { kind: "arrive" }, milan.revision)).toBe(milan);
    const state = toConversation("agra");
    expect(() => validateGameState(state)).not.toThrow();
    const broken = "時点の記録が一致しません。元のデータは保管されています。";
    // Before its logo part ran, on another moment, or with no scene under it.
    expect(() => validateGameState({ ...state, occasion: { ...state.occasion!, ran: [] } })).toThrow(broken);
    expect(() => validateGameState({ ...state, occasion: { ...state.occasion!, kind: "hotel" } })).toThrow(broken);
    expect(() => validateGameState({ ...state, activeScene: null })).toThrow(broken);
    // A city a round trip left before, or a cleared one, shows no logo.
    expect(() => validateGameState({ ...state, completedCityIds: ["agra"] })).toThrow();
  });
});
