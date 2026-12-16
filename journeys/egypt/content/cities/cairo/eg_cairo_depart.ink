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
宿を出る前に帳場へ寄ると、支配人が宿帳の新しい行に「ルクソール」と書いた。
# speaker: eg_cairo_hotel_manager
お部屋は、お戻りになる朝まで、このままにしておきます
{ cond("flag eg_letter_read_1"):
    # speaker: eg_cairo_hotel_manager
    それから、ハーゼムさんには、お二人がお発ちになる時刻をお伝えしておりません
    # speaker: eg_cairo_hotel_manager
    もっとも、お伝えしなくても、あの方は駅に来るでしょうが
    # speaker: heroine
    # emotion: teasing
    # voice: eg_cairo_depart_first_hotel_001
    ……来そうですね。それも、たぶん走って
}
# speaker: narrator
# photo: eg_album_c477 # photo_caption: バッグの口から、舟の帆の先がのぞいている
{heroine_name}は、胸のバッグの中を確かめた。バッグの口から、舟の帆の先が少しだけのぞいている。
# speaker: heroine
# emotion: smile
# voice: eg_cairo_depart_first_hotel_002
# term: eg_term_sleeper
寝台列車の切符の取り方、支配人さんに教わったの。席の種類が、いくつかあるみたい
# speaker: heroine
# voice: eg_cairo_depart_first_002
どの席にする？
{ cond("money >= 8080"):
    -> tickets
- else:
    -> reserved_seats
}
= tickets
* [寝台車の、新しく改装した車両。二人で一部屋 # option: elite_twin]
    # money: -13460
    # set: eg_cairo_train_class_elite
    # set: eg_cairo_met_samir
    # speaker: heroine
    # reaction: heroine,surprised,sparkle
    # voice: eg_cairo_depart_first_003
    新しい車両！　いいの？　なんだか、もうわくわくしてきた
    -> leave
* [寝台車。二人で一部屋 # option: standard_twin]
    # money: -11845
    # set: eg_cairo_train_class_standard
    # set: eg_cairo_met_samir
    # speaker: heroine
    # emotion: smile
    # voice: eg_cairo_depart_first_004
    二人で一部屋だね。うん、寝台車って、一度乗ってみたかったんだ
    -> leave
* [寝台車。一人ずつ別の部屋 # option: standard_single]
    # money: -16150
    # set: eg_cairo_train_class_single
    # set: eg_cairo_met_samir
    # speaker: heroine
    # reaction: heroine,surprised,question
    # voice: eg_cairo_depart_first_005
    一人ずつ別の部屋？　もしかして、気を遣ってくれた？
    # speaker: heroine
    # emotion: smile
    # voice: eg_cairo_depart_first_hotel_003
    ありがとう。でも、二部屋分だと高かったんじゃない？
    -> leave
* [座席だけの夜行列車 # option: night_seat]
    # money: -8080
    # set: eg_cairo_train_class_seat
    # speaker: heroine
    # emotion: smile
    # voice: eg_cairo_depart_first_007
    座ったまま一晩か。うん、いいと思う。浮いたお金で、ルクソールで何かおいしいものを食べよう
    -> leave
= reserved_seats
# speaker: heroine
# reaction: heroine,worried,sweat
# voice: eg_cairo_depart_first_008
あれ……今の旅行予算じゃ、どの席の切符も買えない
# speaker: narrator
# photo: eg_album_c478 # photo_caption: 手帳の旅行予算の数字とにらめっこ
彼女が手帳の数字とにらめっこしていると、帳場の向こうで支配人が小さく咳ばらいをした。
# speaker: eg_cairo_hotel_manager
失礼いたしました。お話が聞こえてしまいまして
# speaker: eg_cairo_hotel_manager
当館では毎晩、夜行列車の座席を二つ、宿の名前で押さえております
# speaker: eg_cairo_hotel_manager
お代は宿の積み立てから出しますので、お支払いはいりません
# speaker: eg_cairo_hotel_manager
先代の支配人のころからの決まりです。昔、財布をすられたお客さまがいらして、それから始めたそうで
* [「ありがとうございます。使わせてください」 # option: manager_seats]
    # set: eg_cairo_train_class_seat
    # set: eg_cairo_manager_seats
    # speaker: eg_cairo_hotel_manager
    お返しは、わたくしにではなく、いつかどこかで困っている、どなたかにしてさしあげてください
    # speaker: heroine
    # reaction: heroine,shy,sweat
    # voice: eg_cairo_depart_first_hotel_004
    借りができちゃった。返す相手が支配人さんじゃないなんて、ちょっと不思議だね
    -> leave
= leave
# speaker: narrator
支配人は宿帳を閉じると、二人が出ていくまで、玄関の扉を押さえていてくれた。
# speaker: eg_cairo_hotel_manager
どうぞ、静かな旅になりますように。……できれば、ですが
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
# term: eg_term_upper_egypt
上エジプト駅に着いて、ホームへ下りる階段の上で切符を確かめていたときだった。
# speaker: eg_hazem
# se: footsteps_run
待って！　乗る前に、ちょっと待って！
# speaker: narrator
ハーゼムだった。人ごみを肩でかき分けて、階段を二段ずつ上がってくる。
# speaker: narrator
手には、茶色いしみの広がった封筒を握っていた。
# speaker: heroine
# reaction: heroine,surprised,exclamation
ハーゼムさん？　どうしてここに？
# speaker: eg_hazem
宿で聞いたんだ。支配人は教えてくれなかったけど、顔に書いてあったよ
# speaker: narrator
彼は手すりにつかまって息を整えると、真顔で言った。
# speaker: eg_hazem
ばあちゃんに叱られた
# speaker: heroine
# emotion: surprised
えっ、おばあさまに？　今、ここで？
# speaker: eg_hazem
先週死んだばあちゃんに。手紙で叱られたんだ
# speaker: narrator
{heroine_name}が何か言う前に、ハーゼムは首を振った。
# speaker: eg_hazem
いいんだ。九十一だった。最後まで口の悪い人だったよ
# speaker: eg_hazem
今日、工房を片づけてたら、ぼくあての手紙が出てきたんだ。一行目から、これだよ
# speaker: eg_hazem
「ハーゼムへ。あんたのことだから、この手紙は、お茶を飲みながら寝ころんで読むんでしょう。起きなさい」
# speaker: heroine
# emotion: teasing
……本当に、寝ころんで読んでたんですね
# speaker: eg_hazem
だから起きたよ。言われたとおりにね。そしたら、お茶がこぼれた
# speaker: heroine
# reaction: heroine,smile,music
ふふっ……ごめんなさい。おばあさまの勝ちですね
# speaker: eg_hazem
ぼくが名刺を刷るたびに、赤ペンで直して送り返してくる人だった。「カイロ一」のところに二重線を引いてね
# speaker: heroine
# emotion: teasing
それで、「カイロ一」だけ手書きなんだ
# speaker: eg_hazem
印刷すると、直されるからね
# speaker: narrator
ハーゼムが、ホームの灯りの下で便せんを広げた。半分以上が、こぼれたお茶で薄い茶色ににじんでいる。
# speaker: narrator
にじまなかった字だけが、ぽつりぽつりと読めた。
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
じいちゃんは舟大工だった。死ぬ前に、模型の舟を十二艘彫ったんだ
# speaker: eg_hazem
川を上る舟と下る舟を二つで一組にして、六組
# speaker: eg_hazem
昔の墓に二つ一組で入れた舟を、まねたんだよ。……見てて
# speaker: narrator
ハーゼムは彼女の手から切符を一枚借りると、その裏にボールペンで小さな舟を二つ描いた。帆のある舟と、帆のない舟だ。
# speaker: eg_hazem
# local_word: eg_cairo_word_khenti
# local_word: eg_cairo_word_khedi
帆を張った舟の字は「川を上る」で、南へ行くって意味。帆のない舟の字は「川を下る」で、北へ行くって意味
# speaker: eg_hazem
ナイルは南から北へ流れて、風はたいてい北から吹く。だから、南へは帆を張って風で、北へは流れに乗って行く
# speaker: eg_hazem
字が、そのまま舟の乗り方になってるんだ
# speaker: narrator
昔の墓の壁に残っている、絵で書く字なのだそうだ。
# speaker: narrator
描き終えると、ハーゼムは切符を彼女の手に戻した。
# speaker: heroine
# emotion: surprised
じゃあ、今夜のわたしたちは、帆を張った舟の字だね。南へ行くんだから
{ cond("done eg_cairo_date_nile_felucca"):
    # speaker: heroine
    # term: eg_term_felucca
    ファルーカの見習いの子も言ってたよね。帆を上げてるのが、川を上る舟だって
}
# speaker: eg_hazem
……しまった。切符の裏に描いちゃった。駅員に見せるとき、困るよね
# speaker: heroine
# emotion: teasing
困らないですよ。「南へ行く」って書いてあるんだから
# speaker: eg_hazem
ばあちゃんは、その十二艘を四十年も工房に飾ってた。一艘も売らなかったんだ
# speaker: eg_hazem
……それを先月、ぼくが売った。十二艘とも全部。借金があってね
# speaker: narrator
そういえば、ハーン・ハリーリの露店で、アドリーが言っていた。「これで十二艘、全部売れた」と。
# speaker: heroine
# emotion: surprised
それって、アドリーさんのお店に……？
# speaker: eg_hazem
ばあちゃんは止めなかったよ。「舟は運ぶためにある。飾るためじゃない」って言ってさ
# speaker: narrator
ハーゼムの目が、{heroine_name}の胸のバッグに向いた。口から、あの舟の帆の先がのぞいている。
# speaker: narrator
ハーゼムは、すぐに発車の掲示板へ目をそらした。
# speaker: heroine
# emotion: teasing
……今、わたしの舟を見ましたよね？
# speaker: eg_hazem
発車の時刻を見てたんだよ
# speaker: heroine
わたしのバッグに、時刻は書いてないですよ
# speaker: narrator
階段の下から、ゆっくりした足音が上がってきた。
# speaker: narrator
上がってきたのは、白い口ひげの老人だった。
# speaker: narrator
仕立てのいい背広を着ているのに、靴だけは白く埃をかぶっている。額には汗が光っていた。
# speaker: eg_rashid
# unnamed
宿で、南行きの夜行に乗ると聞いて、歩いてきた
# speaker: eg_rashid
# unnamed
# term: eg_term_pound
タクシーは四十ポンドだと言った。この距離なら、三十ポンドが正しい値段だ
# speaker: eg_hazem
ラシードさん……
# speaker: eg_rashid
# cutin: name
ラシードだ。手作りの模型を集めている。ナビーラの工房には、四十年、客として通った
# speaker: eg_hazem
……ナビーラは、ばあちゃんの名前だ
# speaker: eg_rashid
四十年のあいだ、あの人は、わたしに一ポンドもまけなかった。わたしも、一ポンドも多く払わなかった
# speaker: eg_rashid
お嬢さん。あなたがSNSに載せた舟の写真を見た
# speaker: eg_rashid
あの綱は、あの人の亡くなったご主人の結び方だ。間違いない
# speaker: eg_rashid
十二艘のうち、四艘はもう、わたしが持っている
# speaker: eg_rashid
……その舟を、譲っていただきたい。あなたが払った値段の十倍で買おう
# speaker: eg_hazem
二十倍出す！　……と言いたいところだけど、今はお金がない！
# speaker: eg_rashid
君には聞いていない
# speaker: narrator
頭の上のスピーカーから、乗り場の番線を知らせる放送が流れた。{heroine_name}が、こちらを見た。
* [「売ってもいいんじゃない？」 # option: suggest_sale]
    # set: eg_cairo_suggested_sale
    # speaker: heroine
    # emotion: serious
    ……これは、わたしの舟だよ
    # speaker: heroine
    一緒に考えてくれるのはうれしい。でも、決めるのはわたしにさせて
    -> refuse
* [「君の舟だよ」 # option: her_boat]
    # rel: trust +1
    # speaker: heroine
    # emotion: smile
    うん。先にそう言ってもらえると、断りやすい
    -> refuse
* [黙って、バッグを押さえる彼女の手を見る # option: look_at_boat]
    # speaker: heroine
    # emotion: shy
    ……見ないで。手がちょっと震えてるの。十倍なんて、聞いたこともない値段だから
    -> refuse
= refuse
# speaker: heroine
# emotion: serious
売りません
# speaker: heroine
# term: eg_term_haggling
初めて自分で選んで、自分で値切って買った舟なんです。中に何が入っていても、いなくても
# speaker: eg_rashid
わたしにとって、値段は約束だ。正しい値段より一ポンドでも高ければ、買わない。タクシーにも乗らずに歩く
# speaker: eg_rashid
……今夜は、売る人がいなかった。それだけのことだ
# speaker: narrator
ハーゼムが、便せんのいちばん下を指さした。茶色くにじんだ中に、短い行が一つ、字の形だけうっすら残っている。
# speaker: eg_hazem
この最後の行が、どうしても読めないんだ
# speaker: eg_rashid
……見せなさい
# speaker: narrator
ラシードは便せんをホームの灯りにかざすと、すぐに下ろした。口ひげの下で、口もとが少し笑ったようだった。
# speaker: eg_rashid
読めなくていい。これは、あの人がなぞなぞを書くときの書き方だ
# speaker: eg_rashid
四十年前に、あの人がわたしに出して、わたしがとうとう解けなかったなぞだ
# speaker: heroine
# emotion: surprised
なぞなぞ……？　答えは、知ってるんですか
# speaker: eg_rashid
問いは覚えている。だが答えは、あの人が教えないまま逝ってしまった
# speaker: eg_rashid
……四十年、毎週聞いた。毎週、「また来週」と言われた
# speaker: eg_rashid
知りたければ、ギザへ来なさい。スフィンクスの前でなら、そのなぞを出してやろう
# speaker: eg_rashid
……あそこは、なぞなぞで決着をつける場所だからな
# speaker: narrator
そのとき、ハーゼムが急に、{heroine_name}のスーツケースの陰にしゃがみこんだ。
# speaker: narrator
スーツケースは、彼が隠れるには少し小さかった。
# speaker: narrator
ホームを、髪をきちんと分けた男が歩いてくる。わきに分厚い帳面を抱えて、乗客の顔を一人ずつ確かめるように見ていた。
# speaker: eg_salah
# unnamed
失礼。……ハーゼムという青年を、見かけませんでしたか
# speaker: heroine
# emotion: teasing
ハーゼム……「カイロ一の案内人」の、ハーゼムさんですか？
# speaker: eg_salah
# unnamed
カイロ一かどうかは存じませんが
# speaker: narrator
帳面の男の目が、スーツケースの横からはみ出した靴の先に止まった。{heroine_name}は、にっこりと笑った。
# speaker: heroine
# emotion: smile
このスーツケースは、わたしのです。中身も、わたしのです
# speaker: eg_salah
# unnamed
……そうですか。では、お荷物をお大事に。よいご旅行を
# speaker: narrator
帳面の男は丁寧に頭を下げると、帳面に何か一行書き足してから、階段を下りていった。
# speaker: narrator
スーツケースの陰から、ハーゼムがゆっくり立ち上がった。
# speaker: eg_hazem
あれは友だちだよ。……たぶん、カイロでいちばん礼儀正しい友だち
# speaker: heroine
# emotion: teasing
わたし、うそは一つも言ってないですからね。スーツケースの陰の荷物が、ちょっと増えてただけで
# speaker: eg_hazem
……そうだ。アドリーは、売った客を全部帳面につけてる。十二艘の行き先さえ分かれば……
# speaker: narrator
{heroine_name}は、バッグから舟を出して、そっと耳の横で振った。
# speaker: heroine
# emotion: serious
……振っても、音はしないね
# speaker: narrator
彼女は、切符の裏に描かれた二つの小さな舟の字のうち、帆のある舟のほうを親指でなぞった。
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
description: 2006年8月25日、駅前の像は、立てた姿のまま分解せずに、10時間かけてギザの台地の仮の置き場へ運ばれた。像はそこで修復を受け、2018年に、400m先の大エジプト博物館の入口の大広間へ移された。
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
    {heroine_name}は手帳を出して、いちばんうしろの白いページに一行だけ書いた。手紙の、読めなかった最後の行のことだ。
- else:
    # background: eg_bg_cairo_hotel
    # speaker: narrator
    # item_show: eg_cairo_riddle_notes
    {heroine_name}は手帳をいちばんうしろからめくって、白いページに一行だけ書いた。手紙の、読めなかった最後の行のことだ。
}
# speaker: heroine
# emotion: teasing
なぞなぞは、うしろのページに書いておくの。解けたら、答えも書くんだ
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
# term: eg_term_upper_egypt
上エジプト駅の真新しいホームに、南へ向かう長い夜行列車が入ってきた。
{ cond("seen eg_cairo_depart_first_night"):
    # speaker: narrator
    ハーゼムとラシードは、少し先の柱のそばで何か言い合っていた。寝台の値段がどうとか言っているのが聞こえる。
}
# speaker: eg_mustafa
# unnamed
夕刊！　夕刊！　王、駅を見捨てる！　夕刊！
# speaker: narrator
新聞の束を小脇に抱えた老人が、列車の窓から窓へ歩きながら、よく通る声を張りあげていた。
# speaker: heroine
# reaction: heroine,surprised,question
王さま？　王さまが、駅を見捨てたの？
# speaker: narrator
彼女は財布を出して、夕刊を一部買った。
# speaker: narrator
開いてみると、アラビア語の見出しが右から左へ並んでいる。もちろん、一字も読めない。
# speaker: heroine
あの……王さまの記事は、どこですか。写真だけでも見たいんですけど
# speaker: eg_mustafa
# unnamed
載っておりません
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
……え？
# speaker: eg_mustafa
# unnamed
新聞の見出しは、記者が書きます。ですが、売り声の見出しは、新聞売りが書くのです
# speaker: eg_mustafa
# unnamed
わたくしは五十年、毎晩、自分で付けております
# speaker: eg_mustafa
# unnamed
今夜の売り声の見出しが、それです。「王、駅を見捨てる」
* [「その見出し、本当ですか」 # option: ask_true]
    # speaker: eg_mustafa
    # unnamed
    本当でなければ、五十年も叫んでおりません。……いや、この見出しを五十年叫んでいるわけではありませんが
* [黙って、もう一部買う # option: buy_one]
    # speaker: narrator
    小銭を差し出すと、老人は新聞を一部、手首の動きだけでぱたんと二つに折って渡してくれた。
    # speaker: eg_mustafa
    # unnamed
    見出しを信じたお客は、二部買ってくださる。……ありがたいことです
* [隣の彼女の顔を見る # option: look_first]
    # speaker: narrator
    彼女も、こちらを見ていた。新聞を胸に抱えたまま、早く続きを聞きたそうな目をしている。
-
# speaker: eg_mustafa
# introduce: eg_mustafa
ムスタファと申します。子どものころから、ラムセス駅の前の広場で、王の足もとで新聞を売っておりました
# speaker: heroine
# emotion: surprised
王さまの足もとで？
# speaker: eg_mustafa
# term: eg_term_sleeper
# exhibit: eg_exhibit_cairo_gem_ramesses_colossus
ええ。広場には、大きな石の王が立っていたのです。南へ行く寝台列車も、毎晩あの駅から出ておりました
# speaker: eg_mustafa
発車する前の列車の窓に、夕刊を投げこむのが、わたくしの商売でして
# speaker: eg_mustafa
ところが、まず王が広場からいなくなった。それから夜行列車も、この新しい……建物から出るようになったのです
# speaker: eg_mustafa
わたくしは新聞の束を抱えて、夜行列車のほうについてきました。王には、ついていけませんでしたからな
{ cond("done eg_cairo_main_gem_battle"):
    # speaker: heroine
    # reaction: heroine,surprised,sparkle
    # exhibit: eg_exhibit_cairo_gem_ramesses_colossus
    その王さまなら、わたし、会いました。大エジプト博物館の入口の大広間で
    # speaker: eg_mustafa
    # exhibit: eg_exhibit_cairo_gem_ramesses_colossus
    ……向こうで、ちゃんと立っていましたか
    # speaker: heroine
    # emotion: smile
    # exhibit: eg_exhibit_cairo_gem_ramesses_colossus
    はい。見上げると首が痛くなるくらい、まっすぐに立ってました
    # speaker: eg_mustafa
    そうですか。……まっすぐに、ね
}
# speaker: heroine
# emotion: serious
でも、見出しにするなら、王さまがいつ来て、いつ行ったのかが大事ですよね。王さまは、いつから広場にいたんですか
# speaker: narrator
ムスタファは、おや、という顔で彼女を見た。それから、新聞の束を抱え直した。
# speaker: eg_mustafa
いいところを突きますな。新聞売りは、「いつ」と聞かれるとうれしくなるものでして
# speaker: eg_mustafa
なにしろ日付は、毎日、新聞のいちばん上に刷ってありますから

::: quiz eg_cairo_ramses_station_square_name
difficulty: easy
question: 「見出しにするなら、いつのことかが大事ですよね」と、彼女が手帳を開きます。1955年、ラムセス2世の巨大な像が、カイロの中央駅の前の広場に据えられました。そのあと、広場はどうなったでしょう？
answer: 像を運ばせた首相ナセルにちなんだ名前がつけられた。
answer: 名前が「ラムセス広場」に変わった。それまでは、バーブ・アル＝ハディード広場と呼ばれていた。
answer: 人が王の周りをぐるりと歩けるように、車が入れなくなった。
correct: 2
hint: 像は、ただ広場に立っただけではありません。地図に載っている、広場の何かも変わりました。
right: 1955年、ナセル首相は、メンフィスの近くで割れた姿で見つかっていた像を、カイロの中央駅（ラムセス駅）の前の広場へ移しました。像は元の高さに組み直されて台の上に立ち、広場の名前は「ラムセス広場」に変わりました。それまでの名前は、バーブ・アル＝ハディード広場です。
wrong: 広場は、首相の名前ではなく王の名前をもらって、「ラムセス広場」になりました。それまでの名前はバーブ・アル＝ハディード広場です。車も、それまでどおり広場を通り続けました。
:::

# background: eg_bg_cairo_station
{ quiz_correct:
    # speaker: eg_mustafa
    # local_word: eg_cairo_word_bab_al_hadid
    そのとおり。王が来て、広場は王の名前になりました。それまでは、バーブ・アル＝ハディード。「鉄の門」という意味です
- else:
    # speaker: eg_mustafa
    # local_word: eg_cairo_word_bab_al_hadid
    広場は、名前が「ラムセス広場」に変わったのです。それまでは、バーブ・アル＝ハディード。「鉄の門」という意味です
}
# speaker: eg_mustafa
1955年。……わたくしが生まれる二年前ですな
# speaker: narrator
ムスタファは指を折って数えると、その手をゆっくり握った。
# speaker: eg_mustafa
あの王は、わたくしが生まれるより、ほんの少し前に来ただけなのですな
# speaker: eg_mustafa
……それでも五十年あまり、あの広場の王でした。だから、今夜の見出しの話は、ここからです
-> eg_cairo_special_b_ramses_station_claim ->
# speaker: heroine
# emotion: teasing
客寄せ、ですか……。見出しにするなら、本当かどうか裏を取らないと。わたし、確かめてみます
- (stop)
-> reasoning ->
{ reasoning_action == "press":
    -> eg_cairo_special_b_ramses_station_press ->
    -> stop
}
{ evidence_result == "failure":
    # background: eg_bg_cairo_station
    # speaker: eg_mustafa
    その紙では、王が客寄せに連れて行かれたのではない、とは言えませんな。わたくしの見出しは、まだ生きておりますぞ
    # speaker: heroine
    # emotion: worried
    これじゃ、裏は取れないね。……王さまが、いつ、どこへ動いたかが分かる紙を探さなきゃ
    -> stop
}
# background: eg_bg_cairo_station
# speaker: narrator
ムスタファは、その紙を指で一行ずつなぞった。朝刊の日付を確かめるときの癖らしい。
# speaker: narrator
指が、「2006年」と「2018年」のあいだで止まった。
# speaker: eg_mustafa
十二年……
# speaker: eg_mustafa
看板を、十二年も仮の置き場に置いておく？　客を呼びたいなら、着いた次の日には入口に立てるものです
# speaker: eg_mustafa
わたくしなら、そうします。新聞で言えば、すぐ一面に載せるところです
# speaker: heroine
王さまは、その置き場で手当てを受けてたみたいです。直してから、博物館へ運んだって
# speaker: eg_mustafa
手当て……。では、王はあの広場で、どこかを悪くしていたのですか

::: quiz eg_cairo_ramses_station_what_harmed
difficulty: easy
question: 「では、王はあの広場で、どこかを悪くしていたのですか」と、ムスタファは紙に指を当てたまま言います。2006年まで、広場の像を傷めていたものは何だったでしょう？
answer: 足もとの噴水の水。少しずつ石にひびを入れていた。
answer: 駅の拡声器。大きな音で、昼も夜も石を揺らしていた。
answer: 車の排気で汚れた空気と、車や地下鉄の絶え間ない揺れ。
correct: 3
hint: 駅前の広場には、朝から晩まで何が集まっていたでしょう。三千年もった石を、五十年で傷めそうなものは？
right: ラムセス広場は、像には向かない場所でした。車の排気で汚れた空気と、車や地下鉄の絶え間ない揺れに、像がさらされていたからです。2006年、政府は像をギザへ移すことを決めました。8月25日、像は立てた姿のまま分解されずに、2台の平らな荷台の車に載せられ、10時間かけて運ばれました。2018年には、大エジプト博物館の入口の大広間へ移されています。
wrong: 像を傷めていたのは、噴水の水でも拡声器の音でもなく、車の排気で汚れた空気と、車や地下鉄の絶え間ない揺れでした。それで2006年、像はギザへ移され、2018年に大エジプト博物館の入口の大広間に入りました。
:::

# background: eg_bg_cairo_station
{ quiz_correct:
    # speaker: eg_mustafa
    # term: eg_term_metro
    車の煙と、揺れ。……地下鉄なら、わたくしの足の下も毎日通っておりました。新聞の束の紐が、ときどき震えたものです
- else:
    # speaker: eg_mustafa
    # term: eg_term_metro
    車の煙と、車や地下鉄の揺れだそうです。……地下鉄なら、わたくしの足の下も毎日通っておりました
}
# speaker: eg_mustafa
三千年ももちこたえた王が、駅の前で過ごした五十年で、傷みはじめていたのですな
# speaker: eg_mustafa
わたくしの売る新聞が黄ばむよりずっとゆっくり、でも、ずっと確かに
# speaker: narrator
ムスタファはふいに顔を上げると、少しばつが悪そうに口ひげをなでた。
# speaker: eg_mustafa
……あの年のことです。王が運ばれる何週間か前の晩でした
# speaker: eg_mustafa
王とそっくりの大きな像が、王の通る予定の道を、ゆっくり運ばれていったのです
# speaker: eg_mustafa
わたくしは、てっきり王がすり替えられるのだと思いました。それで、売り声の見出しにしたのです。「王、すり替えられる！」と
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
それを、叫んだんですか！？
# speaker: eg_mustafa
三日間、よく売れました
# speaker: heroine
# reaction: heroine,teasing_big,music
ふふっ……！　でも、それって……本物を運ぶ前に、そっくりな写しで道を確かめたんじゃないですか？
# speaker: eg_mustafa
写し……。偽物を先に運んで、本物が通れるかどうか、道を確かめたと
# speaker: eg_mustafa
ただの看板のために、そこまでする人はおりませんな。……今夜の見出しは、取り消しです
# speaker: eg_mustafa
それから、もう一つ。さっきの「鉄の門」という名前ですがね。あの名前で呼ばれていたのは、何だったか。……お分かりかな
# speaker: heroine
# reaction: heroine,surprised,sweat
え、ええと……

::: quiz eg_cairo_ramses_station_iron_gate
difficulty: medium
question: 「それから、もう一つ」とムスタファが言います。ユーセフ・シャヒーン監督の1958年の映画『カイロ駅』には、アラビア語の題もあります。『バーブ・アル＝ハディード』、つまり「鉄の門」です。ほかに、その名前で呼ばれていたものは何でしょう？
answer: ラムセス広場になる前の、駅前の広場。
answer: 体の中に鉄の棒が入っている、ラムセス2世の像。
answer: 映画の最後の場面になる、シタデルの門。
correct: 1
hint: 今夜のムスタファの話に、同じ言葉が前にも一度出てきました。
right: 1958年のユーセフ・シャヒーン監督の映画『カイロ駅』は、アラビア語の題を『バーブ・アル＝ハディード（鉄の門）』といいます。駅で新聞を売る青年の話です。駅前の広場も、1955年に「ラムセス広場」と名を変えるまで、バーブ・アル＝ハディード広場と呼ばれていました。広場の名が変わった後も、同じ名前が映画の題に残っています。
wrong: 同じ名前で呼ばれていたのは、駅前の広場です。1955年に「ラムセス広場」となるまで、広場はバーブ・アル＝ハディード広場でした。映画の話は、カイロの駅の中で進み、駅の構内で終わります。
:::

# background: eg_bg_cairo_station
{ quiz_correct:
    # speaker: eg_mustafa
    そのとおり。広場の昔の名前です。映画ができたころには、広場はもうラムセス広場になっていましたがね
- else:
    # speaker: eg_mustafa
    広場の昔の名前ですよ。映画ができたころには、もうラムセス広場になっていましたがね
}
# speaker: eg_mustafa
わたくしが一歳のときの映画です。駅で新聞を売る若者の話でしてね。若いころ、休みの日に何度も見ました
# speaker: eg_mustafa
ほかの客は話の筋を見ておりましたが、わたくしは売り声ばかり聞いていました
# speaker: eg_mustafa
……あの役者の売り声は、張り方がなっていない。腹から声が出ていないのです
# speaker: heroine
# reaction: heroine,teasing,music
気になるの、そこなんだ……
{
- quiz_score == 3:
    # speaker: eg_mustafa
    三つとも正解。……あなたに見出しを書いてもらえば、わたくしは、あと五十年は売れますな
- quiz_score == 2:
    # speaker: eg_mustafa
    二つ正解。十分です。新聞は毎日出るものですから、間違いは明日の一面で直せばいいのです
- else:
    # speaker: eg_mustafa
    駅のことは、あまりご存じなかったようですな。……それでも、自分で裏を取りに来た。それが、いちばん大事なところです
}
# speaker: eg_mustafa
さて。取り消した見出しの代わりがいります。今夜の夕刊が、まだこんなに残っておりますのでな
# speaker: narrator
ムスタファは新聞の束を叩いて、二人の顔を見比べた。彼女はもう、手帳を開いてペンを構えている。
* [「王、避難す」 # option: hl_refuge]
    # speaker: eg_mustafa
    避難す。……硬いが、いい。一面の見出しにふさわしい
    # speaker: heroine
    # emotion: teasing
    じゃあ、わたしは横に付ける小さい見出しを考えます。「夜行も、追いかけて引っ越し」
* [「王、引っ越す」 # option: hl_moved]
    # speaker: eg_mustafa
    引っ越す。……やわらかくて、夕刊向きですな
    # speaker: heroine
    # emotion: teasing
    その後に、「新聞売りも、追いかけて引っ越し」って続けたらどうですか？
* [見出しは、彼女に決めてもらう # option: hl_her]
    # rel: trust +1
    # speaker: heroine
    # reaction: heroine,surprised,question
    わたしが？　……じゃあ、考えてみるね
    # speaker: narrator
    彼女は手帳に何か書いて、消して、また書いた。
    # speaker: heroine
    # emotion: smile
    「王、手当てを受けに行く」。……どうですか。長すぎますか？
    # speaker: eg_mustafa
    長いですな。売り声には長すぎる。……ですが、いちばん本当のことを言っている
-
# speaker: narrator
ホームの向こうで、南行きの列車が扉を開けて待っていた。発車には、まだ少し間がある。
# speaker: narrator
ムスタファは、すうっと胸いっぱいに息を吸った。
# speaker: eg_mustafa
夕刊！　夕刊！　王、避難す！　駅は、見捨てられておりません！　夕刊！
# speaker: narrator
その売り声は、駅の構内放送より大きかった。ホームじゅうの人が、いっせいにこちらを振り向いた。
# speaker: heroine
# reaction: heroine,teasing_big,music
……最後のひと言は、結局、自分で考えた見出しにしちゃったね
# speaker: eg_mustafa
売り声の見出しは、売る者が決める。わたくしが五十年守ってきた、いちばんの決まりです
# speaker: narrator
ムスタファは新聞の束を抱え直して、また窓から窓へ歩いていった。さっきより、少し速い足取りだった。
-> END

=== eg_cairo_special_b_ramses_station_claim ===
# background: eg_bg_cairo_station
# speaker: eg_mustafa
政府は、その王を、新しい博物館の客寄せに連れて行ったのです。人を呼ぶ看板がほしかったのでしょう
# speaker: eg_mustafa
王も夜行列車も、駅を見捨てた。……だから見出しは、「王、駅を見捨てる」なのです
->->

=== eg_cairo_special_b_ramses_station_press ===
# background: eg_bg_cairo_station
# speaker: eg_mustafa
# term: eg_term_sleeper
夜行列車だって同じです。寝台列車は、もうラムセス駅からは出ません。切符の窓口だけが、まだあちらに残っている
# speaker: eg_mustafa
切符は売るのに、列車は出さない。おかげで、わたくしも夕刊を抱えて、ここまで引っ越しです
# speaker: heroine
# emotion: serious
夜行列車がいなくなったのと、王さまがいなくなったのは……同じ理由なんでしょうか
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
    # term: eg_term_upper_egypt
    上エジプト駅のホームでは、新聞の束を抱えた老人が、列車の窓から窓へ新聞を売り歩いていた。
    # speaker: eg_mustafa
    # unnamed
    夕刊、夕刊……。南へお発ちのみなさま、夕刊はいかがですか
}
{ cond("seen eg_cairo_depart_first_night"):
    # speaker: narrator
    列車の扉の前で、ハーゼムが封筒を両手で持って立っていた。
    # speaker: narrator
    ラシードは柱にもたれて、発車時刻の表示を、まるで値札でも見るような目で眺めている。
- else:
    # speaker: eg_hazem
    # se: footsteps_run
    いた！　……よかった、間に合った
    # speaker: narrator
    ハーゼムがホームを走ってきた。少し遅れて、白い口ひげのラシードが、ゆっくりした足取りでついてくる。
    # speaker: eg_hazem
    宿の前で、ラシードさんに見つかったんだ。それから、ずっとぼくの後ろをついてくる
    # speaker: eg_rashid
    ついてきたのではない。わたしの行く先を、君が先に走っていただけだ
}
# speaker: heroine
# emotion: surprised
二人とも、この列車に乗るんですか？
{ cond("flag eg_cairo_train_class_seat"):
    # speaker: eg_hazem
    まさか。この列車は、座席でも、ぼくの一週間の稼ぎより高いんだ
- else:
    # speaker: eg_hazem
    まさか。この列車は、ぼくの一週間の稼ぎより高いんだよ
}
# speaker: eg_hazem
ぼくらは、このあとに出る、いちばん安い座席の夜行で追いかけるよ
# speaker: eg_hazem
ルクソールに着くのは、君たちの何時間かあとになる。……たぶんね
# speaker: eg_rashid
わたしも、あとの夜行に乗る
# speaker: heroine
# emotion: teasing
ラシードさんは、寝台の料金くらい払えますよね？
# speaker: eg_rashid
払えるかどうかの話ではない。寝台の料金は、運んでもらう値段ではなく、眠るための値段だ
# speaker: eg_rashid
わたしは、眠ることに金は払わない
# speaker: eg_hazem
# term: eg_term_haggling
ばあちゃんも言ってたよ。「あの人は、眠ることまで値切る」って
# speaker: narrator
ハーゼムは、持っていた封筒を、{heroine_name}の前に突き出した。
# speaker: eg_hazem
これ、預かってて。ぼくが持ってたら、座席の夜行で、たぶん枕にしちゃうから
# speaker: heroine
# emotion: surprised
……おばあさまの手紙を、わたしが？
# speaker: eg_hazem
ばあちゃんの手紙だからだよ。よだれなんかつけたら、ばあちゃんが化けて出る
# speaker: eg_rashid
出るだろうな。あれは、そういう女だった
# speaker: narrator
{heroine_name}は封筒を受け取ると、舟が入っているのと同じ、胸のバッグにしまった。
# speaker: eg_rashid
……それから、これは、わたしからだ
# speaker: narrator
ラシードが、口ひげに手をやって、咳ばらいを一つした。
# speaker: eg_rashid
ナビーラのなぞなぞだ
{ cond("done eg_cairo_main_great_sphinx_battle"):
    # speaker: heroine
    # reaction: heroine,surprised,question
    スフィンクスの前で聞いた、パンのなぞなぞとは別のですか？
    # speaker: eg_rashid
    別だ。あれは、わたしが四十年答えつづけて、毎年「半分」と言われた一問だ
- else:
    # speaker: heroine
    # reaction: heroine,surprised,question
    手紙の、読めなかった最後の行のなぞですか？
    # speaker: eg_rashid
    あれは、スフィンクスの前で出すと言ったろう。これは別のなぞだ
}
# speaker: eg_rashid
あの人は四十年、毎年一つずつ、新しいなぞなぞを出してきた。わたしは毎年、外した
# speaker: eg_hazem
ばあちゃん、ちゃんと数えてたよ。ラシードさんの四十連敗
# speaker: eg_rashid
三十九敗だ。一つは引き分けだ。あの年は、あれが途中で答えを変えたからな
# speaker: eg_rashid
今年の分には、まだ答えていない。答えを聞いて笑う者が、もういないからな
# speaker: eg_rashid
「毎晩、門をくぐりながら、十二の時を渡っていく旅人がいる。一つの時を渡るあいだに、人の一生が一つ過ぎる」
# speaker: eg_rashid
「それなのに、朝には生まれたての顔で出てくる。誰だ」
# speaker: heroine
# reaction: heroine,surprised,question
……一晩のあいだに、人の一生が十二回も過ぎるの？
# speaker: eg_rashid
解けたら、ルクソールで聞かせなさい。わたしの答えと同じなら腹が立つ。違っていたら、もっと腹が立つ
# speaker: heroine
# emotion: teasing
どっちでも怒るんですね
# speaker: eg_rashid
四十年、そうしてきた。今さら、やめ方が分からん
# speaker: narrator
# item_out: eg_cairo_riddle_notes
{heroine_name}は手帳のうしろのページに、「今年の分」と見出しをつけて、なぞを書き写した。
# speaker: narrator
# se: whistle
発車の笛が鳴った。
# speaker: eg_hazem
ルクソールで会おう！　カイロ一の案内人は、ルクソールでも一番だから！
# speaker: eg_rashid
それは、ルクソールの案内人が決めることだ
# background: eg_bg_cairo_night_train
# ambience: eg_amb_night_train
# speaker: narrator
# leave: eg_rashid
列車が動きだした。
{ cond("done eg_cairo_special_b_ramses_station"):
    # speaker: narrator
    ホームの端で、新聞の束を抱えたムスタファが、列車と並んで歩きだした。いちばん上の一部を、手首だけで二つに折っている。
    # speaker: narrator
    # item_show: eg_cairo_ticket_stub
    ムスタファがそれをひょいと投げると、夕刊は窓のすきまから、まっすぐ飛びこんできた。{heroine_name}が両手で受け止める。
    # speaker: heroine
    # reaction: heroine,happy,sparkle
    ……今の、映画の『カイロ駅』みたいだった！
    # speaker: narrator
    窓の外で、ムスタファが何か叫んでいる。聞き取れたのは「王、避難す」と、たぶん「よい旅を」だった。
    # speaker: narrator
    ホームに立つハーゼムとラシードも、新聞の束を抱えたムスタファも、すぐに駅の灯りの向こうで小さくなった。
    # speaker: narrator
    {heroine_name}は、膝の上で夕刊を開いた。一面の写真は、どこかの大臣が握手しているところだった。
    # speaker: heroine
    # reaction: heroine,teasing,music
    王さまの記事は、やっぱり載ってない。……そうだった。あの見出しは、ムスタファさんの売り声の中にしかないんだ
- else:
    # speaker: narrator
    ホームのハーゼムとラシードは、すぐに駅の灯りの向こうで小さくなった。
    # speaker: narrator
    新聞の束を抱えたあの老人だけは、見えなくなるまで、ずっとそこに立っていた。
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
個室の扉を、誰かが二度、軽くたたいた。
# speaker: eg_samir
# cutin: name
乗務員のサミールです。夕食をお持ちしました
# speaker: eg_samir
ノックは、ふだんは二回です。三回のときは、急ぎの用だと思ってください
# speaker: narrator
盆の上には、温かい料理の皿とパンがのっていた。窓の外は、もう真っ暗だ。
# speaker: heroine
# reaction: heroine,happy,music
寝台車で晩ごはんだ。……動く部屋で食べるごはんって、なんだか不思議
# speaker: eg_samir
ルクソールには、朝に着きます。少し遅れても、ご心配なく。遅れるのも予定のうちですから
# speaker: heroine
# reaction: heroine,exasperated,sweat
それって、安心していいところですか？
# speaker: eg_samir
# leave: eg_samir
……はい。たぶん
{ cond("item eg_cairo_fanous held"):
    # speaker: narrator
    # local_word: eg_cairo_word_fanous
    食事の後、{heroine_name}が鞄から小さなランタンを出した。ハーン・ハリーリで買った、電池で灯るファヌースだ。
    # speaker: narrator
    スイッチを入れると、色ガラスの模様が、個室の天井いっぱいに散らばった。
    # speaker: heroine
    # reaction: heroine,happy,sparkle
    ほら。部屋が、ちょっとだけハーン・ハリーリの市場みたいになった
}
-> riddle
= seat_board
# speaker: narrator
座席の車両は、もう明かりが暗くしてあった。前の席から、誰かの寝息が聞こえる。
# speaker: heroine
# emotion: smile
……修学旅行の夜行バスを思い出しちゃう。先生が見回りに来たら、寝たふりね
{ cond("item eg_cairo_fanous held"):
    # speaker: narrator
    # local_word: eg_cairo_word_fanous
    彼女は膝の上で、ハーン・ハリーリで買った小さなファヌースを一度だけ灯して、すぐに消した。
    # speaker: heroine
    # reaction: heroine,teasing,music
    膝の上だけ、市場みたいになった。……まわりの人が寝てるから、これだけね
}
-> riddle
// なぞなぞ。彼女が王家の谷の案内の本で解き、答えはクイズで遊ぶ人が言う（門の書。NGA の図録）。
= riddle
{ cond("flag eg_cairo_train_class_seat"):
    # speaker: narrator
    {heroine_name}は座席の上の小さな読書灯をつけて、鞄から本を一冊出した。
- else:
    # speaker: narrator
    盆が下げられると、{heroine_name}は寝台に腰かけて、鞄から本を一冊出した。
}
# speaker: heroine
# emotion: teasing
カイロの本屋さんで買ったの。王家の谷のお墓の案内の本。……ルクソールで知ったかぶりをするためにね
# speaker: heroine
「十二の時」って、この本のどこかで読んだ気がするんだよね。お墓の壁の話だったと思う
# speaker: narrator
彼女はページをめくりながら、ときどき指を止めた。列車が揺れるたびに、灯りの輪も揺れる。
# speaker: heroine
# reaction: heroine,surprised,exclamation
# term: eg_term_book_of_gates
……あった。ねえ、見て。「門の書」だって
# speaker: heroine
# emotion: serious
王さまのお墓の壁に描かれた、夜の地図なんだって
# speaker: heroine
# emotion: serious
夜は十二の時に分かれてて、時と時の境目に一つずつ、見張りのいる大きな門があるの
# speaker: heroine
# reaction: heroine,teasing,music
答えは、まだ言わないね。……先に、あなたの答えを聞きたい

::: quiz eg_cairo_train_twelve_gates
difficulty: easy
question: ラシードが置いていった、ナビーラのなぞなぞです。「毎晩、門をくぐりながら、十二の時を渡っていく旅人がいる。一つの時を渡るあいだに、人の一生が一つ過ぎる。それなのに、朝には生まれたての顔で出てくる。誰だ」。旅人は、誰でしょう？
answer: 月。一晩かけて夜空を渡り、ひと月ごとに、細い月から生まれ直す。
answer: 太陽。夜は舟で地下の国を渡り、朝、若返って東から昇る。
answer: ナイルの水。夜のあいだに十二の水門を下り、朝には海へ出る。
correct: 2
hint: 「朝には生まれたての顔で」。毎朝、新しい顔で出てくるものは？
right: 古代エジプトの人は、太陽は夜のあいだ、舟で地下の冥界を旅すると考えました。王の墓の壁に描かれた「門の書」では、夜の旅は12の時間に分かれ、時間と時間の間に、見張りが守る大きな門があります。そして、夜の旅の1時間は、地上の人の一生に当たる、とされます。夜の終わりに、太陽は新しく生まれ、若返って東の地平に昇ります。
wrong: 旅人は太陽です。古代エジプトの人は、太陽は夜、舟で地下の冥界を旅すると考えました。「門の書」では、夜の旅が12の時間に分かれ、時間と時間の間に、見張りが守る門があります。夜の旅の1時間は、地上の人の一生に当たります。夜の終わりに、太陽は新しく生まれ、若返って昇ります。
:::

# background: eg_bg_cairo_night_train
{ quiz_correct:
    # speaker: heroine
    # reaction: heroine,happy,sparkle
    太陽！　だよね。わたしも、そう思った。……本を読んでからだけど
- else:
    # speaker: heroine
    # reaction: heroine,teasing,music
    ぶー。正解は、太陽でした。……わたしも、本を読むまで分からなかったけどね
}
# speaker: heroine
# emotion: smile
夜の一時間が、人の一生ひとつ分。一晩で十二回分の一生を過ごして、朝には、また赤ちゃんみたいな顔で出てくるの
# speaker: heroine
# emotion: teasing
ナビーラさん、四十年もこういうなぞを出してたんだ。ラシードさんが負けるわけだよ
# speaker: heroine
ルクソールで、なんて言おうかな。「太陽です」って言ったら、きっとすごく腹を立てるよね。……楽しみ
-> reading
// 読み2。本の「太陽の舟は二隻」から、手紙を灯りに透かす（letter_light。docs/13・authoring/drafts/minigames/nobori_kudari.md）。
= reading
# speaker: heroine
# emotion: serious
# term: eg_term_solar_boat
それでね、この本に、太陽の舟は二隻あるって書いてあるの
# speaker: heroine
# emotion: serious
昼の空を行く昼の舟と、夜の地下を行く夜の舟
# speaker: heroine
一隻だけじゃ、一日が回らないんだって。……二隻で、ひと組なの
# speaker: narrator
彼女の指が、ページの上で止まった。それから、その手が胸のバッグに伸びた。
# speaker: heroine
……ちょっと待って。手紙の、お茶で茶色くにじんだ所。あそこを、まだちゃんと見てない
# speaker: narrator
彼女は封筒からにじんだ便せんを出して、灯りにかざした。
# speaker: heroine
# reaction: heroine,surprised,exclamation
ほら、インクは消えてるのに、ペンで押した跡がうっすら残ってる
# speaker: heroine
灯りに透かすと、へこんだ所だけ光るの。……一緒に探して
# speaker: narrator
# minigame: letter_light auto both_read
列車が揺れるたびに、灯りの輪が、便せんの上を行ったり来たりした。
* [灯り：二つとも、自分が先に見つけた # option: both_read]
    # speaker: heroine
    # reaction: heroine,surprised,exclamation
    二つとも……！　わたし、まだ一つ目を探してたのに。目、よすぎない？
* [灯り：一つは自分が、一つは彼女が先に見つけた # option: one_read]
    # speaker: heroine
    # reaction: heroine,teasing,music
    一つずつだね。……でも、ちょっとだけ、わたしのほうが早かったよ
* [灯り：二つとも、彼女が先に見つけた # option: her_read]
    # speaker: heroine
    # reaction: heroine,teasing,music
    二つとも、わたしの勝ち。……でも、灯りを持ってるほうが有利だから、ずるいか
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
十二艘は、上りの舟と下りの舟で、二つ一組だった。わたしの舟は、帆を上げた上りの舟
# speaker: heroine
# reaction: heroine,surprised,question
太陽の舟も、昼と夜で二つ一組。……舟を彫ったおじいさんは、それを知ってて、舟を二つ一組にしたのかな
{ cond("clue eg_clue_cairo_adly_ledger"):
    # speaker: heroine
    # emotion: surprised
    アドリーさんの帳面に書いてあったよね。ルクソールの船長さんが、下りの舟を二艘買ってたって
    # speaker: heroine
    # emotion: teasing
    この列車、ルクソール行きだよ。……偶然にしては、できすぎてる
- else:
    # speaker: heroine
    下りの舟は、どこにあるんだろう。十二艘とも、もう売れちゃったんだよね
}
* [「ルクソールで、下りの舟を探そう」 # option: find_down_boat]
    # rel: spark +1
    # speaker: heroine
    # emotion: happy
    うん。観光のついでに、舟探しだね。……ついでのほうが大きくなりそうだけど
    # speaker: heroine
    # emotion: teasing
    上りの舟を持った二人が、夜の列車で、下りの舟を探しに行くの。太陽の舟の話みたいで、ちょっと神話っぽくない？
* [「ハーゼムには、明日このことを話そう」 # option: tell_hazem]
    # speaker: heroine
    # emotion: serious
    うん。ハーゼムさんのおばあさまの手紙だもんね。……明日会ったら、ちゃんと言う
    # speaker: heroine
    # emotion: teasing
    でも今夜は、わたしが預かってるから。先に読んじゃったのは、二人だけの内緒ね
* [「君は、この手紙をどう読む？」 # option: her_reading]
    # rel: trust +1
    # speaker: heroine
    # emotion: smile
    わたし？　……そうだなあ
    # speaker: heroine
    「金は」って書いてあるのに、「取り出せ」とは、どこにも書いてないの。書いてあるのは「そろえて」だけ
    # speaker: heroine
    # emotion: teasing
    太陽の舟だって、中から何かを取り出したりしないでしょ。二隻そろえて走らせるだけ
    # speaker: heroine
    # emotion: teasing
    ……舟をそろえて、どうするんだろうね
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
長いきしみの音がして、列車が止まった。駅ではない。窓の外には、灯り一つない畑が暗く広がっている。
# speaker: narrator
しばらく待っても、列車は動かない。
# speaker: heroine
# emotion: serious
……真夜中だね。本で言うと、夜の七つ目の時くらいかな
# speaker: narrator
彼女は、閉じかけていた本をもう一度開いた。
# speaker: heroine
# term: eg_term_amduat
この本には、夜の地図がもう一つ載ってるの。「アムドゥアト」っていう、冥界にあるものの書
# speaker: heroine
# term: eg_term_apep
夜の七つ目の時、真夜中ごろに、大蛇のアポピスが出るんだって。太陽の舟を止めようとする蛇なの
# speaker: heroine
冥界のナイルの水を音を立てて吸いこんで、川を浅くして、舟を砂の上に乗り上げさせようとするんだって
# speaker: heroine
# reaction: heroine,teasing,question
……もしかして今、この列車も、砂に乗り上げてない？
* [「槍を持って、列車の前でアポピスを追い払ってくる」 # option: spear]
    # profile: bold
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,teasing_big,sweat
        槍なんて、どこにあるの。……歯ブラシで戦うの？
        # speaker: heroine
        # emotion: teasing
        座ってて。アポピスと戦うのは、もっと大きくて、もっと乱暴な神さまの仕事なの
    - else:
        # speaker: narrator
        彼女は本で口もとをかくして、肩を揺らして笑った。
        # speaker: heroine
        # reaction: heroine,happy,music
        じゃあ、わたしは呪文の係ね。この本だと、アポピスは、まず魔法で動けなくされるんだって
        # speaker: heroine
        # emotion: teasing
        ……蛇だから、もともと足はないけどね
    }
* [「アポピスも、夜食の時間なんじゃない？」 # option: supper]
    # profile: playful
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,exasperated,anger
        アポピスの肩を持つの？　太陽が止まったら、朝も来ないし、朝ごはんも来ないんだよ
        # speaker: heroine
        # emotion: teasing
        ……あ、蛇に肩はないか
    - else:
        # speaker: heroine
        # reaction: heroine,teasing_big,music
        真夜中に、川の水を一気飲み。……喉がかわいてたのかな。一日じゅう、太陽を待ってたんだもんね
        # speaker: heroine
        # emotion: smile
        わたし、アポピスのこと、ちょっと好きになってきた
    }
* [「列車が動くまで、続きを読んで」 # option: read_on]
    # profile: attentive
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,exasperated,sweat
        わたしだけ働かせる気？　……まあ、読むけど。わたしが読みたいからね
    - else:
        # speaker: heroine
        # reaction: heroine,shy,blush
        ……うん。「読んで」って言われるの、ちょっとうれしい
        # speaker: narrator
        彼女は灯りのほうへ、本を少しかたむけた。
    }
-
# speaker: heroine
# emotion: serious
# term: eg_term_set
それでね。アポピスを止めるのは、セトっていう神さまなの
# speaker: heroine
# emotion: serious
# term: eg_term_book_of_dead
「死者の書」だと、セトが槍で大蛇の体を突き刺して、飲みこんだ水を全部吐き出させるの
# speaker: heroine
# emotion: serious
それで、太陽の舟は、また進めるんだって
# speaker: narrator
その時、がくん、と床が揺れた。列車が、ゆっくり動きだした。
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
……刺した。今、セトが刺した！
{ cond("done eg_cairo_date_nile_felucca"):
    # speaker: heroine
    # emotion: teasing
    # term: eg_term_felucca
    ファルーカでアッバースさんに聞いたでしょ。石の舟で競争して沈んだ、セトの話。ずるをされて負けた、あの神さま
    # speaker: heroine
    # emotion: smile
    その神さまが、夜は太陽の舟の用心棒なんだって。昼に負けた分を、夜に取り返してるのかな
- else:
    # speaker: heroine
    # emotion: teasing
    # term: eg_term_osiris
    セトって、お兄さんのオシリスを殺した、あのセトだよ。エジプトの神話の、いちばんの悪役
    # speaker: heroine
    # emotion: smile
    その悪役が、夜は太陽の舟の用心棒なんだって。乱暴な力も、使いみちしだいなのかな
}
# speaker: narrator
動きだした列車の下で、連結器ががちゃん、がちゃん、と鳴った。どこかの窓も、ひゅうと細い音を立てている。
{ cond("flag eg_cairo_train_class_seat"):
    # speaker: narrator
    通路の向こうの席から、牛の鳴き声のような、大きないびきが一つ聞こえた。
- else:
    # speaker: narrator
    壁の向こうの個室から、牛の鳴き声のような、大きないびきが一つ聞こえた。
}
# speaker: heroine
# reaction: heroine,teasing_big,music
……ねえ。この本には、冥界の人たちが太陽の舟を迎えるときの歓声のことも書いてあるの
# speaker: heroine
# emotion: teasing
その歓声は、人間の耳には、蜂の羽音とか、金物をたたく音とか、雄猫の叫び声とか、牛の声に聞こえるんだって
# speaker: heroine
# emotion: teasing
神さまにだけは、ちゃんと言葉に聞こえるの
# speaker: heroine
# emotion: smile
金物の音と、牛の声。……もう二つそろってる。この列車、今、すごく歓迎されてるよ
{ cond("flag eg_cairo_train_class_seat"):
    # speaker: heroine
    # emotion: teasing
    太陽の舟を漕ぐ神さまたちの名前も載ってるよ。「疲れを知らぬ者」「滅びない者」。古い星の名前から来てるんだって
    # speaker: heroine
    # emotion: smile
    この列車の運転士さんも、今夜は、たぶんそういう名前だね
- else:
    # speaker: narrator
    # se: door_knock
    扉が、二度たたかれた。
    # speaker: eg_samir
    お休み前のお茶をお持ちしました
    # speaker: eg_samir
    ……先ほどは、列車が止まってしまい、失礼いたしました。前の線路に何かあったようで
    # speaker: heroine
    # emotion: teasing
    大きな蛇とか、ですか？
    # speaker: eg_samir
    ……さあ。夜の線路には、いろいろおります
    # speaker: narrator
    # leave: eg_samir
    サミールが盆を置いて出ていくと、彼女は本のページを指でたたいた。
    # speaker: heroine
    # reaction: heroine,teasing_big,music
    太陽の舟を漕ぐ神さまたちの名前も、載ってるの。「疲れを知らぬ者」「滅びない者」。古い星の名前から来てるんだって
    # speaker: heroine
    # emotion: smile
    今のサミールさん、絶対、その神さまたちの仲間だよ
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
サミールが寝台を整えて出ていくと、壁ぎわに、上と下の二段の寝台ができていた。
# speaker: heroine
# reaction: heroine,teasing,music
上の段は、わたしね。寝台のはしご、一回登ってみたかったの
# speaker: narrator
彼女は上の段に上がって、カーテンから顔だけ出した。
# speaker: heroine
# emotion: teasing
夜の最後の、十二番目の時ではね、太陽の舟が、大きな蛇のしっぽから入って、口から出てくるの
# speaker: heroine
# emotion: teasing
入るときの太陽は、よぼよぼのお年寄り。出てくるときは、小さな子どもになってるんだって
# speaker: heroine
# emotion: teasing_big
だから朝、ルクソールに着いたら、わたしたちも子どもになってるかも
# speaker: heroine
# emotion: teasing_big
……そしたら、切符を子ども料金にしてもらえるかな
{ cond("stage >= 3"):
    # speaker: heroine
    # reaction: heroine,shy,blush
    ……もう少し話したくて、下の段まで行こうかなって、今ちょっと思った。でも、今日はここまでね
    # speaker: heroine
    # emotion: smile
    カーテン、閉めるね。おやすみ。……朝、子どもの顔で会おうね
- else:
    # speaker: heroine
    # emotion: smile
    カーテン、閉めるね。……おやすみなさい。いびきは、さっきの牛くらいまでにしてね
}
# speaker: narrator
線路の継ぎ目を通る音が、ことん、ことん、と規則正しく続いた。
-> END
= single_rooms
# speaker: narrator
二人の個室は、壁一枚をはさんで隣り合っていた。自分の個室へ戻ろうとすると、彼女が扉の前で立ち止まった。
# speaker: heroine
# emotion: teasing
夜の最後の、十二番目の時ではね、太陽の舟が、大きな蛇のしっぽから入って、口から出てくるの
# speaker: heroine
# emotion: teasing
入るときの太陽は、よぼよぼのお年寄り。出てくるときは、小さな子どもになってるんだって
# speaker: heroine
# emotion: teasing_big
だから朝、扉を開けて知らない子どもが立ってたら、それはわたしだから。……ちゃんと見つけてね
{ cond("stage >= 3"):
    # speaker: heroine
    # reaction: heroine,shy,blush
    この壁、薄いね。……寝る前に、壁をノックしてもいい？　二回なら、おやすみの合図
    -> single_knock ->
- else:
    # speaker: heroine
    # emotion: smile
    # leave: heroine
    隣の部屋が静かすぎたら、壁をたたくからね。……冗談。おやすみなさい
}
# speaker: narrator
しばらくして、壁の向こうから、軽い音が二つ聞こえた。
-> END
// ───── 壁ごしのノック（2026-11-30）。ミニゲーム「壁ごしのノック」（# minigame: train_knock）。段階3以上の分かれ道だけ。
// 彼女が壁をたたき、主人公が同じ数・同じ間で返す。途中でサミールが扉を三回たたく（返さない）。
// 噛み合いの選択ではない（場面の中の遊び）。結果の選択肢に関係値は付けない（docs/13 4.4）。どの結果でも、サミールの一言の後、「しばらくして、壁の向こうから……」へ戻る。おまかせは answered。
= single_knock
# speaker: narrator
# leave: heroine
自分の個室に入って、扉を閉める。薄い壁の向こうで、{heroine_name}が荷物を置く音がした。
# speaker: narrator
# minigame: train_knock auto answered
こつ、こつ、と壁が鳴った。ノックは、二回では終わらなかった。
* [ノック：彼女のノックを、同じ間で返した # option: answered]
    # speaker: narrator
    こちらも、同じ数、同じ間で、壁をたたき返した。壁の向こうで、くすっと笑う気配がした。
* [ノック：間がずれて、うまく返せなかった # option: mixed_up]
    # speaker: narrator
    たたき返したつもりが、間がずれてしまった。壁の向こうで、彼女がこらえきれずに吹き出す声がした。
* [ノック：返さずに、壁の向こうの音を聞いていた # option: silent]
    # speaker: narrator
    返さずにいると、壁の向こうは少しのあいだ静かになった。それから、返事をせかすように、もう一度だけ壁が鳴った。
-
# speaker: narrator
# se: door_knock
そのとき、今度は扉が三回たたかれた。
# speaker: eg_samir
失礼いたします。三回たたいたのは、急ぎの用だからです。……朝食のお時間を、お伝えし忘れておりました
# speaker: narrator
# leave: eg_samir
サミールの足音が、廊下の向こうへ遠ざかっていった。壁の向こうで、彼女が枕に顔をうずめて笑う気配がした。
->->
= seat_night
# speaker: heroine
# emotion: teasing
夜の最後の、十二番目の時ではね、太陽の舟が、大きな蛇のしっぽから入って、口から出てくるの
# speaker: heroine
# emotion: teasing
入るときの太陽は、よぼよぼのお年寄り。出てくるときは、小さな子どもになってるんだって
# speaker: heroine
# emotion: teasing_big
だから朝、ルクソールに着いたら、わたしたちも子どもになってるかも
# speaker: heroine
# emotion: teasing_big
……そしたら、この座席も子ども料金にならないかな
{ cond("stage >= 3"):
    # speaker: heroine
    # reaction: heroine,shy,blush
    肩を借りたいけど……ここではやめとく。通路の向こうの、いびきの牛さんが起きちゃうから
    # speaker: heroine
    # emotion: smile
    着いたら、起こしてね
- else:
    # speaker: heroine
    # emotion: smile
    寝顔、見ないでね。……おやすみなさい
}
# speaker: narrator
彼女は帽子を脱いで膝にのせると、窓に頭をあずけた。暗い窓の外を、ときどき小さな駅の灯りが流れていった。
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
帳場で、支配人が宿帳に、また「ルクソール」と書いた。
# speaker: eg_cairo_hotel_manager
お部屋は、このままにしておきます。……南でも、どうぞ静かな旅になりますように
# speaker: heroine
# emotion: smile
# voice: eg_cairo_depart_again_001
また切符を頼んでくるね。今度は、どの席にする？
{ cond("money >= 8080"):
    -> tickets
- else:
    -> reserved_seats
}
= tickets
* [寝台車の、新しく改装した車両。二人で一部屋 # option: elite_twin]
    # money: -13460
    # set: eg_cairo_train_class_elite
    # speaker: heroine
    # reaction: heroine,teasing,music
    # voice: eg_cairo_depart_again_002
    新しい車両で、また南へ。……ふふ、ぜいたくな往復だね
    -> twin_night
* [寝台車。二人で一部屋 # option: standard_twin]
    # money: -11845
    # set: eg_cairo_train_class_standard
    # speaker: heroine
    # emotion: smile
    # voice: eg_cairo_depart_again_003
    うん。上の段は、わたしね
    -> twin_night
* [寝台車。一人ずつ別の部屋 # option: standard_single]
    # money: -16150
    # set: eg_cairo_train_class_single
    # speaker: heroine
    # emotion: smile
    # voice: eg_cairo_depart_again_004
    一人ずつ別の部屋だね。……寝る前に、壁をノックするね
    -> single_night
* [座席だけの夜行列車 # option: night_seat]
    # money: -8080
    # set: eg_cairo_train_class_seat
    # speaker: heroine
    # emotion: smile
    # voice: eg_cairo_depart_again_005
    座席で一晩だね。夜行には、もう慣れたよ。……たぶん
    -> seat_night
= reserved_seats
# speaker: heroine
# reaction: heroine,worried,sweat
# voice: eg_cairo_depart_again_006
あれ……今の旅行予算じゃ、どの席の切符も買えないや
{ cond("flag eg_cairo_manager_seats"):
    # speaker: eg_cairo_hotel_manager
    いつもの座席が二つ、空いております。お返しは、いつか、どこかのどなたかに
- else:
    # speaker: eg_cairo_hotel_manager
    失礼いたしました。当館では毎晩、夜行列車の座席を二つ、宿の名前で押さえております
    # speaker: eg_cairo_hotel_manager
    お代は宿の積み立てから出しますので、お支払いはいりません
    # speaker: eg_cairo_hotel_manager
    お返しは、わたくしにではなく、いつかどこかで困っている、どなたかにしてさしあげてください
}
* [「お借りします」 # option: manager_seats]
    # set: eg_cairo_train_class_seat
    # set: eg_cairo_manager_seats
    # speaker: heroine
    # reaction: heroine,shy,sweat
    # voice: eg_cairo_depart_again_013
    返さなきゃいけない借りが、また増えちゃった
    -> seat_night
= twin_night
# background: eg_bg_cairo_station
# speaker: narrator
# leave: eg_cairo_hotel_manager
# term: eg_term_upper_egypt
上エジプト駅に着くと、南へ向かう夜行列車が、もうホームに入っていた。
{ cond("not seen eg_cairo_depart_again"):
    # speaker: narrator
    ホームの端から、「夕刊」と呼ぶ声が聞こえた気がした。
    # speaker: narrator
    振り返ったときには、新聞の束を抱えた背中は、もう柱の陰に消えていた。
}
# background: eg_bg_cairo_night_train
# ambience: eg_amb_night_train
# speaker: narrator
# se: door_knock
個室の扉が、二度たたかれた。
{ cond("flag eg_cairo_met_samir"):
    # speaker: eg_samir
    またのご乗車、ありがとうございます。ノックは二回。覚えておいでですか
    # speaker: heroine
    # reaction: heroine,teasing,music
    # voice: eg_cairo_depart_again_008
    # photo: eg_album_c520 # photo_caption: 「三回は、急ぎの用」を覚えていた彼女
    三回は、急ぎの用。……それから、遅れるのも予定のうち、ですよね
    # speaker: eg_samir
    ……お客さまに言われると、少し恥ずかしいものですね
- else:
    # speaker: eg_samir
    おや、ルクソールでお会いしたお客さまですね。……ノックの決まりは、覚えておいでですか
    # speaker: heroine
    # emotion: smile
    # voice: eg_cairo_depart_again_014
    ふだんは二回で、三回は急ぎの用、ですよね。……覚えてます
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
# leave: eg_cairo_hotel_manager
上エジプト駅に着くと、南へ向かう夜行列車が、もうホームに入っていた。
{ cond("not seen eg_cairo_depart_again"):
    # speaker: narrator
    ホームの端から、「夕刊」と呼ぶ声が聞こえた気がした。
    # speaker: narrator
    振り返ったときには、新聞の束を抱えた背中は、もう柱の陰に消えていた。
}
# background: eg_bg_cairo_night_train
# ambience: eg_amb_night_train
# speaker: narrator
# leave: heroine
夜が更けたころ、隣の部屋との壁から、軽い音が二つ聞こえた。
# speaker: heroine
# phone: received
おやすみ。今のノック、聞こえた？
-> END
= seat_night
# background: eg_bg_cairo_station
# speaker: narrator
# leave: eg_cairo_hotel_manager
上エジプト駅に着くと、南へ向かう夜行列車が、もうホームに入っていた。
{ cond("not seen eg_cairo_depart_again"):
    # speaker: narrator
    ホームの端から、「夕刊」と呼ぶ声が聞こえた気がした。
    # speaker: narrator
    振り返ったときには、新聞の束を抱えた背中は、もう柱の陰に消えていた。
}
# background: eg_bg_cairo_night_train
# ambience: eg_amb_night_train
# speaker: narrator
# photo: eg_album_c522 # photo_caption: 帽子を膝にのせて、また南へ
座席に落ち着くと、{heroine_name}は帽子を脱いで膝にのせ、窓に頭をあずけた。
# speaker: heroine
# voice: eg_cairo_depart_again_009
ルクソールに着いたら、起こしてね。……今度は、わたしのほうが先に起きるかもしれないけど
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
北行きの夜行列車を降りて、まだ眠っている大通りを抜け、宿の扉を押した。
# speaker: narrator
ロビーの扇風機は、出かけた日と同じ速さで回っていた。帳場の後ろの棚には、白い帆の舟が飾ってある。
# speaker: narrator
その舟の舳先にも、{heroine_name}の舟と同じ目が描いてある。
# speaker: eg_cairo_hotel_manager
お帰りなさいませ。お部屋は、そのままにしてございます
# speaker: eg_cairo_hotel_manager
お留守のあいだ、ロビーは、たいへん静かでございました
{ cond("seen eg_cairo_hotel_first_night"):
    # speaker: heroine
    # emotion: teasing
    よかったですね。ロビーで競りが始まることも、柱の陰に誰かが隠れることもなくて
- else:
    # speaker: heroine
    # emotion: teasing
    よかったですね。夜は静かなのがいちばんですもんね
}
# speaker: eg_cairo_hotel_manager
はい。……静かすぎて、少し、さびしゅうございました
# speaker: heroine
# reaction: heroine,surprised,question
……今、なんて？
# speaker: eg_cairo_hotel_manager
いえ。今のは、聞かなかったことにしてくださいませ
# speaker: narrator
{heroine_name}は、棚の舟の前で立ち止まった。胸のバッグから自分の舟を出して、棚の舟の隣に並べるように持ち上げる。
# speaker: heroine
# emotion: smile
ただいま。……南で、あなたの兄弟たちに会ってきたよ。帆を上げた舟にも、帆を下ろした舟にも
# speaker: eg_cairo_hotel_manager
当館の舟に、ご挨拶をいただきまして。……恐れ入ります
# speaker: narrator
支配人は、棚の舟の向きをほんの少し直した。兄弟の話を聞くのだから、きちんとさせておきたいとでもいうように。
{ cond("seen eg_cairo_bread_1"):
    -> bread
}
# speaker: narrator
食堂のほうから、焼きたてのパンの匂いがした。誰かが、もうパンを届けていったらしい。
# speaker: heroine
# emotion: happy
いい匂い。……明日の朝は、早起きして、いちばんに食堂へ行こう
-> END
= bread
# speaker: narrator
# term: eg_term_bread_bicycle
表で、自転車のベルが鳴った。戸口で、日焼けした男が大きな籠を下ろしている。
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
パンの表には、舳先の目の焼き印が押してあった。
-> bell
= sun_bread
# speaker: narrator
{heroine_name}は、鞄の底から、ナプキンの包みを出した。
# speaker: heroine
# emotion: teasing
おみやげです。ルクソールの宿で出た、太陽のパン。……夜行列車で、ずっと抱えて帰ってきたんです
# speaker: narrator
包みを開くと、厚くて丸いパンが出てきた。縁には、針で入れた細い切れ目がぐるりと並んでいる。
# speaker: narrator
男は、それを見下ろした。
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
おとといのパン、です
# speaker: narrator
男の眉間のしわが、もう一段深くなった。
# speaker: heroine
# reaction: heroine,exasperated,sweat
「冷めたら、それはもう昨日のパン」なんですよね。知ってます
# speaker: heroine
……でも、カイロのパン屋さんに、どうしても見せたくて
# speaker: narrator
男はパンを受け取ると、表を見て、裏を見て、縁の切れ目を親指でなぞった。
# speaker: narrator
それから、端を少しちぎって口に入れた。
# speaker: narrator
そして、長いこと噛んでいた。
{ cond("seen eg_cairo_bread_2"):
    # speaker: eg_said_baker
    ……いいパン種だ
- else:
    # speaker: eg_said_baker
    # unnamed
    ……いいパン種だ
}
# speaker: heroine
# reaction: heroine,happy,music
でしょう？　ほんのり、すっぱいんです
# speaker: heroine
# emotion: smile
でも、ルクソールのパンには、どれにも印がなかったんです。……毎朝、つい探しちゃいました
# speaker: narrator
男は、太陽のパンをナプキンに包み直して、籠の脇に差した。代わりに、籠のいちばん上の一枚を、彼女の手にのせた。
# speaker: narrator
パンの表には、舳先の目の焼き印が押してあった。
{ cond("seen eg_cairo_bread_2"):
    # speaker: eg_said_baker
    印があるのは、うちのパンだけだ
- else:
    # speaker: eg_said_baker
    # unnamed
    印があるのは、うちのパンだけだ
}
# speaker: heroine
# reaction: heroine,surprised,question
……あれ。おとといのパン、持っていっちゃうんですか
# speaker: narrator
返事はなかった。
-> bell
= bell
# speaker: narrator
男は自転車にまたがって、走りだした。角を曲がる前に、ベルがもう一度鳴った。
# speaker: eg_cairo_hotel_manager
……おや
# speaker: heroine
# reaction: heroine,surprised,question
どうかしました？
# speaker: eg_cairo_hotel_manager
あの方は、毎朝、ベルを一度しか鳴らしません。……二度鳴らしたのは、初めてでございます
# speaker: heroine
二度鳴らすのは、どういう意味なんですか
# speaker: eg_cairo_hotel_manager
さあ。……当館では、「お帰りなさいませ」と訳しておきます
# speaker: narrator
{heroine_name}は、焼きたての一枚を両手で持ったまま、しばらく戸口を見ていた。
# speaker: heroine
# reaction: heroine,shy,blush
……ただいま
-> END
