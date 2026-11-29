import { describe, expect, it } from "vitest";
import { battlePartner } from "./voice-script";

describe("battlePartner", () => {
  const people = [
    { id: "eg_dalia", nameJa: "ダリア", cityId: "cairo" },
    { id: "eg_amal", nameJa: "アマル", cityId: "cairo", characterId: "eg_amal_portrait" },
    { id: "eg_zaynab", nameJa: "ザイナブ", cityId: "luxor" },
  ];
  const cityIds = ["cairo", "luxor"];
  const battle = (id: string, enemyNameJa: string, file: string, cityId?: string) =>
    ({ id, storyId: `places/${file}.${id}`, enemyNameJa, ...(cityId ? { cityId } : {}) });

  it("takes the portrait assignment first", () => {
    expect(battlePartner(battle("b1", "ダリア", "eg_cairo_great_sphinx"), { b1: "gt_other" }, people, cityIds)).toBe("gt_other");
  });

  it("else the declared person of the quiz's city with the partner's name (their character, else their ID)", () => {
    expect(battlePartner(battle("b1", "ダリア", "eg_cairo_great_sphinx"), {}, people, cityIds)).toBe("eg_dalia");
    expect(battlePartner(battle("b2", "アマル", "eg_cairo_islamic_cairo"), {}, people, cityIds)).toBe("eg_amal_portrait");
    expect(battlePartner(battle("b3", "ザイナブ", "eg_luxor_temple"), {}, people, cityIds)).toBe("eg_zaynab");
    expect(battlePartner(battle("b4", "ザイナブ", "places_misc", "luxor"), {}, people, cityIds)).toBe("eg_zaynab");
  });

  it("is undefined for a name of another city, no such person, or two of them", () => {
    expect(battlePartner(battle("b1", "ダリア", "eg_luxor_temple"), {}, people, cityIds)).toBeUndefined();
    expect(battlePartner(battle("b1", "ラナ", "eg_cairo_ibn_tulun"), {}, people, cityIds)).toBeUndefined();
    const twice = [...people, { id: "eg_dalia2", nameJa: "ダリア", cityId: "cairo" }];
    expect(battlePartner(battle("b1", "ダリア", "eg_cairo_great_sphinx"), {}, twice, cityIds)).toBeUndefined();
  });
});
