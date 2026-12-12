import { createElement, type ReactElement } from "react";
import { renderToStaticMarkup } from "react-dom/server";
import { describe, expect, it } from "vitest";
// The journeys' parts (Kamla is インド・ゴールデントライアングル編's): in the tests every part comes with the content (src/content/index.ts addBundledParts).
import "../content";
import { CharacterFace, CharacterFigure, CharacterPortrait } from "./CharacterPortrait";
import { SceneDress } from "./scene-dress";

/** The picture a figure is drawn with, in the scene `sceneId` (none: outside any scene). */
function picture(figure: ReactElement, sceneId?: string): string {
  const html = renderToStaticMarkup(sceneId ? createElement(SceneDress, { sceneId, cityId: "jaipur", children: figure }) : figure);
  return html.match(/src="([^"]+)"/)?.[1] ?? "";
}

describe("SceneDress", () => {
  it("dresses a person other than the heroine by the scene they are drawn in (characters.json sceneCostumes)", () => {
    // Kamla in the Jaipur finale's scene and in its epilogue's scene (docs/17 stage 2c-3b; the scene screen dresses by the scene's ID,
    // src/app/scene-view.ts): the pink saree, in every picture of her.
    for (const sceneId of ["gt_jaipur_finale_battle", "gt_jaipur_epilogue"]) {
      for (const component of [CharacterPortrait, CharacterFigure, CharacterFace])
        expect(picture(createElement(component, { characterId: "gt_kamla" }), sceneId)).toContain("gt_kamla/jaipur.webp");
    }
    // Elsewhere, the picture she has.
    expect(picture(createElement(CharacterPortrait, { characterId: "gt_kamla" }), "gt_delhi_finale_battle")).toContain("gt_kamla/neutral.webp");
    expect(picture(createElement(CharacterPortrait, { characterId: "gt_kamla" }))).toContain("gt_kamla/neutral.webp");
  });
});
