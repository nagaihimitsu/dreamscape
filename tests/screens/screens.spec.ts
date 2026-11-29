import { createHash } from "node:crypto";
import { mkdirSync, readFileSync, writeFileSync } from "node:fs";
import path from "node:path";
import type { Shot } from "../../scripts/dev/screen-gallery";
import { debugExampleUrls } from "../../scripts/dev/screen-gallery";
import { debugQueryString } from "../../src/dev/debug-query";
import { debugGame, expect, ops, placeSave, playUntil, savedGame, test, type Page } from "../e2e/helpers";

// Screens for people checking by eye (`npm run screens`, docs/10「人が画面を確かめる」).
// Not a gate and no image comparison: each test only brings a screen up the way a
// player (or a Debug launch URL) does and saves it with its record for the gallery.
const out = process.env.SCREENS_OUT ?? path.resolve("artifacts/screens");

// The game's face (Noto Sans JP) comes from Google Fonts, which the E2E tests keep out (helpers' externalNetwork): without
// it every shot showed the wider fallback face, whose lines break where a player's never do (2026-11-29: 「出典・権利の
// 一覧」 on two lines only in the shots). The shots let it in (the route added last is asked first); without a network
// the fallback face shows, as before.
test.beforeEach(async ({ context }) => {
  await context.route(/^https:\/\/fonts\.(googleapis|gstatic)\.com\//u, (route) => route.continue());
});

async function save(page: Page, scene: string, titleJa: string, route: Shot["route"], width: number) {
  // The settled screen: no travel transition over it, every image loaded (so two runs match).
  await expect(page.getByTestId("travel-transition")).toHaveCount(0);
  // The full-page shot shows rows far below the fold; lazy images there would never
  // start loading, so ask for them now (the game itself keeps loading them lazily).
  await page.evaluate(() => { for (const image of document.images) if (image.loading === "lazy") image.loading = "eager"; });
  await expect.poll(() => page.evaluate(() => [...document.images].every((image) => image.complete))).toBe(true);
  // The face's characters load as they are first shown (its subsets): a shot before that shows the wider fallback face,
  // whose lines break where the game's never do (2026-11-29: 「出典・権利の一覧」 on two lines only in the shot).
  await page.evaluate(() => document.fonts.ready);
  const file = `shots/${width}/${scene}.png`;
  mkdirSync(path.join(out, `shots/${width}`), { recursive: true });
  const image = await page.screenshot({ path: path.join(out, file), fullPage: true, animations: "disabled", caret: "hide" });
  const shot: Shot = { scene, titleJa, route, width, file, sha256: createHash("sha256").update(image).digest("hex") };
  writeFileSync(path.join(out, `shots/${width}/${scene}.json`), JSON.stringify(shot, null, 2));
}

type FlowScene = { scene: string; titleJa: string; descriptionJa: string; open: (page: Page) => Promise<void> };
const toBattle = async (page: Page) => {
  await ops.startJourney(page);
  await ops.goTo(page, "p_duomo");
  await ops.readGuideToBattle(page);
};
/** The Golden Triangle journey at the start of Agra (its arrival read), free time at the inn: where its tour is sold (tour stage 2a). */
const toAgra = async (page: Page) => {
  await page.goto("/");
  await placeSave(page, "golden_triangle", "cityStart", "agra", ["航", "澪"]);
  await ops.chooseJourney(page, "golden_triangle");
  await expect(page.getByTestId("travel-menu")).toBeVisible();
  await ops.endRecap(page);
};
const flows: FlowScene[] = [
  { scene: "flow-title", titleJa: "タイトル画面", descriptionJa: "最初の画面", open: async (page) => {
    await page.goto("/");
    await expect(ops.startButton(page)).toBeVisible();
  } },
  { scene: "flow-credits", titleJa: "出典・権利の一覧", descriptionJa: "タイトル画面の「出典・権利の一覧」（開発用のサーバーなので、ライブラリの一覧は公開版で出るという案内）", open: async (page) => {
    await page.goto("/");
    await ops.openCredits(page, "title");
  } },
  { scene: "flow-credits-photos", titleJa: "出典・権利の一覧（ミラノ編の写真）", descriptionJa: "タイトル画面の「出典・権利の一覧」で「ミラノ編」を開く", open: async (page) => {
    await page.goto("/");
    const credits = await ops.openCredits(page, "title");
    await credits.getByTestId("credits-journey-milano").locator("summary").click();
  } },
  { scene: "flow-travel-menu", titleJa: "旅の始まりの行き先", descriptionJa: "ミラノの旅を始めた直後", open: (page) => ops.startJourney(page) },
  { scene: "flow-hud-menu", titleJa: "≡メニューを開いた状態", descriptionJa: "旅を始めて上の「メニュー」（セーブ・ロード・ゲームの設定）", open: async (page) => {
    await ops.startJourney(page);
    await ops.openMenu(page);
  } },
  { scene: "flow-settings", titleJa: "ゲームの設定", descriptionJa: "旅を始めて「メニュー」→「ゲームの設定」", open: async (page) => {
    await ops.startJourney(page);
    await ops.openSettings(page);
  } },
  { scene: "flow-settings-debug-mode", titleJa: "ゲームの設定のDebugモード（パスワード）", descriptionJa: "旅を始めて「メニュー」→「ゲームの設定」→「制作者向け」→「Debugモードをオンにする」、違うパスワードで「オンにする」", open: async (page) => {
    await ops.startJourney(page);
    const section = await ops.debugModeSection(await ops.openSettings(page));
    await section.getByRole("button", { name: "Debugモードをオンにする" }).click();
    await section.getByLabel("パスワード").fill("admin");
    await section.getByRole("button", { name: "オンにする", exact: true }).click();
    await expect(section.getByRole("alert")).toBeVisible();
    await section.scrollIntoViewIfNeeded();
  } },
  { scene: "flow-old-data", titleJa: "古い保存データの整理", descriptionJa: "旅を始め、旧版のセーブ・バックアップ・以前のミラノ編のクイズと旅のことばの記録を置いて「メニュー」→「ゲームの設定」→「古い保存データの整理」", open: async (page) => {
    await ops.startJourney(page);
    await page.evaluate(() => {
      localStorage.setItem("dreamscape.journey.golden_triangle.save.v1", JSON.stringify({ schemaVersion: 13, revision: 3 }));
      localStorage.setItem("dreamscape.journey.milano.save.v1.backup.1762500000000", "{damaged-save");
      localStorage.setItem("dreamscape.learning.v1", JSON.stringify({ schemaVersion: 1, records: {} }));
    });
    await ops.openOldDataCleanup(page);
  } },
  { scene: "flow-old-data-confirm", titleJa: "古い保存データの整理の確認", descriptionJa: "上と同じデータで、ミラノ編のバックアップを選んで「選んだデータを消去する」（ボタンは同じ位置に「消去せず戻る」「消去する」）", open: async (page) => {
    await ops.startJourney(page);
    await page.evaluate(() => {
      localStorage.setItem("dreamscape.journey.golden_triangle.save.v1", JSON.stringify({ schemaVersion: 13, revision: 3 }));
      localStorage.setItem("dreamscape.journey.milano.save.v1.backup.1762500000000", "{damaged-save");
      localStorage.setItem("dreamscape.learning.v1", JSON.stringify({ schemaVersion: 1, records: {} }));
    });
    const cleanup = await ops.openOldDataCleanup(page);
    await ops.chooseOldData(page, cleanup, [/ミラノ編のバックアップ/]);
  } },
  { scene: "flow-route-choice", titleJa: "移動手段の選択", descriptionJa: "旅を始めて「最後の晩餐」の写真札を選ぶ（紹介カードに徒歩と路面電車）", open: async (page) => {
    await ops.startJourney(page);
    const card = await ops.selectDestination(page, "p_supper");
    await expect(card.getByTestId("travel-mode-milano_last_supper_episode-tram")).toBeVisible();
  } },
  { scene: "flow-tourism-guide", titleJa: "観光案内", descriptionJa: "ドゥオモ広場へ歩いた直後", open: async (page) => {
    await ops.startJourney(page);
    await ops.goTo(page, "p_duomo");
    await expect(page.getByTestId("tourism-guide")).toBeVisible();
  } },
  { scene: "flow-battle-dialogue", titleJa: "バトルの会話", descriptionJa: "ドゥオモの案内を閉じて「進む」で対決の会話へ（場面の名前の札の行と会話の窓）", open: async (page) => {
    await toBattle(page);
    await expect(page.getByTestId("dialogue-text")).toBeVisible();
    await ops.settled(page);
  } },
  { scene: "flow-dialogue-hidden", titleJa: "会話の窓を隠した状態", descriptionJa: "対決の会話で「隠す」（下の目の印で会話を表示）", open: async (page) => {
    await toBattle(page);
    await ops.settled(page);
    await ops.hideDialogueWindow(page);
  } },
  { scene: "flow-battle-question", titleJa: "クイズバトルの問題", descriptionJa: "ドゥオモの案内を閉じて対決へ", open: async (page) => {
    await toBattle(page);
    await playUntil(page, (state) => state.activeBattle?.phase === "question");
  } },
  { scene: "flow-battle-feedback", titleJa: "回答後の解説", descriptionJa: "最初の問題にAで答えた後", open: async (page) => {
    await toBattle(page);
    await playUntil(page, (state) => state.activeBattle?.phase === "feedback");
  } },
  { scene: "flow-battle-result", titleJa: "バトルの結果と報酬", descriptionJa: "ドゥオモの対決をすべてAで答えた後", open: async (page) => {
    await toBattle(page);
    await playUntil(page, (state) => state.activeBattle?.phase === "result");
  } },
  { scene: "flow-date", titleJa: "デート（行き先と訪問先の写真）", descriptionJa: "ドゥオモの対決とその後の道中交流「切れた三本目」（最初の選択）の後、ノヴェチェント美術館のデートを始める", open: async (page) => {
    await toBattle(page);
    await playUntil(page, (state) => state.activeBattle?.phase === "result");
    await ops.toFreeTimeThroughScenes(page);
    await ops.goTo(page, "p_novecento");
    await expect(page.getByTestId("romance-scene")).toBeVisible();
    await ops.settled(page);
  } },
  { scene: "flow-tour-sheet", titleJa: "ツアーの一覧", descriptionJa: "インド編のアーグラに着いて、ツアーの札から「ツアーを見る」（宿のフロントとWeb予約の料金）", open: async (page) => {
    await toAgra(page);
    await ops.openTours(page);
  } },
  { scene: "flow-tour-booked", titleJa: "予約したツアー（明日の予定）", descriptionJa: "アーグラの宿のフロントでツアーを予約した後（「予約を取り消す」）", open: async (page) => {
    await toAgra(page);
    await ops.bookTour(page, "hotel_desk");
  } },
];

for (const flow of flows)
  test(`${flow.titleJa}（通常の操作）`, async ({ page }) => {
    await flow.open(page);
    await save(page, flow.scene, flow.titleJa, { kind: "flow", descriptionJa: flow.descriptionJa }, page.viewportSize()!.width);
  });

// The tour's car (tour stage 2a): booked at Agra's inn, then 休む. 「次の日」 and the tour day's scenes before the car play first
// (the morning at the inn, the car's narration and the encounter in the car, as in tour.spec.ts); the car's art shows as that
// encounter ends. Its last lines are tapped on with the page's clock held, so the art stays once it shows.
test("ツアーの車の移動（通常の操作）", async ({ page }) => {
  // Long flow (docs/10「不安定さと時間の決まり」): the night and three scenes are read before the car.
  test.setTimeout(120_000);
  const source = savedGame("golden_triangle");
  const inCar = "gt_agra_tour_out_mother";
  await toAgra(page);
  await ops.bookTour(page, "hotel_desk");
  await ops.sleep(page);
  // The night (「ホテルで休みました。」 with her word, until a tap; or 「次の日」 by itself), then the morning.
  await expect(page.locator("[data-testid=night-rest], [data-testid=time-passage]")).toBeVisible();
  await ops.settled(page);
  await expect(page.getByTestId("time-passage")).toHaveCount(0, { timeout: 10_000 });
  await playUntil(page, (state) => state.activeEncounter?.encounterId === inCar && !!state.activeEncounter.chosen?.length, { source });
  for (let step = 0; (await source(page))!.activeEncounter?.encounterId === inCar; step++) {
    expect(step, "the encounter in the car ends").toBeLessThan(40);
    const before = (await source(page))!.revision;
    await page.clock.resume();
    await ops.settled(page);
    const next = page.getByTestId("encounter-advance");
    const tap = await next.isVisible() ? next : page.getByTestId("dialogue-text");
    if (tap !== next) await expect(tap).toHaveAttribute("data-ready", "true");
    await ops.holdClock(page);
    await tap.click();
    await expect.poll(async () => (await source(page))!.revision).toBeGreaterThan(before);
  }
  await expect(page.getByTestId("travel-transition")).toHaveAttribute("data-kind", "car");
  const width = page.viewportSize()!.width;
  const file = `shots/${width}/flow-tour-car.png`;
  mkdirSync(path.join(out, `shots/${width}`), { recursive: true });
  const image = await page.screenshot({ path: path.join(out, file), fullPage: true, animations: "disabled", caret: "hide" });
  const shot: Shot = { scene: "flow-tour-car", titleJa: "ツアーの車の移動", width, file, sha256: createHash("sha256").update(image).digest("hex"),
    route: { kind: "flow", descriptionJa: "アーグラでツアーを予約して休み、翌朝の宿の場面・車の語り・車の中の交流の後の車の移動（時計を止めて撮る）" } };
  writeFileSync(path.join(out, `shots/${width}/flow-tour-car.json`), JSON.stringify(shot, null, 2));
});

// Debug mode's relationship-change strip (always on in Debug): a date after its first reply.
const changeUrl = debugQueryString({ dataMode: "real", cityId: "milano", scene: "date", target: "milano_brera_date_01",
  progress: "completed", affection: 0, trust: 0, spark: 0, roll: "positive" });
test("Debugの関係の変化（デートの返答の後）（Debug起動URL）", async ({ page }) => {
  await page.goto(`/${changeUrl}`);
  await ops.debugShown(page.getByTestId("debug-session"));
  await playUntil(page, (state) => !!state.activeDate?.frame.choices.length, { source: debugGame });
  await page.getByTestId("date-choice").first().click();
  await expect(page.getByTestId("relationship-change")).toBeVisible();
  await ops.settled(page);
  await save(page, "debug-relationship-change", "Debugの関係の変化（デートの返答の後）", { kind: "debug", url: changeUrl }, page.viewportSize()!.width);
});

// Every example URL of docs/10 that the normal development server opens (debug-state.test.ts proves they open); those with
// shot=1 (撮影の形) show the scene as play shows it, without Debug's bar and marks.
const examples = debugExampleUrls(readFileSync(path.resolve("docs/10_DEVELOPMENT_CHECKS.md"), "utf8"));
for (const [index, example] of examples.entries())
  test(`${example.titleJa}（Debug起動URL）`, async ({ page }) => {
    await page.goto(`/${example.url}`);
    // A scene opens in the Debug session (under its bar, unless shot=1); a prototype city's map opens its own preview.
    await expect(page.getByTestId("debug-session").getByRole("main").or(page.getByTestId("debug-prototype-preview"))).toBeVisible();
    await save(page, `debug-${String(index + 1).padStart(2, "0")}`, example.titleJa, { kind: "debug", url: example.url }, page.viewportSize()!.width);
  });
