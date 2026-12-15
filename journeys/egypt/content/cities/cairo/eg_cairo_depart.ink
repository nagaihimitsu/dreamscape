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
// 2026-12-14：宿の版と一緒に、一から書き直した（REDESIGN_20261213.md 2-5「訃報」「借金取り」・3-20）。声と写真は付けていない。
// 宿で一度も休まずに初めて発ったときだけ（宿の最初の夜 eg_cairo_hotel_first_night を見ていない）。同じフラグ eg_letter_read_1 を立てる。
// これがあるので、ルクソールに着くときは、いつも読み1と読み2の後になる（読み2は列車の夜。そちらは # when: flag eg_letter_read_1）。
// 宿の版から、ロビーの上り4と支配人の押し問答を抜いた。入りと芯は宿の版と同じ（死んだ祖母に叱られた、の一行目と、こぼしたお茶、赤ペンの名刺、
// 読み1、十二艘、売った訳、ラシードの十倍と「売りません」、最後の行のなぞなぞ）。
// 舟の字の話は、宿の版の帆の字（FE1）を、駅では切符の裏に描く。夜の汽車を、夜の舟になぞらえる話（3-20 の駅、M03）は、寝台の場面の担当。
// ラシードは写真を見て宿へ行き、支配人から「駅へ」と聞いて、タクシーに乗らずに歩いて来た（頑固者の癖の最初の見せ場）。
// 帳面の男には、彼女がうそをつかず、からかいでかわす（「このスーツケースは、わたしのです」。REDESIGN 2-5）。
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
ハーゼムだった。人の波を肩で割って、階段を二段ずつ上がってくる。手に、茶色いしみの広がった封筒を握っていた。
# speaker: heroine
# reaction: heroine,surprised,exclamation
ハーゼムさん？　どうして、ここに
# speaker: eg_hazem
宿で聞いた。支配人は教えてくれなかったけど、顔に書いてあった
# speaker: narrator
彼は手すりにつかまって息を整えた。それから、真顔で言った。
# speaker: eg_hazem
ばあちゃんに、叱られた
# speaker: heroine
# emotion: surprised
……今、ここで？
# speaker: eg_hazem
先週、死んだばあちゃんに。手紙で
# speaker: narrator
{heroine_name}が何か言う前に、ハーゼムは首を振った。
# speaker: eg_hazem
いいんだ。九十一。最後まで口が悪かった。……今日、工房を片づけてたら、ぼくあての手紙が出てきた。一行目から、これだ
# speaker: eg_hazem
「ハーゼムへ。あんたのことだから、この手紙は、お茶を飲みながら、寝ころんで読むんでしょう。起きなさい」
# speaker: heroine
# emotion: teasing
……読んでたんですね。寝ころんで
# speaker: eg_hazem
起きた。言われたとおり。そしたら、こぼれた
# speaker: heroine
# reaction: heroine,smile,music
ふふっ……ごめんなさい。おばあさま、強い
# speaker: eg_hazem
名刺を刷るたびに、赤ペンで直して送り返してくる人だよ。「カイロ一」に、二重線
# speaker: heroine
# emotion: teasing
それで、手書き
# speaker: eg_hazem
刷ると、直されるから
# speaker: narrator
ホームの灯りの下で、便せんを広げる。半分以上が薄い茶色ににじみ、にじまなかった字だけが、ぽつりぽつりと残っていた。
# speaker: narrator
# letter: letter
金は
# letter: letter
舟の腹
# letter: letter
十二
# speaker: heroine
# emotion: serious
金は、舟の腹……十二
# speaker: eg_hazem
じいちゃんは、舟大工だった。死ぬ前に、模型の舟を十二艘、彫った。上りの舟と下りの舟、二つで一組の、六組
# speaker: eg_hazem
昔の墓に入れた舟の真似だ。……ほら
# speaker: narrator
ハーゼムは、彼女の手から切符を一枚借りて、裏にボールペンで小さな舟を二つ描いた。帆のある舟と、帆のない舟。
# speaker: eg_hazem
帆を張った舟の字は、「川を上る」。南へ行く。帆のない舟の字は、「川を下る」。北へ行く
# speaker: eg_hazem
ナイルは北へ流れて、風は北から吹く。南へは風で、北へは流れで。……字が、そのまま舟の乗り方なんだ
# speaker: narrator
昔の墓の壁にある、絵で書く字だという。
# speaker: narrator
描き終えると、ハーゼムは切符を彼女の手に戻した。
# speaker: heroine
# emotion: surprised
じゃあ、今夜のわたしたちは、帆を張った舟の字だ。南へ行くから
{ cond("done eg_cairo_date_nile_felucca"):
    # speaker: heroine
    ファルーカの見習いの子も言ってた。帆を上げてるのが、上る舟って
}
# speaker: eg_hazem
……切符の裏に描いたの、返して。駅員に見せるとき、困る
# speaker: heroine
# emotion: teasing
困らないですよ。南へ行く、って書いてあるんだから
# speaker: eg_hazem
ばあちゃんは、その十二艘を四十年、工房に飾ってた。一艘も売らなかった
# speaker: eg_hazem
……先月、ぼくが売った。十二艘とも。借金があって
# speaker: narrator
ハーン・ハリーリの露店で、アドリーが言っていた。「その工房の舟は、これで十二艘とも売れた」
# speaker: heroine
# emotion: surprised
アドリーさんのお店に……？
# speaker: eg_hazem
ばあちゃんは、止めなかった。「舟は運ぶためにある。飾るためじゃない」って
# speaker: narrator
ハーゼムの目が、{heroine_name}の胸のバッグへ行った。帆の先が、口からのぞいている。目は、すぐに発車の掲示板へ逃げた。
# speaker: heroine
# emotion: teasing
……今、見ました？
# speaker: eg_hazem
時刻を見てた
# speaker: heroine
わたしのバッグに、時刻は書いてないですよ
# speaker: narrator
階段の下から、ゆっくりした足音が上がってきた。
# speaker: narrator
白い口ひげの老人だった。仕立てのいい背広に、白く埃をかぶった靴。額に、汗が光っている。
# speaker: eg_rashid
# unnamed
宿で、南行きの夜行だと聞いて、歩いてきた。タクシーは、四十ポンドと言った。距離からすれば、三十が正しい値段だ
# speaker: eg_hazem
ラシードさん……
# speaker: eg_rashid
# cutin: name
ラシードだ。手仕事の模型を集めている。ナビーラの工房の客を、四十年やった
# speaker: eg_hazem
……ばあちゃんの名前だ
# speaker: eg_rashid
四十年、あの人は、わたしに一ポンドも引かなかった。わたしも、一ポンドも足さなかった
# speaker: eg_rashid
お嬢さん。あなたが載せた舟の写真を見た。あの綱は、あの人の亡くなったご主人の結び方だ。間違いない
# speaker: eg_rashid
十二艘のうち、わたしはもう四艘、持っている。……その一艘を、譲っていただきたい。払った値の、十倍で
# speaker: eg_hazem
二十倍！　……と言いたいが、いまは持ち合わせがない！
# speaker: eg_rashid
君には聞いていない
# speaker: narrator
乗り場の番線を告げる放送が、頭の上を流れていった。{heroine_name}が、こちらを見た。
* [「売ってもいいんじゃない？」 # option: suggest_sale]
    # set: eg_cairo_suggested_sale
    # speaker: heroine
    # emotion: serious
    ……わたしの舟だよ
    # speaker: heroine
    一緒に考えてくれるのは、うれしい。でも、決めるのは、わたしにさせて
    -> refuse
* [「君の舟だよ」 # option: her_boat]
    # rel: trust +1
    # speaker: heroine
    # emotion: smile
    うん。……先に言ってもらえると、言いやすい
    -> refuse
* [黙って、彼女の手の中の舟を見る # option: look_at_boat]
    # speaker: heroine
    # emotion: shy
    ……見ないで。手が、ちょっと震えてるの。十倍って、聞いたことない数字だから
    -> refuse
= refuse
# speaker: heroine
# emotion: serious
売りません
# speaker: heroine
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
ラシードは便せんをホームの灯りにかざし、すぐに下ろした。口ひげの下で、何かが笑った。
# speaker: eg_rashid
読めなくていい。これは、あの人のなぞなぞの書き方だ。四十年前、わたしに出して、わたしが、とうとう解けなかったなぞだ
# speaker: heroine
# emotion: surprised
答え、知ってるんですか
# speaker: eg_rashid
問いは覚えている。答えは、あの人が教えずに逝った。……四十年、毎週聞いた。毎週、「来週」と言われた
# speaker: eg_rashid
知りたければ、ギザへ来なさい。スフィンクスの前でなら、問うてもいい。……あそこでは、なぞで決めるのが筋だ
# speaker: narrator
そのとき、ハーゼムが急に、{heroine_name}のスーツケースの陰にしゃがんだ。スーツケースは、彼より少し小さかった。
# speaker: narrator
ホームを、きちんと髪を分けた男が歩いてくる。わきに、分厚い帳面。乗客の顔を、一人ずつ確かめるように見ている。
# speaker: eg_salah
# unnamed
失礼。……ハーゼムという青年を、見かけませんでしたか
# speaker: heroine
# emotion: teasing
ハーゼム……「カイロ一」の、ハーゼムさん？
# speaker: eg_salah
# unnamed
一、かどうかは存じませんが
# speaker: narrator
帳面の男の目が、スーツケースの横からはみ出した靴の先へ行った。{heroine_name}は、にっこりした。
# speaker: heroine
# emotion: smile
このスーツケースは、わたしのです。中身も、わたしのです
# speaker: eg_salah
# unnamed
……そうですか。では、お荷物は、お大事に。ご旅行、お気をつけて
# speaker: narrator
帳面の男は、丁寧に頭を下げて、階段を下りていった。下りる前に、帳面に何か一行、書き足していた。
# speaker: narrator
スーツケースの陰から、ハーゼムが、ゆっくり立ち上がった。
# speaker: eg_hazem
友だち。……たぶん、カイロでいちばん礼儀正しい
# speaker: heroine
# emotion: teasing
わたし、うそは一つも言ってないですからね。中身が、ちょっと増えただけ
# speaker: eg_hazem
……アドリーなら、十二艘の行き先を帳面につけてる。行き先さえ分かれば
# speaker: narrator
{heroine_name}は、バッグから舟を出して、そっと耳の横で振った。
# speaker: heroine
# emotion: serious
……音、しないね
# speaker: narrator
切符の裏の、二つの小さな舟の字を、彼女は親指でなぞった。帆のある舟のほうを。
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

// 【最初の夜の後】なぞなぞのメモ（品物 eg_cairo_riddle_notes）。2026-12-15 のユーザーの案（インド編のカムラのメモのように、なぞなぞを彼女が書き留めていく）。
// 最初の夜は宿の版（宿の -3）と駅の版（出発の -3）の2つがあり、品物は1つの場面からしか手に入らない（A25）ので、
// どちらのすぐ後にも流れる短い場面にした（宿でも出発でも -2。出発では、同じ -2 の北行きのBより先に書く）。
// メモの行は、データファイルの encounters/catalog.json の linesJa に、なぞが出た場面・解けた場面の条件つきで書く。
// メモを開く行（# item_out:）：スフィンクスで書き写す所、南行きのホーム、竜骨の場面、北行きのラシード、三度目の読み、カイロのエピローグ。
=== eg_cairo_riddle_notes_start ===
# scene
# at: hotel cairo_hotel
# at: depart cairo
# priority: -2
# when: flag eg_letter_read_1
# sources: none
# on_done: item eg_cairo_riddle_notes
{ cond("seen eg_cairo_depart_first_night"):
    # background: eg_bg_cairo_station
    # speaker: narrator
    # item_show: eg_cairo_riddle_notes
    {heroine_name}は手帳を出して、いちばんうしろの白い頁に、一行だけ書いた。手紙の、読めない最後の行のこと。
- else:
    # background: eg_bg_cairo_hotel
    # speaker: narrator
    # item_show: eg_cairo_riddle_notes
    {heroine_name}は手帳をいちばんうしろからめくって、白い頁に、一行だけ書いた。手紙の、読めない最後の行のこと。
}
# speaker: heroine
# emotion: teasing
なぞなぞは、うしろの頁。……解けたら、答えも書くの
-> END

// 【出発・初めて（2）ホーム】時点の推理クイズB「駅を見捨てた王」（拡張の設計 2.1）。
// 2026-12-14 に一から書き直した（前の稿の「記者だと思いこまれる」「手紙を出して十一年、返事は一度もなかった」はやめた。REDESIGN_20261213.md 2-5 の駅の新聞売り）。
// 芯：ムスタファ（架空。69歳。子どものころからラムセス駅前の王の足もとで新聞を売ってきた）は、売り声の見出しを、毎晩、自分で付ける。
//   今夜の見出しは「王、駅を見捨てる！」。新聞のどこにも、その記事はない（「新聞の見出しは記者が書く。売り声の見出しは、新聞売りが書く」）。
//   彼女がその見出しの裏を取る（推理クイズB）。崩れたあと、二人で新しい見出しを考え、最後にムスタファが、ホームじゅうに新しい見出しを叫ぶ（ほほえましい落ち）。
// 王の写しが、運ぶ数週間前に同じ道を先に運ばれた（Wikipedia「Statue of Ramesses II」）のを、彼は「すり替えだ」と思い、売り声にして三日売った（【仮定】の思い出）。
// 推理の資料と正解、3つのクイズの ID と答え、品物 eg_cairo_ticket_stub（窓に飛びこむ夕刊。投げこむ所は eg_cairo_depart_first の発車の後）は変えていない。
// 事実（区分は【事実】：出典は、クイズの欄の問題の cairo.data.json の sources と、観光地 cairo_ramses_station の手がかり）：
// 像は1820年にミト・ラヒーナで6つに割れて見つかり、1955年にナセルがカイロの中央駅前のバーブ・アル＝ハディード広場へ移し、広場はラムセス広場に。
// 2006年、汚染と車・地下鉄の揺れから守るためギザの台地の仮の置き場へ（8月25日、立てたまま一塊で、10時間。数週間前に写しが同じ道を運ばれた）。
// 仮の置き場で修復を受け、2018年に400m先の大エジプト博物館の入口の大広間へ。映画『カイロ駅』（1958、シャヒーン監督）のアラビア語の題は「バーブ・アル＝ハディード（鉄の門）」で、駅で新聞を売る青年の話。
// 寝台はもうラムセス駅から出ず、ラムセス駅に寝台の切符の窓口がある（Seat61）。
// 言い切らないこと：駅の名がラムセス広場から来た、映画の題が広場から取られた（どちらも出典にない。「同じ名前」までにする）、
// 寝台がラムセス駅から出なくなった年、新しい駅ができた年、像の発見者の名、夜行の時刻、仮の置き場で像が見られたかどうか、新聞の名。
// 時点のクイズの場面：# at: depart cairo・# priority: -2。地図の出来事には書かない。# repeat: を書かないので一度きり。
// 会話の選択肢の札（hl_her の trust）は1回。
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
# speaker: eg_mustafa
# unnamed
夕刊！　夕刊！　王、駅を見捨てる！　夕刊！
# speaker: narrator
新聞の束を小脇に抱えた老人が、窓から窓へ歩きながら、よく通る声を張りあげていた。
# speaker: heroine
# reaction: heroine,surprised,question
王さま？　……王さまが、駅を？
# speaker: narrator
彼女は財布を出して、一部買った。開いてみる。アラビア語の見出しが、右から左へ並んでいる。もちろん、一字も読めない。
# speaker: heroine
あの……王さまの記事、どこですか。写真だけでも
# speaker: eg_mustafa
# unnamed
載っておりません
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
……え？
# speaker: eg_mustafa
# unnamed
新聞の見出しは、記者が書く。売り声の見出しは、新聞売りが書く。五十年、わたくしは、毎晩、自分で付けております
# speaker: eg_mustafa
# unnamed
今夜の見出しは、それです。王、駅を見捨てる
* [「その見出し、本当ですか」 # option: ask_true]
    # speaker: eg_mustafa
    # unnamed
    本当でなければ、五十年も叫びません。……いや、五十年は叫んでおりませんが
* [黙って、もう一部買う # option: buy_one]
    # speaker: narrator
    小銭を差し出すと、老人は一部を、手首だけでぱたんと二つに折って渡した。
    # speaker: eg_mustafa
    # unnamed
    見出しを信じたお客は、二部買う。……ありがたいことです
* [隣の顔を見る # option: look_first]
    # speaker: narrator
    彼女も、こちらを見ていた。新聞を胸に抱えて、目がもう、続きを聞きたがっていた。
-
# speaker: eg_mustafa
# introduce: eg_mustafa
ムスタファと申します。子どものころから、ラムセス駅の前の広場で、新聞を売っておりました。王の、足もとで
# speaker: heroine
# emotion: surprised
王さまの、足もとで？
# speaker: eg_mustafa
ええ。広場には、石の大きな王が立っていた。南へ行く寝台は、毎晩、あの駅から出た
# speaker: eg_mustafa
発つ前の窓に夕刊を投げこむのが、わたくしの商売で
# speaker: eg_mustafa
ところが、王が先に、広場からいなくなった。それから夜行も、この新しい……建物から出るようになった
# speaker: eg_mustafa
わたくしは、束を抱えて、夜行のほうについてきた。王には、ついていけませんでしたからな
{ cond("done eg_cairo_main_gem_battle"):
    # speaker: heroine
    # reaction: heroine,surprised,sparkle
    その王さまなら、わたし、会いました。大エジプト博物館の、入口の大広間で
    # speaker: eg_mustafa
    ……向こうで、ちゃんと立っていましたか
    # speaker: heroine
    # emotion: smile
    はい。首が痛くなるくらい、まっすぐに
    # speaker: eg_mustafa
    そうですか。……まっすぐに、ね
}
# speaker: heroine
# emotion: serious
でも、見出しにするなら……いつ来て、いつ行ったのか、ですよね。王さまは、いつから広場にいたんですか
# speaker: narrator
ムスタファは、おや、という顔で彼女を見た。それから、新聞の束を抱え直した。
# speaker: eg_mustafa
いいところを突く。新聞売りも、「いつ」と聞かれると、うれしくなるものでして。日付は、毎日、いちばん上に刷ってありますから

::: quiz eg_cairo_ramses_station_square_name
difficulty: easy
question: 「見出しの前に、いつのことか、ですよね」と、彼女が手帳を開きます。1955年、ラムセス2世の巨大な像が、カイロの中央駅の前の広場に据えられました。そのあと、広場はどうなったでしょう？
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
ムスタファは指を折って数え、その指を、ゆっくり握った。
# speaker: eg_mustafa
わたくしより、ほんの少し先に来ただけの王だ
# speaker: eg_mustafa
……それでも、五十年あまり、あの広場の王だった。だから、見出しは、ここからです
-> eg_cairo_special_b_ramses_station_claim ->
# speaker: heroine
# emotion: teasing
客寄せ、ですか……。見出しにするなら、裏を取らないと。わたし、取ります
- (stop)
-> reasoning ->
{ reasoning_action == "press":
    -> eg_cairo_special_b_ramses_station_press ->
    -> stop
}
{ evidence_result == "failure":
    # background: eg_bg_cairo_station
    # speaker: eg_mustafa
    その紙で、王が客寄せに連れて行かれたのではない、と言えますか。わたくしの見出しは、まだ生きておりますぞ
    # speaker: heroine
    # emotion: worried
    これじゃ、裏にならない。……王さまが、いつ、どこへ動いたかの紙
    -> stop
}
# background: eg_bg_cairo_station
# speaker: narrator
ムスタファは紙を、朝刊の日付を確かめるときの癖らしく、指で一行ずつなぞった。
# speaker: narrator
2006年。2018年。指が、その間で止まった。
# speaker: eg_mustafa
十二年……
# speaker: eg_mustafa
看板を、十二年も仮の置き場に？　客を呼びたいなら、着いた次の日には入口に立てるものです。わたくしなら、そうする。一面に
# speaker: heroine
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
ムスタファは、ふいに顔を上げた。それから、少しばつが悪そうに、口ひげをなでた。
# speaker: eg_mustafa
……あの年。王が運ばれる何週間か前の晩、王とそっくりの大きな像が、王の通るはずの道を、ゆっくり運ばれていったのです
# speaker: eg_mustafa
わたくしは、てっきり、王がすり替えられるのだと思った。それで、売り声にした。「王、すり替えられる！」
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
叫んだんですか！？
# speaker: eg_mustafa
三日、よく売れました
# speaker: heroine
# reaction: heroine,teasing_big,music
ふふっ……！　でも、それ……写しを先に走らせて、道を確かめたんじゃ
# speaker: eg_mustafa
写し。……偽物を先に走らせて、本物の通る道を確かめた
# speaker: eg_mustafa
看板に、そこまでする人は、おりませんな。……今夜の見出しは、取り消しだ
# speaker: eg_mustafa
それから、もう一つ。鉄の門、と言いましたな。あの名前で呼ばれていたのは、何だったか。……お分かりかな
# speaker: heroine
# reaction: heroine,surprised,sweat
え、ええと……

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
    そう。広場の、昔の名前。映画ができたころには、広場はもうラムセス広場でしたがね
- else:
    # speaker: eg_mustafa
    広場の、昔の名前ですよ。映画ができたころには、もうラムセス広場でしたがね
}
# speaker: eg_mustafa
わたくしが一つのときの映画です。駅で新聞を売る若者の話でね。若いころ、休みの日に何度も見ました
# speaker: eg_mustafa
ほかの客は筋を見る。わたくしは、売り声ばかり聞いていた。……あれは、声の張り方が違う。腹から出ていない
# speaker: heroine
# reaction: heroine,teasing,music
そこなんだ……
{
- quiz_score == 3:
    # speaker: eg_mustafa
    三つとも。……あなたに見出しを書いてもらえば、わたくしは、もう五十年売れる
- quiz_score == 2:
    # speaker: eg_mustafa
    二つ。十分です。新聞は、毎日出るものですから。間違いは、明日の一面で直せばいい
- else:
    # speaker: eg_mustafa
    駅のことは、あまりご存じない。……それでも、裏を取りに来た。それが、いちばん大事なところです
}
# speaker: eg_mustafa
さて。取り消した見出しの、かわりがいる。今夜の夕刊が、まだこんなに残っておりますのでな
# speaker: narrator
ムスタファは束を叩いて、二人の顔を見比べた。彼女は、もう手帳を開いて、ペンを構えている。
* [「王、避難す」 # option: hl_refuge]
    # speaker: eg_mustafa
    避難す。……硬いが、いい。一面の字だ
    # speaker: heroine
    # emotion: teasing
    じゃあ、わたしは小さい見出し。「夜行も、追いかけて引っ越し」
* [「王、引っ越す」 # option: hl_moved]
    # speaker: eg_mustafa
    引っ越す。……やわらかい。夕刊向きだ
    # speaker: heroine
    # emotion: teasing
    「新聞売りも、追いかけて引っ越し」って、続けたら？
* [見出しは、彼女に決めてもらう # option: hl_her]
    # rel: trust +1
    # speaker: heroine
    # reaction: heroine,surprised,question
    わたし？　……じゃあ
    # speaker: narrator
    彼女は手帳に何か書いて、消して、また書いた。
    # speaker: heroine
    # emotion: smile
    「王、手当てを受けに行く」。……どうですか。長いですか
    # speaker: eg_mustafa
    長い。売り声には、長すぎる。……だが、いちばん本当だ
-
# speaker: narrator
ホームの向こうで、南行きの列車が扉を開けて待っていた。発車には、まだ少し間がある。
# speaker: narrator
ムスタファは、すうっと胸いっぱいに息を吸った。
# speaker: eg_mustafa
夕刊！　夕刊！　王、避難す！　駅は、見捨てられておりません！　夕刊！
# speaker: narrator
売り声が、構内の放送より大きかった。ホームじゅうの人が、いっせいにこちらを振り向いた。
# speaker: heroine
# reaction: heroine,teasing_big,music
……最後の一言は、結局、自分の見出しにしちゃった
# speaker: eg_mustafa
見出しは、売り声が決める。わたくしの五十年の、いちばんの決まりです
# speaker: narrator
ムスタファは束を抱え直して、窓から窓へ歩いていった。さっきより、少し速い足取りで。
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
夜行のことと、王さまのことは……同じ理由、なんでしょうか
->->

// 【出発・初めて（3）列車の夜】南行きの夜行と、手紙の二度目の読み（2026-12-14 に一から書き直した。素材の声・写真は付けていない）。
// 拍：①ホーム。ハーゼムとラシードは、このあとのいちばん安い座席の夜行で追う（ラシード「寝台の値段は、眠る値段だ」。北行きで初めて寝台を買う譲歩の前振り）。
//   ハーゼムが手紙を彼女に預ける（品物 eg_cairo_letter は頭の # on_done:）。駅の版の読み1を見ていれば、二人はもうホームにいる。
//   ラシードが、ナビーラの最後のなぞなぞを置いていく（四十年、毎年一つ出され、毎年外した。答えを聞く者は、もういない）。
// ②発車。駅の推理クイズを遊んでいれば、ムスタファの夕刊が窓に飛びこむ（#796 の文のまま）。
// ③列車の夜（寝台なら乗務員サミールと夕食、座席なら暗い車両）。彼女が王家の谷の案内の本で、なぞなぞを解く（クイズ eg_cairo_train_twelve_gates。門の書の、夜の1時間は人の一生）。
// ④本の「太陽の舟は二隻、昼の舟と夜の舟」から、読み2：手紙を灯りに透かす（letter_light）。「上りと下り」「二つそろえて」。アドリーの帳面を持っていれば「下りの舟は、ルクソールの船長さん」。
// ⑤真夜中、列車が暗がりで止まる。アムドゥアトの7時間目（アポピスが冥界のナイルを吸って砂州を作る。死者の書108章でセトが槍で刺して吐き出させる）。噛み合いの3択。
//   ファルーカのデートを終えていれば、石の舟で沈んだセトの話につなげる。車両の音を、冥界の歓声（人の耳には蜂の羽音・金物・雄猫・牛の声）になぞらえる。漕ぎ手の名「疲れを知らぬ者」。
// ⑥寝る前（寝台の二人部屋・一人ずつ・座席）。12時間目の、大蛇の尾から入って口から子どもになって出る話で、彼女がからかう。一人ずつで段階3以上なら壁ごしのノック（train_knock）。
// 借金取りの甥ムーサの通路の場面は、借金取りを減らす（2026-12-13 のユーザー判断）ためになくした。
// ミニゲームの結果の選択肢に関係値は付けない（docs/13 4.4）。読みの後の3択は、どれも正解にしない。
// 1回目の knot は 2回目からの knot より後の番（-1）。2回目からの knot（-5）は「1回目を見た」が条件なので、初めての出発では流れない。
=== eg_cairo_depart_first ===
# scene
# at: depart cairo
# priority: -1
# when: flag eg_letter_read_1
# on_done: item eg_cairo_letter
# person: eg_hazem
# person: eg_rashid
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
    列車の扉の前で、ハーゼムが、封筒を両手で持って立っていた。
    # speaker: narrator
    ラシードは柱にもたれて、発車の時刻の札を、値札でも見るような目で眺めている。
- else:
    # speaker: eg_hazem
    # se: footsteps_run
    いた！　……間に合った
    # speaker: narrator
    ハーゼムがホームを走ってきた。少し遅れて、白い口ひげのラシードが、急がない足取りで続く。
    # speaker: eg_hazem
    宿の前で、ラシードさんに見つかった。それから、ずっと後ろにいる
    # speaker: eg_rashid
    後ろにいたのではない。わたしの前を、君が走っていただけだ
}
# speaker: heroine
# emotion: surprised
二人とも、この列車で？
{ cond("flag eg_cairo_train_class_seat"):
    # speaker: eg_hazem
    まさか。この列車は、座席でも、ぼくの一週間の稼ぎより高い
- else:
    # speaker: eg_hazem
    まさか。この列車は、ぼくの一週間の稼ぎより高い
}
# speaker: eg_hazem
このあとの、いちばん安い座席の夜行で追いかける。ルクソールに着くのは、君たちの何時間かあと。……たぶん
# speaker: eg_rashid
わたしも、あとの夜行だ
# speaker: heroine
# emotion: teasing
ラシードさんは、払えますよね？　寝台
# speaker: eg_rashid
払えるかどうかではない。寝台の値段は、運ぶ値段ではなく、眠る値段だ。眠りに、わたしは金を払わない
# speaker: eg_hazem
ばあちゃんが言ってた。「あの人は、眠るのにまで値切る」
# speaker: narrator
ハーゼムは、持っていた封筒を、{heroine_name}の前に突き出した。
# speaker: eg_hazem
これ、預かって。ぼくが持ってると、座席の夜行で、たぶん枕にする
# speaker: heroine
# emotion: surprised
……おばあさんの手紙を？
# speaker: eg_hazem
ばあちゃんの手紙だから。よだれがついたら、ばあちゃん、化けて出る
# speaker: eg_rashid
出るだろうな。あれは、そういう女だった
# speaker: narrator
{heroine_name}は封筒を受け取って、舟と同じ、胸のバッグにしまった。
# speaker: eg_rashid
……それから、これは、わたしからだ
# speaker: narrator
ラシードが、口ひげに手をやって、咳ばらいを一つした。
# speaker: eg_rashid
ナビーラの、なぞなぞだ
{ cond("done eg_cairo_main_great_sphinx_battle"):
    # speaker: heroine
    # reaction: heroine,surprised,question
    スフィンクスの前の、パンのなぞなぞとは、別の？
    # speaker: eg_rashid
    別だ。あれは、四十年かけて、半分だった一つだ
- else:
    # speaker: heroine
    # reaction: heroine,surprised,question
    手紙の、最後の行の……？
    # speaker: eg_rashid
    あれは、スフィンクスの前で問うと言ったろう。これは、別だ
}
# speaker: eg_rashid
四十年、あれは毎年一つ、新しい問題を出した。わたしは、毎年、外した
# speaker: eg_hazem
ばあちゃんは数えてた。ラシードさんの、四十敗
# speaker: eg_rashid
三十九敗だ。一つは引き分けだ。あれが、途中で答えを変えた
# speaker: eg_rashid
今年のは、まだ答えていない。答えを聞いて、笑う者が、もういないからな
# speaker: eg_rashid
「毎晩、門をくぐりながら、十二の時を渡る旅人がいる。一つの時を渡るあいだに、人の一生が、一つ過ぎる」
# speaker: eg_rashid
「それなのに、朝には、生まれたての顔で出てくる。誰だ」
# speaker: heroine
# reaction: heroine,surprised,question
……一晩で、人の一生が、十二回？
# speaker: eg_rashid
解けたら、ルクソールで言いなさい。わたしの答えと同じなら、腹が立つ。違っていたら、もっと腹が立つ
# speaker: heroine
# emotion: teasing
どっちでも怒るんですね
# speaker: eg_rashid
四十年、そうしてきた。今さら、やめ方が分からん
# speaker: narrator
# item_out: eg_cairo_riddle_notes
{heroine_name}は、手帳のうしろの頁に、なぞを書き写した。今年の分、と見出しをつけて。
# speaker: narrator
# se: whistle
笛が鳴った。
# speaker: eg_hazem
ルクソールで会おう！　カイロ一の案内人は、ルクソールでも一番だから！
# speaker: eg_rashid
それは、ルクソールの案内人が決めることだ
# background: eg_bg_cairo_night_train
# ambience: eg_amb_night_train
# speaker: narrator
列車が動きだした。
{ cond("done eg_cairo_special_b_ramses_station"):
    # speaker: narrator
    ホームの端で、新聞の束を抱えた背中が、列車と並んで歩きだした。ムスタファが、いちばん上の一部を、手首だけで二つに折る。
    # speaker: narrator
    # item_show: eg_cairo_ticket_stub
    窓のすきまへ、ひょいと。夕刊が一部、まっすぐ飛びこんできた。{heroine_name}が、両手で受け止めた。
    # speaker: heroine
    # reaction: heroine,happy,sparkle
    ……今の、すごく駅でした
    # speaker: narrator
    窓の外で、ムスタファが何か叫んだ。「王、避難す」と、たぶん「よい旅を」だった。
    # speaker: narrator
    ホームの二人も、新聞の束を抱えた背中も、すぐに灯りの向こうで小さくなった。
    # speaker: narrator
    {heroine_name}は、膝の上で夕刊を開いた。写真は、どこかの大臣の握手だった。
    # speaker: heroine
    # reaction: heroine,teasing,music
    王さまの記事、載ってない。……そうだった。見出しは、ムスタファさんの声のほうにしかないんだ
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
盆の上に、温かい皿とパン。窓の外は、もう真っ暗だ。
# speaker: heroine
# reaction: heroine,happy,music
寝台車で晩ごはん。……動く部屋で、ごはん
# speaker: eg_samir
ルクソールには、朝に着きます。少し遅れても、ご心配なく。遅れるのも、予定のうちです
# speaker: heroine
# reaction: heroine,exasperated,sweat
今の、安心していいところですか
# speaker: eg_samir
……はい。たぶん
{ cond("item eg_cairo_fanous held"):
    # speaker: narrator
    食事の後、{heroine_name}が鞄から小さなランタンを出した。ハーン・ハリーリで買った、電池のファヌースだ。
    # speaker: narrator
    スイッチを入れると、色ガラスの模様が、個室の天井に散らばった。
    # speaker: heroine
    # reaction: heroine,happy,sparkle
    ほら。部屋が、ちょっとだけ市場になった
}
-> riddle
= seat_board
# speaker: narrator
座席の車両は、もう明かりが落とされていた。前の席から、誰かの寝息が聞こえる。
# speaker: heroine
# emotion: smile
……夜行バスの修学旅行、思い出しちゃう。先生の見回りが来たら、寝たふりね
{ cond("item eg_cairo_fanous held"):
    # speaker: narrator
    彼女は膝の上で、ハーン・ハリーリで買った小さなファヌースを一度だけ灯して、すぐに消した。
    # speaker: heroine
    # reaction: heroine,teasing,music
    膝の上だけ、市場。……まわりの人、寝てるもんね
}
-> riddle
// なぞなぞ。彼女が王家の谷の案内の本で解き、答えはクイズで遊ぶ人が言う（門の書。NGA の図録）。
= riddle
{ cond("flag eg_cairo_train_class_seat"):
    # speaker: narrator
    {heroine_name}は、座席の上の小さな読書灯をつけた。鞄から、本を一冊出す。
- else:
    # speaker: narrator
    盆が下げられると、{heroine_name}は寝台に腰かけて、鞄から本を一冊出した。
}
# speaker: heroine
# emotion: teasing
カイロの本屋さんで買ったの。王家の谷の、お墓の案内。……ルクソールで、知ったかぶりをするために
# speaker: heroine
十二の時って、どこかで読んだ気がするんだよね。お墓の壁の話で
# speaker: narrator
彼女はページをめくる指を、ときどき止めた。列車が揺れて、そのたびに、灯りの輪も揺れた。
# speaker: heroine
# reaction: heroine,surprised,exclamation
……あった。ねえ、見て。「門の書」
# speaker: heroine
# emotion: serious
王さまのお墓の壁に描かれた、夜の地図なんだって
# speaker: heroine
# emotion: serious
夜は、十二の時に分かれてて、時と時の境目に、一つずつ、見張りつきの大きな門がある
# speaker: heroine
# reaction: heroine,teasing,music
答えは、まだ言わないね。……先に、あなたの答えを聞きたい

::: quiz eg_cairo_train_twelve_gates
difficulty: easy
question: ラシードが置いていった、ナビーラのなぞなぞです。「毎晩、門をくぐりながら、十二の時を渡る旅人がいる。一つの時を渡るあいだに、人の一生が、一つ過ぎる。それなのに、朝には、生まれたての顔で出てくる。誰だ」。旅人は、誰でしょう？
answer: 月。一晩かけて夜空を渡り、ひと月ごとに、細い月から生まれ直す。
answer: 太陽。夜は舟で地下の国を渡り、朝、若返って東から昇る。
answer: ナイルの水。夜のあいだに十二の水門を下り、朝には海へ出る。
correct: 2
hint: 「朝には、生まれたての顔で」。毎朝、新しい顔で出てくるものは？
right: 古代エジプトの人は、太陽は夜のあいだ、舟で地下の冥界を旅すると考えました。王の墓の壁に描かれた「門の書」では、夜の旅は12の時間に分かれ、時間と時間の間に、見張りの固い大きな門があります。そして、夜の旅の1時間は、地上の人の一生に当たる、とされます。夜の終わりに、太陽は新しく生まれ、若返って東の地平に昇ります。
wrong: 旅人は太陽です。古代エジプトの人は、太陽は夜、舟で地下の冥界を旅すると考えました。「門の書」では、夜の旅が12の時間に分かれ、時間と時間の間に、見張りの固い門があります。夜の旅の1時間は、地上の人の一生に当たります。夜の終わりに、太陽は新しく生まれ、若返って昇ります。
:::

# background: eg_bg_cairo_night_train
{ quiz_correct:
    # speaker: heroine
    # reaction: heroine,happy,sparkle
    太陽！　……だよね。わたしも、そう思った。本、読んでからだけど
- else:
    # speaker: heroine
    # reaction: heroine,teasing,music
    ぶー。正解は、太陽でした。……わたしも、本を読むまで分からなかったけどね
}
# speaker: heroine
# emotion: smile
夜の一時間で、人の一生。一晩で、十二回分。……それで、朝には、また赤ちゃんみたいな顔で出てくるの
# speaker: heroine
# emotion: teasing
ナビーラさん、四十年、こういうのを出してたんだ。ラシードさん、そりゃ負けるよ
# speaker: heroine
ルクソールで、なんて言おうかな。「太陽です」って言ったら、きっと、すごく腹を立てる。……楽しみ
-> reading
// 読み2。本の「太陽の舟は二隻」から、手紙を灯りに透かす（letter_light。docs/13・authoring/drafts/minigames/nobori_kudari.md）。
= reading
# speaker: heroine
# emotion: serious
それでね、この本、太陽の舟は二隻あるって書いてあるの。昼の空を行く、昼の舟。夜の地下を行く、夜の舟
# speaker: heroine
一隻だけじゃ、一日が回らないんだって。……二つで、ひと組
# speaker: narrator
彼女の指が、ページの上で止まった。それから、胸のバッグに行った。
# speaker: heroine
……ちょっと待って。手紙の、茶色くにじんだ所。あそこ、まだちゃんと見てない
# speaker: narrator
封筒から、にじんだ便せんを出して、灯りにかざす。
# speaker: heroine
# reaction: heroine,surprised,exclamation
ほら、インクは消えてるのに、ペンで押した跡が、うっすら残ってる。灯りに透かすと、へこんだ所だけ光るの。……一緒に探して
# speaker: narrator
# minigame: letter_light auto both_read
列車が揺れるたびに、灯りの輪が、便せんの上を行ったり来たりした。
* [灯り：二つとも、先に見つけた # option: both_read]
    # speaker: heroine
    # reaction: heroine,surprised,exclamation
    二つとも……！　わたし、まだ一つ目を探してたのに。目、よすぎない？
* [灯り：一つは、彼女が先に見つけた # option: one_read]
    # speaker: heroine
    # reaction: heroine,teasing,music
    一つずつ、だね。……ちょっとだけ、わたしのほうが早かったけど
* [灯り：二つとも、彼女が先に見つけた # option: her_read]
    # speaker: heroine
    # reaction: heroine,teasing,music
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
上りと下り。……二つそろえて
# speaker: heroine
十二艘は、上りと下りで、二つ一組。わたしの舟は、帆を上げた、上りの一艘
# speaker: heroine
# reaction: heroine,surprised,question
太陽の舟も、昼と夜で、二つ一組。……舟を彫ったおじいさん、それを知ってて、対にしたのかな
{ cond("clue eg_clue_cairo_adly_ledger"):
    # speaker: heroine
    # emotion: surprised
    アドリーさんの帳面。ルクソールの船長さんが、下りの舟を二艘、買ってた
    # speaker: heroine
    # emotion: teasing
    この列車、ルクソール行きだよ。……偶然にしては、できすぎ
- else:
    # speaker: heroine
    下りの舟は、どこにあるんだろう。十二艘とも、もう売れちゃったんだよね
}
* [「ルクソールで、下りの舟を探そう」 # option: find_down_boat]
    # rel: spark +1
    # speaker: heroine
    # emotion: happy
    うん。観光のついでに、舟探し。……ついでのほうが、大きくなりそうだけど
    # speaker: heroine
    # emotion: teasing
    昼の舟を持った二人が、夜の列車で、夜の舟を探しに行くの。ちょっと神話っぽくない？
* [「ハーゼムには、明日話そう」 # option: tell_hazem]
    # speaker: heroine
    # emotion: serious
    うん。ハーゼムさんの、おばあさんの手紙だもん。……明日、会ったら言う
    # speaker: heroine
    # emotion: teasing
    でも今夜だけは、わたしが預かってる。先に読んだのは、二人だけの内緒ね
* [「君は、どう読む？」 # option: her_reading]
    # rel: trust +1
    # speaker: heroine
    # emotion: smile
    わたし？　……そうだなあ
    # speaker: heroine
    「金は」って書いてあるのに、「取り出せ」とは、どこにも書いてないの。「そろえて」だけ
    # speaker: heroine
    # emotion: teasing
    太陽の舟だって、取り出したりしないでしょ。並べて、走らせるだけ。……そろえて、どうするんだろうね
-
# speaker: narrator
彼女は便せんを封筒に戻し、舟と並べて、胸のバッグにしまった。
-> midnight
// 真夜中、列車が暗がりで止まる。アムドゥアトの7時間目のアポピスと、死者の書108章のセト（NGA の図録）。噛み合いの3択。
= midnight
{ cond("flag eg_cairo_train_class_seat"):
    # speaker: narrator
    読書灯を消して、しばらくしたころだった。
- else:
    # speaker: narrator
    灯りを小さくして、しばらくしたころだった。
}
# speaker: narrator
長いきしみの音がして、列車が止まった。駅ではない。窓の外は、灯り一つない畑の暗がりだった。
# speaker: narrator
待っても、動かない。
# speaker: heroine
# emotion: serious
……真夜中。夜の、七つ目の時くらい
# speaker: narrator
彼女が、閉じかけた本を、もう一度開いた。
# speaker: heroine
この本ね、もう一つ、夜の地図が載ってるの。「アムドゥアト」。冥界にあるものの書
# speaker: heroine
夜の七つ目の時、真夜中ごろに、大蛇のアポピスが出るんだって。太陽の舟を止めたい蛇
# speaker: heroine
冥界のナイルの水を、音を立てて吸いこんで、川に砂州を作って、舟を乗り上げさせようとする
# speaker: heroine
# reaction: heroine,teasing,question
……今、うちの列車、砂州に乗り上げてない？
* [「セトの代わりに、前で槍を構えてくる」 # option: spear]
    # profile: bold
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,teasing_big,sweat
        槍、何で作るの。……歯ブラシ？
        # speaker: heroine
        # emotion: teasing
        座ってて。用心棒は、もっと大きくて、もっと乱暴な神さまの仕事なの
    - else:
        # speaker: narrator
        彼女は本で口をかくして、肩を揺らした。
        # speaker: heroine
        # reaction: heroine,happy,music
        じゃあ、わたしは呪文の係。この本だと、アポピスは、まず魔法で動けなくされるんだって
        # speaker: heroine
        # emotion: teasing
        ……蛇だから、もともと足はないけどね
    }
* [「アポピスも、夜食の時間なんだよ」 # option: supper]
    # profile: playful
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,exasperated,anger
        アポピスの肩を持つの？　太陽が止まったら、朝ごはんも来ないんだよ
        # speaker: heroine
        # emotion: teasing
        ……蛇に、肩はないか
    - else:
        # speaker: heroine
        # reaction: heroine,teasing_big,music
        夜中に、川を一気飲み。……喉、かわいてたのかな。一日じゅう、太陽を待ってたんだもんね
        # speaker: heroine
        # emotion: smile
        わたし、ちょっと好きになってきた。アポピス
    }
* [「続き、読んで。動くまで」 # option: read_on]
    # profile: attentive
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,exasperated,sweat
        わたしだけ働かせる気？　……読むけど。読みたいから
    - else:
        # speaker: heroine
        # reaction: heroine,shy,blush
        ……うん。こういうの、読んでって言われるの、ちょっとうれしい
        # speaker: narrator
        彼女は灯りのほうへ、本を少しかたむけた。
    }
-
# speaker: heroine
# emotion: serious
それでね。アポピスを止めるのは、セト
# speaker: heroine
# emotion: serious
死者の書だと、セトが槍で、大蛇の体を突き刺して、飲みこんだ水を、全部吐き出させるの。それで、舟は、また進める
# speaker: narrator
その時、がくん、と床が揺れた。列車が、ゆっくり動きだした。
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
……刺した。今、セトが刺した！
{ cond("done eg_cairo_date_nile_felucca"):
    # speaker: heroine
    # emotion: teasing
    ファルーカで、アッバースさんに聞いたでしょ。石の舟で競争して、沈んだセト。あの、ずるされた負け役
    # speaker: heroine
    # emotion: smile
    その人が、夜は太陽の舟の用心棒なんだって。昼の負けは、夜に取り返すのかな
- else:
    # speaker: heroine
    # emotion: teasing
    セトって、兄さんのオシリスを殺した、あのセトだよ。お話の、いちばんの悪役
    # speaker: heroine
    # emotion: smile
    その人が、夜は太陽の舟の用心棒なんだって。乱暴な力も、向ける先しだい、なのかな
}
# speaker: narrator
動きだした列車の下で、連結器が、がちゃん、がちゃん、と鳴った。どこかの窓が、細く鳴っている。
{ cond("flag eg_cairo_train_class_seat"):
    # speaker: narrator
    通路の向こうの席から、牛の鳴き声のような、大きないびきが一つ聞こえた。
- else:
    # speaker: narrator
    壁の向こうの個室から、牛の鳴き声のような、大きないびきが一つ聞こえた。
}
# speaker: heroine
# reaction: heroine,teasing_big,music
……ねえ。この本にね、冥界の人たちが太陽の舟を迎える歓声のことも書いてあるの
# speaker: heroine
# emotion: teasing
人間の耳には、蜂の羽音とか、金物をたたく音とか、雄猫の叫び声とか、牛の声に聞こえるんだって
# speaker: heroine
# emotion: teasing
神さまにだけ、ちゃんと言葉に聞こえる
# speaker: heroine
# emotion: smile
金物と、牛。……もう、二つそろってる。この列車、今、すごく歓迎されてるよ
{ cond("flag eg_cairo_train_class_seat"):
    # speaker: heroine
    # emotion: teasing
    舟を漕ぐ神さまの名前も、載ってる。「疲れを知らぬ者」「滅びない者」。古い星の名前から来てるんだって
    # speaker: heroine
    # emotion: smile
    この列車の運転士さんも、今夜は、たぶん、そういう名前
- else:
    # speaker: narrator
    # se: door_knock
    扉が、二度たたかれた。
    # speaker: eg_samir
    お休み前のお茶を、お持ちしました。……先ほどは止まりまして、失礼を。前の線路に、何かあったようで
    # speaker: heroine
    # emotion: teasing
    大きな蛇とかですか
    # speaker: eg_samir
    ……さあ。夜の線路には、いろいろおります
    # speaker: narrator
    サミールが盆を置いて出ていくと、彼女は本のページを指でたたいた。
    # speaker: heroine
    # reaction: heroine,teasing_big,music
    舟を漕ぐ神さまの名前も、載ってるの。「疲れを知らぬ者」「滅びない者」。古い星の名前から来てるんだって
    # speaker: heroine
    # emotion: smile
    今のサミールさん、絶対、その仲間だよ
}
{
- cond("flag eg_cairo_train_class_seat"):
    -> seat_night
- cond("flag eg_cairo_train_class_single"):
    -> single_rooms
- else:
    -> twin_room
}
// 寝る前。12時間目、舟は大蛇の尾から入って口から出る。入る時は老人、出る時は小さな子ども（NGA の図録）。
= twin_room
# speaker: narrator
サミールが寝台を整えて出ていくと、壁に、上と下の二段が残った。
# speaker: heroine
# reaction: heroine,teasing,music
上、わたしね。はしごって、一回登ってみたかったの
# speaker: narrator
彼女は上の段に上がって、顔だけ出した。
# speaker: heroine
# emotion: teasing
最後の、十二番目の時ではね、太陽の舟が、大きな蛇のしっぽから入って、口から出てくるの
# speaker: heroine
# emotion: teasing
入るときは、よぼよぼのお年寄り。出てくるときは、小さな子ども
# speaker: heroine
# emotion: teasing_big
だから朝、ルクソールに着いたら、わたしたち、子どもになってるかも。……切符、子ども料金にしてもらえるかな
{ cond("stage >= 3"):
    # speaker: heroine
    # reaction: heroine,shy,blush
    ……下の段まで、もう少し話しに行こうかなって、今、ちょっと思った。でも、今日はここまで
    # speaker: heroine
    # emotion: smile
    カーテン、閉めるね。おやすみ。……朝、子どもの顔で会おう
- else:
    # speaker: heroine
    # emotion: smile
    カーテン、閉めるね。……おやすみなさい。いびきは、牛くらいまでにしてね
}
# speaker: narrator
線路の継ぎ目の音が、規則正しく続いた。
-> END
= single_rooms
# speaker: narrator
二つの個室は、壁一枚で隣り合っていた。自分の個室へ戻ろうとすると、彼女が扉の前で立ち止まった。
# speaker: heroine
# emotion: teasing
最後の、十二番目の時ではね、太陽の舟が、大きな蛇のしっぽから入って、口から出てくるの
# speaker: heroine
# emotion: teasing
入るときは、よぼよぼのお年寄り。出てくるときは、小さな子ども
# speaker: heroine
# emotion: teasing_big
朝、扉を開けて、知らない子どもが立ってたら、それ、わたしだから。……ちゃんと見つけてね
{ cond("stage >= 3"):
    # speaker: heroine
    # reaction: heroine,shy,blush
    壁、薄いね。……寝る前に、ノックしてもいい？　二回なら、おやすみの合図
    -> single_knock ->
- else:
    # speaker: heroine
    # emotion: smile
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
    返したつもりの音が、ずれた。壁の向こうで、こらえきれずに吹き出す声がした。
* [ノック：返さずに、壁の向こうの音を聞いていた # option: silent]
    # speaker: narrator
    返さずにいると、壁の向こうは、少しのあいだ静かになった。それから、催促するように、もう一度だけ鳴った。
-
# speaker: narrator
# se: door_knock
そのとき、今度は扉が三回たたかれた。
# speaker: eg_samir
失礼いたしました。三回は、急ぎの用です。……朝食のお時間を、お伝えし忘れておりました
# speaker: narrator
サミールの足音が、廊下の向こうへ遠ざかっていった。壁の向こうで、彼女が枕に顔をうずめて笑う気配がした。
->->
= seat_night
# speaker: heroine
# emotion: teasing
最後の、十二番目の時ではね、太陽の舟が、大きな蛇のしっぽから入って、口から出てくるの
# speaker: heroine
# emotion: teasing
入るときは、よぼよぼのお年寄り。出てくるときは、小さな子ども
# speaker: heroine
# emotion: teasing_big
朝、ルクソールに着いたら、わたしたち、子どもになってるかも。……この座席、子ども料金にならないかな
{ cond("stage >= 3"):
    # speaker: heroine
    # reaction: heroine,shy,blush
    肩、借りたいけど……ここでは、やめとく。通路の向こうの牛さんが、起きちゃう
    # speaker: heroine
    # emotion: smile
    着いたら、起こしてね
- else:
    # speaker: heroine
    # emotion: smile
    寝顔、見ないでね。……おやすみなさい
}
# speaker: narrator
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

// 【カイロへ戻った朝】ルクソールをクリアして、初めてカイロへ戻った朝。一度だけ。2026-12-14 に一から書き直した（声・写真の札は付けていない）。
// 支配人は、ロビーが静かだった数日を「静かすぎて、少し、さびしゅうございました」と白状しかけて、取り消す。彼女は棚の舟（上り4）にも、ただいまを言う。
// パン1を見ていれば、サイードが来る（見ていなければ、パン1が次の朝に初めての顔で流れるので、出さない）。パン2の前なら呼び名（# unnamed）。
// ルクソールの宿の最初の朝を見ていれば、彼女は太陽のパンを一枚ナプキンに包んで持ち帰っていて、サイードに見せる。
// サイードの決まり（冷めたら昨日のパン。パン1）で「昨日のパンだ」「おととい、です」。彼は端をちぎって食べ、「いい種だ」とだけ言う。
// サイードは自分の話をしない（推理クイズCまで黙っている）。ベルを、いつもは一度のところ、二度鳴らす。支配人の訳は「お帰りなさいませ」。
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
北行きの夜行を降りて、まだ眠っている大通りを抜け、宿の扉を押した。
# speaker: narrator
ロビーの扇風機が、出かけた朝と同じ速さで回っていた。帳場の後ろの棚には、白い帆の舟。
# speaker: narrator
舳先に、{heroine_name}の舟と同じ目が描いてある。
# speaker: eg_cairo_hotel_manager
お帰りなさいませ。お部屋は、そのままにしてございます
# speaker: eg_cairo_hotel_manager
お留守のあいだ、ロビーは、たいへん静かでございました
{ cond("seen eg_cairo_hotel_first_night"):
    # speaker: heroine
    # emotion: teasing
    よかったですね。競りも、柱の陰の人も、なしで
- else:
    # speaker: heroine
    # emotion: teasing
    よかったですね。静かな夜が、いちばんですもんね
}
# speaker: eg_cairo_hotel_manager
はい。……静かすぎて、少し、さびしゅうございました
# speaker: heroine
# reaction: heroine,surprised,question
……今、なんて？
# speaker: eg_cairo_hotel_manager
いえ。今のは、聞かなかったことに
# speaker: narrator
{heroine_name}は、棚の舟の前で立ち止まった。胸のバッグから自分の舟を出して、隣に並べるように持ち上げる。
# speaker: heroine
# emotion: smile
ただいま。……南で、あなたの兄弟に会ってきたよ。帆を上げた舟にも、帆を下ろした舟にも
# speaker: eg_cairo_hotel_manager
当館の舟に、ご挨拶を。……恐れ入ります
# speaker: narrator
支配人は、棚の舟の向きを、ほんの少しだけ直した。兄弟の話を聞くのに、きちんとした顔をさせておきたい、とでもいうように。
{ cond("seen eg_cairo_bread_1"):
    -> bread
}
# speaker: narrator
食堂のほうから、焼きたての匂いがした。誰かが、もうパンを届けていったらしい。
# speaker: heroine
# emotion: happy
いい匂い。……明日の朝は、早起きして、いちばんに食堂へ行こう
-> END
= bread
# speaker: narrator
表で、自転車のベルが鳴った。戸口に、大きな籠を下ろす、日焼けした背中。
{ cond("seen eg_cairo_bread_2"):
    # speaker: heroine
    # emotion: happy
    サイードさん！　ただいま……じゃなくて、おはようございます
- else:
    # speaker: heroine
    # emotion: happy
    パン屋さん！　ただいま……じゃなくて、おはようございます
}
{ cond("seen eg_luxor_hotel_first_morning"):
    -> sun_bread
}
# speaker: narrator
男は、彼女の顔を見て、ほんの少しだけ目を細めた。それから、籠のいちばん上の一枚を、黙って彼女の手にのせた。
# speaker: narrator
表に、舳先の目の印。
-> bell
= sun_bread
# speaker: narrator
{heroine_name}は、鞄の底から、ナプキンの包みを出した。
# speaker: heroine
# emotion: teasing
おみやげです。ルクソールの宿の、太陽のパン。……夜行で、ずっと抱いて帰ってきたの
# speaker: narrator
包みが開くと、厚い丸いパンが出てきた。縁に、針の切れ目がぐるりと並んでいる。男は、それを見下ろした。
{ cond("seen eg_cairo_bread_2"):
    # speaker: eg_said_baker
    ……昨日のパンだ
- else:
    # speaker: eg_said_baker
    # unnamed
    ……昨日のパンだ
}
# speaker: heroine
# emotion: teasing_big
おととい、です
# speaker: narrator
男の眉が、もう一段、寄った。
# speaker: heroine
# reaction: heroine,exasperated,sweat
冷めたら昨日のパン、なんですよね。知ってます。……でも、カイロのパン屋さんに、どうしても見せたくて
# speaker: narrator
男はパンを受け取って、表を見て、裏を見て、縁の切れ目を親指でなぞった。それから、端を少しちぎって、口に入れた。
# speaker: narrator
長いこと、噛んでいた。
{ cond("seen eg_cairo_bread_2"):
    # speaker: eg_said_baker
    ……いい種だ
- else:
    # speaker: eg_said_baker
    # unnamed
    ……いい種だ
}
# speaker: heroine
# reaction: heroine,happy,music
でしょう。ほんのり、すっぱいの
# speaker: heroine
# emotion: smile
でも、印がなかったんです。どのパンにも。……毎朝、つい探しちゃった
# speaker: narrator
男は、太陽のパンをナプキンに包み直して、籠の脇に差した。代わりに、籠のいちばん上の一枚を、彼女の手にのせた。
# speaker: narrator
表に、舳先の目の印。
{ cond("seen eg_cairo_bread_2"):
    # speaker: eg_said_baker
    印は、うちのだけだ
- else:
    # speaker: eg_said_baker
    # unnamed
    印は、うちのだけだ
}
# speaker: heroine
# reaction: heroine,surprised,question
……あれ。おとといのパン、持っていっちゃうんですか
# speaker: narrator
返事はなかった。
-> bell
= bell
# speaker: narrator
男は自転車にまたがった。角を曲がる前に、ベルが、もう一度鳴った。
# speaker: eg_cairo_hotel_manager
……おや
# speaker: heroine
# reaction: heroine,surprised,question
どうかしました？
# speaker: eg_cairo_hotel_manager
あの方は、毎朝、一度しか鳴らしません。……二度目は、初めてでございます
# speaker: heroine
二度目は、どういう意味なんですか
# speaker: eg_cairo_hotel_manager
さあ。……当館では、「お帰りなさいませ」と訳しておきます
# speaker: narrator
{heroine_name}は、焼きたての一枚を両手で持ったまま、しばらく戸口を見ていた。
# speaker: heroine
# reaction: heroine,shy,blush
……ただいま
-> END
