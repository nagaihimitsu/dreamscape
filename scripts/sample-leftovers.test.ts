import path from "node:path";
import { describe, expect, it } from "vitest";
import { journeyDirectory } from "./content-layout";
import {
  describeSampleLeftovers, journeyFolderFiles, readSampleJourney, SAMPLE_SETTINGS, sampleLeftovers, sampleMarks, SAMPLE_SOURCE_URL,
} from "./sample-journey";

// What journey:readiness counts as sample content left in a journey copied
// from the sample (journey:new): example.com sources, the sample's images and
// its texts, compared whole, without shared phrasing or the scripts' comments.

const sample = readSampleJourney();
const files = (entries: Record<string, string | Buffer>) =>
  new Map(Object.entries(entries).map(([file, data]): [string, Buffer] => [file, Buffer.isBuffer(data) ? data : Buffer.from(data)]));
const json = (value: unknown) => JSON.stringify(value);
const placeFile = sample.files.get("cities/mihon/smp_mihon_clock_tower.ink")!.toString("utf8");
const sampleData = (file: string) => JSON.parse(sample.files.get(file)!.toString("utf8"));
/** A data file of a journey copied from the sample. */
const KYOTO_DATA = "cities/kyoto/kyoto.data.json";
const sampleLine = placeFile.split("\n").find((line) => line.startsWith("止まってるんだ。"))!;

describe("sample leftovers", () => {
  it("finds every kind in the sample itself, and nothing in the repository's journeys", () => {
    const kinds = new Set(sampleLeftovers(sample.files).map((leftover) => leftover.kind));
    expect([...kinds].sort()).toEqual(["image", "source", "text"]);
    expect(sampleMarks().imageHashes.size).toBe([...sample.files.keys()].filter((file) => file.startsWith("public/")).length);
    for (const id of ["milano", "golden_triangle", "uzbekistan", "luang_prabang"])
      expect(sampleLeftovers(journeyFolderFiles(journeyDirectory(path.resolve("."), id))), id).toEqual([]);
  });

  it("counts example.com sources, sample images and whole sample texts per file", () => {
    const image = sample.files.get("public/assets/tourism/sample_trip/mihon_market.png")!;
    expect(sampleLeftovers(files({
      [KYOTO_DATA]: json({ quizzes: [{ sources: [{ url: SAMPLE_SOURCE_URL }, { url: "https://www.example.com/other" }, { url: "https://example.com.evil.jp/" }] }] }),
      "public/assets/tourism/kyoto/market.png": image,
      "public/assets/tourism/kyoto/new.png": Buffer.concat([image, Buffer.from([0])]),
      "cities/kyoto/kyoto_guide.ink": `// ${sampleLine}\n${sampleLine}\n  ${sampleLine}\n止まってるんだ。\n`,
      "journey.data.json": json({ catalogs: { "romance/presentation.json": { backgrounds: { a: { nameJa: "見本の宿", captionJa: "時計塔の広場" } } } } }),
      "CHECKLIST.md": sampleLine,
    }))).toEqual([
      { file: KYOTO_DATA, kind: "source", count: 2 },
      // The rules in `//` comments may stay; whole lines only.
      { file: "cities/kyoto/kyoto_guide.ink", kind: "text", count: 2 },
      // 見本 marks the sample's names; a short unmarked name (時計塔の広場) may be real.
      { file: "journey.data.json", kind: "text", count: 1 },
      { file: "public/assets/tourism/kyoto/market.png", kind: "image", count: 1 },
    ]);
  });

  it("finds the sample's English quiz questions and options, but not an answer as short as a common one", () => {
    const [question] = sampleData("cities/mihon/mihon.data.json").quizzes.find((quiz: { id: string }) => quiz.id === "smp_mihon_main_clock_tower_quiz").questions;
    expect(question.options.map((option: { textEn: string }) => option.textEn.split(" ").length >= 3)).toEqual([true, true, true]);
    expect(sampleLeftovers(files({ [KYOTO_DATA]: json({ quizzes: [{ questions: [{ questionEn: question.questionEn, options: question.options }] }] }) })))
      .toEqual([{ file: KYOTO_DATA, kind: "text", count: 4 }]);
    // A two-word option of the sample ("Every hour.") could be any quiz's answer.
    expect(sampleMarks().texts.has("Every hour.")).toBe(false);
    expect(sampleMarks().texts.has(question.questionEn)).toBe(true);
  });

  it("finds the sample's English Ink lines and choices, compared by their English only", () => {
    // A copied English line of the sample (any language may be written since stage 1 of the unified event design).
    // The bookmark gift is a knot of the clock tower's place file (stage 3a): its three English choices.
    const gift = placeFile.slice(placeFile.indexOf("=== smp_mihon_bookmark_gift ==="), placeFile.indexOf("=== smp_mihon_clock_bell ==="));
    expect(sampleMarks().texts.has("Shall we keep it in your guidebook?")).toBe(true);
    const line = "Come back at three. Any three will do.";
    const marks = { texts: new Set([...sampleMarks().texts, line]), imageHashes: sampleMarks().imageHashes };
    expect(sampleLeftovers(files({ "cities/kyoto/kyoto_b.ink": `# speaker: enemy\n${line} # speaker: enemy\n` }), marks))
      .toEqual([{ file: "cities/kyoto/kyoto_b.ink", kind: "text", count: 1 }]);
    // A choice copied with only its # translation: (or # option:) changed is still the sample's choice.
    const changed = gift.split("\n").filter((row) => row.startsWith("* [")).map((row) =>
      row.replace(/# option: \w+/u, "# option: kept").replace(/# translation: [^\]]+/u, "# translation: 新しい訳"));
    expect(changed).toHaveLength(3);
    expect(sampleLeftovers(files({ "cities/kyoto/kyoto_gift.ink": changed.join("\n") })))
      .toEqual([{ file: "cities/kyoto/kyoto_gift.ink", kind: "text", count: 3 }]);
    // Lines of tags, knots and `cond` code only have no English to count.
    const code = ["# at: visit mihon_clock_tower", "# priority: after observe", "=== smp_mihon_clock_tower_stall ===",
      '{ cond("item smp_mihon_three_bookmark held") }', '{ romance_result == "negative":', "- else:", "-> smp_mihon_return_to_square"];
    const codeMarks = { texts: new Set([...sampleMarks().texts, ...code]), imageHashes: new Set<string>() };
    expect(sampleLeftovers(files({ "cities/kyoto/kyoto.ink": code.join("\n") }), codeMarks)).toEqual([]);
  });

  it("leaves shared phrasing alone: word meanings and the currency", () => {
    const words = sampleData("journey.data.json").catalogs["learning/word-meanings.json"];
    const manifest = sampleData("manifest.json");
    expect(sampleLeftovers(files({
      "journey.data.json": json({ catalogs: { "learning/word-meanings.json": words, "progression/journey.json": { episodes: [] } } }),
      "manifest.json": json({ id: "kyoto_trip", nameJa: "京都の旅", currency: manifest.currency }),
    }))).toEqual([]);
  });

  it("describes the leftovers in one line per kind, with the files inside the journey folder", () => {
    expect(describeSampleLeftovers("journeys/kyoto_trip/content", [
      { file: "public/assets/tourism/kyoto_trip/tower.png", kind: "image", count: 1 },
      { file: KYOTO_DATA, kind: "source", count: 3 },
      { file: KYOTO_DATA, kind: "text", count: 32 },
      { file: "journey.data.json", kind: "source", count: 6 },
    ])).toEqual([
      `見本の出典（example.com）が残っています（2ファイル・計9件）: journeys/kyoto_trip/content/ の ${KYOTO_DATA}（3）、journey.data.json（6）`,
      "見本の画像のままです（1ファイル）: journeys/kyoto_trip/content/ の public/assets/tourism/kyoto_trip/tower.png",
      `見本の文章が残っています（1ファイル・計32か所）: journeys/kyoto_trip/content/ の ${KYOTO_DATA}（32）`,
    ]);
  });

  it("names the sample's own settings that readiness notes (country code, coordinates near 0,0, currency and budget)", () => {
    const read = (file: string) => JSON.parse(sample.files.get(file)!.toString("utf8"));
    const manifest = read("manifest.json");
    expect({ currencyCode: manifest.currency.code, initialBudget: manifest.initialBudget })
      .toEqual({ currencyCode: SAMPLE_SETTINGS.currencyCode, initialBudget: SAMPLE_SETTINGS.initialBudget });
    const mihon = read("cities/mihon/mihon.data.json");
    expect(mihon.city.countryCode).toBe(SAMPLE_SETTINGS.countryCode);
    for (const place of mihon.travel.places as { latitude: number; longitude: number }[])
      expect(Math.max(Math.abs(place.latitude), Math.abs(place.longitude))).toBeLessThan(SAMPLE_SETTINGS.maxCoordinate);
  });
});
