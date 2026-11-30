INCLUDE modules.ink
-> DONE

// ルクソールの出発の差し込み（北行きの夜行列車でカイロへ。2026-11-29、単位7a）。どれも # at: depart luxor。
// 出発の時点は、ルクソールを発つたびに開く（行き来できる都市）。並び：
//   -3 eg_luxor_depart_again   2回目からの出発（eg_luxor_depart_first を見た後、毎回）。運賃を払う。
//   -2 eg_luxor_depart_first   初めての出発（一度だけ）。運賃を払う。切符の控え（品物）をもらう。
//   -1 eg_luxor_depart_edmund  エドマンドに会った後の、最初の出発（一度だけ）。二人の話を書かせるかでぶつかる。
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
// エドマンドの場面は、どの切符でも同じになるように、乗る前のホームに置いた（座席の列車にはラウンジ車がないため）。

// 【出発】初めてルクソールを発つ夕方。ルクソール駅のホーム。
=== eg_luxor_depart_first ===
# scene: talk
# at: depart luxor
# priority: -2
# person: eg_samir
# on_done: item eg_luxor_ticket_stub
# background: eg_bg_luxor_station
# speaker: narrator
夕方のルクソール駅。北へ向かう夜の列車を待つ人で、ホームが少しずつ埋まっていく。
# speaker: heroine
帰りの切符、まだ決めてなかったね。……行きと同じ表だよ
# speaker: narrator
{heroine_name}が携帯の予約の画面を見せた。
# speaker: narrator
寝台は、二人で一部屋か、一人ずつの部屋。新しく改装した車両は、少し高い。
# speaker: narrator
いちばん安いのは、同じ夜に北へ走る、座席の列車だ。
# speaker: heroine
どれにする？　わたしは、どれでも——
# speaker: heroine
# emotion: exasperated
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
    新しい方。……ちょっと贅沢だね。下の段、わたしでいい？　窓が近いから
* [「寝台に、二人で一部屋」 # option: standard_shared]
    # money: -11845
    # speaker: heroine
    # emotion: smile
    下の段、わたしでいい？　窓が近いから。……上で寝相が悪くても、知らないふりしてあげる
* [「寝台を、一人ずつ一部屋」 # option: standard_single]
    # money: -16150
    # speaker: heroine
    # emotion: shy
    部屋、分けてくれたんだ。……ありがとう。壁越しに、おやすみって言えるといいな
* [「座席の列車にしよう」 # option: seat]
    # money: -8080
    # speaker: heroine
    # emotion: smile
    座ったまま、一晩。……でも、窓の外の灯り、ずっと数えていられるね
- -> platform

= kept_seat
# speaker: narrator
画面の数字を見比べて、{heroine_name}の指が止まった。どの席も、今の旅行予算では足りない。
# speaker: heroine
# emotion: teasing
……実はね。行きの切符を取ったとき、帰りの座席を二つ、押さえておいたの。念のため
# speaker: heroine
使わずに済んだら、黙ってるつもりだった
* [「その座席で帰ろう」 # option: kept_seat]
    # speaker: heroine
    # emotion: smile
    うん。座ったまま一晩。……窓の外の灯り、一緒に数えようね
- -> platform

= platform
# speaker: narrator
# se: whistle
ホームの端で、制服の男が笛を短く吹いた。
{ cond("flag eg_cairo_train_class_seat"):
    { cond("seen eg_luxor_train_don"):
        # speaker: eg_samir
        おや、行きの朝の。日の出を待った車両の。……乗務員のサミールです。帰りは、ドンのお出ましがないといいのですが
    - else:
        # speaker: eg_samir
        # cutin: name
        サミールです。寝台車の乗務員をしております。ノックは二回。三回のときは、急ぎの用です
    }
- else:
    # speaker: eg_samir
    おや、行きの列車の。……乗務員のサミールです。帰りも、この列車に乗っております
}
# speaker: eg_samir
今夜は、少し遅れて入ってきます。ご心配なく。遅れるのも、予定のうちです
# speaker: heroine
# reaction: heroine,exasperated,sweat
予定のうち、なんだ……
// ファルーカのアッバースの「向こうの風を見てきてくれ」を、ここで一行だけ回収する（W3。乗った人にだけ）。
{ cond("date eg_cairo_date_nile_felucca"):
    # speaker: heroine
    # emotion: smile
    ホームの旗、南へなびいてる。……アッバースさんに言わなきゃ。ルクソールの風も、北から来てたよって
}
# speaker: narrator
# item_show: eg_luxor_ticket_stub
{heroine_name}は、手にした切符の控えを、手帳のあいだに挟んだ。
-> END

// 【出発】2回目からルクソールを発つ夕方（毎回）。短く、運賃だけ。
=== eg_luxor_depart_again ===
# scene: talk
# at: depart luxor
# priority: -3
# when: seen eg_luxor_depart_first
# repeat: always
# person: eg_samir
# background: eg_bg_luxor_station
# speaker: narrator
夕方のルクソール駅。北へ向かう夜の列車を待つ人で、ホームが埋まっていく。
# speaker: heroine
# emotion: smile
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
    新しい方ね。……下の段、わたしでいい？
* [「寝台に、二人で一部屋」 # option: standard_shared]
    # money: -11845
    # speaker: heroine
    下の段、わたしでいい？　窓が近いから
* [「寝台を、一人ずつ一部屋」 # option: standard_single]
    # money: -16150
    # speaker: heroine
    壁越しに、おやすみって言うね
* [「座席の列車にしよう」 # option: seat]
    # money: -8080
    # speaker: heroine
    窓側、今夜はあなたに譲るね
- -> platform

= kept_seat
# speaker: heroine
# emotion: teasing
帰りの座席、今回も押さえてあるよ。……念のため、いつも取っておくの
* [「その座席で帰ろう」 # option: kept_seat]
    # speaker: heroine
    # emotion: smile
    うん。わたしの「念のため」、けっこう役に立つでしょ
- -> platform

= platform
# speaker: eg_samir
おや、またお会いしましたね。今夜も、少し遅れます。予定のうちです
-> END

// 【出発】エドマンドに会った後の、最初の北行き（一度だけ）。題「他人の話」。乗る前のホームのベンチ。
// エドマンドは「君たちの絵はがきの話を、本に書かせてくれ」と頼む。主人公の答えは3つ。どれも正解にしない。
//   1 「いい話になるなら」→ 彼女「わたしは、嫌だな。まだ、書いてもいないのに」。エドマンドは主人公の許しで題を書きとめる。
//      フラグ eg_luxor_let_edmund_write（タハリールの推理クイズで、彼女が自分から消してと頼む）と eg_luxor_train_quarrel。
//   2 「彼女に聞いてから」→ 彼女が自分で断る。ぶつからない。その夜、彼女が先に眠る。
//   3 「断る」（主人公が代わりに）→ 彼女「断ってくれたのは、うれしい。でも、わたしが言いたかった」。eg_luxor_train_quarrel。
// 1と3は、カイロへ戻った朝の仲直りに続く（その場面は単位1の arrive cairo。彼女から）。
// 今夜は仲直りしない。彼女は「明日、ちゃんと話す」とだけ言う（バイブル 10「考える時間が必要ならそう伝える」）。
// 前振り：ルクソールのエピローグで、ザイナブが「あの続き、うちの神殿の壁にはないよ」と言い、彼女が「壁じゃない所に、あるのかも」と返す（2026-11-30 の4回目の書き直し）。
=== eg_luxor_depart_edmund ===
# scene: talk
# at: depart luxor
# priority: -1
# when: met eg_edmund
# person: eg_edmund
# background: eg_bg_luxor_station
# speaker: narrator
ホームのベンチで、見覚えのある男が手帳を広げていた。イギリスの作家、エドマンドだ。
# speaker: eg_edmund
おお、またお会いしましたな。わたしも今夜の列車で北へ。最終章は、カイロで書く
{ cond("episode eg_luxor_main_valley_of_kings"):
    # speaker: eg_edmund
    谷で聞いた職人の話も、まだ手帳の中で暴れている。……だが、本の題は『呪い』だ。売れないと困る
- else:
    # speaker: eg_edmund
    谷には、まだ行っておらんのかね。行くといい。わたしの本には、呪いしか出てこんがね
}
{ cond("seen eg_cairo_hotel_bar"):
    # speaker: eg_edmund
    # term: eg_term_dream_stele
    ところで、君たちの絵はがき。夢の碑文の、割れた後半の話
- else:
    # speaker: eg_edmund
    ところで、谷で君たちが話していた、夢を見た王子の話。夢の碑文だね。後半が割れて読めない、あの
}
# speaker: eg_edmund
あれを、わたしの本に書かせてくれんか。題は……そう、『割れた碑文の続き』
# speaker: eg_edmund
若い二人が、王の夢の続きを追って、ナイルを上り下りする。呪いより、ずっと売れる
# speaker: narrator
{heroine_name}の手が、鞄の上で止まった。絵はがきは、その中にある。
# speaker: narrator
エドマンドは、もうペンのふたを外していた。
* [「いい話になるなら、いいと思う」 # option: let_him_write]
    # set: eg_luxor_let_edmund_write
    # set: eg_luxor_train_quarrel
    # rel: trust -1
    # speaker: heroine
    # emotion: serious
    わたしは、嫌だな。……まだ、書いてもいないのに
    # speaker: eg_edmund
    ほう。だが、お連れさんの許しはいただいた。題だけ、書きとめておこう
    # speaker: narrator
    # se: pen_click
    ペンが紙の上を走った。{heroine_name}は何か言いかけて、口を閉じた。
* [「彼女に聞いてから」 # option: ask_her]
    # rel: trust +1
    # speaker: heroine
    # emotion: smile
    聞いてくれて、うれしい。……断りたい
    # speaker: heroine
    # emotion: serious
    ごめんなさい。あの絵はがきの続きは、まだ、わたしのものなので
    # speaker: eg_edmund
    ほう。……それは、いい台詞だ。いや、書かんとも。書かんとも
* [「断る」 # option: refuse_for_her]
    # set: eg_luxor_train_quarrel
    # rel: affection +1
    # rel: trust -1
    # speaker: eg_edmund
    残念。お連れさんが、そう言うなら
    # speaker: heroine
    # emotion: serious
    断ってくれたのは、うれしい。……でも、それは、わたしが言いたかった
    # speaker: narrator
    声は静かだった。そのぶん、よく聞こえた。
-
# speaker: eg_edmund
では、カイロで。タハリールの博物館で、最終章の証拠を確かめるつもりだ
# speaker: narrator
# leave: eg_edmund
# se: old_bell
列車が、ようやくホームに入ってきた。エドマンドは手帳をしまい、寝台車の方へ歩いていった。
{ cond("flag eg_luxor_train_quarrel"):
    # speaker: narrator
    # ambience: eg_amb_night_train
    列車が動きだしても、{heroine_name}は窓の外を見たままだった。暗い畑の向こうに、ときどき小さな灯りが流れていく。
    # speaker: heroine
    # emotion: serious
    今は、うまく話せない。……明日の朝、ちゃんと話したい
    # speaker: narrator
    それきり彼女は、窓の方を向いて目を閉じた。
- else:
    # speaker: narrator
    # ambience: eg_amb_night_train
    列車が動きだすと、{heroine_name}は小さくあくびをした。
    # speaker: heroine
    # emotion: smile
    言えてよかった。……自分で言うと、ちょっと疲れるね。先に寝てもいい？
    # speaker: narrator
    返事を待たずに、彼女の寝息が聞こえはじめた。
}
-> END
