import { existsSync, mkdirSync, readFileSync, writeFileSync } from "node:fs";
import path from "node:path";
import { errorText } from "./cli-error";
import { loadContentSources } from "./content-sources";
import { ENGLISH_DIRECTORY, englishFileSchema, inkSpeakers, syncedEnglishFile } from "./english";
import { englishLayersOf, englishUnitFiles } from "./english-build";

// npm run english:sync -- --journey <journeyId> [--only <text>]: the lists of the English version (scripts/english.ts),
// read from content/ as it is now (no content:build needed). For each file of the journey (and of the core layer) with
// texts to translate, writes en/<file>.json beside it: the source's texts in its order, each with the English it already
// has ("" for a new one), and the English of texts the source no longer has kept as `unused`. With --only, just the files
// whose path holds that text (e.g. --only gt_delhi). The journey's manifest must set `english`.
const usage = "使い方: npm run english:sync -- --journey 旅行編ID [--only パスの一部]";

try {
  const args = process.argv.slice(2);
  const options: Record<string, string> = {};
  for (let index = 0; index < args.length; index += 2) {
    const [flag, value] = [args[index], args[index + 1]];
    if ((flag !== "--journey" && flag !== "--only") || !value || value.startsWith("--") || options[flag]) throw new Error(usage);
    options[flag] = value;
  }
  const journeyId = options["--journey"];
  if (!journeyId) throw new Error(usage);
  const sources = loadContentSources(process.cwd());
  const layers = englishLayersOf(sources).filter((layer) => layer.type === "core" || layer.id === journeyId);
  if (!layers.some((layer) => layer.id === journeyId))
    throw new Error(`旅行編 ${journeyId} の manifest.json に "english": "preparing"（または "available"）がありません。英語版を作る旅行編に書いてください。`);
  let written = 0;
  for (const layer of layers) for (const unit of englishUnitFiles(sources, layer)) {
    if (options["--only"] && !unit.file.includes(options["--only"])) continue;
    const file = path.join(layer.directory, ENGLISH_DIRECTORY, unit.source);
    const before = existsSync(file) ? readFileSync(file, "utf8") : undefined;
    const known = before === undefined ? undefined : englishFileSchema.parse(JSON.parse(before));
    const story = unit.kind === "story" ? sources.storyFiles.find((item) => item.id === unit.storyId)?.source : undefined;
    const next = `${JSON.stringify(syncedEnglishFile([...unit.lines, ...unit.tags], known, story === undefined ? undefined : inkSpeakers(story)), null, 2)}\n`;
    if (next === before) continue;
    mkdirSync(path.dirname(file), { recursive: true });
    writeFileSync(file, next);
    written++;
    console.log(`${before === undefined ? "作りました" : "直しました"}：${path.relative(process.cwd(), file)}`);
  }
  console.log(written ? `${written} 個のファイルを書きました。訳は "en" に書きます（空のものは日本語のまま出ます）。` : "訳の一覧は、どれも元と同じです。");
} catch (error) {
  console.error(errorText(error));
  process.exitCode = 1;
}
