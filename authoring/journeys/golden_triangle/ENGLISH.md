# インド編の英語版：進め方と残り

2026-11-29のユーザー判断で、インド編を英語でも遊べるようにする（[AGENTS.md の「英語版」](../../../AGENTS.md)）。仕組みは [技術設計の「英語版」](../../../docs/02_TECH_ARCHITECTURE.md#英語版)、訳し方は [制作の手引きの「英語版の訳」](../../CONTENT_GUIDE.md#英語版の訳2026-11-29)。

2026-12-02：全部を訳し（`content:build` の報告で物語 4964/4964・データ 3128/3128、共通データ 197/197）、`manifest.json` を `"english": "available"` にした（だれでも英語で遊べる）。英語でデリーからエピローグまで通して遊ぶ確かめは、ユーザーが行う（2026-12-02のユーザー判断）。

## 済み（2026-11-29、見本）

- 仕組み：言語の選択（タイトル）、画面の言葉の表、物語の英語のコンパイルと検査、データの英語の表、セーブの言語、日本語の補助を出さない、声なし、クイズの英語は A2・B1・B2。
- 共通データ：`content/en/romance/`（難しさの段階の名前と説明、既定の名前 Taichi・Ayumi、表情の名前、エンディングの文、呼び方の「さん」は英語で出さない）。
- インド編：旅行編と都市の名前・乗り物・オープニングの出典（`en/manifest.json`）、デリーの紹介（`en/cities/delhi.json`）、デリーの地図の地点名と観光の題（`en/travel/delhi.json` の一部）、旅の最初の場面「到着・手の彫刻」（`en/stories/places/gt_delhi_inserts.json` の `gt_delhi_arrive_hands`）、レッド・フォートの案内（`en/stories/places/gt_delhi_red_fort.json` の `gt_delhi_red_fort_guide`）とクイズのヒント・解説・出典（`en/quizzes/gt_delhi_main_red_fort_quiz.json`）。

決めた訳し方（見本で使ったもの）：地の文の「こちら」は “you”。名前は `{heroine_name}` のまま。ヒロインは柔らかく親しみやすい口調（“Whoa... look.”“Heh. You were trying to sound cool just now, weren't you?”）。

## 済み（2026-12-02、全文）

デリー・アーグラ・ジャイプールの物語（場所のファイル・SNS の投稿）と、データ（地図・観光・クイズのヒントと解説・用語集・人物・デート・場面・店・ツアー・出典と権利の一覧）を、全部訳した。共通データ（`content/en/presentation/` の音・音楽・環境音・自作の絵の出典）も訳した。

決めた訳し方（全文で使ったもの）：
- 人物・場所の名前：場所は地図の名前にそろえる（Lodhi Garden・Gurudwara Bangla Sahib・Akbar's Tomb など）。人物は英語でよく使う綴り（Hameed・Ramkishan・Roohi・Duggal など）。デリーのミーナは **Mina**（データの英語の表は日本語の文で引くため、同じ「ミーナ」のミラノ編の Mina と英語をそろえた。違う英語にすると、並びが先のインド編の綴りがミラノ編にも出る）。
- 「先生」は Ms. ＋名前（Ms. Nidhi・Ms. Vimla）。大佐は Colonel。
- 通貨の「ルピー」は rupees、乗り物の「オートリキシャ」は Auto-rickshaw。「宿の帳場」「宿の屋上」は Hotel front desk・Hotel roof（「ホテル」は Hotel）。
- 用語集の読み（ひらがな）は英語で出さない（`"none": true`）。
- 日本語でしか成り立たない遊びは英語で書き直した（ロータス寺院の背中の字あては英語の字：ひま → “B, O, R, E, D”、ま・じ・め → “S. T. I. F. F.”。チャンドニー・チョークの「バス」は “bas”（もう十分）とバス（乗り物）の掛け合いのまま）。
- 出典の作品名・著者名・ライセンス名は元のまま（中国語の作品名「草楠, 桃米里Puli Township - Rain」も元の字のまま）。

## 英語にしていないもの（決めたこと）

- 動画と絵の中の字（オープニングの地図の都市名など）。
- 声（英語版は声なし）。
- Debug の画面（`src/dev/`）と、制作者向けの設定（Debug モード・撮影の形・声の速さ）。
