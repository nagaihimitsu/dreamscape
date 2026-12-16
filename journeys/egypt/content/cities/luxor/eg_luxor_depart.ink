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
帰りの切符、まだ決めてなかったね。……値段は、行きと同じだよ
# speaker: narrator
{heroine_name}が、携帯の予約の画面を見せてくれた。
# speaker: narrator
寝台車は、二人で一部屋にするか、一人ずつ部屋を取るかを選べる。新しく改装した車両は、少し高い。
# speaker: narrator
いちばん安いのは、同じ夜に北へ走る座席の列車だ。
# speaker: heroine
# voice: eg_luxor_depart_first_002
どれにする？　わたしは、どれでも——
# speaker: heroine
# emotion: exasperated
# voice: eg_luxor_depart_first_003
……じゃなくて。横になれる方がうれしいな。一晩は長いから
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
    新しい車両の方だね。……ちょっと贅沢。下の段、わたしでいい？　窓が近いから
* [「寝台に、二人で一部屋」 # option: standard_shared]
    # money: -11845
    # speaker: heroine
    # emotion: smile
    # voice: eg_luxor_depart_first_005
    下の段、わたしでいい？　窓が近いから。……上の段で寝相が悪くても、知らないふりしてあげる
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
    座ったまま一晩かあ。……でも、窓の外の灯りを、ずっと数えていられるね
- -> platform

= kept_seat
# speaker: narrator
画面の値段を見比べていた{heroine_name}の指が、止まった。今の旅行予算では、どの席も買えない。
# speaker: heroine
# emotion: teasing
# photo: eg_album_l177 # photo_caption: 「念のため、押さえておいたの」
# voice: eg_luxor_depart_first_008
……実はね。行きの切符を取ったとき、念のため、帰りの座席も二人分、押さえておいたの
# speaker: heroine
# voice: eg_luxor_depart_first_009
使わずに済んだら、黙ってるつもりだった
* [「その座席で帰ろう」 # option: kept_seat]
    # speaker: heroine
    # emotion: smile
    # voice: eg_luxor_depart_first_010
    うん。座ったまま一晩だけど……窓の外の灯りを、一緒に数えようね
- -> platform

= platform
# speaker: narrator
# se: whistle
# photo: eg_album_l178 # photo_caption: 「遅れるのも、予定のうち」と言う乗務員
ホームの端で、制服の男の人が笛を短く吹いた。
{ cond("flag eg_cairo_train_class_seat"):
    # speaker: eg_samir
    # cutin: name
    サミールと申します。寝台車の乗務員をしております。お部屋のノックは二回。三回のときは、急ぎの用です
- else:
    # speaker: eg_samir
    おや、行きの列車でお会いしたお客さまですね。乗務員のサミールです。帰りも、この列車に乗っております
}
# speaker: eg_samir
今夜の列車は、少し遅れて入ってきます。ご心配なく。遅れるのも、予定のうちです
# speaker: heroine
# reaction: heroine,exasperated,sweat
# voice: eg_luxor_depart_first_011
遅れるのも予定のうち、なんだ……
// ファルーカのアッバースの「向こうの風を見てきてくれ」を、ここで一行だけ回収する（W3。乗った人にだけ）。
{ cond("done eg_cairo_date_nile_felucca"):
    # speaker: heroine
    # emotion: smile
    # photo: eg_album_l179 # photo_caption: 南へなびく、ホームの旗
    # voice: eg_luxor_depart_first_012
    ホームの旗が、南へなびいてる。……アッバースさんに教えてあげなきゃ。ルクソールでも、風は北から吹いてたよって
}
# speaker: narrator
# item_show: eg_luxor_ticket_stub
{heroine_name}は、切符の控えを手帳のあいだに挟んだ。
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
    新しい車両の方ね。……下の段、わたしでいい？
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
帰りの座席なら、押さえてあるよ。……念のため、いつも取っておくの
* [「その座席で帰ろう」 # option: kept_seat]
    # speaker: heroine
    # emotion: smile
    # voice: eg_luxor_depart_again_007
    うん。わたしの「念のため」、けっこう役に立つでしょ
- -> platform

= platform
# speaker: eg_samir
おや、またお会いしましたね。今夜も、列車は少し遅れます。遅れるのも、予定のうちです
-> END

// 【出発】ルクソールのクリアの後の、最初の北行き（一度だけ）。乗る前のホームの切符の窓口。2026-12-14 に一から書き直した（声・写真の札は付けていない）。
// 南行きのホームで「寝台の値段は、眠る値段だ」と寝台代を惜しんだラシードが、神殿から宿まで歩いて足をくじき
// （ルクソールのエピローグで「くじいたのではない。足が、値切りに抗議しておるだけだ」）、はじめて寝台を買う。
// 頑固者の最初の譲歩。値段に一ポンドも上乗せしない人が、窓口で値段を聞かずに払う（「今夜は、足の言い値で払う」）。けがは軽い扱いにする（REDESIGN 2-5）。
// 選択肢の3つは、どれも正解にしない。
=== eg_luxor_depart_rashid ===
# scene
# at: depart luxor
# priority: -2
# when: city luxor
# person: eg_rashid
# sources: none
# background: eg_bg_luxor_station
# speaker: narrator
列車を待つ間に駅舎へ戻ると、切符の窓口の前に、杖をついた白い口ひげの老人がいた。
# speaker: narrator
右の足首に、白い布がぐるぐる巻いてある。
# speaker: heroine
# emotion: teasing
ラシードさん。足との交渉は、どうなりました？
# speaker: eg_rashid
# term: eg_term_pound
……足の勝ちだ。一晩たっても、一ポンドもまけようとせん。わたしに似て、頑固な足だ
# speaker: eg_rashid
寝台を一つ。カイロまでだ
# speaker: narrator
窓口の係が値段を言いかけると、ラシードは手のひらを上げて止めた。
# speaker: eg_rashid
値段は言わなくていい。払う
# speaker: heroine
# reaction: heroine,surprised,question
……値段、聞かないんですか？　ラシードさんが？
# speaker: eg_rashid
# term: eg_term_haggling
聞けば、値切りたくなる。今夜は、足の言い値で払う
# speaker: narrator
ラシードは札を数えずに窓口へ押しやり、切符を受け取ると、しばらくそれを眺めていた。
# speaker: eg_rashid
「寝台の値段は、眠る値段だ」。……カイロのホームで、わたしはそう言ったな
# speaker: eg_rashid
今夜は、足が眠りたがっている。わたしではない、足だ。わたしの頭は、窯のなぞなぞで忙しいからな
# speaker: heroine
# emotion: smile
# item_out: eg_cairo_riddle_notes
四十一年目のなぞなぞ、ですね
# speaker: eg_rashid
手帳の紙は、二枚減った。舟の竜骨の彫りを写すのに、破って貸した頁だ
# speaker: eg_rashid
値段を書き留めておく頁だったが……いい使い道だった
* [「乗り口まで、肩を貸しましょうか」 # option: offer_shoulder]
    # rel: trust +1
    # speaker: eg_rashid
    いらん。……と言いたいが、乗り口の段のところだけ借りよう。貸し賃は言うなよ。値切りたくなる
    # speaker: heroine
    # emotion: smile
    ただです。これなら、値切りようがないでしょう？
* [「足の言い値は、高くつきましたね」 # option: tease_walk]
    # speaker: eg_rashid
    タクシーは、言い値でしか乗れん。だから歩いた。……その歩いた分の請求が、一晩たって、足から来た
    # speaker: eg_rashid
    タクシー代をただにした代わりに、寝台代を払っておる。計算は、どこかで合っているはずだ
    # speaker: heroine
    # reaction: heroine,teasing,music
    合ってない気がします
* [隣の彼女と、顔を見合わせる # option: look_at_her]
    # rel: affection +1
    # speaker: narrator
    {heroine_name}も、こちらを見ていた。口もとが、笑うのをこらえて震えている。
    # speaker: eg_rashid
    何をこそこそ笑っておる。……笑うなら、ナビーラのように堂々と笑え。あれは、わたしの前で笑いを隠したことがなかった
-
# speaker: narrator
ラシードは切符を胸のポケットにしまい、杖の先で、床を二度叩いた。
# speaker: eg_rashid
ナビーラの奴がもし見ていたら、わたしが寝台に金を払うのを、四十年分笑うだろう。……今夜は、笑わせておいてやる
# speaker: narrator
そう言って、ラシードは杖をつきながら、寝台車が止まるホームの先の方へ歩いていった。足音は、思ったより軽かった。
-> END

::: observation luxor_station
name: ルクソール駅
description: ルクソールの東岸の町にある、鉄道の駅。カイロへ向かう夜行列車が、ここから北へ出発する。
image_asset: eg_img_luxor_corniche
clues: eg_clue_luxor_hazem_photos eg_clue_luxor_day_train_ticket eg_clue_luxor_salah_ledger eg_clue_luxor_platform_board
:::

::: clue eg_clue_luxor_hazem_photos
observation: luxor_station
kind: document
title: ハーゼムの携帯の写真
description: 舟を露店へ持っていく前の晩に、ハーゼムが祖母の工房の作業台で撮った写真。写っている舟は十一艘。そのうち、腹の板を外して、中が空っぽなのを見せているのは十艘。
:::

::: clue eg_clue_luxor_day_train_ticket
observation: luxor_station
kind: document
title: 夜行列車の座席の切符
description: ハーゼムがカイロからルクソールまで乗った、夜行列車の座席の切符。発車は、二人が南行きの列車で発った夜の、少しあと。
:::

::: clue eg_clue_luxor_salah_ledger
observation: luxor_station
kind: document
title: サラーハの帳面の一頁
description: ハーゼムが借りたお金の残りと、返す約束の日が書いてある。約束の日は、今月の末。几帳面な字で、利子の計算まで書いてある。
:::

::: clue eg_clue_luxor_platform_board
observation: luxor_station
kind: document
title: ホームの案内板
description: 北行きの夜行列車の欄に、今夜も「遅れ」の札が掛かっている。どのくらい遅れるかは、書いていない。
:::

// 【出発・クリアの後（2）ホーム】時点の推理クイズB「全部、確かめた」。相手はハーゼム。サラーハがそばにいる。2026-12-14 に一から書き直した（声・写真の札は付けていない）。
// 推理の向き（サラーハの前で、彼女がハーゼムの「全部確かめた」を崩す）と、資料・正解・3つのクイズは変えていない（2026-12-13 のユーザー判断「北行きの推理クイズBの向きは変えない」）。
// 拍：①ホームでサラーハが追いつく（カイロから寝台で追ってきた。ルクソールのエピローグには出ない）。ハーゼムは話をそらすため、案内人の問題を出す（第1問：なぜ南が「上」か）。
//   答えの後の「サイード（上の土地）」と、パン屋のサイード（幸せ）が、綴りの違う別の言葉だという一言は、Cの前触れ（彼女はまだ結ばない）。
// ②主張：サラーハに聞かせる大声で「売る前に、十二艘とも確かめた。どれも空だった。写真もある」。勢いで「窯の話」まで口にして、サラーハに帳面に書かれる。
// ③推理：正しい資料はハーゼムの写真（十一艘が写り、腹を開けているのは十艘）。追及では「一晩で全部やった。証拠を残すのは案内人の基本」。
// ④崩れた後：先に笑うのはハーゼム（REDESIGN 2-5「崩した後で、ハーゼムが先に笑う」）。彼女は「十艘も、一晩で」と言い直して、責めない。
//   開けていないのは上り1（腹の板が縫いつけてあり、ほどき方を知らなかった）。写真にない一艘は上り6（祖母がいちばん好きだった舟）で、
//   はじめから露店に持っていかず（ハーンのBの「おまえが持ってきたのは、十一艘だ」）、鞄に入れている。開けてもいない。
//   サラーハは帳面に書くが、取り立てには含めない（「借りた物だけ」）。彼女は、南行きの夜行で読んだセト（悪役なのに、夜の舟の用心棒）にたとえて笑う。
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
ホームの灯りの下で、ハーゼムが柱の陰から柱の陰へ、こそこそ移っていた。肩に、ふくらんだ布の鞄をかけている。
# speaker: eg_hazem
# introduce: eg_hazem
しっ。……ぼくは、ここにいないことにして
# speaker: heroine
# reaction: heroine,exasperated,sweat
いるよ。鞄が、柱からはみ出してる
# speaker: eg_salah
こんばんは。ハーゼム様
# speaker: narrator
ハーゼムが、柱の陰で動かなくなった。
# speaker: narrator
背広の男が、帳面を抱えて、ホームの真ん中に立っていた。この暑さなのに、上着のボタンを一番上まで留めている。
# speaker: narrator
カイロでハーゼムを探して回っていた、帳面を持った男だ。
# speaker: eg_hazem
……サラーハさん。どうやって来たのさ。ぼくが乗った座席の夜行には、いなかったのに
# speaker: eg_salah
# cutin: name
サラーハと申します。カイロから、寝台車で追ってまいりました。眠らずに追いかける方とは、着いたときの顔が違います
# speaker: eg_salah
北へ戻る今夜の列車は、ご一緒いたします。……お話を伺えますか
# speaker: eg_hazem
そ、その前に！　案内人は、駅でもお客さんを案内するんだ
# speaker: eg_hazem
お客さんに、ルクソールのとっておきの話をしなきゃ。……案内の邪魔をするのは、失礼だよ、サラーハさん
# speaker: eg_salah
では、待ちます。待つのは、わたしの仕事の半分です
# speaker: narrator
サラーハは帳面を開いて、細い鉛筆を構えた。待つ間も、何か書くらしい。
# speaker: eg_hazem
ええと……そうだ。カイロへ帰ることを、ここの人は「下る」って言うんだ
# speaker: eg_hazem
北へ行くのに、下る。地図だと、上に行くのにね
{ cond("flag eg_cairo_tarek_upper_egypt"):
    # speaker: heroine
    # emotion: smile
    あ、それ、ダハシュールへ行く車で、ターレクさんにも教わったよ
    # speaker: heroine
    # emotion: smile
    # term: eg_term_upper_egypt
    ルクソールは地図の下の方なのに、「上エジプト」なんだよね
- else:
    # speaker: heroine
    # emotion: surprised
    # term: eg_term_upper_egypt
    あ、それ、ずっと気になってた。ルクソールは地図の下の方なのに、「上エジプト」なんだよね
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
    そう。上か下かは、川の上流か下流かで決まるんだ。地図の上下は、あとから来た人の都合さ
- else:
    # speaker: eg_hazem
    川で決まるんだよ。上流が上で、下流が下。地図の上下は、あとから来た人の都合さ
}
{ cond("seen eg_cairo_bread_2"):
    # speaker: heroine
    # emotion: surprised
    サイード……。宿のパン屋さんと、同じ名前だ
    # speaker: eg_hazem
    あっちは別の言葉なんだ。綴りが違う。人の名前のサイードは「幸せ」で、こっちは「上の土地」
    # speaker: heroine
    幸せと、上の土地。……どっちも、いい名前だね
    # speaker: narrator
    {heroine_name}は手帳に、二つの言葉を並べて書いた。それからペンを止めて、しばらくその字を見ていた。
}
# speaker: eg_salah
いいお話でした。帳面にも書いておきました。……では、そろそろハーゼム様のお話を
# speaker: narrator
ハーゼムは大きく息を吸うと、ホームじゅうに聞こえる声で言った。
-> eg_luxor_special_b_train_claim ->
# speaker: eg_salah
……窯、とおっしゃいましたね
# speaker: eg_hazem
言ってない！
# speaker: eg_salah
では、聞こえなかったことにいたします。帳面には、書いておきますが
# speaker: narrator
{heroine_name}は、胸のバッグの上から、中の舟にそっと手を当てた。
# speaker: heroine
# emotion: serious
……本当に、十二艘とも？
- (stop)
-> reasoning ->
{ reasoning_action == "press":
    -> eg_luxor_special_b_train_press ->
    -> stop
}
{ evidence_result == "failure":
    # background: eg_bg_luxor_station
    # speaker: eg_hazem
    それが、ぼくの「全部確かめた」と、どう食い違うのさ
    # speaker: heroine
    # emotion: teasing
    ……違った、今のなし。写真に、舟がどう写ってたかを見なきゃ
    -> stop
}
# background: eg_bg_luxor_station
# speaker: narrator
{heroine_name}は、ハーゼムの手から携帯を借りて、写真を指で一枚ずつ送った。
# speaker: narrator
作業台の上に、舟が一艘。腹の板が外してあって、中は空っぽだ。次の写真も、その次も同じだった。
# speaker: heroine
九、十、……十一
# speaker: heroine
# emotion: serious
写ってる舟は、十一艘。そのうち、腹を開けて見せてるのは十艘だけ
# speaker: eg_salah
帳面に書くときは、わたしも三度数えます。……写っているのは十一艘。そのうち、開けてあるのは十艘
# speaker: narrator
ハーゼムは、しばらく携帯の画面を見ていた。それから、誰よりも先に吹き出した。
# speaker: eg_hazem
……はは。数えるの、速いなあ。ばれちゃった。全部じゃないよ
# speaker: heroine
# emotion: smile
全部じゃなくて、十艘。……でも、一晩で十艘も開けたんだね。売る前の晩に、一人で
# speaker: eg_hazem
……そういう言い方、ずるいよ。怒られる覚悟をしてたのに
# speaker: narrator
{heroine_name}が、ある写真で指を止めた。腹を閉じたままの、白い帆の舟が写っている。
# speaker: narrator
帆の綱が、本物の縄で結んであった。
# speaker: heroine
これ、わたしの舟だ。……綱の結び目まで、同じだもの
# speaker: eg_hazem
その舟だけ、腹の板が細い縄で縫いつけてあったんだ。ほどき方が分からなくてさ
# speaker: eg_hazem
そうしてるうちに夜が明けて、サラーハさんが工房の戸を叩いた。三回。……急ぎの用のノックだった
# speaker: eg_salah
急ぎでしたので
# speaker: eg_hazem
だから、開けたことにした。どうせ空だと思ったし
# speaker: heroine
# reaction: heroine,surprised,question
でも、待って。手紙が出てきたのは、お祖母さまが亡くなってからだよね
# speaker: heroine
なのに、どうして売る前の晩に、舟の腹を開けたの？
# speaker: eg_hazem
舟を売るって言ったとき、ばあちゃんは止めなかった。でも、一言だけ付け足したんだ
# speaker: eg_hazem
「売るなら、腹を見てからにしなさい。舟大工の孫でしょう」って
# speaker: eg_hazem
……いつもの小言だと思った。だから、一応開けてみただけなんだ
# speaker: heroine
# emotion: serious
それに、写真の舟は一艘足りないよね。……十二艘目は？
# speaker: narrator
ハーゼムは肩の鞄をおろして、口の紐をほどいた。
# speaker: narrator
中から、古い布にくるまれた、白い帆を上げた舟が一艘出てきた。帆の端に、小さな繕いの跡がある。
# speaker: eg_hazem
上り6。……ばあちゃんが、いちばん好きだった舟だよ
# speaker: eg_hazem
これだけは、アドリーの店へ持っていけなかった。「あとで持ってくる」って言ったまま、持っていかなかったんだ
# speaker: eg_hazem
開けてもいない。開けたら、ばあちゃんの舟じゃなくなる気がして
# speaker: narrator
サラーハの鉛筆が、帳面の上を短く走った。
# speaker: eg_salah
「上り6、ハーゼム様の鞄の中」。……取り立てには、含めません
# speaker: eg_hazem
……え
# speaker: eg_salah
お祖母様のいちばん大事な舟を、借金のかたに取るような商売は、しておりません。わたしの帳面に載るのは、借りた物だけです
# speaker: heroine
# reaction: heroine,teasing,music
# term: eg_term_set
……サラーハさん、セトみたい
# speaker: eg_salah
セト、でございますか
# speaker: heroine
# emotion: teasing
# term: eg_term_solar_boat
こわい顔の神さまなんです。なのに夜は、太陽の舟を守るいちばんの用心棒なの
# speaker: heroine
# emotion: teasing
南へ来る夜行で、本で読んだんです
# speaker: eg_salah
……帳面には、書かないでおきます
# speaker: narrator
ハーゼムが、また吹き出した。今度は、サラーハの口の端も、ほんの少しだけ上がった。
# speaker: heroine
# emotion: smile
責めたかったんじゃないの。本当のことが、聞きたかっただけ
# speaker: eg_hazem
……知ってる。だから、困るんだ
# speaker: narrator
{heroine_name}は、胸のバッグから自分の舟を出して、上り6の隣に並べた。白い帆が二つ並んだ。
# speaker: heroine
上りの舟は、みんな帆を上げてるね
# speaker: eg_hazem
カイロで、帆のある舟とない舟の字を描いてみせたろ。……あれ、ばあちゃんの受け売りなんだ

::: quiz eg_luxor_train_sail_signs
difficulty: medium
question: 「カイロで描いてみせた字、覚えてる？」とハーゼムが聞きます。古代エジプトの文字で、ナイルを「上流へ行く」（南へ行く）という言葉に使われた船の絵は、どんな船だったでしょう？
answer: 帆を張った船。
answer: 櫂をたくさん出した、帆のない舟。
answer: 舳先に、太陽の円盤をのせた舟。
correct: 1
hint: 川は南から北へ流れる。風は、たいてい北から南へ吹く。南へ上る船は、何に頼った？
right: 「上流へ行く」（南へ行く）という言葉には、帆を張った船の絵が使われました。「下流へ行く」（北へ行く）という言葉には、帆を張っていない舟の絵です。ナイルの水は北へ流れ、風は一年の多くの間、北から南へ吹きます。南へ上る船は帆で風を受け、北へ下る船は流れに運ばれました。
wrong: 「上流へ行く」には、帆を張った船の絵が使われました。南へ上る船は、北から吹く風を帆に受けたからです。「下流へ行く」（北へ行く）という言葉には、帆を張っていない舟の絵が使われます。
:::

# background: eg_bg_luxor_station
{ quiz_correct:
    # speaker: eg_hazem
    # local_word: eg_cairo_word_khenti
    # local_word: eg_cairo_word_khedi
    そう。帆を上げた船は、南へ上る。……ばあちゃんの舟は、字のとおりに作ってあったんだ
- else:
    # speaker: eg_hazem
    # local_word: eg_cairo_word_khenti
    # local_word: eg_cairo_word_khedi
    帆を上げた船が、南へ上る。帆のない舟が、北へ下る。……ばあちゃんの舟は、字のとおりに作ってあったんだ
}
# speaker: eg_hazem
それから、これ。売れる物かと思って、サラーハさんに見せるつもりで工房から持ってきたんだ
# speaker: narrator
ハーゼムが鞄の底から出したのは、紐でくくった古い冊子の束だった。表紙には、舳先の目の印がある。工房の注文帳だ。
# speaker: eg_salah
注文帳は、お金になる物には入りません。……拝見だけ、いたします
# speaker: narrator
{heroine_name}が頁をめくった。注文した人の名前と、舟の名前と、値段が並んでいる。
# speaker: narrator
その中に、一行だけ修理の記録があった。
# speaker: heroine
# emotion: serious
「2011年。上り1、船体の修理。縫い直し。弟子」
# speaker: eg_hazem
上り1。……君の舟だ
# speaker: heroine
十五年前……。わたしの舟の腹を縫ったのは、お弟子さんだったんだ
# speaker: eg_hazem
弟子？　ばあちゃんに、弟子なんていたかな。ぼくはそのころ十歳くらいで、工房には寄りつかなかったから
{ cond("done eg_luxor_main_valley_of_kings_battle"):
    # speaker: heroine
    王家の谷で、ラシードさんも言ってた。傷んだ舟を直してたのは、若いお弟子さんだったって
    # speaker: heroine
    ……その人の名前は、四十年、聞きもしなかったって
}
# speaker: heroine
# emotion: teasing
名前は書いてないね。「弟子」としか。……お祖母さま、またなぞなぞを残してる
# speaker: narrator
{heroine_name}は、携帯でその頁の写真を撮った。シャッターの音は、ホームの放送にまぎれて聞こえなかった。
# speaker: eg_salah
……列車が、また遅れるそうです
# speaker: eg_hazem
遅れるのも、予定のうちだよ。……じゃあ最後に、もう一つ。案内人のとっておきの話だ
# speaker: eg_hazem
昔、軍隊が船でこの川を上ったんだ。その船が、意外な所から来たんだよ

::: quiz eg_luxor_train_cook_steamers
difficulty: medium
question: 「案内人のとっておき」とハーゼムが言います。1884年、イギリス軍がスーダンへ向かって、ナイルをさかのぼりました。兵を船で運んだのは、誰だったでしょう？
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
    そう、旅行会社。観光の船が、軍隊を運んだんだ。……案内人ってのは、戦争まで案内しちゃうんだよ
- else:
    # speaker: eg_hazem
    旅行会社だよ。観光の船が、軍隊を運んだんだ。……案内人ってのは、戦争まで案内しちゃうんだよ
}
# speaker: eg_salah
その運び賃の帳面を、一度拝見したいものです
{
- quiz_score == 3:
    # speaker: eg_hazem
    三つとも当てた！　……ぼくの名刺に、「ルクソール一の」も書き足さなきゃ
- quiz_score == 2:
    # speaker: eg_hazem
    二つ当てたね。悪くない。さすが、カイロ一の案内人のお客さんだ
- else:
    # speaker: eg_hazem
    いいんだよ。お客さんが答えを全部知ってたら、案内人の仕事がなくなっちゃう
}
# speaker: eg_salah
ハーゼム様。今夜の寝台は、あなた様の分も一つ取ってございます
# speaker: eg_salah
お祖母様の舟を抱えて、座ったまま一晩過ごしては、舟が傷みます
# speaker: eg_hazem
……代金は？
# speaker: eg_salah
帳面に付けておきます。いちばん安い寝台です。返していただく物は、少ないほうがよろしいですから
# speaker: heroine
# reaction: heroine,teasing_big,music
ほら。やっぱり用心棒だ
# speaker: narrator
ハーゼムは何か言い返しかけて、やめた。そして、上り6を古い布でくるみ直した。
* [「その舟、開けるかどうかは、ハーゼムさんが決めて」 # option: his_choice]
    # rel: trust +1
    # speaker: eg_hazem
    ……うん。決めるのは、ぼくだ。ばあちゃんの舟だから
    # speaker: heroine
    # emotion: smile
    わたしも、自分の舟を開けるかどうかは、自分で決める。……まだ、決めてないけど
* [「カイロに着いたら、全部の舟を並べてみよう」 # option: line_them_up]
    # speaker: eg_hazem
    全部？　ラシードさんの四艘も？　……あの人、並べるのに見物料を取るよ
    # speaker: heroine
    # reaction: heroine,teasing,music
    # term: eg_term_pound
    ちゃんと、一ポンドも上乗せしない値段でね
* [隣の彼女を見る # option: look_at_her]
    # rel: affection +1
    # speaker: narrator
    {heroine_name}は、二つの白い帆を見ていた。それから、こちらに気づいて、小さく笑った。
    # speaker: heroine
    # emotion: shy
    ……なに？　今、ちょっといい気分なだけ。本当のことを聞くと、気持ちが軽くなるんだね
-
# speaker: narrator
# se: old_bell
# term: eg_term_sleeper
遠くで鐘が鳴った。北へ向かう寝台列車が、ようやくホームに入ってきた。
# speaker: narrator
サラーハが先に立ち、ハーゼムが布の包みを抱えて、そのあとに続いた。二人は、同じ寝台車の乗り口へ入っていった。
# speaker: narrator
# ambience: eg_amb_night_train
やがて、こちらの乗った列車も動きだした。窓の外を、ルクソールの灯りがうしろへ流れていく。
# speaker: narrator
{heroine_name}は、胸のバッグから舟を出して、腹の縫い目を灯りにかざした。
# speaker: heroine
十五年前に、わたしの舟を縫った人。……どんな手をしてたんだろう
# speaker: heroine
# emotion: smile
きっと、丁寧な人だね。ほどくのがもったいないくらい、きれいな縫い目だもの
{
- romance_stage >= 2:
    # speaker: heroine
    # emotion: shy
    北へ帰る舟は縁起がいいって、船長さんが言ってたね。……この列車も、そうだといいな
    # speaker: heroine
    # emotion: smile
    ……あなたと一緒に帰るんだから、きっと縁起がいいよね
- else:
    # speaker: heroine
    # emotion: smile
    おやすみ。カイロに着いたら、ナビーラさんの手紙の続きを考えようね
}
-> END

=== eg_luxor_special_b_train_claim ===
# background: eg_bg_luxor_station
# speaker: eg_hazem
舟を追っても無駄だよ、サラーハさん。売る前に、ぼくが十二艘とも全部確かめた。腹を開けて、一艘ずつね
# speaker: eg_hazem
どれも空っぽだった。写真だってある。……だから、窯の話も金の話も、ぜんぶ作り話だよ
->->

=== eg_luxor_special_b_train_press ===
# background: eg_bg_luxor_station
# speaker: eg_hazem
一晩で、全部やったんだ。サラーハさんが工房の戸を叩く前にね
# speaker: eg_hazem
腹の板を外して、のぞいて、写真を撮って、また戻す
# speaker: eg_hazem
証拠を残すのは、案内人の基本だよ。……ほら、これが写真
# speaker: heroine
# emotion: serious
一晩で、十二艘。……その写真、見せてもらってもいい？
->->
