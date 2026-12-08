import { describe, expect, it } from "vitest";
import { createGame } from "./game";
import { metPeople } from "./met-people";

const battleRecord = (battleId: string) => ({ battleId, attempts: 1, firstScore: 0, bestScore: 0, lastScore: 0 });

describe("a quiz's partner in the people met", () => {
  // Egypt's ハーゼム is declared in Cairo and partners a Luxor quiz (he follows the story south): no ハーゼム in Luxor, one in
  // the journey, so the Luxor quiz lists him as the Cairo person (2026-12-07); the night train's quiz scene names him in its
  // # person: (docs/17 stage 2c-1). Once, either way.
  it("is the one person of that name in the journey's cities when none of the quiz's city has it", () => {
    const state = { ...createGame("p", "h", { journeyId: "egypt" }), currentCityId: "luxor",
      battleRecords: [battleRecord("eg_luxor_main_karnak_battle")], seenSceneIds: ["eg_luxor_special_b_train"] };
    const hazem = metPeople(state).filter((entry) => entry.nameJa === "ハーゼム");
    expect(hazem).toEqual([expect.objectContaining({ id: "eg_hazem", cityId: "cairo" })]);
  });

  it("is the person of the quiz's own city with that name", () => {
    const state = { ...createGame("p", "h", { journeyId: "egypt" }), currentCityId: "luxor",
      battleRecords: [battleRecord("eg_luxor_finale_battle")] };
    expect(metPeople(state)).toContainEqual(expect.objectContaining({ id: "eg_captain_mahmoud", cityId: "luxor", nameJa: "マフムード" }));
  });
});
