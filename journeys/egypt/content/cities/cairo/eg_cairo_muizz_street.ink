INCLUDE modules.ink
-> DONE

// ムイッズ通りの夜のデート（2026-12-21 に書き直した）。
// ここが何か：ファーティマ朝のカイロの、二つの宮殿の間を通っていた大通り。コツ：通りを歩くのはただ。古い建物に入るには共通の券がいる。
// 見どころ：①格子の窓（マシュラビーヤ。中から見られずに外をのぞく窓）と、窓の下で半拍おくれてタンバリンを叩く仕立て屋 ②ズワイラ門の二本の塔（牢の中の誓い）。
// 途中の屋台でコシャリを食べる（噛み合い1回目）。仕立て屋の「わざと外す」に、二人で何を言うか（噛み合い2回目）。

::: memory eg_cairo_date_muizz_street_memory
title: 半拍おくれのタンバリン
description: 夜のムイッズ通りで、屋台のコシャリを食べた。格子窓の下では、仕立て屋のおじいさんが、窓の人を笑わせるために、わざと半拍おくれてタンバリンを叩いていた。
:::

=== eg_cairo_date_muizz_street ===
# scene
# title: 半拍おくれのタンバリン
# when: count cairo_stories >= 1
# when: time night
# hint: カイロの観光を一つ終えたあとの、夜に
# person: eg_cairo_tailor
# on_done: count dates
# background: eg_bg_cairo_muizz_street
# speaker: narrator
古い通りの両側に、灯りに照らされた石の建物が続いている。丸い屋根と細い塔が、夜空に白く浮かんでいた。
{ cond("stage >= 3"):
    # speaker: heroine
    # emotion: smile
    ここ、夜に来てみたかったの。……今夜は、わたしから誘ったんだからね
- else:
    # speaker: heroine
    夜なのに、昼より人が多いみたい
}
# speaker: heroine
# reaction: heroine,surprised_big,sparkle
わ……。石の壁が、灯りで金色に見える
# speaker: heroine
# local_word: eg_cairo_word_bayn_al_qasrayn
ここがムイッズ通り。千年くらい前、この町を都にした王朝の、二つの宮殿の間を通っていた大通りなんだって
# speaker: heroine
# emotion: teasing
通りを歩くのは、ただ。古いモスクや病院の中に入るには、通りの共通の券がいるの。今夜は、外から眺めるだけにしよう
# speaker: narrator
通り沿いに、ひときわ大きな建物があった。高い塔の下に、丸い屋根が見える。
# speaker: heroine
カラーウーンっていうスルタンが建てた、病院とお墓。病気で寝こんだとき、「治ったら、こんな病院を建てる」って誓ったって言われてるの
# speaker: heroine
# emotion: smile
誓いをちゃんと守ると、こんなに大きな物が建っちゃうんだね
# speaker: narrator
通りの途中に、湯気の立つ屋台があった。大きな鍋がいくつも並び、人が皿を持って立ったまま食べている。
# speaker: heroine
# reaction: heroine,surprised_big,sparkle
コシャリだ！　ガイドブックの「食べたい物」の、いちばん上に書いてあったの
# speaker: narrator
屋台の男が、皿にパスタと米と細い麺とレンズ豆を盛り、ひよこ豆をのせて、にんにくの効いたトマトのソースをかけた。てっぺんに、揚げた玉ねぎをひとつかみ。
# speaker: heroine
# emotion: happy
パスタとお米と豆が、全部いっしょ……。お皿の中が、にぎやか
# speaker: heroine
# emotion: smile
お肉は入ってないの。エジプトの人が、毎日みたいに食べる屋台のごはんなんだって。お酢をかけて食べるんだよ
# speaker: narrator
皿は一枚だけ来た。スプーンは二本、皿のふちに刺さっている。
* [お酢を、たっぷりかけてみせる # option: vinegar]
    # profile: playful
    # memory: eg_cairo_date_muizz_street_memory
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,exasperated,sweat
        ……かけすぎ。ひと口目から、むせちゃった。わたしの分まで、すっぱくしないで
    - else:
        # speaker: heroine
        # reaction: heroine,teasing,music
        ……すっぱい。でも、おいしい。ねえ、もうちょっとだけ、かけて
    }
* [「先にどうぞ」と、彼女の側に皿を回す # option: her_first]
    # profile: bold
    # memory: eg_cairo_date_muizz_street_memory
    { romance_result == "negative":
        # speaker: heroine
        # emotion: teasing
        じゃあ、遠慮なく。……あ、玉ねぎ、わたしのほうに全部寄せちゃった。ごめんね
    - else:
        # speaker: narrator
        彼女はひと口食べて、もう一本のスプーンで同じだけすくい、こちらの口もとへ差し出した。
        # speaker: heroine
        # reaction: heroine,shy,blush
        ……おいしいものは、半分こ。早く。人が見てるから
    }
* [「おいしい」と、素直に言う # option: tasty]
    # profile: honest
    # memory: eg_cairo_date_muizz_street_memory
    { romance_result == "negative":
        # speaker: heroine
        # emotion: teasing
        それだけ？　……もっとあるでしょ。豆がほくほくとか、玉ねぎがかりかりとか
    - else:
        # speaker: heroine
        # reaction: heroine,happy,music
        でしょ。……今、すごくいい顔で食べてた。わたしまで、もっとおいしくなっちゃった
    }
-
# speaker: narrator
皿は、あっという間に空になった。
# speaker: heroine
# emotion: smile
おなか、いっぱい。……少し歩こう。食べたぶん
# speaker: narrator
# term: eg_term_mashrabiya
屋台を離れて歩くと、古い屋敷の上の階に、木の格子をはめた張り出し窓が並んでいた。
# speaker: heroine
あの格子の窓はね、家の中の人が、外から見られずに外をのぞくための窓なの
# speaker: heroine
# term: eg_term_mahfouz
# term: eg_term_riq
この辺りが舞台の、有名な小説があってね。昼は堅物のお父さんが、夜はこっそり、宴でタンバリンを叩いてるの
# speaker: narrator
脇道の小さな広場で、裸電球の下に、年寄りが四人、楽器を抱えて座っていた。そのうちの一人、白いシャツの老人の膝に、縁に小さなシンバルの付いたタンバリンがある。
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
タンバリン……！　小説のお父さんと、同じ
# speaker: narrator
弦楽器と笛が、古い恋の歌を奏でだした。そこへ、老人のタンバリンが、しゃらん、と入った。……ほんの少し、おくれていた。
# speaker: heroine
# emotion: teasing
……おくれてるね。半拍くらい
# speaker: narrator
広場の向かいの家では、二階の格子窓に明かりがついていた。格子の奥に、白い髪の女の人の影が見える。
# speaker: narrator
タンバリンが拍子を外すたびに、格子の奥で、その人の肩が小さく揺れた。笑っているのだ。
# speaker: heroine
# reaction: heroine,shy,music
……あ
# speaker: narrator
歌が終わった。老人はタンバリンを膝に置き、こちらに気づいて、小さく会釈した。
# speaker: eg_cairo_tailor
旅の人かね。昼は仕立て屋、夜はこのとおり、下手なタンバリン打ちだ。あの窓の人が笑うのは、わたしが拍子を外したときだけでね。だから、外す
# speaker: heroine
# emotion: surprised
え……。じゃあ、今のは
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
……わざと？
# speaker: eg_cairo_tailor
半分は、わざとだ。……残りの半分は、聞かないでくれ
# speaker: eg_cairo_tailor
# local_word: eg_cairo_word_ahwa
若いころ、嫁にもらいそこねた人でね。うちの娘には、「アフワで茶を飲んでくる」と言って出てきている
# speaker: heroine
# emotion: smile
見られずに見るための窓なのに……あの人、ちゃんと見てほしくて、明かりをつけてるみたい
# speaker: narrator
格子の奥の影が、こちらへ小さく手を振ったように見えた。老人はあわてて、タンバリンを膝の上で持ち直した。
* [「わざと外せるのは、上手な人だけだね」 # option: skilled]
    # profile: honest
    { romance_result == "negative":
        # speaker: heroine
        # emotion: teasing
        ほめすぎ。……おじいさん、照れて、次の曲で本当に外しちゃうよ
    - else:
        # speaker: eg_cairo_tailor
        ……そう言ってくれたのは、あんたが二人目だ
        # speaker: heroine
        # reaction: heroine,teasing,question
        一人目は、あの窓の人？
    }
* [「僕も今度、わざと何か外してみる」 # option: try_it]
    # profile: playful
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,exasperated,sigh
        あなたのは、わざとじゃなくて、いつも外れてるでしょ
    - else:
        # speaker: heroine
        # reaction: heroine,teasing_big,music
        ……じゃあ、外したら、ちゃんと笑ってあげる。窓の人みたいに
    }
* [「窓の人も、きっと、わざとだって分かってる」 # option: she_knows]
    # profile: attentive
    { romance_result == "negative":
        # speaker: heroine
        # emotion: teasing
        それ、言っちゃだめ。分かってないふりをするのが、窓の人のやさしさなんだから
    - else:
        # speaker: eg_cairo_tailor
        ……そうだろうか
        # speaker: heroine
        # emotion: smile
        そうですよ。分かってて、毎晩、明かりをつけてるんです
    }
-
# speaker: narrator
# leave: eg_cairo_tailor
# term: eg_term_bab_zuwayla
広場を出ると、通りの南の端に、大きな門が見えた。門の上に、細い塔が二本、並んで立っている。
# speaker: heroine
ズワイラ門。昔、門の横の牢屋に入れられた人が、「王さまになれたら、この牢を祈りの場所にする」って誓ったんだって
# speaker: heroine
# emotion: surprised
その人、本当に王さまになって、牢を壊してモスクを建てたの。あの二本の塔は、そのモスクの塔なんだよ
# speaker: heroine
# emotion: teasing
病院も、モスクも、誓いから。窓の下のタンバリンも、毎晩の約束みたいなものだよね
# speaker: narrator
二本の塔のてっぺんに、月が引っかかっていた。
{ cond("stage >= 3"):
    # speaker: narrator
    帰り道、彼女はこちらの手の甲を指先で、とん、とん、と叩いた。三つ目だけ、少しおくれた。
    # speaker: heroine
    # emotion: shy
    ……今の、わざとだよ。笑ったでしょ、今
- else:
    # speaker: narrator
    帰り道、彼女は、さっきの恋の歌を鼻歌でなぞっていた。ときどき、半拍おくれながら。
    # speaker: heroine
    # emotion: teasing
    ……今のは、わざとじゃないからね
}
-> END
