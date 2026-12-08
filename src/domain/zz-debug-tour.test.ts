import { afterEach, it } from "vitest";
import { finishEpisode, newJourney } from "../dev/scenario-builders";
import { installTourTestCity, testTour } from "../dev/test-tours";
import { validateGameState, type GameState } from "./game";
import { applyPlayerAction, listPlayerActions, playerActionChange, type PlayerAction } from "./player-action";
let cleanup = () => {};
afterEach(() => { cleanup(); });
const roll = () => 0;
function act(state: GameState, action: PlayerAction): GameState {
  return validateGameState(applyPlayerAction(state, playerActionChange(action, roll), roll));
}
it("debug", () => {
  cleanup = installTourTestCity({});
  const start = validateGameState(newJourney(testTour.journeyId));
  const after = finishEpisode(start, "smp_mihon_main_clock_tower");
  console.log("after", after.travel.day, after.travel.minute, after.doneSceneIds.join(","), after.activeScene?.sceneId, after.occasion?.kind, after.travel.currentPlaceId);
  const booked = act(after, { kind: "book_tour", tourId: testTour.tourId, offerId: testTour.desk.id });
  console.log("booked", booked.tour, listPlayerActions(booked).map(a=>a.kind));
  const morning = act(booked, listPlayerActions(booked).filter(a=>a.kind==="rest")[0]);
  console.log("morning", morning.travel.day, morning.travel.minute, morning.activeScene?.sceneId, JSON.stringify(morning.occasion), morning.tour);
});
