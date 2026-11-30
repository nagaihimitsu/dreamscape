# インド編の英語版：進め方と残り

2026-11-29のユーザー判断で、インド編を英語でも遊べるようにする（[AGENTS.md の「英語版」](../../../AGENTS.md)）。仕組みは [技術設計の「英語版」](../../../docs/02_TECH_ARCHITECTURE.md#英語版)、訳し方は [制作の手引きの「英語版の訳」](../../CONTENT_GUIDE.md#英語版の訳2026-11-29)。

今は `manifest.json` の `"english": "preparing"`：開発サーバーと、Debug モードがオンの端末だけが英語で遊べる。全部を訳し、通しで遊んで確かめたら `"available"` にする。

## 済み（2026-11-29、見本）

- 仕組み：言語の選択（タイトル）、画面の言葉の表、物語の英語のコンパイルと検査、データの英語の表、セーブの言語、日本語の補助を出さない、声なし、クイズの英語は A2・B1・B2。
- 共通データ：`content/en/romance/`（難しさの段階の名前と説明、既定の名前 Taichi・Ayumi、表情の名前、エンディングの文、呼び方の「さん」は英語で出さない）。
- インド編：旅行編と都市の名前・乗り物・オープニングの出典（`en/manifest.json`）、デリーの紹介（`en/cities/delhi.json`）、デリーの地図の地点名と観光の題（`en/travel/delhi.json` の一部）、旅の最初の場面「到着・手の彫刻」（`en/stories/places/gt_delhi_inserts.json` の `gt_delhi_arrive_hands`）、レッド・フォートの案内（`en/stories/places/gt_delhi_red_fort.json` の `gt_delhi_red_fort_guide`）とクイズのヒント・解説・出典（`en/quizzes/gt_delhi_main_red_fort_quiz.json`）。

決めた訳し方（見本で使ったもの）：地の文の「こちら」は “you”。名前は `{heroine_name}` のまま。ヒロインは柔らかく親しみやすい口調（“Whoa... look.”“Heh. You were trying to sound cool just now, weren't you?”）。

## 残り（訳す順）

`content:build` の報告（`English golden_triangle (preparing): stories …/4928, data …/3336`）で数を確かめる。各ファイルは `npm run english:sync -- --journey golden_triangle --only <パスの一部>` で一覧を作ってから訳す。

1. デリーの物語：`stories/places/gt_delhi_*.ink` の残り（レッド・フォートのクイズの会話とフィナーレ、ほかの観光地・デート・宿・差し込み）と `stories/posts/delhi.ink`（SNS）。
2. デリーのデータ：`travel/delhi.json` の残り（地点の紹介・彼女のひと言・あらすじ・夜の一言・乗り換えの説明・出典の主張）、`tourism/catalog.json`・`quizzes/gt_delhi_*`・`glossary/terms.json`・`romance/`・`progression/`・`encounters/`・`shop/`・`scenes/`・`tours/` のデリーの分。
3. アーグラ（同じ順）。
4. ジャイプール（同じ順）。
5. 出典・権利の一覧：`tourism/catalog.json` の画像の説明（`altJa`）と加工の説明（`modificationJa`）、`content/en/presentation/`（音・音楽・自作の絵の出典の説明）。
6. 通しで遊んで確かめる（英語の設定で、デリーからエピローグまで）。画面の言葉の抜け（`npm run content:build -- --verbose` の「No English」）もここで埋める。
7. `manifest.json` を `"english": "available"` にする。

## 英語にしていないもの（決めたこと）

- 動画と絵の中の字（オープニングの地図の都市名など）。
- 声（英語版は声なし）。
- Debug の画面（`src/dev/`）と、制作者向けの設定（Debug モード・撮影の形・声の速さ）。
