# 新しい都市を1つ足す手引き

Dreamscape に都市を1つ足すときの、作業の順番の手引きです。どの作業を先にし、どれを同時に進められるかを示します。書き方の細かい決まりは、各手順に挙げた資料にあります。

- ここに書いたコマンド・項目・ファイルは、2026-11-14 のリポジトリにあるものです（コマンドと検査の決まりは、この日にコードと照らした）。まだないものは「まだ仕組みがない」と書きます。
- 決まりの元は [AGENTS.md](../AGENTS.md) です。この手引きと食い違うときは AGENTS.md に従います。
- 手順と並べて読む手引き：[調べものの落とし穴集](RESEARCH_PITFALLS.md)（手順3〜5）、[シナリオ改稿のポイント](SCENARIO_EDITING_GUIDE.md)（手順10b）、[発注マニュアル](ORDERING_MANUAL.md)（手順13〜15・18）、[人物の声の作り方](CHARACTER_VOICE_GUIDE.md)（手順18）、[書いた場面をDebugで確かめる](DEBUG_CHECK_GUIDE.md)（手順10〜22）。AI と進めるときは [AIと決めごとを進める型](DECISION_GUIDE.md) と [AIに仕事を分けて頼む手引き](AI_DELEGATION_GUIDE.md) も。
- 手順の途中で使う手引き：[旅の数字の決め方](NUMBERS_GUIDE.md)（手順3・11・21）、[表現の道具を足すときの考え方](EXPRESSION_TOOLS_GUIDE.md)（手順16。新しい札が欲しくなったとき）、[無料の素材の探し方](FREE_ASSETS_GUIDE.md)（手順5・17）、[ミニゲームの手応えの作り方と確かめ方](MINIGAME_FEEL_GUIDE.md)（手順19）、[外の書き手とのやりとり](../docs/history/WRITER_HANDOFF_GUIDE.md)（手順10・10b。書き手に説明書を渡すときと、原稿を受け取ったとき）、[不具合を調べる手順](BUG_HUNT_GUIDE.md)（手順22。テストやCIで落ちたとき）。新しい仕組みや表現を調べて作るときは [「調べて → 方法を決めて → 作る」の進め方](RESEARCH_TO_BUILD_GUIDE.md)。
- 例はインド・ゴールデントライアングル編です（旅行編ID `golden_triangle`、接頭辞 `gt`、デリー・アーグラ・ジャイプール）。ファイルの書き方の手本は、架空の街の[見本の編](templates/sample_trip/README.md)です。

この文書での書き方：

| 書き方 | 意味 |
| --- | --- |
| `<旅行編>` | `journeys/<旅行編ID>/content/`（ゲームが読むデータ） |
| `<制作資料>` | `journeys/<旅行編ID>/authoring/`（ゲームは読まない。調査・下書き・元の絵） |
| `<頭>` | `<接頭辞>_<都市ID>`（例 `gt_delhi`）。会話・クイズの名前の頭（[IDの付け方](../docs/02_TECH_ARCHITECTURE.md#idの付け方)） |
| `::: <種類>` の欄 | 台本（`.ink`）の中に書く登録の欄（`::: observation <ID>` 〜 `:::`）。観察・観察ポイント・人物・デート・品物などは、ここに書く（話の題と地図に出る条件は、場面の頭の札 `# title:`・`# when:`）（[制作の手引きの「登録の欄」](CONTENT_GUIDE.md#登録の欄2026-12-04)） |
| `tourism/catalog.json` などのカタログの名前 | ファイルではなく、データファイル（都市の `<旅行編>/cities/<都市ID>/<都市ID>.data.json` か、旅行編の `<旅行編>/journey.data.json`）の `catalogs` の中の、その名前のキー。欄に書けない項目（英語の名前・出典など）と、写真の台帳・背景・音など欄のない種類を書く |
| 止まる | `npm run content:build` がエラーで生成を止める |
| 注意 | `npm run content:build` が警告を出す（生成は止めない。一覧は `-- --verbose`） |

## 目次

- [2つの場合](#2つの場合)
- [1. 完成した都市の中身](#1-完成した都市の中身)
- [2. 作る順番](#2-作る順番)
- [3. 同時に進める](#3-同時に進める)
- [4. インド編はこの順に作った](#4-インド編はこの順に作った)
- [5. まだ仕組みがないこと](#5-まだ仕組みがないこと)
- [6. 1枚のチェックリスト](#6-1枚のチェックリスト)

## 2つの場合

作業の中身はどちらもほぼ同じです。違うのは、旅行編全体の設定を新しく決めるか、今の設定に合わせるかです。本文の手順は両方に共通です。

### A. ある旅行編に都市を足す（例：ゴールデントライアングル編の4つ目の都市）

- 専用のブランチで作業します。`manifest.json` に都市IDを足すと、都市のデータファイル `cities/<都市ID>/<都市ID>.data.json` を置くまで `journey:readiness`・`journey:transit` が止まります（「都市 <都市ID> のデータファイル cities/<都市ID>/<都市ID>.data.json がありません」）。
- `<旅行編>/manifest.json` の `cities` に `{ "id": "<都市ID>", "nameJa": "<都市名>" }` を、旅の順の位置に足します。`nameJa` は都市の欄（`city`）の `nameJa` と同じにします（違うと止まる）。
- 都市のデータは、都市のフォルダ `cities/<都市ID>/` の1つのデータファイル `<都市ID>.data.json` に書きます（手順6）。観光地・デート・人物・品物などの登録は、台本の `::: <種類> <ID>` の欄に書きます（話の題と地図に出る条件は、場面の頭の札）（[制作の手引きの「登録の欄」](CONTENT_GUIDE.md#登録の欄2026-12-04)。出典・英語の名前など欄に書けない項目は、そのデータファイルの `catalogs` の同じIDの項目に）。どの都市にも属さない項目（写真の台帳・背景・人物の絵など）は `journey.data.json` の `catalogs` に書きます。どちらも直接編集します。
- 前の都市のデータファイルの `city` の `nextCityId` に新しい都市を書きます。書けるのは `manifest.json` で次の順にある都市だけです。新しい都市が制作中（`productionStatus: "prototype"`）でも書けます。次の都市が公開されるまで、遊ぶ人は前の都市にとどまります（[FUTURE_CITIES](FUTURE_CITIES.md)）。
- 旅行編の設定は全都市に効きます。次の点に気をつけます。
  - 乗り物：`transportModes` は旅行編ごとに徒歩のほかに2つまでです。新しい都市はその中から使います。インド編ならオートリキシャ（`auto_rickshaw`）と地下鉄（`metro`）です。3つ目を足すと止まります。都市ごとに乗り物を変える仕組みはまだありません。
  - 件数：`cityPlan` の `mainTourismCount`（本筋の観光の数。フィナーレと観光地の推理クイズは数えない）と `dateCount`（行き先のある通常デートの数）は、都市ごとの数を書かない都市の数です。都市ごとに変えるときは、`manifest.json` の `cities` のその都市の行に `mainTourismCount`・`dateCount` を書きます（片方だけでもよい。2026-11-29のユーザー判断。例：`{ "id": "luxor", "nameJa": "ルクソール", "mainTourismCount": 2, "dateCount": 2 }`）。地図の出来事の数がその都市の数と違うと、`journey:readiness` が `event_count_mismatch` を出し、`journey:release` が止まります。インド編はどの都市も本筋4件・デート6件です。`lodgingCost` は全都市で同じです（違うと止まる）。
  - 予算：`initialBudget` は旅全体の残高です。都市が増えると、いちばん安く回るのに要る額も増えます。インド編は `journeys/golden_triangle/tests/budget.test.ts` が全都市の合計を確かめるので、予算を見直します（手順21）。
  - 都市の移り方：インド編は `cityTransition: "manual"` です（2026-11-29のユーザー判断）。エピローグを読み終えて都市をクリアすると、街歩きに「…へ出発」が出て、遊ぶ人が押したときに次の都市へ移ります。エピローグを読んだ後も、その都市で残りのデートや観光を続けられます。
  - オープニングムービーとタイトルの絵は旅行編に1つだけです。新しい都市には作りません。代わりに都市の到着（ロゴと到着の会話）を作ります。
- 公開中の旅行編では、公開済みのIDを変えません。交通費を上げる・経路をなくすときは、セーブの版を上げます（[データ契約のセーブの版](../docs/07_DATA_AND_TESTS.md#セーブの版)）。
- その旅行編の単体テスト（`journeys/<旅行編ID>/tests/`）と共通のテストが都市の数や都市名・予算を前提にしていれば直します（例：`src/content/journeys.test.ts` はインド編の都市の並び・予算・`cityPlan` を確かめる）。
- 公開は `npm run journey:release -- --check --journey <旅行編ID> --through <新しい都市ID>` からです。公開済みの都市は書き直さず、新しい都市まで順に反映します（手順23）。

### B. 新しい旅行編の最初の都市（journey:new）

- 見本の編を写して、準備中の旅行編を作ります。

  ```sh
  npm run journey:new -- <旅行編ID> --name <旅行編の日本語名> --city <都市ID> --city-name <都市の日本語名> [--prefix <接頭辞>] [--with-optional]
  ```

- `--with-optional` を付けると、推理クイズB・C、時点の会話と品物、貸し自転車などの任意の部分も写します。外し方は見本の編の README の「任意の部分」にあります。
- 作った旅行編の `CHECKLIST.md` に、置き換えるものが並びます。手順は[技術設計の「新しい編を追加する手順」](../docs/02_TECH_ARCHITECTURE.md#新しい編を追加する手順)にあります。
- 旅行編で決めるもの（`manifest.json`）：通貨 `currency`、初めの予算 `initialBudget`、初めの状態 `initialState`、都市の計画 `cityPlan`、暦 `startWeekday`（任意）、都市の移り方 `cityTransition`、運賃の人数 `farePartySize`、都市間の乗り物 `intercityModes`、乗り物 `transportModes`（手順3）、タイトルの絵 `titleArt`（手順13）、オープニングムービー `openingMovie`（手順20）、声の出典 `voiceCredits`（手順18）。`authoring`（`eventPrefix`・`observationFile`・`imageDirectory`）は `journey:new` が書きます。
- 見本の出典・画像・文章が残っている間は、`journey:readiness` が `sample_content_left` で示し、`journey:release` が止まります。
- 旅行編の状態 `status` は手で `available` にしません。`journey:release -- --apply` が変えます。
- 2つ目からの都市は、A と同じ手順で足します。

## 1. 完成した都市の中身

都市は、次の部品でできています。「最小」は遊べる最小の形に要るもの、「仕上げ」はなくても遊べるものです。最小の形は見本の編で確かめられます（宿と時計塔の2地点、観光1・通常のクイズ1・デート1・都市フィナーレ・エピローグ。`npm run dev:sample` で遊べる）。

| 部品 | 置き場所 | 区分 |
| --- | --- | --- |
| 都市の登録 | `<旅行編>/manifest.json` の `cities`、`<旅行編>/cities/<都市ID>/<都市ID>.data.json` の `city` | 最小 |
| 地点・地図の出来事・経路 | `<旅行編>/cities/<都市ID>/<都市ID>.data.json` の `travel`（`places`・`events`・`routes`） | 最小 |
| 宿と都市の設定 | 同じデータファイルの `travelSettings` | 最小 |
| 交通判断台帳 | 同じデータファイルの `transit` | 乗り物を宣言した旅行編では最小 |
| 観光写真と権利 | `<旅行編>/cities/<都市>/photos/tourism/<フォルダ>/…`（どの都市とも決めない写真は `<旅行編>/photos/tourism/<フォルダ>/…`。フォルダは下の手順5）、`journey.data.json` の `tourism/catalog.json` の `assets` | 最小 |
| 観光地（観察） | 案内の knot か観光地の場面の knot のすぐ上の `::: observation` の欄（2026-12-09 の段階3c-2 で `::: landmark` から名前を変えた）。英語の名前 `nameEn`・2枚目からの観察の写真 `observationImageAssetIds` は都市のデータファイルの `tourism/catalog.json` | 最小 |
| 観察ポイント | 観察の欄の隣の `::: clue` の欄（観察は `observation:`）。`factId`・`relatedQuestionIds`・写真の上の範囲 `region`・出典 `sources` は都市のデータファイルの `tourism/catalog.json` | 観察を入れる観光地（場面の頭の `# observe:` で開く観察）では最小（ないと `journey:readiness` が `observations_missing`）。推理クイズの証拠にも要る |
| 会話の背景 | `journey.data.json` の `romance/presentation.json` の `backgrounds` | 最小 |
| 本筋・フィナーレ | 地図から行く場面（観光地の場面とフィナーレの場面）の頭の札：題 `# title:`・地図に出る条件 `# when:`・都市の話の数 `# on_done: count <都市>_stories`。同じIDの地図の出来事（2026-12-09、段階3c-1で `::: episode` の欄はなくした） | 最小 |
| 観光地のクイズの場面 | 観光地の地点に置いた地図の出来事と同じIDの場面（`# scene`。相手は `# person:`。2026-12-08。2026-12-09 の段階3c-2 で欄の `scene:` はなくした） | 最小 |
| フィナーレの場面と相手 | 都市の最後の地図の場面（`# scene`。同じIDの地図の出来事から行く。頭に `# person:`・`# then: <エピローグの場面>`。2026-12-09） | 最小 |
| クイズ（観光地3問・フィナーレ5問） | クイズの場面（観光地の場面かフィナーレの場面）のクイズの欄（`::: quiz <問題ID>`）、出典は同じデータファイルの `sources` | 最小 |
| 名前で話す人 | 都市の台本 `<旅行編>/cities/<都市ID>/<都市ID>.ink` の `::: person` の欄（SNS の `sns` は都市のデータファイルの `progression/story.json`） | 名前で話す人がいれば最小 |
| 会話（Ink） | `<旅行編>/cities/<都市ID>/<頭>_<場所>.ink`（同じフォルダの中なら、いくつに分けてもよい） | クイズのある場面とエピローグは最小。案内・到着・時点の場面は仕上げ |
| デート・思い出 | デートの場面（地図の出来事と同じIDの knot。背景は頭の `# background:`）、`# memory:` を書いた knot のすぐ上の `::: memory` の欄。その場所の事実と出典は、都市のデータファイルの `scenes/catalog.json` の場面のIDの `sources`（行き先の欄 `::: destination` は2026-12-09の段階4cでなくした） | 数は都市の `dateCount`（なければ `cityPlan.dateCount`） |
| 推理クイズB・C | 地図の出来事と同じIDの場面。推理の資料 `reasoning` は都市のデータファイルの `scenes/catalog.json` | 仕上げ（物語に合うときだけ） |
| 時点の場面の出典 | 場所のファイルの knot、データファイルの `scenes/catalog.json` | 仕上げ |
| 品物 | 都市の台本 `<都市ID>.ink` の `::: item` の欄（条件つきの行のある `linesJa` は都市のデータファイルの `encounters/catalog.json`） | 仕上げ |
| ツアー | 同じデータファイルの `tours` | 仕上げ |
| その国の言葉 | 都市の台本 `<都市ID>.ink` の `::: word` の欄（出典 `sources` は都市のデータファイルの `learning/local-words.json`） | 仕上げ |
| 旅の図鑑の言葉 | `<旅行編>/journey.ink` の `::: term` の欄、写真は `journey.data.json` の `tourism/catalog.json` の `assets`、行の `# term:` | 仕上げ（耳慣れない言葉があるとき） |
| 立ち絵 | `journey.data.json` の `presentation/characters.json`、`<旅行編>/photos/characters/` | 仕上げ（ないと抽象の表示） |
| 街歩き（2026-11-16 までの資料では「自由時間」）の背景 | 都市の欄（`city`）の `backdropImagePath` か `backdropAssetId` | 仕上げ |
| アルバムの絵 | `<旅行編>/cities/<都市>/photos/album/<ID>.webp` | 仕上げ |
| 自作の絵の一覧 | `journey.data.json` の `presentation/own-artwork.json` | 自作の絵を配信するなら必須 |
| BGM・環境音・効果音 | `public/assets/bgm/`・`ambience/`・`se/`、`presentation/music.json`・`ambience.json`・`sounds.json` | 仕上げ |
| 台詞の声 | `<旅行編>/public/assets/voice/<ID>.mp3`、`manifest.json` の `voiceCredits` | 仕上げ |
| 地点の紹介文・彼女のひと言・夜の一言 | 都市のデータファイルの `travel` の `descriptionJa`・`heroineLinesJa`・`nightLinesJa` | 仕上げ |
| 旅行編のテスト | `journeys/<旅行編ID>/tests/` | 予算のテストを置くことを勧める（手順21） |

## 2. 作る順番

番号は「だいたいこの順に始める」順です。同時に進めてよい手順は、次の章「[3. 同時に進める](#3-同時に進める)」にまとめます。

| 番号 | 手順 | 段階 |
| --- | --- | --- |
| 1 | 都市の骨組みを決める | 企画 |
| 2 | 観光地を選ぶ（本筋・推理クイズ・フィナーレ・デート・時点の会話） | 企画 |
| 3 | 移動手段を選ぶ（徒歩＋著名な乗り物2つ）・宿・地点と経路 | 企画 |
| 4 | 調べて出典を記録する | 調査 |
| 5 | 観光写真を選び、権利を確かめる | 調査 |
| 6 | 都市データを登録する | データ |
| 7 | 人物を設計する | 脚本 |
| 8 | 都市の物語を設計する | 脚本 |
| 9 | クイズを作る | 脚本 |
| 10 | シナリオ（Ink）を書く | 脚本 |
| 10b | 編集者が改稿する（書いた人とは別の人が、初めて遊ぶ人の目で整える） | 脚本 |
| 11 | 品物・お金の効果を書く | 脚本 |
| 12 | カタログへ登録し、下書きを本番へ移す | データ |
| 13 | 背景・移動画面・タイトルの絵 | 絵 |
| 14 | 立ち絵と大きさ | 絵 |
| 15 | アルバムの絵 | 絵 |
| 16 | 演出の札を付ける | 仕上げ |
| 17 | BGM・環境音・効果音 | 音 |
| 18 | 台詞の声 | 音 |
| 19 | ミニゲーム | 仕上げ |
| 20 | オープニングムービー（新しい旅行編だけ） | 映像 |
| 21 | バランスを調整する | 調整 |
| 22 | 検査とテスト | 確認 |
| 23 | 公開する | 公開 |

各手順は次の形で書きます：目的／前に要るもの／作るものと置き場所／守る決まり／確かめ方と終わりの目安／インド編では。声と絵を頼んで受け取る手順13〜15・18 は要約で、細かい所は[発注マニュアル](ORDERING_MANUAL.md)にあります。

### 手順1. 都市の骨組みを決める

- 目的：何を作るかの枠を決める。後の作業が同じ前提で進むようにする。
- 前に要るもの：なし。足す旅行編の `manifest.json`（場合A）。
- 作るもの：
  - 都市ID（英小文字・数字・`_`）、日本語名、旅の中での順番、都市のテーマ（`themeJa`）。
  - 接頭辞（場合B。旅行編の `authoring.eventPrefix`。例 `gt`）。ほかの旅行編と重ならないもの。
  - この都市で語りたいこと（ヒロインとの関係の段階、旅の中での役目）を数行。
  - 置き場所：`<制作資料>/drafts/` のメモ（例 `drafts/README.md`）。
- 守る決まり：見本の編の名前（旅行編ID `sample_trip`、接頭辞 `smp`、都市ID `mihon`、`order: 9000`）は使えません。公開後はIDを変えません（[必要な安定ID](../docs/07_DATA_AND_TESTS.md#必要な安定id)）。
- 確かめ方と終わりの目安：場合Aなら、乗り物と件数（`cityPlan`）の制約を読み、この都市で守れると分かる。場合Bなら、`journey:new` のコマンドを書ける。
- インド編では：3都市を同じ骨組みにし、各都市を本筋4件・デート6件・フィナーレ5問にした（`manifest.json` の `cityPlan`。都市クリアの4APは2026-11-29にAPとともになくした）。

### 手順2. 観光地を選ぶ

- 目的：都市の舞台を決める。調査・写真・物語はすべてここから始まる。
- 前に要るもの：手順1。
- 作るもの：役目ごとの観光地の一覧（`<制作資料>/drafts/` か `research/`）。各行に、地点ID案（都市IDで始める。例 `delhi_red_fort`）、日本語名・英語名、営業時間、休みの曜日、入場料（2人分）の見込みを書く。

| 役目 | 数の目安 | 決まり |
| --- | --- | --- |
| 本筋の観光（通常のクイズ3問） | 都市の `mainTourismCount`、なければ `cityPlan.mainTourismCount`（インド編4） | 実在する著名な観光地を主舞台にする |
| 推理クイズB（矛盾追及）・C（証拠連結） | 物語に合うときだけ（稀） | 置き場所は制作者が決める（実在の観光地の場面のほか、駅など場面の時点 `# at:` の中でもよい）。BとCは互いに主舞台を重ねない（『最後の晩餐』とも重ねない）。その場所・事件固有の資料で推理する |
| 都市フィナーレ（5問） | 1 | 実在する著名な観光地を主舞台にする。複数の観光地の知識や出会いを回収する |
| デートの場所 | 都市の `dateCount`、なければ `cityPlan.dateCount`（インド編6）＋告白などの特別なデート | 名所を明示し、その場所ならではの体験にする。本筋の観光地と同じ場所でもよい（データは別） |
| 時点の場面 | 自由 | 名所を明示し、その場所ならではの体験にする |
| 宿 | 1 | 架空の宿でよい（画面では「滞在先のホテル」と出る） |

- 守る決まり：
  - 本筋・フィナーレは実在する著名な観光地。推理クイズは観光地の場面のほか、駅など場面の時点の中にも置ける（[AGENTS.md の「観光と学習」](../AGENTS.md)）。
  - 観察は任意です。観察を入れるか、案内・観察・クイズをどの順にするかは、場所ごとに決めます（観光地の場面の中で、案内を呼ぶ `-> <案内の knot> ->` と `-> observe ->` を書く所。観察のない観光地は `# observe:` を書かない。2026-12-09、[場面を1つにする](../docs/17_ONE_SCENE.md)の段階3b・3c-2）。
  - ゲームの行動は9:00〜21:00、夜は18:00からです。フィナーレはその地点の営業時間内に始まります。夜の場面は、物語の中で時間を進めてから描きます（[インド編改稿の設計](../journeys/golden_triangle/authoring/drafts/SCENARIO_REWRITE.md)の7章）。
  - ツアーでだけ行く遠い地点（`"access": "tour"`）も作れます（[CONTENT_GUIDE のツアー](CONTENT_GUIDE.md#ツアー決まった行程の日帰り)）。
- 確かめ方と終わりの目安：一覧のどの行にも役目がある。推理クイズの主舞台が重ならない。この段階を確かめるコマンドはありません（台本の点検で見る）。
- インド編では：デリーは本筋がレッド・フォート、クトゥブ・ミナール、フマユーン廟、ジャーマー・マスジド。推理クイズBは、デリーを発つ日のニューデリー駅（場面の時点に置いた `gt_delhi_special_station_battle`）。Cはない。アーグラのフィナーレはタージ・マハル、ジャイプールはハワー・マハル（物語に合わせて地点を移した）。観光地に置いた推理クイズの例はミラノ編（Bはスカラ座、Cはブレラ）。

### 手順3. 移動手段を選ぶ（徒歩＋著名な乗り物2つ）・宿・地点と経路

- 目的：街の中の動き方を決める。時間とお金の遊びの土台になる。
- 前に要るもの：手順1。乗り物と宿は手順2と並べて選べる。地点と経路は手順2の一覧の後。
- 作るもの：
  - 乗り物の宣言（`manifest.json` の `transportModes`）：`{ id, nameJa, movingJa, kind, rental?, se? }`。`kind` は演出の絵で、`rail`・`tram`・`bus`・`car`・`three_wheeler`・`bicycle` から選ぶ。徒歩（`walk`）は宣言しない。借りる乗り物は `"rental": true` と、設定の `rentals`。
  - 宿と都市の設定（都市のデータファイルの `travelSettings`）：`hotelPlaceId`、`initialBudget`、`lodgingCost`（`cityPlan.lodgingCost` と同じ）、`retryMinutes`、`notes`（ゲーム用の前提のメモ）、任意の `storyBackgroundId`・`rentals`。
  - 地点（`travel` の `places`）：`id`・`cityId`・`nameJa`・`nameEn`・`latitude`・`longitude`・`backgroundId`・`sources`、任意の `openingWindows`・`closedWeekdays`。観光地の地点は `landmarkIds` で観察を指す（合わないと止まる）。デートの地点は、デートの地図の出来事の `placeId` が指す。
  - 地図の出来事（同じファイルの `events`）：それが始める場面（観光地の場面・推理クイズ・フィナーレ）かデートと同じID、`cityId`・`placeId`・`titleJa`・`activityMinutes`・任意の `admissionCost`（2人分）。脚本がまだない出来事は `"contentStatus": "pending_content"`（制作中の都市だけ。`journey:release -- --apply` が外す）。
  - 経路（`routes`）：片道ごとに `fromPlaceId`・`toPlaceId`・`mode`・`minutes`・`cost`（片道の `farePartySize` 人分）・`estimation: "game_model"`・`sources`・任意の `transferNote`（40字まで。超えると止まる）。各地点に同じ地点への徒歩0分の経路も置く（ないと止まる）。
  - 交通判断台帳（`transit`、`schemaVersion: 2`）：地点の組（向きを区別）×乗り物ごとに `available`・`not_suitable`・`not_applicable`・`inconclusive` と、`checkedAt`・`reasonJa`・出典。
  - 地点・経路・台帳は手順6の都市のデータファイルにまとめて書ける。
- 守る決まり：
  - 乗り物は旅行編で徒歩のほかに2つまで（場合Aでは今の2つから選ぶ）。
  - 乗り物の経路は、ゲーム用の推定の印と事実の出典（`documented_fact`）を持つ。推定の根拠は `hypothesis` の出典にする。資料のない仮の値は、台帳の理由にそう書く。
  - 借りる乗り物がなくても、すべての地点へ行けて宿に帰れるようにする（止まる）。
  - 直線距離から実際の徒歩時間を作らない。経路にない公共交通を「ない」と決めつけない（`not_suitable` は「ゲームで使わない」の意味）。
  - 現地で確かめたことを出典にするときは、`<制作資料>/research/` に確認メモを置き、そのメモを `documented_fact` として引く。日付を記録していなければ月までを書き、日付を作らない（[CONTENT_GUIDE の「都市内の移動」](CONTENT_GUIDE.md)）。
- 確かめ方と終わりの目安：
  - `npm run journey:transit -- --journey <旅行編ID>`：都市・乗り物ごとの判断の数、徒歩の経路がない向き、出典のない経路を出す。「特定できず」が残ると終了コード1。
  - `npm run content:build` の注意：徒歩の経路がなく、ほかの経路もないか逆向きにだけ徒歩がある向き、出典のない経路、どの都市も使わない乗り物（`unusedTransportModes`）。
  - Debug で制作中の都市の地図と交通を見る：`/?debug&city=<都市ID>&scene=map`。
  - 終わりの目安：「特定できず」が0件。どの地点にも徒歩か借りない乗り物で行けて、21時までに宿へ帰れる。
- インド編では：徒歩・オートリキシャ・地下鉄（2026-11-09 に切り替え。セーブ v15）。デリーのオートの運賃はデリー政府の告示から計算した。調査は [交通の調査記録](../journeys/golden_triangle/authoring/research/golden-triangle-transport-20261107/README.md)、台帳は `cities/delhi/delhi.data.json` の `transit`。

### 手順4. 調べて出典を記録する

- 目的：クイズ・案内・デートの小話を、確かめた事実の上に作る。
- 前に要るもの：手順2（何を調べるか）。
- 作るもの：
  - 調査記録：`<制作資料>/research/<調査名>-<日付>/README.md`（例 `research/golden-triangle-20261103/`）。
  - 小話ごとに、日本語で「話の入口」「何を知りたいかという問い」「答えで見え方が変わる種明かし」を先に書く（[CONTENT_GUIDE の「題材を選ぶ」](CONTENT_GUIDE.md#題材を選ぶ)）。
  - 出典の形はどこでも同じ：`publisher`・`title`・`url`・`checkedAt`・`claimType`・`claimJa`。`claimType` は `documented_fact`（事実）・`interpretation`（解釈）・`legend`（伝説）、ゲーム用の推定は `hypothesis`（クイズの問いと `scenes/catalog.json` の出典には `hypothesis` は書けない）。
- 出典を書く所：

| 何の出典か | 書く所 |
| --- | --- |
| 観察ポイント | 都市のデータファイルの `tourism/catalog.json` の `clues` の、手がかりのIDの項目の `sources`（欄 `::: clue` には書けない） |
| クイズの問い | 都市のデータファイルの `sources`（問題IDごと） |
| デートの場所の小話 | 都市のデータファイルの `scenes/catalog.json` の、デートの場面のIDの項目の `sources` |
| 会話・到着の会話・ツアーの語り（`# scene`） | `scenes/catalog.json`（場面のID）。土地の事実を言わない場面は knot の頭に `# sources: none`。どちらもないと止まる |
| 地点・経路 | 都市のデータファイルの `travel` の `sources` |
| その国の言葉 | 都市のデータファイルの `learning/local-words.json` の、語のIDの項目の `sources` |
| 旅の図鑑の言葉の写真 | `journey.data.json` の `tourism/catalog.json` の `assets`（言葉の欄の `image` が指す写真の出典） |

- 守る決まり：出典や確認日を捏造しない。未確認なら未確認と書く。事実・解釈・仮説・伝説を分ける。材料・寸法・年号・名前だけの暗記を主題にしない（[AGENTS.md](../AGENTS.md)）。開けなかったページ、検索結果に出ただけの数字は出典にしない（CONTENT_GUIDE のツアーの項）。
- 確かめ方と終わりの目安：事実の正しさを確かめるコマンドはありません（人が資料の該当箇所を読む）。`content:build` は出典の形と、`claimJa` などの日本語の欄に日本語があるか（注意）を見ます。終わりの目安は、作る予定のクイズ・小話のどれにも、確かめた出典がある。引っかかりやすい所は[調べものの落とし穴集](RESEARCH_PITFALLS.md)。
- インド編では：最初に地点・交通・入場料・画像の調査をまとめ（[全調査統合版](../journeys/golden_triangle/authoring/research/golden-triangle-all-research-20261103/README.md)）、出典の優先順位も記録した。

### 手順5. 観光写真を選び、権利を確かめる

- 目的：観光地とデートの背景、観察、答えの後の写真の種明かしに使う写真をそろえる。
- 前に要るもの：手順2。都市データの登録（手順6）より先に要る（画像を先に置いてから都市のデータを書く）。
- 作るもの：
  - 写真のファイル：`<旅行編>/cities/<都市>/photos/tourism/<フォルダ>/<名前>.webp`（どの都市とも決めない写真は `<旅行編>/photos/tourism/<フォルダ>/<名前>.webp`。配信時は `assets/tourism/<フォルダ>/<名前>.webp`）。観光写真は、旅行編ごとに `tourism/<フォルダ>/` の中に置き、`tourism/` の直下には置かない（2026-12-12のユーザー判断「そろえる。ミラノ編もmilanoにする」）。`<フォルダ>` は、その旅行編の `manifest.json` の `authoring.imageDirectory` に書く（エジプト編は `assets/tourism/egypt`、ミラノ編は `assets/tourism/milano`）。インド編のフォルダは、今は `india`（`assets/tourism/india`）。
  - 画像の台帳：`journey.data.json` の `tourism/catalog.json` の `assets` に、`id`・`path`（配信時のパス。写真の置き場の `photos/<x>` なら `assets/<x>`）・`width`・`height`・`altJa`・`isPlaceholder: false`・`sourceUrl`・`licenseName`・`licenseUrl`・`creditJa`・`modificationJa`・`checkedAt`。
  - 背景：`journey.data.json` の `romance/presentation.json` の `backgrounds` に `imageAssetId`（任意で `imagePosition`）。写真がない背景は `fallback: "neutral"`。
- 守る決まり：
  - 写真家の権利と、写っているもの（被写体）の権利を確かめる。AIで作った図を、実物の細部の根拠にしない。
  - 配信する写真は WebP（品質80）。JPEG・PNG は `npm run images:optimize -- --journey <旅行編ID>` で確かめ、`--write` で変換する（`path`・寸法・`modificationJa` も書き換わる）。
  - 配信する画像は、出典つきの観光画像か、自作の絵の一覧（`presentation/own-artwork.json`）のどちらか一方（どちらでもないと「出典のない画像」で止まる）。
- 確かめ方と終わりの目安：`npm run content:build` が通る。変換できる写真が残ると注意が出る。写真を差し替えたら、観察の `region`・クイズの欄の `reveal`・観察資料の SHA-256 も見直す。写真の権利・時刻・場所の落とし穴は[調べものの落とし穴集の5章](RESEARCH_PITFALLS.md)。
- インド編では：Wikimedia Commons などの写真を、作者・ライセンス・加工を書いて使った（例 `gt_img_agra_agra_fort`）。画像のなかった所に後から写真を入れた（#54）。

### 手順6. 都市データを登録する

- 目的：手順3・5を、ゲームが読む形にして検査に通す。
- 前に要るもの：手順3、手順5（画像を先に置く）。場合Bは `journey:new` を済ませておく。
- 作るもの：
  - 場合A：`manifest.json` の `cities` に都市を足し、都市のフォルダ `cities/<都市ID>/` に `<都市ID>.data.json`（欄 `city`・`travel`・`travelSettings`、乗り物を宣言した旅行編では `transit` も）を作る。既にある都市（例：`cities/milano/milano.data.json`）を参考にし、`npm run content:inspect -- <データファイル>` で1ファイルを確かめ、`npm run content:build` で全体を検査する。
  - 場合B：`journey:new` が作った都市のデータファイルを、実在のデータに直接置き換える。
  - 観察・観察ポイント・人物などの登録は、台本の `::: <種類> <ID>` の欄に書き、欄に書けない項目（英語の名前・出典・観察の範囲など）を都市のデータファイルの `catalogs` の同じIDの項目に、どの都市にも属さない項目（背景・画像など）を `journey.data.json` の `catalogs` に書く。経路の出典は `routeSources` と `sourceRef`。
  - 都市の欄（`city`）：`countryCode`・`nameJa`・`themeJa`・`landmarkIdsPlanned`・`productionStatus`（制作中は `prototype`）、任意の `nextCityId`・`backdropImagePath` か `backdropAssetId`。
  - 場合A：前の都市の `nextCityId`。
- 守る決まり：作業用JSONは編集用の写しで、正本は `content/` です。書き出しは `content/`・`public/` の外へ。`baseFingerprint` は手で変えない。地点・出来事のIDは都市をまたいで重ねない。
- 確かめ方と終わりの目安：
  - `npm run content:build` が通る。旅行編ごとの1行（`Journey …`）で、都市・配信ファイル・カタログの数が増えたことを見る。
  - `npm run journey:readiness -- --journey <旅行編ID>` で、残りが脚本・クイズなどの未制作の項目だけになる。
  - `npm run dev` のタイトル画面に準備中の旅行編が並ぶ（場合B）。`/?debug&city=<都市ID>&scene=map` で地図と交通を見る。
- インド編では：3都市の地点・交通・背景を先に登録し（#1〜#3 の旅行の土台）、脚本はその後に足した。

### 手順7. 人物を設計する

- 目的：クイズの相手、道中で出会う人、ヒロインの振る舞いを決める。文章の面白さの土台。
- 前に要るもの：手順2（どこで出会うか）、手順4（その場所の暮らし・歴史）。
- 作るもの（`<制作資料>/drafts/` の設計メモ）：
  - クイズの相手：観光の各クイズ・推理クイズ・フィナーレに1人ずつ。主人公たちが来なければ何をしていたか、目の前の目的、弱さ、話し方。
  - 道中の人・名前のない役（店主・運転手など）。
  - ヒロイン：この都市での関係の段階、何に好奇心が動くか、どこで意見が違うか。
  - 後で登録するもの：人物の欄 `::: person <人物ID>`（`name`・任意の `title`・`description`・`character`。都市の台本 `<都市ID>.ink` に書く）（クイズの相手も人物の欄で、任意の紹介のひとこと `quote`。前の `::: battle` の欄は 2026-12-09 になくした）。
- 守る決まり：
  - ヒロインの台詞・デート・恋愛の場面を書く前に、[キャラクターバイブル](../docs/09_HEROINE_CHARACTER_BIBLE.md)を読む。
  - クイズの相手はヒロインと別の人格にし、ヒロインの設定を流用しない。全員を論破・改心させる定型にしない。テンプレ台詞を量産しない（[文章の規格](../docs/06_WRITING_STANDARDS.md)）。
  - 名乗る前の人は呼び名の人物ID（例 `gt_delhi_jama_old_man`）で話させ、名乗る行で `# cutin: name` を書く。絵があれば両方の人物の欄に同じ `character`。
- 確かめ方と終わりの目安：コマンドはありません。名前を隠しても誰の台詞か分かる設計になっている（文章の規格の「シーンのレビュー基準」）。
- インド編では：67人に立ち絵を付けた。ナレーターが代わりに言っていた台詞を、本人に言わせるよう直した（#84・#85）。

### 手順8. 都市の物語を設計する

- 目的：到着からエピローグまでの筋と、各回の目的・意外な展開・結末を決める。
- 前に要るもの：手順4、手順7。
- 作るもの（`<制作資料>/drafts/`）：
  - 都市の流れ：到着 → 本筋（順不同で回れる）→ フィナーレ → エピローグ。場合Aは前の都市からのつながり。
  - 各回の題（後で場面の頭の `# title:` に書く）。題名の札・「完」の判・前回までのあらすじに出る（あらすじは題だけ。2026-12-09）。
  - フィナーレが地図に出る条件：フィナーレの場面の頭の `# when:`（本筋の場面をすべて終えてから出すときは、それぞれ `# when: done <場面>`。推理クイズも待たせるときは、その場面も書く）。書かなければ、いつでも出る。
  - 恋愛を都市のクリアの条件にするか（決めなければ恋愛と関係なく進む。恋愛でしかクリアできない都市は注意が出る）。
  - エピローグを始める時（ふつうはフィナーレの場面の頭の `# then: <エピローグの場面>` ですぐに。フィナーレの後に街歩きを挟むなら、ほかの場面の `then:` から開く）。
- 守る決まり：告白の成否は関係の状態で決まり、乱数で変えない。関係の値は遊ぶ人に見せない。物語全体で正解を1つに決めない（[恋愛システム](../docs/03_ROMANCE_SYSTEM.md)）。到着の日とフィナーレの日は別の日になりうるので、「今朝」などで結び付けない。
- 確かめ方と終わりの目安：コマンドはありません。各回について「なぜこの人がここにいるか」「何が変わって終わるか」が書けている。
- インド編では：[インド編改稿の設計](../journeys/golden_triangle/authoring/drafts/SCENARIO_REWRITE.md)に、旧稿の反省、面白さの条件、3都市の骨格、各回の設計、クイズの型、執筆上の制約をまとめた。

### 手順9. クイズを作る

- 目的：レイトン式の3択を中心に、見え方が変わる問いを作る。
- 前に要るもの：手順4（出典）、手順8（どの回でどんな問いか）。推理クイズの証拠は手順6の観察ポイント。
- 作るもの：
  - 観光地のクイズ：観光地の地点の地図の出来事と同じIDのクイズの場面（`# scene`。手順10）の中に、3つのクイズの欄（`::: quiz <頭>_<観光地>_<要点>` 〜 `:::`。中に `difficulty`・`question`・`answer` 3つ・`correct`（正しい答えの番号）・`hint`・`right`・`wrong`。[CONTENT_GUIDE の「クイズの欄」](CONTENT_GUIDE.md#クイズの欄)）。出典は都市のデータファイルの `sources` に問題IDで書く。クイズは日本語だけで書く（2026-12-04のユーザー判断。英語版のある旅行編では、英語版の英文を英語の台本（`.en.ink`）のクイズの欄に書く：[観光とクイズの「英語版のクイズ」](../docs/04_TOURISM_QUIZ.md#英語版のクイズ)）。
  - 任意：`heroine_hint`（ヒントを彼女の言葉で）、`heroine_right`（正解の後の一言）、`reveal`・`reveal_caption`（答えの後の写真の種明かし）。
  - フィナーレ：フィナーレの場面（`# scene`。`# at:` を書かない。相手は頭の `# person:`、終えたらエピローグへ続ける頭の `# then: <エピローグの場面>`）に5つのクイズの欄。同じIDの地図の出来事を会場の地点に置く（2026-12-09、[場面を1つにする](../docs/17_ONE_SCENE.md)の段階2c-3a・2c-3b・3c-1。対決の欄・`epilogue_story`・エピソードの欄はなくした）。
  - 推理クイズB・C：場面に、クイズの欄と `-> reasoning ->` を書き、都市のデータファイルの `scenes/catalog.json` の、場面のIDの項目に `reasoning`（`kind` は `contradiction`・`connection`、`roundIndex`、候補の証拠 `caseClueIds` 3〜5枚、正解 `correctClueIds` はBが1枚・Cが2枚。欄には書けない）。場面と同じIDの地図の出来事を置き、地図に出る条件は場面の頭の `# when:`（2026-12-08。前の `::: story_battle` の欄はなくした）。
  - 時点に置くクイズの場面（駅前など、地図に出ない所。2026-11-18。2026-12-08 の docs/17 段階2c-1 から場面に書く）：手がかりだけを持つ観察を `::: observation` の欄で足し（案内の knot も、`# observe:` で開く場面も置かない。写真の `image_asset` と、ケース資料にする手がかりの `clues` は書く）、都市のデータファイルの `city` の `landmarkIdsPlanned` にも足す（足さないと止まる）。相手は `::: person` の欄で足し（任意で紹介のひとこと `quote`）、場面（`# scene`）の頭の `# person:` で指し、その knot にクイズの欄を書く（例：エジプト編 `cities/cairo/eg_cairo_depart.ink` のラムセス駅）。推理の資料は、データファイルの `scenes/catalog.json` に場面のIDで書く。脚本は手順10の表の「時点に置くクイズの場面」。
- 守る決まり：
  - 問題の前に入口・問い・種明かしを作る。正解は1つ。正解の位置（A・B・C）を偏らせない。解答前の会話や正解の長さで答えを明かさない。
  - 英語版の訳に正解の根拠を足さない。成績から英語力を推し量らない。
  - ヒントで正解そのものを言わない。彼女の言葉はキャラクターバイブルに照らす。
  - 推理クイズは、証拠と結論が理屈で1つに決まるかを出典と脚本で照らす。
- 確かめ方と終わりの目安：
  - `npm run content:inspect -- <台本のファイル>`（欄の形と Ink）。
  - `npm run content:build`：欄の名前の書き違い・答えが3つでない・出典がない、`reveal` が写真の外、などで止まる。
  - 終わりの目安：全問に出典があり、問題文と事実を人が別々に点検した。
- インド編では：クイズの型（誤解を解く・解読・検証・見方の比較・本物を見分ける）を決め、フィナーレの5問は通常のクイズと同じ事実を問わないようにした（SCENARIO_REWRITE 5章）。

### 手順10. シナリオ（Ink）を書く

- 目的：都市のすべての場面を、遊べる会話にする。
- 前に要るもの：手順6（背景・地点・出来事のID）、手順7、手順8。クイズのある場面の会話の完成にはクイズ（手順9）の問いの数が要る。
- 作るもの：場所のファイル `cities/<都市ID>/<頭>_<場所>.ink`。1行目 `INCLUDE modules.ink`、2行目 `-> DONE`、`VAR` は書かない。場面は knot ごとに書き、頭の札で種類と時点を決める。場面のIDは knot の名前（全旅行編で1つずつ）。登録の欄（`::: observation`・`::: person`・`::: memory` など）は、その場面の knot のすぐ上に書く（[制作の手引きの「登録の欄」](CONTENT_GUIDE.md#登録の欄2026-12-04)）。

| 場面 | 置く場所のファイル | 頭の札と要点 |
| --- | --- | --- |
| 到着 | 宿のファイル（`<頭>_<宿>.ink`。knot は `<頭>_arrival`） | `# scene`・`# at: arrive <都市>`・`# priority: +1`（都市の名前の絵の後に出る。2026-12-08、[場面を1つにする](../docs/17_ONE_SCENE.md)の段階1-3） |
| 観光案内 | その観光地（`<頭>_<観光地>_guide`） | 頭の札のないふつうの knot で、終わりは `->->`。観光地のクイズの場面から `-> <頭>_<観光地>_guide ->` で呼ぶ（2026-12-09、段階3b）。要らない場所は書かない |
| 観光地のクイズ | その観光地（knot は地図の出来事と同じID） | `# scene`（`# at:` は書かない）と相手の `# person:`、任意で `# introduce:`。地図から観光地へ行くとこの場面が始まる。案内は `-> <案内の knot> ->` で呼び、観察のある観光地は頭に `# observe: <観察>`、観察を開く所に `-> observe ->`（書く順が案内・観察・クイズの順）。クイズの欄を3つ、どの道でも順に1回ずつ通るように置く。正解の枝に余韻の1行（2026-12-08、[場面を1つにする](../docs/17_ONE_SCENE.md)の段階2c-2） |
| 推理クイズB・C | その観光地（話のない観光地） | 観光地のクイズと同じ場面に `-> reasoning ->`。主張は `<場面>_claim`、追及は `<場面>_press`。地図に出る条件は `# when:` |
| 時点に置くクイズの場面 | 時点の場所（駅前など） | 場面（`# scene`）の頭に相手の `# person:` と `# at:`・`# priority:`、任意の `# title:`・`# when:`・`# until:`・`# repeat:`・`# then:`。knot の中にクイズの欄と `-> reasoning ->`。`# when:` は番が来たときの条件。場面が終わると時点の次の手番へ続く（[CONTENT_GUIDE の「クイズの場面を時点に置く」](CONTENT_GUIDE.md#クイズの場面を時点に置く)） |
| フィナーレ | 会場の地点（knot のIDは地図の出来事のID） | `# scene`（`# at:` は書かない）と相手の `# person:`、頭の `# then: <エピローグの場面>`（終えたらエピローグが続けて開く）。クイズの欄を5つ。前に流す場面は `# at: scene <フィナーレの場面>` の負の数、後の場面は `# at: scene <エピローグの場面>` の負の数に書く（2026-12-09） |
| デート | その地点（宿の屋上の告白などは `<頭>_<宿>_dates.ink` も可。knot は地図の出来事と同じID） | `# scene`（`# at:` は書かない）、`# title:`、地図に出る条件 `# when:`・`# until:`、デートとして数える `# on_done: count dates`。選択肢に `# profile:`・`# memory:`。`romance_result` の `positive`・`negative` で反応を変える。`# effect:` は書かない（2026-12-09、[場面を1つにする](../docs/17_ONE_SCENE.md)の段階4b。`::: date` の欄と `# scene: date` はなくした）。任意で `# hint:` |
| 告白 | 同上 | 頭に `# confession`。`# profile:` とミニゲームは書かない。ゲームが関係の状態から決めた `confession_result` で返事を分ける |
| 彼女の返事 | 同上 | 保留の後に告白し直せない都市に置く。頭に `# confession: answer` と `# when: deferred`。告白と同じく `# profile:` を書かず、`confession_result`（`accepted` か `rejected`）で分ける。`# when:` で保留の後の一緒の時間（[CONTENT_GUIDE](CONTENT_GUIDE.md)の「彼女の返事」） |
| 時点の会話 | その場所 | `# scene`。`# at:`・`# priority:`（どちらも必須）、任意の `# title:`・`# when:`・`# until:`・`# repeat:`。選択肢は日本語で書く（`# translation:` は書けない）。出典は `scenes/catalog.json` か `# sources: none` |
| ほかの時点の場面 | その場所 | `# at:` に `scene`・`depart`・`arrive`・`trip`・`ticket`・`hotel`・`tour`（[CONTENT_GUIDE の「場面の時点」](CONTENT_GUIDE.md#場面の時点)の表） |
| エピローグ | 宿（`<頭>_epilogue`） | `# scene` と頭の `# on_done: clear`（終えると都市クリア）。フィナーレの場面の頭の `# then:` にこの knot の名前を書く（2026-12-09） |
| 出発の前 | 宿など | `# at: depart <都市ID>`（次の都市があるときだけ流れる） |

- 下書きから始めてもよい：`<制作資料>/drafts/scenario/<都市ID>/<接頭辞>_<地点>.ink` に置く。本番の `cities/<都市ID>/` へ移すと `content:build` が確かめる。
- 守る決まり：
  - 名前は `{player_name}`・`{heroine_name}`・`{player_address}` と書き、ベタ書きしない。
  - 台詞は「」で囲まない（名札が話し手を示す）。主人公が言う言葉の選択肢だけ「」で囲む。
  - 話し手は `narrator`・`heroine`・`player`・`enemy`・登録した人物ID（登録していないIDは止まる）。
  - 遊ぶ人に見せる文では「クイズ」「推理クイズ」「相手」と呼び、勝ち負けの言葉を使わない。札やファイルの名前（`battles/`・`# speaker: enemy`）はそのまま。
  - 会話もクイズも日本語が基本（クイズは日本語だけ）。会話の返答の選択肢（ふつう3択）も日本語で書く（英語版の英語は英語の台本 `.en.ink`）。道中の選択肢に正誤を付けない。
  - 観光案内とクイズのある場面に恋愛の効果を置かない。AIで作った文章を無検証で本番に入れない。
  - 台詞を `.tsx` に書かない。
- 確かめ方と終わりの目安：
  - `npm run content:build`：全分岐を歩き、クイズの呼び方・推理の止まる所・選べる選択肢があるか・`then:` の数・出典などを確かめる。保存のたびに生成し直すなら `npm run dev:watch`（開発サーバーと一緒）か `npm run content:watch`。
  - `npm run journey:readthrough -- --journey <旅行編ID>`：観光地ごと・時点ごとの場面の並びと、`# at:` で置いた場面（時点の会話など）の行を道ごとに読む（何も検査しない。点検の読み物。観光案内・クイズの会話・デートなどの行は、並びに名前が出るだけ）。
  - Debug 起動URL で場面を直接開く（例 `/?debug&city=<都市ID>&scene=battle&target=<クイズの場面のID>&progress=initial`。[Debug起動URL](../docs/10_DEVELOPMENT_CHECKS.md#debug起動url)）。
  - 終わりの目安：`content:build` が通り、台本の点検（文章の規格のレビュー基準、キャラクターバイブル）が済む。書き終えたら、次の手順10bで編集者が改稿する。
- インド編では：場所のファイル40本。到着とエピローグは `cities/delhi/gt_delhi_hotel_hub.ink`、宿の屋上の告白と「待って」の後は `cities/agra/gt_agra_hotel_hub_dates.ink`（デリーには告白を置かない）、差し込みの場面は `cities/delhi/gt_delhi_inserts.ink`。

### 手順10b. 編集者が改稿する

- 目的：書き上がったシナリオを、書いた人とは別の人（編集者。ふつうは AI）が、初めて遊ぶ人の目で読み直して整える。書く人は面白さを考えることに力を使い、説明の足りなさ・置き場所・ト書きの過不足・札・名札・一行の長さ・呼び名は編集者が受け持つ（分ける理由は、ユーザーの判断として手引きの1章にある）。
- 前に要るもの：手順10の初稿が `content:build` を通っている（関門Cの後なら、遊ぶ画面で読める）。品物の効果（手順11）や演出の札（手順16）の後にもう一度読んでよい。声（手順18）の前に終える。
- 作るもの：場所のファイルの直し（語り方だけ。話・選択肢・効果・条件・場面の順は変えない）と、直しの報告（変えた所、ヒロインの台詞の変更の一覧、足した事実の元、書く人やユーザーに決めてほしいこと）。
- 守る決まりと進め方：[シナリオ改稿のポイント（編集者視点）](SCENARIO_EDITING_GUIDE.md)。診断 → 診断の点検 → 直し → 二人目の読み の順で、話の事実を変えたくなったら書く人かユーザーに聞く。
- 確かめ方と終わりの目安：`npm run content:build`（直す前と後で注意を比べる）、`npm run voice:changes -- --journey <旅行編ID>`（ヒロインの台詞を変えたとき）。直しに関わっていない人が、変えた場面をすべての道で読んだ。ゲームの中で場面を見る手順は[書いた場面をDebugで確かめる](DEBUG_CHECK_GUIDE.md)。
- インド編では：分かりやすさの改稿（#132、2026-11-14）と、行動・物・札で伝える二回目の改稿（#136、2026-11-15）。手引きはこの2回から作った。

### 手順11. 品物・お金の効果を書く

- 目的：選択や場面の終わりに、品物・お金・関係の値・フラグの変化を付ける。
- 前に要るもの：手順10（どの選択肢・場面に付けるか）。
- 作るもの：
  - 品物：都市の台本 `<都市ID>.ink` に `::: item <品物ID>` の欄（`name`・`description`・任意の `icon_path`（自作の絵は own-artwork に登録）・`lines`（書かれた行。1行ずつ同じ名前をくり返す）・`carry: journey`（旅の間持ち歩く））。条件つきの行（`{ "textJa", "when" }`）があるときは、書かれた行を欄でなく、都市のデータファイルの `encounters/catalog.json` の同じIDの項目の `linesJa` に書く。
  - 選択肢の札：`# option:`・`# give:`・`# use:`・`# requires:`・`# money: -300`・`# rel:`・`# set:`・`# clue:`・`# then:`・`# later`。
  - 選択のない場面の札：`# on_done: money -300`・`# on_done: item <品物ID>`・`# on_done: set …`・`# on_done: clue <手がかりID>`。
  - 会話で手がかりを渡す（2026-11-18）：人から聞いたことを手がかり帳に記録し、推理クイズの証拠や条件（`clue <手がかりID>`）にするときは、手がかりを `::: clue` の欄で足し（`kind: document` が使いやすい。持ち主の観察 `observation` は、その手がかりを証拠にする推理クイズの観光地の観察。出典 `sources`（1件以上）と `factId`・`relatedQuestionIds`・`region: null` は、都市のデータファイルの `tourism/catalog.json` の同じIDの項目に書く）、その場面が終わったとき全員に渡すなら頭の `# on_done: clue <手がかりID>`、聞くかを選ばせるなら選択肢のすぐ次の行に `# clue: <手がかりID>` を書く（ふつうのデートの knot に書いた選択肢には `# profile:` が要るので、手伝いの knot に書いて呼ぶ）。手がかり帳では「会話で聞いた」と出て、聞いた場所は説明文に書く。記録したときは短い知らせが出る。Debug では起動用 URL の `clues=` か、場面の確認の「手がかりを得たことにする」で、聞いた状態から始められる。
  - フラグ：`::: flag <フラグID>` の欄（`note:` に説明）で宣言する（`journey.ink` か都市の台本）。
  - 入場料：出来事の `admissionCost`（2人分）。
  - APはない（2026-11-29のユーザー判断。docs/01）。`# ap:`・`# on_done: ap`・`# on_done: reward` を書くと `content:build` が止まる。
- 守る決まり：
  - 品物は所属都市で手に入れ、贈与・使用もその都市で行う。持ち歩く印のない品物は、次の都市へ出発すると置いていく。次の都市がある都市の、持ち歩く印のない品物には、その都市での使い道が要る（ないと止まる）。入手元のない品物も止まる。
  - 札の効果は、読み直し・再読込・セーブ再開・連打で二重に当たらない（ゲームが守る）。
  - どの選択の場にも、何も要らない選択肢か、保証された選択肢を1つ置く（止まる）。
  - 告白のデートの中では `# profile:` を使わない（止まる）。
  - 品物・お金・恋愛を都市のクリアの条件にしたときは、どの都市もクリアできる道を残す（止まる・注意）。
- 確かめ方と終わりの目安：`npm run content:build` のエラーと注意（お金で詰むおそれ、二度と満たされない条件）。`npm run balance:report -- --journey <旅行編ID>` で出入りを見る（手順21）。
- インド編では：カムラの段ボールのメモ（`gt_delhi_kamla_memo`）は `carry: journey` の品物で、ジャイプールのエピローグの後だけ6行目が出る（都市のデータファイルの `linesJa` の `when`）。

### 手順12. カタログへ登録し、下書きを本番へ移す

- 目的：脚本・クイズを、進行・場面・観光地のカタログと結び付ける。
- 前に要るもの：手順9、手順10、手順11。
- 作るもの：2つの道があります。
  - 制作ツールの道（`manifest.json` に `authoring` がある旅行編）：
    1. `npm run journey:scaffold -- --requirements --journey <旅行編ID> --city <都市ID>` で、固定のID・Inkの住所・入力の雛形（`narrativeTemplate`）を見る。
    2. 雛形を JSON に保存し、各 `null` を題・紹介・クリアの文・デートの思い出・フィナーレの会場（`placeId`）と所要時間に置き換える（クイズの相手は場面の `# person:` と人物の欄に書く）。
    3. 下書きの `stories/` の台本を本番の `<旅行編>/cities/<都市ID>/` へ移し（移す。写しを残さない）、クイズの出典を都市のデータファイルの `sources` に置く。カタログがまだ指していない場面は `content:build` が「No catalog points at …」で止めるので、`content:build` が通るのは次の `--apply` の後。
    4. `npm run journey:release -- --check --journey <旅行編ID> --through <都市ID> --narrative <narrative.json>` で一時領域に統合して検証し、通ったら `--apply` でカタログへ反映する（`--apply` は作った項目を `journey.data.json` の `catalogs` に JSON の項目のまま書く。そのままでも読めるが、台本の登録の欄へ書き直すのは制作者。[台本の形の「4c-1 で作ったもの」](../docs/16_SCENARIO_FORMAT.md#4c-1-で作ったもの2026-12-04)）。
  - 手で写す道：見本の編の台本から、同じ種類の登録の欄（`::: observation` など）と場面の knot を写し、IDと内容を置き換える。欄に書けない項目（英語の名前・出典など）は、見本のデータファイルの同じIDの項目を写して、都市のデータファイルの `catalogs` の配列に足す（[CONTENT_GUIDE の「見本の編（雛形）」](CONTENT_GUIDE.md#見本の編雛形)）。
- 制作ツールの道の制約：
  - `journey:scaffold` は、本筋の観光地ごとに観察資料（`authoring.observationFile`）の観察ポイントと、仮でない JPEG・WebP 画像の記録（SHA-256）を求めます。観察を入れない都市には使えないので、手で写す道を使います。
  - 推理クイズB・Cは作りません（手で足す）。クイズの相手の絵は `portrait: "abstract"` で作ります（立ち絵は手順14）。
  - 観察資料の観察ポイントの `relatedQuestionIds` は `[]` のままにし、問題IDは公開後に `tourism/catalog.json` 側で付けます（[観察だけの手がかり](../docs/07_DATA_AND_TESTS.md#観察だけの手がかり)）。
  - `narrative.json` は初めの登録の入力です。公開後に直しても自動では反映されません。公開後の変更は台本の欄とデータファイルを直接直します。
- 守る決まり：IDに接頭辞を付ける（ないと注意）。公開済みの都市は書き直さない。
- 確かめ方と終わりの目安：`journey:release --check` が通る。`npm run journey:readiness -- --journey <旅行編ID>` で、この都市の問題がない（準備中であることだけが残る）。
- インド編では：`india:scaffold`・`india:release` は `--journey golden_triangle` を付けた同じコマンドの別名。デリー、アーグラ、ジャイプールの順に登録した（[制作補助](../journeys/golden_triangle/authoring/scaffold/README.md)、[完成確認と公開](../journeys/golden_triangle/authoring/drafts/RELEASE_GATE.md)）。

### 手順13. 背景・移動画面・タイトルの絵

- 目的と前に要るもの：会話の背景、街歩きの背景、地点の写真札、品物のアイコン、タイトルの絵（場合Bだけ）を整える。写真は手順5の後。描いた絵は手順2の後ならいつでも頼める。
- 作るもの：会話の背景は `journey.data.json` の `romance/presentation.json`（写真 `imageAssetId`、描いた絵 `imagePath`）、街歩きは都市のデータファイルの `city` の `backdropImagePath` か `backdropAssetId`（どちらか一方）、地点の写真札は都市のデータファイルの `travel` の地点の `photoAssetId`（札の写真はこの欄だけ。ないと写真のない札）、「待機」「ツアー」の札は `travelSettings` の `waitPhotoAssetId`・`tourPhotoAssetId`、店の札は店の欄 `::: shop` の `photo_asset`、品物は品物の欄 `::: item` の `icon_path`、タイトルは `manifest.json` の `titleArt`。
- 描いた絵の頼み方・大きさ・受け取り方（WebP、自作の絵の一覧 `own-artwork.json`）：[発注マニュアル](ORDERING_MANUAL.md#5-絵の依頼書)の5〜7章。確かめ方：`npm run content:build` と、スマートフォンの幅で街歩きと会話の画面を見る。
- インド編では：3都市の移動画面の背景を自作の絵にした（#57。元のJPEGは `journeys/golden_triangle/authoring/backdrops/`）。

### 手順14. 立ち絵と大きさ

- 目的と前に要るもの：クイズの相手や出会う人に、全身の絵（1024×1536px・透明）を付ける。手順7（人物の設計）の後。台本の完成は待たなくてよい。
- 作るもの：元の絵は `<制作資料>/characters/<人物ID>/neutral.png`、配信するのは `npm run images:optimize -- --journey <旅行編ID> --write` が作る `<旅行編>/photos/characters/<人物ID>/neutral.webp`。登録は `journey.data.json` の `presentation/characters.json`（`characters`）、人物の欄の `character`、`presentation/own-artwork.json`。大きく見える人は `figureScale`（0.5〜1.2）。会話の名前札の色は書かない（どの人物も同じ灰色。2026-11-29）。
- 頼み方・参考の絵・受け取り方と決まり：[発注マニュアル](ORDERING_MANUAL.md#6-絵の大きさと参考の絵)の5〜7章。確かめ方：`npm run content:build` と、`npm run dev` の URL に `?character-preview` を付けて大きさと透過の縁を見る。
- インド編では：登場人物67人の立ち絵（#88）。年齢・体格・姿勢に合わせて `figureScale` を付けた（#103・#104。例 `gt_mehr`）。

### 手順15. アルバムの絵

- 目的と前に要るもの：思い出の場面を、アルバムに残る1枚の絵（横長 3:2）にする。手順10の初稿（どの行で撮るか）の後。
- 場面の選び方：インド編とエジプト編では、台本を全部読み、写真に残すべき場面の一覧（`album-photos/<番号>_all_scenes.txt`）を作った（[アルバムの写真にする場面の選び方](ALBUM_SCENES_GUIDE.md)）。
- 作るもの：`<旅行編>/cities/<都市>/photos/album/<ID>.webp`（登録も出典も要らない）と、行の `# photo: <ID>`（任意で `# photo_caption:`・小さく見せるだけの `# photo_show: small`。呼び戻しは `# recall: <ID>`）。札は絵を置いてから書く。
- 頼み方・受け取り方と決まり：[発注マニュアル](ORDERING_MANUAL.md#5-絵の依頼書)の5〜7章。確かめ方：`npm run content:build`（ない ID、ID にならないファイル名、重なる ID で止まる。どの札も使わない絵は注意）。
- インド編では：アルバムに25枚（#99）。

### 手順16. 演出の札を付ける

- 目的：読みやすさと山場の見せ方を整える。どれも任意で、物語・関係値・保存の進み方は変わらない。
- 前に要るもの：手順10の初稿が `content:build` を通っている。
- 作るもの（[CONTENT_GUIDE の「Inkで会話と演出を作る」](CONTENT_GUIDE.md#inkで会話と演出を作る)）：
  - 行の見せ方：`# pause:`・`# shake`（`# shake: window`）・`# size: large`・`# em:`・`# em_shake:`。
  - 場面の演出：`# phone:`・`# letter:`・`# quiet:`・`# stand:`・`# cutin: name`・`# remembered`（前に聞いた言葉を頭の中でもう一度聞く行。「〜の声」のような仮の人物を作らず、言った人の人物IDで話させる）・`# reaction:`・`# emotion:`。
  - 品物と空気：`# item_show:`・`# item_out:`（品物を取り出して、書かれた行を見せる）・`# weather:`・`# tint: off`。
  - その国の言葉：都市の台本の `::: word` の欄（出典 `sources` は都市のデータファイルの `learning/local-words.json` の同じIDの項目）と行の `# local_word:`。
  - 旅の図鑑：耳慣れない言葉（料理・生き物・建物など）を `::: term` の欄（`journey.ink`）に書き、写真を `journey.data.json` の `tourism/catalog.json` の `assets` に出典つきで登録し、言葉が初めて出うる行の前に `# term:` を置く（書き方は [CONTENT_GUIDE の「旅の図鑑の言葉」](CONTENT_GUIDE.md#旅の図鑑の言葉任意2026-11-13)）。
  - データの一言：地点の `descriptionJa`（筋を明かさない一般的な案内）・`heroineLinesJa`、`travel` の最上位の `nightLinesJa`。
- 守る決まり：ここぞという行だけに書く。`# em:` の語は行の字にそのまま書く。彼女の一言はどの関係の段階でも自然な言葉にし、キャラクターバイブルに照らす。札を付けるついでにヒロインの台詞の文を変えるなら、声を頼む前に済ませる（手順18、[発注マニュアルの 3.1](ORDERING_MANUAL.md#31-いつ頼むか)）。
- 確かめ方と終わりの目安：`npm run content:build`（決まった値以外、行にない語、同じ行に同じ札2つで止まる）。Debug の場面の確認の「音と演出の見本を開く」で演出だけを見られる。
- 今の札で書けない見せ方が欲しくなったら：先に [表現の道具（札・機能）を足すときの考え方](EXPRESSION_TOOLS_GUIDE.md) を読み、今の札で書けないかを確かめてから頼む。
- インド編では：台詞の見せ方の札とその国の言葉15語（#100）、品物の札・天気・揺れ・夜の色（#114）。

### 手順17. BGM・環境音・効果音

前半（選ぶ）と後半（割り当てる）に分かれます。

- 目的：場所の空気を音で支える。
- 前に要るもの：前半は手順2（場所の雰囲気）。後半は手順10の初稿。
- 作るもの（[CONTENT_GUIDE](CONTENT_GUIDE.md) の「音楽（BGM）」「環境音」と、行の `# se:` の項）：
  - 前半：曲・環境音・効果音を、頼まずにフリー素材から選び（[発注マニュアルの1章](ORDERING_MANUAL.md#1-頼むもの頼まないもの)）、作品の題・作者・ライセンス・確認日・URL を確かめる。ライセンスは `CC0 1.0`・`CC BY 3.0`・`CC BY 4.0`・`CC BY-SA 3.0`・`CC BY-SA 4.0`・`own`（自作）のどれか（`src/content/sounds.ts`）。自作でなければ `url` も書く。
  - ファイル：`<旅行編>/public/assets/bgm/<ID>.mp3`・`ambience/<ID>.mp3`・`se/<ID>.mp3`（ID は旅行編の頭文字で始める。例 `gt_jalandhar`）。
  - 一覧：`presentation/music.json`（`sources`・`tracks`・`play`）、`presentation/ambience.json`、`presentation/sounds.json`。`tracks`・`sounds` には `useJa`・`sources`・`fromJa`・任意の `volume`。
  - 後半：`music.json` の `play`（`place`・`arrival` など変えたい鍵と、地点ごとの `places`）、`ambience.json` の `play.places`、行の `# bgm:`・`# ambience:`・`# se:`。乗り物の音は `transportModes` の `se`。
- 探し方：どこを探し何を外すか、サイトの決まりの読み方、音量（LUFS）のそろえ方、聞き比べのページの作り方は [無料の素材の探し方](FREE_ASSETS_GUIDE.md)。探した跡（探した所・語・外した物）は調査の記録に残す。
- 守る決まり：曲で関係の値を知らせない。告白の場面の曲は結果で変えない。環境音は継ぎ目なくくり返せるように切る。
- 確かめ方と終わりの目安：`npm run content:build`（ファイルのない音、一覧にないファイル、出典のない音、ない地点、ほかの旅行編の音で止まる。使わない音は注意）。Debug の「音と演出の見本」で一つずつ鳴らす。「出典・権利の一覧」に出ることを見る。
- インド編では：効果音（#102、台本の59か所）、BGM 14曲（#107。Kevin MacLeod の8曲（CC BY 4.0）と、ほかの作者の CC0 1.0・CC BY 3.0 の曲）、環境音4つ。

### 手順18. 台詞の声

- 目的と前に要るもの：ヒロインの台詞に声を付ける。台詞の確定（手順10の点検と手順10bの改稿、手順16・21で文を変えるなら、その後）の後に頼む。声は1行ごとのファイルなので、文を変えると録り直しになる。
- 流れ：`npm run voice:script -- --journey <旅行編ID>` で台本を作り、渡した台本を `<制作資料>/voice/<渡した日付>/` に置く → 届いた MP3 を `<旅行編>/public/assets/voice/<ID>.mp3` に置き、`npm run voice:tag` で `# voice:` を付ける → 台詞を直したら `npm run voice:changes` で、録り直しの要る行だけを頼む。出典は `manifest.json` の `voiceCredits`。
- 頼む行・一行の長さ・発注のファイル・名前の行・受け取り方：[発注マニュアル](ORDERING_MANUAL.md#3-声を頼む)の3〜4章。確かめ方：`npm run content:build` と、ゲームの設定「台詞の声を出す」で聞く。
- ヒロインの声は、2026-12-08 から音声合成 Irodori-TTS v5-Small で作る（2026-12-09 から、試しに蒸留版の v5-Small-MF）。依頼書には1行ずつ、行の全体の言い方（演技）と、タグと読みのかなを足した文（入力）を書く（[発注マニュアルの 3.5](ORDERING_MANUAL.md#35-ヒロインの声の指示irodori-tts-v5-small)）。
- インド編では：音声合成 Irodori-TTS v4.1-Small でヒロインの声を作った（#101 で26本、#110 で210本、#125・#126 で171本。今はデリーとアーグラの407本）。
- ヒロイン以外の人物の声（2026-11-17 から）：人物ごとに10の特徴を決め、AivisHub か VOICEVOX のモデルを選び、`cast.json` から依頼先ごとの依頼書を作る（[人物の声の作り方](CHARACTER_VOICE_GUIDE.md)）。インド編では 69人・703行の配役と依頼書を 2026-11-17 に作った（`<制作資料>/voice/2026-11-17_cast/`）。

### 手順19. ミニゲーム

- 目的：場面の山場で、選択肢の代わりに短いミニゲームを遊んでもらい、その結果で選択肢を選ぶ。
- 前に要るもの：その場面の初稿（デートなら手順10）。
- 作るもの：選択肢のすぐ前の行に `# minigame: <ゲーム>`（任意で `auto <結果>`・`prefix <語>`・`bg <背景>`・`art.<名前> <絵>`・ゲームの引数）、すぐ後に結果ごとに1つずつ選択肢（`# option:` は結果のID）。ゲームの一覧は Debug の「ミニゲームの見本」にある（[CONTENT_GUIDE の「ミニゲーム」](CONTENT_GUIDE.md#ミニゲーム任意2026-11-13)）。旅行編の絵を使うときは都市（か旅行編）の `photos/minigames/` に置き、`presentation/own-artwork.json` に載せる（絵の頼み方・大きさ・受け取り方は[発注マニュアル](ORDERING_MANUAL.md#5-絵の依頼書)の5〜7章）。
- 手応え：どの瞬間を遊びにするか、到達の基準、試遊とボットでの確かめ方は [ミニゲームの手応えの作り方と確かめ方](MINIGAME_FEEL_GUIDE.md)。
- 守る決まり：場所のファイルの場面ならどこでも書けるが、告白のデートには書かない。結果は遊び方だけで決まり、乱数は使わない。結果の選択肢の支払い・品物は、場面の頭か道の上の条件で保証する。関係値は作者の札だけで動く。
- 確かめ方と終わりの目安：`npm run content:build`（書き方の誤り、結果と選択肢が1つずつ合わない、選べないことがある結果の選択肢、書けない所、おまかせで抜けられない輪で止まる）。Debug の「ミニゲームの見本」の「Debugで開く」でその場面を開き、Debugモードの結果のボタンで各結果の後を読む。
- インド編では：3都市の場面で11本を使っている（例：アーグラのメヘターブ・バーグのデートの最後の一球 `cities/agra/gt_agra_mehtab_bagh.ink`、ジャイプールのラージューの地図の値段 `cities/jaipur/gt_jaipur_jaigarh_fort.ink`）。

### 手順20. オープニングムービー（新しい旅行編だけ）

- 目的：旅の始まりを映像で見せる。
- 前に要るもの：手順8（旅の物語）。台本の完成は待たなくてよい。
- 作るもの：MP4（H.264 と AAC、縦長でよい）を `<旅行編>/public/assets/movies/<接頭辞>_opening.mp4` に置き、`manifest.json` の `openingMovie.videoPath` に配信時のパスを書く。
- 動き：「旅をはじめる」で全画面に流れ、終わる（「スキップ」・Esc）と旅が始まる。セーブに何も残さない。Debug では流さない。
- 守る決まり：映像・音楽の権利を確かめる。ムービーの中の写真・音楽などは、`openingMovie.credits` に1件ずつ書く（何か・作品の名前・作者・ライセンスとそのページ・確かめた日・元の作品のページ・作者が求めるクレジット・ムービーのために変えたところ）。「出典・権利の一覧」の「オープニングムービー」に出る。素材は自作・CC0・パブリックドメイン・CC BY のものを使う（ほかのライセンスは注意が出る）。作り直せるように、元のファイルを `<制作資料>/movies/` に残す。場合A（都市を足す）では作らない。代わりに到着の場面（`# at: arrive <都市ID>` と到着の会話）を作る。
- 確かめ方と終わりの目安：`npm run content:build`（ファイルがないと止まる。CC BY・CC0・パブリックドメインでないライセンス、名前とページの食い違い、`credits` がないことは注意が出る）。E2E は `ops.beginJourney` がムービーを飛ばす。実機で音が出るか見る（ブラウザが音を拒むと消音で流れ、「音を出す」が出る）。
- インド編では：`assets/movies/gt_opening.mp4`（15秒。#108）。写真8枚と音楽1曲を `credits` に書いている。コードで作った動画で、元のファイルと作り直し方は [movies/opening/](../journeys/golden_triangle/authoring/movies/opening/README.md)。
- エジプト編では：`assets/movies/eg_opening.mp4`（15秒。#490 で元を作り、写真がそろってから入れた）。写真7枚と音楽1曲を `credits` に書いている。インド編と同じくコードで作り、今のデザインの決まり（白と灰色、すりガラス）に合わせた。夜のナイルの灯りは写真ではなく計算で描き、全編を立体のカメラで飛ぶ（光の立体のピラミッドと神殿も建つ。4.32MB）。元のファイルは [movies/opening/](../journeys/egypt/authoring/movies/opening/README.md)。
- ミラノ編では：`assets/movies/mi_opening.mp4`（15秒）。写真7枚と音楽1曲を `credits` に書いている。インド・エジプト編と同じくコードで作ったが、地図を使わず、全編を1つの透視図（線がすべて『最後の晩餐』の消失点に集まる広間）として描いた。白と灰色だけで、色は写真の色。元のファイルは [movies/opening/](../journeys/milano/authoring/movies/opening/README.md)。

### 手順21. バランスを調整する

- 目的：予算・運賃・入場料・関係値を、物語を書き終えた後に合わせる。
- 前に要るもの：手順10〜12（シナリオとカタログがそろっている）。
- 作るもの・見るもの：
  - `npm run balance:report -- --journey <旅行編ID> --out <ファイル>`：都市ごとのお金・関係値の出入りの表（先に `npm run content:build`。何も検査しない）。
  - 直す所：`initialBudget`、出来事の `admissionCost`、経路の `cost`、ツアーの `price`、場面の `# money:`・`# on_done: money`。
  - 予算のテスト：いちばん安く回れば本筋を最後まで遊べることを、`journeys/<旅行編ID>/tests/budget.test.ts` で確かめる（インド編の `journeys/golden_triangle/tests/budget.test.ts` を手本に）。
- 数字の出し方（時刻表データと丸め方、運賃の式、資料のない値と期限のある値、予算の案の立て方）は [旅の数字の決め方](NUMBERS_GUIDE.md)。
- 守る決まり：旅のクリアにお金を関わらせず、お金が足りずに旅を続けられなくなる作りにはしない（2026-12-03 のユーザー判断。開始の旅行予算は日本円で10万円ほど）。いちばん安く回れば本筋を最後まで遊べることはテストで守る（[AGENTS.md の第一原則](../AGENTS.md)）。公開中の旅行編で交通費を上げる・経路をなくすときはセーブの版を上げる。
- 確かめ方と終わりの目安：予算のテストが通る。`content:build` の「お金で詰むおそれ」の注意を読み、残すかを決める。
- インド編では：`balance:report` を作り（#123）、予算を₹38,000にした（#124。いちばん安い運賃で全部遊べる額）。

### 手順22. 検査とテスト

- 目的：壊れていないこと、遊べることを確かめる。
- 前に要るもの：ほかの手順。小さな確認は各手順の途中でも行う。
- 作業の途中の確認は、変えた所に直接関わるものだけにする（[AGENTS.md](../AGENTS.md) の「開発の進め方」、[開発時の確認](../docs/10_DEVELOPMENT_CHECKS.md)）。下の表は、都市を公開する前にまとめて使う。
- 確かめ方：

| 確認 | コマンドや方法 | 見ること |
| --- | --- | --- |
| 生成と検査 | `npm run content:build`（`-- --verbose` で注意の一覧） | エラーは直す。注意は読んで残すか決める |
| 1ファイル | `npm run content:inspect -- <ファイル>`（`-- --all` は生成物を書かずに全体） | 形とInkのコンパイル |
| 公開の準備 | `npm run journey:readiness -- --journey <旅行編ID>` | 足りないもの、見本の残り、件数、「特定できず」の交通。見本のままの設定（国コード・座標・通貨と開始資金）は「確かめること」に出る（止めない） |
| 交通 | `npm run journey:transit -- --journey <旅行編ID>` | 判断の数、徒歩の経路がない向き |
| 場面の並び | `npm run journey:readthrough -- --journey <旅行編ID>` | 点検のための読み物 |
| 探索 | `npm run test:walk` | 公開中の全旅行編を種付きで歩く。`manifest.json` の2つ目からの都市は、制作中でも開始地点になる（場合Aでは、新しい都市が `complete` になるまで止まる。コードから読んだもので、動かしてはまだ確かめていない）。その都市をクリアしてエピローグを読み、都市を出られるか |
| 単体テスト | `npm run test:quick`、`journeys/<旅行編ID>/tests/` のテスト | 予算のテストなど |
| 画面 | Debug 起動URL | 320・360・390px |
| 通常の保存と再開 | 通常の操作で遊ぶ（Debug は代わりにならない） | 都市の途中でのセーブ・ロード、前の都市からの移り |

- Debug の使い方：開発サーバーでは `?debug` で場面の確認が開く。公開版では、Debug モードをオンにした端末だけ（入り方は [Debugで確かめる手引き](DEBUG_CHECK_GUIDE.md#12-公開版本番ビルドで)）。Debug の遊びは通常のセーブに触れない。関係の値の変化は Debug モードの間だけ画面に出る。
- 止まるものと注意の分かれ目（第一原則）：止まるのは、進めなくなる・参照先がない・二重に払う／受け取る・保存が食い違うものと、告白を乱数で変えない・出典の印の決まりを破るもの。そのほか（恋愛でしかクリアできない都市、お金で詰むおそれ、決して満たされない条件など）は注意で知らせ、作者が決める（[生成時の検査と報告](../docs/02_TECH_ARCHITECTURE.md#生成時の検査と報告)）。
- CI：PR では本番ビルドだけが動きます。単体テスト・E2E・探索は Actions から手で動かします（[CI](../docs/10_DEVELOPMENT_CHECKS.md#cigithub-actions)）。

### 手順23. 公開する

- 目的：都市を「公開中」にし、サイトに出す。
- 前に要るもの：手順22。
- 作るもの：
  1. `npm run journey:readiness -- --journey <旅行編ID>` で、準備中であること以外の問題がない。
  2. `npm run journey:release -- --check --journey <旅行編ID> --through <都市ID>`（制作ツールの道では `--narrative` も）。
  3. 通ったら同じコマンドを `--apply` で実行する。都市が `complete`、旅行編が `available` になる。`complete` の都市には都市フィナーレが要る。
  4. コミットして PR を出す（PR の CI は本番ビルド）。`main` へ入ると `pages.yml` が GitHub Pages へ公開する。
- 守る決まり：`status` を手で書き換えない。公開後はIDを変えない。料金の出典に有効期限があるものは、公開の前に確かめ直す。
- 確かめ方と終わりの目安：公開版で、新しい旅（場合B）か前の都市からの移り（場合A）を通常の操作で遊べる。
- インド編では：[完成確認と公開](../journeys/golden_triangle/authoring/drafts/RELEASE_GATE.md)の手順で、デリー → アーグラ → ジャイプールの順に反映した。

## 3. 同時に進める

### 依存の図

矢印の先の作業は、元の作業が終わってから始めます。六角形は関門（ここを越えたら次の作業をまとめて始められる所）です。

```mermaid
flowchart TD
  S1["1 都市の骨組み"] --> S2["2 観光地を選ぶ"]
  S1 --> S3["3 移動手段・宿・地点"]
  S2 --> GA{{"関門A 舞台が決まる"}}
  S3 --> GA
  GA --> S4["4 調査と出典"]
  GA --> S5["5 写真と権利"]
  GA --> S7["7 人物の設計"]
  GA --> S13["13 背景・移動画面の絵"]
  GA --> S17a["17前半 曲・音を選ぶ"]
  S5 --> S6["6 都市データの登録"]
  S3 --> S6
  S4 --> S8["8 物語の設計"]
  S7 --> S8
  S6 --> GB{{"関門B 筋と人物が決まり、都市データが通る"}}
  S8 --> GB
  GB --> S9["9 クイズ"]
  GB --> S10["10 シナリオ"]
  S10 --> S10b["10b 編集者の改稿"]
  GB --> S14["14 立ち絵"]
  GB --> S20["20 ムービー（新しい旅行編だけ）"]
  S4 --> S9
  S10 --> S11["11 品物・お金"]
  S9 --> S12["12 登録と取り込み"]
  S11 --> S12
  S12 --> GC{{"関門C 本筋が通しで遊べる"}}
  GC --> S15["15 アルバムの絵"]
  GC --> S16["16 演出の札"]
  GC --> S17b["17後半 BGM・音の割り当て"]
  GC --> S19["19 ミニゲーム"]
  GC --> S21["21 バランス"]
  S16 --> GD{{"関門D 台詞が確定"}}
  S10b --> GD
  S21 --> GD
  GD --> S18["18 台詞の声"]
  S13 --> S22["22 検査とテスト"]
  S14 --> S22
  S15 --> S22
  S17a --> S17b
  S17b --> S22
  S18 --> S22
  S19 --> S22
  S20 --> S22
  S22 --> S23["23 公開"]
```

### 関門と、同時に進める作業

| 関門（ここを越えたら） | 同時に進めてよい作業 | 担当の例 | まだ待つもの |
| --- | --- | --- | --- |
| 始め | 1 都市の骨組み → 2 観光地と 3 移動手段（2と3は並べてよい） | 企画・調べる人 | すべて |
| A 観光地と移動手段が決まる | 4 調査と出典、5 写真と権利、7 人物の設計、13 背景と移動画面の絵（自作の絵）、17前半 曲・音を選ぶ、3 の経路と台帳の仕上げ | 調べる人・書く人・描く人・音の人 | クイズ（調査の後）、都市データの登録（写真の後） |
| B 筋と人物が決まり、都市データが通る（手順6・8） | 9 クイズ、10 シナリオ、14 立ち絵、20 ムービー、13 の会話の背景の登録 | 書く人（クイズと会話は分けてよい）・描く人・映像の人 | 声、バランス |
| C 本筋が通しで遊べる（手順12、`content:build` と `journey:release --check` が通る） | 10b 編集者の改稿、11 の調整、15 アルバムの絵、16 演出の札、17後半 音の割り当て、19 ミニゲーム、21 バランス、22 の画面確認 | 編集者・書く人・描く人・音の人・組む人 | 声（台詞の確定まで） |
| D 台詞が確定する（編集者の改稿と台本の点検が済み、文を変えない） | 18 台詞の声、22 の残り | 声の人・組む人 | 公開 |
| E すべてそろう | 22 公開前の全体確認 → 23 公開 | 組む人 | — |

### 順番を守る所と、その理由

| 先の作業 | 後の作業 | 理由 |
| --- | --- | --- |
| 2 観光地 | 4 調査・5 写真 | 調べる対象と写す場所が決まらないと始められない |
| 4 調査 | 9 クイズの問題・解説 | 確かめた出典のない事実で問題を作らない（AGENTS.md） |
| 5 写真 | 6 都市データ | 画像を先に置く。観察の `region`・クイズの欄の `reveal`・SHA-256 は決まった写真に合わせる |
| 6 都市データ | 10 シナリオの検査 | `# background:`・地点・出来事のIDがないと、Ink が検査を通らない |
| 9 クイズ | 10 クイズのある場面の会話の完成、12 取り込み | クイズの欄はクイズの場面（観光地の場面かフィナーレの場面）に書く。取り込みにはクイズと出典が要る |
| 10 シナリオ | 16 演出の札・15 アルバム・17後半 | 札を付ける行がまだない |
| 10 シナリオ | 10b 編集者の改稿 | 編集者は書き上がった稿を読む。書く人に書きながら直させると、面白さを考える力が削られる |
| 10〜12 | 21 バランス | 出入りの表は、書いた場面と札から作る |
| 台本の点検・10b 改稿・21 | 18 声 | 声は1行ごとのファイル。文を変えると録り直しになる |
| 22 | 23 公開 | 公開は確認の後 |

## 4. インド編はこの順に作った

Git の履歴（`git log origin/main`）から、ゴールデントライアングル編を作った順を拾いました。番号は PR です。

1. 旅行編の土台と調査の統合（`c816d25`・`a603693`）、3都市の地点と交通の下地（`cbde27a`）、都市データを都市ごとに編集する仕組み（`3523b88`）。
2. 脚本とクイズを登録して遊べるようにした（`23885b4`）。物語とデートを書き直した（`8676726`）。脚本・クイズを「言わなかった言葉」へ全面改稿した（#13）。
3. 交通を「徒歩＋オートリキシャ＋地下鉄」に切り替えた（#22、セーブ v15）。
4. ファテープル・シークリーの日帰りツアー（#41・#46）。
5. 観光地41か所に紹介文と出典（#50）。画像のなかった所に写真（#54）。移動画面の背景の自作の絵（#57）。観察をなくした（#61）。
6. 台詞の「」を外し、名前で話す人の名札（#80）。人物の絵の登録（#82・#83）、本人に言わせる直し（#84・#85）、名乗りのカットイン（#87）、登場人物67人の立ち絵（#88〜#90）、絵の大きさ `figureScale`（#103・#104）。
7. アルバムの絵25枚（#99）、台詞の見せ方の札とその国の言葉（#100）。
8. 台詞の声（#101）、効果音（#102）、BGM（#107）、オープニングムービー（#108）、声の追加（#110）。
9. 品物の札・天気・揺れ・夜の色（#114）、バトルを場所のファイルへ移した（#116）。
10. お金・AP・関係値の表 `balance:report`（#123）、予算を₹38,000に（#124）。
11. 編集者の改稿を2回：初めて遊ぶ人に分かるように（#132）、行動・物・札で伝え、ト書きの過不足を直す（#136）。この2回から[シナリオ改稿のポイント](SCENARIO_EDITING_GUIDE.md)を作った。

この順は「調査 → 都市データ → 脚本とクイズ → 写真と絵 → 演出 → 声 → 音 → ムービー → バランス」です。2つ目からの都市では、この手引きの関門ごとに、調査・絵・音を早めに同時に始めると待ち時間が減ります。

## 5. まだ仕組みがないこと

作業の途中で困りやすい所です。今は手作業で補います。

- 都市ごとに乗り物を変える仕組み：乗り物は旅行編で徒歩のほかに2つまで。今の2つと違う乗り物が名物の都市は、同じ旅行編に足せない。演出の絵（`kind`）に船などはない。
- 行き来と次の都市への出発を両方持つ都市：行き来できる都市（`roundTripCityId`、[都市の追加手順](FUTURE_CITIES.md#行き来できる都市2026-11-29)）の2つの都市には、`nextCityId` を書けない。
- 観察のない都市の `journey:scaffold`：本筋の観光地ごとに観察ポイントが要る。観察を入れない都市は、見本の編から手で写す。
- 推理クイズB・Cの雛形を作るツール：`journey:scaffold` は作らない。見本の編（朝市・図書室）やミラノ編から手で写す。
- 実在の人の声の同意の記録の置き場所：決まっていない。
- その都市だけのミニゲーム：今ある25本（インド編のクリケットの打席・ゴルガッパ・かくれんぼ・ローティーなど11本と、エジプト編のランタンの模様など14本。仕組みは `cue_tap`・`rhythm_tap`・`search`・`shape_drag`・`step_pick` の5つ）は、どれもインド編かエジプト編の場面のために作ったもの。新しい都市に合うゲームがなければ、ゲームを1本足す（[13 ミニゲームの仕組み](../docs/13_MINIGAMES.md)の7章）。

## 6. 1枚のチェックリスト

公開の前に、上から順に確かめます。

### 企画

- [ ] 都市ID・日本語名・旅の順・テーマ・接頭辞を決めた（見本の名前を使っていない）
- [ ] 場合A：乗り物は旅行編の宣言の中から選んだ。その都市の件数（`cities` の行か `cityPlan`）を決め、守れる
- [ ] 本筋・フィナーレは実在する著名な観光地。推理クイズの置き場所は物語に合い、BとCは主舞台が重ならない
- [ ] デート・時点の会話は名所を明示し、その場所ならではの体験にした
- [ ] 宿・営業時間・休みの曜日・入場料（2人分）を調べた

### 調査とデータ

- [ ] 事実・解釈・伝説・推定を `claimType` で分け、どの出典も実際に開いて確かめた（捏造しない）
- [ ] 会話・ツアーの語りは `scenes/catalog.json` に出典があるか、`# sources: none`
- [ ] 写真の権利（写真家と被写体）を確かめ、WebP にした（`images:optimize`）
- [ ] 都市のデータファイルを書いた（`content:inspect`・`content:build` が通る）。前の都市の `nextCityId` を書いた（場合A）
- [ ] 交通判断台帳に「特定できず」がない（`journey:transit`）。借りなくてもどこへでも行けて宿に帰れる

### 脚本とクイズ

- [ ] キャラクターバイブルを読んでからヒロインの台詞を書いた
- [ ] 書いた人とは別の編集者が改稿し、直しに関わっていない人が読み直した（[シナリオ改稿のポイント](SCENARIO_EDITING_GUIDE.md)）
- [ ] クイズの相手と出会う人に、生活・目的・弱さがある。全員を論破する定型にしていない
- [ ] 通常のクイズは3問、フィナーレは5問。正解は1つで、正解の位置が偏っていない
- [ ] 全問に出典がある（クイズは日本語だけ。英語版のある旅行編では、英語の台本のクイズの欄も訳した）
- [ ] 名前は `{player_name}`・`{heroine_name}`・`{player_address}`。台詞は「」で囲まない
- [ ] 画面の文は「クイズ」「推理クイズ」「相手」。勝ち負けの言葉がない
- [ ] 関係の値を見せない。告白は乱数で決まらない（告白のデートに `# profile:` がない）
- [ ] 品物は所属都市で入手・使用できる。持ち歩く品物だけ品物の欄に `carry: journey`
- [ ] `journey:readiness` で、この都市の問題がない

### 絵と音

頼むときと届いたときの細かい確かめは、[発注マニュアルのチェックリスト](ORDERING_MANUAL.md#8-チェックリスト)にあります。

- [ ] 背景・街歩きの背景・品物のアイコンを登録した。自作の絵は `own-artwork.json` にある
- [ ] 立ち絵を登録し、配信は軽い版にし（`images:optimize`）、`?character-preview` で大きさ（`figureScale`）と縁を見た
- [ ] アルバムの絵は 3:2 で、`# photo:` が指している
- [ ] BGM・環境音・効果音の出典（作者・ライセンス・確認日）を書いた
- [ ] 声は台詞の確定の後に作った。名前のある行に声がない。`voiceCredits` を書いた。`voice:changes` に録り直しの要る行がない
- [ ] 場合B：タイトルの絵とオープニングムービーの権利を確かめた。ムービーの中の素材を `openingMovie.credits` に書いた

### 調整と確認

- [ ] `balance:report` を見て、予算・運賃を決めた
- [ ] いちばん安く回れば本筋を最後まで遊べることを、`journeys/<旅行編ID>/tests/` のテストで確かめた
- [ ] `npm run content:build` が通り、注意を読んだ
- [ ] 公開の状態にした後、`npm run test:walk` で新しい都市をクリアし、エピローグを読み、都市を出られる
- [ ] 320・360・390px の画面で見た。通常の操作でセーブ・ロードした

### 公開

- [ ] `journey:release -- --check`、続けて `--apply`（`status` を手で変えていない）
- [ ] PR の本番ビルドが通り、`main` に入って公開された
