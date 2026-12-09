import { devModules, expect, generated, journeyCatalog, ops, readSave, test, tier } from "./helpers";
import type { TourismCatalog } from "../../src/content/tourism-schemas";

/** A folder for the screen's pictures at each step, when given (a local run for review; none in CI). */
const shots = process.env.DREAMSCAPE_OBSERVATION_SHOTS;

// A landmark's observation with more than one photo (2026-11-30: observationImageAssetIds, a clue's imageAssetId): the
// first landmark of a playable journey in the generated content that has a hotspot on its second photo (the sample's
// clock tower with --with-sample, e.g. `npm run dev:sample`), skipped without one. The observation opens on the landmark's
// photo with only its points; ‹ › and a finger's swipe turn the photos, and a point on the second is found there and
// recorded once.
test("an observation with several photos turns to the second and finds the point on it", { tag: tier.gate }, async ({ page }) => {
  const tourism = generated<TourismCatalog>("tourism/catalog.json");
  const journeys = journeyCatalog().journeys.filter((journey) => journey.status === "available");
  const target = tourism.landmarks.flatMap((landmark) => {
    const second = landmark.observationImageAssetIds?.[0];
    const journey = journeys.find((item) => item.cities.some((city) => city.id === landmark.cityId));
    const clue = tourism.clues.find((item) => item.landmarkId === landmark.id && item.kind === "hotspot" && item.imageAssetId === second);
    return second && journey && clue ? [{ landmark, journeyId: journey.id, second, clue }] : [];
  })[0];
  test.skip(!target, "no playable journey has a hotspot on a second observation photo");
  const { landmark, journeyId, second, clue } = target!;
  const photos = [landmark.imageAssetId, ...landmark.observationImageAssetIds!];
  const pathOf = (id: string) => tourism.assets.find((asset) => asset.id === id)!.path;

  await page.goto("/");
  // State shortcut (lane 2 in docs/10): the landmark's city started, its scene opened and read to the observation (docs/17 stage 3b).
  const result = await page.evaluate(async ({ journeyId, cityId, landmarkId, modules }) => {
    const builders = await import(/* @vite-ignore */ modules.builders);
    const { saveGame } = await import(/* @vite-ignore */ modules.persistence);
    const { journeyStorage } = await import(/* @vite-ignore */ modules.journeyStorage);
    const observing = builders.openLandmarkObservation(builders.cityStart(cityId, ["航", "澪"]), landmarkId);
    return saveGame(journeyStorage(localStorage, journeyId), observing);
  }, { journeyId, cityId: landmark.cityId, landmarkId: landmark.id, modules: devModules });
  expect(result).toEqual({ ok: true });
  await page.reload();
  await ops.chooseJourney(page, journeyId);
  const recap = page.getByTestId("resume-recap");
  if (await recap.isVisible().catch(() => false)) await ops.endRecap(page);

  const image = page.getByTestId("observation-image");
  const prev = page.getByTestId("observation-photo-prev");
  const next = page.getByTestId("observation-photo-next");
  await expect(image).toHaveAttribute("src", new RegExp(`${pathOf(landmark.imageAssetId)}$`));
  await expect(page.getByTestId("observation-photo-count")).toHaveText(`写真 1 / ${photos.length}`);
  // The first photo: no ‹, only its own points (the second photo's is not marked).
  await expect(prev).toBeHidden();
  await expect(page.getByTestId(`hotspot-${clue.id}`)).toHaveCount(0);
  if (shots) await page.screenshot({ path: `${shots}/observation-photo-1.png` });

  await next.click();
  await expect(image).toHaveAttribute("src", new RegExp(`${pathOf(second)}$`));
  await expect(page.getByTestId("observation-photo-count")).toHaveText(`写真 2 / ${photos.length}`);
  await expect(prev).toBeVisible();
  const point = page.getByTestId(`hotspot-${clue.id}`);
  await expect(point).toHaveAccessibleName(`${clue.titleJa}を調べる`);
  await point.click();
  const detail = page.getByTestId("discovery-detail");
  await expect(detail.getByRole("heading", { level: 3 })).toHaveText(clue.titleJa);
  await expect(point).toHaveAccessibleName(`${clue.titleJa}（発見済み）`);
  await expect.poll(async () => (await readSave(page, journeyId)).discoveredClueIds.filter((id) => id === clue.id)).toEqual([clue.id]);
  if (shots) await page.screenshot({ path: `${shots}/observation-photo-2-found.png` });

  // Back with a finger's swipe to the right across the whole photo (「全体」 first: the point's explanation zoomed in, where a
  // drag moves the photo): the first photo again, the explanation put away.
  await page.getByTestId("zoom-reset").click();
  const box = (await page.getByTestId("observation-viewport").boundingBox())!;
  const y = box.y + box.height * 0.8;
  // A real touch (Chromium's DevTools protocol): Playwright's touchscreen only taps.
  const touch = await page.context().newCDPSession(page);
  const from = box.x + box.width * 0.2;
  const to = box.x + box.width * 0.8;
  await touch.send("Input.dispatchTouchEvent", { type: "touchStart", touchPoints: [{ x: from, y }] });
  for (let step = 1; step <= 6; step++)
    await touch.send("Input.dispatchTouchEvent", { type: "touchMove", touchPoints: [{ x: from + ((to - from) * step) / 6, y }] });
  await touch.send("Input.dispatchTouchEvent", { type: "touchEnd", touchPoints: [] });
  await expect(image).toHaveAttribute("src", new RegExp(`${pathOf(landmark.imageAssetId)}$`));
  await expect(detail).toHaveCount(0);
  await expect(prev).toBeHidden();

  // The clue book shows the point on its own photo, outlined there.
  await page.locator(".observation-overlay .notebook-button").click();
  await page.getByTestId("clue-picker").selectOption(clue.id);
  await expect(page.getByTestId(`clue-image-${clue.id}`).locator("image")).toHaveAttribute("href", new RegExp(`${pathOf(second)}$`));
  if (shots) await page.screenshot({ path: `${shots}/clue-book-photo-2.png` });
});
