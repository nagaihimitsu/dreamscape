INCLUDE modules.ink
-> DONE

// ルクソールの出発の差し込み（北行きの夜行列車でカイロへ。2026-11-29、単位7a。2026-12-07 の作り直しの段2で並びを変えた）。どれも # at: depart luxor。
// 出発の時点は、ルクソールを発つたびに開く（行き来できる都市）。並び：
//   -4 eg_luxor_depart_again     2回目からの出発（eg_luxor_depart_first を見た後、毎回）。運賃を払う。
//   -3 eg_luxor_depart_first     初めての出発（一度だけ）。運賃を払う。切符の控え（品物）をもらう。
//   -2 eg_luxor_depart_rashid    ルクソールのクリアの後の、最初の出発（一度だけ）。足をくじいたラシードが、はじめて寝台を買う。
//   -1 eg_luxor_special_b_train  同じ出発の続き（一度だけ）。ホームの推理クイズB。ハーゼムの「十二艘とも確かめた。どれも空だった」。
// again を first より前に置くのは、初めての出発で first が終わった後に again が続けて流れないため
// （again の番が来たときには、まだ first を見ていない）。
// 運賃（2人分、交通 B3。米ドルを 2026-11-15 の銀行の売りの値 EGP 53.84/$ で換算）：
//   寝台 Elite 2人で1室 $250 ≈ 13,460／寝台 standard 2人で1室 $220 ≈ 11,845／standard 1人で1室ずつ $300 ≈ 16,150／
//   夜行の座席（Talgo の2等）$150 ≈ 8,080。座席の列車は寝台と時刻が別なので、時刻は言わない。
// どの運賃も払えないとき（使えるお金が 8,080 より少ないとき）だけ、払わずに乗れる選択肢が出る。
// 物語の中の理由：彼女が予約のたびに、念のため帰りの座席を二人分押さえていた（慎重さ。バイブル 04「失敗の前に考えすぎる」）。
// 乗務員サミールのノックの決まりは、南行き（eg_cairo_depart.ink）と同じ「二回。三回は急ぎの用」。
// 初めての北行きでは、南行きが座席だった（flag eg_cairo_train_class_seat）ときだけ名乗る。寝台だったなら、もう会っている。
// 2回目からは、前の回の席を台詞で言わない（どの回にどの席だったかは記録がない。2026-11-29 の編集）。
// ラシードの場面と推理クイズBは、どの切符でも同じになるように、乗る前のホームに置いた（座席の列車にはラウンジ車がないため）。

// 【出発】初めてルクソールを発つ夕方。ルクソール駅のホーム。
=== eg_luxor_depart_first ===
# scene
# at: depart luxor
# priority: -3
# person: eg_samir
# on_done: item eg_luxor_ticket_stub
# background: eg_bg_luxor_station
# speaker: narrator
ルクソール駅。北へ向かう夜の列車を待つ人で、ホームが少しずつ埋まっていく。
# speaker: heroine
# voice: eg_luxor_depart_first_001
帰りの切符、まだ決めてなかったね。……行きと同じ表だよ
# speaker: narrator
{heroine_name}が携帯の予約の画面を見せた。
# speaker: narrator
寝台は、二人で一部屋か、一人ずつの部屋。新しく改装した車両は、少し高い。
# speaker: narrator
いちばん安いのは、同じ夜に北へ走る、座席の列車だ。
# speaker: heroine
# voice: eg_luxor_depart_first_002
どれにする？　わたしは、どれでも——
# speaker: heroine
# emotion: exasperated
# voice: eg_luxor_depart_first_003
……じゃなくて。横になれる方が、うれしいな。一晩、長いから
{ cond("money >= 8080"):
    -> fares
- else:
    -> kept_seat
}

= fares
* [「新しい車両の寝台に、二人で一部屋」 # option: elite_shared]
    # money: -13460
    # speaker: heroine
    # emotion: smile
    # voice: eg_luxor_depart_first_004
    新しい方。……ちょっと贅沢だね。下の段、わたしでいい？　窓が近いから
* [「寝台に、二人で一部屋」 # option: standard_shared]
    # money: -11845
    # speaker: heroine
    # emotion: smile
    # voice: eg_luxor_depart_first_005
    下の段、わたしでいい？　窓が近いから。……上で寝相が悪くても、知らないふりしてあげる
* [「寝台を、一人ずつ一部屋」 # option: standard_single]
    # money: -16150
    # speaker: heroine
    # emotion: shy
    # voice: eg_luxor_depart_first_006
    部屋、分けてくれたんだ。……ありがとう。壁越しに、おやすみって言えるといいな
* [「座席の列車にしよう」 # option: seat]
    # money: -8080
    # speaker: heroine
    # emotion: smile
    # voice: eg_luxor_depart_first_007
    座ったまま、一晩。……でも、窓の外の灯り、ずっと数えていられるね
- -> platform

= kept_seat
# speaker: narrator
画面の数字を見比べて、{heroine_name}の指が止まった。どの席も、今の旅行予算では足りない。
# speaker: heroine
# emotion: teasing
# photo: eg_album_l177 # photo_caption: 念のため、押さえておいたの
# voice: eg_luxor_depart_first_008
……実はね。行きの切符を取ったとき、帰りの座席を二つ、押さえておいたの。念のため
# speaker: heroine
# voice: eg_luxor_depart_first_009
使わずに済んだら、黙ってるつもりだった
* [「その座席で帰ろう」 # option: kept_seat]
    # speaker: heroine
    # emotion: smile
    # voice: eg_luxor_depart_first_010
    うん。座ったまま一晩。……窓の外の灯り、一緒に数えようね
- -> platform

= platform
# speaker: narrator
# se: whistle
# photo: eg_album_l178 # photo_caption: 遅れるのも、予定のうち
ホームの端で、制服の男が笛を短く吹いた。
{ cond("flag eg_cairo_train_class_seat"):
    # speaker: eg_samir
    # cutin: name
    サミールです。寝台車の乗務員をしております。ノックは二回。三回のときは、急ぎの用です
- else:
    # speaker: eg_samir
    おや、行きの列車の。……乗務員のサミールです。帰りも、この列車に乗っております
}
# speaker: eg_samir
今夜は、少し遅れて入ってきます。ご心配なく。遅れるのも、予定のうちです
# speaker: heroine
# reaction: heroine,exasperated,sweat
# voice: eg_luxor_depart_first_011
予定のうち、なんだ……
// ファルーカのアッバースの「向こうの風を見てきてくれ」を、ここで一行だけ回収する（W3。乗った人にだけ）。
{ cond("done eg_cairo_date_nile_felucca"):
    # speaker: heroine
    # emotion: smile
    # photo: eg_album_l179 # photo_caption: 南へなびく旗
    # voice: eg_luxor_depart_first_012
    ホームの旗、南へなびいてる。……アッバースさんに言わなきゃ。ルクソールの風も、北から来てたよって
}
# speaker: narrator
# item_show: eg_luxor_ticket_stub
{heroine_name}は、手にした切符の控えを、手帳のあいだに挟んだ。
-> END

// 【出発】2回目からルクソールを発つ夕方（毎回）。短く、運賃だけ。
=== eg_luxor_depart_again ===
# scene
# at: depart luxor
# priority: -4
# when: seen eg_luxor_depart_first
# repeat: always
# person: eg_samir
# background: eg_bg_luxor_station
# speaker: narrator
ルクソール駅。北へ向かう夜の列車を待つ人で、ホームが埋まっていく。
# speaker: heroine
# emotion: smile
# voice: eg_luxor_depart_again_001
また、このホームだね。……切符、今度はどうする？
{ cond("money >= 8080"):
    -> fares
- else:
    -> kept_seat
}

= fares
* [「新しい車両の寝台に、二人で一部屋」 # option: elite_shared]
    # money: -13460
    # speaker: heroine
    # voice: eg_luxor_depart_again_002
    新しい方ね。……下の段、わたしでいい？
* [「寝台に、二人で一部屋」 # option: standard_shared]
    # money: -11845
    # speaker: heroine
    # voice: eg_luxor_depart_again_003
    下の段、わたしでいい？　窓が近いから
* [「寝台を、一人ずつ一部屋」 # option: standard_single]
    # money: -16150
    # speaker: heroine
    # voice: eg_luxor_depart_again_004
    壁越しに、おやすみって言うね
* [「座席の列車にしよう」 # option: seat]
    # money: -8080
    # speaker: heroine
    # voice: eg_luxor_depart_again_005
    窓側、今夜はあなたに譲るね
- -> platform

= kept_seat
# speaker: heroine
# emotion: teasing
# voice: eg_luxor_depart_again_008
帰りの座席、押さえてあるよ。……念のため、いつも取っておくの
* [「その座席で帰ろう」 # option: kept_seat]
    # speaker: heroine
    # emotion: smile
    # voice: eg_luxor_depart_again_007
    うん。わたしの「念のため」、けっこう役に立つでしょ
- -> platform

= platform
# speaker: eg_samir
おや、またお会いしましたね。今夜も、少し遅れます。予定のうちです
-> END

// 【出発】ルクソールのクリアの後の、最初の北行き（一度だけ）。乗る前のホームの切符の窓口。
// 南行きのホームで「寝台の値段は、眠る値段だ」と寝台代を惜しんだラシードが、神殿から宿まで歩いて足をくじき（ルクソールのエピローグでハーゼムが話す）、
// はじめて寝台を買う。頑固者の最初の譲歩（設計 6章）。値段に一ポンドも上乗せしない人が、窓口で値段を聞かずに払う。
// カルナックで八回まわった（flag eg_luxor_scarab_eight）なら、その話を一言。選択肢の3つは、どれも正解にしない。
=== eg_luxor_depart_rashid ===
# scene
# at: depart luxor
# priority: -2
# when: city luxor
# person: eg_rashid
# sources: none
# background: eg_bg_luxor_station
# speaker: narrator
# photo: eg_album_l180 # photo_caption: 杖と、白い布の足首
列車を待つ間に駅舎へ戻ると、切符の窓口の前に、杖をついた白い口ひげの老人がいた。
# speaker: narrator
右の足首に、白い布がぐるぐる巻いてある。
# speaker: eg_rashid
寝台を、一つ。カイロまで
# speaker: narrator
# photo: eg_album_l181 # photo_caption: 言わなくていい。払う
窓口の係が値段を言いかけると、ラシードは手のひらを上げて止めた。
# speaker: eg_rashid
言わなくていい。払う
# speaker: heroine
# reaction: heroine,surprised,question
# voice: eg_luxor_depart_rashid_001
……ラシードさん、値段、聞かないんですか
# speaker: eg_rashid
聞けば、値切りたくなる。今夜は、値切る元気が足に残っておらん
# speaker: narrator
# photo: eg_album_l182 # photo_caption: 足の分の寝台
ラシードは札を数えずに窓口へ押しやり、切符を受け取ると、しばらくそれを眺めていた。
# speaker: eg_rashid
寝台の値段は、眠る値段だ。……カイロで、そう言ったな
# speaker: eg_rashid
今夜は、足が眠りたがっている。わたしではない。足だ
# speaker: heroine
# emotion: teasing
# voice: eg_luxor_depart_rashid_002
……足の分、ですね
{ cond("flag eg_luxor_scarab_eight"):
    # speaker: eg_rashid
    カルナックの池で、スカラベを八回まわった客がいる、と、あの若いのが宿じゅうに言いふらしておった
    # speaker: eg_rashid
    七回で願いが叶う。……では、八回目は、何の分だ
    # speaker: heroine
    # reaction: heroine,shy,sweat
    # photo: eg_album_l183 # photo_caption: 八回目は、おまけ
    # voice: eg_luxor_depart_rashid_003
    ……お、おまけです
    # speaker: eg_rashid
    おまけ。わたしの商売では、いちばん高くつく言葉だ
}
# speaker: eg_rashid
わたしの手帳は、二枚足りなくなった。船長の舟の竜骨に、破って貸した頁だ。値段の書き留めの頁だったが
# speaker: eg_rashid
窯の話は、カイロでしよう。今夜は寝台で、横になって考える。頭は、足ほど素直に眠らん
* [「乗り口まで、肩を貸しましょうか」 # option: offer_shoulder]
    # rel: trust +1
    # speaker: eg_rashid
    いらん。……と言いたいが、乗り口の段だけ、借りる。段は、わたしの若いころより高くなった
    # speaker: heroine
    # emotion: smile
    # voice: eg_luxor_depart_rashid_004
    段のせい、ですね
* [「神殿から、歩いて帰ったんですね」 # option: tease_walk]
    # speaker: eg_rashid
    タクシーは、言い値で乗る物だ。歩けば、ただだった
    # speaker: eg_rashid
    ただの代わりに、寝台代を払っておる。……計算は、どこかで合っているはずだ
    # speaker: heroine
    # reaction: heroine,teasing,music
    # voice: eg_luxor_depart_rashid_005
    合ってない気がします
* [隣の彼女と、顔を見合わせる # option: look_at_her]
    # rel: affection +1
    # speaker: narrator
    {heroine_name}も、こちらを見ていた。口もとが、笑うのをこらえて震えている。
    # speaker: eg_rashid
    何を、こそこそ笑っておる。……若い者は、足が二本とも無事だから笑えるのだ
-
# speaker: narrator
ラシードは切符を胸のポケットにしまい、杖の先で、床を二度叩いた。
# speaker: eg_rashid
ナビーラの奴は、わたしが寝台に金を払うところを見たら、四十年分、笑うだろう
# speaker: narrator
# photo: eg_album_l185 # photo_caption: 足を引きずって、寝台車へ
そう言って、ラシードは足を引きずりながら、寝台車の乗り口の方へ歩いていった。
-> END

::: observation luxor_station
name: ルクソール駅
description: ルクソールの東岸の町の、鉄道の駅。カイロへ向かう夜行の列車が、ここから北へ発つ。
image_asset: eg_img_luxor_corniche
clues: eg_clue_luxor_hazem_photos eg_clue_luxor_day_train_ticket eg_clue_luxor_salah_ledger eg_clue_luxor_platform_board
:::

::: clue eg_clue_luxor_hazem_photos
observation: luxor_station
kind: document
title: ハーゼムの携帯の写真
description: 舟を露店へ持っていく前の晩に、ハーゼムが祖母の工房の作業台で撮った写真。写っている舟は十一艘。腹の板を外して、中の空っぽを見せているのは、そのうちの十艘。
:::

::: clue eg_clue_luxor_day_train_ticket
observation: luxor_station
kind: document
title: 座席の夜行の切符
description: ハーゼムがカイロからルクソールまで乗った、座席の夜行の切符。発車は、二人が南行きの列車で発った夜の、少しあと。
:::

::: clue eg_clue_luxor_salah_ledger
observation: luxor_station
kind: document
title: サラーハの帳面の一頁
description: ハーゼムの借りの残りと、返す約束の日。約束の日は、今月の末。几帳面な字で、利子の計算まで書いてある。
:::

::: clue eg_clue_luxor_platform_board
observation: luxor_station
kind: document
title: ホームの案内板
description: 北行きの夜行の欄に、今夜も「遅れ」の札が掛かっている。どのくらい遅れるかは、書いていない。
:::

// 【出発・クリアの後（2）ホーム】時点の推理クイズB「全部、確かめた」（設計 6章・9章、SCENE_PLAN 7章）。相手はハーゼム。サラーハがそばにいる。
// 拍：①ホームでサラーハが追いつく（エピローグで「北へ戻る夜に、わたしも乗ります」）。ハーゼムは話をそらすため、案内人の問題を出す（第1問：なぜ南が「上」か）。
//   答えの後の「サイード（上の土地）」と、パン屋のサイード（幸せ）が、綴りの違う別の言葉だという一言は、Cの前触れ（彼女はまだ結ばない）。
// ②主張：サラーハに聞かせる大声で「売る前に、十二艘とも確かめた。どれも空だった。写真もある」。彼女の舟（上り1）の縫い目は、一度もほどかれていない。
// ③推理：正しい資料はハーゼムの写真（十一艘が写り、腹を開けているのは十艘）。追及では「一晩で全部やった。証拠を残すのは案内人の基本」。
// ④崩れた後：開けていないのは上り1（腹の板が縫いつけてあり、ほどき方を知らなかった）。写真にない一艘は上り6（祖母がいちばん好きだった舟）で、
//   はじめから露店に持っていかず（ハーンのBの「おまえが持ってきたのは、十一艘だ」）、鞄に入れている。開けてもいない。
//   サラーハは帳面に書くが、取り立てには含めない（「借りた物だけ」）。責めるための推理にしない：彼女は「本当のことが聞きたかっただけ」。
// ⑤第2問（帆の字）の後、ハーゼムが祖母の工房の注文帳を出す。「2011年（十五年前）、上り1、船体の修理。縫い直し。弟子」。弟子の名は書いていない。
//   王家の谷でラシードの「弟子の名を、四十年、聞きもしなかった」を聞いていれば、彼女がつなぐ。
//   手がかり（工房の注文帳 eg_clue_cairo_workshop_ledger。カイロのCの場所の記録 cairo_nazlet_el_samman の資料）を、頭の # on_done: clue で渡す。
// ⑥第3問（クック社の船団）。結末：サラーハがハーゼムの寝台も取ってある（代金は帳面に。いちばん安い寝台）。列車に乗り、窓の外の灯りの短い夜。
// 事実（区分は【事実】：出典は luxor.data.json の sources の問題IDと、tourism/catalog.json）：
//   上下エジプトは川の上流・下流から（Wikipedia「Upper and Lower Egypt」）。上エジプトのアラビア語の名 Ṣaʿīd（صعيد）は「高地」、のぼる意味の語根から。
//   人の名 Saʿīd（سعيد）は「幸せ」で、別の語根・別の綴り（Wikipedia「Upper Egypt」「Saʽid」、2026-12-07 に開いた）。
//   帆を張った船の絵（Gardiner P2）は「上流へ行く」（ḫntj）、帆のない舟の絵（P1）は「下流へ行く」（ḫdj）に使う（Wikipedia「List of Egyptian hieroglyphs」）。
//   風は一年の多くの間、北から南へ吹く（The Past）。1884年、イギリス軍はトマス・クック社の手でナイルをさかのぼった（Wikipedia「Thomas Cook & Son」）。
// 言い切らないこと：クック社の船が自前か借りものか、夜行の時刻、遅れの長さ、上り6の中身。ハーゼム・サラーハ・注文帳・写真は【仮定】。
=== eg_luxor_special_b_train ===
# scene
# title: 全部、確かめた
# at: depart luxor
# priority: -1
# when: city luxor
# on_done: clue eg_clue_cairo_workshop_ledger
# person: eg_hazem
# person: eg_salah
# background: eg_bg_luxor_station
# bgm: eg_unanswered_questions
# speaker: narrator
# photo: eg_album_l186 # photo_caption: ぼくは、ここにいない
ホームの灯りの下で、ハーゼムが、柱の陰から陰へ移っていた。肩に、ふくらんだ布の鞄をかけている。
# speaker: eg_hazem
# introduce: eg_hazem
しっ。……ぼくは、ここにいない
# speaker: heroine
# reaction: heroine,exasperated,sweat
# voice: eg_luxor_special_b_train_001
いるよ。思いきり
# speaker: eg_salah
こんばんは。ハーゼム様
# speaker: narrator
ハーゼムが、柱の陰で動かなくなった。
# speaker: narrator
# photo: eg_album_l187 # photo_caption: 一番上まで留めたボタン
背広の男が、ホームの真ん中に、帳面を抱えて立っていた。今夜も、上着のボタンは一番上まで留めてある。
# speaker: eg_salah
北へ戻る夜に、わたしも乗ると申しました。……窯のお話の続きを、伺えますか
# speaker: eg_hazem
そ、その前に！　案内人は、駅でも案内するんだ
# speaker: eg_hazem
お客さんに、ルクソールのとっておきの話を。……話を遮るのは、失礼だよ、サラーハさん
# speaker: eg_salah
では、待ちます。待つのは、わたしの仕事の半分です
# speaker: narrator
サラーハは帳面を開いて、細い鉛筆を構えた。待つ間も、何か書くらしい。
# speaker: eg_hazem
ええと……そうだ。カイロへ帰るのに、ここの人は「下る」って言う。北へ行くのに、下る。地図だと、上に行くのに
{ cond("flag eg_cairo_tarek_upper_egypt"):
    # speaker: heroine
    # emotion: smile
    # voice: eg_luxor_special_b_train_025
    あ、それ、ダハシュールへ行く車で、ターレクさんにも教わった。ルクソールは、地図の下の方なのに、「上エジプト」なんだよね
- else:
    # speaker: heroine
    # emotion: surprised
    # voice: eg_luxor_special_b_train_002
    あ、それ、ずっと気になってた。ルクソールは、地図の下の方なのに、「上エジプト」なんだよね
}

::: quiz eg_luxor_train_upper_egypt
difficulty: easy
question: 「北へ行くのに、下る」とハーゼムが言います。地図では下にある南が、なぜ「上エジプト」と呼ばれるのでしょう？
answer: 昔の王の都が、南の高い丘の上にあったから。
answer: ナイルの上流にあるから。川は南の高地から、北の海へ流れている。
answer: ピラミッドが多く、空に近い土地だと考えられたから。
correct: 2
hint: ナイルの水は、どちらからどちらへ流れている？　ルクソールの岸で見た川を思い出して。
right: ナイルは東アフリカの高地から北へ流れ、地中海に注ぎます。だから川の上流にあたる南が上エジプト、河口のある北が下エジプトです。アラビア語でも、南のエジプトは「サイード」と呼ばれます。「のぼる」という言葉から来た、高地という意味の名です。
wrong: 上と下は、ナイルの流れで決まります。川は南の高地から北の地中海へ流れるので、上流の南が上エジプト、下流の北が下エジプトです。アラビア語の呼び名「サイード」も、高地という意味です。
:::

# background: eg_bg_luxor_station
{ quiz_correct:
    # speaker: eg_hazem
    そう。川の上か下か。地図は、あとから来た人の都合だ
- else:
    # speaker: eg_hazem
    川だよ。上流が上で、下流が下。地図は、あとから来た人の都合だ
}
{ cond("seen eg_cairo_bread_2"):
    # speaker: heroine
    # emotion: surprised
    # voice: eg_luxor_special_b_train_003
    サイード……。宿のパン屋さんと、同じ名前だ
    # speaker: eg_hazem
    あっちは別の言葉。綴りが違うんだ。名前のサイードは「幸せ」。こっちは「上の土地」
    # speaker: heroine
    # voice: eg_luxor_special_b_train_004
    幸せと、上の土地。……どっちも、いい名前だね
    # speaker: narrator
    # photo: eg_album_l188 # photo_caption: 幸せと、上の土地
    {heroine_name}は手帳に、二つの言葉を並べて書いた。それから、ペンを止めて、少しだけその字を見ていた。
}
# speaker: eg_salah
いいお話でした。帳面にも書いておきました。……では、窯のお話を
# speaker: narrator
ハーゼムは大きく息を吸った。ホームじゅうに聞こえる声だった。
-> eg_luxor_special_b_train_claim ->
# speaker: narrator
# photo: eg_album_l189 # photo_caption: ……十二艘とも？
{heroine_name}が、胸のバッグの上から、舟に手を当てた。
# speaker: heroine
# emotion: serious
# voice: eg_luxor_special_b_train_005
……十二艘とも？
- (stop)
-> reasoning ->
{ reasoning_action == "press":
    -> eg_luxor_special_b_train_press ->
    -> stop
}
{ evidence_result == "failure":
    # background: eg_bg_luxor_station
    # speaker: eg_hazem
    それが、ぼくの「全部」と、どう食い違うのさ
    # speaker: heroine
    # emotion: worried
    # voice: eg_luxor_special_b_train_006
    ……違う。これじゃない。舟が、どう写ってたか
    -> stop
}
# background: eg_bg_luxor_station
# speaker: narrator
# photo: eg_album_l190 # photo_caption: 十一艘、開けたのは十艘
{heroine_name}は、ハーゼムの携帯の写真を、指で一枚ずつ送った。作業台の上の舟。腹の板が外れて、中は空っぽ。次も。その次も。
# speaker: heroine
# voice: eg_luxor_special_b_train_007
九、十、……十一
# speaker: heroine
# emotion: serious
# voice: eg_luxor_special_b_train_008
写ってる舟は、十一艘。腹を開けて見せてるのは、十艘だけ
# speaker: eg_hazem
……数え間違いだよ
# speaker: eg_salah
帳面に書くときは、わたしも三度数えます。……十一艘。うち、開けた物、十艘
# speaker: narrator
# photo: eg_album_l191 # photo_caption: 写真の中の、わたしの舟
{heroine_name}が、写真の一枚で指を止めた。閉じたままの、白い帆の舟。帆の綱が、本物の縄で結んである。
# speaker: heroine
# voice: eg_luxor_special_b_train_026
これ、わたしの舟だ。……綱の結び目まで、同じだもの
# speaker: eg_hazem
その舟だけ、腹の板が、細い縄で縫いつけてあったんだ。ほどき方が、分からなかった
# speaker: eg_hazem
夜明けが来て、サラーハさんが戸を叩いた。……だから、開けたことにした。どうせ空だと思ったし
# speaker: heroine
# emotion: serious
# voice: eg_luxor_special_b_train_027
待って。手紙が出てきたのは、お祖母さまが亡くなってからだよね。……なのに、どうして売る前の晩に、腹を開けたの
# speaker: eg_hazem
……売るって言ったとき、ばあちゃんは止めなかった。でも、もう一言、言ったんだ
# speaker: eg_hazem
「売るなら、腹を見てからにしなさい。舟大工の孫でしょう」。……いつもの小言だと思った。だから、一応、開けただけ
# speaker: heroine
# emotion: serious
# voice: eg_luxor_special_b_train_010
それと、写真に、一艘足りない。……十二艘目は？
# speaker: narrator
ハーゼムは長いこと黙っていた。それから、肩の鞄をおろして、口の紐をほどいた。
# speaker: narrator
# photo: eg_album_l192 # photo_caption: 鞄の中の上り6
古い布にくるまれて、白い帆を上げた舟が一艘、出てきた。帆の端に、小さな繕いの跡がある。
# speaker: eg_hazem
上り6。……ばあちゃんが、いちばん好きだった舟
# speaker: eg_hazem
これだけは、アドリーのところへ持っていけなかった。「あとで持ってくる」って言って、持っていかなかった
# speaker: eg_hazem
開けてもいない。開けたら、ばあちゃんの舟じゃなくなる気がして
# speaker: narrator
# photo: eg_album_l193 # photo_caption: 取り立てには、含めません
サラーハの鉛筆が、帳面の上を短く走った。
# speaker: eg_salah
「上り6、ハーゼム様の鞄の中」。……取り立てには、含めません
# speaker: eg_hazem
……え
# speaker: eg_salah
お祖母様のいちばんを、借金のかたに取る商売は、しておりません。わたしの帳面に載るのは、借りた物だけです
# speaker: heroine
# emotion: smile
# voice: eg_luxor_special_b_train_011
……責めたかったんじゃないの。本当のことが、聞きたかっただけ
# speaker: eg_hazem
……知ってる。だから、困るんだ
# speaker: narrator
# photo: eg_album_l194 # photo_caption: 白い帆が、二つ
{heroine_name}は、胸のバッグから自分の舟を出して、上り6の隣に並べた。白い帆が、二つ。
# speaker: heroine
# voice: eg_luxor_special_b_train_012
上りの舟は、みんな帆を上げてるね
# speaker: eg_hazem
ばあちゃんが言ってた。この川の舟には、上りの舟と下りの舟がある。……古い字にも、あるんだって

::: quiz eg_luxor_train_sail_signs
difficulty: medium
question: 「古い字にも、あるんだって」とハーゼムが言います。古代エジプトの文字で、ナイルを「上流へ行く」（南へ行く）という言葉に使われた船の絵は、どんな船だったでしょう？
answer: 帆を張った船。
answer: 櫂をたくさん出した、帆のない舟。
answer: 舳先に、太陽の円盤をのせた舟。
correct: 1
hint: 川は南から北へ流れる。風は、たいてい北から南へ吹く。南へ上る船は、何に頼った？
right: 「上流へ行く」（南へ行く）という言葉には、帆を張った船の絵が使われました。「下流へ行く」（北へ行く）という言葉には、帆を張っていない舟の絵です。ナイルの水は北へ流れ、風は一年の多くの間、北から南へ吹きます。南へ上る船は帆で風を受け、北へ下る船は流れに運ばれました。
wrong: 「上流へ行く」には、帆を張った船の絵が使われました。南へ上る船は、北から吹く風を帆に受けたからです。北へ「下流へ行く」の言葉には、帆を張っていない舟の絵が使われます。
:::

# background: eg_bg_luxor_station
{ quiz_correct:
    # speaker: eg_hazem
    そう。帆を上げたら、南。……ばあちゃんの舟は、字の通りに作ってあったんだ
- else:
    # speaker: eg_hazem
    帆を上げた船が、南へ上る。帆のない舟が、北へ下る。……ばあちゃんの舟は、字の通りに作ってあったんだ
}
# speaker: eg_hazem
それから、これ。サラーハさんに見せようと思って、工房から持ってきた。売れる物かと思って
# speaker: narrator
# photo: eg_album_l195 # photo_caption: 舳先の目の注文帳
ハーゼムが鞄の底から出したのは、紐でくくった古い冊子の束だった。表紙に、舳先の目の印。工房の注文帳だ。
# speaker: eg_salah
注文帳は、売れる物には入りません。……拝見だけ、いたします
# speaker: narrator
# photo: eg_album_l196 # photo_caption: 縫い直し。弟子
{heroine_name}が頁を繰った。注文の名前と、舟の名前と、値段。その間に、一行だけ、修理の行があった。
# speaker: heroine
# emotion: serious
# voice: eg_luxor_special_b_train_013
「2011年。上り1、船体の修理。縫い直し。弟子」
# speaker: eg_hazem
上り1。……君の舟だ
# speaker: heroine
# voice: eg_luxor_special_b_train_014
十五年前。……わたしの舟を縫ったのは、お弟子さんだったんだ
# speaker: eg_hazem
弟子？　ばあちゃんに、弟子なんていたかな。ぼく、そのころ十くらいで、工房には寄りつかなかったから
{ cond("done eg_luxor_main_valley_of_kings_battle"):
    # speaker: heroine
    # voice: eg_luxor_special_b_train_015
    王家の谷で、ラシードさんも言ってた。舟を直してたのは、若いお弟子さんだったって。……名前は、聞きもしなかったって
}
# speaker: heroine
# voice: eg_luxor_special_b_train_016
名前、書いてないね。「弟子」としか
# speaker: narrator
{heroine_name}は、携帯でその頁を写した。シャッターの音が、ホームの放送に紛れた。
# speaker: eg_salah
……列車が、また遅れるそうです
# speaker: eg_hazem
遅れるのも、予定のうちだよ。……じゃあ、最後に、もう一つ。案内人の、とっておき
# speaker: eg_hazem
昔、この川を、軍隊が船で上ったって話。その船が、意外な所から来たんだ

::: quiz eg_luxor_train_cook_steamers
difficulty: medium
question: 「案内人の、とっておき」とハーゼムが言います。1884年、イギリス軍がスーダンへ向かって、ナイルをさかのぼりました。兵を船で運んだのは、誰だったでしょう？
answer: 地中海から回ってきた、イギリス海軍の艦隊。
answer: ルクソールの船頭たちが出し合った、何百艘ものファルーカ。
answer: ナイルの船旅に観光客を連れていた、旅行会社。
correct: 3
hint: 軍の船ではなかった。ルクソールの宿に泊まる観光客なら、その会社の名前を知っていたかもしれない。
right: 兵を運んだのは、旅行会社のトマス・クック社でした。クック社は1869年から観光客をナイルの船旅に連れ出し、1880年には、ナイルを行く船の権利をまとめて任されていました。1884年、ハルツームのゴードン将軍を救いに向かうイギリス軍を、その船団がナイルの上流へ運びました。船は、傷んで戻ってきたといいます。
wrong: 兵を運んだのは、観光客をナイルの船旅に連れていた旅行会社、トマス・クック社でした。1884年、ゴードン将軍を救いに向かうイギリス軍を、ナイルの上流へ運んでいます。
:::

# background: eg_bg_luxor_station
{ quiz_correct:
    # speaker: eg_hazem
    そう、旅行会社。観光の船が、軍隊の足になったんだ。……案内人ってのは、戦争まで案内する
- else:
    # speaker: eg_hazem
    旅行会社だよ。観光の船が、軍隊の足になったんだ。……案内人ってのは、戦争まで案内する
}
# speaker: eg_salah
その代金の帳面を、一度、拝見したいものです
{
- quiz_score == 3:
    # speaker: eg_hazem
    三つとも。……ルクソール一の名刺、もう一枚、書かなきゃ
- quiz_score == 2:
    # speaker: eg_hazem
    二つ。悪くない。カイロ一の案内人の、お客さんだからね
- else:
    # speaker: eg_hazem
    一つ。いいんだ。案内人が答えを全部知ってたら、お客さんが退屈する
}
# speaker: eg_salah
ハーゼム様。今夜の寝台を、もう一つ取ってございます。お祖母様の舟を抱えて、座ったまま一晩は、舟が傷みます
# speaker: eg_hazem
……代金は
# speaker: eg_salah
帳面に。いちばん安い寝台です。返していただく物は、少ないほうがよろしい
# speaker: narrator
# photo: eg_album_l197 # photo_caption: 布でくるみ直す
ハーゼムは何か言い返しかけて、やめた。上り6を、古い布でくるみ直した。
* [「その舟、開けるかどうかは、ハーゼムさんが決めて」 # option: his_choice]
    # rel: trust +1
    # speaker: eg_hazem
    ……うん。決めるのは、ぼくだ。ばあちゃんの舟だから
    # speaker: heroine
    # emotion: smile
    # voice: eg_luxor_special_b_train_017
    わたしも、自分の舟は、自分で決める。……まだ、決めてないけど
* [「カイロに着いたら、全部の舟を並べてみよう」 # option: line_them_up]
    # speaker: eg_hazem
    全部？　ラシードさんの四艘も？　……あの人、並べるのに見物料を取るよ
    # speaker: heroine
    # reaction: heroine,teasing,music
    # voice: eg_luxor_special_b_train_018
    一ポンドも上乗せしないで、ね
* [隣の彼女を見る # option: look_at_her]
    # rel: affection +1
    # speaker: narrator
    {heroine_name}は、二つの白い帆を見ていた。それから、こちらに気づいて、小さくうなずいた。
    # speaker: heroine
    # emotion: shy
    # voice: eg_luxor_special_b_train_019
    ……大丈夫。ちょっと、胸がいっぱいなだけ
-
# speaker: narrator
# se: old_bell
遠くで、鐘が鳴った。北へ向かう寝台の列車が、ようやくホームに入ってきた。
# speaker: narrator
# photo: eg_album_l199 # photo_caption: 同じ寝台車の乗り口へ
サラーハが先に立ち、ハーゼムが布の包みを抱えて、そのあとに続いた。二人は、同じ寝台車の乗り口に消えた。
# speaker: narrator
# ambience: eg_amb_night_train
やがて、列車が動きだす。窓の外を、ルクソールの灯りが、うしろへ流れていく。
# speaker: narrator
# photo: eg_album_l201 # photo_caption: 縫い目を灯りにかざす
{heroine_name}が、胸のバッグから舟を出して、腹の縫い目を灯りにかざした。
# speaker: heroine
# voice: eg_luxor_special_b_train_020
十五年前に、わたしの舟を縫った人。……どんな手をしてたんだろう
# speaker: heroine
# emotion: serious
# voice: eg_luxor_special_b_train_021
きっと、丁寧な人。ほどくのが、もったいないくらいの縫い目だもの
{
- romance_stage >= 2:
    # speaker: heroine
    # emotion: shy
    # voice: eg_luxor_special_b_train_022
    北へ帰る舟は縁起がいいって、船長さんが言ってたね。……この列車も、そうだといいな
    # speaker: heroine
    # emotion: smile
    # voice: eg_luxor_special_b_train_023
    ……あなたと帰るから、たぶん、いい
- else:
    # speaker: heroine
    # emotion: smile
    # voice: eg_luxor_special_b_train_024
    おやすみ。カイロに着いたら、手紙の続きだね
}
-> END

=== eg_luxor_special_b_train_claim ===
# background: eg_bg_luxor_station
# speaker: eg_hazem
舟を追っても無駄だよ、サラーハさん。売る前に、十二艘とも、ぼくが全部確かめた。腹を開けて、一艘ずつ
# speaker: eg_hazem
どれも空だった。写真だってある。……だから窯の話も、金の話も、ぜんぶ寝言だ
->->

=== eg_luxor_special_b_train_press ===
# background: eg_bg_luxor_station
# speaker: eg_hazem
一晩で、全部やったんだ。サラーハさんが工房の戸を叩く前に。腹の板を外して、のぞいて、写真を撮って、戻す
# speaker: eg_hazem
証拠を残すのは、案内人の基本だよ。……ほら、写真
# speaker: heroine
# emotion: serious
# voice: eg_luxor_special_b_train_press_001
一晩で、十二艘。……その写真、見せてもらってもいい？
->->
