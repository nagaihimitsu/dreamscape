import { createElement } from "react";
import { renderToStaticMarkup } from "react-dom/server";
import { describe, expect, it } from "vitest";
import { landmarks, tourismAssets, tourismClues } from "../../src/content";
import { clueImageAssetId, observationPhotoIds } from "../../src/content/tourism-schemas";
import { sceneOnScreen } from "../../src/app/scene-on-screen";
import { cityStart, openLandmarkAt, openLandmarkObservation, playMomentUntil, withClues } from "../../src/dev/scenario-builders";
import { ClueImage } from "../../src/features/tourism/ClueImage";
import { ObservationViewer } from "../../src/features/tourism/ObservationViewer";
import { observationRequests } from "../../src/media/preload-ahead";

// More than one photo to observe at a landmark (2026-11-30) on the sample journey (fictional): the clock tower's observation
// shows its own photo, then the clock face (observationImageAssetIds), with the gear's point on the second (the clue's
// imageAssetId). The browser test of turning the photos is tests/e2e/observation.spec.ts.

const TOWER = "mihon_clock_tower";
const FACE = "smp_img_mihon_clock_tower_face";
const GEAR = "smp_obs_mihon_clock_tower_gear";
const tower = landmarks.find((landmark) => landmark.id === TOWER)!;
const gear = tourismClues.find((clue) => clue.id === GEAR)!;
const pathOf = (id: string) => tourismAssets.find((asset) => asset.id === id)!.path;

describe("the clock tower's observation photos", () => {
  it("are the landmark's photo, then the clock face, with the gear's point on the face and the hands' on the tower", () => {
    expect(observationPhotoIds(tower)).toEqual(["smp_img_mihon_clock_tower", FACE]);
    expect(clueImageAssetId(gear, tower)).toBe(FACE);
    expect(clueImageAssetId(tourismClues.find((clue) => clue.id === "smp_obs_mihon_clock_tower_hands")!, tower)).toBe(tower.imageAssetId);
  });

  it("are fetched beforehand during the landmark's scene: soon while observed, idle while the landmark's scene reads its guide", () => {
    // The landmark's scene (# observe: mihon_clock_tower; docs/17 stage 3b) at its first line, after the stall before it.
    const guide = playMomentUntil(openLandmarkAt(cityStart("mihon"), TOWER), (state) => state.activeScene?.sceneId === "smp_mihon_main_clock_tower_battle");
    expect(observationRequests(guide)).toEqual([{ kind: "image", key: pathOf(FACE), priority: "idle" }]);
    expect(observationRequests(openLandmarkObservation(cityStart("mihon"), TOWER))).toEqual([{ kind: "image", key: pathOf(FACE), priority: "soon" }]);
    expect(observationRequests(cityStart("mihon"))).toEqual([]);
  });

  it("list the face in 「画面の出典」 once its clue is in the clue book, under the landmark's name", () => {
    const observing = openLandmarkObservation(cityStart("mihon"), TOWER);
    expect(sceneOnScreen(observing, false).screenPhotos).toEqual([]);
    expect(sceneOnScreen(withClues(observing, [GEAR]), false).screenPhotos).toEqual([
      { key: `photo:${FACE}`, labelJa: "見本の時計塔（写真 2 / 2）", asset: tourismAssets.find((asset) => asset.id === FACE), kind: "photo" },
    ]);
  });

  it("show the gear in the clue book on the face, outlined there", () => {
    const markup = renderToStaticMarkup(createElement(ClueImage, { clue: gear }));
    expect(markup).toContain(`href="/${pathOf(FACE)}"`);
    expect(markup).toContain("注目する範囲：歯の欠けた歯車");
  });

  it("turn with ‹ › over the photo (none at either end), a dot per photo and the count read aloud", () => {
    const viewer = (index: number) => renderToStaticMarkup(createElement(ObservationViewer, {
      asset: tourismAssets.find((asset) => asset.id === FACE)!, points: [], discoveredIds: [], selectedId: null, landmarkName: tower.nameJa,
      onNotebook: () => {}, onProceed: () => {}, onSelect: () => {}, photos: { index, count: 2, onTurn: () => {} },
    }));
    const first = viewer(0);
    expect(first).toMatch(/data-testid="observation-photo-prev" hidden=""/u);
    expect(first).not.toMatch(/data-testid="observation-photo-next" hidden=""/u);
    expect(first.match(/class="observation-dot( is-on)?"/gu)).toEqual(['class="observation-dot is-on"', 'class="observation-dot"']);
    expect(first).toContain("写真 1 / 2");
    expect(viewer(1)).toMatch(/data-testid="observation-photo-next" hidden=""/u);
    // One photo: nothing to turn.
    const single = renderToStaticMarkup(createElement(ObservationViewer, {
      asset: tourismAssets.find((asset) => asset.id === FACE)!, points: [], discoveredIds: [], selectedId: null, landmarkName: tower.nameJa,
      onNotebook: () => {}, onProceed: () => {}, onSelect: () => {}, photos: { index: 0, count: 1, onTurn: () => {} },
    }));
    expect(single).not.toContain("observation-turn");
    expect(single).not.toContain("observation-dot");
  });
});
