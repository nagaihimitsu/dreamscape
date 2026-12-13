INCLUDE modules.ink
-> DONE

// カイロの出発（ルクソールへ。南行きの夜行列車）と、ルクソールからカイロへ戻った朝。どれも時点の差し込み（# at: depart cairo・arrive cairo）。
// 設計：journeys/egypt/authoring/drafts/remake_20261207/DESIGN.md（6章「カイロ（行き）」の南行きの寝台）と SCENE_PLAN.md（2章・7章）。
// 宿のファイルとは別の差し込みのファイル（宿の場面ではなく、駅と列車の場面なので）。
// 南行きの初めての出発は、4つの場面に分けた。出発の時点の番（小さいほど先）：
//   -5 eg_cairo_depart_again（2回目から） → -4 eg_cairo_depart_first_hotel（宿の支配人と切符）
//   → -3 eg_cairo_depart_first_night（宿で一度も休まずに発ったときだけ。駅で、手紙の一度目の読み）
//   → -2 eg_cairo_special_b_ramses_station（ホームのムスタファ。時点の推理クイズB） → -1 eg_cairo_depart_first（列車の夜）。
// 【書き直し中（2026-12-07）】戻った朝（eg_cairo_return_*）は、2026-11-30 の稿のまま（SCENE_PLAN.md 11章の3で書き直す）。
//
// 運賃（2人分、EGP）：調査 research/egypt-luxor-transport-20261129/README.md の B3（Seat61 の外国人の片道運賃を、2026-11-15 の
// 銀行の売りの値 53.84 で換えた値）。寝台 Elite 2人で1室 $250 ≈ 13,460／standard 2人で1室 $220 ≈ 11,845／
// standard 1人で1室ずつ $150×2 ≈ 16,150／夜行の座席（Talgo の2等）$75×2 ≈ 8,080。最後のバランス調整で決め直す。
// どの運賃も払えないとき（cond("money >= 8080") が偽）だけ、宿の支配人が宿の名前で押さえておいた座席で、払わずに乗れる（2026-11-29 に決めた）。
// 前振り：到着の場面で、ハーゼムが「夜の寝台列車で、ひと晩。行って、また戻ってこられる」と言っている。
// 払える額が足りない選択肢は、ゲームが灰色にして選べなくする（いちばん安い座席は、cond で分けた道では必ず選べる）。
// 選んだ席は eg_cairo_train_class_<elite|standard|single|seat> のフラグに残す（北行きの列車の場面・SNS が読む。ルクソールの担当）。
// 行き来するたびに立つので、2回目からはフラグが前の回の席を表すこともある。この場面の中の分かれ道は、フラグではなく選んだ選択肢の行き先で分ける
// （初めての出発の列車の夜だけは、その回に初めて立つので、フラグを読んでよい）。

// 【出発・初めて（1）宿】宿の支配人の見送りと、切符の席選び。駅へ向かう所で終える。
// 切符の買い方（電話・窓口・メール）は台詞で言わない（寝台と座席で違い、座席は前もって買う決まりがあるため：調査 B3）。
// 手紙の一度目の読みを宿で見たか（flag eg_letter_read_1）で、支配人の一言だけ変える（見ていなければ、駅の版 eg_cairo_depart_first_night が続く）。
// 支配人の取り置きの座席は、困った客への宿の昔からの決まり（返す相手は支配人ではない）。
=== eg_cairo_depart_first_hotel ===
# scene
# at: depart cairo
# priority: -4
# when: not seen eg_cairo_depart_first
# person: eg_cairo_hotel_manager
# background: eg_bg_cairo_hotel
# speaker: narrator
出かける前、帳場の台で、支配人が宿帳の新しい行に「ルクソール」と書いた。
# speaker: eg_cairo_hotel_manager
お部屋は、このままにしておきます。お戻りの朝まで
{ cond("flag eg_letter_read_1"):
    # speaker: eg_cairo_hotel_manager
    それから……ハーゼムさんには、お二人の発つ時刻を、お伝えしておりません
    # speaker: eg_cairo_hotel_manager
    お伝えしなくても、駅には来るでしょうが
    # speaker: heroine
    # emotion: teasing
    # voice: eg_cairo_depart_first_hotel_001
    ……来ますね。たぶん、走って
}
# speaker: narrator
# photo: eg_album_c477 # photo_caption: バッグの口からのぞく帆の先
{heroine_name}は、胸のバッグを確かめた。口から、舟の帆の先が少しだけのぞいている。
# speaker: heroine
# emotion: smile
# voice: eg_cairo_depart_first_hotel_002
寝台列車の切符、支配人さんに取り方を教わったの。……席の種類が、いくつかあるみたい
# speaker: heroine
# voice: eg_cairo_depart_first_002
どれにする？
{ cond("money >= 8080"):
    -> tickets
- else:
    -> reserved_seats
}
= tickets
* [寝台、新しく直した車両。二人で一部屋 # option: elite_twin]
    # money: -13460
    # set: eg_cairo_train_class_elite
    # set: eg_cairo_met_samir
    # speaker: heroine
    # reaction: heroine,surprised,sparkle
    # voice: eg_cairo_depart_first_003
    新しい車両！　……いいの？　なんだか、もう、わくわくしてきた
    -> leave
* [寝台の車両。二人で一部屋 # option: standard_twin]
    # money: -11845
    # set: eg_cairo_train_class_standard
    # set: eg_cairo_met_samir
    # speaker: heroine
    # emotion: smile
    # voice: eg_cairo_depart_first_004
    二人で一部屋。……うん。寝台車って、一度乗ってみたかったんだ
    -> leave
* [寝台の車両。一人ずつ一部屋 # option: standard_single]
    # money: -16150
    # set: eg_cairo_train_class_single
    # set: eg_cairo_met_samir
    # speaker: heroine
    # reaction: heroine,surprised,question
    # voice: eg_cairo_depart_first_005
    一人ずつ？　……気を遣ってくれた？
    # speaker: heroine
    # emotion: smile
    # voice: eg_cairo_depart_first_hotel_003
    ありがとう。でも、二部屋ぶん、高かったんじゃない？
    -> leave
* [夜行の座席の列車 # option: night_seat]
    # money: -8080
    # set: eg_cairo_train_class_seat
    # speaker: heroine
    # emotion: smile
    # voice: eg_cairo_depart_first_007
    座ったまま一晩。……うん、いいと思う。浮いた分で、ルクソールで何かおいしいもの食べよう
    -> leave
= reserved_seats
# speaker: heroine
# reaction: heroine,worried,sweat
# voice: eg_cairo_depart_first_008
あれ……どの席も、今の旅行予算じゃ足りない
# speaker: narrator
# photo: eg_album_c478 # photo_caption: 手帳の数字とにらめっこ
彼女が手帳の数字とにらめっこしていると、帳場の向こうで、支配人が小さく咳ばらいをした。
# speaker: eg_cairo_hotel_manager
失礼。聞こえてしまいました
# speaker: eg_cairo_hotel_manager
夜行の座席を二つ、毎晩、宿の名前で押さえてございます。お代は、宿の積み立てから
# speaker: eg_cairo_hotel_manager
先代の支配人のころからの決まりです。昔、財布をすられたお客さまがいらしてから
* [「ありがとうございます。使わせてください」 # option: manager_seats]
    # set: eg_cairo_train_class_seat
    # set: eg_cairo_manager_seats
    # speaker: eg_cairo_hotel_manager
    お返しは、わたくしにではなく。いつか、どこかで困っているどなたかに
    # speaker: heroine
    # reaction: heroine,shy,sweat
    # voice: eg_cairo_depart_first_hotel_004
    ……借りができちゃった。返す相手が支配人さんじゃないの、ちょっと不思議
    -> leave
= leave
# speaker: narrator
支配人は宿帳を閉じ、玄関の扉を、二人が出るまで押さえていた。
# speaker: eg_cairo_hotel_manager
どうぞ、お静かな旅を。……できれば
-> END

// 【出発・初めて（2）駅】手紙の一度目の読みの、駅の版（設計 5章の読み1、SCENE_PLAN.md 2章）。
// 宿で一度も休まずに初めて発ったときだけ（宿の最初の夜 eg_cairo_hotel_first_night を見ていない）。同じフラグ eg_letter_read_1 を立てる。
// これがあるので、ルクソールに着くときは、いつも読み1と読み2の後になる（読み2は列車の夜。そちらは # when: flag eg_letter_read_1）。
// 宿の版から、ロビーの上り4と支配人の押し問答を抜いた。ほかの意図は同じ：①ハーゼムの知らせ（祖母ナビーラが先週亡くなり、手紙が見つかった。
// お茶で半分読めない） ②一度目の読み「金は／舟の腹／十二」 ③十二艘は先月ハーゼムがアドリーに売った ④写真を見たラシードの十倍の値と、
// 彼女の「売りません」 ⑤最後の行はナビーラのなぞなぞの癖で、答えを知るのはラシード（スフィンクスの前でなら） ⑥帳面の男（サラーハ）。
// ラシードは写真を見て宿へ行き、支配人から「駅へ」と聞いて、タクシーに乗らずに歩いて来た（頑固者の癖の最初の見せ場）。
// 主人公の3択はどれも正解にしない（宿の版と同じ選択肢の ID とフラグ）。
=== eg_cairo_depart_first_night ===
# scene
# at: depart cairo
# priority: -3
# when: not flag eg_letter_read_1
# on_done: set eg_letter_read_1
# person: eg_hazem
# person: eg_rashid
# background: eg_bg_cairo_station
# speaker: narrator
上エジプト駅。ホームへ下りる階段の上で、切符を確かめていたときだった。
# speaker: eg_hazem
# se: footsteps_run
待って！　……待って、乗る前に！
# speaker: narrator
# photo: eg_album_c480 # photo_caption: 階段を二段ずつ
ハーゼムだった。人の波を肩で割って、階段を二段ずつ上がってくる。手に、茶色いしみの広がった封筒を握っていた。
# speaker: heroine
# reaction: heroine,surprised,exclamation
# voice: eg_cairo_depart_first_night_001
ハーゼムさん？　どうして、ここに
# speaker: eg_hazem
宿で聞いた。支配人は教えてくれなかったけど、顔に書いてあった
# speaker: narrator
彼は手すりにつかまって息を整え、それから、ぽつりと言った。
# speaker: eg_hazem
ばあちゃんが、死んだんだ。先週。……今日、工房を片づけてたら、これが出てきた。ぼくあての手紙
# speaker: heroine
# emotion: worried
# voice: eg_cairo_depart_first_night_002
……お祖母さまが。ごめんなさい、知らなくて
# speaker: eg_hazem
いいんだ。いい年だった。九十一。最後まで、口が悪かった
# speaker: narrator
封筒から出てきた便せんは、半分以上が、薄い茶色ににじんでいた。
# speaker: eg_hazem
読んでる途中で、お茶をこぼした。……ぼくが
# speaker: heroine
# emotion: teasing
# voice: eg_cairo_depart_first_night_003
……読んでる途中で
# speaker: eg_hazem
緊張すると、手が動くんだ。ばあちゃんの字は、怒ってる時の字だったから
# speaker: narrator
# photo: eg_album_c481 # photo_caption: ホームの灯りの下の、にじんだ手紙
ホームの灯りの下で、にじまなかった字だけが、ぽつりぽつりと残っていた。
# speaker: narrator
# letter: letter
金は
# letter: letter
舟の腹
# letter: letter
十二
# speaker: heroine
# emotion: serious
# voice: eg_cairo_depart_first_night_004
金は、舟の腹……十二
# speaker: eg_hazem
じいちゃんは、舟大工だった。死ぬ前に、模型の舟を十二艘彫った。上りの舟と下りの舟、二つで一組の、六組
# speaker: eg_hazem
昔の墓には、そういう舟を二つ一組で入れたんだって
# speaker: eg_hazem
帆を上げて南へ上る舟と、帆を下ろして北へ下る舟。死んだ人が、どっちへも行けるように
{ cond("done eg_cairo_date_nile_felucca"):
    # speaker: heroine
    # emotion: surprised
    # voice: eg_cairo_depart_first_night_005
    ……ファルーカの見習いの子も、同じこと言ってた。上る舟と、下る舟
}
# speaker: eg_hazem
ばあちゃん——ナビーラは、その十二艘を四十年、工房に飾ってた。一艘も売らなかった
# speaker: eg_hazem
……先月、ぼくが売った。十二艘とも。借金があって
# speaker: heroine
# emotion: surprised
# voice: eg_cairo_depart_first_night_006
アドリーさんのお店に……？
# speaker: eg_hazem
ばあちゃんは、止めなかった。「舟は運ぶためにある。飾るためじゃない」って
# speaker: narrator
ハーゼムの目が、{heroine_name}の胸のバッグへ行った。帆の先が、のぞいている。
# speaker: narrator
# photo: eg_album_c482 # photo_caption: バッグの上から舟を押さえる手
彼女の手が、バッグの上から、そっと舟を押さえた。
# speaker: narrator
階段の下から、ゆっくりした足音が上がってきた。
# speaker: narrator
# photo: eg_album_c483 # photo_caption: 歩いてきた老人の額の汗
白い口ひげの老人だった。仕立てのいい背広に、白く埃をかぶった靴。額に、汗が光っている。
# speaker: eg_rashid
# unnamed
宿から、歩いてきた。タクシーは、四十ポンドと言った。距離からすれば、三十が正しい値段だ
# speaker: eg_hazem
# reaction: heroine,surprised,sweat
ラシードさん……
# speaker: eg_rashid
# cutin: name
ラシードだ。手仕事の模型を集めている。ナビーラの工房の客を、四十年やった
# speaker: eg_rashid
お嬢さん。あなたが載せた舟の写真を見た。あの綱は、あの人の亡くなったご主人の結び方だ。間違いない
# speaker: eg_rashid
十二艘のうち、わたしはもう四艘、持っている。……その一艘を、譲っていただきたい。払った値の、十倍で
# speaker: eg_hazem
# photo: eg_album_c484 # photo_caption: 「二十倍！」（駅の版）
二十倍！　……と言いたいが、いまは持ち合わせがない！
# speaker: eg_rashid
君には聞いていない
# speaker: narrator
乗り場の番線を告げる放送が、頭の上を流れていった。{heroine_name}が、こちらを見た。
* [「売ってもいいんじゃない？」 # option: suggest_sale]
    # set: eg_cairo_suggested_sale
    # speaker: heroine
    # emotion: serious
    # voice: eg_cairo_depart_first_night_007
    ……わたしの舟だよ
    # speaker: heroine
    # voice: eg_cairo_depart_first_night_008
    一緒に考えてくれるのは、うれしい。でも、決めるのは、わたしにさせて
    -> refuse
* [「君の舟だよ」 # option: her_boat]
    # rel: trust +1
    # speaker: heroine
    # emotion: smile
    # voice: eg_cairo_depart_first_night_009
    うん。……ありがとう。言ってもらえると、言いやすい
    -> refuse
* [黙って、彼女の手の中の舟を見る # option: look_at_boat]
    # speaker: heroine
    # emotion: shy
    # voice: eg_cairo_depart_first_night_010
    ……見ないで。手が、ちょっと震えてるの
    -> refuse
= refuse
# speaker: heroine
# emotion: serious
# voice: eg_cairo_depart_first_night_011
# photo: eg_album_c486 # photo_caption: 「売りません」（駅の版）
売りません
# speaker: heroine
# voice: eg_cairo_depart_first_night_012
初めて自分で選んで、自分で値切って買ったんです。……中に何が入っていても、入っていなくても
# speaker: eg_rashid
値段とは、約束だ。約束より一ポンドでも高いなら、わたしは歩く。……今夜は、売り手がいない。それだけのことだ
# speaker: narrator
ハーゼムが、便せんのいちばん下を指さした。にじんだ茶色の中に、短い行が一つ、字の形だけ残っている。
# speaker: eg_hazem
最後の行が、どうしても読めない
# speaker: eg_rashid
……見せなさい
# speaker: narrator
# photo: eg_album_c487 # photo_caption: ホームの灯りにかざす最後の行
ラシードは便せんをホームの灯りにかざし、すぐに下ろした。口ひげの下で、何かが笑った。
# speaker: eg_rashid
読めなくていい。これは、あの人のなぞなぞの書き方だ。四十年前、わたしに出して、わたしが、とうとう解けなかったなぞだ
# speaker: heroine
# emotion: surprised
# voice: eg_cairo_depart_first_night_013
答え、知ってるんですか
# speaker: eg_rashid
問いは覚えている。答えは、あの人が教えずに逝った
# speaker: eg_rashid
知りたければ、ギザへ来なさい。スフィンクスの前でなら、問うてもいい。……あそこでは、なぞで決めるのが筋だ
# speaker: narrator
# photo: eg_album_c488 # photo_caption: スーツケースの陰に隠れる友だち
そのとき、ハーゼムが急に、{heroine_name}のスーツケースの陰にしゃがんだ。
# speaker: narrator
ホームを、きちんと髪を分けた男が歩いてくる。わきに、分厚い帳面。乗客の顔を、一人ずつ確かめるように見ている。
# speaker: eg_salah
# unnamed
失礼。……ハーゼムという青年を、見かけませんでしたか
# speaker: heroine
# emotion: worried
# voice: eg_cairo_depart_first_night_014
……いえ
# speaker: eg_salah
# unnamed
そうですか。……ご旅行、お気をつけて
# speaker: narrator
帳面の男は、丁寧に頭を下げて、階段を下りていった。スーツケースの陰から、ハーゼムが、ゆっくり立ち上がった。
# speaker: eg_hazem
友だち。……たぶん、カイロでいちばん熱心な
# speaker: heroine
# emotion: teasing
# voice: eg_cairo_depart_first_night_015
……スーツケースの陰に隠れる友だち？
# speaker: eg_hazem
……アドリーなら、十二艘の行き先を帳面につけてる。行き先さえ分かれば
# speaker: narrator
# photo: eg_album_c489 # photo_caption: 耳の横で振る舟
{heroine_name}は、バッグから舟を出して、そっと耳の横で振った。
# speaker: heroine
# emotion: serious
# voice: eg_cairo_depart_first_night_016
……音、しないね
-> END

::: observation cairo_ramses_station
name: 上エジプト駅のホーム
description: 南へ向かう夜行が出る、カイロの新しい駅。ラムセス駅前の広場には、1955年から2006年まで、ラムセス2世の巨像が立っていた。
image_asset: eg_img_cairo_gem
clues: eg_clue_cairo_ramses_moved_to_protect eg_clue_cairo_ramses_found_memphis eg_clue_cairo_night_trains_bashtil eg_clue_cairo_cairo_station_film
:::

::: clue eg_clue_cairo_ramses_moved_to_protect
observation: cairo_ramses_station
kind: document
title: 王の引っ越しの記録
description: 2006年8月25日、駅前の像は、立てたまま一つの塊で、10時間かけてギザの台地の仮の置き場へ運ばれた。像はそこで修復を受け、2018年、400m先の大エジプト博物館の入口の大広間へ移った。
:::

::: clue eg_clue_cairo_ramses_found_memphis
observation: cairo_ramses_station
kind: document
title: メンフィスで見つかった王
description: 像は1820年、古都メンフィスの近くのミト・ラヒーナで、6つに割れて見つかった。それから何十年も、そこに横たわっていた。
:::

::: clue eg_clue_cairo_night_trains_bashtil
observation: cairo_ramses_station
kind: document
title: 寝台列車の乗り場
description: 南行きの寝台列車は、もうラムセス駅からは出ない。たいていの人は、新しい上エジプト駅（バシュティール）か、ギザ駅から乗る。寝台列車の切符の窓口は、今もラムセス駅にある。
:::

::: clue eg_clue_cairo_cairo_station_film
observation: cairo_ramses_station
kind: document
title: 映画『カイロ駅』
description: 1958年、ユーセフ・シャヒーン監督のエジプト映画。カイロの駅で新聞を売る青年の話で、アラビア語の題は『バーブ・アル＝ハディード（鉄の門）』。
:::

// 【出発・初めて（2）ホーム】時点の推理クイズB「駅を見捨てた王」（拡張の設計 2.1）。題：王の足もとの新聞売り。
// 4回目の書き直し（2026-11-30）：インド編の元放送係ドゥベイ（gt_delhi_lodhi_garden.ink。元鉄道員が二人のために昔の仕事を一度だけする）と
//   重ならないよう、ムスタファを、子どものころからラムセス駅前の広場で新聞を売ってきた人にした【仮定】。今も現役で、夜行が新しい駅へ移ったので、
//   売り場ごとこのホームへ移ってきた（だから「王も夜行も駅を見捨てた」が彼の商売の恨みになる）。映画『カイロ駅』の主人公も駅の新聞売り
//   （Wikipedia「Cairo Station」）で、第3問と響く。映画の筋はまねず、「駅で新聞を売る青年の話」という事実だけに触れる。
// - 誤解：手帳とペンの彼女を、十一年手紙を出し続けた新聞社の記者だと思い込む。解けない理由は可笑しく一つ：否定するほど本物らしくなる
//   （「記者さんは、みなさん最初にそうおっしゃる」）。最後に本当のことを言いかけると、彼の夕刊の売り声と笛にかき消される。
// - 見せ場（「今の、すごく駅でした」）：彼の今の商売のまま。動きだした列車の窓へ、夕刊を一部、投げこむ。彼女が受け止める。
//   この場面は乗る前のホームで終え、投げこむ所は寝台の場面の発車の後（eg_cairo_depart_first の cond）に置く（2026-12-07。発車を一度にするため）。
//   ムスタファの締めの言葉は、彼の売り場の話にする（「なくなっていない、場所が変わっただけ」は本筋の結末の言い方なので使わない）。
//   結末は帳面に書き足す形にしない。読めないアラビア語の夕刊を抱えて南へ発つ。王の記事は載っていない（誤解は解けないまま）。
// - 前の稿の「お元気そうでしたか」（GEM の後の一言）を戻した。
// - 品物 eg_cairo_ticket_stub は、ID を変えずに中身を「ムスタファの夕刊」にした（encounters/catalog.json。ID は前の筋の名残）。
// 時点のクイズの場面（docs/17 段階2c-1 で # scene: battle から場面にした。相手は # person: eg_mustafa、推理の資料は scenes/catalog.json）：
// # at: depart cairo・# priority: -2。地図の出来事には書かない。
// 行き来の都市なので、カイロのフィナーレより前の出発で流れる（2026-11-30 のメインの会話の決定。探索テストで確かめた：U2.md）。
// # repeat: を書かないので一度きり。# when: not seen eg_cairo_depart_first は、宿の場面と同じく前の版の保存のため（新しい旅では必ず真）。
// 頭の # on_done: item は、場面を終えたときに1回当たる。会話の選択肢の札（look_at_her の trust）も1回。
// 観光地 cairo_ramses_station は地図の出来事を持たない記録（案内・観察・クイズなし）。ケース資料4枚はその観光地の手がかり。
// - 推理の一段：正しい資料（eg_clue_cairo_ramses_moved_to_protect）は「引っ越しの記録」で、何が像を傷めていたか（第2問の答え）は書いていない。
//   2006年に仮の置き場へ移り、そこで修復を受け、2018年に博物館の大広間へ——の年を比べて、「客寄せの看板を、十二年も仮の置き場に置くか」で主張が崩れる。
// - 「知っていたのです」「置いていかれた」の反転はしない。気持ちが変わるのは、運ぶ数週間前に王の写しが同じ道を先に運ばれた
//   （Wikipedia「Statue of Ramesses II」）のを、彼が自分の思い出と重ねた所。
// - 彼女は「ずっと」に「いつから、ですか」と聞く側に立つ（記者の口調を借りて）。言い負かさない。
// 事実（区分は【事実】：出典は quizzes/eg_cairo_special_b_ramses_station_quiz.json と tourism/catalog.json の手がかり）：
// 像は1820年にミト・ラヒーナで6つに割れて見つかり、1955年にナセルがカイロの中央駅前のバーブ・アル＝ハディード広場へ移し、広場はラムセス広場に。
// 2006年、汚染と車・地下鉄の揺れから守るためギザの台地の仮の置き場へ（8月25日、立てたまま一塊で、10時間。数週間前に写しが同じ道を運ばれた）。
// 仮の置き場で修復を受け、2018年に400m先の大エジプト博物館の入口の大広間へ（Wikipedia「Statue of Ramesses II」、2026-11-30 に開いた）。
// 映画『カイロ駅』（1958、シャヒーン監督）のアラビア語の題は「バーブ・アル＝ハディード（鉄の門）」。駅で新聞を売る青年の話（Wikipedia「Cairo Station」）。
// 寝台はもうラムセス駅から出ず、ラムセス駅に寝台の切符の窓口がある（Seat61）。
// 言い切らないこと：駅の名がラムセス広場から来た、映画の題が広場から取られた（どちらも出典にない。「同じ名前」までにする）、
// 寝台がラムセス駅から出なくなった年、新しい駅ができた年、像の発見者の名、夜行の時刻、仮の置き場で像が見られたかどうか、新聞の名。
// ムスタファは架空（69歳。1955年は「生まれる二年前」）。新聞売り・手紙・記者の誤解・写しを見た思い出は【仮定】。
// ミニゲーム「一緒に言う」（say_together）は置かない（インド編の駅の放送の言葉のまま決まっているため）。
=== eg_cairo_special_b_ramses_station ===
# scene
# title: 駅を見捨てた王
# at: depart cairo
# priority: -2
# when: not seen eg_cairo_depart_first
# on_done: item eg_cairo_ticket_stub
# person: eg_mustafa
# background: eg_bg_cairo_station
# bgm: eg_unanswered_questions
# speaker: narrator
上エジプト駅。真新しいホームに、南へ向かう長い夜行が入ってくる。
{ cond("seen eg_cairo_depart_first_night"):
    # speaker: narrator
    ハーゼムとラシードは、少し先の柱のそばで、何か言い合っていた。寝台の値段がどうとか、聞こえてくる。
}
# speaker: narrator
柱のそばに、新聞の束を小脇に抱えた老人が立っていた。
# speaker: narrator
# photo: eg_album_c491 # photo_caption: 旗のように開いた一部
束は紐でくくってあり、いちばん上の一部だけが、旗のように半分開いている。
# speaker: eg_mustafa
# unnamed
夕刊、夕刊……
# speaker: narrator
売り声は、途中で止まった。老人の目が、こちらに来たまま動かない。
# speaker: narrator
正確には、手帳とペンを持った{heroine_name}と、携帯を構えたこちらを、交互に見ていた。
# speaker: eg_mustafa
# unnamed
おお……。新聞社の方ですな。ようやく
# speaker: heroine
# reaction: heroine,surprised,question
# voice: eg_cairo_special_b_egyptian_museum_008
え？
# speaker: eg_mustafa
# unnamed
手紙を出して、十一年です。毎年、春に一通。わたくしが売っている、この新聞に
# speaker: eg_mustafa
# unnamed
お返事は一度もなかったが、こうして来てくださった
* [「記者じゃありません」と言う # option: not_reporters]
    # speaker: eg_mustafa
    # unnamed
    ええ、ええ。記者さんは、みなさん最初にそうおっしゃる。取材だと言うと、人が構えますからな
    # speaker: eg_mustafa
    # unnamed
    わたくしは、構いません。さあ
* [携帯を、そっと下ろす # option: lower_phone]
    # speaker: eg_mustafa
    # unnamed
    いえ、どうぞ、撮ってください。……少々お待ちを
    # speaker: narrator
    # photo: eg_album_c493 # photo_caption: 撮られる前の身だしなみ
    老人は新聞の束を足もとに置き、髪を手でなでつけ、いちばん上の一部の折り目を、指でまっすぐにした。
* [隣の顔を見る # option: look_first]
    # speaker: narrator
    # photo: eg_album_c494 # photo_caption: 困った顔で、目だけ笑う
    {heroine_name}も、こちらを見ていた。困った顔で、それから、少しだけ目が笑った。
-
# speaker: heroine
# reaction: heroine,exasperated,sweat
# voice: eg_cairo_special_b_ramses_station_001
あの、わたしたち、本当に、本当に記者じゃ……
# speaker: eg_mustafa
# unnamed
二度おっしゃった。いよいよ、本物だ
# speaker: narrator
# photo: eg_album_c495 # photo_caption: ペンの先をなめるまね
{heroine_name}は口を閉じ、手帳を見下ろし、ペンの先を、ちょっとなめるまねをした。
# speaker: heroine
# emotion: serious
# voice: eg_cairo_special_b_ramses_station_002
……では、少しだけ、お話を聞かせてください
# speaker: eg_mustafa
# introduce: eg_mustafa
喜んで。ムスタファと申します。子どものころから、ラムセス駅の前の広場で、新聞を売っておりました。王の、足もとで
# speaker: heroine
# voice: eg_cairo_special_b_ramses_station_003
王さまの、足もとで……。と、書いておきます
# speaker: eg_mustafa
ええ。南へ行く寝台は、昔は毎晩、あの駅から出ていた。発つ前の窓に、夕刊を投げこむのが、わたくしの商売で
# speaker: eg_mustafa
夜行がこちらの新しい……建物へ移ったので、わたくしも、束を抱えてついてきた
# speaker: eg_mustafa
まあ、今だけの話だと、わたくしは思っておりますがね
# speaker: eg_mustafa
王がいて、夜行が出て、わたくしが夕刊を売る。ずっと、そうだった。ずっと、そうであるはずだった
{ cond("done eg_cairo_main_gem_battle"):
    # speaker: narrator
    {heroine_name}が、はっと顔を上げた。大エジプト博物館の入口で、首が痛くなるほど見上げた石の王。
    # speaker: heroine
    # reaction: heroine,surprised,sparkle
    # voice: eg_cairo_special_b_ramses_station_004
    それって、博物館の入口の……。わたし、会いました。大広間で——
    # speaker: narrator
    # photo: eg_album_c496 # photo_caption: 「……し、取材で」
    言いかけて、{heroine_name}は手帳で口もとを隠した。
    # speaker: heroine
    # reaction: heroine,exasperated,sweat
    # voice: eg_cairo_special_b_ramses_station_005
    ……し、取材で
    # speaker: eg_mustafa
    お会いになりましたか。……お元気そうでしたか
    # speaker: heroine
    # emotion: smile
    # voice: eg_cairo_special_b_ramses_station_006
    はい。首が痛くなるくらい、大きかったです
}
# speaker: heroine
# emotion: serious
# voice: eg_cairo_special_b_ramses_station_007
あの……その「ずっと」って、いつから、ですか
# speaker: narrator
ムスタファは少し驚いたように彼女を見て、それから、新聞の束を抱え直した。
# speaker: eg_mustafa
いい質問だ。記者さんは、そうでなくては。新聞売りも、「いつ」と聞かれると、うれしくなるものでして
# speaker: eg_mustafa
日付は、毎日、いちばん上に刷ってありますから

::: quiz eg_cairo_ramses_station_square_name
difficulty: easy
question: 「いつから、ですか」と彼女が聞きます。1955年、ラムセス2世の巨大な像が、カイロの中央駅の前の広場に据えられました。そのあと、広場はどうなったでしょう？
answer: 像を運ばせた首相、ナセルにちなんで名づけられた。
answer: 「ラムセス広場」と名を変えた。それまでは、バーブ・アル＝ハディード広場と呼ばれていた。
answer: 人が王の周りをぐるりと歩けるよう、車が入れなくなった。
correct: 2
hint: 像は、ただ広場に立っただけではなかった。地図の上でも、広場の何かが変わった。
right: 1955年、ナセル首相は、メンフィスの近くで割れて見つかっていた像を、カイロの中央駅（ラムセス駅）の前の広場へ移しました。像は元の高さに組み直されて台の上に立ち、広場は「ラムセス広場」と名を変えました。それまでの名は、バーブ・アル＝ハディード広場です。
wrong: 広場は、首相の名ではなく王の名をもらい、「ラムセス広場」になりました。それまでの名はバーブ・アル＝ハディード広場です。車は、それまでどおり通り続けました。
:::

# background: eg_bg_cairo_station
{ quiz_correct:
    # speaker: eg_mustafa
    そう。王が来て、広場は王の名になった。それまでは、バーブ・アル＝ハディード。鉄の門、という意味です
- else:
    # speaker: eg_mustafa
    広場は、ラムセス広場と名を変えたのです。それまでは、バーブ・アル＝ハディード。鉄の門、という意味です
}
# speaker: eg_mustafa
1955年。……わたくしが生まれる、二年前か
# speaker: narrator
# photo: eg_album_c497 # photo_caption: 数えた指を、ゆっくり握る
ムスタファは指を折って数え、その指を、ゆっくり握った。
# speaker: eg_mustafa
ずっと、ではなかったのですな。王は、わたくしより、ほんの少し先に来ただけだ
# speaker: eg_mustafa
それでも、五十年あまり、あの広場の王だった。そこで、記者さんに書いていただきたいのは、ここからです
-> eg_cairo_special_b_ramses_station_claim ->
# speaker: heroine
# emotion: worried
# voice: eg_cairo_special_b_ramses_station_008
客寄せ、ですか……。記者は、裏を取らないと
- (stop)
-> reasoning ->
{ reasoning_action == "press":
    -> eg_cairo_special_b_ramses_station_press ->
    -> stop
}
{ evidence_result == "failure":
    # background: eg_bg_cairo_station
    # speaker: eg_mustafa
    その紙で、王が客寄せに連れて行かれたのではない、と言えますか
    # speaker: heroine
    # emotion: worried
    # voice: eg_cairo_special_b_ramses_station_009
    これじゃ、裏にならない。……王さまが、いつ、どこへ動いたかの紙
    -> stop
}
# background: eg_bg_cairo_station
# speaker: narrator
# photo: eg_album_c498 # photo_caption: 2006年と2018年の間で止まる指
ムスタファは紙を、朝刊の日付を確かめるときの癖らしく、指で一行ずつなぞった。
# speaker: narrator
2006年。2018年。指が、その間で止まった。
# speaker: eg_mustafa
十二年……
# speaker: eg_mustafa
看板を、十二年も仮の置き場に？　客を呼びたいなら、着いた次の日には、入口に立てるものです。わたくしなら、そうする。一面に
# speaker: heroine
# voice: eg_cairo_special_b_ramses_station_010
置き場で、手当てを受けてたみたいです。直してから、運んだって
# speaker: eg_mustafa
手当て。……では、王は、どこか悪かったのか。あの広場で

::: quiz eg_cairo_ramses_station_what_harmed
difficulty: easy
question: 「では、王は、どこか悪かったのか」と、ムスタファは紙に指を当てたまま言います。2006年までの間、広場の像を傷つけていたものは何だったでしょう？
answer: 足もとの噴水の水。少しずつ石にひびを入れた。
answer: 駅の拡声器。大きな音で、昼も夜も石を揺らした。
answer: 車の行き来で汚れた空気と、車や地下鉄の絶え間ない揺れ。
correct: 3
hint: 駅前の広場に、朝から晩まで、何が集まっていたか。三千年残った石を、五十年で傷めそうなものは？
right: ラムセス広場は、像には向かない場所でした。車の排気で汚れた空気と、車や地下鉄の絶え間ない揺れに、像がさらされていたからです。2006年、政府は像をギザへ移すことを決め、8月25日、像は立ったまま一つの塊で、2台の平台の車に載せられ、10時間かけて運ばれました。2018年には、大エジプト博物館の入口の大広間へ移っています。
wrong: 像を傷めていたのは、噴水の水でも放送の声でもなく、車の排気で汚れた空気と、車や地下鉄の絶え間ない揺れでした。それで2006年、像はギザへ移され、2018年に大エジプト博物館の入口の大広間に入りました。
:::

# background: eg_bg_cairo_station
{ quiz_correct:
    # speaker: eg_mustafa
    車の煙と、揺れ。……地下鉄なら、わたくしの足の下も、毎日通っておりました。束の紐が、ときどき震えた
- else:
    # speaker: eg_mustafa
    車の煙と、車や地下鉄の揺れ、だそうです。……地下鉄なら、わたくしの足の下も、毎日通っておりました
}
# speaker: eg_mustafa
三千年も残ってきた王が、駅の前の五十年で、傷みはじめていた。わたくしの売る紙が黄ばむより、ずっと遅く、ずっと確かに
# speaker: narrator
ムスタファは、ふいに顔を上げた。
# speaker: eg_mustafa
……あの年。王が運ばれる何週間か前の晩、王とそっくりの大きな像が、王の通るはずの道を、ゆっくり運ばれていったのです
# speaker: eg_mustafa
わたくしは、てっきり、王がすり替えられるのだと思った
# speaker: eg_mustafa
翌朝の一面を、売る前に全部めくって探しましたよ。どこにも載っていなかった
# speaker: heroine
# reaction: heroine,surprised,question
# voice: eg_cairo_special_b_ramses_station_011
それ……写しを先に走らせて、道を確かめたんじゃ
# speaker: eg_mustafa
写し。……偽物を先に走らせて、本物の通る道を確かめた
# speaker: eg_mustafa
看板に、そこまでする人は、おりませんな
# speaker: eg_mustafa
# photo: eg_album_c499 # photo_caption: 見出しは『王、避難す』
記者さん。記事にするなら、見出しは『王、避難す』で。『見捨てる』は、取り消しだ
# speaker: heroine
# reaction: heroine,exasperated,sweat
# voice: eg_cairo_special_b_ramses_station_012
……ひ、避難す
# speaker: eg_mustafa
それから、もう一つ。鉄の門、と言いましたな。……記者さんなら、あの名前を、ほかでもご存じでしょう
# speaker: heroine
# reaction: heroine,surprised,sweat
# voice: eg_cairo_special_b_ramses_station_013
えっ。え、ええ。もちろん……

::: quiz eg_cairo_ramses_station_iron_gate
difficulty: medium
question: 「それから、もう一つ」とムスタファが言います。ユーセフ・シャヒーン監督の1958年の映画『カイロ駅』には、アラビア語の題もあります。『バーブ・アル＝ハディード』、つまり「鉄の門」です。ほかに、その名前で呼ばれていたものは何でしょう？
answer: ラムセス広場になる前の、駅前の広場。
answer: 体の中に鉄の棒が入っている、ラムセス2世の像。
answer: 映画の話が終わる場所、シタデルの門。
correct: 1
hint: 今夜のムスタファの話の中に、同じ意味の言葉が、前にも一度出てきた。
right: 1958年のユーセフ・シャヒーン監督の映画『カイロ駅』は、アラビア語の題を『バーブ・アル＝ハディード（鉄の門）』といいます。駅で新聞を売る青年の話です。駅前の広場も、1955年に「ラムセス広場」と名を変えるまで、バーブ・アル＝ハディード広場と呼ばれていました。広場の名が変わった後も、同じ名前が映画の題に残っています。
wrong: 同じ名前で呼ばれていたのは、駅前の広場です。1955年に「ラムセス広場」となるまで、広場はバーブ・アル＝ハディード広場でした。映画の話は、カイロの駅の中で進み、駅の構内で終わります。
:::

# background: eg_bg_cairo_station
{ quiz_correct:
    # speaker: eg_mustafa
    さすが、記者さんだ。広場の、昔の名前。映画ができたころには、広場はもうラムセス広場でしたがね
- else:
    # speaker: eg_mustafa
    ……記者さんにしては、映画をご覧にならない。広場の、昔の名前ですよ。映画ができたころには、もうラムセス広場でしたがね
    # speaker: heroine
    # reaction: heroine,exasperated,sweat
    # voice: eg_cairo_special_b_ramses_station_014
    え、映画担当じゃ、ないので……
}
# speaker: eg_mustafa
わたくしが一つのときの映画です。駅で新聞を売る若者の話でね。若いころ、休みの日に何度も見ました
# speaker: eg_mustafa
ほかの客は筋を見る。わたくしは、新聞の束の持ち方ばかり見ていた。……あれは、持ち方が違う
{
- quiz_score == 3:
    # speaker: eg_mustafa
    三つとも。記者さんというのは、大したものだ。わたくしの手紙より、よく調べておられる
- quiz_score == 2:
    # speaker: eg_mustafa
    二つ。記者さんにしては……いえ、十分です。新聞は、毎日出るものですから
- else:
    # speaker: eg_mustafa
    記者さんも、駅のことは、あまりご存じない。……まあ、それでこそ、取材においでになる甲斐がある
}
# speaker: heroine
# emotion: smile
# voice: eg_cairo_special_b_ramses_station_015
王さまは、守ってもらえたんですね。……それなら、よかった
# speaker: eg_mustafa
ええ。王は博物館へ、夜行はこちらへ。昔の名前は、映画の題の中に
# speaker: eg_mustafa
わたくしも、束を抱えて、ここまで引っ越してきた
# speaker: eg_mustafa
……売る場所が変わっても、売り声は変えません。これは、わたくしの言葉として書いてください
# speaker: eg_mustafa
それから、記者さんのお名前を。記事の下に載る、お名前を
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
# voice: eg_cairo_special_b_ramses_station_016
な、名前……！　えっと、その……と、匿名で
# speaker: eg_mustafa
なるほど。記者さんは、名乗らないものだ。……ますます本物らしい
# speaker: narrator
# photo: eg_album_c500 # photo_caption: 手帳で顔の半分、赤い耳
{heroine_name}は、手帳で顔の半分を隠した。耳が赤い。
# speaker: heroine
# reaction: heroine,shy,sweat
# voice: eg_cairo_special_b_ramses_station_017
……どんどん、本物にされていく
* [「新しい駅は、どうですか」 # option: ask_new_station]
    # speaker: eg_mustafa
    床が光りすぎる。新聞を置くと、すべる。……それから、ベンチが座りやすい
    # speaker: heroine
    # reaction: heroine,teasing,music
    # voice: eg_cairo_special_b_ramses_station_018
    最後のは、褒めてますよね。……書いていいですか
    # speaker: eg_mustafa
    それは、書かないでいただきたい。……ここを駅と呼ぶのは、もう少し先にします
* [「夕刊は、毎晩ですか」 # option: ask_every_night]
    # speaker: eg_mustafa
    雨の日のほかは、毎晩。……カイロに雨は、ほとんど降りませんが
    # speaker: heroine
    # emotion: smile
    # voice: eg_cairo_special_b_ramses_station_019
    じゃあ、ほとんど毎晩だ。……と、書いておきます
* [彼女のほうを見る # option: look_at_her]
    # rel: trust +1
    # speaker: heroine
    # voice: eg_cairo_special_b_ramses_station_020
    あの……取材とは別に、一部、買ってもいいですか
    # speaker: eg_mustafa
    記者さんが、ご自分の新聞を？
    # speaker: heroine
    # reaction: heroine,exasperated,sweat
    # voice: eg_cairo_special_b_ramses_station_021
    ……べ、勉強に
-
# speaker: narrator
ホームの向こうで、南行きの列車が扉を開けて待っていた。発車には、まだ少し間がある。
# speaker: heroine
# emotion: worried
# voice: eg_cairo_special_b_ramses_station_022
ムスタファさん、わたしたち、本当は——
# speaker: eg_mustafa
夕刊、夕刊！　南へお発ちのみなさま、夕刊！
# speaker: narrator
# photo: eg_album_c501 # photo_caption: 構内の放送より大きな売り声
売り声が、構内の放送より大きかった。{heroine_name}の言いかけた言葉は、どこにも届かなかった。
# speaker: narrator
ムスタファは束を抱え直して、窓から窓へ歩いていった。
# speaker: heroine
# reaction: heroine,shy,sweat
# voice: eg_cairo_special_b_ramses_station_023
……言いそびれた。記者のまま、乗ることになりそう
-> END

=== eg_cairo_special_b_ramses_station_claim ===
# background: eg_bg_cairo_station
# speaker: eg_mustafa
その王を、新しい博物館の客寄せに連れて行ったのです。人を呼ぶ看板が、ほしかったのでしょう
# speaker: eg_mustafa
王も、夜行も、駅を見捨てた。……見出しは、それで
->->

=== eg_cairo_special_b_ramses_station_press ===
# background: eg_bg_cairo_station
# speaker: eg_mustafa
夜行だって同じです。寝台は、もうラムセスからは出ない。切符の窓口だけが、まだあちらに残っている
# speaker: eg_mustafa
切符は売るのに、列車は出さない。おかげで、わたくしの夕刊も、ここまで引っ越しだ
# speaker: heroine
# emotion: serious
# voice: eg_cairo_special_b_ramses_station_press_001
夜行のことと、王さまのことは……同じ理由、なんでしょうか
->->

// 【出発・初めて（3）列車の夜】南行きの寝台と、手紙の二度目の読み（設計 6章・SCENE_PLAN 2章の読み2。2026-12-07 に書き直した）。
// 拍：①ホーム。ハーゼムとラシードは運賃を惜しみ、このあとのいちばん安い座席の夜行で追うと言う（ルクソールに着くのは、二人より数時間あと）（ラシード「寝台の値段は、眠る値段だ」。北行きで初めて払う譲歩の前振り）。
//   ハーゼムが「なくしそうだから」と手紙を彼女に預ける（品物 eg_cairo_letter は頭の # on_done:）。駅の版の読み1を見ていれば、二人はもうホームにいる。
// ②列車の夜（寝台なら乗務員サミールと夕食、座席なら暗い車両）。③読み2：手紙を灯りに透かす（letter_light）。「上りと下り」「二つそろえて」。
//   アドリーの帳面を手がかり帳に持っていれば、彼女は「下りの舟は、ルクソールの船長さん」と結ぶ。
// ④夜中、通路の気配。先に気づくのは彼女。サラーハの甥のムーサが、ハーゼムを探して乗っていた。舟を取りに来たのではない（舟は守れる）。
// ⑤寝る前（寝台の二人部屋・一人ずつ・座席。一人ずつで段階3以上なら壁ごしのノック）。境界は彼女が示す（バイブル 08「誘ってくれてうれしい。でも、今日はここまで」の型）。
// ファヌースを持っていれば灯す（見せるだけ）。ホームの推理クイズが流れなかったとき（cond("not battle …")）だけ、ムスタファの数行を置く（名乗らない）。
// ミニゲームの結果の選択肢に関係値は付けない（docs/13 4.4）。読みの後の3択は、どれも正解にしない。
// 1回目の knot は 2回目からの knot より後の番（-1）。2回目からの knot（-5）は「1回目を見た」が条件なので、初めての出発では流れない。
=== eg_cairo_depart_first ===
# scene
# at: depart cairo
# priority: -1
# when: flag eg_letter_read_1
# on_done: set eg_letter_read_2
# on_done: item eg_cairo_letter
# person: eg_hazem
# person: eg_rashid
# person: eg_musa
# background: eg_bg_cairo_station
{ cond("not done eg_cairo_special_b_ramses_station"):
    # speaker: narrator
    上エジプト駅。ホームの柱のそばで、新聞の束を抱えた老人が、窓から窓へ売り歩いていた。
    # speaker: eg_mustafa
    # unnamed
    夕刊、夕刊……。南へお発ちのみなさま、夕刊
}
{ cond("seen eg_cairo_depart_first_night"):
    # speaker: narrator
    列車の扉の前で、ハーゼムが、まだ封筒を握ったまま立っていた。
    # speaker: narrator
    # photo: eg_album_c502 # photo_caption: ホームで待っていた二人
    ラシードは少し離れた柱のそばで、額の汗をハンカチで押さえている。
- else:
    # speaker: eg_hazem
    # se: footsteps_run
    いた！　……間に合った
    # speaker: narrator
    ハーゼムがホームを走ってきた。少し遅れて、白い口ひげのラシードが、急がない足取りで続く。
    # speaker: narrator
    靴は、やっぱり白く埃をかぶっていた。
    # speaker: eg_hazem
    宿の前で、ラシードさんに見つかった。……それから、ずっと、ついてくる
    # speaker: eg_rashid
    ついてきたのではない。同じ駅へ、歩いて来ただけだ
}
# speaker: heroine
# emotion: surprised
# voice: eg_cairo_depart_first_031
二人とも、この列車に乗るんですか？
{ cond("flag eg_cairo_train_class_seat"):
    # speaker: eg_hazem
    乗らない。座席でも、この列車は、ぼくの一週間の稼ぎより高い
    # speaker: eg_hazem
    このあとの、もっと安い夜行で追いかける。それなら、まだ払える。……たぶん
- else:
    # speaker: eg_hazem
    乗らない。この列車は、ぼくの一週間の稼ぎより高い
    # speaker: eg_hazem
    このあとの夜行で追いかける。いちばん安い座席のやつ。それなら、まだ払える。……たぶん
}
# speaker: eg_rashid
わたしも、あとの夜行だ。……舟の行く所へは、わたしも行く
# speaker: heroine
# emotion: teasing
# voice: eg_cairo_depart_first_032
ラシードさんは……払えますよね？
{ cond("flag eg_cairo_train_class_seat"):
    # speaker: eg_rashid
    払えるかどうかではない。同じ南へ行くのに、高いほうに乗る理由がない
    # speaker: eg_rashid
    寝台なら、なおさらだ。寝台の値段は、運ぶ値段ではなく、眠る値段だ。眠りに、わたしは金を払わない
- else:
    # speaker: eg_rashid
    払えるかどうかではない。寝台の値段は、運ぶ値段ではなく、眠る値段だ。眠りに、わたしは金を払わない
}
# speaker: eg_hazem
四十年、この調子なんだって。ばあちゃんが言ってた
# speaker: narrator
# photo: eg_album_c503 # photo_caption: 「これ、預かって」
ハーゼムは、握っていた封筒を、{heroine_name}の前に差し出した。
# speaker: eg_hazem
これ、預かって。ぼく、なくしそうだから
# speaker: heroine
# emotion: surprised
# voice: eg_cairo_depart_first_033
……わたしに？　大事な手紙でしょう
# speaker: eg_hazem
大事だから。ぼくが持ってると、またお茶をこぼすか、帳面の人に見つかるか、どっちかなんだ
# speaker: eg_hazem
それに、君は売らない人だ。ラシードさんの前で、そう言った
# speaker: eg_rashid
預ける相手としては、正しい。わたしなら、その手紙にも値段をつける
# speaker: narrator
{heroine_name}は封筒を受け取り、舟と同じ、胸のバッグにしまった。
# speaker: narrator
# se: whistle
笛が鳴った。
# speaker: eg_hazem
# photo: eg_album_c504 # photo_caption: 笛と、「ルクソールで会おう！」
ルクソールで会おう！　カイロ一の案内人は、ルクソールでも一番だから！
# speaker: eg_rashid
それは、ルクソールの案内人が決めることだ
# background: eg_bg_cairo_night_train
# ambience: eg_amb_night_train
# speaker: narrator
列車が動きだした。
{ cond("done eg_cairo_special_b_ramses_station"):
    # speaker: narrator
    # photo: eg_album_c505 # photo_caption: 窓へ投げこまれた夕刊
    ホームの端で、新聞の束を抱えた背中が、列車と並んで歩きだした。ムスタファが、いちばん上の一部を、手首だけで二つに折る。
    # speaker: narrator
    # item_show: eg_cairo_ticket_stub
    窓のすきまへ、ひょいと。夕刊が一部、まっすぐ飛びこんできた。{heroine_name}が、両手で受け止めた。
    # speaker: heroine
    # reaction: heroine,happy,sparkle
    # voice: eg_cairo_depart_first_034
    ……今の、すごく駅でした
    # speaker: narrator
    窓の外で、ムスタファが何か叫んだ。たぶん「お代は、記事で」だった。
    # speaker: narrator
    ホームの二人も、新聞の束を抱えた背中も、すぐに灯りの向こうで小さくなった。
    # speaker: narrator
    # photo: eg_album_c506 # photo_caption: 一字も読めない夕刊
    {heroine_name}は、膝の上で夕刊を開いた。アラビア語の見出しが、右から左へ並んでいる。一字も読めない。写真は、どこかの大臣の握手だった。
    # speaker: heroine
    # reaction: heroine,teasing,music
    # voice: eg_cairo_depart_first_035
    王さまの記事、載ってない。……当たり前か。わたしたち、新聞社じゃないもんね
- else:
    # speaker: narrator
    ホームの二人は、すぐに灯りの向こうで小さくなった。
    # speaker: narrator
    新聞の束を抱えた老人だけが、見えなくなるまで、そこに立っていた。
}
# speaker: narrator
窓の外を、カイロの灯りが流れていく。
{ cond("flag eg_cairo_train_class_seat"):
    -> seat_board
- else:
    -> sleeper_dinner
}
= sleeper_dinner
# speaker: narrator
# se: door_knock
個室の扉を、二度、軽くたたく音。
# speaker: eg_samir
# cutin: name
乗務員のサミールです。夕食をお持ちしました。ノックは二回。三回のときは、急ぎの用です
# speaker: narrator
# photo: eg_album_c508 # photo_caption: 寝台車で晩ごはん
盆の上に、温かい皿とパン。窓の外は、もう真っ暗だ。
# speaker: heroine
# reaction: heroine,happy,music
# voice: eg_cairo_depart_first_017
寝台車で晩ごはん。……すごく、旅っぽい
# speaker: eg_samir
朝食もお持ちします。着くのが少し遅れても、ご心配なく。遅れるのも予定のうちです
# speaker: heroine
# reaction: heroine,exasperated,sweat
# voice: eg_cairo_depart_first_018
今の、安心していいところですか
# speaker: eg_samir
……はい。たぶん
{ cond("item eg_cairo_fanous held"):
    # speaker: narrator
    食事の後、{heroine_name}が鞄から小さなランタンを出した。ハーン・ハリーリで買った、電池のファヌースだ。
    # speaker: narrator
    # photo: eg_album_c509 # photo_caption: 部屋が、ちょっとだけ市場
    スイッチを入れると、色ガラスの模様が、個室の天井に散らばった。
    # speaker: heroine
    # reaction: heroine,happy,sparkle
    # voice: eg_cairo_depart_first_019
    ほら。部屋が、ちょっとだけ市場になった
}
-> reading
= seat_board
# speaker: narrator
# photo: eg_album_c510 # photo_caption: 明かりの落ちた座席の車両
座席の車両は、もう明かりが落とされていた。前の席から、誰かの寝息が聞こえる。
# speaker: heroine
# emotion: smile
# voice: eg_cairo_depart_first_057
……夜行バスの修学旅行、思い出しちゃう
{ cond("item eg_cairo_fanous held"):
    # speaker: narrator
    # photo: eg_album_c509b # photo_caption: 膝の上だけ、市場
    彼女は膝の上で、ハーン・ハリーリで買った小さなファヌースを一度だけ灯して、すぐに消した。
    # speaker: heroine
    # reaction: heroine,teasing,music
    # voice: eg_cairo_depart_first_028
    膝の上だけ、市場。……まわりの人、寝てるもんね
}
-> reading
// 読み2。灯りの輪が揺れて、消えたインクのペンの跡が光る（letter_light。docs/13・authoring/drafts/minigames/nobori_kudari.md）。
= reading
{ cond("flag eg_cairo_train_class_seat"):
    # speaker: narrator
    {heroine_name}は、座席の上の小さな読書灯をつけた。
- else:
    # speaker: narrator
    {heroine_name}は、寝台の枕もとの灯りをつけた。
}
# speaker: narrator
胸のバッグから封筒を出し、にじんだ便せんを、灯りにかざす。
# speaker: heroine
# emotion: serious
# voice: eg_cairo_depart_first_036
……ねえ、見て。茶色くにじんだ所。インクは消えてるのに、ペンで押した跡が、うっすら残ってる
# speaker: heroine
# voice: eg_cairo_depart_first_037
灯りに透かすと、へこんだ所だけ、光るの。……一緒に探して
# speaker: narrator
# minigame: letter_light auto both_read
列車が揺れるたびに、灯りの輪が、便せんの上を行ったり来たりした。
* [灯り：二つとも、先に見つけた # option: both_read]
    # speaker: heroine
    # reaction: heroine,surprised,exclamation
    # voice: eg_cairo_depart_first_038
    すごい、二つとも……！　わたし、まだ一つ目を探してたのに
* [灯り：一つは、彼女が先に見つけた # option: one_read]
    # speaker: heroine
    # reaction: heroine,teasing,music
    # voice: eg_cairo_depart_first_039
    一つずつ、だね。……ちょっとだけ、わたしのほうが早かったけど
* [灯り：二つとも、彼女が先に見つけた # option: her_read]
    # speaker: heroine
    # reaction: heroine,teasing,music
    # voice: eg_cairo_depart_first_040
    二つとも、わたしの勝ち。……灯りを持ってるほうが、ずるいか
-
# speaker: narrator
# letter: letter
上りと下り
# speaker: narrator
# letter: letter
二つそろえて
# speaker: heroine
# emotion: serious
# voice: eg_cairo_depart_first_041
上りと下り。……二つそろえて
# speaker: heroine
# voice: eg_cairo_depart_first_042
十二艘は、上りと下りで、二つ一組。わたしの舟は、上りの一艘
# speaker: heroine
# voice: eg_cairo_depart_first_043
じゃあ、二つそろえてって……対になる下りの舟と、並べろってこと？
{ cond("clue eg_clue_cairo_adly_ledger"):
    # speaker: heroine
    # emotion: surprised
    # voice: eg_cairo_depart_first_044
    アドリーさんの帳面。ルクソールの船長さんが、下りの舟を二艘、買ってた
    # speaker: heroine
    # voice: eg_cairo_depart_first_045
    この列車、ルクソール行きだよ。……偶然？
- else:
    # speaker: heroine
    # voice: eg_cairo_depart_first_046
    下りの舟は、どこにあるんだろう。十二艘とも、もう売れちゃったんだよね
}
* [「ルクソールで、下りの舟を探そう」 # option: find_down_boat]
    # rel: spark +1
    # speaker: heroine
    # emotion: happy
    # voice: eg_cairo_depart_first_047
    うん。……観光のついでに、舟探し。ついでのほうが、大きくなりそうだけど
* [「ハーゼムに、先に知らせる？」 # option: tell_hazem]
    # speaker: heroine
    # emotion: serious
    # voice: eg_cairo_depart_first_048
    ……明日、会ったら言う。ハーゼムさんの手紙だもん
    # speaker: heroine
    # emotion: teasing
    # voice: eg_cairo_depart_first_049
    でも、今夜だけは、わたしが預かってる。先に読んだの、内緒ね
* [「君は、どう読む？」 # option: her_reading]
    # rel: trust +1
    # speaker: heroine
    # emotion: smile
    # voice: eg_cairo_depart_first_050
    わたし？　……そうだなあ
    # speaker: heroine
    # voice: eg_cairo_depart_first_051
    「金は」って書いてあるのに、「取り出せ」とは、どこにも書いてないの。……そろえて、どうするんだろうね
-
# speaker: narrator
彼女は便せんを封筒に戻し、舟と並べて、胸のバッグにしまった。
-> corridor
// 通路の気配。先に気づくのは彼女（設計 6章）。ムーサは舟ではなくハーゼムを探している。ハーン・ハリーリの屋根で会っていれば、顔を覚えている。
= corridor
{ cond("flag eg_cairo_train_class_seat"):
    # speaker: narrator
    読書灯を消して、しばらくしたころだった。通路の足音が、二人の席の横で止まった。それきり、動かない。
- else:
    # speaker: narrator
    手紙をしまって、しばらくしたころだった。通路の足音が、個室の扉の前で止まった。それきり、動かない。
}
# speaker: narrator
先に気づいたのは、{heroine_name}だった。胸のバッグを、手で押さえている。
# speaker: heroine
# emotion: serious
# voice: eg_cairo_depart_first_052
……誰か、いる
# speaker: narrator
彼女は自分で立ち上がり、通路をのぞいた。
# speaker: narrator
# photo: eg_album_c514 # photo_caption: 一歩、後ろへ跳んだ若い男
ひょろりとした若い男が立っていた。目が合うと、一歩、後ろへ跳んだ。
{ cond("seen eg_cairo_khan_ahwa"):
    # speaker: eg_musa
    # unnamed
    屋根の……！　あ、いや、その節は
    # speaker: heroine
    # emotion: teasing
    # voice: eg_cairo_depart_first_053
    屋根の、足の速い人
- else:
    # speaker: eg_musa
    # unnamed
    あっ、いや……あやしい者じゃ、ないです
}
# speaker: eg_musa
# cutin: name
ムーサです。叔父の、サラーハの手伝いで。……ハーゼムさんが、この列車に乗ったって聞いて
# speaker: heroine
# voice: eg_cairo_depart_first_054
ハーゼムさんは、乗ってません
# speaker: eg_musa
……ですよね。前から一両ずつ見てきて、最後が、ここで
# speaker: narrator
ムーサの目が、彼女の押さえている胸もとへ行った。それから、困ったように、自分の靴を見た。
# speaker: eg_musa
舟を取りに来たんじゃ、ないです。叔父は、乱暴なことはしない。帳面に書くだけです
# speaker: eg_musa
ぼくは、その帳面の字が、まだ読めないんですけど
# speaker: heroine
# emotion: smile
# voice: eg_cairo_depart_first_055
……じゃあ、今夜は、おやすみなさい。ムーサさん
# speaker: eg_musa
はい。……あの、ルクソールは暑いです。お気をつけて
# speaker: narrator
ムーサが頭を下げて離れると、足音は、さっきより少し軽くなって、遠ざかっていった。
# speaker: heroine
# emotion: teasing
# voice: eg_cairo_depart_first_056
追いかけてくる人まで、礼儀正しいんだね。この旅
{
- cond("flag eg_cairo_train_class_seat"):
    -> seat_night
- cond("flag eg_cairo_train_class_single"):
    -> single_rooms
- else:
    -> twin_room
}
= twin_room
# speaker: narrator
サミールが寝台を整えて出ていくと、壁に、上と下の二段が残った。
# speaker: heroine
# voice: eg_cairo_depart_first_020
上と下、どっちがいい？　……って、聞こうと思ったんだけど
# speaker: heroine
# reaction: heroine,teasing,music
# voice: eg_cairo_depart_first_021
上、わたしね。はしごって、一回登ってみたかったの
# speaker: narrator
# photo: eg_album_c515 # photo_caption: 上の段から、顔だけ
彼女は上の段に上がって、顔だけ出した。
{ cond("stage >= 3"):
    # speaker: heroine
    # reaction: heroine,shy,blush
    # voice: eg_cairo_depart_first_022
    下の段まで、もう少し話しに行こうかなって思った。……でも、今日はここまで
    # speaker: heroine
    # emotion: smile
    # voice: eg_cairo_depart_first_023
    カーテン、閉めるね。おやすみ
- else:
    # speaker: heroine
    # emotion: smile
    # voice: eg_cairo_depart_first_024
    カーテン、閉めるね。……おやすみなさい。いびき、かかないでね
}
# speaker: narrator
線路の継ぎ目の音が、規則正しく続いた。
-> END
= single_rooms
# speaker: narrator
# photo: eg_album_c516 # photo_caption: 扉の前の「壁、薄いね」
二つの個室は、壁一枚で隣り合っていた。自分の個室へ戻ろうとすると、彼女が扉の前で立ち止まった。
{ cond("stage >= 3"):
    # speaker: heroine
    # reaction: heroine,shy,blush
    # voice: eg_cairo_depart_first_025
    壁、薄いね。……寝る前に、ノックしてもいい？　二回なら、おやすみの合図
    -> single_knock ->
- else:
    # speaker: heroine
    # emotion: smile
    # voice: eg_cairo_depart_first_026
    隣の部屋、静かすぎたら、壁をたたくね。……冗談。おやすみなさい
}
# speaker: narrator
しばらくして、壁の向こうから、軽い音が二つ聞こえた。
-> END
// ───── 壁ごしのノック（2026-11-30）。ミニゲーム「壁ごしのノック」（# minigame: train_knock）。段階3以上の分かれ道だけ。
// 彼女が壁をたたき、主人公が同じ数・同じ間で返す。途中でサミールが扉を三回たたく（返さない）。
// 噛み合いの選択ではない（場面の中の遊び）。結果の選択肢に関係値は付けない（docs/13 4.4）。どの結果でも、サミールの一言の後、「しばらくして、壁の向こうから……」へ戻る。おまかせは answered。
= single_knock
# speaker: narrator
自分の個室に入って、扉を閉める。薄い壁の向こうで、{heroine_name}が荷物を置く音がした。
# speaker: narrator
# minigame: train_knock auto answered
こつ、と壁が鳴った。二回では、終わらなかった。
* [ノック：彼女のノックを、同じ間で返した # option: answered]
    # speaker: narrator
    こちらも壁をたたき返す。同じ数、同じ間で。壁の向こうで、くすっと笑う気配がした。
* [ノック：間がずれて、うまく返せなかった # option: mixed_up]
    # speaker: narrator
    返したつもりの音が、ずれた。壁の向こうで、小さく息をのむ気配がする。
* [ノック：返さずに、壁の向こうの音を聞いていた # option: silent]
    # speaker: narrator
    返さずにいると、壁の向こうは、少しのあいだ静かになった。
-
# speaker: narrator
# se: door_knock
そのとき、今度は扉が三回たたかれた。
# speaker: eg_samir
失礼いたしました。三回は、急ぎの用です。……朝食のお時間を、お伝えし忘れておりました
# speaker: narrator
サミールの足音が、廊下の向こうへ遠ざかっていった。
->->
= seat_night
{ cond("stage >= 3"):
    # speaker: heroine
    # reaction: heroine,shy,blush
    # voice: eg_cairo_depart_first_029
    肩、借りたいけど……ここでは、やめとく。着いたら、起こしてね
- else:
    # speaker: heroine
    # voice: eg_cairo_depart_first_030
    寝顔、見ないでね。……おやすみなさい
}
# speaker: narrator
# photo: eg_album_c518 # photo_caption: 窓に頭をあずけて
彼女は帽子を脱いで膝にのせ、窓に頭をあずけた。暗い窓に、ときどき、小さな駅の灯りが流れていった。
-> END

// 【出発・2回目から】短い場面。切符の払い方は1回目と同じ（毎回払う。払えないときは、支配人の取り置きの座席）。ムスタファは出ない。
// 前の回にどの席だったかは台詞で言わない（フラグは「一度でもその席にした」で、前の回の席を表さない。2026-11-29 の編集）。
// 支配人の座席は、前に使ったか（flag eg_cairo_manager_seats）で分け、初めて聞く回には決まりを言う。
// 2回目の出発だけ、ホームの端に彼らしい背中が見える一行（cond("not seen eg_cairo_depart_again")：この場面を初めて見る回）。
// 列車の夜は、選んだ選択肢の行き先で分ける（フラグは前の回の席も残っているので読まない）。
// 番は -5（初めての出発の4つの場面より先。初めての出発では「1回目を見た」が偽なので流れない）。
=== eg_cairo_depart_again ===
# scene
# at: depart cairo
# priority: -5
# when: seen eg_cairo_depart_first
# repeat: always
# until: started eg_cairo_epilogue
# background: eg_bg_cairo_hotel
# speaker: narrator
帳場の台で、支配人が宿帳に、また「ルクソール」と書いた。
# speaker: eg_cairo_hotel_manager
お部屋は、このままに。……南でも、どうぞお静かに
# speaker: heroine
# emotion: smile
# voice: eg_cairo_depart_again_001
切符、また頼んでくるね。今度は、どれにする？
{ cond("money >= 8080"):
    -> tickets
- else:
    -> reserved_seats
}
= tickets
* [寝台、新しく直した車両。二人で一部屋 # option: elite_twin]
    # money: -13460
    # set: eg_cairo_train_class_elite
    # speaker: heroine
    # reaction: heroine,teasing,music
    # voice: eg_cairo_depart_again_002
    新しい車両で、また南へ。……ふふ、ぜいたくな往復だね
    -> twin_night
* [寝台の車両。二人で一部屋 # option: standard_twin]
    # money: -11845
    # set: eg_cairo_train_class_standard
    # speaker: heroine
    # emotion: smile
    # voice: eg_cairo_depart_again_003
    うん。上の段は、わたしね
    -> twin_night
* [寝台の車両。一人ずつ一部屋 # option: standard_single]
    # money: -16150
    # set: eg_cairo_train_class_single
    # speaker: heroine
    # emotion: smile
    # voice: eg_cairo_depart_again_004
    一人ずつ、ね。……寝る前に、壁をノックするね
    -> single_night
* [夜行の座席の列車 # option: night_seat]
    # money: -8080
    # set: eg_cairo_train_class_seat
    # speaker: heroine
    # emotion: smile
    # voice: eg_cairo_depart_again_005
    座席で一晩。夜行には、もう慣れたよ。……たぶん
    -> seat_night
= reserved_seats
# speaker: heroine
# reaction: heroine,worried,sweat
# voice: eg_cairo_depart_again_006
あれ……どの席も、今の旅行予算じゃ足りないや
{ cond("flag eg_cairo_manager_seats"):
    # speaker: eg_cairo_hotel_manager
    いつもの二つが、空いております。お代は、いつか、どなたかに
- else:
    # speaker: eg_cairo_hotel_manager
    失礼。夜行の座席を二つ、毎晩、宿の名前で押さえてございます。お代は、宿の積み立てから
    # speaker: eg_cairo_hotel_manager
    お返しは、わたくしにではなく。いつか、どこかで困っているどなたかに
}
* [「お借りします」 # option: manager_seats]
    # set: eg_cairo_train_class_seat
    # set: eg_cairo_manager_seats
    # speaker: heroine
    # reaction: heroine,shy,sweat
    # voice: eg_cairo_depart_again_013
    返す相手、増えちゃった
    -> seat_night
= twin_night
# background: eg_bg_cairo_station
# speaker: narrator
上エジプト駅。南へ向かう夜行が、もうホームに入っていた。
{ cond("not seen eg_cairo_depart_again"):
    # speaker: narrator
    ホームの端から、夕刊、と呼ぶ声が聞こえた気がした。振り返ったときには、新聞の束を抱えた背中は、もう柱の陰だった。
}
# background: eg_bg_cairo_night_train
# ambience: eg_amb_night_train
# speaker: narrator
# se: door_knock
個室の扉を、二度たたく音。
{ cond("flag eg_cairo_met_samir"):
    # speaker: eg_samir
    またのご乗車を。ノックは二回、覚えておいでですか
    # speaker: heroine
    # reaction: heroine,teasing,music
    # voice: eg_cairo_depart_again_008
    # photo: eg_album_c520 # photo_caption: 「三回は、急ぎの用」
    三回は、急ぎの用。……遅れるのも、予定のうち
    # speaker: eg_samir
    ……お客さまに言われると、少し恥ずかしいものですね
- else:
    # speaker: eg_samir
    おや、ルクソールでお会いした。……ノックの決まりは、覚えておいでですか
    # speaker: heroine
    # emotion: smile
    # voice: eg_cairo_depart_again_014
    ノックは二回。三回は、急ぎの用。……覚えてます
    # speaker: eg_samir
    着くのが少し遅れても、ご心配なく
    # speaker: heroine
    # reaction: heroine,exasperated,sweat
    # voice: eg_cairo_depart_again_015
    ……遅れるのも、予定のうち、ですよね
}
-> END
= single_night
# background: eg_bg_cairo_station
# speaker: narrator
上エジプト駅。南へ向かう夜行が、もうホームに入っていた。
{ cond("not seen eg_cairo_depart_again"):
    # speaker: narrator
    ホームの端から、夕刊、と呼ぶ声が聞こえた気がした。振り返ったときには、新聞の束を抱えた背中は、もう柱の陰だった。
}
# background: eg_bg_cairo_night_train
# ambience: eg_amb_night_train
# speaker: narrator
夜が更けたころ、隣の部屋との壁から、軽い音が二つ聞こえた。
# speaker: heroine
# phone: received
おやすみ。今のノック、聞こえた？
-> END
= seat_night
# background: eg_bg_cairo_station
# speaker: narrator
上エジプト駅。南へ向かう夜行が、もうホームに入っていた。
{ cond("not seen eg_cairo_depart_again"):
    # speaker: narrator
    ホームの端から、夕刊、と呼ぶ声が聞こえた気がした。振り返ったときには、新聞の束を抱えた背中は、もう柱の陰だった。
}
# background: eg_bg_cairo_night_train
# ambience: eg_amb_night_train
# speaker: narrator
# photo: eg_album_c522 # photo_caption: 帽子を膝に、また南へ
座席に落ち着くと、{heroine_name}は帽子を脱いで膝にのせ、窓に頭をあずけた。
# speaker: heroine
# voice: eg_cairo_depart_again_009
南に着いたら、起こしてね。……今度は、わたしが先に起きるかもしれないけど
-> END

// 【カイロへ戻った朝】ルクソールをクリアして、初めてカイロへ戻った朝。一度だけ（DESIGN 6章「帰りの最初の朝」）。
// 北行きの夜行を降りて宿に戻ると、支配人が迎え、ちょうどサイードのパンが届く。ヒロイン「おかえり、って言われた気がする」。
// ルクソールの宿のパンに印がなかったことを、彼女が自分から言う（ルクソールの宿の最初の朝の場面を見ていれば）。
// パン1（サイードの最初の朝）を見ていなければ、サイードは出さない（パン1が次の朝に初めての顔で流れるので）。パン2の前なら呼び名（# unnamed）。
=== eg_cairo_return_morning ===
# scene
# at: arrive cairo
# priority: -1
# when: city luxor
# person: eg_cairo_hotel_manager
# person: eg_said_baker
# sources: none
# background: eg_bg_cairo_hotel
# speaker: narrator
北行きの夜行を降りて宿に戻ると、ロビーの扇風機が、出たときと同じ速さで回っていた。
# speaker: eg_cairo_hotel_manager
お帰りなさいませ。お部屋は、そのままにしてございます。……ロビーは、静かでございます。今のところ
# speaker: heroine
# reaction: heroine,shy,sweat
# voice: eg_cairo_return_morning_001
ただいま、って言いそうになっちゃった
{ cond("seen eg_cairo_bread_1"):
    -> bread
- else:
    # speaker: narrator
    # photo: eg_album_c524 # photo_caption: 食堂からの焼きたての匂い
    食堂のほうから、焼きたての匂いがした。誰かが、もうパンを届けていったらしい。
    # speaker: heroine
    # emotion: smile
    # voice: eg_cairo_return_morning_005
    いい匂い。……カイロの朝の匂いって、これなんだ
    -> END
}
= bread
# speaker: narrator
そのとき、表で自転車のベルが鳴った。戸口に、籠を下ろす背中。
{ cond("seen eg_cairo_bread_2"):
    # speaker: heroine
    # emotion: happy
    # voice: eg_cairo_return_morning_006
    サイードさん！
- else:
    # speaker: heroine
    # emotion: happy
    # voice: eg_cairo_return_morning_007
    あ、パン屋さん！
}
# speaker: narrator
# photo: eg_album_c525 # photo_caption: 黙って手にのせた一枚
男は、彼女の顔を見て、ほんの少しだけ目を細めた。それから、籠のいちばん上の一枚を、黙って彼女の手にのせた。
{ cond("seen eg_luxor_hotel_first_morning"):
    # speaker: heroine
    # voice: eg_cairo_return_morning_010
    ルクソールのパンには、目の印がなかったんです。……つい、探しちゃった
}
{ cond("seen eg_cairo_bread_2"):
    # speaker: eg_said_baker
    ……そうか
- else:
    # speaker: eg_said_baker
    # unnamed
    ……そうか
}
# speaker: narrator
# photo: eg_album_c526 # photo_caption: 角を曲がる前の、一度だけのベル
彼はそれだけ言って、自転車にまたがった。角を曲がる前に、一度だけ、ベルを鳴らした。
# speaker: heroine
# emotion: smile
# voice: eg_cairo_return_morning_009
……おかえり、って言われた気がする
-> END
