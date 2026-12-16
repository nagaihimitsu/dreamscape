INCLUDE modules.ink
-> DONE

::: memory eg_cairo_date_sound_and_light_memory
title: 五日ぶんの月
description: ピラミッドの音と光のショーの客席で、隣の席のサルマのおじいさんから、月と賭けをして五日を勝ち取った神さまの話を聞いた。サルマは、誕生日の分からないスフィンクスに、自分と同じ誕生日「小さい月の三日目」をあげた。
:::

// ピラミッドの音と光のショーのデート（2026-12-14、一から書き直した。前の題は「スフィンクスの答え」）。噛み合いは2回。クイズはない。
// 地図にない場所 cairo_sound_and_light は、このデートだけ。地図に出るのは夜、スフィンクスの本筋を終えた後（頭の # when:）。
// 芯：隣の席のサルマ（七歳）とおじいさんは、ショーの前にタウラ（エジプトのすごろく）を打っている。負けたおじいさんが、
//   月と盤の遊びをして五日を勝ち取った神トトの話をする（プルタルコスの話。空の女神は太陽に呪われ、どの月にも産めなかった。
//   トトは月の光を七十分の一ずつ勝ち取って五日を作り、その五日に五柱の神が生まれた。トトもその女神が好きで、イシスはトトの子、とも書く）。
//   その五日は、今もコプトの暦の「小さい月」として畑の人が使い、サルマはその三日目に生まれた。
//   ショーの間、サルマの質問に彼女が答える（白かったピラミッド、スフィンクスの色・ひげ・名前は後の人がつけたもの、頭の穴の話）。
//   誕生日だけは誰も書いていないと聞いて、サルマはスフィンクスに自分と同じ「小さい月の三日目」をあげる。
//   起きていたおじいさんが「三日目は、セトの誕生日だ」と言う（セトは母のわき腹を破って早く生まれ、王たちはその日に仕事をしなかった）。
// ショーの語りの中身は確かめていないので書かない。スフィンクスが語り手であることだけ書く。
// 段階4で、まだ告白の前なら、告白の前触れの一言（イシスとオシリスは生まれる前から好き合っていた、の話を受けて）。
// 出典は scenes/catalog.json。
=== eg_cairo_date_sound_and_light ===
# scene
# title: 五日ぶんの月
# when: time night
# when: done eg_cairo_main_great_sphinx_battle
# person: eg_salma
# on_done: count dates
# background: eg_bg_cairo_sound_and_light
# tint: off
# speaker: narrator
ピラミッドのある台地のふもとに、音と光のショーの客席が何列も並んでいた。
# speaker: narrator
椅子は冷たい。砂の上を吹いてくる風も、昼とはまるで別の場所のように冷たかった。
# speaker: narrator
客席の正面の暗がりに、スフィンクスがうずくまっていた。
# speaker: narrator
ピラミッドの上の空に、月が出ていた。満月には、少しだけ足りない。
{
- relationship_tone == "reserved" || relationship_tone == "strained":
    # speaker: heroine
    昼間に見上げた、あのスフィンクスですよね。夜に見ると、知らない人みたいです
- else:
    # speaker: heroine
    # emotion: teasing
    昼間に会いに行ったばかりなのに。夜に見ると、ちょっと偉そうな顔してる
}
# speaker: narrator
隣の席では、七歳くらいの女の子とおじいさんが、膝の上に小さな盤を置いて、さいころを振っていた。
# speaker: narrator
盤は寄せ木細工で、白と黒の駒が並んでいる。さいころが、からからと鳴った。
# speaker: eg_salma
# unnamed
六と五！　また、わたしの勝ち
# speaker: eg_salma_grandfather
……タウラで孫に勝てなくなったら、じいさんもおしまいだ
# speaker: heroine
# emotion: surprised
タウラって、すごろくみたいな遊びですか？
# speaker: eg_salma_grandfather
# local_word: eg_cairo_word_ahwa
そうだ。エジプトじゅうのアフワ（喫茶店）で、男たちが一日じゅう打ってる
# speaker: eg_salma_grandfather
……わしは、月にだって勝ったことがあるんだがな
# speaker: eg_salma
# cutin: name
うそばっかり。……わたし、サルマ。七歳。おじいちゃんはショーが始まると寝ちゃうから、話を聞くなら今のうちだよ
# speaker: eg_salma_grandfather
寝ないぞ。……今夜はな
# speaker: heroine
月に勝ったって、どういうことですか？
# speaker: eg_salma_grandfather
勝ったのは、わしじゃない。わしらのご先祖の、神さまの話だ
# speaker: eg_salma_grandfather
昔々、空の女神が、大地の神とこっそり結ばれた
# speaker: eg_salma_grandfather
それを知った太陽の神は、怒って女神を呪った。「一年のどの月にも、どの年にも、子は産ませない」
# speaker: eg_salma_grandfather
そのころ、一年は三百六十日だった。どの日も、どこかの月に入っている
# speaker: eg_salma_grandfather
……だから女神には、子を産める日が一日もない
# speaker: heroine
# emotion: worried
ひどい……
# speaker: eg_salma_grandfather
# term: eg_term_thoth
そこで、知恵の神のトトが、月を相手に盤の遊びをした。賭けたのは、月の光だ
# speaker: eg_salma_grandfather
毎日の月の光から、七十分の一ずつ。それを賭けた
# speaker: eg_salma_grandfather
トトは勝った。そして、勝ち取った光を集めて、五日を作った。どの月にも入らない五日だ
# speaker: eg_salma_grandfather
……その五日なら、女神は子を産める
# speaker: heroine
# reaction: heroine,surprised,exclamation
呪いの抜け道だ……！
# speaker: eg_salma_grandfather
その五日のあいだに、一日に一人ずつ、神さまが生まれた
# speaker: eg_salma_grandfather
# term: eg_term_horus
# term: eg_term_osiris
オシリス、年上のほうのホルス、セト、イシス、ネフティスだ
# speaker: eg_salma_grandfather
# term: eg_term_set
# term: eg_term_isis
まあ、これはギリシアの人が書き残した話だがな
# speaker: eg_salma_grandfather
# term: eg_term_nephthys
……その人は、こんなことも書いている。トトも、その空の女神のことが好きだった。そして、イシスはトトの子だ、とな
# speaker: heroine
# reaction: heroine,surprised,sweat
え……ちょっと待って。大地の神さまと、太陽の神さまと、トトと……
# speaker: eg_salma_grandfather
ややこしいだろう。神さまは暇だからな
# speaker: heroine
# emotion: teasing
自分の子が生まれる日を、賭けで作っちゃったんだ……。トト、やり手すぎない？
# speaker: eg_salma_grandfather
賭けってのは、勝てる者がやるものだ
# speaker: eg_salma
# emotion: exasperated
おじいちゃんは、さっき負けたよね
# speaker: narrator
サルマは駒を片づけながら、胸を張った。
# speaker: eg_salma
わたしね、その五日に生まれたの
# speaker: heroine
# emotion: surprised
えっ？
# speaker: eg_salma_grandfather
コプトの暦の話だ。三十日の月が十二あって、そのあとに五日だけの「小さい月」がある
# speaker: eg_salma_grandfather
四年に一度は、その小さい月が六日になる
# speaker: eg_salma_grandfather
畑をやる者は、今もこの暦で種まきの日を数える。わしもそうだ
# speaker: eg_salma_grandfather
……この子は、その小さい月に生まれたんだ
# speaker: eg_salma
学校で言ったら、そんな月はないって笑われたの。だから、おじいちゃんが毎年この話をしてくれるの
# speaker: heroine
# emotion: smile
神さまたちと同じ日に生まれたんだね。……ちょっと、うらやましいな
# speaker: eg_salma
でしょ！
# speaker: narrator
{heroine_name}は、月を見上げた。それから、こちらに顔を寄せて、声を落とした。
# speaker: heroine
ねえ。もし月との賭けに勝って、五日もらえたら、何に使う？
* [「この旅を五日延ばす」 # option: first_extend]
    # profile: bold
    # memory: eg_cairo_date_sound_and_light_memory
    { romance_result == "negative":
        # speaker: heroine
        # emotion: teasing
        延ばすだけ？　……欲がないなあ。せっかく月から勝ち取ったのに
    - else:
        # speaker: heroine
        # emotion: shy
        ……うん。それ、いいね。延ばした五日でどこへ行くかは、わたしが決めてもいい？
    }
* [「五日とも、君にあげる」 # option: first_give]
    # profile: attentive
    # memory: eg_cairo_date_sound_and_light_memory
    { romance_result == "negative":
        # speaker: heroine
        # emotion: exasperated
        全部？　……それって、何に使うか考えるのを、丸ごとわたしに押しつけてない？
    - else:
        # speaker: heroine
        # emotion: shy
        ……全部？　じゃあ、一日だけ返すね。その一日は、あなたの分
    }
* [「月にもう一回、勝負を挑む」 # option: first_rematch]
    # profile: playful
    # memory: eg_cairo_date_sound_and_light_memory
    { romance_result == "negative":
        # speaker: heroine
        # emotion: teasing
        欲張り。月だって、二回目は本気を出すよ
    - else:
        # speaker: heroine
        # reaction: heroine,teasing,music
        いいね。勝ったら十日になる。……でも、負けたら月に何を払うの？
    }
-
# speaker: narrator
客席の明かりが消えた。聞こえるのは、風の音だけになった。
# speaker: narrator
一筋の光が、スフィンクスの顔を照らした。低い声が、台地いっぱいに響く。
# speaker: narrator
スフィンクスが語り手になって、自分の話を始めたのだ。
# speaker: heroine
# emotion: surprised
……低くて、ゆっくりで、言葉が短い。ラシードさんの話し方みたい
# speaker: narrator
ラシードは、{heroine_name}が買った舟を、十倍の値段で譲ってほしいと言ってきた、白い口ひげの老人だ。
# speaker: narrator
サルマのおじいさんは腕を組んで、目を閉じていた。寝ないと言っていたのに。
# speaker: narrator
# term: eg_term_khufu
クフ王のピラミッドが、下から順に、赤、青、緑の光に染まっていく。
# speaker: eg_salma
昔のピラミッドって、何色だったの？
# speaker: heroine
白だよ。外側が、つるつるの白い石で覆われてたんだって。日が当たったら、きっと光ってたね
# speaker: heroine
ほら、まん中のピラミッドのてっぺんを見て。少しだけ色の違う所があるでしょう
# speaker: heroine
あれが、今も残ってる白い石なの
# speaker: eg_salma
ほんとだ。帽子みたい
# speaker: narrator
光が、またスフィンクスの顔を照らした。
# speaker: eg_salma
スフィンクスは、何色だったの？
# speaker: heroine
顔に、赤い色が少しだけ残ってるの。ほかの所からも、黄色や青のかけらが見つかってる
# speaker: heroine
……昔は、けっこう派手だったみたい
# speaker: eg_salma
ひげは？
# speaker: heroine
ひげもあったよ。前足のあいだから、ひげのかけらが出てきたの
# speaker: heroine
そのかけらの一つは、今はロンドンの博物館にある
# speaker: eg_salma
# emotion: exasperated
スフィンクスは、色もひげも取られちゃったの？
# speaker: heroine
名前もだよ。最初に造った人たちがスフィンクスを何て呼んでたか、誰も知らないの
# speaker: heroine
「地平線のホルス」って呼んだのは、千年くらい後の人たち
# speaker: eg_salma
頭の中に、人が入ってるの？　声はどこから出してるの？
# speaker: heroine
# emotion: teasing
今夜の声は、スピーカーから出てるの。……でも、四百五十年くらい前に来た旅の人が、こんなことを書いてるんだ
# speaker: heroine
# emotion: teasing
昔は神官がスフィンクスの頭の中に入ってしゃべって、スフィンクスの声みたいに聞かせてたんだって
# speaker: heroine
頭のてっぺんには、本当に穴があるんだって。昔、冠をはめこんだ穴じゃないかって言う人もいる
# speaker: eg_salma
じゃあ、スフィンクスの声も、あとから来た人がつけたんだ
# speaker: heroine
# emotion: smile
そうだね。名前も、色も、ひげも、声も、みんなあとから来た人がつけたの
# speaker: eg_salma
じゃあ、誕生日は？
# speaker: heroine
……誕生日は、分からないの。いつ造られたか、誰も書き残してないから
# speaker: narrator
サルマは、しばらくスフィンクスの顔を見ていた。それから、座席の上に立ち上がった。
# speaker: eg_salma
じゃあ、わたしが誕生日をあげる
# speaker: narrator
ショーの語りがひと息ついたとき、サルマは両手を口に当てて叫んだ。
# speaker: eg_salma
スフィンクスの誕生日は、小さい月の三日目！　わたしと、おんなじだよ！
# speaker: narrator
近くの席で、誰かが小さく笑った。前の列の人は振り返って、二回だけ拍手をした。
# speaker: narrator
スフィンクスは、何も言わずに、光の中で前を向いていた。
# speaker: heroine
# emotion: happy
……スフィンクスに、誕生日ができたね。造られてから何千年もたって、やっと
# speaker: narrator
閉じていたおじいさんの目が、片方だけ開いた。
# speaker: eg_salma_grandfather
……三日目は、セトの誕生日だぞ
# speaker: eg_salma
# emotion: exasperated
起きてた！
# speaker: eg_salma_grandfather
寝ないと言っただろう
# speaker: eg_salma_grandfather
……セトは生まれるのを待ちきれなくて、母親のわき腹を破って、早く出てきた
# speaker: eg_salma_grandfather
だから昔の王さまは、その三日目には仕事をしなかったんだ
# speaker: eg_salma_grandfather
この子も、予定よりひと月早く生まれてきた
# speaker: eg_salma
いいの。スフィンクスは強いから。セトより強いもん
# speaker: heroine
# reaction: heroine,teasing_big,music
じゃあ、三日目はお仕事お休みの日だね。スフィンクスも、サルマも
# speaker: eg_salma
宿題もお休み！
# speaker: eg_salma_grandfather
それはだめだ
# speaker: narrator
ショーが終わりに近づくと、三つのピラミッドが、いっせいに光の中に浮かび上がった。
# speaker: narrator
その上の空から、満月に少し足りない月が、黙って見下ろしていた。
# speaker: narrator
最後の光が消えて、客席の明かりがついた。
# speaker: narrator
サルマはおじいさんの手を引いて、出口のほうへ歩きだした。途中で一度だけ振り返って、スフィンクスに大きく手を振った。
# speaker: eg_salma
またね、三日目のスフィンクス！
# speaker: narrator
それから、こちらにも手を振った。
# speaker: eg_salma
お姉ちゃんたちは、いつ生まれたの？
# speaker: heroine
# emotion: teasing
それは、ひみつ
# speaker: narrator
# leave: eg_salma
サルマは不満そうに口をとがらせて、おじいさんに引っぱられていった。
# speaker: narrator
# term: eg_term_scarf
出口へ向かう人の列は、ゆっくりしか進まなかった。{heroine_name}はスカーフを首に巻き直して、こちらを見上げた。
# speaker: heroine
# emotion: shy
……さっき、サルマにはひみつって言ったでしょ。あなたになら、教えてもいいんだけど
* [誕生日を当ててみる # option: second_guess]
    # profile: playful
    # speaker: narrator
    思いついた日付を、一つ言ってみた。
    { romance_result == "negative":
        # speaker: heroine
        # emotion: teasing
        はずれ。季節からちがう。……わたし、そんな季節に生まれた顔してる？
    - else:
        # speaker: heroine
        # reaction: heroine,surprised,exclamation
        ……近い。え、なんで？　誰かに聞いた？
    }
* [「その日が来たら、自分から言って」 # option: second_wait]
    # profile: attentive
    { romance_result == "negative":
        # speaker: heroine
        # emotion: exasperated
        当日に言ったら、プレゼントが間に合わないでしょ。……ちゃんと考えてよ
    - else:
        # speaker: heroine
        # emotion: smile
        ……うん。じゃあ、その日になったら言うね。「今日だよ」って、それだけ
    }
* [自分の誕生日を、先に耳打ちする # option: second_tell]
    # profile: honest
    { romance_result == "negative":
        # speaker: heroine
        # emotion: exasperated
        え、先に言っちゃうの？　……それじゃ、わたしも言わなきゃいけないみたいで、ずるい
    - else:
        # speaker: heroine
        # emotion: shy
        ……覚えた。忘れないよ。小さい月の生まれじゃなくて、よかったね
    }
-
{ romance_stage >= 4 and not cond("done eg_cairo_date_confession"):
    # speaker: heroine
    # emotion: shy
    ……あのおじいさんが言ってた、ギリシアの人の本ね
    # speaker: heroine
    # emotion: shy
    イシスとオシリスは、生まれる前から、お母さんのお腹の中でもう好き合ってた、って書いてあるんだって
    # speaker: heroine
    # emotion: shy
    生まれる前からって、ずるいよね。……わたしたちは、ちゃんと言葉で言わないといけないのに
- else:
    # speaker: heroine
    # emotion: smile
    スフィンクス、来年からは誕生日を祝ってもらえるね。小さい月の、三日目に
}
# speaker: narrator
振り返ると、スフィンクスの顔は、もう暗がりの中に消えていた。月だけが、まだピラミッドの上で光っていた。
-> END
