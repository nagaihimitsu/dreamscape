INCLUDE modules.ink
-> DONE

::: memory eg_cairo_date_sound_and_light_memory
title: 五日ぶんの月
description: 夜の台地のショーの客席で、サルマのおじいさんから、月と賭けをして五日を勝ち取った神さまの話を聞いた。サルマは、誕生日の分からないスフィンクスに、自分と同じ「小さい月」の三日目をあげた。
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
台地のふもとに、客席の列が並んでいた。椅子は冷たく、砂の上を渡ってくる風は、昼とは別の土地のように冷えている。
# speaker: narrator
客席の正面の暗がりに、スフィンクスがうずくまっていた。
# speaker: narrator
ピラミッドの肩の上に、月が出ていた。まんまるには、少しだけ足りない。
{
- relationship_tone == "reserved" || relationship_tone == "strained":
    # speaker: heroine
    昼に見上げた顔、ですよね。……夜だと、知らない人みたいです
- else:
    # speaker: heroine
    # emotion: teasing
    昼に会いに行った顔なのに。夜だと、ちょっと偉そう
}
# speaker: narrator
隣の席では、七つくらいの女の子と、おじいさんが、膝の上の小さな盤をはさんで、さいころを振っていた。
# speaker: narrator
寄せ木の盤に、白と黒の駒。からから、とさいころが鳴る。
# speaker: eg_salma
# unnamed
六と五！　また、わたしの勝ち
# speaker: eg_salma_grandfather
……タウラで孫に勝てなくなったら、じいさんもおしまいだ
# speaker: heroine
# emotion: surprised
タウラ……すごろくみたいな遊びですか？
# speaker: eg_salma_grandfather
エジプトじゅうのアフワで、男たちが一日じゅう打ってる。……わしは、月にだって勝ったことがあるのに
# speaker: eg_salma
# cutin: name
うそ。……サルマ。七歳。おじいちゃんは、ショーが始まると寝るから、今のうちに話を聞いといたほうがいいよ
# speaker: eg_salma_grandfather
寝ない。……今夜は
# speaker: heroine
月に勝ったって、どういうことですか？
# speaker: eg_salma_grandfather
わしじゃない。わしのご先祖の、神さまの話だ
# speaker: eg_salma_grandfather
昔、空の女神が、こっそり大地の神と結ばれた
# speaker: eg_salma_grandfather
太陽の神はそれを知って、怒って、呪った。「一年の、どの月にも、どの年にも、子は産ませない」
# speaker: eg_salma_grandfather
そのころ一年は、三百六十日だった。どの日も、どこかの月のものだ。……女神には、産む日がない
# speaker: heroine
# emotion: worried
ひどい……
# speaker: eg_salma_grandfather
そこで、知恵の神のトトが、月と盤の遊びをした。賭けたのは、月の光。月が光るたびに、その七十分の一ずつ
# speaker: eg_salma_grandfather
トトは、勝った。勝った光を集めて、五日を作った。どの月にも入らない五日だ。……そこでなら、産める
# speaker: heroine
# reaction: heroine,surprised,exclamation
呪いの、抜け道……！
# speaker: eg_salma_grandfather
五日のあいだに、一日に一人ずつ、神さまが生まれた。オシリス。大きいほうのホルス。セト。イシス。ネフティス
# speaker: eg_salma_grandfather
ギリシアの人が書いた話だがな
# speaker: eg_salma_grandfather
……その人は、もう一つ書いている。トトも、その女神が好きだった、と。イシスは、トトの子だ、と
# speaker: heroine
# reaction: heroine,surprised,sweat
……え。じゃあ、大地の神さまと、太陽の神さまと、トトと……
# speaker: eg_salma_grandfather
ややこしいだろう。神さまは、暇だからな
# speaker: heroine
# emotion: teasing
自分の子の生まれる日を、賭けで作ったんだ……。トト、やり手すぎない？
# speaker: eg_salma_grandfather
賭けは、勝つ者がやるものだ
# speaker: eg_salma
# emotion: exasperated
おじいちゃん、さっき負けた
# speaker: narrator
サルマは駒を盤にしまいながら、胸を張った。
# speaker: eg_salma
わたしね、その五日に生まれたの
# speaker: heroine
# emotion: surprised
えっ？
# speaker: eg_salma_grandfather
コプトの暦だ。三十日の月が十二。そのあとに、五日だけの小さい月がある。四年に一度は、六日
# speaker: eg_salma_grandfather
畑の者は、今もこの暦で、種をまく日を数える。わしもだ。……この子は、その小さい月に生まれた
# speaker: eg_salma
学校で言ったら、そんな月ないって笑われた。だから、おじいちゃんが毎年、この話をするの
# speaker: heroine
# emotion: smile
神さまたちと、同じ誕生日なんだ。……ちょっと、うらやましい
# speaker: eg_salma
でしょ
# speaker: narrator
{heroine_name}は、月を見上げた。それから、こちらに顔を寄せて、声を落とした。
# speaker: heroine
ねえ。もし賭けに勝って、五日もらえたら、何に使う？
* [「この旅を、五日延ばす」 # option: first_extend]
    # profile: bold
    # memory: eg_cairo_date_sound_and_light_memory
    { romance_result == "negative":
        # speaker: heroine
        # emotion: teasing
        延ばすだけ？　……欲がないなあ。せっかく月から取ってきたのに
    - else:
        # speaker: heroine
        # emotion: shy
        ……うん。それ、いい。延ばした五日で、どこへ行くかは、わたしが決めてもいい？
    }
* [「君に、全部あげる」 # option: first_give]
    # profile: attentive
    # memory: eg_cairo_date_sound_and_light_memory
    { romance_result == "negative":
        # speaker: heroine
        # emotion: exasperated
        全部？　……それ、考えるのを丸ごと押しつけてない？
    - else:
        # speaker: heroine
        # emotion: shy
        ……全部？　じゃあ、一日だけ、返すね。あなたの分
    }
* [「月に、もう一回勝負を挑む」 # option: first_rematch]
    # profile: playful
    # memory: eg_cairo_date_sound_and_light_memory
    { romance_result == "negative":
        # speaker: heroine
        # emotion: teasing
        欲張り。月だって、二回目は本気を出すよ
    - else:
        # speaker: heroine
        # reaction: heroine,teasing,music
        いいね。勝ったら十日。……負けたら、月に何を払うの？
    }
-
# speaker: narrator
客席の明かりが落ちた。風の音だけが残る。
# speaker: narrator
光が一筋、スフィンクスの顔に当たった。低い声が、台地いっぱいに響く。スフィンクスが、自分のことを語りはじめた。
# speaker: heroine
# emotion: surprised
……低くて、遅くて、短い。ラシードさんみたい
# speaker: narrator
白い口ひげのラシード。彼女の舟を、十倍の値で譲ってくれと言った老人だ。
# speaker: narrator
おじいさんは腕を組んで、目を閉じた。寝ない、と言ったのに。
# speaker: narrator
クフ王のピラミッドが、下から順に光に染まっていく。赤。青。緑。
# speaker: eg_salma
昔のピラミッドって、何色だったの？
# speaker: heroine
白。外側が、つるつるの白い石で覆われてたんだって。お日さまが当たったら、きっと光ってた
# speaker: heroine
ほら、まん中のピラミッドのてっぺん。少しだけ、色の違う所があるでしょう。あれが、残ってる白い石
# speaker: eg_salma
ほんとだ。帽子みたい
# speaker: narrator
光が、スフィンクスの顔に戻ってきた。
# speaker: eg_salma
スフィンクスは、何色だったの？
# speaker: heroine
顔に、赤い色が少し残ってるの。ほかにも、黄色や青のかけらが見つかってる。……昔は、けっこう派手だったみたい
# speaker: eg_salma
ひげは？
# speaker: heroine
ひげも、あった。前足のあいだから、かけらが出てきたの。かけらの一つは、今、ロンドンの博物館にある
# speaker: eg_salma
# emotion: exasperated
スフィンクス、色も、ひげも、取られちゃったの
# speaker: heroine
名前もね。最初に造った人たちが何て呼んだか、誰も知らないの。「地平線のホルス」って呼んだのは、千年くらい後の人
# speaker: eg_salma
頭の中に、人はいる？　声、どこから出してるの？
# speaker: heroine
# emotion: teasing
今夜の声は、スピーカー。……でも、四百五十年くらい前の旅の人が書いてるの
# speaker: heroine
# emotion: teasing
神官が頭の中に入ってしゃべると、スフィンクスがしゃべってるみたいだったって
# speaker: heroine
頭のてっぺんに、ほんとに穴があるんだって。冠をはめた穴じゃないか、って言う人もいる
# speaker: eg_salma
じゃあ、スフィンクスの声も、あとから来た人のなんだ
# speaker: heroine
# emotion: smile
そうだね。名前も、色も、ひげも、声も。みんな、あとから来た人がつけた
# speaker: eg_salma
誕生日は？
# speaker: heroine
……誕生日は、分からない。誰も、書いてないの
# speaker: narrator
サルマは、しばらくスフィンクスの顔を見ていた。それから、座席の上に立ち上がった。
# speaker: eg_salma
じゃあ、わたしがあげる
# speaker: narrator
語りがひと息ついた、その切れ目に、サルマは両手を口に当てた。
# speaker: eg_salma
スフィンクスの誕生日は、小さい月の、三日目！　わたしと、おんなじ！
# speaker: narrator
近くの席で、誰かが小さく笑った。前の列の人が振り返って、拍手を二つだけした。
# speaker: narrator
スフィンクスは、何も言わずに、光の中で前を向いていた。
# speaker: heroine
# emotion: happy
……スフィンクスに、誕生日ができた。何千年ぶりに
# speaker: narrator
閉じていたおじいさんの目が、片方だけ開いた。
# speaker: eg_salma_grandfather
……三日目は、セトの誕生日だぞ
# speaker: eg_salma
# emotion: exasperated
起きてた！
# speaker: eg_salma_grandfather
寝ないと言った
# speaker: eg_salma_grandfather
……セトは、待ちきれなくて、母親のわき腹を破って、早く出てきた。だから昔の王さまは、三日目には仕事をしなかった
# speaker: eg_salma_grandfather
この子も、予定より、ひと月早かった
# speaker: eg_salma
いいの。スフィンクス、強いから。セトより強い
# speaker: heroine
# reaction: heroine,teasing_big,music
三日目は、お仕事お休みの日だね。スフィンクスも、サルマも
# speaker: eg_salma
宿題も、お休み
# speaker: eg_salma_grandfather
それは、だめだ
# speaker: narrator
語りは終わりに近づき、三つのピラミッドが、いっせいに光の中に浮かんだ。その上で、少し足りない月が、黙って見ていた。
# speaker: narrator
最後の光が消えて、客席の明かりがついた。
# speaker: narrator
サルマはおじいさんの手を引いて、出口のほうへ歩きだす。途中で一度だけ振り返り、スフィンクスに大きく手を振った。
# speaker: eg_salma
またね、三日目！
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
出口へ向かう人の列は、ゆっくりしか進まなかった。{heroine_name}はスカーフを首に巻き直して、こちらを見上げた。
# speaker: heroine
# emotion: shy
……さっき、ひみつって言ったの。あなたには、教えてもいいんだけど
* [当ててみる # option: second_guess]
    # profile: playful
    # speaker: narrator
    思いついた日を、一つ言ってみた。
    { romance_result == "negative":
        # speaker: heroine
        # emotion: teasing
        はずれ。季節から、ちがう。……わたし、そんな顔して生まれてない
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
        当日に言ったら、プレゼント、間に合わないでしょ。……ちゃんと考えて
    - else:
        # speaker: heroine
        # emotion: smile
        ……うん。じゃあ、その日に言う。「今日だよ」って、それだけ
    }
* [自分の誕生日を、先に耳打ちする # option: second_tell]
    # profile: honest
    { romance_result == "negative":
        # speaker: heroine
        # emotion: exasperated
        え、先に言っちゃうの？　……交換条件みたいで、ずるい
    - else:
        # speaker: heroine
        # emotion: shy
        ……覚えた。忘れないよ。小さい月じゃなくて、よかったね
    }
-
{ romance_stage >= 4 and not cond("done eg_cairo_date_confession"):
    # speaker: heroine
    # emotion: shy
    ……あのおじいさんの話の本ね
    # speaker: heroine
    # emotion: shy
    イシスとオシリスは、生まれる前から、お母さんのお腹の暗がりで、もう好き合ってた、って書いてあるんだって
    # speaker: heroine
    # emotion: shy
    生まれる前からって、ずるいよね。……わたしたちは、ちゃんと言葉で言わないといけないのに
- else:
    # speaker: heroine
    # emotion: smile
    スフィンクス、来年から、誕生日を祝ってもらえるね。……三日目に
}
# speaker: narrator
振り返ると、スフィンクスの顔は、もう暗がりの中に戻っていた。月だけが、まだピラミッドの肩の上にあった。
-> END
