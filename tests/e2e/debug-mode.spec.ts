import { DEBUG_MODE_KEY } from "../../src/app/debug-mode";
import { journeyFilesShip } from "../../src/content/journey-catalog";
import { debugQueryString } from "../../src/dev/debug-query";
import { allStorage, bothStorages, expect, expectNoDebugCode, generated, isPackPath, journeyCatalog, ops, test, tier, type Page } from "./helpers";

// User decision 2026-11-08: anyone can turn Debug mode on in ゲームの設定 (≡メニュー) with the password 「adminmode」
// (not a secret: anyone may see it; it only prevents turning it on by accident). While it is on,
// the production build opens Debug's 「場面の確認」, and choices show their relationship changes.
// Production tier only (docs/10): the gate expression (`import.meta.env.DEV || readDebugMode(…)`) and the
// title page's files matter only in the production build, where Debug ships as lazily loaded files; the
// development server always offers Debug. Its development-server check (nothing from src/dev/ before
// Debug is opened) is not covered here. Real UI only: no Debug test hook, no
// dev-server modules; Debug is entered through the switch's link and a launch URL built in Node.
// Not lane 1 (docs/10): it enters Debug, which the real-flow specs never do.

/** Debug is loaded only when opened (a lazy chunk): it gets a page load's time. */
const debugTimeout = 30_000;

/** The date's replies (a date is a scene since docs/17 stage 4b). */
const repliesOf = (page: Page) => page.getByTestId("encounter-screen").locator("[data-choice]");

/** Tap the line on until the date offers its replies. */
async function readUntilReplies(page: Page) {
  const replies = repliesOf(page);
  for (let step = 0; step < 60 && !(await replies.first().isVisible()); step++) {
    await ops.settled(page);
    await page.getByTestId("dialogue-text").click();
  }
  await expect(replies.first()).toBeEnabled();
  await ops.settled(page);
}

// A long flow (docs/10「不安定さと時間の決まり」): five page loads (title, reload, 場面の確認, a launch
// URL, back to the game), Debug's lazy files and a date read to its replies.
test("Debug mode: the password in ゲームの設定 turns it on for this device, opens 場面の確認 and shows changes, and ゲームの設定 turns it off", { tag: tier.prod }, async ({ page, baseURL }) => {
  test.setTimeout(120_000);
  // The game's own scripts and stylesheets (the web fonts' stylesheet comes from another origin).
  const requested: string[] = [];
  page.on("request", (request) => {
    const url = new URL(request.url());
    // The game's scripts and stylesheets, and the journeys' packs (plain files it fetches).
    if (url.origin === new URL(baseURL!).origin && (["script", "stylesheet"].includes(request.resourceType()) || isPackPath(url.pathname)))
      requested.push(url.pathname);
  });
  await ops.startJourney(page);
  // (The game's own セーブ・ロード has the way into 「オフラインで遊ぶ」; Debug's has none: below.)
  const gameSaveLoad = await ops.openSaveLoad(page);
  await expect(gameSaveLoad.getByTestId("offline-save-load-entry")).toBeVisible();
  await ops.closeDialog(gameSaveLoad);
  let settings = await ops.openSettings(page);
  const before = await allStorage(page);
  // While it is off, it waits folded in ゲームの設定's 「制作者向け」 (2026-11-14), the last group.
  await expect(settings.locator("details.settings-creator")).not.toHaveAttribute("open");
  const section = await ops.debugModeSection(settings);
  const start = section.getByRole("button", { name: "Debugモードをオンにする" });

  // The password form: an empty field cannot be sent; a wrong password says so and changes nothing.
  await start.click();
  const field = section.getByLabel("パスワード");
  await expect(field).toBeFocused();
  const submit = section.getByRole("button", { name: "オンにする", exact: true });
  await expect(submit).toBeDisabled();
  await field.fill("admin");
  await submit.click();
  await expect(section.getByRole("alert")).toHaveText("パスワードが違います。");
  await expect(field).toBeFocused();
  expect(await allStorage(page)).toEqual(before);
  // 「やめる」 closes the form and gives the focus back.
  await section.getByRole("button", { name: "やめる" }).click();
  await expect(start).toBeFocused();

  // The password as a phone types it (a capital first letter, a trailing space) turns it on: only its key is written.
  // While it was off, ゲームの設定 showed no Debug-only control (and loaded none: checked below).
  const voiceRate = settings.getByTestId("debug-voice-rate");
  await expect(voiceRate).toHaveCount(0);
  const requestedWhileOff = requested.length;
  await start.click();
  await field.fill("Adminmode ");
  await field.press("Enter");
  const on = section.getByText("Debugモードはオンです（この端末だけ）。");
  await expect(on).toBeFocused();
  await expect(field).toHaveCount(0);
  expect(await allStorage(page)).toEqual({ ...before, [DEBUG_MODE_KEY]: "on" });
  await ops.closeDialog(settings);

  // A preference of this device: still on after a reload; ゲームの設定 then shows Debug's 台詞の声の速さ, its
  // 「制作者向け」 open.
  await page.reload();
  settings = await ops.openSettings(page);
  await expect(on).toBeVisible();
  await expect(voiceRate).toBeVisible();

  // Until Debug is opened, the page loads no Debug code: the files index.html loads at once and those the game
  // loads later (Milan's part of the content, the map, …), none with Debug's code (expectNoDebugCode; Debug's chunks
  // are loaded later, whatever their names), and, once Debug mode is on, the parts that ゲームの設定 shows under the
  // switch, each a chunk of its own: 撮影の形 (DebugShotSetting.tsx and its stylesheet), the note of 最初の3分の計測
  // (IntroTimingNote.tsx) and 台詞の声の速さ (DebugVoiceRate.tsx and its stylesheet). None of them while it is off.
  const debugModeParts = [/^\/assets\/DebugShotSetting-[\w-]+\.(?:js|css)$/u, /^\/assets\/IntroTimingNote-[\w-]+\.js$/u,
    /^\/assets\/DebugVoiceRate-[\w-]+\.(?:js|css)$/u];
  const isDebugModePart = (path: string) => debugModeParts.some((part) => part.test(path));
  expect(requestedWhileOff).toBeGreaterThan(0);
  // The title opens the first playable journey (the Indian one since #367) and fetches its part once it is on screen
  // (2026-11-30), so perhaps not before Milan is chosen; Milan's is then loaded. No other journey's.
  const titleJourney = journeyCatalog().journeys.find((journey) => journey.status === "available")!.id;
  const parts = await expectNoDebugCode(page, requested.slice(0, requestedWhileOff));
  expect(parts).toContain("milano");
  expect(parts.filter((id) => id !== titleJourney && id !== "milano")).toEqual([]);
  expect(requested.slice(requestedWhileOff).some(isDebugModePart)).toBe(true);
  await expectNoDebugCode(page, requested.slice(requestedWhileOff), isDebugModePart);

  // 「場面の確認を開く」 opens Debug on its own page; Debug leaves the player's storage as it was.
  const kept = await bothStorages(page);
  await Promise.all([
    page.waitForURL((address) => address.search === "?debug"),
    section.getByRole("link", { name: "場面の確認を開く" }).click(),
  ]);
  await expect(page.getByTestId("debug-panel")).toBeVisible({ timeout: debugTimeout });
  // 「オフラインで遊ぶ」 belongs to the game's own page: 場面の確認 has no way into it.
  await expect(page.getByText("オフラインで遊ぶ")).toHaveCount(0);
  await page.goto(`/${debugQueryString({ dataMode: "real", scene: "mi_milano_brera_date_01",
    progress: "completed", affection: 0, trust: 0, spark: 0, roll: "positive" })}`);
  await expect(page.getByTestId("debug-session")).toBeVisible({ timeout: debugTimeout });
  await readUntilReplies(page);
  await repliesOf(page).first().click();
  const strip = page.getByTestId("relationship-change");
  await expect(strip).toContainText(/(親しさ|信頼|恋愛の意識) [+−]\d+（−?\d+→−?\d+）/u);
  await expect(strip).toContainText(/反応：噛み合った（噛み合う確率 \d+%）/u);
  // Debug's own ゲームの設定 has no Debug-mode switch, and its 「セーブ・ロード」 keeps Debug's wording (also in production).
  const saveLoad = await ops.openSaveLoad(page, "save");
  await expect(saveLoad.getByRole("button", { name: "Debug用の一時データの消去" })).toBeVisible();
  await expect(saveLoad.getByTestId("offline-save-load-entry")).toHaveCount(0);
  await ops.closeDialog(saveLoad);
  settings = await ops.openSettings(page);
  await expect(settings.getByTestId("debug-mode-setting")).toHaveCount(0);
  // …and no 「オフライン」 group: nothing is kept on a device from a Debug page.
  await expect(settings.getByRole("heading", { name: "オフライン", exact: true })).toHaveCount(0);
  await expect(settings.getByText("オフラインで遊ぶ")).toHaveCount(0);
  await ops.closeDialog(settings);
  await page.getByRole("button", { name: "場面の選択へ戻る" }).click();
  await expect(page.getByTestId("debug-panel")).toBeVisible();
  await Promise.all([
    page.waitForURL((address) => address.search === ""),
    page.getByRole("link", { name: "通常プレイに戻る" }).click(),
  ]);
  await expect(page.getByTestId("travel-menu")).toBeVisible();
  expect(await bothStorages(page)).toEqual(kept);

  // Off needs no password; the key goes, and the switch offers 「オンにする」 again with the focus on it.
  settings = await ops.openSettings(page);
  await section.getByRole("button", { name: "Debugモードをオフにする" }).click();
  await expect(section.getByText("Debugモードをオフにしました。")).toBeVisible();
  await expect(start).toBeFocused();
  await expect(voiceRate).toHaveCount(0);
  expect(await allStorage(page)).not.toHaveProperty([DEBUG_MODE_KEY]);
  await ops.closeDialog(settings);
  // With it off, the production build ignores ?debug again.
  await page.goto("/?debug");
  await expect(page.getByTestId("travel-menu")).toBeVisible();
  await expect(page.getByTestId("debug-panel")).toHaveCount(0);
});

// User decision 2026-11-16: the production build has none of the served files (photos, pictures, sounds) of a journey
// players cannot open yet. Its Debug still opens such a journey's cities: the map and routes of a city still drawn on
// the map only (its map and transport: the city alone in the URL) and 仮の場面 (copies of a playable city, with that city's photos). Neither asks for a file
// the build left out: the error guard fails on a missing image. Debug mode is on from the start (the test above turns
// it on through ゲームの設定).
test("production Debug opens the cities of a journey players cannot open yet without a file the build left out", { tag: tier.prod }, async ({ page }) => {
  test.setTimeout(120_000);
  await page.addInitScript((key) => localStorage.setItem(key, "on"), DEBUG_MODE_KEY);
  // The cities with scenes of their own (an authored story, not 仮の場面).
  const authored = new Set(generated<{ scenes: { cityId?: string }[] }>("../scenes.json").scenes.flatMap((scene) => scene.cityId ?? []));
  const images = () => page.evaluate(() => [...document.images].map((image) => ({ src: image.src, complete: image.complete })));
  let opened = 0;
  for (const journey of journeyCatalog().journeys.filter((item) => !journeyFilesShip(item))) {
    const [city] = journey.cities;
    if (generated<{ productionStatus: string }>(`cities/${city.id}.json`).productionStatus === "prototype") {
      await page.goto(`/${debugQueryString({ dataMode: "real", cityId: city.id })}`);
      await expect(page.getByTestId("debug-prototype-preview")).toBeVisible({ timeout: debugTimeout });
      opened += 1;
    }
    // 仮の場面 replace the cities of a journey with no scene of its own yet (src/dev/test-cities.ts): its landmark's scene, `<city>_battle`.
    if (!journey.cities.some((item) => authored.has(item.id))) {
      await page.goto(`/${debugQueryString({ dataMode: "fixture", cityId: city.id, scene: `${city.id}_battle` })}`);
      await expect(page.getByTestId("debug-session")).toBeVisible({ timeout: debugTimeout });
      await expect.poll(async () => (await images()).length, `${city.id}: 仮の場面 show the photos of the city they copy`).toBeGreaterThan(0);
      await expect.poll(async () => (await images()).every((image) => image.complete)).toBe(true);
      opened += 1;
    }
  }
  // Nothing to open only once every journey is playable.
  expect(opened > 0 || journeyCatalog().journeys.every(journeyFilesShip)).toBe(true);
});
