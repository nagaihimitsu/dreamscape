# 七回を数える（`karnak_seven`、`rhythm_tap` の皮）

- 場面：カルナックの本筋の会話 `eg_luxor_main_karnak_battle` の最後の選択肢のうち、`walk_together`・`her_call` だけ（`dont_walk` では遊ばない）。「彼女は台座の前に立ち、アブドゥの後ろについて歩きだした。指を、一本ずつ折りながら。」の後に、手伝いの knot `eg_luxor_karnak_seven`（`# minigame: karnak_seven auto counted_seven art.temple eg_img_luxor_karnak`）。選択肢の組・フラグ `eg_luxor_scarab_walked`・`# rel: trust +1` は変えていない。願いの中身は言わない。
- 手触り（3本の中の「数える」）：拍が少なく、とても遅い（7回、周回の間は1.7〜3秒）。時計ではなく彼女を見て数える。池のほとりを斜め上から見た絵で、彼女がスカラベの頭の前（地面の破線の輪）を通るたびに押す。ほかの人が頭の前を通る（2回。2回目は最後の周回の前）、団体客が前を横切って彼女が立ち止まる（長い周回）は数えない（休み）。途中の2周は速く、7回目は最長（山場の窓は前後に広く、早めに押すと数えすぎ）。
- 結果：`counted_seven`（7回すべてに合わせ、余計な押しなし）・`miscounted`（それ以外）。台本が変えるのは「七本目の指」の前の一行だけ。
- 絵：下に彼女の指（7つの丸）と主人公の数（9つまで、8つ目からは太い破線）。押した数と彼女の数が見比べられる。`art.temple` に `eg_img_luxor_karnak`（場の上の約4割）。
- ★：7回で ★2、ぴったり5回以上で ★3、ほかは ★1。
- テスト：`src/minigames/karnak_seven/rules.test.ts`（公平さ・全結果・数えすぎ／足りない・歩きの位置）。

## メインの会話へ（共有のファイルを触った所）

- `src/minigames/minigame-uses.test.ts`：全結果のテストが、選択肢の組での「プレイヤーの行動」の一覧に、観察のある観光地のバトルの会話が持つ「観察へ戻る」（`battle_observe`）が混じると落ちた（インド編のバトルのミニゲームは観察のない場所だった）。比べる前に `battle_observe` を除く1行を足した。
- `src/dev/minigame-room.ts`（`minaret_climb` の分）：特殊戦（推理クイズ C）の後の会話は、Debug の既定（都市クリア後）では観光地へ出発できず、開けなかった。出発できない交流だけ、都市の始めから本筋を1つずつ終えて出発できるまでの最小の数（`withEpisodesToReach`）で開くようにした。
