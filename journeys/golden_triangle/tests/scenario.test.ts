import { describe, expect, it } from "vitest";
import { dates, episodes } from "../../../src/content";
import { getJourney } from "../../../src/content/journeys";
import { loadGame, saveGame, type StorageLike } from "../../../src/persistence";
import { journeyStorage } from "../../../src/persistence/journey-storage";
import { startEpisode } from "../../../src/domain/chapter";
import { advanceCompletedJourneyCity, getNextCity } from "../../../src/domain/city-travel";
import { isDateUnlockedForTravel } from "../../../src/domain/date-rules";
import { meets } from "../../../src/domain/conditions";
import { completeArrivalLogo, openOccasion } from "../../../src/domain/occasion";
import { advanceDate, chooseDate, createGame, finishDate, startDate, validateGameState, type GameState } from "../../../src/domain/game";
import { isSceneOpen } from "../../../src/domain/game-state-schema";
import { activeSceneEntry } from "../../../src/domain/scene";
import { answerSceneQuiz } from "../../../src/domain/scene-quiz";
import { openMiniGame } from "../../../src/domain/minigame";
import { applyPlayerAction, chooseMiniGameOutcome, listPlayerActions, playerActionChange } from "../../../src/domain/player-action";
import { advanceTourismGuide, startTourismScene } from "../../../src/domain/tourism";
import { cityEpilogueId, correctAnswer, playFinale, sceneCallStep, wrongAnswer } from "../../../src/dev/scenario-builders";

type Save = (state: GameState) => GameState;
const firstAction = (state: GameState) => applyPlayerAction(state, playerActionChange(listPlayerActions(state)[0], () => 0), () => 0);

/** Play a moment's inserted scenes (GT-4: Agra's arrival reel) with the first action the screen offers, each step through `save`, while `going` holds. */
function playScenes(initial: GameState, going: (state: GameState) => boolean, save: Save) {
  let state = initial;
  for (let steps = 0; going(state); steps++) {
    expect(steps).toBeLessThan(200);
    state = save(firstAction(state));
  }
  return state;
}

/**
 * Leave a cleared city whose epilogue was read with 「…へ出発」 (the Golden Triangle is left by choice; the last city offers
 * none and stays), playing its departure's scenes (GT-4: Delhi's at the station, in the city they leave) the same way.
 * Returns the state after the move and the last state in the city: the departure's last scene, or `before` itself when the
 * departure has no scenes (never the state after the move).
 */
function leaveCity(before: GameState, save: Save) {
  expect(advanceCompletedJourneyCity(before, before.revision), "the journey never moves on by itself").toBe(before);
  const depart = listPlayerActions(before).find((action) => action.kind === "depart");
  let state = depart ? save(applyPlayerAction(before, playerActionChange(depart, () => 0), () => 0)) : before;
  let leaving = before;
  for (let steps = 0; state.currentCityId === before.currentCityId && state.occasion?.kind === "depart"; steps++) {
    expect(steps).toBeLessThan(200);
    leaving = state;
    // A quiz scene placed in the departure (Delhi's station quiz, for a player who heard Dubey) is answered right.
    state = save(sceneCallStep(state, { answer: correctAnswer }) ?? firstAction(state));
  }
  return { state, leaving };
}

/** Exercise the actual published scripts, questions and definitions, not Debug fixtures. */
describe("authored Golden Triangle journey", () => {
  it("plays all three cities and 18 dates, resumes scenes, and advances even after zero-score bosses", () => {
    const data = new Map<string, string>();
    const storage: StorageLike & { removeItem: (key: string) => void } = {
      getItem: (key) => data.get(key) ?? null, setItem: (key, value) => { data.set(key, value); }, removeItem: (key) => { data.delete(key); },
    };
    const milanSlot = journeyStorage(storage, "milano");
    const indiaSlot = journeyStorage(storage, "golden_triangle");
    const milan = createGame("ミラノの旅人", "ミラノの同行者");
    expect(saveGame(milanSlot, milan).ok).toBe(true);
    const journey = getJourney("golden_triangle")!;
    expect(journey.status).toBe("available");
    expect(journey.cities.map((city) => city.id)).toEqual(["delhi", "agra", "jaipur"]);
    let state = createGame("インドの旅人", "インドの同行者", { journeyId: journey.id });
    expect(state).toMatchObject({ currentCityId: "delhi", travelBudget: journey.initialBudget, affection: 0, trust: 0, spark: 0,
      confessionStatus: "none", completedCityIds: [], memories: [], playedDateIds: [] });
    let saved: GameState | null = null;
    const checkpoint = (next: GameState) => {
      expect(saveGame(indiaSlot, next, saved).ok).toBe(true);
      const loaded = loadGame(indiaSlot);
      expect(loaded).toEqual({ status: "loaded", state: next });
      if (loaded.status !== "loaded") throw new Error("Expected an India save");
      saved = loaded.state;
      return loaded.state;
    };
    state = checkpoint(openOccasion(state, { kind: "arrive" }, state.revision, () => 0));
    // Every step of the landmark's quiz scene and the scenes after it is saved and loaded again, back to free time.
    const playVisit = (initial: GameState, correct: boolean) => {
      let current = checkpoint(initial);
      for (let steps = 0; isSceneOpen(current); steps++) {
        expect(steps).toBeLessThan(400);
        current = checkpoint(sceneCallStep(current, { answer: correct ? correctAnswer : wrongAnswer }) ?? firstAction(current));
      }
      return current;
    };
    for (const [cityIndex, { id: cityId }] of journey.cities.entries()) {
      expect(state.currentCityId).toBe(cityId);
      // The arrival's scenes before its logo (Delhi's airport, GT-4), then its conversation under the city-name logo.
      const conversation = `gt_${cityId}_arrival`;
      state = playScenes(state, (current) => current.activeScene?.sceneId !== conversation, checkpoint);
      expect(state.occasion?.logo).toBe(true);
      const arrival = state;
      state = checkpoint(completeArrivalLogo(state, state.revision));
      // A guard against a stuck arrival, not a length rule: the arrival's lines are the author's (Delhi's has 19).
      state = playScenes(state, (current) => current.activeScene?.sceneId === conversation, checkpoint);
      // Agra's arrival goes on with its reel (GT-4: the Delhi stepwell date was played); then the arrival's moment closes.
      state = playScenes(state, (current) => !!current.activeScene, checkpoint);
      expect(state.occasion).toBeNull();
      const { revision: arrivalRevision, activeScene: arrivalScene, inventory: arrivalInventory, occasion: arrivalMoment,
        seenSceneIds: arrivalSeen, doneSceneIds: arrivalDone, album: arrivalAlbum, glossary: arrivalWords, metTimes: arrivalMet,
        ...beforeWelcome } = arrival;
      const { revision: welcomedRevision, activeScene: welcomedScene, inventory: welcomedInventory, occasion: welcomedMoment,
        seenSceneIds: welcomedSeen, doneSceneIds: welcomedDone, album: welcomedAlbum, glossary: welcomedWords, metTimes: welcomedMet,
        ...afterWelcome } = state;
      void arrivalRevision; void arrivalScene; void welcomedRevision; void arrivalMoment; void welcomedMoment;
      expect(welcomedScene).toBeNull();
      expect(afterWelcome).toEqual(beforeWelcome);
      // As any scene (docs/17 1-3), the conversation adds the local words it shows and the people met in it; it takes none away.
      expect((welcomedWords ?? []).slice(0, (arrivalWords ?? []).length)).toEqual(arrivalWords ?? []);
      expect((welcomedMet ?? []).slice(0, (arrivalMet ?? []).length)).toEqual(arrivalMet ?? []);
      const reel = cityId === "agra" ? ["gt_agra_arrive_reel"] : [];
      expect(welcomedSeen).toEqual([...arrivalSeen, conversation, ...reel]);
      expect(welcomedDone).toEqual([...arrivalDone, conversation, ...reel]);
      // The album only grows (the conversation's photos, as any scene's); Agra's reel adds its photo (its # photo: line).
      expect(welcomedAlbum.slice(0, arrivalAlbum.length)).toEqual(arrivalAlbum);
      if (cityId === "agra") expect(welcomedAlbum.slice(arrivalAlbum.length).map((entry) => entry.imageId)).toContain("gt_album_a006");
      // Only Delhi's arrival gives something when it ends: Kamla's memo (its knot's head # on_done: item).
      expect(welcomedInventory).toEqual({ ...arrivalInventory, ...(cityId === "delhi" ? { gt_delhi_kamla_memo: "held" } : {}) });
      const main = episodes.filter((episode) => episode.cityId === cityId && episode.kind === "episode").reverse();
      // The six dates at a destination.
      const ownDates = dates.filter((date) => date.chapterId === cityId && date.kind === "normal");
      expect(main).toHaveLength(4);
      expect(ownDates).toHaveLength(6);
      expect(ownDates.every((date) => !isDateUnlockedForTravel(state, date.id))).toBe(true);
      // Reverse the catalog order: sightseeing remains freely ordered.
      for (const [index, episode] of main.entries()) {
        state = startEpisode(state, episode.id);
        expect(state.activeTourism?.landmarkId).toBe(episode.landmarkId);
        for (let steps = 0; state.activeTourism?.phase === "guide"; steps++) {
          expect(steps).toBeLessThan(50);
          state = checkpoint(advanceTourismGuide(state, state.revision));
        }
        state = playVisit(startTourismScene(state, state.revision), true);
        expect(state.completedCityIds).not.toContain(cityId);
        if (index === 0) {
          // A date's chapter is completed by any local main episode, not by city completion.
          expect(meets(state, { episodesCompleted: { city: cityId, atLeast: 1 } })).toBe(true);
          expect(ownDates.every((date) => isDateUnlockedForTravel(state, date.id))).toBe(true);
          expect(dates.filter((date) => date.chapterId !== cityId).every((date) => !isDateUnlockedForTravel(state, date.id))).toBe(true);
        }
      }
      for (const date of ownDates) {
        state = startDate(state, date.id, () => 4500);
        expect(state.activeDate?.dateId).toBe(date.id);
        for (let steps = 0; state.activeDate; steps++) {
          expect(steps).toBeLessThan(100);
          state = checkpoint(state);
          const active = state.activeDate!;
          state = active.frame.ended ? finishDate(state, state.revision)
            : active.frame.choices.length ? chooseDate(state, active.choiceCount % 3, state.revision) : advanceDate(state, state.revision);
        }
        state = checkpoint(state);
        expect(state.playedDateIds).toContain(date.id);
        expect(startDate(state, date.id)).toBe(state);
      }
      const finale = episodes.find((episode) => episode.cityId === cityId && episode.kind === "city_finale")!;
      // A spent budget must not be reset to the initial grant at the next city. (Set in memory as a new revision, as Debug
      // replaces a state: the save below refuses a changed state of the saved revision as another tab's.)
      state = validateGameState({ ...state, revision: state.revision + 1, travelBudget: state.travelBudget - 111 });
      // The finale (a scene) leads on to the city's epilogue; the journey stays in the city, which the epilogue's end clears.
      state = checkpoint(playFinale(checkpoint(state), finale.id, { answer: wrongAnswer, after: (next) => checkpoint(next) }));
      expect(state.doneSceneIds).toContain(finale.sceneId);
      expect(state.currentCityId).toBe(cityId);
      expect(state.activeScene?.sceneId).toBe(cityEpilogueId(cityId));
      expect(state.completedCityIds).not.toContain(cityId);
      expect(advanceCompletedJourneyCity(state, state.revision)).toBe(state);
      for (let steps = 0; state.activeScene; steps++) {
        expect(steps).toBeLessThan(60);
        state = checkpoint(firstAction(checkpoint(state)));
      }
      expect(state.completedCityIds).toContain(cityId);
      const completed = state;
      const departed = leaveCity(state, checkpoint);
      state = departed.state;
      expect(state.completedCityIds).toContain(cityId);
      expect(state.currentCityId).toBe(journey.cities[cityIndex + 1]?.id ?? cityId);
      // Delhi's departure has scenes (GT-4: at the station; played in Delhi, they may spend and change the relationship),
      // Agra's its last night (narration only); Jaipur, the last city, has no departure.
      const departureScenes = cityId === "delhi";
      expect(departed.leaving.occasion?.kind === "depart").toBe(cityId !== "jaipur");
      const fields = ["playerName", "heroineName", "travelBudget", "affection", "trust", "spark", "romanceStage", "confessionStatus", "memories", "completedEpisodeIds", "completedCityIds", "playedDateIds"] as const;
      // The move itself keeps all of them (the last city does not move: its state is the one it left with); since the clear,
      // only the departure's scenes may change the money and the relationship.
      const moved = cityIndex < journey.cities.length - 1;
      if (moved) for (const field of fields) expect(state[field], field).toEqual(departed.leaving[field]);
      const scenesChange = departureScenes ? ["travelBudget", "affection", "trust", "spark", "romanceStage"] : [];
      for (const field of fields.filter((item) => !scenesChange.includes(item))) expect(state[field], field).toEqual(completed[field]);
      // The station's deposit (# money: -500 with # set: gt_delhi_scam_paid) is the only money spent there.
      if (departureScenes)
        expect(state.travelBudget).toBe(completed.travelBudget - (state.storyProgress.flags.includes("gt_delhi_scam_paid") ? 500 : 0));
      expect(advanceCompletedJourneyCity(state, state.revision)).toBe(state);
      expect(loadGame(milanSlot)).toEqual({ status: "loaded", state: milan });
    }
    expect(state.completedCityIds).toEqual(["delhi", "agra", "jaipur"]);
    expect(state.playedDateIds).toHaveLength(18);
    expect(state.memories).toHaveLength(18);
      expect(getNextCity(state)).toBeUndefined();
  }, 120_000);
});


it("finishes the three-city story without any date or optional memory, in alternating sightseeing orders", () => {
  let state = createGame("航", "澪", { journeyId: "golden_triangle" });
  const journey = getJourney("golden_triangle")!;
  const roundtrip = (current: GameState) => {
    const values = new Map<string, string>();
    const storage: StorageLike = { getItem: (key) => values.get(key) ?? null,
      setItem: (key, value) => { values.set(key, value); } };
    expect(saveGame(storage, current).ok).toBe(true);
    const restored = loadGame(storage);
    expect(restored).toEqual({ status: "loaded", state: current });
    if (restored.status !== "loaded") throw new Error("Expected a current-version save");
    return restored.state;
  };
  for (const [cityIndex, city] of journey.cities.entries()) {
    expect(state.currentCityId).toBe(city.id);
    // The arrival's moment (its scenes, its logo, its conversation) played with the first action the screen offers.
    if (cityIndex === 0) state = openOccasion(state, { kind: "arrive" }, state.revision, () => 0);
    for (let step = 0; state.activeScene; step++) {
      expect(step).toBeLessThan(200);
      state = firstAction(state);
    }
    const main = episodes.filter((episode) => episode.cityId === city.id && episode.kind === "episode");
    const order = [[1, 3, 0, 2], [2, 0, 3, 1], [3, 1, 2, 0]][cityIndex];
    const finale = episodes.find((episode) => episode.cityId === city.id && episode.kind === "city_finale")!;
    for (const [position, episode] of [...order.map((index) => main[index]), finale].entries()) {
      if (episode.kind === "city_finale") {
        // A scene: its quiz answered the way the others are (right on every other round), on to its epilogue (below).
        const correctRound = (round: number) => round % 2 === 0;
        state = roundtrip(playFinale(state, episode.id, { after: roundtrip,
          answer: (question, round) => correctRound(round) ? question.correctOptionId
            : question.options.find((answer) => answer.id !== question.correctOptionId)!.id }));
        continue;
      }
      state = startEpisode(state, episode.id);
      for (let step = 0; state.activeTourism?.phase === "guide"; step++) {
        expect(step).toBeLessThan(100);
        state = advanceTourismGuide(state, state.revision);
      }
      // The landmark's quiz scene and the scenes after it, back to free time.
      state = startTourismScene(state, state.revision);
      for (let step = 0; isSceneOpen(state); step++) {
        expect(step).toBeLessThan(300);
        const active = state.activeScene;
        if (active?.call === "question") {
          const round = active.answers?.length ?? 0;
          const question = activeSceneEntry(active)!.quiz![round];
          // Include completely wrong, mixed and perfect ordinary quizzes.
          const correct = position === 2 || (position > 0 && round % 2 === 0);
          const option = correct ? question.correctOptionId : question.options.find((answer) => answer.id !== question.correctOptionId)!.id;
          const beforeAnswer = state;
          state = answerSceneQuiz(state, option, beforeAnswer.revision);
          expect(answerSceneQuiz(state, option, beforeAnswer.revision)).toBe(state);
          state = roundtrip(state);
        } else if (openMiniGame(state)) {
          // A # minigame: in the conversation (docs/13): its 「おまかせ」 outcome takes its choice.
          const revision = state.revision;
          state = roundtrip(chooseMiniGameOutcome(state, openMiniGame(state)!.tag.auto, revision, () => 0));
          expect(state.revision).toBeGreaterThan(revision);
        } else
          // A reasoning quiz's right evidence, on from an explanation, or the first action the screen offers.
          state = roundtrip(sceneCallStep(state) ?? firstAction(state));
      }
      expect(state.completedEpisodeIds).toContain(episode.id);
      expect(state.playedDateIds).toEqual([]);
      expect(state.memories).toEqual([]);
      expect(state.endingReached).toBe(false);
    }
    expect(state.activeScene?.sceneId).toBe(cityEpilogueId(city.id));
    for (let step = 0; state.activeScene; step++) {
      expect(step).toBeLessThan(120);
      state = roundtrip(firstAction(state));
    }
    expect(state.completedCityIds).toContain(city.id);
    // Delhi's departure has its scenes at the station (GT-4); the next city's arrival then opens by itself.
    state = leaveCity(state, roundtrip).state;
    expect(state.currentCityId).toBe(journey.cities[cityIndex + 1]?.id ?? city.id);
  }
  expect(state.completedCityIds).toEqual(["delhi", "agra", "jaipur"]);
  expect(state.playedDateIds).toEqual([]);
  expect(state.memories).toEqual([]);
}, 120_000);
