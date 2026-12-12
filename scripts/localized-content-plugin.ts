import path from "node:path";
import type { Plugin } from "vite";

/**
 * Vite plugin (the development server, the unit tests and production builds): src/i18n/index.ts starts the page's
 * language from src/i18n/page-language.ts (so every module that shows a text waits for the English in English play), and
 * every JSON file of
 * src/content/generated/ that the game imports hands its value to src/i18n/index.ts localizeContent, so in English play
 * each module reads the content's texts in English from the start (none keeps a Japanese copy made before the English
 * arrived; docs/02 「英語版」). The tables of English and the English parts are left as they are, and so are the journeys'
 * parts: src/content/index.ts puts each in English as it adds it, once its journey's English is in. In Japanese play
 * localizeContent returns the value unchanged.
 */
export function localizedContentPlugin(root: string): Plugin {
  const generated = `${path.join(root, "src/content/generated").split(path.sep).join("/")}/`;
  const i18n = path.join(root, "src/i18n/index.ts").split(path.sep).join("/");
  const pageLanguage = path.join(root, "src/i18n/page-language.ts").split(path.sep).join("/");
  return {
    name: "dreamscape-localized-content",
    enforce: "post",
    transform(code, id) {
      const file = id.split("?")[0].split(path.sep).join("/");
      // src/i18n/index.ts starts the page's language (src/i18n/page-language.ts, which waits for the English): every module
      // that imports it waits too. Joined here, not in the source, so the build's tools read index.ts without the browser.
      if (file === i18n)
        return { code: `${code}\nimport { pageLanguage as __pageLanguage } from ${JSON.stringify(pageLanguage)};\nstartLanguage(__pageLanguage);\n`, map: null };
      if (!file.startsWith(generated) || !file.endsWith(".json")) return null;
      const relative = file.slice(generated.length);
      if (["english-text.json", "english-core-text.json"].includes(relative) || relative.startsWith("english/") || relative.startsWith("journey-parts/") ||
        relative.startsWith("public/")) return null;
      const at = code.lastIndexOf("export default ");
      if (at < 0) return null;
      const value = code.slice(at + "export default ".length).replace(/;\s*$/u, "");
      return { code: `import { localizeContent as __localize } from ${JSON.stringify(i18n)};\n${code.slice(0, at)}export default __localize(${value});\n`, map: null };
    },
  };
}
