import { defineConfig } from "vitest/config";
import react from "@vitejs/plugin-react";
import { listTestFiles, splitTestFiles } from "./scripts/test-sets.ts";
import { THIRD_PARTY_LICENSES_PATH } from "./scripts/dist-guard.ts";
import { serviceWorkerPlugin } from "./scripts/service-worker-build.ts";
import { allJourneyPartsPlugin, journeyPacksPlugin } from "./scripts/journey-parts-build.ts";
import { withheldFilesPlugin } from "./scripts/withheld-files.ts";
import { localizedContentPlugin } from "./scripts/localized-content-plugin.ts";

// `npm run content:build` assembles the served files (root public/ plus every
// journeys/<journeyId>/content/public/) into this generated folder.
// Run it before calling vite directly (npm run dev, build and test do it).
// The development server serves all of them; a production build copies them without
// those of the journeys players cannot open yet (scripts/withheld-files.ts).

// Unit tests in two sets, decided by what each test file imports (see
// scripts/test-sets.ts): "content" runs the whole content build, "quick" the
// rest. `npm test` runs both, `npm run test:quick` only the quick set.
const testSets = splitTestFiles(import.meta.dirname, listTestFiles(import.meta.dirname));

export default defineConfig({
  base: "./",
  publicDir: "src/content/generated/public",
  // The journeys' list and parts of the content (scripts/journey-parts-build.ts): the development server and the unit
  // tests bring them with the game; production builds serve the list and each part as a plain file (its pack,
  // journeys/<journeyId>/), read the list as the page opens and each pack when its journey opens, and start reading
  // both from index.html. Production builds also write the service worker (sw.js beside
  // index.html: later visits read the game's files from the browser; scripts/service-worker-build.ts, src/sw/).
  // Every generated content file is read through src/i18n (scripts/localized-content-plugin.ts): English play reads its texts in English.
  plugins: [react(), localizedContentPlugin(import.meta.dirname), allJourneyPartsPlugin(), journeyPacksPlugin(), withheldFilesPlugin(), serviceWorkerPlugin()],
  // Production builds write the licence notices of the bundled libraries next to
  // index.html (MIT and BSD-2-Clause ask for them in every copy); the credits list
  // reads them and the dist check (scripts/check-dist.ts) requires them.
  build: { license: { fileName: THIRD_PARTY_LICENSES_PATH } },
  test: {
    // Content validation compiles every Ink branch, including relationship tones.
    testTimeout: 180_000,
    // One worker per core. The tests are CPU-bound and the main process mostly
    // waits; Vitest's default leaves a core idle (one worker on a 2-core runner).
    maxWorkers: "100%",
    // Fixtures link the journeys' images; fail the run if a test changed one.
    globalSetup: ["scripts/test-image-guard.ts"],
    projects: [
      { extends: true, test: { name: "quick", include: testSets.quick } },
      { extends: true, test: { name: "content", include: testSets.content } },
    ],
  },
});
