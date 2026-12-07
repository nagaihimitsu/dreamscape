# エジプト編の作り直し：場面とデータの決め事（2026-12-07）

[設計](DESIGN.md) の「16. 作る順」の2。台本を書く前に、今の台本（2026-11-30 の書き直し。`content/` の Ink 約16,000行）のどこを消し、どこを残し、どこを書き直すかと、人物・品物・フラグ・手がかり・場面の頭の札を決める。ID は案で、書くときに変えてよい（古い開発版のセーブは守らない：AGENTS.md）。

## 1. 方針

- 台本を二つの層に分けて扱う。
  - **観光の層**（観光案内・観察・クイズの問題と出典・寄り道のデート・筋の外の推理クイズ）：残す。古い筋（夢の碑文の絵はがき・心臓のスカラベの通し線・作家エドマンドの通し線・受付のナビール・ルクソールのユースフ）に触れる行だけ直す。
  - **筋の層**（到着・宿・出発・エピローグ・フィナーレ・告白・筋の人物が出す対決）：設計のとおり書き直す。
- 寄り道は、今の話を残して手直しだけにする。何度も推敲してあり、新しい筋と重ならない。全部書き直すと、書く量がおよそ倍になる。ユーザーが全部の書き直しを望めば、そうする。
- 遊ぶ順は自由なので、筋の場面はフラグと条件で順を守る（「2. 順の守り」）。
- **途中の版は公開しない**。エジプト編は公開中なので、途中で main に取り込むと、古い筋と新しい筋が混ざった形で遊ばれてしまう。台本は作業用の枝で書いて push で残し、カイロの帰りと結末まで書き終えてから取り込む（「11. 書く順」）。

## 2. 順の守り

| 段 | 起きる所 | 立つもの | 開くもの |
| --- | --- | --- | --- |
| 読み1 | カイロの宿の最初の夜。眠らずに先にルクソールへ発ったときは、カイロの出発の時点の最初の駅の場面（短い別の版） | `eg_letter_read_1` | カイロの筋の対決（ハーン・ハリーリ・シタデル・大スフィンクス）、観光地の筋の差しこみ |
| 読み2 | 読み1の後の、初めての南行きの寝台（`depart cairo`） | `eg_letter_read_2`、品物 `eg_cairo_letter` | ルクソールの筋。駅の版があるので、ルクソールに着くときは、いつも読み2の後 |
| ルクソールのクリア | ルクソール神殿のフィナーレ | 条件 `city luxor` | 北行きの寝台の推理クイズB、カイロの帰りの朝 |
| 読み3 | カイロの宿の夜（`city luxor` と手がかり `eg_clue_cairo_aish` の両方の後） | `eg_letter_read_3`、手がかり `eg_clue_cairo_third_reading` | 次の朝のすり替え |
| すり替え | 読み3の次の朝の宿 | 場面を見た記録（`seen eg_cairo_hazem_swap`） | 告白のデート、ギザのフィナーレ |
| ギザのフィナーレ | 地図（都市フィナーレ） | 手がかり `eg_clue_cairo_receipt` | エピローグの前の推理クイズC → エピローグ |

- ルクソールのクリアの後、まだスフィンクスのなぞなぞを解いていなければ、宿の夜に、彼女が最後の一行の話をして、スフィンクスの前のラシードを思い出させる短い場面（一度だけ）。
- すり替えは「帰りの最初の観光地の訪問の前」（設計 6章）から「読み3の次の朝の宿」に移した。カイロの観光地を全部回ってからルクソールへ行くと、帰りに訪ねる観光地が残らず、訪問の前の差しこみは来ないことがあるため。眠れば必ず朝が来る。
- 到着の会話は、今と同じく1日目の前の晩（空港からの道と宿の近くの路地）に書く。設計の「夕方の路地の露店」はこのまま使える。

## 3. 人物

### 新しく作る（`::: person`）

| ID | 名 | 登録する都市 | 出る所 |
| --- | --- | --- | --- |
| `eg_hazem` | ハーゼム | カイロ | 到着、読み1、大スフィンクスの案内、コプト地区、カルナック神殿（クイズの相手）、北行きの寝台（推理クイズB の相手）、すり替え、フィナーレ、エピローグ |
| `eg_rashid` | ラシード | カイロ | 読み1、シタデル（相手）、大スフィンクス（相手）、王家の谷、ルクソールのフィナーレ、北行きの寝台、フィナーレ、エピローグ |
| `eg_said_baker` | サイード | カイロ | 宿の朝のパン、ギザのフィナーレ（相手）、エピローグ。今の時計屋のサイード（`eg_said`）は消すので名はぶつからない。声と絵の割り当てが古いまま残らないよう、ID は新しくする |
| `eg_salah` | サラーハ | カイロ | 読み1（のぞくだけ）、ルクソールのエピローグ、フィナーレ、推理クイズC の相手、エピローグ |
| `eg_musa` | ムーサ | カイロ | ハーン・ハリーリの屋根の追いかけっこ、南行きの寝台の通路 |
| `eg_adly` | アドリー | カイロ | ハーン・ハリーリ（推理クイズB の相手） |
| `eg_cairo_hotel_manager` | 支配人 | カイロ | 読み1、上り4、出発の見送り（払えないときの夜行の座席の取り置き。今のナビールの役目） |
| `eg_cairo_felucca_boy` | 見習いの少年（名は台本で決める） | カイロ | ナイルのファルーカのデート（下り6） |
| `eg_captain_mahmoud` | マフムード船長 | ルクソール | 到着、ルクソール神殿の案内とフィナーレ（相手）、竜骨の写し |

- 人物の登録は旅全体で読める（今のエドマンドもカイロで登録し、ルクソールで話している）。カイロとルクソールの両方に出る人はカイロで登録する。
- ナビーラ（故人）は話さないので、人物の欄は作らない。

### 消す

- カイロ：`eg_said`（時計屋）・`eg_mahmoud`（真鍮の職人）・`eg_hamza`（同じ工房の人。書くときに使い道を見る）・`eg_nabil`・`eg_dalia`・`eg_fathi`・`eg_otto`・`eg_margaret`・`eg_cairo_caper_driver`・`eg_cairo_caper_officer`
- ルクソール：`eg_yusuf`・`eg_zaynab`・`eg_luxor_yusuf_mother`・`eg_luxor_temple_guard`（ユースフの場面の人。書くときに使い道を見る）・`eg_abdu`（カルナックの相手。ハーゼムに替える）・`eg_luxor_scarab_seller`・`eg_harrison`・`eg_luxor_duke`・`eg_luxor_nagwa`

### 残す

寄り道と観光の層の人はそのまま：デミアナ・ヤヒヤ・ハディール・アマル（と祖母）・ハーテムとサッカラの人々・ターレク・ムスタファ・サミール・エドマンド（タハリールの博物館の推理クイズBだけ）・イドリース・ラナ・ペトラ・アッバース・ムニール・ラアファト・サルマ（と祖父）・ハナーン・仕立て屋・庭師・カリーム・アフワの客・ランタン屋・シャイマー・パピルスの店主・城の警備の老人・カルカデ売り／ハサン・マナール・ワーエル・ヌール・ラシャ・ハーリド・村の役者たち・ガマール・土産物屋・布屋の主人。

## 4. 品物

| ID | 名 | 都市・持ち越し | 入手 | 使い道 |
| --- | --- | --- | --- | --- |
| `eg_cairo_up_boat` | 上り舟 | カイロ・旅の間 | 到着（値切って買う選択肢の `# item:` と `# money:`） | ギザで開ける。所持品の行（`linesJa`）に「帆の綱が本物の縄」 |
| `eg_cairo_letter` | 祖母の手紙 | カイロ・旅の間 | 南行きの寝台（読み2）。昼の列車で追うハーゼムが「なくしそうだから」と彼女に預ける。読み1の間は、ハーゼムが持っている | 所持品の行が、読みのフラグで増える（`when: {flag}`。今の絵はがきと同じ書き方） |
| `eg_luxor_down_boat` | 下り舟 | ルクソール・旅の間 | ルクソールのフィナーレの後（買うか、譲られるか。任意） | 告白のデートの一行。ルクソールをクリアした後なので、カイロでも使える |
| `eg_luxor_keel_rubbing` | 竜骨の写し | ルクソール・旅の間 | ルクソールのフィナーレの後 | 読み3 |

- 値段：上り舟は、店の言い値 EGP 600 から、値切りの結果で 250〜400（ゲーム用の仮定。いちばん安く回っても払える額）。下り舟は EGP 300（買わずに譲られる道もある）。
- 工房の注文帳は、設計では品物（写真）にしたが、**手がかり**にする（手がかり帳に載り、推理クイズC の資料になる。所持品に写真を増やさない）。
- 消す：`eg_cairo_postcard_dream_stele`（と encounters の行）・`eg_cairo_brass_dish`・`eg_luxor_boat_model`・`eg_luxor_scarab_amulet`。
- 残す：`eg_cairo_fanous`・`eg_cairo_cartouche`・`eg_cairo_ticket_stub`・`eg_luxor_ticket_stub`・`eg_cairo_taameya`（使う場面の古い行だけ直す）。

## 5. フラグ（`journey.ink` の `::: flag`）

- 足す：`eg_letter_read_1`・`eg_letter_read_2`・`eg_letter_read_3`（読みの段）、`eg_cairo_suggested_sale`（読み1で主人公が「売ってもいいのでは」を選んだ。後で彼女が一言返す）、`eg_cairo_swap_her_call`・`eg_cairo_swap_together`・`eg_cairo_swap_angry`（すり替えでの主人公の受け方。フィナーレとエピローグのハーゼムの一言で読む）、`eg_cairo_answer_ready`（告白で答えを待つことになった後に一度眠った。今の `eg_cairo_slept_after_deferral` の役目）。
- 名を替える：`eg_cairo_nabil_seats` → `eg_cairo_manager_seats`。
- 消す：`eg_luxor_let_edmund_write`・`eg_luxor_yusuf_returned`・`eg_luxor_temple_stayed`・`eg_luxor_temple_lectured`・`eg_luxor_train_quarrel`・`eg_cairo_haggled`・`eg_cairo_declined_perfume`・`eg_cairo_haggled_up`・`eg_cairo_her_invitation`・`eg_cairo_wrote_stele`・`eg_cairo_wrote_at_desk`・`eg_cairo_slept_after_deferral`・`eg_luxor_scarab_walked`・`eg_caper_*`（6つ）。`eg_luxor_scarab_eight`（八回目を歩く客が生まれる笑い）は、カルナックの書き直しで使えば残す。
- 残す：`eg_cairo_rana_called`・`eg_luxor_tut_tomb_entered`・`eg_cairo_scarf_self`・`eg_cairo_train_class_*`・`eg_cairo_met_samir`・`eg_cairo_tarek_told_*`・`eg_cairo_tower_*`・`eg_luxor_beard_dare`。
- 言葉（`::: term`）：`eg_term_heart_scarab` は、使う場面がなくなれば消す。`eg_term_dream_stele` はスフィンクスの2問目で使うので残す。

## 6. 手がかりと推理クイズ

推理クイズは、筋の3つ（設計 9章）と、残す寄り道の6つで、合わせて9つになる（今は6つ）。寄り道の6つは遊ばなくてもクリアできる。多いと感じたら、寄り道のどれかを外す。

| クイズ | 形 | 時点・地図 | 観光地の記録 | 相手 |
| --- | --- | --- | --- | --- |
| `eg_cairo_main_khan_el_khalili_battle` | B | ハーン・ハリーリの本筋（地図） | `cairo_khan_el_khalili` | アドリー |
| `eg_luxor_special_b_train` | B | `depart luxor`（`city luxor` の後） | 新しい `luxor_station`（ルクソール駅。地図の出来事を持たない記録。`cairo_ramses_station` と同じ形） | ハーゼム |
| `eg_cairo_special_c_bakery` | C | `epilogue cairo` の前 | 新しい `cairo_nazlet_el_samman`（ギザのふもとの町ナズレット・エル＝サマン。実在の町。パン屋は架空） | サラーハ（「金はどこかにある。返済に充てていただく」と言い張る。最後に帳面に「毎朝のパンの売り上げから」と書く人なので、相手にすると結末へまっすぐつながる） |
| 寄り道の6つ | B・C | 今のまま | 今のまま | ムスタファ（ラムセス駅）・エドマンド（タハリール）・ラナ・ペトラ・ラシャ・ワーエル |

手がかり（会話で渡すもの。ID は案）：

| ID | 中身 | 渡す場面 | 使う推理クイズ |
| --- | --- | --- | --- |
| `eg_clue_cairo_adly_ledger` | 露店の帳面の売り先は十一 | ハーン・ハリーリの案内か観察 | ハーンのB（正しい資料の案） |
| `eg_clue_cairo_adly_price_tag` | 裏の棚の「売約済み」の札 | ハーンの観察 | ハーンのB |
| `eg_clue_luxor_hazem_photos` | ハーゼムの写真で、舟の腹が写っているのは十艘だけ | 北行きの寝台の会話 | 寝台のB（正しい資料の案） |
| `eg_clue_cairo_bread_mark` | 毎朝のパンの、舳先の目の印 | 宿の朝のパン1 | C |
| `eg_clue_cairo_workshop_mark` | 閉じた工房の看板の、同じ舳先の目 | コプト地区の差しこみ | C |
| `eg_clue_cairo_said_scar` | サイードの手の、彫刻刀の古い傷 | 宿の朝のパン3 | C |
| `eg_clue_cairo_bakery_sign` | パン屋の看板の、舳先の目と創業の年（十五年前） | 大スフィンクスの後の差しこみ | C（正しい資料の案） |
| `eg_clue_cairo_aish` | なぞなぞの答え「アエーシ」（パン＝暮らし・命） | 大スフィンクスの対決の `# on_done:` | 読み3の条件、C |
| `eg_clue_luxor_workshop_ledger` | 工房の注文帳「十五年前、上り1の船体を弟子が修理」 | 寝台のBの `# on_done:` | C（正しい資料の案） |
| `eg_clue_cairo_third_reading` | 「舟の腹から出た金は／毎朝／窯の腹から」 | 読み3 | C |
| `eg_clue_cairo_receipt` | 上り1の腹の、サイードの受け取りの書き付け | ギザのフィナーレの `# on_done:` | C |

- C の正しい組み合わせは「注文帳の年」と「看板の創業の年」の案（十五年前の修理と、同じ年のパン窯）。書き付けの文で答えが言えてしまわないよう、書き付けは短く、謎めいた文にする（例「確かに預かりました。毎朝、お返しします」）。
- 推理クイズの資料は、見つけていなくても推理の間すぐ読める（AGENTS.md）。
- 今の会話の手がかり `eg_clue_cairo_stele_broken` は消す（夢の碑文の後半の続きの筋）。

## 7. 場面ごとの決め事

印：**残す**＝そのまま／**手直し**＝古い筋に触れる行だけ直す／**書き直し**＝ID や頭の札は使い回してよいが、中身は新しく書く／**新**／**消す**。

### カイロ

| ファイル | 場面（knot） | 決め事 | 頭の札（案） |
| --- | --- | --- | --- |
| `cairo.ink` | 人物・品物の欄 | 3章・4章のとおり | — |
| `eg_cairo_hotel.ink` | `eg_cairo_arrival` | 書き直し：前の晩。ハーゼムが宿の前で「カイロ一の案内人」を名乗る。夕方の路地の露店でヒロインが上り1に目を止め、値切って（`boat_haggle`）買う。写真を載せる | 到着（`arrivalStoryId`）。買うのは選択肢の `# item:`・`# money:` |
| | `eg_cairo_hotel_bar` | 消す | — |
| | `eg_cairo_hotel_first_night`（新） | 読み1。ハーゼム・手紙・ラシードの十倍の値・ロビーの上り4と支配人・のぞくサラーハ | `# at: hotel cairo_hotel`、`# priority: -1`、`# when: not flag eg_letter_read_1`、`# on_done: set eg_letter_read_1` |
| | `eg_cairo_bread_1`〜`_5`（新。今の `eg_cairo_hotel_morning_*` の5つと置き換え） | 宿の朝のパン。短い答えが一つずつ積もる | `# at: hotel cairo_hotel`、`# priority: +6`〜`+2`、前の一つを見た後（`# when: seen …`）。1と3に `# on_done: clue …` |
| | `eg_cairo_hotel_riddle_hint`（新） | 読み3の前で、スフィンクスがまだのときの一言 | `# priority: -2`、`# when: city luxor`・`not clue eg_clue_cairo_aish` |
| | `eg_cairo_third_reading`（新） | 読み3 | `# priority: -1`、`# when: city luxor`・`clue eg_clue_cairo_aish`・`not flag eg_letter_read_3`、`# on_done: set eg_letter_read_3`・`clue eg_clue_cairo_third_reading` |
| | `eg_cairo_hazem_swap`（新） | すり替え。選択でフラグ3つのどれか | `# priority: +7`、`# when: flag eg_letter_read_3` |
| | `eg_cairo_hotel_morning_after_deferral` | 書き直し：告白で答えを待つことになった後の朝 | 条件は告白の記録（`not couple`・`not rejected`・告白のデートを見た）で書き、`# on_done: set eg_cairo_answer_ready` |
| | `eg_cairo_date_answer` | 書き直し：彼女の返事（`kind: answer`）。場所は書くときに決める（ギザのふもとのパン屋の朝の案） | `# when: flag eg_cairo_answer_ready`・`time day` |
| | `eg_cairo_epilogue` | 書き直し：パン窯の前の結末（設計 6章のエピローグ） | 都市フィナーレの `epilogue_story` |
| `eg_cairo_depart.ink` | `eg_cairo_depart_first_night`（新） | 読み1の駅の版。ハーゼムが駅に駆けこみ、昼の列車の切符を買うラシードもいる。上り4と支配人は出さない | `# at: depart cairo`、`# priority: -5`、`# when: not flag eg_letter_read_1`、同じ `# on_done:` |
| | `eg_cairo_depart_first_hotel` | 書き直し：支配人の見送り。払えないときの夜行の座席の取り置き（`eg_cairo_manager_seats`） | 今のまま |
| | `eg_cairo_special_b_ramses_station` | 残す（ムスタファ） | 今のまま |
| | `eg_cairo_depart_first` | 書き直し：南行きの寝台。ハーゼムとラシードは昼の列車で追うと言い残す。読み2（`letter_light`）。通路のムーサの気配。関係が深まっていれば壁ごしのノック（`train_knock`） | `# priority: -1`、`# when: flag eg_letter_read_1`、`# on_done: set eg_letter_read_2`・`item eg_cairo_letter` |
| | `eg_cairo_depart_again` | 手直し：ナビールを支配人に。筋の段で一言を変える | 今のまま |
| | `eg_cairo_return_makeup` | 消す | — |
| | `eg_cairo_return_morning` | 書き直し：ルクソールのクリア後に戻った朝。サイードのパン（「おかえり、って言われた気がする」） | `# at: arrive cairo`、`# when: city luxor` |
| `eg_cairo_khan_el_khalili.ink` | 案内・観察 | 手直し：観察に帳面と値札の手がかりを足す | — |
| | `eg_cairo_khan_fanous`・`_glow` | 残す（`fanous_glow`） | — |
| | `eg_cairo_main_khan_el_khalili_battle` | 書き直し：アドリーの推理クイズB。問題3つはそのまま | `::: episode` の `when: flag eg_letter_read_1` |
| | `eg_cairo_khan_ahwa`ほか | 書き直し：カリームのアフワの天井の下り3。ムーサに見られて屋根の追いかけっこ（`rooftop_chase`）。`ahwa_intro` は場面に合えば使う | 今のまま（`+1`）、`# when: flag eg_letter_read_1` |
| `eg_cairo_citadel.ink` | 案内・カルカデ | 残す | — |
| | `eg_cairo_main_citadel_battle` | 書き直し：ラシード（時計とオベリスク）。問題3つはそのまま | `when: flag eg_letter_read_1` |
| `eg_cairo_great_sphinx.ink` | 案内 | 書き直し：ダリアをやめ、ハーゼムの盛りすぎる案内を彼女が見抜く | — |
| | `eg_cairo_main_great_sphinx_battle` | 書き直し：ラシードのなぞなぞ対決（設計 7章） | `when: flag eg_letter_read_1`、`# on_done: clue eg_clue_cairo_aish` |
| | `eg_cairo_sphinx_papyrus`・`_ring` | 手直し（`cartouche_ring`） | 今のまま |
| | `eg_cairo_sphinx_bakery_sign`（新） | 入口の向かいのパン屋の看板 | `# at: visit cairo_great_sphinx`、`# priority: +2`、`# when: flag eg_letter_read_1`、`# on_done: clue eg_clue_cairo_bakery_sign` |
| `eg_cairo_gem.ink` | 全部 | 残す | — |
| | `eg_cairo_gem_hull`（新） | クフ王の船の縫い目から「あの舟も開く」 | `# at: visit cairo_gem`、`# priority: +1`、`# when: flag eg_letter_read_1` |
| `eg_cairo_coptic_cairo.ink` | 全部 | 残す | — |
| | `eg_cairo_coptic_workshop`（新） | 方舟の天井の後、閉じた祖母の工房の前をハーゼムと通る | `+1`、`# when: flag eg_letter_read_1`、`# on_done: clue eg_clue_cairo_workshop_mark` |
| `eg_cairo_islamic_cairo.ink` | 全部 | 残す | — |
| | `eg_cairo_islamic_casing`（新） | 化粧石の伝え（`02 I6`）。問いの入口だけで、答えは言わない（ギザの問題の種明かしを先に言わない） | `+1`、`# when: flag eg_letter_read_1` |
| `eg_cairo_saqqara.ink` | 全部 | 残す | — |
| | `eg_cairo_saqqara_serdab`（新） | のぞき穴の王（`02 Q2`）。「見えない所から、ずっと見てる人」 | `+1`、`# when: flag eg_letter_read_1` |
| `eg_cairo_dahshur.ink`・`eg_cairo_tour_dahshur.ink` | 全部 | 手直し：ナビールの一行 | — |
| `eg_cairo_egyptian_museum.ink` | 案内・推理クイズB | 手直し：エドマンドを、この場面で初めて会う人にする（宿のバー・王家の谷・北行きの列車の回収を外す） | 今のまま（`when: city luxor`） |
| `eg_cairo_ibn_tulun.ink` | 全部 | 残す（`minaret_climb`） | — |
| `eg_cairo_serapeum.ink` | 全部 | 手直し：絵はがきの2か所 | — |
| `eg_cairo_giza_pyramids.ink` | `eg_cairo_finale_battle` | 書き直し：サイードの5問。答え終えたら、ヒロインが上り1を開ける（予備の `hull_open` を置ける）。中は書き付け | `::: episode eg_cairo_finale` の `when:`：`city luxor`・`episode eg_cairo_main_great_sphinx`・`episodes cairo >= 4`・`flag eg_letter_read_3`・`seen eg_cairo_hazem_swap`。`# on_done: clue eg_clue_cairo_receipt` |
| | `eg_cairo_finale_invitation` | 消す | — |
| | `eg_cairo_date_confession` | 消す（ファルーカへ移す） | — |
| `eg_cairo_nazlet_el_samman.ink`（新しい場所のファイル） | `eg_cairo_special_c_bakery` | 推理クイズC「金は、どこへ行ったのか」 | `# scene: battle`、`# at: epilogue cairo`、`# priority: -1` |
| `eg_cairo_nile_felucca.ink` | `eg_cairo_date_nile_felucca` | 手直し：アッバースの見習いの少年と、おもちゃの下り6を足す（`felucca_wind` は残す） | 今のまま |
| | `eg_cairo_date_confession`（ここへ移す） | 書き直し：帰りのファルーカで、彼女から告白する（設計 6章）。下り舟を持っていれば一行変わる | `kind: confession`、`# when: city luxor`・`seen eg_cairo_hazem_swap`・`not couple` |
| `eg_cairo_tower.ink` | 全部 | 残す（`tower_lights`。小銭の塔の伝え `03 T1` はもう入っている） | — |
| `eg_cairo_sound_and_light.ink` | 全部 | 手直し：大スフィンクスの本筋の後に出るデートで、彼女がスフィンクスの代わりに答える。ラシードがスフィンクスの代わりに問うた対決と鏡のように重なるので、重なりを呼応にする一行を足す（「今度は、わたしが答える番」） | — |
| `eg_cairo_azhar_park.ink`・`eg_cairo_muizz_street.ink` | 全部 | 手直し：マフムード・ザイナブの一行 | — |
| `eg_cairo_nmec.ink`・`eg_cairo_cloth_shop.ink` | 全部 | 残す | — |
| `eg_cairo_inserts_caper.ink` | 全部 | 消す（ファイルごと） | — |

### ルクソール

| ファイル | 場面（knot） | 決め事 | 頭の札（案） |
| --- | --- | --- | --- |
| `luxor.ink` | 人物・品物の欄 | 3章・4章のとおり | — |
| `eg_luxor_hotel.ink` | `eg_luxor_arrival` | 書き直し：朝の河岸。マフムード船長の船の下り4・下り5。「北へ帰る舟は縁起がいい」。売る気はない（ルクソールに着くときは、いつも読み2の後） | 到着 |
| | `eg_luxor_arrive_again` | 書き直し：短く | 今のまま |
| | `eg_luxor_hotel_first_morning` | 書き直し：ルクソールのパンには印がない。カイロでパンの朝を見ていなければ、その一言を出さない（`cond`） | 今のまま |
| | `eg_luxor_epilogue` | 書き直し：竜骨の写しを手帳に。サラーハがルクソールまで追ってきていた | 都市フィナーレの `epilogue_story` |
| `eg_luxor_karnak.ink` | 案内・観察 | 残す | — |
| | `eg_luxor_main_karnak_battle`・`eg_luxor_karnak_seven` | 書き直し：昼の列車で着いたハーゼムが相手。「カイロ一の案内人」の勝負で問題を出し合い、負けるとその日の名刺をくれる。スカラベのまわりの七回（`karnak_seven`）。問題3つはそのまま | 今のまま |
| | `eg_luxor_karnak_scarab_stall` | 消す（心臓のスカラベの屋台） | — |
| `eg_luxor_valley_of_kings.ink` | `eg_luxor_valley_edmund` | 書き直し：`eg_luxor_valley_rashid`。タクシー代を惜しんだラシードが、渡し船と徒歩で汗だくで着く（`04 B5`） | 今のまま（`-1`） |
| | 案内 | 手直し：ナビール・絵はがき・夢の王の墓の行 | — |
| | `eg_luxor_main_valley_of_kings_battle` | 手直し：相手はハサンのまま。そばで書きつけていたエドマンドの役を、名前の残らない職人の手に敬意を払うラシードに替える。割れた後半の続きへの結びを外し、水運びの少年の話（`02 M2`）を一言 | 今のまま |
| `eg_luxor_temple.ink` | `eg_luxor_temple_walk` | 書き直し：船長のファルーカで神殿の前へ（ユースフの馬車をやめる） | 今のまま |
| | `eg_luxor_finale_battle` | 書き直し：船長の5問（問題はそのまま）。ラシードもハーゼムも来ている | `::: episode` の `when:` は今のまま |
| | `eg_luxor_finale_keel`（新） | 竜骨の彫りを並べる（`keel_match`）→「窯」。下り4を買うか、譲られるか | `# at: finale luxor`、`# priority: +1`、`# on_done: item eg_luxor_keel_rubbing`。下り舟は選択肢の `# item:` |
| `eg_luxor_depart.ink` | `eg_luxor_depart_rashid`（新） | 足を痛めたラシードが、はじめて寝台代を払って乗ってくる | `# at: depart luxor`、`# priority: -3`、`# when: city luxor` |
| | `eg_luxor_special_b_train`（新） | 推理クイズB。ハーゼムの「全部確かめた。どれも空だった」 | `# priority: -2`、`# when: city luxor`、`# on_done: clue eg_clue_luxor_workshop_ledger` |
| | `eg_luxor_depart_first` | 書き直し：北行きの寝台の夜（今の半券の品物は残す） | 今のまま（`-1`） |
| | `eg_luxor_depart_again` | 手直し | 今のまま |
| | `eg_luxor_depart_edmund` | 消す | — |
| `eg_luxor_deir_el_medina.ink` | 全部 | 手直し：「エドマンドさんの最後の章」の一行 | — |
| `eg_luxor_hatshepsut.ink` | 全部 | 手直し：アブドゥの3か所 | — |
| `eg_luxor_balloon.ink` | 全部 | 手直し：アブドゥの一行（`balloon_spotting` は残す） | — |
| `eg_luxor_memnon.ink`・`eg_luxor_cloth_shop.ink` | 全部 | 残す（`galabeya_haggle`） | — |
| `eg_luxor_inserts_caper.ink`・`eg_luxor_inserts_cast.ink` | 全部 | 消す（ファイルごと） | — |

## 8. クイズの付け替え

| 対決 | 問題 | 決め事 |
| --- | --- | --- |
| 大スフィンクス（ラシード） | 1 鼻 | `eg_cairo_finale_sphinx_nose` を移し、`eg_cairo_great_sphinx_nose` に名を替える（出典の欄も移す） |
| | 2 碑文の石 | `eg_cairo_great_sphinx_stele_reused` を残す |
| | 3 なぞなぞ | 新 `eg_cairo_great_sphinx_aish`（`01 A1`。出典 W20 を確かめる） |
| | 消す | `eg_cairo_great_sphinx_dream_request`・`eg_cairo_great_sphinx_true_heir`（出典も） |
| ギザのフィナーレ（サイード） | 5問 | `eg_cairo_finale_builders_tombs`（パンとビール。パン屋が最初に問う）・`eg_cairo_finale_merer_diary`（石を運んだ舟）・新 `eg_cairo_finale_casing_stones`（`02 G5`）・`eg_cairo_finale_battle_place`・新 `eg_cairo_finale_gold_tunnel`（`02 G6`。千枚の金貨が、ちょうど工事代だった。最後の問いにして、C の前触れにする） |
| | 消す | `eg_cairo_finale_sand_punishment`（出典も） |
| ハーン・ハリーリ（アドリー） | 3問 | 今の3問のまま。1問目の後に推理の一段（`reasoning.roundIndex: 1`） |
| 寝台の B（ハーゼム） | 3問 | 新3問。題材は調査 `04` から選ぶ（寝台列車・ルクソール駅・ナイルの南北の旅）。足りなければ調べ足す |
| C（サラーハ） | 3問 | 新3問。題材の案：エジプトのパン（アエーシ・バラディ）、ピラミッドの町のパン焼き場（`02 G2` の AERA）、ギザのふもとの町。調べ足す |
| ほかの対決 | — | 問題はそのまま。相手が替わる対決は、問題の前置きの言葉だけ直す |

- 設計はギザの5問に `02 M6`（クフ王の船）を入れていたが、大エジプト博物館の問題 `eg_cairo_gem_boat_rebuilt` と重なるので、残す問題 `battle_place` に替えた。
- イスラーム地区の差しこみの化粧石は、ギザの `casing_stones` の入口になる。差しこみで答え（運ばれたと伝えられるが、モスクに使われたかは分からない）を言い切らない。

## 9. ミニゲームの置き場所

| ゲーム | 場面 |
| --- | --- |
| `boat_haggle`（新） | `eg_cairo_arrival` |
| `rooftop_chase`（新） | ハーン・ハリーリのアフワの差しこみ |
| `letter_light`（新） | `eg_cairo_depart_first` |
| `keel_match`（新） | `eg_luxor_finale_keel` |
| `felucca_wind` | ファルーカのデート |
| `tower_lights` | カイロタワーのデート |
| `train_knock` | `eg_cairo_depart_first`（関係が深まっていれば） |
| `karnak_seven` | カルナック神殿の対決 |
| `balloon_spotting` | 熱気球のデート |
| `fanous_glow` | ハーン・ハリーリのランタンの差しこみ |

- 寄り道を残すので、`minaret_climb`（イブン・トゥールーン）・`galabeya_haggle`（ルクソールの布屋）・`cartouche_ring`（スフィンクスのパピルスの店）も残る。`ahwa_intro` はアフワの書き直しで使えば残る。合わせて13〜14本になる。
- 予備：`hull_open`（ギザのフィナーレの、舟を開ける所）・`bread_mark`（宿の朝のパン）。作るかは、書いた台本を読んで決める。
- 置かない所：告白のデート、推理クイズの knot（今の決まりのとおり）。

## 10. データの欄の変わる所

- `cairo.data.json`：
  - `battles/catalog.json` にハーンの B と C の `reasoning`。
  - `sources` から、消した問題の出典を除き、新しい問題の出典を足す。
  - `encounters/catalog.json` の絵はがきの行を、手紙・上り舟の行に替える。
  - `tourism/catalog.json` に `cairo_nazlet_el_samman`。
  - `scenes/catalog.json` に、事実を言う新しい場面の出典。
  - `romance/date_catalog.json` の告白のデートは、ID が同じなので残す（場所がファルーカに変わる）。
- `luxor.data.json`：`battles/catalog.json` に寝台の B の `reasoning`、`tourism/catalog.json` に `luxor_station`、出典。
- `journey.ink`：5章のフラグと言葉。

## 11. 書く順

1. **カイロ（行き）**：人物・品物・フラグの欄、消すファイルと場面、手直しの行（ルクソールの手直しも含め、ビルドが通るように）、到着・読み1（宿と駅の版）・パンの朝・ハーン・シタデル・大スフィンクス・観光地の差しこみ・ファルーカの少年。新しいミニゲーム `boat_haggle`・`rooftop_chase`。
2. **寝台とルクソール**：南行きの寝台（読み2）、ルクソールの全部、北行きの寝台（B）。`letter_light`・`keel_match`。
3. **カイロ（帰り）と結末**：帰りの朝・読み3・すり替え・告白・ギザのフィナーレ・C・エピローグ・彼女の返事。
4. 声・絵・SNS の投稿の依頼書（新しい人物の絵と声：ハーゼム・ラシード・サイード・サラーハ・ムーサ・アドリー・支配人・見習いの少年・船長）。

- 1〜3は作業用の枝に push して残し、3まで書き終えてから1つの PR で取り込む（1章の「途中の版は公開しない」）。それぞれの段の終わりに `content:build` と型の確認を通す。
- この決め事（と設計）は、書きながら変えてよい。変えたときは、ここに書き足す。

## 12. 仕組みの確かめ（2026-12-07）

- 1つの品物を渡す場面は1つだけ（`content:build` の A25。場面の `# on_done: item`）。読み1は宿と駅の2つの版があるので、手紙は読み1では渡さず、南行きの寝台（1つの場面）で渡す（4章）。
- 到着の会話にミニゲームは置ける（docs/13「遊べる所」）。到着の `# on_done:` でお金は払えない（A21。断れないため）。上り舟は、到着の選択肢の `# money:`・`# item:` で買う。
- 本筋の観光地の対決を推理クイズにすることを止める検査は見当たらない（都市フィナーレの推理クイズは、インド編アーグラにある）。ハーンの本筋で書いてみて、止まったら、アドリーのふつうのクイズにし、B を同じ観光地の特殊戦（`::: story_battle`）に置く。
- まだ確かめていない：`depart cairo` の時点で、駅の版の読み1（`-5`）→ 駅の推理クイズB（`-2`）→ 寝台（`-1`）が、同じ出発の中で順に流れるか（書いたら Debug で通す）。

## 13. 書きながら変えた所（2026-12-07、段1：カイロの行き）

- **到着を二つに分けた**：`eg_cairo_arrival`（宿の前。ハーゼムの「カイロ一」の名刺。到着の札）と、`eg_cairo_arrival_stall`（新。`# scene: talk`・`# at: arrive cairo`・`# priority: +1`・`# when: money >= 400`。ハーン・ハリーリの露店で `boat_haggle` → 上り1を買う）。値は、言い値 EGP 600 から、選択肢 `rope_deal` −300・`ground_deal` −400・`her_own_deal` −350（どれも `# item: eg_cairo_up_boat`）。
- **出発の順**：`-5` `eg_cairo_depart_again`・`-4` `eg_cairo_depart_first_hotel`（支配人）・`-3` `eg_cairo_depart_first_night`（読み1の駅の版。7章の `-5` から変えた）・`-2` ラムセス駅の B・`-1` 南行きの寝台。
- **ハーンの帳面の売り先は十**（6章の「十一」から変えた）：ラシード四・支配人一・路地のアフワ一（下り3）・ルクソールの船長二（下り4・5）・アッバース一（下り6。見習いの子に）・ゆうべの娘さん一（上り1）。上り5はアドリーの娘の誕生日の贈り物（値札の「売約済み」）。上り6は、ハーゼムがはじめから露店に持ってこなかった（アドリーの受け取りは十一艘。北行きの寝台の B の種）。アドリーが「十二艘」と言うのは「十二艘で一式」だから。
- **手がかりを一つ足した**：`eg_clue_cairo_adly_shelf`（裏の棚。舟の代わりにピラミッドの置物）。帳面・値札・棚の三つをハーンの観光地の資料として登録した。
- **`ahwa_intro` は置かない**：アフワの差しこみは、天井の下り3 → ムーサ → `rooftop_chase`。ハーンのミニゲームは `fanous_glow` と `rooftop_chase`。
- **パン・パン屋の看板・工房の看板の手がかりは段3で付ける**：会話で渡す手がかりは観光地の資料として登録する決まりなので、C の場所の記録 `cairo_nazlet_el_samman` を作る段3で、`eg_cairo_bread_1`・`_3`・`eg_cairo_sphinx_bakery_sign`・`eg_cairo_coptic_workshop` に `# on_done: clue` を足す（場面の頭に書き置きの注あり）。
- **パン屋の看板の創業は 2011年**（十五年前）。段2の工房の注文帳の「上り1の船体を弟子が修理」の年と、同じ年にする。
- **鼻の問題は、段3まで二つ置く**：大スフィンクスの対決用に `eg_cairo_great_sphinx_nose`（問いの前置きをラシードに直した写し）を作った。ギザのフィナーレの `eg_cairo_finale_sphinx_nose` は、フィナーレの5問を保つため段3で新しい問題に替えるまで残す（出典も両方にある）。
- **なぞなぞの答えの手がかり** `eg_clue_cairo_aish` は、問題との結び（`relatedQuestionIds`）を空にした（対決の後で手に入る答えなので、問題を解く資料にはしない）。出典は W20（Wiktionary「عيش」）・S42（Wikipedia「Eish baladi」）。
- **言葉を一つ足した**：`eg_cairo_word_aish`（アエーシ＝パン。パン2でサイードに名を聞く）。
- **筋の対決の地図の条件**：ハーン・シタデル・大スフィンクスの `::: episode` に `when: flag eg_letter_read_1`（計画どおり）。
- **消した品物**：絵はがき（`eg_cairo_postcard_dream_stele`）・真鍮の皿（`eg_cairo_brass_dish`）と、それを出す行（セラペウム・ルクソールの宿・ギザの古い告白のデート・コプト地区）。コプト地区の下の段で待つ彼女は、絵はがきの代わりに舟を膝にのせる。
- **消した人物**：`eg_said`（時計屋）・`eg_mahmoud`・`eg_hamza`・`eg_dalia`・`eg_otto`・`eg_margaret`・`eg_cairo_caper_*`、ルクソールの `eg_harrison`・`eg_luxor_duke`・`eg_luxor_nagwa`。`eg_fathi`（ギザの古い告白）・`eg_nabil`（出発・帰りの朝）は、使う場面を書き直す段2・3で消す。
- **見習いの少年の名はヤーシーン**（`eg_cairo_felucca_boy`）。紐につけた下り6が軽く浮くのを見て、彼女が「金が入ってたら、こんなに軽く浮かない」と言う（ハーゼムの「全部確かめた」とは食い違わない）。
- **観光地の差しこみ4つ**（どれも `+1`・`when: flag eg_letter_read_1`・出典は scenes/catalog.json）：
  - `eg_cairo_gem_hull`：クフ王の船の板は草の縄で綴じ合わせてあった（Wikipedia「Khufu ship」を 2026-12-07 に確かめた）。彼女の舟の腹にも縫い目があり、端の結び目が帆の綱と同じ結び方。開けるのは、まだ。
  - `eg_cairo_coptic_workshop`：路地を曲がりそこねて、閉じた工房の前で注文帳の束を抱えたハーゼムに会う。看板の舳先の目。パン1を見ていれば、パンの印と同じだと彼女が言い、ハーゼムが笑い飛ばす。
  - `eg_cairo_islamic_casing`：白い化粧石はどこへ行ったのか、の問いだけ（1356年・スルタン・ハサンの名は言わない）。「なくなったんじゃなくて、どこかで別の物になってるのかも。……金も」。
  - `eg_cairo_saqqara_serdab`：のぞき穴の王。供える側からは王の顔が見えない。「見えない所から、ずっと見てる人もいるんだね」。パン2を見ていれば、サイードが毎朝一度だけ振り返る話。
- **手直し**：音と光のショーに「今度は、わたしが答える番」と、昼のラシードの声に似ていた、の行（古い「まどろみの声」をやめた）。アズハル公園の「マフムードさんが言ってた」→ アドリーの娘の宿題。ムイッズ通りのザイナブの行 → ルクソール神殿の門と比べる一言。ダハシュールのツアーのナビール → 支配人、絵はがきの一言 → 夢の碑文への問い。
- **段2へ回した**：タハリールの博物館のエドマンドを初対面にする手直し（ルクソールのエドマンドの場面を消す段2で、まとめて直す）。

## 14. 書きながら変えた所（2026-12-07、段2：寝台とルクソール）

- **ルクソールの到着**：駅から川岸の遊歩道へ歩き、ファルーカの日よけに下りの舟が二艘（下り4・5）結んであるのを彼女が見つける。船長マフムードは「売らない」「町の話が分かる客にだけ、舟の話をする」と言い、夕方に神殿の前の岸にいると教える。もう一度来たとき（`eg_luxor_arrive_again`、`-1`）は船長の一言だけ（三度目の読みの後・ルクソールのクリアの後・それ以外で分ける）。
- **宿の最初の朝**：屋上の朝食のパンに印がない（パン1を見ていれば「サイードさんのパンだけなんだ」）。
- **カルナック**：相手はハーゼム（「ルクソール一の案内人」。名刺の「カイロ一の」を線で消して書き足す）。スカラベの屋台はやめた。七回の数えがずれたときだけフラグ `eg_luxor_scarab_eight`（北行きのホームのラシードが読む）。
- **王家の谷**：エドマンドの代わりにラシード。差しこみ `eg_luxor_valley_rashid`（`visit` の `-1`、題「足は、ただだ」）で、渡し船と徒歩で来たラシードが墓の番のハサンに話しかけている。対決の後、ラシードが「ナビーラの工房の舟を直していたのは若い弟子だった。名は聞きもしなかった」と言う（サイードの前触れ。名は出さない）。夢の王子・絵はがきの行は消した。
- **ルクソール神殿のフィナーレ**：船長の5問（問題はそのまま、問いの前置きを船長に）。後の `eg_luxor_finale_keel`（`finale` の `+1`）で、二艘の竜骨をラシードの手帳の紙でこすり、`keel_match` で重ねると「フルン（窯）」。言葉 `eg_luxor_word_furn` を足した（出典 Wiktionary「فرن」）。下り4は3択：三百ポンドで買う／贈り物として受け取る／二艘のまま返す（竜骨の写しはどれでももらえる。品物 `eg_luxor_keel_rubbing` は頭の `# on_done:`）。
- **ルクソールのエピローグ**：竜骨の写し。ハーゼムが「窯だよ！」。ラシードは神殿から歩いて足をくじいた。サラーハが初めて名乗り、「ハーゼム様が北へ戻る夜に、わたしも乗ります。寝台で」。
- **出発の並び**：`-4` again・`-3` first・`-2` `eg_luxor_depart_rashid`（`when: city luxor`。ラシードが値段を聞かずに寝台を買う）・`-1` `eg_luxor_special_b_train`（`when: city luxor`）。どれも乗る前のホームに置いた（座席の列車にはラウンジ車がないため）。エドマンドの場面（`eg_luxor_depart_edmund`）は消した。Debug と一時のテストで、クリアの後の出発が first → rashid → B → カイロの朝の順に流れるのを確かめた。
- **北行きのホームの推理クイズB**（題「全部、確かめた」）：相手ハーゼム、サラーハがそばにいる。観光地は新しい記録 `luxor_station`（地図の出来事を持たない。画像はコルニーシュ）。資料4枚（写真＝正しい資料・昼の列車の切符・サラーハの帳面・ホームの案内板）。写真は十一艘、腹を開けているのは十艘。開けていないのは上り1（腹の板が縫いつけてあった）、写っていない一艘が上り6（鞄の中。開けてもいない）。サラーハは帳面に書くが、取り立てに含めない。問題は T3（なぜ南が「上」か）・T2（帆の字。Gardiner P2「上流へ行く」／P1「下流へ行く」を Wikipedia「List of Egyptian hieroglyphs」で確かめた）・T1（クック社の船団）。第1問の後、パン2を見ていれば、彼女が「サイード」がパン屋さんの名と同じだと言い、ハーゼムが綴りの違う別の言葉（幸せ／上の土地）だと返す（Wikipedia「Saʽid」「Upper Egypt」で確かめた）。
- **工房の注文帳**：B の第2問の後、ハーゼムが注文帳を出し、「2011年。上り1、船体の修理。縫い直し。弟子」の行を彼女が写真に撮る。手がかり（`eg_clue_luxor_workshop_ledger` の予定）は、C の場所の記録 `cairo_nazlet_el_samman` を作る段3で、B の頭の `# on_done: clue` として足す。
- **消したフラグ**：`eg_luxor_scarab_walked`・`eg_luxor_temple_stayed`・`eg_luxor_temple_lectured`・`eg_luxor_yusuf_returned`・`eg_luxor_let_edmund_write`・`eg_luxor_train_quarrel`。言葉 `eg_term_heart_scarab` も消した。`eg_letter_read_3` は登録だけ先にした（段3で立てる）。
- **カイロ側の最小の手直し**（段3で書き直す所の手前まで）：帰りの朝の仲直り `eg_cairo_return_makeup` を消し、帰りの朝 `eg_cairo_return_morning` の `not flag eg_luxor_train_quarrel` を外した。ギザのスカラベのお守りと七回の行、宿の木の舟（`eg_luxor_boat_model`）の分かれ道を消した。タハリールの博物館のエドマンドを初対面にした（谷で墓の番のハサンに話を聞いている。彼女が谷でハサンに会っていれば名でつなぐ）。
- **わき道の手直し**：気球・ハトシェプスト（アブドゥ → ハーゼム）、デイル・エル＝メディーナ（エドマンド → ラシード）。王家の谷の地点のひと言と、ルクソールの夜のひと言（絵はがき → 舟を枕もとに）を替えた。
- **仕組み**：都市のフィナーレの時点の場面（`# at: finale …`）を Debug のミニゲームの部屋とテストで開く口を足した（`startFinaleInsertScene`。docs/13 6.3）。エジプト編の時点のクイズのテスト（`journeys/egypt/tests/moment-quiz.test.ts`）の期待を、段1の駅の読み1を足した並びに直した。
- **段4へ回す**：曲 `eg_ritual` を鳴らす所がない（段1の大スフィンクスの書き直しで外れた。注意 `Unused track`）。声の配役（`cast.json`）に消した人物が残っている。

## 15. 書きながら変えた所（2026-12-07、段3：カイロの帰りと結末）

- **帰りの朝**（`eg_cairo_return_morning`、`arrive cairo` の `-1`）：支配人「ロビーは、静かでございます。今のところ」。パン1を見ていればサイードがパンを渡しに来る（ルクソールの宿の朝を見ていれば、印のないパンの話につなぐ）。見ていなければ、パンの匂いの一行だけ。古いナビールの場面は消した。
- **宿の夜と朝の並び**（帰ってから）：`-2` なぞなぞの答えの手がかり（`eg_clue_cairo_aish`）をまだ持っていないときのひと言 → `-1` 三度目の読み（`eg_cairo_third_reading`。竜骨のフルン＋なぞなぞの答えの「毎朝」で、手紙が「舟の腹から出た金は／毎朝／窯の腹から」と読める。`eg_letter_read_3` を立て、手がかり `eg_clue_cairo_third_reading` を渡す）→ 眠る → 朝 `+1` 告白を保留した後の朝 → `+2..+6` パン → `+7` すり替え（`eg_cairo_hazem_swap`）。
- **すり替え**：ハーゼムがお茶をこぼして舟をすり替える。偽物は結び目がただの結びで、塗りが乾いていない。彼女の「……今の、少し悲しかった」。3択（彼女に決めさせる／二人で問いただす／怒る）でフラグ `eg_cairo_swap_her_call`・`_together`・`_angry` を立て、エピローグの一言を分ける。最後に支配人がラシードの書き置きを持ってくる（「夕方、ギザの台地の端で、集めた舟をすべて並べる。／開けるなら、全部の前で」）。
- **ギザのフィナーレ**（題「窯が焼き上がるまで」、相手はサイード）：地図に出る条件は、ルクソールのクリア・大スフィンクス・カイロの筋の対決4つ・`eg_letter_read_3`・すり替えを見たこと。夕方の台地の端に布を敷き、ラシードの4・支配人の上り4・ハーゼムの上り6・（持っていれば）下り4を並べる。ハーゼムが刃物を出したところへ、サイードが自転車で来る（パン2を見ていなければ、名は `# cutin: name` で出す）。「縫い目は、刃物で切るものじゃない。ほどくものだ」がナビーラの夫（師匠）の口ぐせで、サイードが十五年前に工房を出た弟子だと分かる。窯が焼き上がるまでの四十分、工房の決まり（刃の前に問い）で5問。問題は builders_tombs・merer_diary（問いの前置きをパン屋に）・新しい `eg_cairo_finale_casing_stones`（化粧石はどこへ。1356年のスルタン・ハサンは伝承として書く）・battle_place・新しい `eg_cairo_finale_gold_tunnel`（マアムーンの穴と千枚の金貨の伝承）。古い sphinx_nose・sand_punishment の問題と、ダリア・ファトヒー・古い告白のデートは消した。
- **舟を開ける**（`eg_cairo_finale_hull`、`finale cairo` の `+1`）：サイードは窯へ帰った後。彼女が「わたしが決めて、わたしが開ける」と縫い目をほどく。腹に金はなく、書き付け「確かに預かりました。毎朝、お返しします」（署名の代わりに目の絵、日付なし）が出る。手がかり `eg_clue_cairo_receipt` は頭の `# on_done:`。サラーハ「明日の朝、確かめに参ります。舳先の目の印の、パン屋へ」。ミニゲーム `hull_open` は作らないことにした（縫い目をほどく手つきは文で書き、3択で手の貸し方を選ぶ）。
- **推理クイズC**（`eg_cairo_special_c_bakery`、題「金は、どこへ行ったのか」、相手は取り立て屋サラーハ）：`# at: epilogue cairo` の `-1`、夜明け前のふもとのパン屋。場所の記録は新しい `cairo_nazlet_el_samman`（地図の出来事を持たない。画像はギザ）。資料5枚（パンの焼き印・工房の看板の印・サイードの手の傷・パン屋の看板の創業2011年・工房の注文帳の2011年）から、正しい組は看板と注文帳。サラーハの主張「預かった、と書いた方がいる。ならば金はその方のところにある」に、金が2011年にこの窯になった、と返す。問題は新しい3つ（パンの砂と歯・1977年のパン暴動・舟の目）。成功の後、サイードがナビーラとの約束と金の腕輪の話をし、「毎朝、焼くこと」が返済だと言う。資料の手がかりは、パン1（焼き印）・パン3（手の傷）・大スフィンクスの差しこみ（看板）・コプト地区の工房（看板の印）・北行きのホームの B（注文帳）の頭の `# on_done: clue` で渡す。注文帳の手がかりは、段2で予定した `eg_clue_luxor_workshop_ledger` ではなく、カイロの場所の記録に属するので `eg_clue_cairo_workshop_ledger` とした。
- **エピローグ**（`eg_cairo_epilogue`）：場所の決まりで宿のファイルに置き、背景はギザ（パン屋の背景は段4）。ハーゼム「……ばあちゃん、全部わかってて売らせたんだ」。サイード「明日の朝、四時に来い」。ラシードは言い値で舟を買い、サラーハは「返済の予定：毎朝のパンの売り上げから。」と書いて最初のパンを買う。彼女が舟を縫い直し、最後の結び目をサイードが直す。結びは、恋の結末（交際・断られた・告白のデートを見た・それ以外）で分ける。
- **告白**（`eg_cairo_date_confession`、題「行きは風、帰りは」）：ナイルのファルーカに置いた（すり替えの後、交際前）。アッバースの舟。ルクソールの風のデートを見ていれば、その話につなぐ。下り4を持っていれば「わたしのは南へ行く舟。あなたのは北へ帰る舟」。結果の3つ（言う・まだ・恋ではない）それぞれに3択。保留の答えは屋上（`eg_cairo_date_answer`）で、保留の翌朝にサイードが届ける三行の書き付け（「預かった。……渡した」）の後、昼に出る。
- **フラグ**：`eg_cairo_haggled` は到着の夜の露店で舟を値切った印に付け替えた（布の店・ハーンのひと言が読む）。消したのは `declined_perfume`・`haggled_up`・`her_invitation`・`wrote_stele`・`slept_after_deferral`・`wrote_at_desk`。足したのは `eg_cairo_swap_her_call`・`_together`・`_angry`・`eg_cairo_answer_ready`。
- **消した人物**：`eg_fathi`・`eg_nabil`（段1で予定したとおり）。
- **彼女のひと言**：大スフィンクス・ギザのフィナーレの後・ハーンの値切り・夜のひと言の、絵はがき・ダリアの行を新しい筋の行に替えた。サッカラの「絵はがき一枚で」を「夜の露店で、小さな舟を一艘買っただけ」にした。
- **仕組み**：Debug とテストで都市をクリアまで進める道具（`src/dev/scenario-builders.ts` の `playCityToFinaleResult`）は、次のクイズがないとき、宿で休んで夜と朝の場面を進めてから探し直す（3晩まで）。カイロのフィナーレが宿の三度目の読みとすり替えを待つため。
- **段4へ回す**：パン屋の背景。新しい人物の声・絵・SNS の依頼。`cast.json` の消した人物。曲 `eg_ritual`。

## 16. 寄り道の点検（2026-12-07、段3の後）

ユーザーの依頼「寄り道は本当に全く重ならないか、自然かどうかも調べて」で、寄り道をカイロとルクソール・宿・駅に分けて読み直した。後から足した突飛な人物（怪盗・調査員・冒険家・マッドサイエンティスト・マフィアのボス・アメリカ人）は、台本のどこにも残っていない。直すときも、寄り道の人物と話の芯は残し、その手の人物の話にはしない。

**本筋と重なっていたので外した所**
- イスラーム地区：アマルが「同じスルタンがピラミッドの白い石を運ばせた」とギザのフィナーレの問題の答えを先に言っていた。祖母の問いに「そう書いた本は見たことがない」とだけ返す形にし、差しこみは祖母の問いを受けて始める。
- ラムセス駅のムスタファの締め「どれも、なくなってはいない。場所が変わっただけで」は結末の言い方なので、彼の売り場の話にした。
- タハリールの博物館：イドリースの「毎朝片づける」が書き付けの「毎朝、お返しします」と重なるので「毎朝」を外し、地図に出る条件をルクソールのクリアの後から `episodes cairo >= 2` に緩めた（結末の直前に寄らない）。
- 大エジプト博物館の舟の腹の縫い目の一言「ほどく人のことも考えて縫ってる」を外した（職人Mの書き付けの直後で、舟の腹の書き付けが先に読める）。代わりにギザで書き付けが出た後、博物館のクイズを遊んでいれば、像の耳の裏の書き付けを思い出す一言を置く。
- タワーのムニールの見た目（白い口ひげ・帽子）がラシードと同じなので、分厚い眼鏡にした。
- ムイッズ通りのハナーンの「糸代の借り」を、裾の縫い方の言い合いにした（ハーゼムの借金と重ねない）。
- メムノンのガマールの「帳面」を「ノート」に、王家の谷のハサンの「帳面」を「記録簿」にした（帳面はサラーハの目印）。

**不自然だったので直した所**
- ラムセス駅の推理クイズの後で列車が二度発車していた。クイズは乗る前のホームで終え、夕刊を窓へ投げこむ所は南行きの寝台の発車の後（`cond("battle eg_cairo_special_b_ramses_station")`）に移した。宿で休まずに発った道では、ハーゼムとラシードが少し先で言い合っている一行を置いた。
- ファルーカの告白が、ふだんのファルーカのデートを遊んだ前提で書かれていた。初めて乗る道を書き分け、ふだんのデートは告白の後に出ないようにし、ルクソールの後なら船頭の頼みを言い換える。
- 告白の返事を待つ朝とパンの朝が重なっていた（彼女は屋上で待っているのに食堂にいる）。名前付きの条件 `eg_cairo_answer_waiting` で、書き置きの朝から返事のデートまではパンを出さない。
- ハーゼムとラシードの「明日の昼の列車」では、ルクソールの1日目のカルナックと王家の谷に間に合わない。「このあとの、いちばん安い座席の夜行」で追う形にした（切符の資料も「座席の夜行の切符」）。
- 手紙をまだ知らない時（読み1の前）の台詞：セラペウムの「手紙の読めない所」、サッカラの「舟一艘で、こんな所まで」を読み1で言い分けた。ダハシュールのツアーの「どっちが上？」は、読み1の後なら彼女が先に答える。ファルーカの見習いの子の上り舟・下り舟の話を聞いていれば、読み1で彼女がそれを思い出す。
- 音と光のショー：古い筋の「明るいうちに、もう一度ここに来たい」を外し、「昼」を「スフィンクスの前で」などにした。
- コプト地区の差しこみの頭に、祈る人を撮ってしまった後の沈んだ様子を置き、調子を落とした。
- 古い筋の名残：ハトシェプストの「カルナックの番人さん」→ハーゼム、付けひげのデートの「審判」「英語のクイズ」、熱気球の「今朝もスカラベを数えてる」、北行きの「なぞなぞの続き」→手紙の続き、ルクソールのエピローグの「二艘並んでた」（下り舟をもらった道を書き分け）、パン1の「昨日の舟」、大スフィンクスのひと言「後半が割れた石」、ルクソールの布屋に到着の夜の値切りの一言。
- データ：使わない背景 `eg_bg_cairo_hotel_bar` の登録を外し、曲の説明（`eg_ritual`・ムスタファの曲）とフラグ `eg_cairo_scarf_self` の説明を今の台本に合わせた。

**残したもの**：ラムセス駅の「偽物を先に走らせた」（すり替えを先に明かさない）。布の店の `requires: flag eg_cairo_haggled`（今はいつも立つが、害はない）。

## 17. 古い筋の名残の再点検（2026-12-07、寄り道の点検の後）

前の筋（8cc3e16）の人物・品物・フラグの名前とIDを、台本・データ・コードの全体で探し直した。台本の文に古い人物は残っていない（残るのは、作り直しの経緯を書いた注と、実在の地名の「サイイダ・ザイナブ」だけ）。見つけて直したもの：
- 地図の出来事の題（`travel.events` の `titleJa`）が、前の筋の題のままだった5件を、今の台本の `title:` にそろえた：大スフィンクス「スフィンクスに代わって」、シタデル「値段を間違えた取引」、アズハル公園のデート「がれきに一本」、カルナック「ルクソール一の案内人」、ルクソールのフィナーレ「分かる客」。
- ダハシュールのツアーの売り手「宿の受付」（前の筋の受付ナビールの紹介）→「宿の支配人」（朝の場面で手を振るのは支配人）。
- 博物館の前庭の庭師の説明から「毎朝」を外した（毎朝はパンのサイードの言葉。§16）。
- コード：旅行編の場面のテストが、消した品物 `eg_cairo_postcard_dream_stele` と人物 `eg_nabil` を使っていた → 今の持ち歩く品物 `eg_cairo_up_boat` と `eg_cairo_hotel_manager`。ミニゲーム `karnak_seven` の説明の古いフラグ `eg_luxor_scarab_walked` → 今の `eg_luxor_scarab_eight`（数えがずれた道で立つ）。

**残したもの**：`scripts/voice-script.test.ts` の `eg_dalia`・`eg_zaynab` は、テストの中だけの作りものの人物で、台本を読まない。声・絵の依頼の記録（`authoring/voice`・`authoring/art-requests`）の古い人物は段4で片づける。

### 17の続き：もう一度探して見つけたもの

登録したのに使っていない物と、遊ぶ日によって合わなくなる言い方を探した。
- 使っていない登録を外した：人物 `eg_cairo_tour_guest`（団体の客。前の筋の大スフィンクスとフィナーレの声）、背景 `eg_bg_luxor_ferry`（ナイルの渡し船。前の筋のルクソールのエピローグ）、曲 `eg_ritual`（前の筋の大スフィンクスのまどろみ。§14・§15 で段4へ回していたもの。曲のファイルと出典も消した。`authoring/sound/README.md` に記録）。
- ハーン・ハリーリの本筋は「ゆうべ舟を買った露店」と書いていたが、地図に出る条件は読み1だけで、3日目以降やルクソールから戻った後にも遊べる。「ゆうべ」を「着いた晩」「あの晩」に替え、アドリーの帳面の「ゆうべの娘さん」を「値切りの娘さん」にした。
- カルナックのハーゼムの「着いたばかり！」は、ルクソールの1日目（`day <= 1`）だけにし、2日目からは「着いてから、まだ腰が痛い」にした。名刺の「今朝、列車の中で書いた」は「列車の中で書いた」。対決の説明は「着いたばかり」→「追いかけてきた」。
- パン屋の推理クイズCのサラーハの「ゆうべの紙」→「舟の腹から出た紙」（エピローグをいつ始めても合う）。
- アズハル公園のデートの思い出の説明「かけらと一緒に苗木を植えた」は、かけらを庭師に渡す道と合わないので、「かけらが一つ出て、その穴に苗木を植えた」にした。

- 前の筋の設計（`STORY_DESIGN.md`・`REWRITE_20261130.md`・`EXPANSION_DESIGN.md`）と SNS の下書き（`posts/`）の頭に、今の筋ではないことの注を付けた（SNS の下書きは段4で今の筋に合わせて書き直す）。

**残したもの**：ハトシェプストの親子の「英語のクイズを出し合う」は、二人の旅の遊びで、ゲームの英語の仕組み（2026-12-04 に外した）とは別のもの。フラグ `eg_cairo_rana_called`・`eg_cairo_train_class_elite`・`_standard` は前の筋のころから読む場面がなく（SNS の下書きのため）、筋の名残ではない。
