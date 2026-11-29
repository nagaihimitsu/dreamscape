import path from "node:path";
import type { Plugin } from "vite";

/**
 * Vite plugin (the development server, the unit tests and production builds): every JSON file of
 * src/content/generated/ that the game imports hands its value to src/i18n/index.ts localizeContent, so in English play
 * each module reads the content's texts in English from the start (none keeps a Japanese copy made before the English
 * arrived; docs/02 「英語版」). The table of English and the English parts are left as they are. In Japanese play
 * localizeContent returns the value unchanged.
 */
export function localizedContentPlugin(root: string): Plugin {
  const generated = `${path.join(root, "src/content/generated").split(path.sep).join("/")}/`;
  const i18n = path.join(root, "src/i18n/index.ts").split(path.sep).join("/");
  return {
    name: "dreamscape-localized-content",
    enforce: "post",
    transform(code, id) {
      const file = id.split("?")[0].split(path.sep).join("/");
      if (!file.startsWith(generated) || !file.endsWith(".json")) return null;
      const relative = file.slice(generated.length);
      if (relative === "english-text.json" || relative.startsWith("english/") || relative.startsWith("public/")) return null;
      const at = code.lastIndexOf("export default ");
      if (at < 0) return null;
      const value = code.slice(at + "export default ".length).replace(/;\s*$/u, "");
      return { code: `import { localizeContent as __localize } from ${JSON.stringify(i18n)};\n${code.slice(0, at)}export default __localize(${value});\n`, map: null };
    },
  };
}
