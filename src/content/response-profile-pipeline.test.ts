import { afterEach, beforeEach, describe, expect, it } from "vitest";
import { mkdtemp, readFile, rm, writeFile } from "node:fs/promises";
import { tmpdir } from "node:os";
import path from "node:path";
import { buildContent } from "../../scripts/content-pipeline";
import { prepareContentFixture, storySourceFile } from "./test-fixtures";

let fixture: string;
beforeEach(async () => {
  fixture = await mkdtemp(path.join(tmpdir(), "dreamscape-response-profiles-"));
  await prepareContentFixture(fixture, { journeys: ["milano"] });
});
afterEach(async () => { await rm(fixture, { recursive: true, force: true }); });

/** Shared romance data (core layer); entries of the other catalogs are changed by ID where their layer keeps them. */
const core = "content/romance";
async function changeJson(relative: string, mutate: (data: any) => void) {
  const file = path.join(fixture, relative);
  const data = JSON.parse(await readFile(file, "utf8"));
  mutate(data);
  await writeFile(file, JSON.stringify(data));
}

describe("response profile cross-file validation", () => {
  it("rejects duplicate profile IDs", async () => {
    await changeJson(`${core}/response_profiles.json`, (data) => data.profiles.push(structuredClone(data.profiles[0])));
    await expect(buildContent(fixture, false)).rejects.toThrow(/Duplicate response profile ID/);
  });

  // AGENTS.md 「恋愛」: a confession's result never comes by chance (docs/17 stage 4a: a # confession scene; Milan's is
  // mi_milano_confession_01). The roll goes below its first background.
  const confessionWith = async (line: string) => {
    const file = path.join(fixture, storySourceFile("mi_milano_confession_01"));
    const [before, scene] = (await readFile(file, "utf8")).split("=== mi_milano_confession_01 ===\n");
    expect(scene).toMatch(/^# scene\n(?:# [^\n]*\n)*?# confession\n(?:# [^\n]*\n)*?# background:[^\n]*\n/);
    await writeFile(file, `${before}=== mi_milano_confession_01 ===\n${scene.replace(/(# background:[^\n]*\n)/, `$1${line}\n`)}`);
  };

  it("rejects RANDOM in a confession's Ink script", async () => {
    await confessionWith("~ temp forbidden_roll = RANDOM(1, 2)");
    await expect(buildContent(fixture, false)).rejects.toThrow(/Ink randomness is forbidden.*RANDOM/);
  });

  it("rejects a shuffle in a confession's Ink script (2026-11-30)", async () => {
    await confessionWith("{~今日は|今夜は}");
    await expect(buildContent(fixture, false)).rejects.toThrow(/Ink randomness is forbidden.*shuffle/);
  });
});
