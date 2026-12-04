import { spawnSync } from "node:child_process";
import { existsSync, readdirSync, readFileSync } from "node:fs";
import path from "node:path";
import { Readable, Writable } from "node:stream";
import { setTimeout as sleep } from "node:timers/promises";
import { Client, FTPError } from "basic-ftp";
import { errorText } from "./cli-error.ts";
import { builtFile, sha256Hex, type BuiltFile } from "./offline-list-build.ts";
import {
  describePlan, EXPECTED_TYPES, journeyPublishPlan, megabytes, ownServerSettings, PUBLISH_SETTINGS_FILE, publishPlan, publishRelease, publishSettings,
  SERVER_SETTINGS_FILE, typeSamples, type JourneyPublishPlan, type PublishPlan, type PublishSettings,
} from "./site-publish.ts";
import { packJourney } from "./journey-pack-build.ts";
import { JOURNEYS_LIST_FILE, OFFLINE_LIST_FILE, readEngineList, readSiteLists, type ListProblem, type SiteLists } from "../src/offline/list.ts";

// npm run site:publish [-- --journey <journeyId>] [-- --dry-run] [-- --no-build] [-- --all]
// Builds the game (npm run build, with a new DREAMSCAPE_RELEASE) and uploads it to the rental server by FTPS: only the
// files that differ from the server's build, the page, the list and the worker last, then removes the files the new
// build no longer has. The settings are in site-publish.env (site-publish.example.env). The rules: scripts/site-publish.ts.
//   --journey   publishes that journey alone (編パック計画の段階2e): makes its pack (npm run journey:pack: the checks, the
//               build and its tests), uploads its files and the list of the journeys, and leaves the game and the other
//               journeys as the server has them; only while the build's game is the server's, byte for byte
//   --dry-run   reads the server's build and prints what a publish of the present dist/ would do; changes nothing
//   --no-build  uploads the present dist/ (from an earlier site:publish that stopped while uploading)
//   --all       uploads every file, whatever the server's lists say (when files on the server were changed by hand)

const root = process.cwd();
const DIST = path.join(root, "dist");
const SERVER_SETTINGS_SOURCE = path.join(root, "scripts", "site.htaccess");

/** Every file of `directory` (dist/) with its size and hash, by its path under it ("/" separators). */
function builtFiles(directory: string, prefix = ""): BuiltFile[] {
  return readdirSync(path.join(directory, prefix), { withFileTypes: true }).flatMap((entry) => {
    const relative = prefix ? `${prefix}/${entry.name}` : entry.name;
    if (entry.isDirectory()) return builtFiles(directory, relative);
    return entry.isFile() ? [builtFile(relative, readFileSync(path.join(directory, relative)))] : [];
  });
}

/** Node's codes for a server certificate that cannot be trusted for the host name. */
const CERTIFICATE_CODES = new Set(["ERR_TLS_CERT_ALTNAME_INVALID", "DEPTH_ZERO_SELF_SIGNED_CERT", "SELF_SIGNED_CERT_IN_CHAIN",
  "UNABLE_TO_VERIFY_LEAF_SIGNATURE", "UNABLE_TO_GET_ISSUER_CERT_LOCALLY", "CERT_HAS_EXPIRED"]);

/**
 * What the person can do when the server refused for good (a wrong password, no FTPS, a certificate for another name,
 * no such folder or no permission), where a retry would only repeat it; undefined for a failure on the way (worth
 * another try). `startingTls`: the refusal came while connecting with FTPS, before the login.
 */
function refusal(error: unknown, startingTls: boolean): string | undefined {
  if (error instanceof FTPError && error.code === 530) return "ユーザー名かパスワードが違います（SITE_FTP_USER・SITE_FTP_PASSWORD）。";
  if (error instanceof FTPError && error.code >= 500 && startingTls)
    return "サーバーが FTPS（暗号化した FTP）に答えません。管理画面で FTPS（FTP over TLS・SSL/TLS）を使えるようにできるか確かめてください。" +
      "どうしても使えないときだけ、SITE_FTP_TLS=off にします（パスワードとファイルが暗号化されずに送られます）。";
  if (error instanceof FTPError && error.code >= 500) return "サーバーが断りました。SITE_FTP_DIR の場所と、書き込みの権限を確かめてください。";
  const code = error instanceof Error ? (error as NodeJS.ErrnoException).code : undefined;
  if (code !== undefined && CERTIFICATE_CODES.has(code))
    return "サーバーの証明書を確かめられません。SITE_FTP_HOST を、管理画面にあるFTPサーバーのホスト名（証明書の名前。例：sv0000.example.ne.jp）にしてください。";
  if (code === "ENOTFOUND") return "サーバーが見つかりません。SITE_FTP_HOST を確かめてください。";
  return undefined;
}

/**
 * One FTP connection that comes back: a task that fails on the way (a dropped connection, a timeout, a busy server)
 * runs again on a new connection, up to three times; a refusal (refusal) stops at once.
 */
class Session {
  private client: Client | undefined;
  /** The folders made or entered on this connection. */
  private folders = new Set<string>();

  constructor(private readonly settings: PublishSettings) {}

  async run<T>(what: string, task: (client: Client) => Promise<T>): Promise<T> {
    for (let attempt = 1; ; attempt++) {
      let connecting = false;
      try {
        if (!this.client) {
          connecting = true;
          // Kept before it logs in, so that a refused login closes it too (an open connection would keep the command running).
          this.client = new Client(60_000);
          const { host, port, user, password, secure } = this.settings;
          await this.client.access({ host, port, user, password, secure });
          connecting = false;
        }
        return await task(this.client);
      } catch (error) {
        this.close();
        const hint = refusal(error, connecting && this.settings.secure !== false);
        if (hint !== undefined || attempt >= 3) throw new Error(`${what}ができませんでした。${hint ?? ""}`, { cause: error });
        console.log(`  つながりが切れました。もう一度試します（${attempt}回目）…`);
        await sleep(2000 * attempt);
      }
    }
  }

  /** Makes the server's folder `folder` (and those above it) unless done on this connection. */
  async folder(client: Client, folder: string): Promise<void> {
    if (this.folders.has(folder)) return;
    await client.ensureDir(folder);
    this.folders.add(folder);
  }

  close(): void {
    this.client?.close();
    this.client = undefined;
    this.folders.clear();
  }
}

/** The server's path of a file of the build. */
const remotePath = (settings: PublishSettings, relative: string) => path.posix.join(settings.directory, relative);

/** A file of the server's folder (undefined when it has none). */
function serverBytes(session: Session, settings: PublishSettings, relative: string, what: string): Promise<Buffer | undefined> {
  return session.run(what, async (client) => {
    const chunks: Buffer[] = [];
    const sink = new Writable({ write(chunk: Buffer, _encoding, done) { chunks.push(chunk); done(); } });
    try {
      await client.downloadTo(sink, remotePath(settings, relative));
    } catch (error) {
      if (error instanceof FTPError && error.code === 550) return undefined;
      throw error;
    }
    return Buffer.concat(chunks);
  });
}

/** A text file of the server's folder (undefined when it has none). */
async function serverText(session: Session, settings: PublishSettings, relative: string, what: string): Promise<string | undefined> {
  return (await serverBytes(session, settings, relative, what))?.toString("utf8");
}

/** What a list problem (src/offline/list.ts ListProblem) means, for the person. */
function listProblemText({ path: file, reason }: ListProblem): string {
  return {
    missing: `${file} がありません`,
    unreadable: `${file} を一覧として読めません`,
    hash: `${file} の中身が名前のハッシュと違います`,
    "other-engine": `${file} が ${OFFLINE_LIST_FILE} と別の公開のものです`,
    twice: `一覧に同じファイルが2回あります（${file}）`,
    join: `${OFFLINE_LIST_FILE} と旅行編ごとの一覧が合いません`,
  }[reason];
}

/**
 * The lists of the build on the server (undefined when it has none): the engine's and every journey's (src/offline/list.ts
 * readSiteLists), so that every file of the build is known. Stops when they cannot be read as one.
 */
async function serverLists(session: Session, settings: PublishSettings): Promise<SiteLists | undefined> {
  const read = await readSiteLists({
    read: async (file) => {
      const bytes = await serverBytes(session, settings, file, `公開中の版の一覧（${file}）を読むこと`);
      return bytes === undefined ? undefined : new Uint8Array(bytes);
    },
    digest: sha256Hex,
  }, { all: true, mixed: true });
  if (read.kind === "none") return undefined;
  if (read.kind === "lists") return read.lists;
  throw new Error(`サーバーの版の一覧を読めません（${read.kind === "newer" ? `${OFFLINE_LIST_FILE} がこのソースより新しい形` : listProblemText(read.problem)}）。` +
    "全部を上げ直すときは --all を付けてください。");
}

/** The lists of the present dist/ (undefined without a build). */
async function builtLists(): Promise<SiteLists | undefined> {
  const read = await readSiteLists({
    read: async (file) => (existsSync(path.join(DIST, file)) ? new Uint8Array(readFileSync(path.join(DIST, file))) : undefined),
    digest: sha256Hex,
  }, { all: true });
  if (read.kind === "none") return undefined;
  if (read.kind === "lists") return read.lists;
  throw new Error(`dist/ の版の一覧を読めません（${read.kind === "newer" ? "新しい形" : listProblemText(read.problem)}）。npm run site:publish でビルドからやり直してください。`);
}

function build(release: number): void {
  console.log(`\nビルドします（公開の番号 ${release}）…`);
  // A fixed command: the shell runs npm on every system (npm.cmd on Windows).
  const result = spawnSync("npm run build", { shell: true, stdio: "inherit", env: { ...process.env, DREAMSCAPE_RELEASE: String(release) } });
  if (result.status !== 0) throw new Error("ビルドが止まりました。上のメッセージを見て直してください（サーバーには何も上げていません）。");
}

/** Uploads files of dist/ in their order, with the progress every 100 files. */
async function sendFiles(session: Session, settings: PublishSettings, sent: readonly BuiltFile[]): Promise<void> {
  const total = sent.reduce((sum, file) => sum + file.bytes, 0);
  let done = 0;
  let bytes = 0;
  for (const file of sent) {
    const target = remotePath(settings, file.path);
    await session.run(`${file.path} を上げること`, async (client) => {
      await session.folder(client, path.posix.dirname(target));
      await client.uploadFrom(path.join(DIST, file.path), target);
    });
    done++;
    bytes += file.bytes;
    if (done % 100 === 0 || done === sent.length) console.log(`  上げました ${done}/${sent.length}（${megabytes(bytes)} / ${megabytes(total)}）`);
  }
}

/** Removes files of the server's folder, with the progress every 100 files. */
async function removeFiles(session: Session, settings: PublishSettings, files: readonly string[]): Promise<void> {
  for (const [index, file] of files.entries()) {
    await session.run(`${file} を消すこと`, (client) => client.remove(remotePath(settings, file), true));
    if ((index + 1) % 100 === 0 || index + 1 === files.length) console.log(`  消しました ${index + 1}/${files.length}`);
  }
}

/** Uploads the plan: the server's settings file, the new and changed files, the last files, then removes the old ones. */
async function upload(session: Session, settings: PublishSettings, plan: PublishPlan): Promise<void> {
  if (settings.serverSettings) {
    // A .htaccess the game did not write (the site's own, e.g. the control panel's HTTPS redirect) stays as it is.
    const present = await serverText(session, settings, SERVER_SETTINGS_FILE, `${SERVER_SETTINGS_FILE} を確かめること`);
    if (present === undefined || ownServerSettings(present))
      await session.run(`${SERVER_SETTINGS_FILE} を上げること`, async (client) => {
        await session.folder(client, settings.directory);
        await client.uploadFrom(SERVER_SETTINGS_SOURCE, remotePath(settings, SERVER_SETTINGS_FILE));
      });
    else console.log(`注意: ${settings.directory} にサイトの ${SERVER_SETTINGS_FILE} があるので、変えずに残します（ゲームの設定 scripts/site.htaccess は入れていません）。`);
  }
  await sendFiles(session, settings, [...plan.upload, ...plan.last]);
  await removeFiles(session, settings, plan.remove);
}

/** Uploads a publish of one journey: its new and changed files, then the new list of the journeys, then removes its old files. */
async function uploadJourney(session: Session, settings: PublishSettings, plan: JourneyPublishPlan): Promise<void> {
  await sendFiles(session, settings, plan.upload);
  await session.run(`${JOURNEYS_LIST_FILE} を上げること`, async (client) => {
    const target = remotePath(settings, JOURNEYS_LIST_FILE);
    await session.folder(client, path.posix.dirname(target));
    await client.uploadFrom(Readable.from([Buffer.from(plan.index)]), target);
  });
  console.log(`  上げました ${JOURNEYS_LIST_FILE}`);
  await removeFiles(session, settings, plan.remove);
}

/**
 * Asks the published site, as a browser would, for the new list and one file of each kind: whether the address answers
 * over HTTPS with this build, and with the types the game needs. Prints what to fix; the publish itself is done.
 */
async function checkSite(siteUrl: string, latest: { file: string; current: (answer: unknown) => boolean }, paths: readonly string[]): Promise<void> {
  console.log(`\n公開したサイト（${siteUrl}）を確かめます…`);
  const problems: string[] = [];
  try {
    const response = await fetch(new URL(`${latest.file}?publish-check=${Date.now()}`, siteUrl), { cache: "no-store" });
    if (!response.ok) problems.push(`${latest.file} が開けません（${response.status}）。SITE_URL と SITE_FTP_DIR が同じ場所か確かめてください。`);
    else if (!latest.current(await response.json()))
      problems.push(`サイトが今上げた版を返していません（${latest.file} が前のまま）。サーバーのキャッシュなら少し待って開き直してください。`);
    for (const sample of typeSamples(paths)) {
      const extension = Object.keys(EXPECTED_TYPES).find((kind) => sample.endsWith(kind))!;
      const file = await fetch(new URL(sample, siteUrl), { cache: "no-store" });
      await file.body?.cancel();
      const type = file.headers.get("content-type") ?? "";
      if (!file.ok) problems.push(`${sample} が開けません（${file.status}）。`);
      else if (!EXPECTED_TYPES[extension].test(type)) problems.push(`${extension} の種類が「${type || "なし"}」です（${SERVER_SETTINGS_FILE} の AddType を読まないサーバーなら、管理画面で設定してください）。`);
    }
  } catch (error) {
    problems.push(`サイトにつながりませんでした: ${errorText(error)}`);
  }
  console.log(problems.length ? `直すこと:\n${problems.map((line) => `  - ${line}`).join("\n")}` : "サイトは今上げた版を、ゲームに要る種類で返しています。");
}

/**
 * A publish of one journey (--journey): its pack made and checked (packJourney) against the server's build, then its
 * files and the list of the journeys up (scripts/site-publish.ts journeyPublishPlan).
 */
async function publishJourney(session: Session, settings: PublishSettings, server: SiteLists | undefined, journeyId: string,
  options: { dryRun: boolean; build: boolean; all: boolean }): Promise<void> {
  if (!server) throw new Error("サーバーに公開中の版がありません。はじめては全体を公開してください（npm run site:publish）。");
  const release = publishRelease(new Date(), server.list.release);
  if (!options.dryRun && options.build) {
    session.close(); // The build and the tests take minutes; a new connection follows them.
    await packJourney(root, journeyId, release);
  }
  const lists = await builtLists();
  if (!lists) throw new Error("dist/ にビルドがありません。--dry-run と --no-build を外して実行すると、パックを作ってから上げます。");
  const serverIndex = await serverText(session, settings, JOURNEYS_LIST_FILE, `公開中の版の旅行編の一覧（${JOURNEYS_LIST_FILE}）を読むこと`);
  if (serverIndex === undefined) throw new Error(`サーバーに ${JOURNEYS_LIST_FILE} がありません。全体を公開してください（npm run site:publish）。`);
  const plan = journeyPublishPlan({
    journeyId, built: builtFiles(DIST), local: lists, localIndex: JSON.parse(readFileSync(path.join(DIST, JOURNEYS_LIST_FILE), "utf8")) as Record<string, unknown>,
    server, serverIndex: JSON.parse(serverIndex) as Record<string, unknown>, release, all: options.all,
  });
  const bytes = plan.upload.reduce((sum, file) => sum + file.bytes, 0) + Buffer.byteLength(plan.index);
  console.log(`\n${journeyId} だけを公開します（ゲームの本体とほかの旅行編は、サーバーのまま）。\n` +
    `上げるファイル: ${plan.upload.length + 1}（${megabytes(bytes)}。旅行編の一覧を含む）\n消すファイル: ${plan.remove.length}\nそのままのファイル: ${plan.unchanged}`);
  if (options.dryRun) {
    console.log("\n--dry-run: サーバーは何も変えていません。");
    return;
  }
  await uploadJourney(session, settings, plan);
  console.log(`\n${journeyId} を公開しました（公開の番号 ${release}）。`);
  if (settings.siteUrl)
    await checkSite(settings.siteUrl, { file: JOURNEYS_LIST_FILE, current: (answer) => (answer as { release?: unknown } | null)?.release === release },
      plan.upload.map((file) => file.path));
}

async function main(): Promise<void> {
  const args = process.argv.slice(2);
  const journeyAt = args.indexOf("--journey");
  const journeyId = journeyAt < 0 ? undefined : args[journeyAt + 1];
  if (journeyAt >= 0) args.splice(journeyAt, 2);
  const unknown = args.filter((arg) => !["--dry-run", "--no-build", "--all"].includes(arg));
  if (unknown.length || (journeyAt >= 0 && (!journeyId || journeyId.startsWith("-"))))
    throw new Error(`使い方: npm run site:publish [-- --journey 旅行編ID] [-- --dry-run] [-- --no-build] [-- --all]（分からない指定: ${unknown.join(" ") || "--journey の後の旅行編ID がありません"}）`);
  const dryRun = args.includes("--dry-run");
  const settingsFile = path.join(root, PUBLISH_SETTINGS_FILE);
  const settings = publishSettings(existsSync(settingsFile) ? readFileSync(settingsFile, "utf8") : undefined, process.env);
  if (settings.secure === false) console.log("注意: SITE_FTP_TLS=off です。パスワードとファイルが暗号化されずに送られます。");
  const session = new Session(settings);
  try {
    console.log(`サーバー（${settings.host}）の ${settings.directory} を確かめます…`);
    const server = await serverLists(session, settings);
    const serverRelease = server?.list.release ?? 0;
    console.log(server ? `公開中の版: 公開の番号 ${serverRelease}` : "公開中の版はありません（はじめての公開。すべてのファイルを上げます）。");
    if (journeyId !== undefined) {
      await publishJourney(session, settings, server, journeyId, { dryRun, build: !args.includes("--no-build"), all: args.includes("--all") });
      return;
    }
    if (!dryRun && !args.includes("--no-build")) {
      session.close(); // The build takes minutes; a new connection follows it.
      build(publishRelease(new Date(), serverRelease));
    }
    const lists = await builtLists();
    if (!lists) throw new Error("dist/ にビルドがありません。--dry-run と --no-build を外して実行すると、ビルドしてから上げます。");
    const release = lists.list.release;
    if (!dryRun && release <= serverRelease)
      throw new Error(`dist/ の公開の番号（${release}）が、公開中の版の番号（${serverRelease}）より大きくありません。--no-build を外して、ビルドからやり直してください。`);
    const built = builtFiles(DIST);
    const plan = publishPlan(built, server, args.includes("--all"));
    console.log(`\n${describePlan(plan)}`);
    if (dryRun) {
      console.log("\n--dry-run: サーバーは何も変えていません。");
      return;
    }
    await upload(session, settings, plan);
    console.log(`\n公開しました（公開の番号 ${release}）。`);
    if (settings.siteUrl) {
      const current = (answer: unknown) => {
        const list = readEngineList(answer);
        return typeof list !== "string" && list.build === lists.engine;
      };
      await checkSite(settings.siteUrl, { file: OFFLINE_LIST_FILE, current }, built.map((file) => file.path));
    }
  } finally {
    session.close();
  }
}

try {
  await main();
} catch (error) {
  // The message and what caused it, without a stack trace that would bury them.
  console.error(errorText(error));
  process.exitCode = 1;
}
