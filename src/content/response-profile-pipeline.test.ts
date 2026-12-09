import { afterEach, beforeEach, describe, expect, it } from "vitest";
import { mkdtemp, readFile, rm, writeFile } from "node:fs/promises";
import { tmpdir } from "node:os";
import path from "node:path";
import { buildContent } from "../../scripts/content-pipeline";
import { changeCatalogEntry, changeMilanEffects, prepareContentFixture, storySourceFile } from "./test-fixtures";

let fixture: string;
beforeEach(async () => {
  fixture = await mkdtemp(path.join(tmpdir(), "dreamscape-response-profiles-"));
  await prepareContentFixture(fixture);
});
afterEach(async () => { await rm(fixture, { recursive: true, force: true }); });

/** Shared romance data (core layer); entries of the other catalogs are changed by ID where their layer keeps them. */
const core = "content/romance";
const changeEffect = (id: string, change: (effect: any, catalog: any) => void) =>
  changeCatalogEntry(fixture, "romance/effect_catalog.json", "effects", id, change);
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

  it("rejects effect references to unknown profiles", async () => {
    await changeEffect("common_date_first_attentive", (effect) => { effect.responseProfileId = "missing_profile"; });
    await expect(buildContent(fixture, false)).rejects.toThrow(/Unknown response profile/);
  });

  it("rejects an outcome effect that attempts to use a response profile", async () => {
    // An outcome effect of the romance effect catalog (Milan has none since 2026-11-13: the test adds it).
    await changeMilanEffects(fixture, (data) => {
      data.effects.push({ id: "milano_confession_accepted", affectionDelta: 0, memoryId: "milano_confession_promise", outcome: "accepted",
        responseProfileId: "attentive" });
    });
    await expect(buildContent(fixture, false)).rejects.toThrow(/Confession outcome cannot use a response profile/);
  });

  // AGENTS.md 「恋愛」: a confession's result never comes by chance (docs/17 stage 4a: a # confession scene; Milan's is
  // milano_confession_01). The roll goes below its first background.
  const confessionWith = async (line: string) => {
    const file = path.join(fixture, storySourceFile("milano_confession_01"));
    const [before, scene] = (await readFile(file, "utf8")).split("=== milano_confession_01 ===\n");
    expect(scene).toMatch(/^# scene\n(?:# [^\n]*\n)*?# confession\n(?:# [^\n]*\n)*?# background:[^\n]*\n/);
    await writeFile(file, `${before}=== milano_confession_01 ===\n${scene.replace(/(# background:[^\n]*\n)/, `$1${line}\n`)}`);
  };

  it("rejects RANDOM in a confession's Ink script", async () => {
    await confessionWith("~ temp forbidden_roll = RANDOM(1, 2)");
    await expect(buildContent(fixture, false)).rejects.toThrow(/Ink randomness is forbidden.*RANDOM/);
  }, 60_000);

  it("rejects a shuffle in a confession's Ink script (2026-11-30)", async () => {
    await confessionWith("{~今日は|今夜は}");
    await expect(buildContent(fixture, false)).rejects.toThrow(/Ink randomness is forbidden.*shuffle/);
  }, 60_000);

  it("rejects an unused memoryless effect even if its response profile exists", async () => {
    // A new effect next to the shared date effects.
    await changeEffect("common_date_first_attentive", (_effect, catalog) => {
      catalog.effects.push({ id: "unused_memoryless_effect", affectionDelta: 0, responseProfileId: "attentive" });
    });
    await expect(buildContent(fixture, false)).rejects.toThrow(/outside recovery: unused_memoryless_effect/);
  }, 120_000);
});
