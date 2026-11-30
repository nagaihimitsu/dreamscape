import { describe, expect, it } from "vitest";
import { getJourney } from "../../content/journeys";
import { PLAY_GUIDE_KINDS, PLAY_GUIDE_PAGES, playGuideLines, playGuideRings, playGuideTalkTools, playGuideTools } from "./play-guide";

const firstCity = (journeyId: string) => ({ currentCityId: getJourney(journeyId)!.cities[0].id });

describe("操作の案内", () => {
  it("meets the first talk, the first free time and the first quiz, a tap a page, two at most", () => {
    expect(PLAY_GUIDE_KINDS).toEqual(["talk", "free", "quiz"]);
    expect(PLAY_GUIDE_KINDS.map((kind) => PLAY_GUIDE_PAGES[kind])).toEqual([["talk"], ["cards", "tools"], ["quiz"]]);
  });

  it("shows a row's swipe and flick, and a list's press, then what going costs", () => {
    const costs = "移動や観光で時刻が進み、旅行予算が減ります。21:00でその日は終わりです。";
    expect(playGuideLines("cards", "row")).toEqual(["札を横に払うと行き先が変わり、上へはじくと出発します。", "行き方は、札の下で選べます。", costs]);
    expect(playGuideLines("cards", "list")).toEqual(["行き先を押すと、その下に行き方と「行く」が出ます。", costs]);
  });

  it("shows the talk's reading on and its tools, and a quiz's words and answers, a finger tapping", () => {
    expect(playGuideLines("talk", "row")).toEqual(["画面のどこを押しても、台詞が進みます。"]);
    expect(playGuideTalkTools().map((tool) => tool.id)).toEqual(["hide", "log", "fast"]);
    expect(playGuideRings("talk", []).finger?.motion).toBe("tap");
    expect(playGuideLines("quiz", "row")).toHaveLength(2);
    expect(playGuideRings("quiz", []).finger?.motion).toBe("tap");
    expect(playGuideRings("cards", []).finger?.motion).toBe("swipe");
  });

  it("names every tool of the header in its order: the note only when the journey has one, the SNS only where there is one", () => {
    const india = playGuideTools(firstCity("golden_triangle"), "ノート");
    expect(india.map((tool) => tool.id)).toEqual(["note", "records", "saveLoad", "outfits", "items", "map", "menu"]);
    expect(india[1].lineJa).toContain("SNS");
    expect(india.filter((tool) => tool.whenShown).map((tool) => tool.id)).toEqual(["outfits", "map"]);
    const milano = playGuideTools(firstCity("milano"), null);
    expect(milano.map((tool) => tool.id)).toEqual(["records", "saveLoad", "outfits", "items", "map", "menu"]);
    expect(milano[0].lineJa).not.toContain("SNS");
  });
});
