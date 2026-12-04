# エジプト編 都市データの報告（2026-11-29）

都市データの担当の記録です。`journeys/egypt/content/` の見本の街（時計塔・朝市・図書室）を、カイロ・ギザとルクソールの実在の地点・写真・交通・出典に置き換えました。台詞・クイズの本文は書いていません（`content:build` を通すための仮の knot・仮のクイズだけを置きました。下の「仮のもの」）。

## 作ったもの

| ファイル | 中身 |
| --- | --- |
| `manifest.json` | 通貨 EGP（記号 `E£`、単位「エジプト・ポンド」）、都市 `cairo`（本筋7・デート6）と `luxor`（本筋2・デート3）、乗り物 タクシー `taxi`（car）と地下鉄 `metro`（rail）。貸し自転車は外した。`initialBudget` 60,000、`startWeekday` 0、`initialState`・`economyLevels` はインド編と同じ、`cityTransition: "manual"`、`farePartySize: 2`、`intercityModes: ["train"]` |
| `cities/cairo.json`・`cities/luxor.json` | `countryCode: "EG"`、`themeJa`、`productionStatus: "prototype"`。カイロに `roundTripCityId: "luxor"`。`nextCityId` は書いていない。予定の観光地はカイロ本筋7＋推理クイズの2地点（`cairo_ibn_tulun`・`cairo_egyptian_museum`）、ルクソール本筋2 |
| `travel/cairo.json` | 地点19（宿・本筋7・フィナーレ・デート6・推理クイズの場所2・ツアーだけの地点2（`cairo_dahshur`・`cairo_memphis`、`"access": "tour"`））、経路361、地図の出来事14 |
| `travel/luxor.json` | 地点7（宿・本筋2・フィナーレ・デート3）、経路85、地図の出来事6 |
| `travel/<都市>-settings.json` | 宿 `cairo_hotel`・`luxor_hotel`（どちらも架空）、宿泊費0、`retryMinutes` 15、開始資金 60,000 |
| `travel/<都市>-transit.json` | 交通判断台帳。カイロ 544件（タクシー 使う258・使わない14／地下鉄 使う18・使わない12・走っていない242）、ルクソール 84件（タクシー 使う40・使わない2／地下鉄 走っていない42）。「特定できず」0 |
| `tourism/catalog.json` | 写真24枚（WebP、出典・ライセンス・加工）、観光地9（本筋）、観察ポイント27（本筋の観光地に3つずつ、写真の中の `region` つき） |
| `romance/presentation.json` | 背景26（全地点。宿2つは写真なしの `neutral`） |
| `romance/date_destinations.json` | デートの行き先9と小話（`facts`） |
| `journeys/egypt/authoring/drafts/observation-cards.json` | 観察資料（画像のパスと SHA-256、出典の確認、観察ポイント27）。`journey:scaffold -- --requirements` が通る |
| `progression/journey.json`・`battles/catalog.json`・`romance/date_catalog.json` | 本筋9・フィナーレ2のエピソードとクイズ、通常デート9の登録（ID・住所は `journey:scaffold` の決まりのとおり。題は物語の設計の題。紹介文は「（仮）」） |
| `quizzes/`・`learning/` | 仮のクイズ11本（3問×9、5問×2）、その和訳・単語 |
| `stories/places/eg_<地点>.ink` | 仮の knot（観光案内・クイズの会話・フィナーレ・デート・エピローグ）。どれも「（仮）」の1行 |

見本の Ink・クイズ・道中交流・図鑑・その国の言葉・人物・アルバムの絵・見本の画像・`progression/story.json` は消した（削除はメインの会話のコミット 4895838 に入った）。`CHECKLIST.md`（`journey:new` が置いた見本の置き換え表）は直していない。もう見本の項目は残っていないので、消してよい。

## 決めた値と根拠

### 開始資金 EGP 60,000（仮）

- 全部の地図の出来事の入場料（2人分）：21,520（カイロ本筋＋フィナーレ 9,200、カイロのデート 4,740、ルクソール本筋＋フィナーレ 3,700、ルクソールのデート 3,880）。
- 出来事ごとに宿から往復し、いちばん安い経路（徒歩・地下鉄・タクシー）を使ったときの移動：2,990。
- 寝台列車の往復（standard、2人で1室の2人分 $220 を 2026-11-15 の銀行の売りの値 EGP 53.84/$ で換算して 11,845、往復 23,690。交通の調査 B3）。
- 合計 48,200。品物・服・ツタンカーメン王墓（2人 1,400）などの場面の中の支払いのために余裕を足して 60,000。
- いちばんきびしい予算（80%、48,000）でも、本筋だけ（入場料 12,900＋移動＋寝台列車の往復 23,690 ≒ 38,600）を払える。物語の設計の「夜行の座席の往復 16,160」ならさらに余る。
- `balance:report` とテスト（`journeys/egypt/tests/`）はまだ。シナリオの支払いが決まってから確かめる。

### 入場料（地図の出来事の `admissionCost`、2人分）

| 出来事 | 値 | 根拠 |
| --- | --- | --- |
| スフィンクス `eg_cairo_main_great_sphinx` | 1,400 | ギザ台地の券 700×2（スフィンクスは台地の券で見る） |
| 大エジプト博物館 | 3,660 | 1,830×2（2026-11-01 からの値） |
| サッカラ | 1,200 | 600×2（中の券は含めない） |
| シタデル | 1,100 | 550×2 |
| イスラーム地区 | 440 | スルタン・ハサンとリファーイー 220×2（アズハルは0の仮） |
| ハーン・ハリーリ・コプト地区・ムイッズ通り・メムノン | 0 | 券がない／記載なし（ムイッズ通りの建物の券とメムノンは未確認） |
| ギザのフィナーレ | 1,400 | ギザ台地の券（ピラミッドの中は含めない） |
| ファルーカ／アズハル公園／カイロタワー | 500／200／700 | ゲーム用の仮（`hypothesis`。カイロの調査の仮の値） |
| 国立エジプト文明博物館 | 1,100 | 550×2 |
| 音と光のショー | 2,240 | 大人 $20 を約56ポンドで換算した仮（物語の設計と同じ） |
| カルナック／王家の谷／ルクソール神殿 | 1,200／1,500／1,000 | 観光・考古省の値×2（ツタンカーメン王墓は含めない） |
| ハトシェプスト女王葬祭殿 | 880 | 440×2 |
| 熱気球 | 3,000 | 仮（Wikivoyage の LE 950〜1,900 が1人分か未確認。物語の設計と同じ） |

### 営業時間（`openingWindows`、着いてよい時刻）

公式の最終入場があればそれ、なければ閉まる1時間前を最後の到着にした（ゲーム用の推定。出典に書いた）。ギザ・スフィンクス・サッカラ 8:00〜16:00、大エジプト博物館 9:00〜17:00、シタデル・スルタン・ハサン・コプト地区・エジプト考古学博物館・文明博物館・イブン・トゥールーン 9:00〜16:00、カルナック・王家の谷・ハトシェプスト 6:00〜16:00、ルクソール神殿 7:00〜19:00、音と光のショー 18:00〜20:00（仮）。ハーン・ハリーリ・ファルーカ・アズハル公園・カイロタワー・ムイッズ通り・メムノン・熱気球は時間を置いていない。休みの曜日（`closedWeekdays`）は、どの公式のページにも定休日の記載がないので置いていない。

### 座標

Wikipedia の記事の座標か OpenStreetMap の地物の点（どちらも「ゲーム用の代表点」として `hypothesis`）。宿2つは架空の点（カイロはタハリール広場の西の川岸近く 30.0447, 31.2318、ルクソールは調査の仮の点 25.7035, 32.6400）。ファルーカの乗り場はフォーシーズンズ・ホテル（ガーデン・シティ）の OSM の点、音と光のショーはスフィンクスの東の広場に置いた仮の点（公式の住所 Abu Alhol Square から推した）。

### 経路の作り方（どれも `estimation: "game_model"`）

- 道の距離は FOSSGIS の OSRM（routed-foot・routed-car、2026-11-29 に計算）。
- 徒歩：歩く道の距離÷分速75m（切り上げ）。カイロは3.5km以下、ルクソールは7.5km以下の組だけ置いた（ルクソールの東岸⇄西岸は国営の渡しを含む）。
- タクシー：徒歩が15分を超える組か、徒歩のない組。料金は EGP 30＋1kmあたり EGP 10（10単位で切り上げ、1台分）。時間は5分＋カイロは最初の10kmを時速20km・その先を時速40km、ルクソールは時速30km（5分単位で切り上げ）。交通の調査 B5 の式。
- 地下鉄（カイロだけ）：宿・エジプト考古学博物館（サダト）とコプト地区（マール・ギルギス）・ハーン・ハリーリ・ムイッズ通り（バーブ・エッ＝シャアリーヤ）の組、コプト地区とハーン・ハリーリ・ムイッズ通り、イブン・トゥールーン（サイイダ・ゼイナブ）とコプト地区。運賃は9駅までの EGP 10×2、時間は駅まで歩く＋10分＋1駅2分＋乗り換え5分＋駅から歩く（5分単位）。乗り換えは `transferNote` に書いた。
- ギザ・大エジプト博物館・サッカラは地下鉄の駅がない（4号線は工事中）ので `not_applicable`。

### 写真

研究の `photos.json` から選び、Commons の API（2026-11-29）で作者・ライセンス・ライセンスのURL・大きさを取り直した値だけを書いた。1920px の縮小版を落とし、`images:optimize` で WebP にした（観察のある9枚は同じ大きさ、ほかは1600px の枠）。研究の第一候補から替えたもの：

- スフィンクス：横から撮った写真（Hamerani）では顔が小さいので、顔とカフラー王のピラミッドが写る `File:The Sphinx and Pyramid of Khafre.jpg`（kallerna）にした。夢の碑文の石板はこの写真に写っていない。
- コプト地区：第一候補 `Hanging Church, Old Cairo, Egypt3.jpg` は中庭の現代のモザイク画で（作り手の権利の確認が要る）、鐘楼の正面と階段が写る `File:By ovedc - Hanging Church (Cairo) - 01.jpg`（Ovedc）にした。手前に人の顔が小さく写る。
- シタデル：第一候補のまま（時計塔が写る）。手前に人の後ろ姿が大きく写る。
- ハーン・ハリーリ：第一候補のまま。暗い屋根付きの路地。奥の看板は宿（Hotel El Hussein）の看板なので、観察には使っていない。

## 観察ポイント（27）

写真の中で指せる物と、その事実。出典は Wikipedia・観光・考古省・Wikivoyage（調査の出典と、この作業で開いた Wikipedia の元の文）。ID は `eg_obs_<観光地>_<物>`。

- スフィンクス：欠けた鼻（`nose`）・削れた首と胴（`erosion`）・カフラー王の頂上の化粧石（`khafre_casing`）
- 大エジプト博物館：三角の屋根（`triangle`）・透ける石の壁（`alabaster`）・入口の屋根（`entrance`）
- サッカラ：六つの段（`six_steps`）・むき出しの石積み（`limestone`）・修復の足場（`scaffold`）
- シタデル：時計塔（`clock`）・ミナレット（`minarets`）・ドーム（`dome`）
- イスラーム地区：高い方のミナレット（`minaret`）・霊廟のドーム（`dome`）・屋上の縁（`roofline`）
- ハーン・ハリーリ：店先の飾り（`shops`）・屋根のある路地（`roof`）・路地の奥（`alley`）
- コプト地区：二つの鐘楼（`bell_towers`）・入口の階段（`stairs`）・高い所の教会（`raised_church`）
- カルナック：羊の頭のスフィンクス（`rams`）・未完成の塔門（`pylon`）・門の奥の道（`axis`）
- 王家の谷：谷の底の墓の入口（`tombs`）・人里離れた崖（`cliffs`）・谷の入口（`entrance`）

## `content:build` の結果

通る（2026-11-29）。注意は2件：ツアーだけの地点 `cairo_dahshur`・`cairo_memphis` を開くツアーがまだない（ツアーはシナリオの担当が書く）。`npx tsc --noEmit -p .` も通る。`journey:transit` は「特定できず」0。徒歩のない向きはカイロ206・ルクソール4（遠い組。タクシーか地下鉄で行ける）。

## 仮のもの（後で差し替える）

- **クイズ**（`quizzes/*.json`）：どれも「この国は」「この町を流れる川は」「ここのお金は」（フィナーレは「多くの人が話す言葉は」「ナイルはどちらへ流れる」も）の同じ仮の問い。事実と出典は本物だが、観光地の小話ではない。`hintJa`・解説に「（仮）」。問題IDは `eg_<都市>_<観光地>_q1`〜`q3`、フィナーレは `eg_<都市>_finale_q1`〜`q5`。差し替えるとき、和訳（`learning/translations.json`）と単語（`learning/word-meanings.json`）も直す。
- **Ink**（`stories/places/`）：どの knot も「（仮）」の1行と、クイズの呼び出し（`-> quiz(n) ->`）、デートの2回×3択（`# profile:`）だけ。デートの開く条件は Ink の頭の `# when: episodes <都市> >= 1` だけ（物語の設計の `time night` などは未）。
- **カタログの文**：エピソード・クイズ・デートの紹介文と相手の肩書・紹介は「（仮）」。題は物語の設計の題。相手の名前は設計 4章の名前。

## 残ったこと

- 推理クイズ B（`cairo_egyptian_museum`）・C（`cairo_ibn_tulun`）は、地点・背景・写真・予定の観光地だけ。観光地・クイズ・地図の出来事（`storyBattles`）は登録していない（矛盾追及・証拠連結の資料と Ink の形が要るので、クイズの担当の `special-notes.md` と合わせて登録する）。
- 告白のデート `eg_cairo_date_confession`・彼女の返事 `eg_cairo_date_answer`（特別なデート）は登録していない。
- ダハシュール・メンフィスのツアー（`tours/`）はない（シナリオの担当）。
- 物語の設計の観察の候補のうち、写真に写らないもの（夢の碑文の石板 `eg_obs_cairo_sphinx_stele`、GEM のラムセス2世、アズハルの床屋の門、ガウリー門、コプトの舟の天井、カルナックのスカラベ、王家の谷の峰）は観察ポイントにしていない。設計の手がかりの名前のうち、合うのは `eg_obs_cairo_citadel_clock` だけ。`eg_obs_cairo_sphinx_stele`・`eg_obs_cairo_gem_ramesses`・`eg_obs_cairo_islamic_barbers_gate`・`eg_obs_cairo_khan_ghuri_gate`・`eg_obs_cairo_coptic_ceiling`・`eg_obs_luxor_karnak_scarab`・`eg_obs_luxor_valley_peak`・`eg_obs_cairo_giza_khafre_casing` はない（カフラー王の化粧石は、スフィンクスの写真の `eg_obs_cairo_great_sphinx_khafre_casing`）。使うなら、その物が写る写真を探して観光地の写真を替えるか、場面の側の手がかりにする。
- 出典の URL のうち3つは、調査に記事の住所がなく、サイトの入口の住所にした（大エジプト博物館の値上げの Egyptian Streets の記事 `https://egyptianstreets.com`、観光・考古省の券の窓口 `https://egymonuments.com`、2024-11 の値段表 `https://mota.gov.eg`）。公開の前に記事の住所に直す。
- 熱気球は夜明けの乗り物だが、ゲームの一日は 9:00 から。地図の出来事に時間の制限は置いていない（物語の設計のとおり、前の夜に宿で始める形にするならシナリオの担当が条件を書く）。
- 地図の出来事の `contentStatus: "pending_content"` は外した（仮の場面を置いたので）。

## 他の担当へ

- **共通のコード（メインの会話へ）**：カイロのフィナーレの地図に出る条件に `{ "cityCompleted": "luxor" }`（設計 8章）を書くと、`content:build` が「No way to clear city cairo: the map condition of the finale eg_cairo_finale can never be met」で止まる。`scripts/progression-check.ts` の `fact()` が、ほかの都市の事実を「旅行編で前の順の都市」のときだけ真になりうると見るため（ルクソールはカイロの後）。行き来の相手の都市（`roundTripCityId`）も真になりうると見るよう直す必要がある。今は `when` から `cityCompleted: luxor` を外し、`{ "all": [{ "episodeCompleted": "eg_cairo_main_great_sphinx" }, { "episodesCompleted": { "city": "cairo", "atLeast": 4 } }] }` で登録した。直ったら `progression/journey.json` に戻す。
- **シナリオの担当**：場所のファイルは `stories/places/eg_<地点ID>.ink`（例 `eg_cairo_great_sphinx.ink`）。knot の名前は `eg_<地点>_guide`・`<出来事ID>_battle`（例 `eg_cairo_main_great_sphinx_battle`）・`eg_<都市>_finale_battle`・デートは出来事ID（例 `eg_cairo_date_tower`）・エピローグは `eg_<都市>_epilogue`（宿のファイル）。背景は `eg_bg_<地点ID>`。仮の knot は消して書き直してよい。人物・フラグの `progression/story.json` はない（見本のものを消した）。
- **クイズの担当**：観察ポイントの `relatedQuestionIds` は空。問題が観察を使うなら `tourism/catalog.json` に問題IDを書く。答えの後の写真の種明かし（`revealRegion`）は、上の観察の写真の中で指せる。
