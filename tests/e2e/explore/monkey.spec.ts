import { readFileSync, writeFileSync } from "node:fs";
import { debugSessionExampleUrls } from "../../../scripts/dev/screen-gallery";
import { DEBUG_HOOK_NAME } from "../../../src/dev/debug-hook";
import { bothStorages, devModules, expect, journeyCatalog, ops, placeSave, saveKey, test, tier, type Page } from "../helpers";

// The monkey (docs/10「探索テスト」; research E2E-8). Not a gate: it runs only with
// playwright.explore.config.ts (`npm run test:e2e:explore`, and e2e-explore.yml, run by hand).
// From each start point it presses a seeded random visible, enabled control of the game
// (#main, free time's 待機・休む included, or the open dialog) — never deletion, journey switching,
// links or leaving Debug — and checks after every press:
// - the shared error guard of helpers.ts (console errors, uncaught exceptions, missing files);
// - the game state (the journey's save, or Debug's read-only hook) passes validateGameState
//   and its revision never goes back;
// - something can be pressed within 5 s, unless the journey has ended (otherwise: stuck).
// Every 40 presses the page reloads (a normal save must come back unchanged); every 200 it
// starts again (a new journey, or another Debug scene). The Debug start points are the docs/10
// examples that open a scene with a game state (debugSessionExampleUrls; the map check has none).
// A start point that does not open, a page that does not settle and the storage check at the end
// fail like any check, with the seed and the trace; the shared error guard's message repeats the
// rerun line too (the `reproduce` annotation). The romance draws come from a seeded
// crypto.getRandomValues (addInitScript, test side only). A failure prints MONKEY_SEED and the
// last presses; rerun with the same MONKEY_SEED and MONKEY_SECONDS (and -g for the start point).
// Playwright's own test timeout (MONKEY_SECONDS + 120 s) ends the test without fail(): rerun it
// from the line printed at the start of the test (and the `reproduce` annotation), which name
// the same MONKEY_SEED, MONKEY_SECONDS and start point.
const seed = Number(process.env.MONKEY_SEED ?? Math.floor(Math.random() * 1_000_000));
const seconds = Number(process.env.MONKEY_SECONDS ?? 40);
const RELOAD_EVERY = 40;
const RESTART_EVERY = 200;
const STUCK_MS = 5_000;
const TRACE = 30;
if (!Number.isSafeInteger(seed) || !(seconds > 0)) throw new Error("MONKEY_SEED must be an integer and MONKEY_SECONDS a positive number");

/** mulberry32, the same generator the walk test uses. */
function random(start: number): () => number {
  let a = start >>> 0;
  return () => {
    a = (a + 0x6d2b79f5) >>> 0;
    let t = a;
    t = Math.imul(t ^ (t >>> 15), t | 1);
    t ^= t + Math.imul(t ^ (t >>> 7), t | 61);
    return ((t ^ (t >>> 14)) >>> 0) / 4294967296;
  };
}

const playable = journeyCatalog().journeys.filter((journey) => journey.status === "available");
/** The Debug examples of docs/10 that open a scene with a game state (not the prototype map check, which has none). */
const debugUrls = debugSessionExampleUrls(readFileSync(new URL("../../../docs/10_DEVELOPMENT_CHECKS.md", import.meta.url), "utf8"));
/** Controls the monkey never presses: they delete data, switch journeys or leave Debug (labels as shown). */
const excludedLabels = ["消去", "通常プレイに戻る", "場面の選択へ戻る"];

type Source = { kind: "save"; journeyId: string } | { kind: "debug" };
type Check = { revision: number | null; error: string | null; ended: boolean; place: string | null };

/** Read the game the way a test may (the normal save or Debug's read-only hook) and check it in the page. */
function check(page: Page, source: Source): Promise<Check> {
  return page.evaluate(async ({ key, hook, modules }) => {
    const raw = key ? localStorage.getItem(key) : null;
    const state = key ? (raw === null ? null : JSON.parse(raw)) : (window as unknown as Record<string, { getState(): unknown } | undefined>)[hook]?.getState() ?? null;
    if (!state) return { revision: null, error: null, ended: false, place: null };
    const { validateGameState } = await import(/* @vite-ignore */ modules.game);
    const { balance } = await import(/* @vite-ignore */ modules.content);
    const { isJourneyComplete } = await import(/* @vite-ignore */ modules.cityTravel);
    try {
      const valid = validateGameState(state);
      const error: string | null = null;
      // Where the party is (city, place, day): the coverage line counts its changes.
      const place = `${valid.currentCityId} ${valid.travel.currentPlaceId} ${valid.travel.day}`;
      return { revision: valid.revision as number, error, ended: isJourneyComplete(valid) as boolean, place };
    } catch (failure) {
      return { revision: null, error: `validateGameState: ${(failure as Error).message}`, ended: false, place: null };
    }
  }, { key: source.kind === "save" ? saveKey(source.journeyId) : null, hook: DEBUG_HOOK_NAME, modules: devModules });
}

/** Mark one pressable control (chosen by `roll`) with data-monkey-target and describe it; null when there is none. */
function choose(page: Page, roll: number) {
  return page.evaluate(({ roll, excludedLabels }) => {
    document.querySelectorAll("[data-monkey-target]").forEach((element) => element.removeAttribute("data-monkey-target"));
    const dialogs = [...document.querySelectorAll("dialog[open]")];
    const label = (element: Element) => (element.getAttribute("aria-label") ?? element.textContent ?? "").trim().replace(/\s+/gu, " ").slice(0, 60);
    // A night card under the header (前回までのあらすじ, a quiz's result; in document.body): a tap on it is its one way on,
    // or its own buttons when it has several.
    const card = dialogs.length ? null : document.querySelector(".night-card");
    if (card && !card.classList.contains("has-actions")) {
      card.setAttribute("data-monkey-target", "");
      return { tag: "section", label: label(card), options: [] as string[], index: 0, count: 1, keys: false };
    }
    // Free time (its cards, 待機 and 休む included) is inside #main; the header (≡メニュー) stays out.
    const roots = dialogs.length ? [dialogs[dialogs.length - 1]] : [card ?? document.getElementById("main")];
    const shown = (element: Element) => {
      const box = element.getBoundingClientRect();
      const style = getComputedStyle(element);
      return box.width > 0 && box.height > 0 && style.visibility !== "hidden";
    };
    // A control under another one (e.g. under the full-screen 「会話を表示」 while the
    // dialogue window is hidden) cannot be pressed: its centre hits something else. Off-screen
    // controls stay candidates (the press scrolls them into view).
    const uncovered = (element: Element) => {
      const box = element.getBoundingClientRect();
      const x = box.left + box.width / 2;
      const y = box.top + box.height / 2;
      if (x < 0 || y < 0 || x >= innerWidth || y >= innerHeight) return true;
      const hit = document.elementFromPoint(x, y);
      const labels = element instanceof HTMLInputElement ? [...(element.labels ?? [])] : [];
      return !!hit && (element.contains(hit) || labels.some((item) => item.contains(hit)));
    };
    // Free time's row of photo cards keeps 「行く」, 「待つ」 and 「休む」 for screen readers and keys only (hidden until
    // focused; a finger swipes the card up): the monkey presses them by Enter.
    const keysOnly = (element: Element) => element.classList.contains("is-quiet");
    const candidates = roots.flatMap((root) => root ? [...root.querySelectorAll('button, select, summary, [role="button"], input[type="checkbox"]')] : [])
      .filter((element) => shown(element) && !(element as HTMLButtonElement).disabled && !element.closest("[inert], [aria-hidden='true']") &&
        !element.closest(".journey-selection") && !excludedLabels.some((text) => label(element).includes(text)) && (keysOnly(element) || uncovered(element)));
    if (!candidates.length) return null;
    const index = Math.floor(roll * candidates.length);
    const element = candidates[index];
    element.setAttribute("data-monkey-target", "");
    const options = element instanceof HTMLSelectElement ? [...element.options].filter((option) => !option.disabled).map((option) => option.value) : [];
    return { tag: element.tagName.toLowerCase(), label: label(element), options, index, count: candidates.length, keys: keysOnly(element) };
  }, { roll, excludedLabels });
}

/**
 * After a load, open the journey's saved game. A load reopens the journey last opened in this browser
 * (src/app/last-journey.ts); after the storage was cleared it opens the default journey's title, where a
 * player chooses the journey.
 */
async function resume(page: Page, journeyId: string) {
  const selector = page.getByLabel("旅行編");
  const game = page.getByTestId("journey-context");
  await expect(game.or(selector).first()).toBeVisible();
  // The title may show a moment before the saved game opens over it: ops.chooseJourney reads the select only while it is
  // there (it waited on a select gone meanwhile, 2026-11-29).
  if (!(await game.isVisible())) await ops.chooseJourney(page, journeyId);
  await expect(game).toBeVisible();
}

/** A new journey from the title; the monkey presses on from the scene that opens (its arrival). */
async function startJourney(page: Page, journeyId: string) {
  await page.evaluate(() => localStorage.clear());
  await page.goto("/");
  await ops.beginJourney(page, journeyId);
  await expect.poll(() => page.evaluate((key) => localStorage.getItem(key) !== null, saveKey(journeyId))).toBe(true);
}

/** A chosen start: where the game state is read, a label for the trace, and how to open it. */
type Start = { source: Source; label: string; open: (page: Page) => Promise<void> };
type StartPoint = { name: string; pick: (next: () => number) => Start };
const pickFrom = <T>(items: readonly T[], next: () => number) => items[Math.floor(next() * items.length)];
const startPoints: StartPoint[] = [
  { name: "a new journey from the title", pick: (next) => {
    const journey = pickFrom(playable, next);
    return { source: { kind: "save", journeyId: journey.id }, label: `new ${journey.id}`, open: (page) => startJourney(page, journey.id) };
  } },
  { name: "a normal save placed midway through a city", pick: (next) => {
    const journey = pickFrom(playable, next);
    const city = pickFrom(journey.cities, next);
    return { source: { kind: "save", journeyId: journey.id }, label: `cityMidway(${city.id})`, open: async (page) => {
      await page.evaluate(() => localStorage.clear());
      // Lane 2 (docs/10): the real game functions build the state, the game's own saveGame stores it.
      await placeSave(page, journey.id, "cityMidway", city.id);
      await page.reload();
      await resume(page, journey.id);
    } };
  } },
  { name: "a Debug scene from the launch URLs of docs/10", pick: (next) => {
    const scene = pickFrom(debugUrls, next);
    return { source: { kind: "debug" }, label: `Debug ${scene.titleJa} (${scene.url})`, open: async (page) => {
      await page.goto(`/${scene.url}`);
      await expect(page.getByTestId("debug-session")).toBeVisible();
    } };
  } },
];

startPoints.forEach((start, index) => {
  test(`monkey from ${start.name}`, { tag: tier.explore }, async ({ page }, testInfo) => {
    test.setTimeout(seconds * 1000 + 120_000);
    const ownSeed = seed + index;
    const next = random(ownSeed);
    const rerun = `MONKEY_SEED=${seed} MONKEY_SECONDS=${seconds} npm run test:e2e:explore -- -g "${start.name}"`;
    testInfo.annotations.push({ type: "MONKEY_SEED", description: String(seed) }, { type: "reproduce", description: `rerun: ${rerun}` });
    console.log(`monkey from ${start.name}: MONKEY_SEED=${seed} (start point ${index}, seed ${ownSeed}), MONKEY_SECONDS=${seconds}`);
    const trace: string[] = [];
    const log = (line: string) => { trace.push(line); if (trace.length > TRACE) trace.shift(); };
    let step = 0;
    // The shared error guard fails the test at its end; an uncaught exception also stops the monkey at once.
    let pageError: string | null = null;
    page.on("pageerror", (error) => { pageError ??= error.message; log(`${step}: page error ${error.message}`); });
    page.on("console", (message) => {
      if (message.type() === "error" && !message.text().startsWith("Failed to load resource")) log(`${step}: console error ${message.text()}`);
    });
    const fail = (message: string): never => {
      throw new Error([message, `MONKEY_SEED=${seed} (start point ${index}, seed ${ownSeed}), MONKEY_SECONDS=${seconds}, press ${step}`,
        "last presses (oldest first):", ...trace.map((line) => `  ${line}`), `rerun: ${rerun}`].join("\n"));
    };
    const brief = (error: unknown, lines = 3) => (error as Error).message.split("\n").filter((line) => line.trim()).slice(0, lines)
      .map((line) => line.length > 200 ? `${line.slice(0, 200)}…` : line).join(" / ");
    /** Wait for the page or read it; when that fails, fail with the seed and the trace like any other check. */
    const must = async <T>(what: string, action: () => Promise<T>): Promise<T> => {
      try {
        return await action();
      } catch (error) {
        return fail(`${what}: ${brief(error)}`);
      }
    };

    let before: Awaited<ReturnType<typeof bothStorages>> | undefined;
    let opened: Start | undefined;
    let lastRevision = -1;
    // Coverage: how often the party moved (a travel, a sleep or a new city: the place or the day changed).
    let moves = 0;
    let lastPlace: string | null = null;
    const openStart = async (again: boolean) => {
      opened = await must("choosing the start point", async () => start.pick(next));
      log(`(start${again ? " again" : ""} ${opened.label})`);
      await must(`the start point did not open (${opened.label})`, () => opened!.open(page));
      lastRevision = -1;
      lastPlace = null;
    };
    const deadline = Date.now() + seconds * 1000;
    let presses = 0;
    const savedText = (journeyId: string) => must("reading the save", () => page.evaluate((key) => localStorage.getItem(key), saveKey(journeyId)));
    try {
      // Seeded romance draws (crypto.getRandomValues, used by the game's secure roll); test side only.
      await must("seeding the romance draws", () => page.addInitScript((value) => {
        let a = value >>> 0;
        const draw = () => {
          a = (a + 0x6d2b79f5) >>> 0;
          let t = a;
          t = Math.imul(t ^ (t >>> 15), t | 1);
          t ^= t + Math.imul(t ^ (t >>> 7), t | 61);
          return (t ^ (t >>> 14)) >>> 0;
        };
        const original = crypto.getRandomValues.bind(crypto);
        crypto.getRandomValues = ((array: Parameters<typeof original>[0]) => {
          if (array instanceof Uint32Array) { for (let i = 0; i < array.length; i++) array[i] = draw(); return array; }
          return original(array);
        }) as typeof crypto.getRandomValues;
      }, ownSeed));
      before = await must("the title did not open", async () => {
        await page.goto("/");
        return bothStorages(page);
      });
      await openStart(false);
      for (; Date.now() < deadline; step++) {
        const current = opened!;
        if (presses > 0 && presses % RESTART_EVERY === 0) {
          await openStart(true);
        } else if (presses > 0 && presses % RELOAD_EVERY === 0) {
          const saved = current.source.kind === "save" ? await savedText(current.source.journeyId) : null;
          log("(reload)");
          await must("the page did not reload", () => page.reload());
          if (current.source.kind === "save") {
            const journeyId = current.source.journeyId;
            await must("the journey did not come back after a reload", () => resume(page, journeyId));
            if (await savedText(journeyId) !== saved) fail("the save changed across a reload");
          } else {
            await must("the Debug scene did not come back after a reload", () => expect(page.getByTestId("debug-session")).toBeVisible());
            lastRevision = -1;
          }
        }
        presses++;
        // Wait (up to 5 s) for something to press; none before the end of the journey = stuck.
        let target: Awaited<ReturnType<typeof choose>> = null;
        const roll = next();
        await expect.poll(async () => (target = await choose(page, roll)) !== null, { timeout: STUCK_MS }).toBe(true).catch(() => undefined);
        if (!target) {
          const state = await must("reading the game state", () => check(page, opened!.source));
          if (state.ended) { presses = RESTART_EVERY; continue; }
          fail("stuck: nothing to press for 5 seconds");
        }
        const chosen = target!;
        log(`${step}: ${chosen.tag} 「${chosen.label}」 (${chosen.index + 1} of ${chosen.count})`);
        const control = page.locator("[data-monkey-target]");
        try {
          if (chosen.tag === "select") await control.selectOption(pickFrom(chosen.options, next), { timeout: 2_000 });
          else if (chosen.keys) {
            // A card's 「行く」 takes a press only once its card is armed, a moment after it was chosen (the second tap of a
            // double tap never departs): pressed sooner it did nothing, and the monkey never moved (2026-11-29, 0 moves).
            await page.locator(".place-card[data-armed]").first().waitFor({ timeout: 1_500 }).catch(() => undefined);
            await control.press("Enter", { timeout: 2_000 });
          }
          else await control.click({ timeout: 2_000 });
        } catch (error) {
          log(/intercepts pointer events/u.test((error as Error).message)
            ? "  (another element covered the control)" : "  (the control went away before the press)");
        }
        // Wait on the game's own settling marks, not on time.
        await must("the page did not settle after the press", () => ops.settled(page));
        if (pageError) fail(`uncaught exception in the page: ${pageError}`);
        const state = await must("reading the game state", () => check(page, opened!.source));
        if (state.error) fail(state.error);
        if (state.revision !== null) {
          if (state.revision < lastRevision) fail(`the saved revision went back from ${lastRevision} to ${state.revision}`);
          lastRevision = state.revision;
        }
        if (state.place !== null) {
          if (lastPlace !== null && state.place !== lastPlace) moves++;
          lastPlace = state.place;
        }
      }
      // Debug works in memory only: the browser's storage is as it was before Debug opened.
      if (opened!.source.kind === "debug") {
        const after = await must("reading the storage at the end", () => bothStorages(page));
        try {
          expect(after).toEqual(before);
        } catch (error) {
          fail(`Debug changed the normal storage: ${brief(error, 12)}`);
        }
      }
    } finally {
      const file = testInfo.outputPath("monkey-trace.txt");
      const summary = `MONKEY_SEED=${seed} MONKEY_SECONDS=${seconds} start point ${index} (${start.name}), ${presses} presses, ${moves} moves, last start: ${opened?.label ?? "none"}`;
      console.log(`coverage: ${summary}`);
      writeFileSync(file, [summary,
        `rerun: ${rerun}`, ...trace].join("\n") + "\n");
      await testInfo.attach("monkey-trace.txt", { path: file, contentType: "text/plain" });
    }
  });
});
