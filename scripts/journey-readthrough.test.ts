import { describe, expect, it } from "vitest";
import type { SceneAt, SceneEntry } from "../src/content/scene-schemas";
import { compileInk } from "./ink-validation";
import { journeyReadthrough, scenePaths, visitTable, type MapEvent } from "./journey-readthrough";
import { MODULES_FILE, MODULES_INK } from "./modules-ink";

// journey:readthrough's order tables (a reading aid, stage 3a/4): a `place <place>` scene is listed where the game runs it,
// at the visit, the date and the finale of that place, and `visit any` only at its own city's landmarks.

const scene = (id: string, cityId: string, at: SceneAt[], priority: SceneEntry["priority"], order = 0): SceneEntry => ({
  id, kind: "talk", cityId, story: { storyId: `places/${id}`, knot: id }, at, priority, order, repeat: "once", people: [], options: [], done: {},
  conds: [], knots: [id], fingerprint: "test", origin: "place" });
const scenes = [
  scene("x_stall", "x", [{ place: "x_square" }], -1),
  scene("x_painter", "x", [{ date: "x_date" }], -1, 1),
  scene("x_sweets", "x", [{ finale: "x" }], -2),
  scene("x_wanderer", "x", [{ visit: "any" }], 1),
  scene("y_wanderer", "y", [{ visit: "any" }], 1),
];
const events: MapEvent[] = [{ placeId: "x_square", landmarkId: "x_tower" }, { placeId: "x_square", dateId: "x_date" }, { placeId: "x_square", finaleCityId: "x" }];

describe("journey:readthrough's tables", () => {
  it("lists a place scene in the visit, date and finale tables of its place, without a heading of its own", () => {
    expect(visitTable(scenes.filter((item) => item.cityId === "x"), "x_tower", events).map((item) => item.id)).toEqual(["x_stall", "x_wanderer"]);
    const lines = journeyReadthrough({ scenes, stories: {}, landmarks: [{ id: "x_tower", cityId: "x", nameJa: "塔", battleId: "x_battle" }],
      cityIds: ["x"], events, context: { effectIds: [], backgroundIds: [], emotionIds: [] } });
    const table = (heading: string) => {
      const start = lines.indexOf(heading);
      expect(start, heading).toBeGreaterThanOrEqual(0);
      const end = lines.findIndex((line, index) => index > start && line === "");
      return lines.slice(start + 1, end).map((line) => line.trim().split(/\s+/u).slice(0, 2).join(" "));
    };
    // (y_wanderer's visit any is another city's.)
    expect(table("塔  visit x_tower")).toEqual(["-1 x_stall", "0 〔観察〕「進む」まで止まる", "0 〔バトル〕x_battle", "+1 x_wanderer", "本筋の前に流れうる差し込みの場面：1"]);
    // The same priority in two files: by the files' names (places/x_painter, then places/x_stall), as the game runs them.
    expect(table("x  date x_date")).toEqual(["-1 x_painter", "-1 x_stall", "0 〔デート〕（告白なら「交際開始」の画面）"]);
    expect(table("x  finale x")).toEqual(["-2 x_sweets", "-1 x_stall", "0 〔フィナーレのバトル〕"]);
    expect(lines.some((line) => line.startsWith("x  place"))).toBe(false);
  });

  it("lists only the parts a landmark has, in its order (no observation with observation: false)", () => {
    const lines = journeyReadthrough({ scenes: [], stories: {}, cityIds: ["x"], events, context: { effectIds: [], backgroundIds: [], emotionIds: [] },
      landmarks: [{ id: "x_tower", cityId: "x", nameJa: "塔", battleId: "x_battle", guideStoryId: "places/x_tower", observation: false, order: ["battle", "guide"] }] });
    const start = lines.indexOf("塔  visit x_tower");
    expect(lines.slice(start + 1, start + 3).map((line) => line.trim().split(/\s+/u).slice(0, 2).join(" "))).toEqual(["0 〔バトル〕x_battle", "0 〔案内〕places/x_tower"]);
    expect(lines.some((line) => line.includes("〔観察〕"))).toBe(false);
  });
});

describe("journey:readthrough's paths", () => {
  it("reads a scene that reads the name in Latin letters with a stand-in and with none (\"\")", () => {
    const compiled = compileInk('INCLUDE modules.ink\n-> DONE\n=== x_talk ===\n{ player_name_latin != "":\n    文字は{player_name_latin}。\n- else:\n    読めない文字。\n}\n-> END\n',
      "places/x_talk.ink", { [MODULES_FILE]: MODULES_INK });
    expect(scenePaths(scene("x_talk", "x", [{ visit: "x_tower" }], 1), compiled, { effectIds: [], backgroundIds: [], emotionIds: [] }, 12))
      .toEqual([["文字は（主人公の名前のローマ字）。"], ["読めない文字。"]]);
  });

  it("reads each path once: a scene that never reads the Latin name is not read again with none, though its file's other scene does", () => {
    const compiled = compileInk('INCLUDE modules.ink\n-> DONE\n=== x_talk ===\n{ player_name_latin != "":\n    文字は{player_name_latin}。\n- else:\n    読めない文字。\n}\n-> END\n' +
      "=== x_other ===\n灯りが揺れる。\n* [見る]\n    模様だけ。\n* [見ない]\n    目を閉じる。\n- -> END\n", "places/x_talk.ink", { [MODULES_FILE]: MODULES_INK });
    const context = { effectIds: [], backgroundIds: [], emotionIds: [] };
    expect(scenePaths(scene("x_other", "x", [{ visit: "x_tower" }], 1), compiled, context, 12))
      .toEqual([["灯りが揺れる。", "▶ 見る", "模様だけ。"], ["灯りが揺れる。", "▶ 見ない", "目を閉じる。"]]);
    // The scene that reads it keeps both.
    expect(scenePaths(scene("x_talk", "x", [{ visit: "x_tower" }], 1), compiled, context, 12)).toHaveLength(2);
  });
});
