import path from "node:path";
import { createElement } from "react";
import { renderToStaticMarkup } from "react-dom/server";
import { beforeAll, describe, expect, it } from "vitest";
import { SAMPLE_JOURNEY_DIRECTORY, SAMPLE_JOURNEY_ID } from "../../scripts/content-layout";
import { contentSourcesFromTree, loadContentSources, selectJourneys } from "../../scripts/content-sources";
import { validateContent } from "../../scripts/content-validation";
import { changeEntryText, sampleEntry } from "../../scripts/sample-journey";
import { journeyExhibits, tourismAssets } from "../../src/content";
import { getJourney } from "../../src/content/journeys";
import { ExhibitShowLayer } from "../../src/components/ExhibitShow";
import { metExhibits, validateExhibits } from "../../src/domain/exhibits";
import { carryOver } from "../../src/domain/carry-over";
import { validateGameState, type GameState } from "../../src/domain/game";
import { applyPlayerAction, listPlayerActions, playerActionChange } from "../../src/domain/player-action";
import { screenFor } from "../../src/domain/screen";
import { cityStart, openLandmarkAt, sceneCallStep } from "../../src/dev/scenario-builders";
import { ExhibitsPage } from "../../src/features/journey/ExhibitsPage";

// 旅の展示室 (2026-12-13 user decision) on the sample journey (fictional): the clock tower's guide shows the door's stone (a
// self-made drawing) above the window on two lines, outlining the clock's mark, then the letters; the first puts it in the
// save's 旅の展示室 once, and the note's page lists it.

const STONE = "smp_exhibit_mihon_door_stone";
const restore = (state: GameState) => validateGameState(JSON.parse(JSON.stringify(state)));
const MAP = ["travel", "wait", "rest", "rent", "depart", "read_epilogue"];

beforeAll(() => {
  if (!getJourney("sample_trip")) throw new Error("見本の旅（sample_trip）が生成物にありません。npm run content:build -- --with-sample を実行してください。");
});

/** Read the clock tower's scene from its start with the first action each screen offers, every state kept. */
function readTower(until: (state: GameState) => boolean, start = cityStart("mihon")) {
  let state = openLandmarkAt(start, "mihon_clock_tower");
  const states = [state];
  for (let step = 0; !until(state); step++) {
    expect(step, `the scene did not reach the expected line (${screenFor(state)})`).toBeLessThan(200);
    const called = sceneCallStep(state);
    const action = listPlayerActions(state).find((item) => !MAP.includes(item.kind));
    if (!called && !action) throw new Error(`no action on the screen ${screenFor(state)}`);
    state = restore(called ?? applyPlayerAction(state, playerActionChange(action!, () => 0), () => 0));
    states.push(state);
  }
  return states;
}
const shown = (state: GameState) => state.activeScene?.frame.exhibit;

describe("the door's stone in the clock tower's guide", () => {
  it("shows on two lines with their own outlines, goes into 旅の展示室 at the first, once, and the save keeps it", () => {
    const states = readTower((state) => !!state.activeScene?.frame.text?.startsWith("塔の扉の前で"));
    const lines = states.filter(shown);
    expect(lines.map((state) => shown(state))).toEqual([
      { id: STONE, focus: { x: 0.14, y: 0.24, width: 0.23, height: 0.34 } },
      { id: STONE, focus: { x: 0.39, y: 0.26, width: 0.49, height: 0.25 } },
    ]);
    // Not met before its line, met at it, and never twice (the second line, the lines after it).
    expect(metExhibits(states[states.indexOf(lines[0]) - 1])).toEqual([]);
    expect(metExhibits(lines[0])).toEqual([STONE]);
    expect(metExhibits(states.at(-1)!)).toEqual([STONE]);
    expect(shown(states.at(-1)!)).toBeUndefined();
    // Read again in a save that has met it (the scene played again, a resumed save): still once.
    const again = readTower((state) => !!shown(state), { ...cityStart("mihon"), exhibits: [STONE] });
    expect(metExhibits(again.at(-1)!)).toEqual([STONE]);
  });

  it("is a save's reference: an exhibit this build does not have, or of another journey, does not load", () => {
    const state = { ...cityStart("mihon"), exhibits: [STONE] };
    expect(() => validateExhibits(state)).not.toThrow();
    expect(() => validateExhibits({ ...state, exhibits: ["smp_exhibit_gone"] })).toThrow("旅の展示室");
    expect(() => validateExhibits(state, [{ id: STONE, journeyId: "milano" }])).toThrow("旅の展示室");
  });

  it("stays in 旅の展示室 when the journey is played again", () => {
    expect(carryOver({ ...cityStart("mihon"), exhibits: [STONE] }, cityStart("mihon")).exhibits).toEqual([STONE]);
  });

  it("is a frame of glass above the window with its name, place and note, the line's part outlined, and opens larger", () => {
    const markup = renderToStaticMarkup(createElement(ExhibitShowLayer, { exhibit: { id: STONE, focus: { x: 0.39, y: 0.26, width: 0.49, height: 0.25 } } }));
    const path = tourismAssets.find((asset) => asset.id === "smp_img_mihon_door_stone")!.path;
    expect(markup).toContain(`class="ds-glass ds-pane exhibit-show-frame"`);
    expect(markup).toContain(`aria-label="時計塔の扉石を大きく見る"`);
    expect(markup).toContain(`src="/${path}"`);
    expect(markup).toContain("left:39%;top:26%;width:49%;height:25%");
    // The whole first (2026-12-16): the picture glides in to the part once the frame is on the screen.
    expect(markup).toContain(`data-scale="1"`);
    expect(markup).toContain("transform:translate(0%, 0%) scale(1)");
    expect(markup).toContain("見本の時計塔の扉の上");
    expect(markup).toContain("（見本用に図形だけで描いた絵です）");
    expect(renderToStaticMarkup(createElement(ExhibitShowLayer, { exhibit: { id: "smp_exhibit_gone" } }))).toBe("");
  });

  it("is a card of the note's 旅の展示室 once met (an empty card before), every card in Debug", () => {
    expect(journeyExhibits("sample_trip").map((exhibit) => exhibit.id)).toEqual([STONE]);
    const page = (met: string[], revealAll = false) =>
      renderToStaticMarkup(createElement(ExhibitsPage, { journeyId: "sample_trip", met, newIds: met, revealAll }));
    const before = page([]);
    expect(before).toContain(">0 / 1<");
    expect(before).toContain("glossary-card-empty");
    expect(before).not.toContain("時計塔の扉石");
    const after = page([STONE]);
    expect(after).toContain(">1 / 1<");
    expect(after).toContain("時計塔の扉石");
    expect(after).toContain("NEW");
    expect(page([], true)).toContain("未入手");
  });
});

describe("the sources of an exhibit's description", () => {
  const SECTION = "cities/mihon/mihon.data.json#gallery/exhibits.json";
  /** The sample's content with its exhibit's item of the data file changed (`change`, on that catalog's JSON text). */
  function sampleWith(change: (text: string) => string) {
    const sample = selectJourneys(loadContentSources(path.resolve("."), { extraJourneyDirectories: [SAMPLE_JOURNEY_DIRECTORY] }), [SAMPLE_JOURNEY_ID]);
    const { file, section } = sampleEntry(SECTION);
    const files = new Map(sample.tree.files);
    const key = `${SAMPLE_JOURNEY_DIRECTORY}/${file}`;
    files.set(key, Buffer.from(changeEntryText(files.get(key)!.toString("utf8"), section, change)));
    return contentSourcesFromTree({ ...sample.tree, files });
  }

  it("are the data file's item of the exhibit's ID, joined with its block", () => {
    expect(journeyExhibits("sample_trip").find((exhibit) => exhibit.id === STONE)?.sources)
      .toEqual([expect.objectContaining({ url: "https://example.com/dreamscape-sample", claimType: "legend" })]);
  });

  it("are not required, and stop the build only in another shape", () => {
    expect(() => validateContent(sampleWith(() => JSON.stringify({ schemaVersion: 1, exhibits: [] })))).not.toThrow();
    expect(() => validateContent(sampleWith((text) => text.replace("https://example.com/dreamscape-sample", "example.com")))).toThrow(/exhibits\[0\]\.sources/u);
    const noSources = (text: string) => JSON.stringify({ ...JSON.parse(text), exhibits: [{ id: STONE, sources: [] }] });
    expect(() => validateContent(sampleWith(noSources))).toThrow(/exhibits\[0\]\.sources/u);
  });
});
