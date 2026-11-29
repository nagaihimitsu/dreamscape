# エジプト編（egypt）の置き換えチェックリスト

この旅行編は `npm run journey:new` が見本の編（`authoring/templates/sample_trip/`）を複製して作りました。ID・旅行編名・都市名のほかは、見本の架空の街の内容のままです。下の項目を、実在する観光地・実際に確認した出典・権利を確認した画像・新しい文章に置き換えてから公開してください。このファイルはゲームに読み込まれません（`.md`）。置き換えが終わったら消してかまいません。

- 旅行編ID `egypt`、都市ID `cairo`（カイロ・ギザ）、IDの接頭辞 `eg_`（`manifest.json` の `authoring.eventPrefix`）、並び順 `order: 50`
- 状態：準備中（`manifest.json` の `status: "preparing"`、都市の `productionStatus: "prototype"`）。画像はすべて仮の扱い（`tourism/catalog.json` の `isPlaceholder: true`）です。
- 見本の出典（`https://example.com/…`）、見本と同じ画像、見本の文章が残っているうちは、`npm run journey:readiness -- --journey egypt` が「見本の…が残っています」と一覧し、`npm run journey:release` は公開を止めます。

## 全体で置き換えるもの

- [ ] 舞台：実在する著名な観光地にする（`AGENTS.md` の「観光と学習」）。地点・観光地・デートの行き先の名前（`nameJa`・`nameEn`。見本は「見本の…」「Mihon …」）、座標（見本は海上の 0,0 付近）、徒歩時間とその出典。
- [ ] 出典：すべての `sources` と画像の `sourceUrl` を、実際に確認した資料の発行者・題名・URL・確認日に置き換え、`claimType` で事実・解釈・仮説・伝説を区別し、`claimJa` に資料が支える主張を書く。見本の「見本用の架空の…」は残さない。
- [ ] 画像：`public/assets/tourism/egypt/` の見本の画像を、権利を確認した画像に差し替える。`tourism/catalog.json` の幅・高さ・説明・ライセンス・クレジット・加工内容を直し、`isPlaceholder` を `false` にする。観察の `region` と、クイズの問いの `revealRegion`（答えの後の写真の種明かし）の範囲も新しい写真に合わせる。JPEG・PNG の写真は `npm run images:optimize -- --journey egypt --write` で WebP にする。品物のアイコンやタイトルの絵など、Dreamscape のために作った絵は `presentation/own-artwork.json` に配信時のパスを登録する（出典のない画像があると `npm run content:build` が止まる）。アルバムの絵（`public/assets/album/` の見本の絵）は、自分で描いた絵に差し替える（ファイル名がID。登録も出典も要らない）。
- [ ] 文章：観光案内・対決・デート・都市フィナーレ・エピローグ（含めた場合は特殊戦・道中交流）の会話と、カタログの表示文、クイズと和訳を書き直す。ヒロインの台詞・デートは `docs/09_HEROINE_CHARACTER_BIBLE.md` を読んでから書く。各Inkの冒頭の `//` コメントは書き方の規則なので残してよい。
- [ ] 英単語：`learning/word-meanings.json` を新しい英文に合わせる（共通の辞書 `content/learning/word-meanings.json` にない語だけを置く。どの英文も使わない語は `npm run content:build -- --verbose` で一覧できる）。
- [ ] 街歩きの背景（任意）：`cities/cairo.json` の `backdropAssetId` に登録済みの観光写真のID。なければ無地で表示（複製した直後は見本の時計塔の画像のIDで、仮の画像のあいだは無地で表示）。作者が描いた絵にするなら、`backdropAssetId` を消し、`public/assets/` に置いて `presentation/own-artwork.json` に登録した絵のパスを `backdropImagePath` に書く。
- [ ] 旅行編と都市の設定：`manifest.json` の通貨・開始資金・`cityPlan`、都市の国コード `countryCode`（見本は `XX`）と `themeJa`、`travel/cairo-settings.json` の宿泊費・メモ。見本のままの国コード・座標・通貨と開始資金は、`journey:readiness` が「確かめること」に出す（公開は止めない）。

## ファイル

- [ ] `battles/catalog.json` — 通常戦（3問）と都市フィナーレ（5問）。会話はどちらもInkの1本の流れ（段階5）に書く
- [ ] `cities/cairo.json` — 都市。制作の状態 `productionStatus`（見本は `"complete"`）、予定の観光地
- [ ] `encounters/catalog.json` — 任意の部分「道中交流・会話と品物（場所のファイルの差し込み）」
- [ ] `glossary/terms.json` — 任意の部分「旅の図鑑」
- [ ] `learning/local-words.json` — 任意の部分「その国の言葉」
- [ ] `learning/translations.json` — 全問題の和訳（原文の写しと照合される）
- [ ] `learning/word-meanings.json` — 共通の辞書（`content/learning/word-meanings.json`）にない英単語だけ
- [ ] `manifest.json` — 旅行編の登録。ID・並び順・状態・都市・通貨・開始資金・`cityPlan`・`authoring.eventPrefix`
- [ ] `presentation/characters.json` — 任意の部分「道中交流・会話と品物（場所のファイルの差し込み）」
- [ ] `presentation/own-artwork.json` — 任意の部分「道中交流・会話と品物（場所のファイルの差し込み）」
- [ ] `progression/journey.json` — 観光エピソードと都市フィナーレ（エピローグつき）
- [ ] `progression/story.json` — 話し手の人物（通常戦の名乗る前の「青年」と、フィナーレの最後のトーマの `# speaker:`）。任意の部分「道中交流・会話と品物」のフラグ・人物・名前付きの条件もここに宣言する
- [ ] `public/assets/album/eg_album_clock_tower.webp` — 時計塔のアルバムの絵（デートの最後の行の写真の札 `# photo:` と、エピローグの `# recall:`。ファイル名がID）
- [ ] `public/assets/album/eg_album_library.webp` — 任意の部分「特殊戦C（証拠連結）」
- [ ] `public/assets/album/eg_album_market.webp` — 任意の部分「特殊戦B（矛盾追及）」
- [ ] `public/assets/characters/eg_cairo_lili/neutral.webp` — 任意の部分「道中交流・会話と品物（場所のファイルの差し込み）」
- [ ] `public/assets/tourism/egypt/cairo_clock_tower.png` — 時計塔の自作画像（観察・背景）
- [ ] `public/assets/tourism/egypt/cairo_library.png` — 任意の部分「特殊戦C（証拠連結）」
- [ ] `public/assets/tourism/egypt/cairo_market.png` — 任意の部分「特殊戦B（矛盾追及）」
- [ ] `public/assets/tourism/egypt/cairo_sanji_pan.png` — 任意の部分「旅の図鑑」
- [ ] `quizzes/eg_cairo_finale_quiz.json` — 都市フィナーレの英語3択5問
- [ ] `quizzes/eg_cairo_main_clock_tower_quiz.json` — 通常戦の英語3択3問
- [ ] `quizzes/eg_cairo_special_b_coach_quiz.json` — 任意の部分「会話の手がかりと時点の推理クイズ」
- [ ] `quizzes/eg_cairo_special_b_market_quiz.json` — 任意の部分「特殊戦B（矛盾追及）」
- [ ] `quizzes/eg_cairo_special_c_library_quiz.json` — 任意の部分「特殊戦C（証拠連結）」
- [ ] `romance/date_catalog.json` — 通常デート1件（2回の3択。Inkの場所のファイルの knot を住所で指す）
- [ ] `romance/date_destinations.json` — デートの行き先（時計塔の広場）と小話
- [ ] `romance/presentation.json` — 背景（宿は画像なしの `neutral`、時計塔は画像つき）
- [ ] `stories/places/eg_cairo_city_end.ink` — 任意の部分「ほかの時点の場面と都市の終わり（段階4）」
- [ ] `stories/places/eg_cairo_clock_tower.ink` — 時計塔の場所のファイル：観光案内・通常戦の会話（1本の流れ。段階5）・都市フィナーレの会話（会場が時計塔なので、ここに書く）・通常デートの会話と、時計塔で起きる差し込みの場面（任意の部分）
- [ ] `stories/places/eg_cairo_coach_stop.ink` — 任意の部分「会話の手がかりと時点の推理クイズ」
- [ ] `stories/places/eg_cairo_hotel.ink` — 宿の場所のファイル：都市エピローグ（到着の会話を書くときも、宿の場所のファイルに書く）
- [ ] `stories/places/eg_cairo_library.ink` — 任意の部分「特殊戦C（証拠連結）」
- [ ] `stories/places/eg_cairo_market.ink` — 任意の部分「特殊戦B（矛盾追及）」
- [ ] `stories/posts/cairo.ink` — 任意の部分「SNS（旅の記録の「SNS」）」
- [ ] `tourism/catalog.json` — 画像台帳・観光地・観察ポイント（hotspot）
- [ ] `travel/cairo-settings.json` — 宿の地点・宿泊費・再挑戦の間隔
- [ ] `travel/cairo-transit.json` — 任意の部分「乗り物（貸し自転車）」
- [ ] `travel/cairo.json` — 地点（宿・時計塔）、全地点間の経路、地図のイベント、夜の画面の彼女の一言と、時計塔の写真札を選んだときの彼女のひと言（どちらも任意の項目）

任意の部分（特殊戦B・特殊戦C・道中交流と品物・ほかの時点の場面・貸し自転車・その国の言葉・旅の図鑑）は `--with-optional` を付けたときだけ複製されます。仕組みと外し方は見本の `authoring/templates/sample_trip/README.md` の「任意の部分」にあります。

## 次の手順

1. `npm run content:build` で検証する。`npm run dev` のタイトル画面には「準備中」として並ぶ。
2. `npm run journey:readiness -- --journey egypt` で、残っている見本の内容と未完成の項目を確かめる。
3. 上の項目を置き換える。地点・交通・背景などの都市データは `authoring/CITY_BUNDLES.md` の `city:bundle` で編集できる。観光地やデートの登録を生成する `journey:scaffold`（`authoring/JOURNEY_AUTHORING.md`）は、観察資料 `authoring/journeys/egypt/drafts/observation-cards.json`（まだない）に仮でない JPEG または WebP の観光画像ごとの記録と出典を確かめた観察ポイントを置いてから使う。乗り物（徒歩のほかに2つまで）は `manifest.json` の `transportModes` に宣言し、都市ごとの交通判断台帳 `travel/<都市ID>-transit.json` を置く。交通の判断を数える `journey:transit` はそれから使う（乗り物を宣言しないうちは徒歩だけで、台帳は要らない）。
4. `npm run content:build` と `npm run journey:readiness -- --journey egypt` を繰り返し、準備中であること（「旅行編は準備中です。」）以外の問題がなくなったら `npm run journey:release -- --check --journey egypt`、続けて `--apply` で公開の状態にする。
