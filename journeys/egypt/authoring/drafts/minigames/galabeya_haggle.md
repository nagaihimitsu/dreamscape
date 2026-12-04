# 白いガラベーヤの値段（`galabeya_haggle`、`step_pick` の皮、2026-11-30）

場所：`journeys/egypt/content/stories/places/eg_luxor_cloth_shop.ink` の `eg_luxor_cloth_shop_haggle` の `haggle`（Seven hundred?）の選択肢の中から、手伝いの knot `eg_luxor_cloth_shop_haggle_play` を呼ぶ（`-> … ->`）。

- **お金は結果で変えない**：`haggle` の `# money: -700`・衣装・`# rel: spark +1` は今のまま。ゲームの結果の選択肢に札はない。変わるのは値切りの運びと主人・彼女の態度の数行だけ。そのため結果の名前は PLAN の `deal_700` などではなく態度にした：`clean_deal`（目配せの後のため息に合わせた）・`ground_deal`（空振りして粘った）・`she_closed`（主人が聞かなくなり、彼女が代わった）。どれも七百。
- **`raju_haggle` との違い**：ラージューは「相手の癖を読む」。こちらは「彼女を読む」。彼女は主人の顔を横から見ていて、主人の本物の小さなため息の直前に目配せをする。主人のたたむ手、目配せなしの大げさなため息（芝居）、目配せの最中は押しても効かず、目配せの後のため息だけ効く。値札は 850・750・700（1回ずつ効く）。750 では奥の棚を見るふり（見抜くと一気に700）。700 では何を言っても動かないので「これで決める」。3回効かない・「任せる」・何もしないで彼女が代わる。
- 規則は `rules.ts`（純粋関数・乱数なし・`rules.test.ts`）。主人の動きは `step_pick` の moods（`closed`/`open`/`feint`）の routines で書き、結果だけ自前の `outcomeOf`（取った後の空振りの数で `clean`/`ground`）。
- 絵は SVG と CSS だけ：白いガラベーヤ（白と灰色）、彼女の目配せのバッジ（目が閉じて光り、彼女が少し身を乗り出す）、主人（`cast.person`、なければ灰色の仮の姿）、吹き出し、3枚の値札。色だけで区別させない（目配せ：バッジの形と光、立ち絵の傾き、読み上げの文）。
- 画面：`galabeya-1-play.png`（Debug の見本で、目配せの前の主人。390×844）。
- 確かめ：`content:build`・`tsc`・`src/minigames/galabeya_haggle`・`registry.test.ts`・`minigame-uses.test.ts`・`design-tokens.test.ts`・gate の `boot.spec.ts`。

## 共通の道具を触った所（main へ）
- `src/dev/scenario-builders.ts`／`src/dev/minigame-room.ts`：店の場面（`# at: shop`）をミニゲームの検査が開けなかったので、`isShopScene`・`startShopScene`（自由時間の「店に入る」で流れる）と、`miniGameUseOpening` の `shop` を足した。Debug の「場面から開く」の URL には出ない（宿の場面と同じ扱い）。ほかの担当が同じ所を足していたら、1つにまとめてください。
