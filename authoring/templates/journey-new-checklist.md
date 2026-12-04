# {{nameJa}}（{{journeyId}}）の置き換えチェックリスト

この旅行編は `npm run journey:new` が見本の編（`authoring/templates/sample_trip/`）を複製して作りました。ID・旅行編名・都市名のほかは、見本の架空の街の内容のままです。下の項目を、実在する観光地・実際に確認した出典・権利を確認した画像・新しい文章に置き換えてから公開してください。このファイルはゲームに読み込まれません（`.md`）。置き換えが終わったら消してかまいません。

- 旅行編ID `{{journeyId}}`、都市ID `{{cityId}}`（{{cityNameJa}}）、IDの接頭辞 `{{prefix}}_`（`manifest.json` の `authoring.eventPrefix`）、並び順 `order: {{order}}`
- 状態：準備中（`manifest.json` の `status: "preparing"`、都市の `productionStatus: "prototype"`）。画像はすべて仮の扱い（`journey.data.json` の `tourism/catalog.json` の `isPlaceholder: true`）です。
- 見本の出典（`https://example.com/…`）、見本と同じ画像、見本の文章が残っているうちは、`npm run journey:readiness -- --journey {{journeyId}}` が「見本の…が残っています」と一覧し、`npm run journey:release` は公開を止めます。

## 全体で置き換えるもの

- [ ] 舞台：実在する著名な観光地にする（`AGENTS.md` の「観光と学習」）。地点・観光地・デートの行き先の名前（`nameJa`・`nameEn`。見本は「見本の…」「Mihon …」）、座標（見本は海上の 0,0 付近）、徒歩時間とその出典。
- [ ] 出典：すべての `sources` と画像の `sourceUrl` を、実際に確認した資料の発行者・題名・URL・確認日に置き換え、`claimType` で事実・解釈・仮説・伝説を区別し、`claimJa` に資料が支える主張を書く。見本の「見本用の架空の…」は残さない。
- [ ] 画像：`public/assets/tourism/{{journeyId}}/` の見本の画像を、権利を確認した画像に差し替える。`tourism/catalog.json` の幅・高さ・説明・ライセンス・クレジット・加工内容を直し、`isPlaceholder` を `false` にする。観察の `region` と、クイズの問いの `revealRegion`（答えの後の写真の種明かし）の範囲も新しい写真に合わせる。JPEG・PNG の写真は `npm run images:optimize -- --journey {{journeyId}} --write` で WebP にする。品物のアイコンやタイトルの絵など、Dreamscape のために作った絵は `presentation/own-artwork.json` に配信時のパスを登録する（出典のない画像があると `npm run content:build` が止まる）。アルバムの絵（`public/assets/album/` の見本の絵）は、自分で描いた絵に差し替える（ファイル名がID。登録も出典も要らない）。
- [ ] 文章：観光案内・対決・デート・都市フィナーレ・エピローグ（含めた場合は特殊戦・道中交流）の会話と、カタログの表示文、クイズと和訳を書き直す。ヒロインの台詞・デートは `docs/09_HEROINE_CHARACTER_BIBLE.md` を読んでから書く。各Inkの冒頭の `//` コメントは書き方の規則なので残してよい。
- [ ] 英単語：`learning/word-meanings.json` を新しい英文に合わせる（共通の辞書 `content/learning/word-meanings.json` にない語だけを置く。どの英文も使わない語は `npm run content:build -- --verbose` で一覧できる）。
- [ ] 街歩きの背景（任意）：`cities/{{cityId}}/{{cityId}}.data.json` の `city` の `backdropAssetId` に登録済みの観光写真のID。なければ無地で表示（複製した直後は見本の時計塔の画像のIDで、仮の画像のあいだは無地で表示）。作者が描いた絵にするなら、`backdropAssetId` を消し、`public/assets/` に置いて `presentation/own-artwork.json` に登録した絵のパスを `backdropImagePath` に書く。
- [ ] 旅行編と都市の設定：`manifest.json` の通貨・開始資金・`cityPlan`、都市の国コード `countryCode`（見本は `XX`）と `themeJa`、`cities/{{cityId}}/{{cityId}}.data.json` の `travelSettings` の宿泊費・メモ。見本のままの国コード・座標・通貨と開始資金は、`journey:readiness` が「確かめること」に出す（公開は止めない）。

## ファイル

台本は都市のフォルダ `cities/{{cityId}}/` の `.ink`、数値と記録はデータファイル（旅行編の `journey.data.json` と都市の `cities/{{cityId}}/{{cityId}}.data.json`）に書きます（`docs/16_SCENARIO_FORMAT.md`）。`<ファイル>#<欄>` はデータファイルの欄で、`/` を含む欄は `catalogs` の中のその種類のカタログです。

{{files}}

任意の部分（特殊戦B・特殊戦C・道中交流と品物・ほかの時点の場面・貸し自転車・その国の言葉・旅の図鑑）は `--with-optional` を付けたときだけ複製されます。仕組みと外し方は見本の `authoring/templates/sample_trip/README.md` の「任意の部分」にあります。

## 次の手順

1. `npm run content:build` で検証する。`npm run dev` のタイトル画面には「準備中」として並ぶ。
2. `npm run journey:readiness -- --journey {{journeyId}}` で、残っている見本の内容と未完成の項目を確かめる。
3. 上の項目を置き換える。地点・交通・背景などの都市データは、都市のデータファイル `cities/{{cityId}}/{{cityId}}.data.json` に書く。観光地やデートの登録を生成する `journey:scaffold`（`authoring/JOURNEY_AUTHORING.md`）は、観察資料 `journeys/{{journeyId}}/authoring/drafts/observation-cards.json`（まだない）に仮でない JPEG または WebP の観光画像ごとの記録と出典を確かめた観察ポイントを置いてから使う。乗り物（徒歩のほかに2つまで）は `manifest.json` の `transportModes` に宣言し、都市のデータファイルに交通判断台帳 `transit` を書く。交通の判断を数える `journey:transit` はそれから使う（乗り物を宣言しないうちは徒歩だけで、台帳は要らない）。
4. `npm run content:build` と `npm run journey:readiness -- --journey {{journeyId}}` を繰り返し、準備中であること（「旅行編は準備中です。」）以外の問題がなくなったら `npm run journey:release -- --check --journey {{journeyId}}`、続けて `--apply` で公開の状態にする。
