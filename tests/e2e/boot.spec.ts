import { appendFileSync } from "node:fs";
import { allStorage, expect, expectNoDebugCode, generated, imageJourneys, isPackPath, journeyCatalog, ops, test, tier, withheldFiles } from "./helpers";
import { titleImageFile } from "../../src/content/code-images";
import { journeyFilesShip } from "../../src/content/journey-catalog";

// AGENTS.md 「データ・セーブ・品質」, docs/07 acceptance 1 and 12: every registered
// journey (from the generated catalog of this checkout, never a fixed list) opens
// its start screen, and opening the title writes no save. In the sample tier the list
// also has the sample journey, and in CI a journey just made by `npm run journey:new`
// (e2e.yml), which must open as a preparing journey.
test("the title screen opens every registered journey without writing a save, and a reload reopens the last playable one", { tag: [tier.gate, tier.prod, tier.smoke] }, async ({ page }) => {
  await page.goto("/");
  await expect(page).toHaveTitle(/Dreamscape/);
  const catalog = journeyCatalog();
  const selector = page.getByLabel("旅行編");
  const journeys = await selector.locator("option").evaluateAll((options) =>
    options.map((option) => ({ id: (option as HTMLOptionElement).value, name: option.textContent ?? "" })));
  expect(journeys.map((journey) => journey.id)).toEqual(catalog.journeys.map((journey) => journey.id));
  // Go through the journeys with the keyboard: each switch rebuilds the screen,
  // and the new screen's selector takes the focus back so the next key works.
  await selector.selectOption(journeys[0].id);
  await selector.focus();
  for (const [index, journey] of journeys.entries()) {
    if (index > 0) await page.keyboard.press("ArrowDown");
    await expect(selector).toHaveValue(journey.id);
    const entry = catalog.journeys.find((item) => item.id === journey.id)!;
    expect(journey.name).toBe(`${entry.nameJa}${entry.status === "preparing" ? "（準備中）" : ""}`);
    if (entry.status === "preparing") {
      // An unfinished journey cannot be played yet: it only says so (2026-11-29: no names stored for later).
      await expect(page.getByRole("status")).toHaveText("この旅行編は制作中です。公開をお待ちください。");
      await expect(ops.startButton(page)).toHaveCount(0);
      await expect(page.getByRole("button")).toHaveCount(0);
    } else {
      await expect(ops.startButton(page)).toBeVisible();
      // A title without a save offers the normal start (not a start that backs up a save).
      await expect(ops.startButton(page)).toHaveAccessibleName(ops.startLabel);
      // Before the trip starts, the heading names the selected journey's first city.
      await expect(page.getByTestId("journey-edition")).toHaveText(`${entry.cities[0].nameJa}の旅`);
      // The journey's own title art (a missing file fails the error guard), else the shared neutral scene.
      const art = page.getByTestId("title-art");
      await expect(art.getByTestId("scene-stamp")).toHaveText(entry.titleArt?.captionJa ?? "旅の余白 ／ 予定のない午後");
      await expect(art.locator("img")).toHaveCount(entry.titleArt ? 1 : 0);
      if (entry.titleArt) await expect(art.locator("img")).toHaveAttribute("src", new RegExp(`${titleImageFile(entry.id)}$`));
      else await expect(art.locator("[data-fallback]")).toHaveAttribute("data-fallback", "neutral");
    }
    await expect(selector).toBeFocused();
  }
  expect(Object.keys(await allStorage(page)).filter((key) => key.includes(".save."))).toEqual([]);
  // The title opens the journey last opened in this browser (src/app/last-journey.ts): the last playable
  // one gone through above, as a preparing journey is never reopened.
  await page.reload();
  await expect(selector).toHaveValue(catalog.journeys.filter((journey) => journey.status === "available").at(-1)!.id);
});

// A journey's opening movie (manifest openingMovie) fits the screen held upright and sideways: the 2026-11-17 review found
// the player kept the movie's 9:16 height on a screen wider than that, so a phone held sideways or a PC saw only its top
// quarter and never its title. The first playable journey with a movie, from the generated catalog.
test("an opening movie fits the screen held upright and sideways", { tag: tier.gate }, async ({ page }) => {
  const journey = journeyCatalog().journeys.find((entry) => entry.status === "available" && entry.openingMovie);
  test.skip(!journey, "no playable journey has an opening movie");
  await page.goto("/");
  await ops.chooseJourney(page, journey!.id);
  await ops.fillNames(page);
  await ops.startButton(page).click();
  const video = page.getByTestId("opening-movie").locator("video");
  // Its size is known (the box follows the movie's 9:16 only once the browser has read it).
  await expect.poll(() => video.evaluate((element: HTMLVideoElement) => element.videoHeight)).toBeGreaterThan(0);
  for (const size of [page.viewportSize()!, { width: 844, height: 390 }]) {
    await page.setViewportSize(size);
    await expect.poll(() => video.boundingBox()).toEqual({ x: 0, y: 0, ...size });
  }
});

// AGENTS.md 「本番ビルドでは、設定でパスワード…を入れてDebugモードをオンにした端末だけが使い、Debugの画面は
// タイトル画面で読み込むファイルに入れない」, docs/07 acceptance 14: in a fresh browser (Debug mode off) the
// production build ignores ?debug and ?character-preview, opens the normal title, has no test hook and
// loads none of Debug's files (debug-mode.spec.ts turns Debug mode on through 設定). The title loads the
// opening journey's part of the content and no other journey's.
test("with Debug mode off, the production build ignores ?debug and ?character-preview", { tag: tier.prod }, async ({ page, baseURL }) => {
  const requested: string[] = [];
  page.on("request", (request) => {
    const url = new URL(request.url());
    // The game's scripts and stylesheets, and the journeys' packs (plain files it fetches).
    if (url.origin === new URL(baseURL!).origin && (["script", "stylesheet"].includes(request.resourceType()) || isPackPath(url.pathname)))
      requested.push(url.pathname);
  });
  for (const query of ["?debug", "?character-preview", "?debug&scene=mi_milano_city_boss_01"]) {
    await page.goto(`/${query}`);
    await expect(ops.startButton(page)).toBeVisible();
    await expect(ops.startButton(page)).toHaveAccessibleName(ops.startLabel);
    await expect(page.getByTestId("debug-panel")).toHaveCount(0);
    await expect(page.getByTestId("debug-session")).toHaveCount(0);
    await expect(page.getByText("場面の確認")).toHaveCount(0);
  }
  expect(await page.evaluate(() => "__dreamscapeDebug" in window)).toBe(false);
  // The files index.html loads at once (eagerFiles), the game's and the opening journey's pack: no Debug code in any (Debug's lazy
  // chunks, whatever their names, are never requested), and no other journey's part.
  expect(requested.length).toBeGreaterThan(0);
  const opening = journeyCatalog().journeys.find((journey) => journey.status === "available")!.id;
  // The pack comes once the title is on screen (a title without a save does not wait for it: JourneyContentGate).
  await expect.poll(() => requested.some((path) => path.includes(`/journeys/${opening}/pack-`))).toBe(true);
  expect(await expectNoDebugCode(page, requested)).toEqual([opening]);
  // The icons are real images here (the dev server would answer a missing file with its page).
  const icons = await page.locator('link[rel="icon"], link[rel="apple-touch-icon"]').evaluateAll((links) =>
    links.map((link) => (link as HTMLLinkElement).href));
  expect(icons.length).toBeGreaterThan(0);
  for (const href of icons) {
    const response = await page.request.get(href);
    expect(response.status(), href).toBe(200);
    expect(response.headers()["content-type"], href).toMatch(/^image\//);
  }
});

// User decision 2026-11-16: the production build leaves out the served files (photos, pictures, sounds) of every
// journey players cannot open yet (content:build lists them, scripts/withheld-files.ts), and serves every other. The
// start screens of those journeys need none of them: the first test opens each without a missing file (the error guard).
test("the production build serves no photo or other file of a journey players cannot open yet", { tag: tier.prod }, async ({ page }) => {
  const catalog = journeyCatalog();
  const withheld = Object.entries(withheldFiles().journeys);
  expect(withheld.map(([journeyId]) => journeyId)).toEqual(catalog.journeys.filter((journey) => !journeyFilesShip(journey)).map((journey) => journey.id));
  const served = async (file: string) => {
    const response = await page.request.get(`/${file}`);
    // `vite preview` answers a missing file with 404, or with the page for a path it takes for one of the page's.
    return response.ok() && !response.headers()["content-type"]?.startsWith("text/html");
  };
  for (const [journeyId, files] of withheld) for (const file of files) expect(await served(file), `${journeyId}: ${file}`).toBe(false);
  // A playable journey's photo is there.
  const index = imageJourneys().journeys;
  const playable = catalog.journeys.find((journey) => journeyFilesShip(journey) && index[journey.id]?.length)!;
  const photo = generated<{ assets: { id: string; path: string }[] }>("tourism/catalog.json").assets.find((asset) => asset.id === index[playable.id][0])!;
  expect(await served(photo.path), `${playable.id}: ${photo.path}`).toBe(true);
});

// 2026-11-29: a slot without a save shows its title before its journey's content (its part) is in; a journey started
// meanwhile (its opening movie skipped) says 「読み込み中…」 on its button and begins as the content comes (JourneyContentGate, GameApp journeyReady). The game's
// service worker would serve the part past the page's route, so this page has none.
test.describe(() => {
test.use({ serviceWorkers: "block" });
test("a first visit sees the title before its journey's content is in, and a journey started meanwhile begins as it comes", { tag: tier.prod }, async ({ page }) => {
  let release = () => {};
  const held = new Promise<void>((resolve) => { release = resolve; });
  await page.route("**/journeys/milano/pack-*.json", async (route) => { await held; await route.continue(); });
  await page.goto("/");
  await ops.chooseJourney(page, "milano");
  await ops.fillNames(page);
  await ops.startButton(page).click();
  await ops.skipOpeningMovie(page);
  await expect(ops.startButton(page)).toHaveText("読み込み中…");
  await expect(ops.startButton(page)).toBeDisabled();
  release();
  await expect(ops.startButton(page)).toHaveCount(0);
  await expect(page.getByTestId("journey-context")).toBeVisible();
});

// 2026-11-30: before the game's own files, a first visit sees its title already (EarlyTitle): the names and the difficulty
// entered there and a press of 「旅をはじめる」 go on in the game's title, which begins the journey once the game is in.
test("a first visit's title shows before the game's files, and what is entered there starts the journey once they come", { tag: tier.prod }, async ({ page }) => {
  let release = () => {};
  const held = new Promise<void>((resolve) => { release = resolve; });
  await page.route("**/assets/GameApp-*.js", async (route) => { await held; await route.continue(); });
  await page.goto("/");
  await expect(ops.startButton(page)).toBeVisible();
  await expect(page.getByTestId("offline-entry")).toHaveCount(0);
  await page.getByLabel("旅行編").selectOption("milano");
  await ops.fillNames(page, ["航", "澪"]);
  await ops.startButton(page).click();
  await expect(ops.startButton(page)).toHaveText("読み込み中…");
  release();
  await ops.skipOpeningMovie(page);
  await expect(page.getByTestId("journey-context")).toBeVisible();
  expect(await ops.readTravelers(page)).toBe("航 と 澪");
});

// 2026-11-30: what the title before the game took is for the game opened then. Opening another slot builds the game
// again, which must not press 「旅をはじめる」 again (an empty slot began a journey at once instead of its title). A title on
// a slot without a save lists the other slots' saves as they are once the journey's content is in (before it, a valid one
// read as unreadable).
test("the title before the game hands its press to that game only, and another slot's save lists as itself", { tag: tier.prod }, async ({ page }) => {
  let releaseGame = () => {};
  const gameHeld = new Promise<void>((resolve) => { releaseGame = resolve; });
  await page.route("**/assets/GameApp-*.js", async (route) => { await gameHeld; await route.continue(); });
  await page.goto("/");
  await page.getByLabel("旅行編").selectOption("milano");
  await ops.fillNames(page, ["航", "澪"]);
  await ops.startButton(page).click();
  releaseGame();
  await ops.skipOpeningMovie(page);
  await expect(page.getByTestId("journey-context")).toBeVisible();
  let dialog = await ops.openSaveLoad(page, "save");
  await dialog.getByTestId("save-slot-2").getByRole("button", { name: /にセーブ$/u }).click();
  await expect(ops.sessionToast(page)).toHaveText("セーブ2に保存しました。");
  dialog = await ops.openSaveLoad(page, "load");
  await dialog.getByTestId("save-slot-3").getByRole("button", { name: /で新しくはじめる$/u }).click();
  await expect(ops.startButton(page)).toBeVisible();
  await expect(page.getByLabel("主人公の名前")).toHaveValue("");
  // The page opens again on セーブ3 (still empty): セーブ2 is listed once the content is in.
  let releasePart = () => {};
  const partHeld = new Promise<void>((resolve) => { releasePart = resolve; });
  await page.route("**/journeys/milano/pack-*.json", async (route) => { await partHeld; await route.continue(); });
  await page.reload();
  await expect(ops.startButton(page)).toBeVisible();
  await expect(page.getByTestId("save-slot-2")).toHaveCount(0);
  releasePart();
  await expect(page.getByTestId("save-slot-2")).toContainText("航・澪");
});
});

// Report only (user decision: load size is measured and reported, not a gate). Counts
// every response of the game's origin until the title screen and its images are
// shown: headers plus body as sent (`vite preview` does not compress; GitHub Pages
// gzips text files, so the published transfer is smaller for scripts and styles).
test("reports how many bytes the title screen loads", { tag: tier.prod }, async ({ page }, testInfo) => {
  const sizes: Promise<{ type: string; url: string; bytes: number }>[] = [];
  page.on("requestfinished", (request) => sizes.push(request.sizes().then((size) => ({
    type: request.resourceType(), url: new URL(request.url()).pathname, bytes: size.responseHeadersSize + size.responseBodySize,
  }))));
  await page.goto("/");
  await expect(ops.startButton(page)).toBeVisible();
  await page.waitForLoadState("load");
  await expect.poll(() => page.evaluate(() => [...document.images].every((image) => image.complete))).toBe(true);
  const files = await Promise.all(sizes);
  const byType = [...new Set(files.map((file) => file.type))].map((type) => {
    const list = files.filter((file) => file.type === type);
    return { type, files: list.length, bytes: list.reduce((sum, file) => sum + file.bytes, 0) };
  }).sort((left, right) => right.bytes - left.bytes);
  const total = files.reduce((sum, file) => sum + file.bytes, 0);
  const kib = (bytes: number) => `${(bytes / 1024).toFixed(1)} KiB`;
  const summary = [
    "### タイトル画面までの読み込み量（本番ビルド・報告のみ）", "",
    `合計 ${kib(total)}（${files.length}ファイル）`, "",
    "| 種類 | ファイル数 | 量 |", "| --- | --- | --- |",
    ...byType.map((row) => `| ${row.type} | ${row.files} | ${kib(row.bytes)} |`), "",
  ].join("\n");
  testInfo.annotations.push({ type: "タイトル画面までの読み込み量", description: `合計 ${kib(total)}（${files.length}ファイル）` });
  await testInfo.attach("title-transfer.json", { body: JSON.stringify({ total, byType, files }, null, 2), contentType: "application/json" });
  await testInfo.attach("title-transfer.md", { body: summary, contentType: "text/markdown" });
  if (process.env.GITHUB_STEP_SUMMARY) appendFileSync(process.env.GITHUB_STEP_SUMMARY, `${summary}\n`);
  console.log(summary);
  expect(total).toBeGreaterThan(0);
});
