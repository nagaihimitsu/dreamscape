// Times a slow phone's start of the built game (authoring/MEASURE_FIRST_GUIDE.md 2.2 and 7.1): `dist/` served as GitHub
// Pages serves it (text gzipped, `Cache-Control: max-age=600`), Playwright's Chromium at 390×844 with the network at about
// 1.6 Mbps and 150 ms and the CPU 4 times slower. A first visit (a new browser): the first screen (`#main`), the title
// (「旅をはじめる」) and, pressing it at once, the first scene (an opening movie is skipped); a later visit with a save, in
// a new browser with that storage only (no file in its cache, no service worker): the saved scene. Prints each run and the middle one.
//
//   npm run build && npx tsx scripts/dev/measure-start.ts [--runs 5] [--cpu 4] [--dist dist | --url http://…/]
import { createServer, type Server } from "node:http";
import { existsSync, readFileSync, statSync } from "node:fs";
import path from "node:path";
import { gzipSync } from "node:zlib";
import { chromium, type Browser, type Page } from "@playwright/test";
import { chromiumLaunch } from "../../playwright.config";

const option = (name: string, fallback: string) => {
  const at = process.argv.indexOf(`--${name}`);
  return at >= 0 && process.argv[at + 1] ? process.argv[at + 1] : fallback;
};
const runs = Number(option("runs", "5"));
const cpu = Number(option("cpu", "4"));
const root = path.resolve(option("dist", "dist"));
if (!process.argv.includes("--url") && !existsSync(path.join(root, "index.html"))) throw new Error(`${root}/index.html がありません。先に npm run build をしてください。`);

const types: Record<string, string> = {
  ".html": "text/html", ".js": "text/javascript", ".css": "text/css", ".json": "application/json", ".webmanifest": "application/manifest+json",
  ".svg": "image/svg+xml", ".webp": "image/webp", ".png": "image/png", ".jpg": "image/jpeg", ".mp3": "audio/mpeg", ".mp4": "video/mp4",
  ".woff2": "font/woff2",
};
const compressed = new Map<string, Buffer>();
function serve(): Promise<{ server: Server; url: string }> {
  const server = createServer((request, response) => {
    let file = path.join(root, decodeURIComponent(new URL(request.url ?? "/", "http://localhost").pathname));
    if (file.endsWith(path.sep)) file = path.join(file, "index.html");
    if (!file.startsWith(root) || !existsSync(file) || statSync(file).isDirectory()) {
      response.writeHead(404).end();
      return;
    }
    const type = types[path.extname(file)] ?? "application/octet-stream";
    const text = /^text\/|json|javascript|svg/u.test(type);
    const headers = { "content-type": type, "cache-control": "max-age=600" };
    if (text && /gzip/u.test(String(request.headers["accept-encoding"] ?? ""))) {
      let body = compressed.get(file);
      if (!body) compressed.set(file, body = gzipSync(readFileSync(file)));
      response.writeHead(200, { ...headers, "content-encoding": "gzip" }).end(body);
      return;
    }
    response.writeHead(200, headers).end(readFileSync(file));
  });
  return new Promise((resolve) => server.listen(0, "127.0.0.1", () => {
    const address = server.address();
    resolve({ server, url: `http://127.0.0.1:${typeof address === "object" && address ? address.port : 0}/` });
  }));
}

async function slow(page: Page) {
  const cdp = await page.context().newCDPSession(page);
  await cdp.send("Network.enable");
  await cdp.send("Network.emulateNetworkConditions", { offline: false, latency: 150, downloadThroughput: 200_000, uploadThroughput: 200_000 });
  await cdp.send("Emulation.setCPUThrottlingRate", { rate: cpu });
}

/** Waits for the first scene after 「旅をはじめる」, skipping an opening movie. */
async function firstScene(page: Page) {
  const scene = page.getByTestId("journey-context");
  const skip = page.getByTestId("opening-movie-skip");
  await Promise.race([scene.waitFor({ timeout: 120_000 }), skip.waitFor({ timeout: 120_000 }).then(() => skip.click()).catch(() => undefined)]);
  await scene.waitFor({ timeout: 120_000 });
}

async function firstVisit(browser: Browser, url: string) {
  const context = await browser.newContext({ viewport: { width: 390, height: 844 } });
  const page = await context.newPage();
  await slow(page);
  const start = Date.now();
  let screen = 0;
  const shown = page.waitForSelector("#main", { timeout: 120_000 }).then(() => { screen = Date.now() - start; });
  await page.goto(url, { waitUntil: "commit" });
  await page.getByTestId("title-start").waitFor({ timeout: 120_000 });
  const title = Date.now() - start;
  await shown;
  await page.getByTestId("title-start").click();
  await firstScene(page);
  const scene = Date.now() - start;
  await context.close();
  return { screen, title, scene };
}

async function laterVisit(browser: Browser, url: string) {
  // A save made in one browser, then a new browser with that storage only: no file in its cache, no service worker.
  const played = await browser.newContext({ viewport: { width: 390, height: 844 }, serviceWorkers: "block" });
  const first = await played.newPage();
  await first.goto(url);
  await first.getByTestId("title-start").click();
  await firstScene(first);
  await first.waitForTimeout(3000);
  const storageState = await played.storageState();
  await played.close();
  const context = await browser.newContext({ viewport: { width: 390, height: 844 }, serviceWorkers: "block", storageState });
  const page = await context.newPage();
  await slow(page);
  const start = Date.now();
  await page.goto(url, { waitUntil: "commit" });
  await page.getByTestId("resume-recap").or(page.getByTestId("journey-context")).first().waitFor({ timeout: 120_000 });
  const scene = Date.now() - start;
  await context.close();
  return { scene };
}

const middle = (values: number[]) => [...values].sort((left, right) => left - right)[Math.floor(values.length / 2)];
// --url: a site already served (as it is); else `dist/` (--dist) served here.
const given = option("url", "");
const { server, url } = given ? { server: undefined, url: given } : await serve();
// The browser the E2E tests use (playwright.config.ts: this machine's Chromium when Playwright's own is not installed).
const browser = await chromium.launch("launchOptions" in chromiumLaunch ? chromiumLaunch.launchOptions : {});
try {
  const first: Awaited<ReturnType<typeof firstVisit>>[] = [];
  const later: number[] = [];
  for (let run = 0; run < runs; run += 1) {
    first.push(await firstVisit(browser, url));
    later.push((await laterVisit(browser, url)).scene);
    console.log(`${run + 1}: 初めて 最初の画面 ${first[run].screen}ms・タイトル ${first[run].title}ms・最初の場面 ${first[run].scene}ms／セーブから ${later[run]}ms`);
  }
  console.log(`真ん中（${runs}回、CPU ${cpu}倍遅く）：初めて 最初の画面 ${middle(first.map((item) => item.screen))}ms・タイトル ${middle(first.map((item) => item.title))}ms・` +
    `最初の場面 ${middle(first.map((item) => item.scene))}ms／セーブから（ワーカーの置き場なし）${middle(later)}ms`);
} finally {
  await browser.close();
  server?.close();
}
