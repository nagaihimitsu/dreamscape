INCLUDE modules.ink
-> DONE

// ルクソール神殿の場所のファイル：観光案内（フィナーレの前の会話）とルクソールのフィナーレ（2026-11-29、単位7a）。
// ルクソール神殿は本筋の観光地ではない（地図の出来事はフィナーレだけ）ので、観光案内は
// フィナーレの時点の前（# at: finale luxor、-1）の会話にした。出典は scenes/catalog.json の eg_luxor_temple_walk。
// クイズの答えを先に言わない：案内では、モスクが高い所にある「なぜ」も、オベリスクの片割れの持ち主も、
// 奥の部屋の絵も、参道がどこへ続くかも言わない（問いの形で置くだけ）。

// 【フィナーレの前】観光案内。神殿の前に着いて、塔門をくぐるまで。
// 彼女が先に気づく二つ（一本だけのオベリスク・神殿の上のモスク）が、フィナーレの第2問と第1問の入口になる。
=== eg_luxor_temple_walk ===
# scene: talk
# at: finale luxor
# priority: -1
# background: eg_bg_luxor_temple
# ambience: amb_crowd_outdoor
# speaker: narrator
ルクソール神殿は、町の真ん中にあった。川沿いの道から少し入ると、通りの車の音のすぐ向こうに、石の塔門が立っている。
# speaker: narrator
塔門の前に、先のとがった細い石の柱が一本。見上げると、首が痛くなるほど高い。
# speaker: heroine
# reaction: heroine,surprised,question
# term: eg_term_obelisk
オベリスク……。あれ、一本だけ？　門の前って、ふつう二本で対になってない？
# speaker: narrator
彼女の言うとおり、門の反対側には、何も立っていない。
# speaker: heroine
もう一本、どこに行っちゃったんだろう。倒れたなら、かけらくらい残ってそうなのに
# speaker: narrator
{heroine_name}は鞄からガイドブックを出して、頁をめくった。
# speaker: heroine
ここの古い名前は、イペト・レシト。南の聖所、って意味なんだって。……南の、ってことは、北にも何かあるのかな
# speaker: narrator
{heroine_name}はガイドブックを閉じて、塔門の上に目を移した。そこで、ぴたりと止まった。
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
……待って。神殿の上に、モスクが乗ってる
# speaker: narrator
古い石の壁の上から、モスクの塔が一本、空へ伸びていた。三千年以上前の神殿と、ひとつの建物のようにくっついている。
# speaker: heroine
今も使われてるんだよね。……どうやって、あそこに建てたんだろう
{ cond("time night"):
    # speaker: narrator
    空はもう暗い。それでも門の前には、まだ人が出入りしていた。
- else:
    # speaker: narrator
    石の壁に、塔の影がくっきり落ちている。
}
# speaker: heroine
# emotion: smile
ね、入ろう。中から見たら、分かるかもしれない
-> END

// ───── ルクソールのフィナーレ。battles/catalog.json の eg_luxor_finale_battle の storyId がこの knot を指す。1本の流れ（-> quiz(n) -> でクイズ）。
// 題「神さまに姿を貸した王」。相手は御者ユースフの祖母ザイナブ（76）。
// 出会い方は二重の約束：ユースフが、祖母を神殿に連れて行く約束と客の馬車を同じ時刻に入れてしまい、二人に一時間だけ祖母を頼む。
// ザイナブは「神殿を知らない人に、孫の代わりは任せない」と、歩きながら問う（正解なら「次」、違えば自分で答えてから歩く）。
// 反転：ザイナブは全部知っていた。知らない人に神殿がどう見えるかを聞きたかったのと、孫が戻ってくるかを見たかった。
// ユースフは一時間たたずに走って戻る（客はいとこに譲った）。「どっちでもよかったのに」。来年の祭りの日のことは決まらない。
// 第4問の後が彼女の見せ場：夢の碑文の王が、息子の誕生の物語では神さまに姿を貸している。
// 王の物語は誰かに認めてもらうための物語だった。わたしの続きは、そうでなくていい（書くのはギザ）。
// ザイナブの「書くなら、自分の字で書きな」は、北行きの列車のエドマンドとのぶつかり合いの前振り。
// 品物：祭りの船の小さな模型（ザイナブが作った物）。カイロのエピローグで、宿の忘れ物の引き出しに置かれる。
// 設計からの変更：祭りの船は聖者の子孫が担ぐ（文化 S13）ので、ユースフが担ぐ話にはしない（エピローグの注を見る）。
=== eg_luxor_finale_battle ===
# scene: battle
# on_done: item eg_luxor_boat_model
# on_done: set eg_luxor_yusuf_returned
# background: eg_bg_luxor_temple
# speaker: narrator
# leave: enemy
# se: footsteps_run
塔門をくぐろうとしたとき、後ろから、石畳を蹴る足音が近づいてきた。
# speaker: eg_yusuf
いた！　よかった……。お願い、一時間だけ、助けて
# speaker: heroine
# reaction: heroine,surprised,interrobang
ユースフさん？　どうしたんですか、そんなに息を切らして
# speaker: eg_yusuf
約束を、二つ入れちゃった。祖母を神殿に連れてく約束と、お客さんの馬車。同じ時間に
# speaker: eg_yusuf
お客さんは、もう駅前で待ってる。祖母は……もう、ここにいる
# speaker: narrator
ユースフの後ろに、黒い服の小柄な老婦人が、杖をついて立っていた。こちらを、頭から足の先まで、ゆっくり見る。
# speaker: eg_yusuf
神殿の中を、ゆっくり一回り。それから上のモスクの下まで。それだけでいいから
# speaker: enemy
# cutin: name
ザイナブだよ。……知らない人に、孫の代わりは任せないよ
# speaker: eg_yusuf
ばあちゃん！
# speaker: enemy
この神殿のことを何も知らない人に、手を引かれるつもりはないね。知ってるなら、ついておいで
# speaker: narrator
# leave: eg_yusuf
ザイナブが顎で駅の方をしゃくると、ユースフは何度も振り返りながら走っていった。
# speaker: heroine
# emotion: worried
……試されてる、よね。わたしたち
# speaker: enemy
聞こえてるよ
# speaker: narrator
大きな中庭に入ると、ザイナブは立ち止まり、杖の先で上を指した。
# speaker: narrator
柱の並ぶ中庭の壁の、ずっと上。さっき外から見えたモスクの、古い木の扉が、宙に浮いたような高さにある。
# speaker: enemy
見上げなさい
-> quiz(1) ->
# background: eg_bg_luxor_temple
{ quiz_correct:
    # speaker: enemy
    # local_word: eg_luxor_word_aywa
    アイワ。動いたのは、扉じゃない。下の神殿の方さ。掘り出されて、出てきたんだ
    # speaker: heroine
    # reaction: heroine,surprised,sparkle
    じゃあ、あの扉の下まで、ずっと土だったんだ。……あの高さが、昔の地面
- else:
    # speaker: enemy
    違う。モスクは最初から、あの高さに建ったんだよ。神殿が土と瓦礫に埋まってたころ、その上にね
    # speaker: enemy
    百何十年か前に、下の神殿を掘り出した。それで、モスクだけが高い所に残った
}
# speaker: enemy
わたしの祖母の祖母はね、あの高さを、ただの地面だと思って歩いてたそうだ
# speaker: narrator
ザイナブは一歩、奥へ進んだ。杖の音が、石の床に響く。
# speaker: enemy
次。入ってくる前に、門の前の石を見たね。一本だけの
-> quiz(2) ->
# background: eg_bg_luxor_temple
{ quiz_correct:
    # speaker: enemy
    そう。目の前に立ってるのに、百五十年も、よその国の物だった
- else:
    # speaker: enemy
    フランスだよ。目の前に立ってるのに、百五十年も、よその国の物だった
}
{ cond("visited cairo_citadel"):
    { cond("episode eg_cairo_main_citadel"):
        # speaker: heroine
        # reaction: heroine,surprised,exclamation
        あっ。カイロのお城の時計。オベリスクのお返しだって、聞きました
        # speaker: enemy
        お返しと言われてるね。長いこと止まってたそうじゃないか
    - else:
        # speaker: heroine
        # reaction: heroine,surprised,exclamation
        あっ。カイロのお城で見た時計……。足場の中で、針が止まってた
        # speaker: enemy
        それが、オベリスクのお返しと言われてる時計さ。長いこと止まってたそうじゃないか
    }
- else:
    # speaker: enemy
    カイロの城に、そのお返しの時計があるそうだ。お返しと言われてるだけで、長いこと止まってたって話だよ
}
# speaker: heroine
三千年の石と、止まった時計の、取り替えっこ……
# speaker: enemy
石の方が、よく働いてるね
# speaker: narrator
列柱の間を抜けて、さらに奥へ。小さな部屋の壁に、うすい色の人影が並んでいた。古い浮彫とは、着ている物が違う。
# speaker: enemy
次。この壁の人たち、エジプトの王さまに見えるかい
-> quiz(3) ->
# background: eg_bg_luxor_temple
{ quiz_correct:
    # speaker: enemy
    # local_word: eg_luxor_word_aywa
    アイワ。ローマの人たちが、ここを自分たちの祈りの部屋にしたんだ。古い浮彫を、漆喰で塗りこめてね
- else:
    # speaker: enemy
    ローマの人が描かせたのさ。神殿のまわりに砦を作って、この部屋を自分たちの聖所にした
}
# speaker: heroine
古い絵の上に、別の人の絵。……上のモスクも、そうだよね。この神殿、何度も、別の人の祈りの場所になってる
# speaker: enemy
一つの場所を、一人で使い切った人はいないよ
# speaker: narrator
奥の部屋の壁いっぱいに、小さな場面がいくつも続いていた。
# speaker: enemy
# term: eg_term_amenhotep_iii
次。王さまの、生まれたときの話だよ。アメンヘテプ3世。……この王さまは、自分の父親を誰だと言ってる？
-> quiz(4) ->
# background: eg_bg_luxor_temple
{ quiz_correct:
    # speaker: enemy
    # local_word: eg_luxor_word_aywa
    アイワ。父親のトトメス4世の姿を借りた神さまが、本当の父親だとさ
- else:
    # speaker: enemy
    神さまだよ。アメン・ラーが、父親のトトメス4世の姿に化けたんだと
}
# speaker: heroine
# emotion: serious
# term: eg_term_thutmose_iv
トトメス4世……。待ってください。それ、夢の碑文の王子です
# speaker: narrator
{heroine_name}は鞄から絵はがきを出した。スフィンクスの足もとの石に、王子が見た夢。後半は割れて、読めない。
# speaker: heroine
王子のときは、夢で神さまに選ばれたって、石に彫らせて。息子の物語では、その人が、神さまに姿を貸してる
# speaker: heroine
王さまの物語って、みんな、誰かに認めてもらうための物語だったんだね
# speaker: narrator
ザイナブは何も言わなかった。杖に両手を重ねて、続きを待っている。
# speaker: heroine
# quiet: line
……割れた続き、わたしが書いてもいいのかな。……ううん。書きたい。誰に認めてもらうためでもなく
* [「書けたら、読ませて」 # option: let_me_read]
    # rel: spark +1
    # speaker: heroine
    # reaction: heroine,shy,blush
    それは……書けてから考える。読まれるの、ちょっと恥ずかしいし
* [「何を書くの？」 # option: ask_what]
    # rel: trust +1
    # speaker: heroine
    # emotion: smile
    まだ決めてない。……決めてないのに、書きたいって言っちゃった
* [何も言わずに、うなずく # option: just_nod]
    # rel: affection +1
    # speaker: heroine
    # emotion: smile
    うん。……今のうなずき、ちゃんと覚えておくね
-
# speaker: enemy
書くなら、自分の字で書きな。人に書かせるんじゃないよ
# speaker: narrator
来た道を戻り、塔門を出る。神殿の前から北へ、まっすぐな石の道が延びていた。両側に、スフィンクスの像が並んでいる。
# speaker: enemy
最後だよ。この道の先に、北の大きな神殿がある
-> quiz(5) ->
# background: eg_bg_luxor_temple
{ quiz_correct:
    # speaker: enemy
    # term: eg_term_amun
    そう。年に一度、神さまの像がカルナックから運ばれて、こっちのアメンに会いに来たんだ
- else:
    # speaker: enemy
    # term: eg_term_amun
    この神殿に向けてさ。年に一度のオペトの祭りで、神さまの像がカルナックから運ばれてきた
}
# speaker: heroine
# emotion: smile
神さまも、行き来してたんだ
# speaker: narrator
# se: footsteps_run
参道の向こうから、走ってくる人影があった。一時間には、まだ少し早い。
# speaker: eg_yusuf
お客さん、いとこに譲った。……ばあちゃん、怒ってる？
# speaker: enemy
どっちでもよかったのに
# speaker: narrator
それだけ言って、ザイナブは息を切らした孫の腕に、そっと手を置いた。
# speaker: eg_yusuf
二人とも、ありがとう。……祖母、試したでしょ。ごめんね
# speaker: heroine
# emotion: teasing
試されてたのは、ユースフさんの方だったと思う
# speaker: enemy
余計なことに気がつく子だね
# speaker: enemy
……全部、知ってたよ。この神殿のことは。知らない人の目に、どう見えるか聞きたかっただけさ
# speaker: enemy
それと、この子が戻ってくるかどうか
# speaker: eg_yusuf
……戻るって、分かってた？
# speaker: enemy
分からないから、見たんだよ
# speaker: narrator
ザイナブは肩から下げた袋を探り、手のひらほどの木の船を取り出した。帆はなく、舳先に小さな旗が一本立っている。
# speaker: enemy
# item_show: eg_luxor_boat_model
祭りの船だよ。わたしが作った。来年の祭りに来られないなら、これで見なさい
# speaker: heroine
# emotion: shy
いいんですか……。カイロまで、手で持っていきます。なくさないように
# speaker: enemy
モスクへは、この子と上がる。あんたたちは、あとでうちへおいで。西の岸だよ。お茶を出す
# speaker: eg_yusuf
祖母のお茶、甘いよ。覚悟して
-> END
