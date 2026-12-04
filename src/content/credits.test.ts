import { describe, expect, it } from "vitest";
import { THIRD_PARTY_LICENSES_PATH } from "../../scripts/dist-guard";
import imageJourneyData from "./generated/image-journeys.json";
import { loadCreditsData } from "./credits-data";
import {
  commonsFileTitle,
  FONT_CREDIT,
  groupPhotoCredits,
  imageJourneyIndexSchema,
  MAP_CREDIT,
  OWN_ARTWORK_NOTE_JA,
  parseThirdPartyLicenses,
  groupMovieCredits,
  groupVoiceCredits,
  movieCredits,
  photoCredits,
  THIRD_PARTY_LICENSES_FILE,
  voiceCredits,
  musicCredits,
  soundCredits,
} from "./credits";
import { tourismAssets } from "./index";
import { journeys } from "./journeys";
import { journeyFilesShip } from "./journey-catalog";
import type { TourismAsset } from "./tourism-schemas";

// The credits list (decision 32, D1, D3–D5): every served tourism photo, by
// journey and kind; own artwork is never listed. Fictional journeys and
// photos below; the last test runs over the generated content.

const asset = (id: string, sourceUrl = `https://commons.wikimedia.org/wiki/File:${id}.jpg`): TourismAsset => ({
  id, path: `assets/tourism/${id}.webp`, width: 4, height: 3, altJa: `${id}の写真`, isPlaceholder: false, sourceUrl,
  licenseName: "CC BY-SA 4.0", licenseUrl: "https://creativecommons.org/licenses/by-sa/4.0/",
  creditJa: "作者・Wikimedia Commons・CC BY-SA 4.0", modificationJa: "縮小しました", checkedAt: "2026-11-08",
});
const journeyList = [
  { id: "trip_b", nameJa: "南の編", status: "preparing" as const },
  { id: "trip_a", nameJa: "北の編", status: "available" as const },
  { id: "trip_c", nameJa: "写真のない編", status: "available" as const },
];
const input = {
  journeys: journeyList,
  tourismAssets: [asset("a_tower"), asset("a_square"), asset("a_spare"), asset("b_harbour"), asset("a_gate")],
  landmarks: [{ nameJa: "北の塔", imageAssetId: "a_tower" }, { nameJa: "北の塔の上", imageAssetId: "a_tower" }],
  backgrounds: {
    a_square_evening: { nameJa: "夕方の広場", imageAssetId: "a_square" },
    a_square_night: { nameJa: "夜の広場", imageAssetId: "a_square" },
    a_tower_view: { nameJa: "塔の見える道", imageAssetId: "a_tower" },
    plain: { nameJa: "旅の余白" },
    b_harbour: { nameJa: "港", imageAssetId: "b_harbour" },
  },
  imageJourneys: { trip_a: ["a_tower", "a_square", "a_spare", "a_gate"], trip_b: ["b_harbour"], trip_c: [] },
};

describe("photo credits", () => {
  it("groups the photos by journey in catalog order, marks preparing journeys and leaves out journeys without photos", () => {
    const groups = groupPhotoCredits(input);
    expect(groups.map((group) => [group.journeyId, group.headingJa, group.preparing, group.count])).toEqual([
      ["trip_b", "南の編（準備中・1枚）", true, 1],
      ["trip_a", "北の編（4枚）", false, 4],
    ]);
  });

  it("sorts a journey's photos into 観光地, 背景 and その他 (the first that applies), labelled by the place they show", () => {
    const tripA = groupPhotoCredits(input).find((group) => group.journeyId === "trip_a")!;
    expect(tripA.kinds.map((group) => [group.labelJa, group.credits.map((credit) => [credit.asset.id, credit.labelJa])])).toEqual([
      // A landmark's photo stays 観光地 even when a background also uses it.
      ["観光地", [["a_tower", "北の塔"]]],
      ["背景", [["a_square", "夕方の広場"]]],
      // Not used by any landmark or background, but served: listed with its description.
      ["その他", [["a_spare", "a_spareの写真"], ["a_gate", "a_gateの写真"]]],
    ]);
  });

  it("lists a landmark's further observation photos as 観光地, under the landmark's name (2026-11-30)", () => {
    const more = { ...input, landmarks: [{ ...input.landmarks[0], observationImageAssetIds: ["a_gate"] }, input.landmarks[1]] };
    const tripA = groupPhotoCredits(more).find((group) => group.journeyId === "trip_a")!;
    expect(tripA.kinds[0].credits.map((credit) => [credit.asset.id, credit.labelJa])).toEqual([["a_tower", "北の塔"], ["a_gate", "北の塔"]]);
  });

  it("names the original image by its Commons file name (the work title of CC 2.0–3.0)", () => {
    expect(commonsFileTitle("https://commons.wikimedia.org/wiki/File:Duomo_di_Milano_%28facciata%29.jpg")).toBe("Duomo di Milano (facciata).jpg");
    expect(commonsFileTitle("https://commons.wikimedia.org/wiki/File:%E3%83%9F%E3%83%A9%E3%83%8E_1.jpg")).toBe("ミラノ 1.jpg");
    expect(commonsFileTitle("https://example.com/dreamscape-sample")).toBeNull();
    expect(commonsFileTitle("https://commons.wikimedia.org/wiki/Category:Milan")).toBeNull();
    expect(commonsFileTitle("https://commons.wikimedia.org/wiki/File:%E3")).toBeNull();
    expect(commonsFileTitle("not a url")).toBeNull();
    const fictional = { ...input, tourismAssets: [...input.tourismAssets.slice(0, 4), asset("a_gate", "https://example.com/dreamscape-sample")] };
    const credits = groupPhotoCredits(fictional).flatMap((group) => group.kinds.flatMap((kind) => kind.credits));
    expect(credits.find((credit) => credit.asset.id === "a_tower")!.sourceLinkJa).toBe("元の画像：a tower.jpg");
    expect(credits.find((credit) => credit.asset.id === "a_gate")!.sourceLinkJa).toBe("元の画像");
  });

  it("refuses an index that leaves a served photo without a journey, names an unknown photo, or names a photo twice", () => {
    expect(() => groupPhotoCredits({ ...input, imageJourneys: { trip_a: ["a_tower", "a_square", "a_spare"], trip_b: ["b_harbour"] } }))
      .toThrow("Tourism asset without a journey in the image index: a_gate");
    expect(() => groupPhotoCredits({ ...input, imageJourneys: { ...input.imageJourneys, trip_c: ["missing"] } }))
      .toThrow("Unknown tourism asset in the image index: trip_c/missing");
    expect(() => groupPhotoCredits({ ...input, imageJourneys: { ...input.imageJourneys, trip_c: ["a_gate"] } }))
      .toThrow("Tourism asset in two journeys of the image index: a_gate");
    expect(() => groupPhotoCredits({ ...input, journeys: journeyList.slice(1) }))
      .toThrow("Tourism asset without a journey in the image index: b_harbour");
  });
});

describe("library licences", () => {
  it("reads the file that the production build writes and the dist check requires", () => {
    expect(THIRD_PARTY_LICENSES_FILE).toBe(THIRD_PARTY_LICENSES_PATH);
  });

  it("reads the licence list of the production build and nothing else", () => {
    const entry = { name: "zod", version: "4.6.7", identifier: "MIT", text: "MIT License\n\nCopyright (c) …" };
    expect(parseThirdPartyLicenses([entry])).toEqual([entry]);
    expect(parseThirdPartyLicenses([])).toEqual([]);
    // The dev server answers a missing file with its HTML page.
    expect(parseThirdPartyLicenses("<!doctype html><html></html>")).toBeNull();
    expect(parseThirdPartyLicenses({ licenses: [entry] })).toBeNull();
    expect(parseThirdPartyLicenses([{ ...entry, text: undefined }])).toBeNull();
    expect(parseThirdPartyLicenses([{ ...entry, identifier: "" }])).toBeNull();
  });
});

describe("the fixed lines of the list", () => {
  it("credit the map data, the fonts as a courtesy, and say that own artwork is left out", () => {
    expect(MAP_CREDIT.textJa).toContain("© OpenStreetMap contributors");
    expect(MAP_CREDIT.textJa).toContain("ODbL");
    expect(MAP_CREDIT.url).toBe("https://www.openstreetmap.org/copyright");
    expect(FONT_CREDIT.textJa).toContain("SIL Open Font License 1.1");
    // The font shipped with the game (2026-11-17): its designer and its demo licence's terms, and the links to the author
    // and to where it was got (the licence lets it be shared with a link to the author).
    expect(FONT_CREDIT.textJa).toContain("Fasol SP Demo（Sasha Pavljenko。");
    for (const term of ["商用を含めて無料", "再販売は禁止", "作者へのリンク", "ゲームと一緒に配って"]) expect(FONT_CREDIT.textJa).toContain(term);
    expect(FONT_CREDIT.links.map((link) => link.url)).toEqual(expect.arrayContaining(["https://pavljenko.ru/", "https://justfreefonts.com/fonts/fasol-sp/"]));
    // What it draws stays unsaid: the list must not give the mehndi's hidden name away.
    expect(FONT_CREDIT.textJa).not.toMatch(/名前|手のひら|メヘンディ/u);
    expect(FONT_CREDIT.links.every((link) => link.url.startsWith("https://"))).toBe(true);
    // Only the places that do show fact sources are named (no date screen shows them).
    expect(OWN_ARTWORK_NOTE_JA).toBe("Dreamscape のために作った絵（キャラクターの立ち絵・アイコンなど）は、この一覧に載せていません。" +
      "情報の出典は、手がかり帳と、クイズの解説を表示している間の「画面の出典」に表示しています。");
  });
});

describe("the voices' credits (2026-11-13)", () => {
  const credit = { useJa: "ヒロインの声", titleJa: "音声合成 ta-TTS", author: "ta", license: "MIT License", checkedAt: "2026-11-13",
    url: "https://example.com/ta-tts" };

  it("lists each journey's voice credits under its name, in catalog order, and leaves out journeys without", () => {
    expect(groupVoiceCredits([
      { id: "ta_trip", nameJa: "ta編", voiceCredits: [credit] },
      { id: "tb_trip", nameJa: "tb編" },
      { id: "tc_trip", nameJa: "tc編", voiceCredits: [{ ...credit, useJa: "案内の声" }] },
    ])).toEqual([
      { ...credit, journeyId: "ta_trip", journeyNameJa: "ta編" },
      { ...credit, useJa: "案内の声", journeyId: "tc_trip", journeyNameJa: "tc編" },
    ]);
  });

  it("credits the Golden Triangle heroine's voices to the speech synthesis model they were made with, first", () => {
    expect(voiceCredits().filter((item) => item.journeyId === "golden_triangle")[0]).toEqual(expect.objectContaining({
      useJa: "ヒロインの声", titleJa: "音声合成 Irodori-TTS v4.1-Small", author: "Aratako", license: "MIT License",
      url: "https://huggingface.co/Aratako/Irodori-TTS-v4.1-Small",
    }));
  });

  it("credits each model of the other Golden Triangle characters' voices once (2026-11-17), with the form its terms ask for", () => {
    const others = voiceCredits().filter((item) => item.journeyId === "golden_triangle").slice(1);
    expect(others).toHaveLength(62);
    expect(new Set(others.map((item) => item.url)).size).toBe(others.length);
    expect(others.filter((item) => item.titleJa.startsWith("VOICEVOX "))).toHaveLength(26);
    for (const item of others.filter((credit) => credit.titleJa.startsWith("VOICEVOX ")))
      expect(item.creditJa).toMatch(/^VOICEVOX[: ]/u);
    expect(others).toContainEqual(expect.objectContaining({ useJa: "カムラの声", titleJa: "VOICEVOX の音声ライブラリ「中部つるぎ」",
      creditJa: "VOICEVOX:中部つるぎ", url: "https://voicevox.hiroshiba.jp/product/chubu_tsurugi/" }));
    // A model made from a real person's voice is named as a model, never as if that person performed the role.
    expect(others.some((item) => /CV[:：]/u.test(`${item.titleJa}${item.creditJa ?? ""}`))).toBe(false);
  });
});

describe("the opening movies' credits (2026-11-17)", () => {
  const credit = { useJa: "写真：試験の門", titleJa: "Test gate.jpg", author: "ta", license: "CC BY 4.0",
    licenseUrl: "https://creativecommons.org/licenses/by/4.0/", checkedAt: "2026-11-17", url: "https://commons.wikimedia.org/wiki/File:Test_gate.jpg" };
  const videoPath = "assets/movies/ta_opening.mp4";

  it("groups each journey's movie credits under its name, in catalog order, and leaves out journeys without a movie or credits", () => {
    const music = { ...credit, useJa: "音楽", titleJa: "Test tune" };
    expect(groupMovieCredits([
      { id: "ta_trip", nameJa: "ta編", openingMovie: { videoPath, credits: [credit, music] } },
      { id: "tb_trip", nameJa: "tb編" },
      { id: "tc_trip", nameJa: "tc編", openingMovie: { videoPath } },
      { id: "td_trip", nameJa: "td編", openingMovie: { videoPath, credits: [music] } },
    ])).toEqual([
      { journeyId: "ta_trip", nameJa: "ta編", headingJa: "ta編（2件）", credits: [credit, music] },
      { journeyId: "td_trip", nameJa: "td編", headingJa: "td編（1件）", credits: [music] },
    ]);
  });

  it("leaves out in a production build the movie of a journey players cannot open yet, and keeps it in development", () => {
    const music = { ...credit, useJa: "音楽", titleJa: "Test tune" };
    const catalog = [
      { id: "ta_trip", nameJa: "ta編", status: "available" as const, openingMovie: { videoPath, credits: [credit] } },
      { id: "tb_trip", nameJa: "tb編", status: "preparing" as const, openingMovie: { videoPath, credits: [music] } },
    ];
    expect(movieCredits(true, catalog).map((group) => group.journeyId)).toEqual(["ta_trip"]);
    expect(movieCredits(false, catalog).map((group) => group.journeyId)).toEqual(["ta_trip", "tb_trip"]);
  });

  it("credits the eight photos and the music of the Golden Triangle movie, and leaves out in a production build what it does not serve", () => {
    const india = movieCredits(false).find((group) => group.journeyId === "golden_triangle")!;
    expect(india.headingJa).toBe("インド・ゴールデントライアングル編（9件）");
    expect(india.credits.map((item) => item.useJa)).toEqual(["写真：インド門", "写真：レッド・フォートのラホール門", "写真：クトゥブ・ミナール",
      "写真：アーチ越しのタージ・マハル", "写真：アーグラ城の象眼細工", "写真：夜のハワー・マハル", "写真：丘の上のアンベール城", "写真：シティ・パレスの孔雀の門", "音楽"]);
    // What the authors ask for: the © of the Red Fort's photographer, the name of the Taj Mahal's, and Kevin MacLeod's credit
    // line as the track's incompetech page gives it (its Attribution Code, word for word).
    expect(india.credits.find((item) => item.author === "Vyacheslav Argenberg")?.creditJa).toBe("© Vyacheslav Argenberg");
    expect(india.credits.find((item) => item.author === "Philip Nalangan")?.creditJa).toBe("写真：Philip Nalangan");
    expect(india.credits.at(-1)?.creditJa)
      .toBe("\"Jalandhar\" Kevin MacLeod (incompetech.com) Licensed under Creative Commons: By Attribution 4.0 License http://creativecommons.org/licenses/by/4.0/");
    // Every work was changed for the movie (CC BY asks that changes be indicated).
    expect(india.credits.every((item) => item.changesJa)).toBe(true);
    expect(movieCredits(true).map((group) => group.journeyId))
      .toEqual(movieCredits(false).filter((group) => journeyFilesShip(journeys.find((journey) => journey.id === group.journeyId)!)).map((group) => group.journeyId));
    expect(movieCredits()).toEqual(movieCredits(false));
  });
});

describe("the generated content", () => {
  it("credits every served tourism photo once, under the journey that provides it", async () => {
    const data = await loadCreditsData();
    const index = imageJourneyIndexSchema.parse(imageJourneyData).journeys;
    const groups = photoCredits(data);
    const listed = groups.flatMap((group) => group.kinds.flatMap((kind) => kind.credits.map((credit) => credit.asset.id)));
    expect([...listed].sort()).toEqual(tourismAssets.map((item) => item.id).sort());
    for (const group of groups) {
      expect(group.count).toBe(index[group.journeyId].length);
      expect(group.preparing).toBe(journeys.find((journey) => journey.id === group.journeyId)!.status === "preparing");
    }
    expect(groups.map((group) => group.journeyId)).toEqual(journeys.filter((journey) => index[journey.id]?.length).map((journey) => journey.id));
    // Every photo today is a Commons file page: each link names its file.
    const credits = groups.flatMap((group) => group.kinds.flatMap((kind) => kind.credits));
    for (const credit of credits.filter((item) => item.asset.sourceUrl.startsWith("https://commons.wikimedia.org/")))
      expect(credit.sourceLinkJa, credit.asset.id).toMatch(/^元の画像：\S/u);
  });

  it("lists in a production build only the photos it serves: none of a journey players cannot open yet (2026-11-16)", async () => {
    const data = await loadCreditsData();
    const development = photoCredits(data, false);
    const production = photoCredits(data, true);
    expect(production.map((group) => group.journeyId))
      .toEqual(development.filter((group) => journeyFilesShip(journeys.find((journey) => journey.id === group.journeyId)!)).map((group) => group.journeyId));
    expect(production.some((group) => group.preparing)).toBe(false);
    // The vitest run is not a production build: the list there is the development server's.
    expect(photoCredits(data)).toEqual(development);
  });

  it("lists the sources of the core layer and of every journey's part, and fetches a production build's only of the journeys it serves", async () => {
    const all = await loadCreditsData(false);
    expect(Object.keys(all.journeys)).toEqual(journeys.map((journey) => journey.id));
    expect(Object.keys((await loadCreditsData(true)).journeys)).toEqual(journeys.filter(journeyFilesShip).map((journey) => journey.id));
    // A source in two layers is the same work: listed once.
    for (const credits of [soundCredits(all), musicCredits(all)])
      expect(new Set(credits.map((credit) => credit.source.id)).size).toBe(credits.length);
    expect(musicCredits(all).length).toBeGreaterThan(0);
  });
});
