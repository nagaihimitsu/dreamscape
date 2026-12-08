import { expect, it } from "vitest";
import { cityStart } from "../dev/scenario-builders";
import { type GameState } from "./game";
import { advanceScene, chooseScene, continueAfterScene, sceneCanFinish, finishScene } from "./scene";
import { meetScene } from "../../tests/fixtures/scene-moment";
it("debug", () => {
    const play = (initial: GameState, sceneId: string, optionId: string) => {
      let state = meetScene(initial, sceneId);
      console.log("MET", sceneId, state.activeScene?.sceneId);
      for (let step = 0; state.activeScene; step++) {
        expect(step, `${sceneId}/${optionId}`).toBeLessThan(100);
        const active = state.activeScene;
        const choice = active.frame.choices.find((item) => item.optionId === optionId);
        state = choice ? chooseScene(state, choice.index, state.revision)
          : sceneCanFinish(state) ? continueAfterScene(state, finishScene(state, state.revision), () => 0) : advanceScene(state, state.revision);
      }
      return state;
    };
    const s = play(play(play(cityStart("milano"), "duomo_string", "leave"), "duomo_string", "case"), "castello_pick", "give");
  console.log("DONE", JSON.stringify(s.doneSceneIds));
  console.log("SEEN", JSON.stringify(s.seenSceneIds));
  console.log("INV", JSON.stringify(s.inventory), JSON.stringify(s.itemUses), s.travel.rideCounts, s.occasion, s.activeTourism);
});
