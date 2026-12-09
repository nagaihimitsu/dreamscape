import { existsSync } from "node:fs";
import { chromium, defineConfig, devices } from "@playwright/test";

// GitHub Actions sets CI. There a leftover test.only fails the run, failures
// are annotated on the run and kept as an HTML report, and a failing
// test is never retried, so an unstable test shows up instead of passing.
const ci = !!process.env.CI;

/** The Chromium the cloud work environment (Claude Code on the web) puts in, for another Playwright version. */
const cloudChromium = "/opt/pw-browsers/chromium";

/**
 * The Chromium executable to launch instead of the one this Playwright version
 * installs, for a machine whose installed browsers belong to another Playwright version:
 * DREAMSCAPE_CHROMIUM (an absolute path) when set, e.g.
 * `DREAMSCAPE_CHROMIUM=/opt/pw-browsers/chromium_headless_shell-1243/chrome-headless-shell-linux64/chrome-headless-shell npx playwright test`;
 * else, off CI, the cloud work environment's Chromium when this version's own is not installed
 * (there no test started without it). Otherwise (CI) Playwright's own browser.
 * Every Chromium config spreads it into its devices.
 */
function chromiumExecutable(): string | undefined {
  if (process.env.DREAMSCAPE_CHROMIUM) return process.env.DREAMSCAPE_CHROMIUM;
  if (ci) return undefined;
  return !existsSync(chromium.executablePath()) && existsSync(cloudChromium) ? cloudChromium : undefined;
}
const chromiumPath = chromiumExecutable();
export const chromiumLaunch = chromiumPath ? { launchOptions: { executablePath: chromiumPath } } : {};

/** The phone every tier emulates. Lines show at once and decorative motion is
 * short (prefers-reduced-motion); a test that checks the typewriter turns it off. */
export const phone = { ...devices["iPhone 13"], defaultBrowserType: "chromium" as const, reducedMotion: "reduce" as const, ...chromiumLaunch };

/** Settings shared with playwright.prod.config.ts. */
export const shared = {
  testDir: "./tests/e2e",
  // Every test opens its own browser context (separate storage and tabs), so
  // tests of the same file may run in different workers.
  fullyParallel: true,
  forbidOnly: ci,
  retries: 0,
  workers: ci ? 2 : undefined,
  // In CI a run that hangs stops itself after 12 minutes and still writes its
  // report and traces, before the job limits of e2e.yml would cut it off.
  globalTimeout: ci ? 12 * 60_000 : undefined,
  reporter: ci ? [["github"], ["html", { open: "never" }], ["list"]] : "list",
} satisfies Parameters<typeof defineConfig>[0];

// Development server tier (docs/10「E2Eの段」): `npm run test:e2e` runs it on one server, with the sample journey (the E2E
// play only the sample journey and Milan, user decision 2026-12-09).
export default defineConfig({
  ...shared,
  use: {
    baseURL: "http://127.0.0.1:4173",
    trace: "retain-on-failure",
    screenshot: "only-on-failure",
  },
  projects: [
    { name: "gate", grep: /@gate/, use: phone },
  ],
  webServer: {
    command: "npm run dev:sample -- --port 4173",
    url: "http://127.0.0.1:4173",
    reuseExistingServer: !ci,
    // `dev:sample` builds the content with the sample journey first (about half a minute on a slow runner); run
    // `npm run content:build` afterwards to leave it out again.
    timeout: 180_000,
  },
});
