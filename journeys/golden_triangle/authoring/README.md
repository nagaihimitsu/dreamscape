# インド編（ゴールデントライアングル）の制作資料：目次

インド編だけで使う制作資料の入口です。ゲームはこのフォルダを読み込みません。どの資料が今も使うものか、当時の記録かを、ここで見分けます（2026-12-02 に整理）。

## ゲームの正本（ここではなく `content/`）

今のゲームの内容は、すべて `journeys/golden_triangle/content/` が正本です。このフォルダの下書き・記録と食い違うときは、`content/` に従います。

| 内容 | 正本 |
| --- | --- |
| 旅行編の設定（都市の順・開始資金 ₹60,000・難しさの段階・英語版） | `journeys/golden_triangle/content/manifest.json` |
| 台本（場所のファイル・差し込みの場面・ツアー・SNS の投稿） | `journeys/golden_triangle/content/cities/<都市>/`（SNS の投稿は `cities/<都市>/posts.ink`） |
| クイズと登録（観光地・クイズの相手・デート・人物・品物・店など） | 台本の `::: quiz` の欄と `::: <種類> <ID>` の欄（`cities/<都市>/` の `.ink`。旅のことばとフラグは `journeys/golden_triangle/content/journey.ink`） |
| 都市・地図と移動・ツアー・出典と、欄に書けない項目 | 都市のデータファイル `cities/<都市>/<都市>.data.json`（写真の台帳・人物の絵・音楽など、どの都市にも属さないものは `journey.data.json`） |
| 英語版 | 元のファイルの隣の英語の写し（`<名前>.en.ink`・`<名前>.en.json`） |
| 画像（配信するもの） | `journeys/golden_triangle/content/photos/`（立ち絵・用語の写真など）と `cities/<都市>/photos/`（その都市の写真・絵） |
| 声・音楽・動画（配信するもの） | `journeys/golden_triangle/content/public/assets/` |

場面・クイズ・デートの数は [JOURNEY_AUTHORING](../../../authoring/JOURNEY_AUTHORING.md) の冒頭、書き方は [制作の手引き](../../../authoring/CONTENT_GUIDE.md)、ヒロインは [キャラクターバイブル](../../../docs/09_HEROINE_CHARACTER_BIBLE.md)。

## 今も使う資料

| 資料 | 中身 |
| --- | --- |
| [terms.json](terms.json) | 用語と表記の台帳（使う言葉・避ける言い方）。書く人が見る |
| [ENGLISH.md](ENGLISH.md) | 英語版の訳し方（名前の綴り・呼び方・訳さないもの） |
| [voice/](voice/README.md) | 声の依頼の控え（日付ごと）・配役（`cast.json`）・届いた声の文（`recorded.json`）。`voice:script`・`voice:changes` と `content:build` が読む |
| [art-requests/](art-requests/README.md) | 絵の依頼書と、届いた絵をゲームに入れた記録 |
| [album-photos/](album-photos/README.md) | アルバムの絵（Krea 2）のプロンプトと点検の記録 |
| [characters/](characters/) | 人物の立ち絵の元の PNG（配信するのは `content/photos/characters/` の軽い版） |
| [backdrops/](backdrops/README.md) | 街歩きの背景の元の絵 |
| [movies/opening/](movies/opening/README.md) | オープニングムービーを作る元のファイル |
| [drafts/OBSERVATIONS.md](drafts/OBSERVATIONS.md) | 観察カードの資料（`observation-cards.json`）。インド編の本番では観察をなくしたが、`journey:scaffold` が入力に読む |
| [drafts/README.md](drafts/README.md) | 調査資料から作った都市・移動の生成ドラフト（`npm run india:draft`）。ゲームのデータではない |

## 当時の記録（今の手順や内容には使わない）

各ファイルの冒頭に、記録であること・当時のパスのままであることを書いています。古いパスの読み替えは [旅行編ごとの制作資料](../../README.md#当時の配置と現在の配置)。

| 資料 | 中身 |
| --- | --- |
| [drafts/SCENARIO_REWRITE.md](drafts/SCENARIO_REWRITE.md) | 2026-11-07 の全面改稿「言わなかった言葉」の設計。7章の書き方の目安は今も使う |
| [drafts/scenario/](drafts/scenario/README.md) | 旧稿「三分間の旅」（2026-11-04）の下書き・改稿・出典の記録。今の台本ではない |
| [drafts/RELEASE_GATE.md](drafts/RELEASE_GATE.md)・[scaffold/](scaffold/README.md) | 3都市を初めて登録・公開したときの手順（2026-11-06 ごろ） |
| [drafts/minigame-branching-2026-11-16/](drafts/minigame-branching-2026-11-16/README.md) | ミニゲームへの導線の調べと案（案の多くは未実装） |
| [voice/SPLIT_LINES_2026-11-27.md](voice/SPLIT_LINES_2026-11-27.md) | 長い台詞を分けて声を外した行の一覧 |

### 調査の記録（`research/`）

| 調査 | 中身 |
| --- | --- |
| [golden-triangle-20261103](research/golden-triangle-20261103/README.md) | 統合調査資料（原本の ZIP をそのまま保存） |
| [golden-triangle-all-research-20261103](research/golden-triangle-all-research-20261103/README.md) | 全調査の統合版（地点の代表点・時間枠） |
| [golden-triangle-followup-20261103](research/golden-triangle-followup-20261103/README.md) | 料金・入場条件・入口・交通・画像候補の追加調査 |
| [golden-triangle-transit-20261103](research/golden-triangle-transit-20261103/README.md) | 公共交通（地下鉄・バス）の調査 |
| [golden-triangle-transport-20261107](research/golden-triangle-transport-20261107/README.md) | 都市内の交通（徒歩・オートリキシャ・地下鉄）。ゲームの移動データの元 |
| [golden-triangle-glossary-20261113](research/golden-triangle-glossary-20261113/README.md) | 旅の図鑑の言葉の調査と、足した言葉・画像の差し替え |
| [golden-triangle-agra-room-photo-20261114](research/golden-triangle-agra-room-photo-20261114/README.md) | アーグラの宿の部屋の写真 |
| [golden-triangle-night-photos-20261115](research/golden-triangle-night-photos-20261115/README.md) | 夜と夕方の写真 |
| [golden-triangle-station-scam-20261118](research/golden-triangle-station-scam-20261118/README.md) | ニューデリー駅「運休です」の調べと決めたこと |
| [golden-triangle-delhi-opening-20261123](research/golden-triangle-delhi-opening-20261123/README.md) | オープニングの空港の場面 |
| [golden-triangle-card-photos-20261125](research/golden-triangle-card-photos-20261125/README.md) | 街歩きの「待機」・店・ツアーの札の写真 |

## 記録を読むときの注意

- **AP は 2026-11-29 になくしました**（[ゲームデザイン](../../../docs/01_GAME_DESIGN.md)）。記録に出てくる「AP」「都市クリアの4AP」「デートの AP」は当時のものです。
- 下書きの台本の点検 `journey:scenario` と、インド編の点検 `india:check` は 2026-11-29 に消しました。今の確認は `content:build` と探索テスト（[開発時の確認](../../../docs/10_DEVELOPMENT_CHECKS.md)）です。
- 「バトル」「戦闘」「特殊戦」「ボス」は、今は「クイズ」「推理クイズ」「都市フィナーレ」と呼びます（[AGENTS.md](../../../AGENTS.md)。ファイル・ID の `battle` は内部の名前のまま）。対決の画面は 2026-12-09 になくし、クイズは場面の中で出します（[場面を1つにする](../../../docs/17_ONE_SCENE.md)）。
- インド編の観光地では 2026-11-11 に観察をなくしました（当時は観光地の欄の `observation: false`）。この欄は 2026-12-09 になくしました。今は、場面の頭に `# observe:` を書かなければ観察は開きません。
