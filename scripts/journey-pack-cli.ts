import { errorText } from "./cli-error.ts";
import { packJourney } from "./journey-pack-build.ts";
import { megabytes } from "./site-publish.ts";

// npm run journey:pack -- <journeyId>
// Makes one journey's pack in dist/ and checks it (scripts/journey-pack-build.ts; 編パック計画の段階2e): a journey players
// can open, with its ID prefix, through the content checks and the production build, then its budget test and its
// exploration walk. `npm run site:publish -- --journey <journeyId>` does the same, then uploads that journey alone.

try {
  const args = process.argv.slice(2);
  if (args.length !== 1 || args[0].startsWith("-")) throw new Error("使い方: npm run journey:pack -- 旅行編ID");
  const pack = await packJourney(process.cwd(), args[0]);
  const bytes = pack.files.reduce((sum, [, size]) => sum + size, 0);
  console.log(`\n${pack.journeyId} のパックができました（dist/ の ${pack.list} と、それが挙げる ${pack.files.length} ファイル、${megabytes(bytes)}）。`);
} catch (error) {
  console.error(errorText(error));
  process.exitCode = 1;
}
