# 単位4 古いカイロ（イスラーム）の報告（2026-11-29）

作業木のブランチ `worktree-agent-a969516bab9dc1f34`（元のコミット a7d193a から）。

## 書いた knot

| ファイル | knot | 種類・時点 | 中身 |
| --- | --- | --- | --- |
| `eg_cairo_citadel.ink` | `eg_cairo_citadel_guide` | 観光案内 | 坂・オスマン朝風のモスク・アラバスター・ムハンマド・アリーの墓の柵・清めの泉・足場の時計塔 |
| | `eg_cairo_main_citadel_battle` | クイズ（サイード） | 「今、何時かね」→ 止まった針に懐中時計を合わせる → 時計とオベリスク → 1811年の門 → 跳んだ男と地味な別の話 → 「百年続く店」は五十二年だったと白状。置き時計は孫娘へ |
| | `eg_cairo_citadel_karkade` | 寄り道 `visit cairo_citadel`・`+1` | 坂の下のカルカデ売り。英語3択（Two, please. 40／What's it made of? ただの味見／Is it for celebrations? 40）。どの道でも「結婚の祝いはこれで乾杯」と「乾杯の色」 |
| `eg_cairo_islamic_cairo.ink` | `eg_cairo_islamic_scarf` | 会話 `visit cairo_islamic_cairo`・`-1` | スルタン・ハサンの門で靴を預け、スカーフを借りるか自分のを巻くか（日本語3択。自分のを巻く2つの道で `eg_cairo_scarf_self`） |
| | `eg_cairo_islamic_cairo_guide` | 観光案内 | 38mの門・中では彼女から距離をあける（`# stand: apart`）・棺と書見台（主は言わない）・城塞を撃った屋上 |
| | `eg_cairo_main_islamic_cairo_battle` | クイズ（アマルと電話の祖母） | アズハルの床屋の門の前。スカーフの端を直してもらう（自分で巻いた道は「……ううん。これでいい」）。スープの門の話を祖母のほうがよく知っていた。主のいない墓・ピラミッドの石は「分からない」・倒れたミナレット。「今日はよく話したね」「分かってるよ」 |
| `eg_cairo_khan_el_khalili.ink` | `eg_cairo_khan_el_khalili_guide` | 観光案内 | ガウリー門・職人の工房・「カーム？」を覚える |
| | `eg_cairo_khan_fanous` | 寄り道 `# at: observe`（2026-12-08 までの `after observe`） | ランタンの屋台。一年中の飾りのファヌース（電池式）。英語3択（2つは 250 で `eg_cairo_fanous`、見るだけ） |
| | `eg_cairo_main_khan_el_khalili_battle` | クイズ（マフムード） | 手首に勝手に香油 → 言い値で買おうとして「つまらない」→ 3問 → 名前を言わない香りを彼女が自分で選ぶ → 日本語3択：彼女が値段を言う 360（`eg_cairo_haggled`）／言い値 600（言うのは彼女。おまけの小瓶は話の中だけ）／彼女が自分で「いまはいいです」（`eg_cairo_declined_perfume`） |
| | `eg_cairo_khan_ahwa` | 寄り道 `+1` | 路地のアフワのカリーム（エル・フィシャウィの店員ではない）。英語4択（Shai／Ahwa／Karkade 各 150、Water ただ）。ウンム・クルスームの第一木曜の演奏会（曲名なし）。値切った・断ったで「つまり、…日、と」が変わる。「つまり、お二人は、まだ決めていない、と」 |
| `eg_cairo_muizz_street.ink` | `eg_cairo_date_muizz_street` | デート（`episodes cairo >= 1`・`time night`） | 段階3以上は彼女から誘った冒頭。カラーウーンの病院の誓いと強制労働 → 3択 → 「宮殿の間」と三部作の題 → ズワイラ門の牢の誓い → 彼女の小さな誓い「明日は、わたしが道を選ぶ」→ 3択。ハーン・ハリーリ・カルカデ・ルクソールのフィナーレで一言 |
| `eg_cairo_azhar_park.ink` | `eg_cairo_date_azhar_park` | デート（`episodes cairo >= 1`） | がれきの丘 → 3択 → 40m・城壁が出てきた → ハーン・ハリーリを終えていれば「骨の丘がこの丘だったりして」（言い切らない）→「埋めてきたもの」3択。段階3以上で、絵はがきの続きを書いてみたかった、と初めて言う |
| `eg_cairo_cloth_shop.ink`（新） | `eg_cairo_cloth_shop_intro` | 会話 `shop eg_cairo_cloth_shop`・`-2` | ハナーン。ガラベーヤの形（南は腰で絞る、三角州はゆったり）・手刺繍・モスクの服装（手首から足首まで。ここで一度だけ） |
| | `eg_cairo_cloth_shop_mirror` | 寄り道 `-1`・`repeat: always` | 「鏡を見て。わたしを見ないで」。二着のどちらか（英語）。ハーン・ハリーリで値切った後だけ「値段は、彼女が言います」（1,500・1,250、`trust +1`）。一着目の後は残りの一着 |

仮の knot（「（仮）」）は全部書き直した。

## 設計から変えた所と理由

- **シタデルの時計塔の針**：設計は「止まった時計塔の針」。今も止まっているかは調査にないので、写真の足場から「さっきから同じ所を指したまま」と、その日の場面の上のこととして書いた（【仮定】）。歴史は「長く動かなかった」「着いたときから動かなかった、と言う人もいる」（サイードの言い分）まで。
- **時刻を彼女に言わせない**：設計の「ヒロインが答える」は、携帯の画面を老人に向ける動作にした（0章の8）。
- **イスラーム地区のクイズの場所**：アマルとは、スルタン・ハサンを見た後のアズハル・モスクの「床屋の門」の前で会う形にした（クイズ1がアズハルの門、2・3がスルタン・ハサンなので、祖母が「見てきたのかい」と聞ける）。スカーフの寄り道はスルタン・ハサンの門の前（本筋の前）。巻き方はクイズの会話でアマルが一度だけ直す。
- **アマルの「盛っている」本音**は白状させなかった（サイードの白状と同じ型が一つの単位に二度続くため）。祖母の「分かってるよ」で伝える。
- **I6（ピラミッドの石）**はクイズの会話で、祖母の問いとアマルの「分からない」にした。
- **ハーン・ハリーリの値段**：最初に「三つ入れて千」と言わせ、彼女が一つを選んだ後に「一つなら六百」（設計の言い値 600）。値切りは 240（約4割）から始めて 360。言い値の道の「二つ目の小瓶」は品物にせず話の中だけ。
- **アフワ**：設計の英語3択に「Just some water, please.」（ただ）を足した（3つとも払う選択肢だと、お金がないとき選べる選択肢がなくなるため）。
- **ムイッズ通りのデート**：ルクソールの一言は、設計の「船の模型の話」を、ユースフの「まだ決まっていない約束」（来年船を担ぐか）にした（誓いの主題に合わせた）。カルカデは買わずに「今日は、見るだけにしておく」（お金 0 のまま）。手はつながない。
- **アズハル公園の「言わなかった希望」**：彼女の過去の身の上を作らないよう、この旅の中のこと（絵はがきの続きを書いてみたかった）にした（1章の段階1「いつか行けたらいいね」と合う）。時間帯は決めず、`cond("time night")` で灯りか日の光の一行。
- **布の店**：「話して買う店」。値段の交渉は、彼女がハーン・ハリーリで自分で値切った後だけ彼女が言う形にした（成長の呼び返し）。

## 足した ID

- 人物（`progression/story.json`）：設計どおり `eg_said`（呼び名「老人」）・`eg_amal`（「学生」）・`eg_amal_grandmother`・`eg_mahmoud`（「香油の店の主人」）・`eg_karim`（「給仕」）・`eg_hanan`（「布の店の女主人」）。**設計にない名前**：`eg_cairo_karkade_seller`（カルカデ売り）・`eg_cairo_fanous_seller`（ランタン屋）。
- フラグ：`eg_cairo_scarf_self`・`eg_cairo_haggled`・`eg_cairo_declined_perfume`（設計どおり）。
- 名前付きの条件（設計にない）：`eg_cairo_cloth_all_owned`（二着とも持っている。布の店の選ぶ場面の `# when:`）。
- 品物：`eg_cairo_perfume_vial`・`eg_cairo_fanous`（持ち歩く印なし。行き来では置いていかない）。
- 交流・会話の ID（knot 名）：`eg_cairo_citadel_karkade`・`eg_cairo_islamic_scarf`・`eg_cairo_khan_fanous`・`eg_cairo_khan_ahwa`（設計どおり）、`eg_cairo_cloth_shop_intro`・`eg_cairo_cloth_shop_mirror`（設計にない。お店の場面）。
- 思い出：`eg_cairo_date_muizz_street_memory`・`eg_cairo_date_azhar_park_memory`。
- お店と服：`eg_cairo_cloth_shop`、服 `eg_galabeya_embroidered`（1,800）・`eg_galabeya_loose`（1,500）。

## 共有カタログで足した・直した項目

- `progression/story.json`（新しく作った）：上の人物8・フラグ3・条件1。
- `encounters/catalog.json`（新しく作った）：品物2（`encounters` は空の配列）。
- `scenes/catalog.json`（新しく作った）：`eg_cairo_citadel_karkade`（文化 S44）・`eg_cairo_islamic_scarf`（S59）・`eg_cairo_khan_fanous`（S47・W17・S58）・`eg_cairo_khan_ahwa`（S45・W18・S32）・`eg_cairo_cloth_shop_intro`（S51・S58・S59）。`eg_cairo_cloth_shop_mirror` は `# sources: none`。
- `shop/catalog.json`（新しく作った）：お店1・服2。
- `battles/catalog.json`：自分の3つのクイズの `descriptionJa`・`enemyTitleJa`・`enemyDescriptionJa`（シタデルとハーン・ハリーリに `enemyQuoteJa`）。
- `progression/journey.json`：自分の3つのエピソードの `descriptionJa`・`clearTitleJa`・`clearDescriptionJa`。
- `tourism/catalog.json`：自分の3つの観光地の `descriptionJa`（「（仮）」を差し替え）。
- `romance/date_catalog.json`：自分の2つのデートの `descriptionJa`・`clearTitleJa`・`clearDescriptionJa`（開く条件は Ink の頭の `# when:`）。
- `romance/presentation.json`：`memories` を新しく足し、自分の思い出2つ。

## `content:build` の結果

通る（`--no-cache` でも通る）。注意は 9 件で、どれも前からある物（エジプト編のクイズの出典・単語の数字の言語の注意7、インド編のツアーの注意2）。この単位の場面からの注意はない。単体テストは、変えたファイルに関わるものがないので流していない。

## 残ったこと

- **服の衣装の絵がない**：ガラベーヤの衣装（`characters.json` のヒロインの `costumes`）がまだないので、仮に `eg_galabeya_embroidered` を `anarkali_01`、`eg_galabeya_loose` を `kurta_01`（インド編の衣装）にしている。買って着替えると、インドの服の絵が出る。ガラベーヤの絵ができたら差し替える。
- 服の図鑑の言葉（`termIds`、ガラベーヤ）と、台本の `# term:`・`# local_word:`（カーム・ハラース・アフワ・ファヌースなど）は、エジプト編に `glossary/`・`learning/local-words.json` がまだないので付けていない。
- 品物の絵（`iconPath`）はない（なくても通る）。
- 声（`# voice:`）・アルバムの写真（`# photo:`）は付けていない。
- `eg_cairo_fanous` を南行きの寝台で使う場面（単位1）、`eg_cairo_perfume_vial`・`seen eg_cairo_citadel_karkade`・`eg_cairo_scarf_self`・`eg_cairo_haggled` を読む告白のデート（単位2）・SNS（単位8）は、ほかの担当の場面。
- 観光地の写真と観察は都市データのまま（設計の `eg_obs_cairo_islamic_barbers_gate`・`eg_obs_cairo_khan_ghuri_gate` は写真に写らないので使っていない）。

## メインの会話へ

- 布の店の服の衣装（ガラベーヤの立ち絵2着）を頼むか、仮の衣装のまま公開しないかを決めてほしい。
- エジプト編に旅の図鑑・その国の言葉のファイルを作るなら、この単位の場面に `# term:`（ガラベーヤ・アフワ・シーシャ・カルカデ・ファヌース・ミナレット・オベリスク）と `# local_word:`（カーム・ハラース・アホワ）を足す所がある。
- `eg_cairo_karkade_seller`・`eg_cairo_fanous_seller` は名前のない役として登録した。ほかの単位の「名前のない売り子」と名前の付け方をそろえるなら直す。
