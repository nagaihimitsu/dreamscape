// eslint: React のフックの決まりだけを検査する（rules-of-hooks・exhaustive-deps）。
// TypeScript 7 は typescript-eslint が読み取りに使う JavaScript の API を持たないため
// （typescript-eslint 8 の対応は TypeScript 6.0 まで）、TypeScript と JSX は
// Babel の読み取りで読む（型の情報は使わない。型の検査は `tsc` が行う）。
import babelParser from "@babel/eslint-parser";
import reactHooks from "eslint-plugin-react-hooks";

/** Babel の設定ファイルを探さず、読み取りの機能だけを指定する。 */
function babelSyntax(plugins) {
  return {
    parser: babelParser,
    parserOptions: {
      requireConfigFile: false,
      babelOptions: { babelrc: false, configFile: false, parserOpts: { plugins } },
    },
  };
}

export default [
  { ignores: ["src/content/generated/"] },
  { files: ["src/**/*.ts"], languageOptions: babelSyntax(["typescript"]) },
  { files: ["src/**/*.tsx"], languageOptions: babelSyntax(["typescript", "jsx"]) },
  {
    files: ["src/**/*.{ts,tsx}"],
    plugins: { "react-hooks": reactHooks },
    rules: {
      "react-hooks/rules-of-hooks": "error",
      "react-hooks/exhaustive-deps": "warn",
    },
  },
];
