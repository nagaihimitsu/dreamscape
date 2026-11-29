# 観察の写真を何枚も（仕組みの担当の記録）

2026-11-30 のユーザーの言葉「観察も推理もいままで1箇所だったから、1箇所にしたんだろうが、エジプトなんだから、もっと自由にしていい。特に観察は増やせるのでは？」を受けて、**1つの観光地で、写真を何枚も見て観察できる** ようにした。今の旅行編（インド編・ミラノ編ほか）は何も書かなくても今のまま（観察の写真は1枚）。

## データの書き方（`tourism/catalog.json`）

```json
{
  "landmarks": [{
    "id": "eg_luxor_karnak",
    "imageAssetId": "eg_img_karnak_gate",
    "observationImageAssetIds": ["eg_img_karnak_hall", "eg_img_karnak_obelisk"],
    "clueIds": ["eg_obs_karnak_gate_pylon", "eg_obs_karnak_hall_capital"]
  }],
  "clues": [
    { "id": "eg_obs_karnak_gate_pylon", "kind": "hotspot", "region": { "x": 0.3, "y": 0.2, "width": 0.2, "height": 0.3 } },
    { "id": "eg_obs_karnak_hall_capital", "kind": "hotspot", "imageAssetId": "eg_img_karnak_hall",
      "region": { "x": 0.55, "y": 0.1, "width": 0.2, "height": 0.25 } }
  ]
}
```

（ID は例。ほかの項目は省いた。）

- 観光地の `observationImageAssetIds`（任意）：観察で見せる2枚目からの写真の ID を、見せる順に。1枚目はいつも観光地の `imageAssetId`（案内とクイズの背景と同じ写真）。どれも `assets` に登録した同じ旅行編の写真にする。
- 手がかりの `imageAssetId`（任意）：その手がかりがある写真。観光地の `imageAssetId` か `observationImageAssetIds` のどれか。書かなければ観光地の `imageAssetId`。hotspot の印はその写真の上に出て、`region` はその写真の中の範囲（割合）。手がかり帳・推理クイズのケース資料とその拡大も、この写真で出す。`kind: "document"` に書くと、手がかり帳で出す写真を選べる。
- クイズの問いの `revealImageAssetId`（任意）：答えの後の写真の種明かしに使う写真。対決の観光地の観察の写真のどれか。`revealRegion` と一緒に書く。書かなければ観光地の `imageAssetId`。
- `content:build` が止めるもの：`assets` にない写真、`observationImageAssetIds` に観光地の `imageAssetId` をもう一度書く、観察のない観光地（`observation: false`）の写真、観光地の観察の写真でない手がかりの写真・種明かしの写真、`revealRegion` のない `revealImageAssetId`、ほかの旅行編の写真。
- そのほか：`journey:readiness` は写真ごとに仮の画像・ファイルのない画像を知らせる。`images:optimize` は観察の写真を元の大きさのまま WebP にする。出典・権利の一覧では観光地の名前の下に並ぶ。都市の書き出し（`city-bundle`）にも入る。
- 書き方の元：`docs/02_TECH_ARCHITECTURE.md` の「観察の写真を何枚も」、`docs/04_BATTLE_TOURISM.md` の観光、`authoring/CONTENT_GUIDE.md` の「観光データの項目」と写真の種明かし。見本は `authoring/templates/sample_trip/`（任意の部分「観察の写真を何枚も」：時計塔の2枚目と、その上の「歯の欠けた歯車」）。

## 画面

- 写真が2枚以上の観光地では、写真の左右に「‹」「›」（端の写真では出さない）、写真の下に写真の数だけの点（今の写真が白）。SNS の札・旅の記録の写真と同じ作法。
- 写真全体を見ているときは、指で横に払う・はじくと切り替わる（SNS・旅の記録と同じ `albumSwipeStep`）。拡大しているとき（手がかりを押した後の1.2倍を含む）は今までどおり写真が動くので、「‹」「›」か「全体」の後に払う。マウスは払わない。
- 切り替えた写真は払った側から入る（動きを減らす設定では動かない）。全体の表示に戻り、開いていた説明の札を閉じる。
- 印は今の写真の観察ポイントだけ。番号は写真ごとに1から。**見つけた数は写真ごとにも全体にも数字では出さない**（今までどおり印の ✓ で分かる。場面に要らない言葉を出さない）。
- 読み上げ：「前の写真」「次の写真」、切り替えると「写真 2 / 3」。印は今までどおり「（題）を調べる」「（題）（発見済み）」。
- どの写真を見ているかは保存しない（訪問を開き直すと1枚目）。発見の記録（`discoveredClueIds`）は今までどおりで、セーブの形は変えていない。
- 「画像の出典と利用条件」は今の写真のもの。≡メニューの「画面の出典」は、種明かしや手がかり帳が出す2枚目からの写真も「見本の時計塔（写真 2 / 2）」のように並べる。
- 先読み：訪問の間に2枚目からの写真（観察中はすぐ、案内中は手が空いたとき）、クイズの間は種明かしの写真。

スクリーンショット（iPhone 13 の大きさ、deviceScaleFactor 1。見本の編の時計塔）：

- `observation-photo-1.png`：1枚目。右に「›」、下に点。
- `observation-photo-2-found.png`：2枚目で「歯の欠けた歯車」を見つけたところ。
- `clue-book-photo-2.png`：手がかり帳で、その手がかりが2枚目の写真で出るところ。

## 変えたファイル

- データの形と規則：`src/content/tourism-schemas.ts`（`observationImageAssetIds`・手がかりの `imageAssetId`・`observationPhotoIds`・`clueImageAssetId`）、`src/content/schemas.ts`（`revealImageAssetId`）、`authoring/schemas/` の入力補助。
- 検査：`scripts/tourism-validation.ts`（`observationPhotoProblem`・手がかりの写真）、`scripts/battle-validation.ts`（`revealRegionProblem`）、`scripts/content-ownership.ts`、`scripts/journey-readiness.ts`、`scripts/image-optimization.ts`、`scripts/city-bundle.ts`・`city-bundle-catalogs.ts`、`src/content/credits.ts`。
- 画面：`src/features/tourism/ObservationViewer.tsx`・`TourismScreen.tsx`・`ClueImage.tsx`・`observation.css`、`src/features/battle/BattleScreen.tsx`・`LandmarkReveal.tsx`、`src/features/journey/PhotoCredits.tsx`、`src/app/scene-on-screen.ts`・`GameApp.tsx`、`src/media/preload-ahead.ts`。
- ついでに直したもの：手がかり帳の写真の読み上げの題（`<title>`）が React で空になっていたのを1つの文字列にした。

## テスト

- 単体：`scripts/tourism-validation.test.ts`（写真の並び・止める場合）、`scripts/battle-validation.test.ts`（種明かしの写真）、`scripts/content-validation.test.ts`（ほかの旅行編の写真）、`src/content/credits.test.ts`、`tests/journeys/sample_trip/observation-photos.test.ts`（見本の時計塔：写真の並び・先読み・画面の出典・手がかり帳の写真・切り替えの印）。見本の手がかりの数は `moment-quiz-build.test.ts` を 12・5 に直した。
- E2E：`tests/e2e/observation.spec.ts`（@gate）。生成した内容から、2枚目の写真の上に観察ポイントのある、遊べる旅行編の最初の観光地を探す（見本を含めて生成したときは見本の時計塔。エジプト編に入ればそれ）。ないときは飛ばす（今の `npm run dev` の gate では、見本がないので飛ぶ）。「›」で2枚目へ、ポイントを見つけて1回だけ記録、「全体」の後に指で払って1枚目へ、手がかり帳で2枚目の写真。`DREAMSCAPE_OBSERVATION_SHOTS=<フォルダ>` を付けるとスクリーンショットを撮る。
- 確かめたこと：`npm run content:build -- --with-sample`、`npx tsc --noEmit -p .`、上の単体テスト、`design-tokens.test.ts`、見本の編のテスト（`sample-journey`・`route`・`city-plan-counts`・`sample-leftovers`）、E2E の `boot.spec.ts` と `observation.spec.ts`（見本を含めた開発サーバー、ポート 4371）。
- 前から落ちているもの（この作業と関係なし）：`moment-quiz-build.test.ts` の「lists it as a turn of its moment…」は、`withGameForms`（#448）が `progression/journey.json` をいつも書き出すようになったため `catalogOverrides["progression/journey.json"]` が undefined でなくなって落ちる。
