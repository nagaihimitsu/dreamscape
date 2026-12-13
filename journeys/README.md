# 旅行編のフォルダ

1つの旅行編のファイルは、すべて `journeys/<旅行編ID>/` の1つのフォルダにあります（2026-12-04のユーザー判断「インド編のようなものでも複数のファイルやフォルダに散らばっていて、大変難渋します」）。旅行編のコピー・受け渡し・削除は、このフォルダ1つで済みます。フォルダ名が旅行編IDです。

| フォルダ | 中身 | 読むもの |
| --- | --- | --- |
| `content/` | ゲームが読むもの：`manifest.json`（登録）、`journey.ink`（どの都市も名指さない場面と、どの都市にも属さない登録の欄）と `journey.data.json`（どの都市にも属さないデータ）、`cities/<都市>/`（都市の台本のInkと登録の欄 `::: <種類> <ID>`、都市・移動・出典と欄に書けない項目のデータファイル `<都市>.data.json`、その都市の写真 `photos/`）、旅行編の写真 `photos/`（写真の置き場。配信時は `assets/`）、英語版の写し（元のファイルの隣の `<名前>.en.ink`・`<名前>.en.json`）、配信する音・声・動画 `public/assets/` | `npm run content:build` が検査して生成物にし、ゲームは生成物を読む |
| `authoring/` | 下書き・調査・台帳・声の記録・配信しない元の絵（下の「制作資料」） | ゲームは読まない（声の記録 `voice/recorded.json` と、観察カード（`manifest.json` の `authoring.observationFile`。写真の警告に使う）だけは `content:build` も読む） |
| `scripts/` | その旅行編だけの制作ツール | 共通のコード・ツールからは読み込まない |
| `tests/` | その旅行編だけの内容・経路・制作ツールの単体テスト（置けば `npm test` に加わる） | 共通のテストからは読み込まない |

- 要るフォルダだけを置きます（`scripts/`・`tests/` のない旅行編もあります）。
- `content/` のない、`authoring/` だけのフォルダは、まだ旅行編になっていない下書きとして置けます（`content:build` は数えません）。`npm run journey:new` は、そのフォルダに `content/` を作ります。
- 旅行編のフォルダに入れないもの：ミニゲームの見た目（プログラム。`src/minigames/`）と、全旅行編で共有するもの（`content/`・`public/`）。ミニゲームのプログラムを旅行編のフォルダに入れないのは、出来上がったサイトに旅行編を後から足せるようにしたとき、足すファイルでプログラムを動かさないためです（[編パックとサイトの移行](../docs/15_JOURNEY_PACKS.md)）。
- 開発・テスト専用の見本の編は `authoring/templates/sample_trip/`、そのテストは `tests/sample_trip/` にあり、ここには置きません。

## 制作資料（`authoring/`）

`journeys/<旅行編ID>/authoring/` には、その旅行編だけで使う制作資料を置きます。ゲームはこのフォルダを読み込みません。

インド編の資料の目次（今も使うものと当時の記録の見分け）は [golden_triangle/authoring/README.md](golden_triangle/authoring/README.md) にあります。

- `drafts/`：下書き・観察カードなどの作業資料
- `research/`：調査記録
- `terms.json`：用語と表記の台帳（使う言葉・避ける言い方・決めた資料）。書く人が見る台帳（ゲームも道具も読まない）
- `movies/`：動画の元のファイル。作り直す命令、使った写真・音楽、その出典の記録。例：[インド編のオープニングムービー](golden_triangle/authoring/movies/opening/README.md)
- `voice/`：台詞の声の記録。声を作る人に渡した台本の控え（渡した日付のフォルダごと）と、届いた声が言っている文（`recorded.json`）。`npm run voice:script`・`voice:tag`・`voice:changes` と `content:build` が使う。例：[インド編](golden_triangle/authoring/voice/README.md)
- 編集メモ：ミラノ編の観光クイズの編集上の棚卸しは [quiz-editorial-review.md](milano/authoring/quiz-editorial-review.md)、まだ使っていない小話の候補は [milano/drafts/](milano/authoring/drafts/) にある。候補はゲームに読み込まれず、史実の最終確認や公開の承認を示すものではない
- その他：旅行編専用の制作補助（例：インド編の `scaffold/`）や編集メモ（例：ミラノ編の画像の権利情報の写し `image-licenses/`）、配信しない自作の絵の元画像（例：インド編の移動画面の背景の元のJPEG `backdrops/`。配信するWebPは都市の写真の置き場 `journeys/golden_triangle/content/cities/<都市>/photos/backdrops/`、動く背景のMP4は `journeys/golden_triangle/content/public/assets/backdrops/`。インド編の人物の立ち絵の元の可逆のPNG `characters/<人物ID>/`。配信する軽い版は `journeys/golden_triangle/content/photos/characters/`）

全旅行編で共有する手順書とテンプレートは `authoring/` 直下（[制作マニュアル](../authoring/CONTENT_GUIDE.md)、[テンプレート](../authoring/templates/) など）にあります。制作ツールが使う観察カードや交通判断の場所は、各旅行編の `journeys/<旅行編ID>/content/manifest.json` の `authoring` で指定します。

## 当時の配置と現在の配置

`research/` 以下の調査記録と、日付入りの作業記録（`REWRITE*.md`、`sources.json` など）は作成当時のまま保存しています。文中のパス・コマンド（例：`authoring/research/…`、`authoring/drafts/…`、`content/tourism/catalog.json`、`public/assets/tourism/…`）は当時の配置を指すため、次の表で現在の配置に読み替えてください。旧パスを含む記録には、冒頭（題名の下）にその旨の注記を1行入れています。リンクだけは現在の場所へ直してあります（リンクを検査するテストは、2026-11 の点検でなくしました。リンクを変えたときは、行き先があるかを手で確かめます）。

| 当時の配置 | 現在の配置 |
| --- | --- |
| `content/journeys/<旅行編ID>/`（2026-12-03まで） | `journeys/<旅行編ID>/content/` |
| `authoring/journeys/<旅行編ID>/`（2026-12-03まで） | `journeys/<旅行編ID>/authoring/` |
| `scripts/journeys/<旅行編ID>/`（2026-12-03まで） | `journeys/<旅行編ID>/scripts/` |
| `tests/journeys/<旅行編ID>/`（2026-12-03まで。見本の編は `tests/journeys/sample_trip/`） | `journeys/<旅行編ID>/tests/`（見本の編は `tests/sample_trip/`） |
| `authoring/journeys/README.md`（この文書） | `journeys/README.md` |
| `authoring/research/<調査名>/` | `journeys/<旅行編ID>/authoring/research/<調査名>/` |
| `authoring/drafts/<旅行編>/`（例：`golden-triangle`） | `journeys/<旅行編ID>/authoring/drafts/` |
| `authoring/india-scaffold/` | `journeys/golden_triangle/authoring/scaffold/` |
| 旅行編の `content/` の下（2026-12-03までは `content/journeys/<旅行編ID>/` の下）の `cities/<都市>.json`・`travel/`・`stories/`・`quizzes/` と、各カタログ（`tourism/catalog.json`・`progression/journey.json` など）の旅行編の項目（2026-12-04の4aまで） | `journeys/<旅行編ID>/content/` の `cities/<都市>/`（台本の `.ink`、`posts.ink`、データファイル `<都市>.data.json`）。カタログの項目は台本の登録の欄 `::: <種類> <ID>` に、欄に書けない項目と欄にしない項目は、その都市のデータファイルか `journey.data.json` の `catalogs`（種類の名前がキー）にある。[台本の形](../docs/16_SCENARIO_FORMAT.md)の「4a で作ったもの」「4c-1 で作ったもの」「4c-2 で作ったもの」 |
| 英語版の層の `en/` の、日本語と英語の対の一覧（2026-12-04 の段階4dまで） | 元のファイルの隣の英語の写し（`<名前>.en.ink`・`<名前>.en.json`）。[台本の形](../docs/16_SCENARIO_FORMAT.md)の「4d で作ったもの」 |
| `content/journeys/catalog.json`（旅行編の一覧） | 各旅行編の `journeys/<旅行編ID>/content/manifest.json` |
| `content/travel/research/`（ミラノの交通調査） | `journeys/milano/authoring/research/travel/` |
| `public/assets/tourism/<旅行編>/` などの旅行編の画像 | `journeys/<旅行編ID>/content/photos/` と `cities/<都市>/photos/`（2026-12-04 の段階4c-4 から。それまでは `content/public/assets/`） |
| インド編専用の `scripts/*.ts`（`prepare-india-draft.ts` など） | `journeys/golden_triangle/scripts/` |
| 旅行編だけを確かめる単体テスト（`src/domain/golden-triangle-*.test.ts`・`src/content/india-*.test.ts`・`src/domain/milano-*.test.ts`、`scripts/journeys/golden_triangle/*.test.ts` など） | `journeys/<旅行編ID>/tests/`（ファイル名から旅行編名を除いたもの。例：`golden-triangle-scenario.test.ts` → `journeys/golden_triangle/tests/scenario.test.ts`） |
| 削除したE2E（`tests/e2e/city-arrival.spec.ts` など） | 現在のE2Eは [開発時の確認](../docs/10_DEVELOPMENT_CHECKS.md#e2eテスト) を参照 |

当時の配置のパス（`public/assets/…`、`content/…`、`authoring/research/…`）を読み書きする調査スクリプト（ウズベキスタン編サマルカンドの `download-selected.py`・`assemble-city.py`、インド編の `walk-network/exploratory_profile.py`）は、実行すると冒頭で理由を表示して停止します。調査記録の `source/` にある原本のスクリプトは、その資料フォルダの中だけを読み書きするため、手を加えずに残しています。
