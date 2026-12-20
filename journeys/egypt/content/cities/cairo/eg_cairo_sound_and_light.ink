INCLUDE modules.ink
-> DONE

::: memory eg_cairo_date_sound_and_light_memory
title: 五日ぶんの月
description: ピラミッドの音と光のショーの客席で、隣の席のサルマのおじいさんから、月と賭けをして五日を勝ち取った神さまの話を聞いた。サルマは、誕生日の分からないスフィンクスに、自分と同じ誕生日「小さい月の三日目」をあげた。
:::

// ピラミッドの音と光のショーのデート。噛み合いは2回。クイズはない。地図にない場所 cairo_sound_and_light は、このデートだけ。
// 芯：隣の席のサルマ（七歳）のおじいさんが、知恵の神トトが月と賭けをして、どの月にも入らない五日を作った話をする（プルタルコスが書き残した話）。
//   その五日は今もコプトの暦の「小さい月」で、サルマはその三日目生まれ。ショーの間、いつ造られたか誰も書いていないスフィンクスに、サルマが自分と同じ誕生日をあげる。
// ショーの語りの中身は確かめていないので書かない。スフィンクスが語り手であることだけ書く。出典は scenes/catalog.json。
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
ピラミッドのある台地のふもとに、音と光のショーの客席が並んでいた。正面の暗がりに、スフィンクスがうずくまっている。
# speaker: narrator
ピラミッドの上の空に、満月に少し足りない月が出ていた。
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
隣の席では、七歳くらいの女の子とおじいさんが、膝の上の小さな盤で、すごろくのような遊びをしていた。
# speaker: eg_salma
# unnamed
六と五！　また、わたしの勝ち
# speaker: eg_salma_grandfather
……孫に勝てなくなったら、じいさんもおしまいだ。わしは、月にだって勝ったことがあるんだがな
# speaker: eg_salma
# cutin: name
うそばっかり。……わたし、サルマ。おじいちゃんはショーが始まると寝ちゃうから、話を聞くなら今のうちだよ
# speaker: heroine
月に勝ったって、どういうことですか？
# speaker: eg_salma_grandfather
勝ったのは、わしらのご先祖の神さまだ。昔々、空の女神が、太陽の神に呪われた。「一年のどの月にも、子は産ませない」
# speaker: eg_salma_grandfather
そのころ、一年は三百六十日。どの日も、どこかの月に入っている。……だから女神には、子を産める日が一日もない
# speaker: heroine
# emotion: worried
ひどい……
# speaker: eg_salma_grandfather
# term: eg_term_thoth
そこで、知恵の神のトトが、月を相手に盤の遊びをした。賭けたのは、月の光だ
# speaker: eg_salma_grandfather
トトは勝って、勝ち取った光で五日を作った。どの月にも入らない五日だ。その五日に、神さまが一人ずつ生まれた
# speaker: heroine
# reaction: heroine,surprised,exclamation
呪いの抜け道だ……！　トト、やり手すぎない？
# speaker: eg_salma_grandfather
賭けってのは、勝てる者がやるものだ
# speaker: eg_salma
# emotion: exasperated
おじいちゃんは、さっき負けたよね。……わたしね、その五日に生まれたの
# speaker: eg_salma_grandfather
この国の古い暦には、三十日の月が十二あって、そのあとに五日だけの「小さい月」がある。畑をやる者は、今もこの暦を使う
# speaker: eg_salma
わたしは、小さい月の三日目。学校で言ったら、そんな月はないって笑われたけど
# speaker: heroine
# emotion: smile
神さまたちと同じ日に生まれたんだね。……ちょっと、うらやましいな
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
客席の明かりが消えた。一筋の光がスフィンクスの顔を照らし、低い声が台地いっぱいに響く。スフィンクスが語り手になって、自分の話を始めたのだ。
# speaker: narrator
サルマのおじいさんは腕を組んで、目を閉じていた。寝ないと言っていたのに。
# speaker: eg_salma
スフィンクスって、いつ生まれたの？
# speaker: heroine
……それは、分からないの。いつ造られたか、誰も書き残してないから。最初に何て呼ばれてたかも、分からないんだって
# speaker: eg_salma
誕生日がないの？
# speaker: narrator
サルマは、しばらくスフィンクスの顔を見ていた。それから、座席の上に立ち上がった。
# speaker: eg_salma
じゃあ、わたしが誕生日をあげる
# speaker: narrator
語りがひと息ついたとき、サルマは両手を口に当てて叫んだ。
# speaker: eg_salma
スフィンクスの誕生日は、小さい月の三日目！　わたしと、おんなじだよ！
# speaker: narrator
近くの席で、誰かが小さく笑った。前の列の人は振り返って、二回だけ拍手をした。
# speaker: heroine
# emotion: happy
……スフィンクスに、誕生日ができたね。造られてから何千年もたって、やっと
# speaker: narrator
閉じていたおじいさんの目が、片方だけ開いた。
# speaker: eg_salma_grandfather
……いい日をもらったな、スフィンクス
# speaker: eg_salma
# emotion: exasperated
起きてた！
# speaker: eg_salma_grandfather
寝ないと言っただろう
# speaker: narrator
ショーが終わり、客席の明かりがついた。サルマはおじいさんの手を引いて歩きだし、一度だけ振り返った。
# speaker: eg_salma
またね、三日目のスフィンクス！　……お姉ちゃんたちは、いつ生まれたの？
# speaker: heroine
# emotion: teasing
それは、ひみつ
# speaker: narrator
# leave: eg_salma
# term: eg_term_scarf
サルマは口をとがらせて、おじいさんに引っぱられていった。{heroine_name}はスカーフを首に巻き直して、こちらを見上げた。
# speaker: heroine
# emotion: shy
……さっき、サルマにはひみつって言ったでしょ。あなたになら、教えてもいいんだけど
* [誕生日を当ててみる # option: second_guess]
    # profile: playful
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
    ……神さまたちは、生まれる日まで賭けで作ってもらえたのに。わたしたちは、ちゃんと自分の言葉で言わないといけないんだね
- else:
    # speaker: heroine
    # emotion: smile
    スフィンクス、来年からは誕生日を祝ってもらえるね。小さい月の、三日目に
}
# speaker: narrator
振り返ると、スフィンクスの顔は、もう暗がりの中に消えていた。月だけが、まだピラミッドの上で光っていた。
-> END
