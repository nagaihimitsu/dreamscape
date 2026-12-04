# 単位3「博物館」の報告（2026-11-29）

大エジプト博物館・タハリールのエジプト考古学博物館・国立エジプト文明博物館の台本と、その登録。

## 書いた knot

| ファイル | knot | 中身 |
| --- | --- | --- |
| `stories/places/eg_cairo_gem.ink` | `eg_cairo_gem_guide` | 案内（外の広場。三角の壁、浮かせたオベリスク、「運んだ人たち」）。約15行 |
| 同上 | `eg_cairo_main_gem_battle` | 本筋「消す手、残す手」。大広間 → 大階段で手帳を拾う → ヤヒヤ。クイズ3問（M1・M5・M6）。選択1回（効果なし）。最後に大階段の上からピラミッド（スフィンクスを見ていれば一言変わる） |
| `stories/places/eg_cairo_egyptian_museum.ink`（新） | `eg_cairo_egyptian_museum_guide` | 案内（前庭のマリエットの墓。王のミイラとツタンカーメンの品はもう引っ越した、集めた本人だけ残っている） |
| 同上 | `eg_cairo_special_b_egyptian_museum` | 推理クイズB「呪いの最終章」（頭に `# when: city luxor`）。第1問 → 主張 → 資料 → 第2問 → 第3問 → エドマンドの反転 → 彼女の頼み。選択1回（効果なし） |
| 同上 | `…_claim`・`…_press` | 主張は「扉に呪いの言葉が刻まれていた」の一点。追及は「新聞は売れた」「1923年4月、カイロで」（死因は言わない） |
| `stories/places/eg_cairo_nmec.ink` | `eg_cairo_date_nmec` | デート「パスポートのないミイラ」（頭に `# when: episode eg_cairo_main_gem`・`# hint:`）。3択×2（`# profile:`、`romance_result` の両側）、思い出 `eg_cairo_date_nmec_memory` |

`cond(…)` で読むもの：`episode eg_cairo_main_great_sphinx`（GEM の最後）、`flag eg_luxor_tut_tomb_entered`・`episode eg_cairo_main_saqqara`・`flag eg_luxor_let_edmund_write`（推理B）、`stage >= 3`（デート）。どれも偽でも最後まで通る。

## 設計から変えた所と理由

1. **前庭の墓の資料のIDと種類**：設計の `eg_obs_cairo_museum_mariette_grave`（観察）を、`eg_clue_cairo_museum_mariette_grave`（資料 `document`）にした。観光地の写真（正面のアーチ）に墓が写っていないので観察の範囲を置けない。観光地は `observation: false`（インド編のニューデリー駅と同じ形）。資料5枚はどれも `document`。
2. **GEM の観察**：設計の `eg_obs_cairo_gem_ramesses` はデータの担当の観察にない（写真は外観）。データの観察（三角の屋根・透ける石の壁・入口の屋根）のまま。案内は外の広場だけにして、大広間のラムセス2世はクイズの場面で見せた。
3. **推理Bの「サッカラの手がかり」「カーターの日誌」の読み方**：設計は `clue eg_clue_cairo_saqqara_curse` などで読む案だが、ほかの単位の手がかりは私の作業木になく `content:build` が止まるので、`episode eg_cairo_main_saqqara` で読んだ。谷はルクソールのクリアで必ず通るので、谷の話は条件なしで書いた。
4. **彼女の見せ場を一つ足した**（推理B）：フラグにかかわらず、「ハサンさんの話を書くなら、送る前にハサンさんに読んでもらってください」と彼女が自分で頼む（段階4の「頼みごとを自分の口で言う」がどの道でも出るように）。フラグが立っていれば、続けて絵はがきの話を消してと頼み、エドマンドが手帳の頁を破って渡す（品物にはしない）。
5. **GEM のヤヒヤの像**：何の像かは名を出さない（架空の一体）。「昔の接着剤は硬くなって、まわりの石を割ることがある」はヤヒヤの言い分として書いた。

## 足したID（設計にないもの）

- 資料 `eg_clue_cairo_museum_mariette_grave`（上の1）。
- 思い出 `eg_cairo_date_nmec_memory`（`romance/presentation.json` の `memories`。エジプト編で最初の `memories`）。
- 選択肢の `# option:`：`gem_say_erase`・`gem_ask_teacher`・`gem_look_at_her`、`museum_want_to_read`・`museum_ask_lie`・`museum_wait`、デートの `first_quiet`・`first_ask_feel`・`first_go_outside`・`second_laugh`・`second_respect`・`second_what_bring`。
- フラグは立てない。

## 共有カタログで足した・直した項目

- `battles/catalog.json`：`eg_cairo_main_gem_battle` の紹介・肩書・一言を書き直し。`eg_cairo_special_b_egyptian_museum`（`format: "B"`、`reasoning`：資料5枚、正解 `eg_clue_cairo_museum_no_curse_text`、`roundIndex: 1`）を足した。相手の名前は「エドマンド」。
- `progression/journey.json`：`eg_cairo_main_gem` の紹介・クリアの文。`storyBattles` に推理B（`requiredEpisodeIds: []`。条件は Ink の頭の `# when: city luxor`）。
- `tourism/catalog.json`：`cairo_gem` の紹介。観光地 `cairo_egyptian_museum`（案内・推理B・`observation: false`）と資料5枚（クイズの担当のメモのとおり。出典は Wikipedia「Curse of the pharaohs」「Howard Carter」「Egyptian Museum」）。
- `travel/cairo.json`：出来事 `eg_cairo_special_b_egyptian_museum`（90分、入場料 1,100＝550×2。地点の出典の値）。**地点 `cairo_egyptian_museum` に `landmarkIds: ["cairo_egyptian_museum"]` も足した**（ないと `content:build` が「Travel landmark place mismatch」で止まる。指示の範囲の外なので報告）。
- `romance/date_catalog.json`：`eg_cairo_date_nmec` の紹介。
- `romance/date_destinations.json`：`cairo_nmec` の `facts` に2つ（Wikipedia「Ramesses II」：2021年4月にラムセス2世のミイラがほかの21体と NMEC へ／パリの空港の儀礼／赤い髪。「Pharaohs' Golden Parade」：統治の順・入口で大統領・21発の礼砲）。「Ramesses II」は記事の元の文（`action=raw`）で 2026-11-29 に確かめた。
- `romance/presentation.json`：`memories` に `eg_cairo_date_nmec_memory`。
- `progression/story.json`（新しく作った）：人物 `eg_yahya`・`eg_edmund`（単位1が登録するなら、そちらに合わせて一つに）、フラグ `eg_luxor_tut_tomb_entered`・`eg_luxor_let_edmund_write`（単位7が立てる。私の場面が読むので宣言した。noteJa は単位7の文で上書きしてよい）。

## 事実の元

- GEM：クイズの出典（main M1・M5・M6）と Wikipedia「Grand Egyptian Museum」（ガラスの屋根の大広間、大階段に60を超える展示・上からピラミッドが見える、正門の吊り下げオベリスク、収蔵品は各地から移された、ピラミッドから約2km）。記事の元の文で確かめた。
- タハリール：sub E1、Wikipedia「Egyptian Museum」（マリエットの墓、24の胸像に囲まれた記念碑、2021年のミイラの移送、ツタンカーメンの品の GEM への移送）、文化 S02・S03（クイズの出典）、ルクソール調査の小話4（職人の出勤簿）。
- 文明博物館：sub N1・N2 と上の date_destinations の facts。部屋の作り（暗さ・階段）は確かめていないので書いていない。

## `content:build` の結果

通る。注意は9件で、前と同じ中身（クイズの出典・単語の欄の言語7件、ツアーだけの地点2件）。私が足した資料の出典の英語だけの欄で1件出たので、日本語を足して消した。エジプト編の単体テストはまだない。

## 残ったこと

- 声は付けていない（`# voice:` なし）。
- エドマンドの口調（一人称「わたし」、「〜だ」「〜かね」「〜せん」）は単位1・7とそろえる必要がある。推理Bは谷（ハサンの出勤簿）と北行きの列車（断られた／書かせると言われた）を前提にしている。
- 推理Bの「列車の夜、断られたのは正しかったな」は、北行きの列車でエドマンドの場面を見ている前提（設計では `met eg_edmund` で必ず流れる）。単位7が条件を変えたら、ここも直す。

## メインの会話へ

- `progression/story.json` は、ほかの単位も作る。人物とフラグをIDごとに合わせてほしい（`eg_edmund` の `nameJa` は推理Bの `enemyNameJa`「エドマンド」とそろえる。同じ都市の同じ名前は1人なので）。
- `travel/cairo.json` の `cairo_egyptian_museum` の `landmarkIds` を足した（上）。単位5（イブン・トゥールーン）も同じことが要るはず。
- `romance/presentation.json` の `memories` はほかの単位も足すので、合わせてほしい。
