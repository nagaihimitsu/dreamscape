# 名前の輪（`cartouche_ring`、`shape_drag` の皮、2026-11-30）

場所：`journeys/egypt/content/stories/places/eg_cairo_great_sphinx.ink` の `eg_cairo_sphinx_papyrus` の `= written`。stitch の中だけを直し（シャイマーの「輪は、自分で描くといい」、彼女が先に主人公の名前の輪を描く、「次はそっちの番」の後に手伝いの knot を呼ぶ）、手伝いの knot `eg_cairo_sphinx_papyrus_ring` はファイルの末尾に足した。ほかの行は触っていない。`# item_show`・お金・品物は元のまま。予備の `papyrus_beat` は作っていない。

- **遊び方（エンジンに合わせた形）**：`shape_drag` は凸の形を指でなぞって伸ばす部品なので、「閉じた輪を一筆で描く」ではなく、「小さな墨の輪を、なぞった向きへ広げて、名前の板を囲む」にした。墨は5回分（バンドに「のこり○回」、角の墨つぼが減る）。名前（`names.heroine`）は真ん中の固定の大きさの板に書く（名前の長さに関わらず同じ判定）。
- **結果**：`closed_ring`（四つの角が輪の内側に余白をあけて収まった）・`wobbly_ring`（囲んだが、角が輪の縁にくっついた）・`open_ring`（角が輪の外に出た。PLAN の「閉じなかった」に当たる）。外に出た角には×が出て、余白ができると板の枠が白い実線になり、ボタンの上の一行も言う。どれも関係値なし・お金なし。`open_ring` はシャイマーが一筆足す。
- 規則は `rules.ts`（輪の形と板の四つの角の距離だけで決める。乱数なし）と `rules.test.ts`。絵は SVG と CSS だけ（ガラスの紙、板、墨、筆、墨つぼ。色は白と灰色と墨の黒、×だけ赤）。輪の見た目は、直線の辺を放射状の半径の平均でなめらかにして描く（判定は元の形）。
- 画面：`cartouche-1-ring.png`（Debug の見本。390×844）。
- 確かめ：`content:build`・`tsc`・`src/minigames/cartouche_ring`・`registry.test.ts`・`minigame-uses.test.ts`・`design-tokens.test.ts`・gate の `boot.spec.ts`。

## 共通の道具を触った所（main へ）
- `src/dev/minigame-room.ts`：道中交流（観光地の訪問の時点）の場面は、都市クリア後の Debug の状態では観光地へ出発できず開けなかったので、`miniGameUseLaunch` で `scene=encounter` のときだけ `progress: "initial"` から開くようにした（1行）。
