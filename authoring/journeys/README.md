# 旅行編ごとの制作資料

`authoring/journeys/<旅行編ID>/` には、その旅行編だけで使う制作資料を置きます。旅行編IDは `content/journeys/<旅行編ID>/` と同じです。ゲームはこのフォルダを読み込みません。

インド編の資料の目次（今も使うものと当時の記録の見分け）は [golden_triangle/README.md](golden_triangle/README.md) にあります。

- `drafts/`：下書き・観察カードなどの作業資料
- `research/`：調査記録
- `terms.json`：用語と表記の台帳（使う言葉・避ける言い方・決めた資料）。書く人が見る台帳（ゲームも道具も読まない）
- `movies/`：動画の元のファイル。作り直す命令、使った写真・音楽、その出典の記録。例：[インド編のオープニングムービー](golden_triangle/movies/opening/README.md)
- `voice/`：台詞の声の記録。声を作る人に渡した台本の控え（渡した日付のフォルダごと）と、届いた声が言っている文（`recorded.json`）。`npm run voice:script`・`voice:tag`・`voice:changes` と `content:build` が使う。例：[インド編](golden_triangle/voice/README.md)
- 編集メモ：ミラノ編の観光クイズの編集上の棚卸しは [quiz-editorial-review.md](milano/quiz-editorial-review.md)、まだ使っていない小話の候補は [milano/drafts/](milano/drafts/) にある。候補はゲームに読み込まれず、史実の最終確認や公開の承認を示すものではない
- その他：旅行編専用の制作補助（例：インド編の `scaffold/`）や編集メモ（例：ミラノ編の画像の権利情報の写し `image-licenses/`）、配信しない自作の絵の元画像（例：インド編の移動画面の背景の元のJPEG `backdrops/`。配信するWebPは `content/journeys/golden_triangle/public/assets/backdrops/`。インド編の人物の立ち絵の元の可逆のPNG `characters/<人物ID>/`。配信する軽い版は `content/journeys/golden_triangle/public/assets/characters/`）

全旅行編で共有する手順書とテンプレートは `authoring/` 直下（[制作マニュアル](../CONTENT_GUIDE.md)、[テンプレート](../templates/) など）にあります。制作ツールが使う観察カードや交通判断の場所は、各旅行編の `content/journeys/<旅行編ID>/manifest.json` の `authoring` で指定します。

## 当時の配置と現在の配置

`research/` 以下の調査記録と、日付入りの作業記録（`REWRITE*.md`、`sources.json` など）は作成当時のまま保存しています。文中のパス・コマンド（例：`authoring/research/…`、`authoring/drafts/…`、`content/tourism/catalog.json`、`public/assets/tourism/…`）は当時の配置を指すため、次の表で現在の配置に読み替えてください。旧パスを含む記録には、冒頭（題名の下）にその旨の注記を1行入れています。リンクだけは現在の場所へ直してあり、`scripts/docs-links.test.ts` がGit管理下の全Markdownの相対リンクを検査します。

| 当時の配置 | 現在の配置 |
| --- | --- |
| `authoring/research/<調査名>/` | `authoring/journeys/<旅行編ID>/research/<調査名>/` |
| `authoring/drafts/<旅行編>/`（例：`golden-triangle`） | `authoring/journeys/<旅行編ID>/drafts/` |
| `authoring/india-scaffold/` | `authoring/journeys/golden_triangle/scaffold/` |
| `content/cities/`・`content/travel/`・`content/stories/`・`content/quizzes/` と、各カタログ（`content/tourism/catalog.json`・`content/progression/journey.json` など）の旅行編の項目 | `content/journeys/<旅行編ID>/` の同じ相対パス |
| `content/journeys/catalog.json`（旅行編の一覧） | 各旅行編の `content/journeys/<旅行編ID>/manifest.json` |
| `content/travel/research/`（ミラノの交通調査） | `authoring/journeys/milano/research/travel/` |
| `public/assets/tourism/<旅行編>/` などの旅行編の画像 | `content/journeys/<旅行編ID>/public/assets/` |
| インド編専用の `scripts/*.ts`（`prepare-india-draft.ts` など） | `scripts/journeys/golden_triangle/` |
| 旅行編だけを確かめる単体テスト（`src/domain/golden-triangle-*.test.ts`・`src/content/india-*.test.ts`・`src/domain/milano-*.test.ts`、`scripts/journeys/golden_triangle/*.test.ts` など） | `tests/journeys/<旅行編ID>/`（ファイル名から旅行編名を除いたもの。例：`golden-triangle-scenario.test.ts` → `tests/journeys/golden_triangle/scenario.test.ts`） |
| 削除したE2E（`tests/e2e/city-arrival.spec.ts` など） | 現在のE2Eは [開発時の確認](../../docs/10_DEVELOPMENT_CHECKS.md#e2eテスト) を参照 |

当時の配置のパス（`public/assets/…`、`content/…`、`authoring/research/…`）を読み書きする調査スクリプト（ウズベキスタン編サマルカンドの `download-selected.py`・`assemble-city.py`、インド編の `walk-network/exploratory_profile.py`）は、実行すると冒頭で理由を表示して停止します。調査記録の `source/` にある原本のスクリプトは、その資料フォルダの中だけを読み書きするため、手を加えずに残しています。
