import { describe, expect, it } from "vitest";
import { getJourney } from "../../content/journeys";
import { playGuideCardLines, playGuideTools } from "./play-guide";

const firstCity = (journeyId: string) => ({ currentCityId: getJourney(journeyId)!.cities[0].id });

describe("操作の案内", () => {
  it("shows a row's swipe and flick, and a list's press", () => {
    expect(playGuideCardLines("row")).toEqual([
      "札を横に払うと、行き先が変わります。", "札を上へはじくと、出発します。", "行き方は、札の下で選べます。",
    ]);
    expect(playGuideCardLines("list")).toEqual(["行き先を押すと、その下に行き方と「行く」が出ます。"]);
  });

  it("names the header's tools in its order: the note only when the journey has one, the SNS only where there is one", () => {
    const india = playGuideTools(firstCity("golden_triangle"), "ノート");
    expect(india.map((tool) => tool.id)).toEqual(["note", "records", "items"]);
    expect(india[1].lineJa).toContain("SNS");
    const milano = playGuideTools(firstCity("milano"), null);
    expect(milano.map((tool) => tool.id)).toEqual(["records", "items"]);
    expect(milano[0].lineJa).not.toContain("SNS");
  });
});
