import { DOUBLE_TAP_WINDOW_MS } from "../../src/components/double-tap";
import { expect, expectNoActiveScene, generated, journeyCatalog, ops, playUntil, presentationKey, readSave, savedGame, test, tier, type Locator } from "./helpers";

// Lane 1 (docs/10): the real flow from the title screen, no Debug, no state shortcut.
// docs/07 acceptance 1–4 (names, a date starting once and finishing).
test("a new Milan journey walks to the Duomo, plays its scene (guide, observation, quiz) and a date, and returns to free time", { tag: [tier.gate, tier.prod, tier.smoke] }, async ({ page }) => {
  test.setTimeout(120_000);
  // Time runs normally; it is paused only for the typewriter check below.
  await page.clock.install();
  // A name that looks like markup is shown as plain text (AGENTS.md: player input is text, never HTML).
  await ops.startJourney(page, "milano", ["<b>航</b>", "澪"]);
  const menu = page.getByTestId("travel-menu");
  // The name is kept as written (ゲームの設定's field).
  expect(await ops.readTravelers(page)).toBe("<b>航</b> と 澪");

  // Walking to the Duomo opens its scene on arrival, its guide's lines first (docs/17 stage 3b).
  // The default typewriter (文字送り「ふつう」, motion not reduced), which every
  // player starts with (AGENTS.md: 文字送り速度・スキップ, 誤タップ防止): the first
  // tap on a line still being written completes it without changing the save,
  // the second tap goes on to the next line.
  await page.emulateMedia({ reducedMotion: "no-preference" });
  await ops.goTo(page, "milano_duomo");
  await expect(page.getByTestId("encounter-screen")).toBeVisible();
  // The talk's tools (at the scene's lower left, DialogueControls) hold the harmless 「隠す」 as in every scene.
  await expect(page.getByRole("group", { name: "会話の操作" }).getByRole("button", { name: "会話ウィンドウを隠す", exact: true })).toBeVisible();
  // Over the scene the header shows the place and time and ≡メニュー.
  await expect(page.locator(".hud-place", { hasText: "ドゥオモ広場" })).toBeVisible();
  await expect(page.getByTestId("travel-transition")).toHaveCount(0);
  const line = page.getByTestId("dialogue-text");
  await expect(line).toHaveAttribute("data-ready", "true");
  // Freeze the page's clock so the next line cannot finish writing by itself (once the
  // scene that has just started takes taps: a new scene holds them for a moment).
  await ops.settled(page);
  await ops.holdClock(page);
  const first = await readSave(page);
  await line.click();
  await expect.poll(async () => (await readSave(page)).revision).toBe(first.revision + 1);
  await expect(line).toHaveAttribute("data-ready", "false");
  await line.click();
  await expect(line).toHaveAttribute("data-ready", "true");
  expect((await readSave(page)).revision).toBe(first.revision + 1);
  await line.click();
  await expect.poll(async () => (await readSave(page)).revision).toBe(first.revision + 2);
  // Tap anywhere (user idea, 2026-11-07): a tap on the picture above the window acts like a
  // tap on the line, one step per tap, and a control is not the picture.
  const picture = await ops.sceneBackgroundPoint(page);
  await expect(line).toHaveAttribute("data-ready", "false");
  await ops.tapAt(page, picture);
  await expect(line).toHaveAttribute("data-ready", "true");
  expect((await readSave(page)).revision).toBe(first.revision + 2);
  await ops.tapAt(page, picture);
  await expect.poll(async () => (await readSave(page)).revision).toBe(first.revision + 3);
  await expect(line).toHaveAttribute("data-ready", "false");
  // The log (a control in the window) and 画面の出典 (in the header above the scene; 英語ノート until 2026-11-20)
  // open and close without moving the story or finishing the line, also when its
  // 「閉じる」 gets a quick double tap: its second tap would land on what the dialog leaves
  // behind, and a header's close holds every tap for a moment (Modal.tsx, 2026-11-14).
  await ops.closeDialog(await ops.openDialogueLog(page));
  // Its 「× 閉じる」 (2026-11-14: in the title bar, no longer at the foot) holds the taps for a moment; the page's clock
  // is held here, so it is moved on past that moment.
  await expect(page.locator("html[data-tap-hold]")).toHaveCount(1);
  await page.clock.fastForward(DOUBLE_TAP_WINDOW_MS);
  // A tap on the dimmed page beside the log closes it as well (a dialog for viewing, 2026-11-14), and reads nothing on:
  // it holds the taps for a moment like its 「× 閉じる」.
  const log = await ops.openDialogueLog(page);
  const logBox = (await log.boundingBox())!;
  await page.touchscreen.tap(logBox.x + logBox.width / 2, logBox.y / 2);
  await expect(log).toBeHidden();
  await expect(page.locator("html[data-tap-hold]"), "the tap beside the log holds the taps").toHaveCount(1);
  await page.clock.fastForward(DOUBLE_TAP_WINDOW_MS);
  expect((await readSave(page)).revision).toBe(first.revision + 3);
  await expect(line).toHaveAttribute("data-ready", "false");
  // 画面の出典 (the scene's photo) opens at once.
  await ops.menuItem(page, "画面の出典");
  const note = page.getByRole("dialog", { name: "画面の出典" });
  await expect(note).toBeVisible();
  const closeNote = await ops.centerOf(note.getByRole("button", { name: "閉じる", exact: true }));
  await ops.doubleTap(page, closeNote);
  await expect(note).toBeHidden();
  await expect(page.locator("html[data-tap-hold]"), "the close holds the taps for a moment").toHaveCount(1);
  expect((await readSave(page)).revision).toBe(first.revision + 3);
  await page.clock.fastForward(DOUBLE_TAP_WINDOW_MS);
  await expect(page.locator("html[data-tap-hold]"), "and lets them go").toHaveCount(0);
  // Its close lies over the scene or, for a tall dialog like this one, the header: the second tap pressed neither.
  expect(await page.evaluate(({ x, y }) => {
    const under = document.elementFromPoint(x, y);
    return under?.closest('[data-testid="encounter-screen"]') ? "scene" : under?.closest(".journey-hud") ? "header" : "other";
  }, closeNote), "the second tap's point is over the scene or the header").not.toBe("other");
  await expect(page.getByTestId("hud-menu-panel")).toBeHidden();
  expect((await readSave(page)).revision).toBe(first.revision + 3);
  await expect(line).toHaveAttribute("data-ready", "false");
  // ≡メニュー's panel over the scene (UI redesign §3.1): while it is open the line is not written
  // on (the clock moves 2 s), and a tap on the picture only closes the panel (its layer takes
  // the tap, outside the scene) and gives the focus back to ≡メニュー; the line stays as it was.
  // That tap counts as a tap over something, so the tap on the line below is still its second.
  const unrevealed = () => line.locator(".unrevealed").evaluate((element) => element.textContent!.length);
  const left = await unrevealed();
  const panel = await ops.openMenu(page);
  await expect(panel.getByRole("button", { name: "画面の出典", exact: true })).toBeFocused();
  await page.clock.fastForward(2_000);
  expect(await unrevealed(), "the line waits while the panel is open").toBe(left);
  await ops.tapAt(page, picture);
  await expect(panel).toBeHidden();
  await expect(ops.settingsButton(page)).toBeFocused();
  await expect(line).toHaveAttribute("data-ready", "false");
  expect(await unrevealed()).toBe(left);
  expect((await readSave(page)).revision).toBe(first.revision + 3);
  // A tap on the line itself right after those presses counts as a press's second tap (the
  // clock is held, so it falls within the double-tap window): it does not finish the line.
  const lineBox = (await line.boundingBox())!;
  await page.touchscreen.tap(lineBox.x + lineBox.width / 2, lineBox.y + lineBox.height / 2);
  await expect(line).toHaveAttribute("data-ready", "false");
  expect((await readSave(page)).revision).toBe(first.revision + 3);
  await page.clock.resume();
  // The line now being written finishes by itself; later lines appear whole.
  await expect(line).toHaveAttribute("data-ready", "true");
  // 自動送り (ゲームの設定) waits while ≡メニュー's panel is open too (UI redesign §5.3). With the line
  // written in full and the clock held, the clock moves past the longest wait (7 s) with the panel
  // open: the story stays. Once the panel is closed the line reads on by itself. 自動送り is turned
  // off again for the rest of the journey.
  const settings = await ops.openSettings(page);
  await settings.getByLabel("自動送りする").check();
  await ops.holdClock(page);
  await ops.closeDialog(settings);
  // The header's close holds taps for a moment (Modal.tsx); the held clock lets them go.
  await page.clock.fastForward(DOUBLE_TAP_WINDOW_MS);
  const waiting = await readSave(page);
  const waitingText = await line.textContent();
  const menuPanel = await ops.openMenu(page);
  await page.clock.fastForward(8_000);
  await expect(line).toHaveText(waitingText!);
  expect((await readSave(page)).revision, "自動送り waited while the panel was open").toBe(waiting.revision);
  await page.keyboard.press("Escape");
  await expect(menuPanel).toBeHidden();
  await page.clock.fastForward(8_000);
  await expect.poll(async () => (await readSave(page)).revision, "自動送り read on once the panel was closed").toBe(waiting.revision + 1);
  await page.clock.resume();
  await ops.setAutoAdvance(page, false);
  // The line it read on to is written letter by letter (it waited while the settings were open).
  await expect(line).toHaveAttribute("data-ready", "true");
  await page.emulateMedia({ reducedMotion: "reduce" });
  // The scene's -> observe -> (after its guide's lines) opens the Duomo's observation.
  await playUntil(page, (state) => state.activeScene?.call === "observe");
  await expect(page.getByTestId("observation-viewport")).toBeVisible();
  // 「進む →」 is a row of its own (2026-11-14, the phone UI audit: it was the smallest button). A point's
  // explanation opens as a sheet over the observation's lower part, its heading and 「説明を閉じる」 in view at once (it
  // opened at the screen's bottom edge, in a small scroll box); 「説明を閉じる」 puts it away.
  expect((await page.getByTestId("observation-proceed").boundingBox())!.width)
    .toBeGreaterThan((await page.getByTestId("zoom-in").boundingBox())!.width);
  const lowest = await page.locator('[data-testid^="hotspot-"]').evaluateAll((points) => points
    .map((point) => ({ id: point.getAttribute("data-testid")!, y: point.getBoundingClientRect().y })).sort((a, b) => b.y - a.y)[0].id);
  await page.getByTestId(lowest).click();
  const detail = page.getByTestId("discovery-detail");
  await expect(detail.getByRole("heading", { level: 3 })).toBeInViewport({ ratio: 1 });
  await expect(detail.getByRole("button", { name: "説明を閉じる", exact: true })).toBeInViewport({ ratio: 1 });
  await detail.getByRole("button", { name: "説明を閉じる", exact: true }).click();
  await expect(detail).toHaveCount(0);

  // From the observation the scene goes on to its quiz; every answer and line is saved before the next.
  await page.getByRole("button", { name: "進む", exact: true }).click();
  // The place shows in the header over the battle (the scene has no label of its own since 2026-11-11), a
  // near miss outside the scene: a tap on it does not read the battle's talk on. The battle's first line is
  // written whole here (reduced motion).
  const talking = await playUntil(page, (state) => !!state.activeScene && !state.activeScene.call);
  const battleLine = await line.textContent();
  await ops.tapAt(page, await ops.centerOf(page.getByTestId("journey-context")));
  await expect(line).toHaveText(battleLine!);
  expect((await readSave(page)).revision, "a tap on the header's place does not read on").toBe(talking.revision);
  // A quick double tap on an answer (誤タップ防止, user decision: the second tap is
  // ignored) records one answer and stays on that question's feedback. After the
  // first tap the verdict and feedback appear and the screen shifts, so the second
  // tap can land on another control (on this phone and question 「相手の反応を見る」,
  // which would skip the feedback; elsewhere 「英文を確認する」 or 「訳を見る」): it must
  // not act. The page's clock is held, so the two taps count as one double tap
  // however slow the machine.
  const question = await playUntil(page, (state) => state.activeScene?.call === "question" && state.activeScene.answers?.length === 2);
  const answer = page.getByTestId("answer-C");
  await answer.scrollIntoViewIfNeeded();
  const box = (await answer.boundingBox())!;
  await ops.holdClock(page);
  await page.mouse.dblclick(box.x + 6, box.y + 12);
  await expect(page.getByTestId("battle-feedback")).toBeVisible();
  const answered = await readSave(page);
  expect(answered.revision).toBe(question.revision + 1);
  expect(answered.activeScene).toMatchObject({ call: "feedback" });
  expect(answered.activeScene!.answers).toHaveLength((question.activeScene!.answers?.length ?? 0) + 1);
  await expect(page.getByRole("dialog")).toHaveCount(0);
  await expect(page.locator("[aria-expanded=true], details[open]")).toHaveCount(0);
  // Taps after the double-tap window act again.
  await page.clock.fastForward(DOUBLE_TAP_WINDOW_MS);
  await page.clock.resume();
  // Nora's scene after the Duomo's quiz scene (「切れた三本目」) comes before free time: its first choice gives her blue pick.
  // Both are done scenes (the quiz is a scene since docs/17 stage 2c-2).
  const free = await ops.toFreeTimeThroughScenes(page);
  expect(free.counts).toEqual({ milano_stories: 1 });
  expect(free.doneSceneIds).toEqual(["mi_milano_duomo_01", "mi_milano_duomo_string"]);
  expect(free.inventory.mi_milano_blue_pick).toBe("held");
  const cleared = await ops.openRecords(page);
  // 旅の記録 of a journey without posts is its 「写真」 alone (2026-11-27: 「体験」 made the SNS).
  await expect(cleared.getByRole("heading", { name: /^写真/u })).toBeVisible();
  await expect(cleared.getByTestId("travel-log-sns")).toHaveCount(0);
  await ops.closeDialog(cleared);

  // A date (a map scene, docs/17 stage 4b) returns to the travel menu when it ends (docs/07 acceptance 3, 4).
  // Its photo card (in the row, B案) only selects it, and a quick double tap on the chosen card still
  // only keeps it chosen (a card departs on a swipe up, never on a tap). Its 「行く」 (for keys and screen
  // readers in the row) then starts it once; a tap landing on the travel transition that opens does not
  // read the date's first line on unseen: the transition takes taps while it shows (H22), and taps are
  // held for a moment when a story scene starts (lines appear whole here, as with 文字送り「一括表示」).
  const novecentoCard = await ops.selectDestination(page, "milano_novecento");
  await expect(novecentoCard).toHaveAttribute("data-armed", "true");
  const beforeDate = await readSave(page);
  await ops.doubleTap(page, await ops.centerOf(ops.destination(page, "milano_novecento")));
  await expect(page.getByTestId("travel-menu").getByTestId("travel-place-milano_novecento")).toHaveAttribute("data-selected", "true");
  expect((await readSave(page)).revision, "a double tap on the chosen card does not depart").toBe(beforeDate.revision);
  await ops.holdClock(page);
  await ops.pressGo(ops.wayButton(novecentoCard));
  await expect.poll(async () => (await readSave(page)).activeScene?.sceneId).toBe("mi_milano_novecento_date_01");
  const started = await readSave(page);
  expect(started.revision).toBe(beforeDate.revision + 1);
  await page.clock.fastForward(DOUBLE_TAP_WINDOW_MS);
  // The travel transition outlasts that hold (0.45 s with reduced motion). Its overlay takes every tap
  // while it shows (UI redesign H22): a tap on it ends it at once (2026-11-13) and never reaches the
  // date's line under it, and the taps are held a moment again as it goes, so a second tap reads
  // nothing on either. The clock is held, so nothing else ends meanwhile.
  const transition = page.getByTestId("travel-transition");
  await expect(transition).toBeVisible();
  await expect(page.locator("[data-tap-settling], html[data-tap-hold]"), "the start hold is over").toHaveCount(0);
  const firstLine = await line.textContent();
  const onLine = await ops.centerOf(line);
  await page.touchscreen.tap(onLine.x, onLine.y);
  await expect(transition).toHaveCount(0);
  await expect(line).toHaveText(firstLine!);
  expect((await readSave(page)).revision).toBe(started.revision);
  await page.touchscreen.tap(onLine.x, onLine.y);
  await expect(line).toHaveText(firstLine!);
  await page.clock.fastForward(DOUBLE_TAP_WINDOW_MS);
  await page.clock.resume();
  await ops.settled(page);
  const opened = await readSave(page);
  expect(opened.revision).toBe(started.revision);
  expect(opened.activeScene?.runId).toBe(started.activeScene!.runId);
  const dateLine = await line.textContent();
  // The date's heading names its place (its background's; for screen readers, the header shows the place).
  await expect(ops.sceneHeading(page)).toHaveText("ノヴェチェント美術館");
  // 「セーブ」's word (2026-11-14: a moment under the header, no longer a notice above the scene that pushed the date
  // down until closed) lies over the date: the date stays where it was under the finger, and reads nothing on.
  const lineBefore = await line.boundingBox();
  await ops.manualSave(page);
  await expect(ops.sessionToast(page)).toHaveText("現在の場面を保存しました。");
  expect(await line.boundingBox(), "the word pushes nothing down").toEqual(lineBefore);
  await expect(page.getByRole("main").getByRole("status").getByRole("button", { name: "閉じる", exact: true })).toHaveCount(0);
  await ops.settled(page);
  await expect(line).toHaveText(dateLine!);
  expect((await readSave(page)).revision).toBe(opened.revision);
  // A load brings the saved date back as a new scene under the finger (the confirmation's
  // 「ロードする」 sits over the date). With manual saving, the second tap of a quick double tap on
  // 「ロードする」 does not read the restored line on: a load holds taps like a scene start.
  await ops.setAutoSave(page, false);
  await ops.manualSave(page);
  await expect(ops.sessionToast(page)).toHaveText("現在の場面を保存しました。");
  const saved = await readSave(page);
  await ops.tapAt(page, await ops.sceneBackgroundPoint(page));
  await expect(line).not.toHaveText(dateLine!);
  const loading = await ops.askToLoad(page);
  const load = await ops.centerOf(loading.loadButton);
  await ops.holdClock(page);
  await ops.doubleTap(page, load);
  await expect(loading.dialog).toBeHidden();
  await expect(line).toHaveText(dateLine!);
  await page.clock.fastForward(DOUBLE_TAP_WINDOW_MS);
  await page.clock.resume();
  await ops.settled(page);
  await expect(line).toHaveText(dateLine!);
  expect(await page.evaluate(({ x, y }) => !!document.elementFromPoint(x, y)?.closest('[data-testid="encounter-screen"]'), load),
    "the second tap landed on the restored date").toBe(true);
  expect(await readSave(page)).toEqual(saved);
  await ops.setAutoSave(page, true);
  // With the window hidden, a tap on the picture only shows it again, also as a quick double
  // tap (誤タップ防止: the restore control leaves the picture under the finger, and the second
  // tap is ignored); the next tap goes on. Lines appear whole here (reduced motion), as they
  // do with 文字送り「一括表示」, so a second tap that read on would skip a line unread.
  const scenery = await ops.sceneBackgroundPoint(page);
  await ops.hideDialogueWindow(page);
  await ops.holdClock(page);
  await ops.doubleTap(page, scenery);
  await expect(page.getByTestId("encounter-screen").getByRole("region", { name: "寄り道の会話" })).toBeVisible();
  expect((await readSave(page)).revision).toBe(opened.revision);
  await page.clock.fastForward(DOUBLE_TAP_WINDOW_MS);
  await page.clock.resume();
  await ops.tapAt(page, scenery);
  await expect.poll(async () => (await readSave(page)).revision).toBe(opened.revision + 1);
  // While the replies are offered, a tap on the picture neither chooses one nor goes on
  // (選択肢の誤タップ防止). A quick double tap on a reply saves that reply only: its second tap
  // lands on the scene the reply leaves behind and does not skip the reaction line.
  const choosing = await playUntil(page, (state) => !!state.activeScene?.frame.choices.length);
  const replies = page.getByTestId("encounter-screen").locator("[data-choice]");
  const reply = replies.first();
  await expect(reply).toBeEnabled();
  // Replies, which cannot be undone, stand 8 px apart (2026-11-14, the phone UI audit: 4–5 px).
  const replyBoxes = await replies.evaluateAll((items) => items.map((item) => item.getBoundingClientRect().toJSON() as DOMRect));
  for (let index = 1; index < replyBoxes.length; index++)
    expect(replyBoxes[index].top - replyBoxes[index - 1].bottom).toBeGreaterThanOrEqual(7.5);
  await ops.tapAt(page, await ops.sceneBackgroundPoint(page));
  expect((await readSave(page)).revision).toBe(choosing.revision);
  const replyBox = (await reply.boundingBox())!;
  await ops.holdClock(page);
  await ops.doubleTap(page, { x: replyBox.x + replyBox.width / 2, y: replyBox.y + replyBox.height / 2 });
  await expect.poll(async () => (await readSave(page)).revision).toBe(choosing.revision + 1);
  const replied = await readSave(page);
  expect(replied.activeScene!.chosen.length).toBe(choosing.activeScene!.chosen.length + 1);
  // The relationship values stay hidden from players: only Debug mode (off by default) shows a reply's changes.
  await expect(page.getByTestId("relationship-change")).toHaveCount(0);
  await page.clock.fastForward(DOUBLE_TAP_WINDOW_MS);
  await page.clock.resume();
  // At the last line a tap on the picture ends the date, as a tap on the line does. The free
  // time then appears under the finger: neither the double tap's second tap nor a tap on a
  // destination there acts for a moment (it would start another date or a walk).
  const last = await playUntil(page, (state) => !!state.activeScene?.frame.ended && !state.activeScene.call);
  // Its 「街歩きへ」 is the right-aligned end of every scene (2026-11-14, the phone UI audit: a full-width bar).
  const finish = (await page.getByTestId("encounter-advance").boundingBox())!;
  const dateWindow = (await page.getByRole("region", { name: "寄り道の会話" }).boundingBox())!;
  expect(finish.width).toBeLessThan(dateWindow.width / 2);
  expect(dateWindow.x + dateWindow.width - (finish.x + finish.width)).toBeLessThan(40);
  const end = await ops.sceneBackgroundPoint(page);
  await ops.holdClock(page);
  await ops.doubleTap(page, end);
  await expect(menu).toBeVisible();
  const destination = (await page.getByTestId(/^travel-place-/u).getByRole("button").filter({ visible: true }).first().boundingBox())!;
  await page.touchscreen.tap(destination.x + destination.width / 2, destination.y + destination.height / 2);
  const finished = await readSave(page);
  expect(finished.revision).toBe(last.revision + 1);
  await page.clock.fastForward(DOUBLE_TAP_WINDOW_MS);
  await page.clock.resume();
  await ops.settled(page);
  expect(await readSave(page)).toEqual(finished);
  // Its # on_done: count dates.
  expect(finished.doneSceneIds).toContain("mi_milano_novecento_date_01");
  expect(finished.counts).toMatchObject({ dates: 1 });
  expect(finished.memories.length).toBeGreaterThan(0);
  expectNoActiveScene(finished);
  await expect(page.locator(".hud-place", { hasText: "ノヴェチェント美術館" })).toBeVisible();
});

// The journey's own transport modes (manifest transportModes): the destination's introduction
// card names them in its row of modes with each one's time and fare, its 「行く」 says the chosen
// way's line, time and fare, the ride is paid and timed by its route, and the transition shows the
// mode's caption and art.
// 2026-11-30: a line read on from the keyboard (Enter on the line) hands the focus to the next line, so Enter goes on reading
// (each line is a new element: the focus fell to the page, and every line needed a Tab first).
test("Enter on a line reads on, and the next line keeps the keyboard", { tag: tier.gate }, async ({ page }) => {
  await ops.startJourney(page);
  await ops.goTo(page, "milano_duomo");
  await expect(page.getByTestId("encounter-screen")).toBeVisible();
  const line = page.getByTestId("dialogue-text");
  await expect(line).toHaveAttribute("data-ready", "true");
  await ops.settled(page);
  await line.focus();
  for (let step = 0; step < 2; step++) {
    const before = (await readSave(page)).revision;
    await expect(line).toHaveAttribute("data-ready", "true");
    await page.keyboard.press("Enter");
    await expect.poll(async () => (await readSave(page)).revision).toBe(before + 1);
    await expect(line).toBeFocused();
  }
});

test("a new Milan journey rides tram 16 to the Last Supper, named in the introduction card and shown on the way", { tag: tier.gate }, async ({ page }) => {
  await page.clock.install();
  await ops.startJourney(page, "milano");
  const before = await readSave(page);
  const card = await ops.selectDestination(page, "milano_supper");
  await expect(page.getByRole("dialog")).toHaveCount(0);
  const walk = card.getByTestId("travel-mode-mi_milano_last_supper_01-walk");
  const tram = card.getByTestId("travel-mode-mi_milano_last_supper_01-tram");
  const go = card.getByTestId("travel-go-mi_milano_last_supper_01");
  await expect(walk).toBeEnabled();
  await expect(tram).toBeEnabled();
  await expect(tram).toContainText("路面電車");
  await expect(tram).toContainText("約18分 · €5");
  await expect(walk).toContainText("約19分");
  // The fastest way comes chosen (tram 16, 18 minutes, before walking's 19); choosing a mode never goes.
  await expect(tram).toHaveAttribute("aria-pressed", "true");
  await expect(go).toHaveAttribute("data-mode", "tram");
  await walk.click();
  await expect(go).toHaveAttribute("data-mode", "walk");
  await expect(go).toContainText("19分");
  await tram.click();
  await expect(go).toHaveAttribute("data-mode", "tram");
  await expect(go).toContainText("約18分 · €5");
  expect((await readSave(page)).revision).toBe(before.revision);
  await expect(card).toHaveAttribute("data-armed", "true");
  // Hold the page's clock so the short transition (0.45 s with reduced motion) stays while it is checked.
  await ops.holdClock(page);
  await ops.pressGo(go);
  const transition = page.getByTestId("travel-transition");
  await expect(transition).toHaveAttribute("data-mode", "tram");
  await expect(transition).toHaveAttribute("data-kind", "tram");
  await expect(transition.locator(".travel-transition-label")).toHaveText("路面電車で移動中");
  await expect(transition.locator(".is-tram svg")).toHaveCount(1);
  const arrived = await readSave(page);
  expect(arrived.revision).toBe(before.revision + 1);
  expect(arrived.travel).toMatchObject({ currentPlaceId: "milano_supper", minute: before.travel.minute + 18 });
  expect(arrived.travelBudget).toBe(before.travelBudget - 5);
  await page.clock.resume();
  await expect(transition).toHaveCount(0);
  await expect(page.getByTestId("encounter-screen")).toBeVisible();
  await expect(page.locator(".hud-place", { hasText: "最後の晩餐" })).toBeVisible();
});

// Milan and the sample journey (the E2E play only these two, user decision 2026-12-09; the sample's rental bicycle is rented at
// the start first, where its offer is): at the start, the first sightseeing card that is reached on foot (else by another
// vehicle) and by one of its vehicles (the city's travel data) and that the party can ride to now shows the modes
// in its introduction card when chosen, with the vehicle named as its manifest declares it (nameJa),
// and the transition shows its caption (movingJa), ID and art kind.
test("in Milan and the sample journey a new trip's first vehicle route is named and shown as its manifest declares", { tag: tier.gate }, async ({ page }) => {
  // Each journey's arrival is played through (Cairo's opens with the stall's haggle, 2026-12-07): its mini-games play
  // themselves to their auto outcomes (≡メニュー's 「ミニゲームをおまかせにする」, the presentation settings' key).
  test.setTimeout(120_000);
  await page.addInitScript(([key]) => {
    if (!localStorage.getItem(key))
      localStorage.setItem(key, JSON.stringify({ schemaVersion: 1, confirmChoices: false, reduceMotion: false, miniGameAuto: true }));
  }, [presentationKey]);
  await page.clock.install();
  const journeys = journeyCatalog().journeys.filter((item) => ["milano", "sample_trip"].includes(item.id) && item.status === "available" &&
    item.transportModes.length);
  expect(journeys.map((journey) => journey.id).sort()).toEqual(["milano", "sample_trip"]);
  await page.goto("/");
  for (const [index, journey] of journeys.entries()) {
    // The next journey from セーブ・ロード (a page load would resume the journey just played).
    if (index > 0) await (await ops.openSaveLoad(page)).getByLabel("旅行編").selectOption(journey.id);
    await ops.beginJourney(page, journey.id);
    // Through the arrival, if the journey opens with one, and the scenes of its moment (India's airport before it: GT-4).
    await playUntil(page, (state) => !state.activeScene && !state.occasion, { source: savedGame(journey.id) });
    await expect(page.getByTestId("travel-menu")).toBeVisible();
    // A rental vehicle offered here (the sample's bicycle at its inn) is rented first, as a player does before riding it.
    const rentals = journey.transportModes.filter((mode) => mode.rental);
    if (rentals.length) {
      await page.getByTestId("travel-rentals").getByRole("button", { name: /を借りる$/u }).click();
      for (const mode of rentals) await page.getByTestId(`travel-rent-${mode.id}`).click();
      await expect(page.getByTestId("travel-rentals")).toContainText("を借りています");
    }
    const before = await readSave(page, journey.id);
    type Route = { fromPlaceId: string; toPlaceId: string; mode: string; minutes: number; cost: number };
    const travel = generated<{ events: { placeId: string }[]; routes: Route[] }>(`travel/${before.currentCityId}.json`);
    const modes = new Map(journey.transportModes.map((mode) => [mode.id, mode]));
    const from = before.travel.currentPlaceId;
    const routesTo = (to: string) => travel.routes.filter((route) => route.fromPlaceId === from && route.toPlaceId === to);
    // One event at the place, so choosing it shows its ways at once, as chips (two ways or more): walk and a vehicle first;
    // else two vehicles (Cairo's sights on the map at the start are a ride away, 2026-12-08).
    const walkable = (to: string) => routesTo(to).some((route) => route.mode === "walk");
    const targets = [...new Set(travel.events.map((event) => event.placeId))].filter((to) => to !== from &&
      travel.events.filter((event) => event.placeId === to).length === 1 && routesTo(to).length >= 2 &&
      routesTo(to).some((route) => modes.has(route.mode)))
      .sort((a, b) => Number(walkable(b)) - Number(walkable(a)));
    let ride: { route: Route; card: Locator; chip: Locator } | undefined;
    for (const to of targets) {
      if (!(await page.getByTestId("travel-menu").getByTestId(`travel-place-${to}`).count())) continue;
      const card = await ops.selectDestination(page, to);
      await expect(page.getByRole("dialog")).toHaveCount(0);
      for (const route of routesTo(to).filter((item) => modes.has(item.mode))) {
        const chip = card.locator(`[data-testid^="travel-mode-"][data-testid$="-${route.mode}"]`);
        await expect(chip).toContainText(modes.get(route.mode)!.nameJa);
        if (await chip.isEnabled()) { ride = { route, card, chip }; break; }
      }
      if (ride) break;
    }
    expect(ride, `${journey.id}: a sightseeing card reached by a vehicle the party can take at the start`).toBeDefined();
    const { route, card, chip } = ride!;
    const mode = modes.get(route.mode)!;
    // Choosing the mode only chooses it; the card's 「行く」 then takes it.
    await chip.click();
    const go = ops.wayButton(card);
    await expect(go).toHaveAttribute("data-mode", route.mode);
    await expect(card).toHaveAttribute("data-armed", "true");
    test.info().annotations.push({ type: "ride", description: `${journey.id}: ${route.toPlaceId} by ${mode.id} (${mode.nameJa})` });
    await ops.holdClock(page);
    await ops.pressGo(go);
    const transition = page.getByTestId("travel-transition");
    // A scene of the trip's moment before the ride (the sample's first ride from its inn, `# at: trip`) is read first, with the
    // clock running, to its last line; the tap that ends it moves on, with the clock held.
    const scene = page.getByTestId("encounter-screen");
    await expect(transition.or(scene).first()).toBeVisible();
    if (!(await transition.isVisible())) {
      await page.clock.resume();
      await playUntil(page, (state) => !!state.activeScene?.frame.ended, { source: savedGame(journey.id) });
      await ops.holdClock(page);
      await page.getByTestId("dialogue-text").click();
    }
    await expect(transition).toHaveAttribute("data-mode", mode.id);
    await expect(transition).toHaveAttribute("data-kind", mode.kind);
    await expect(transition.locator(".travel-transition-label")).toHaveText(mode.movingJa);
    // The ride took the route's time (the budget may also pay an admission at the place; the Milan test above pins a fare).
    const arrived = await readSave(page, journey.id);
    expect(arrived.travel).toMatchObject({ currentPlaceId: route.toPlaceId, minute: before.travel.minute + route.minutes });
    expect(arrived.travelBudget).toBeLessThanOrEqual(before.travelBudget - route.cost);
    await page.clock.resume();
    await expect(transition).toHaveCount(0);
  }
});
