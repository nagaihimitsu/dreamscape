INCLUDE modules.ink
-> DONE

::: memory eg_cairo_date_tower_memory
title: 縦の棒一本
description: カイロタワーの展望台で、昔翻訳者だったムニールさんに、塔の古いあだ名を教わった夜。アラビア語で「寄進」と「立っている」の違いは、アリフという縦の棒一本だけだった。
:::

// 旅の展示室の展示（2026-12-16）。写真は journey.data.json の assets、解説の出典は cairo.data.json の gallery/exhibits.json。
// ムニールが話す、塔の古いあだ名と、建てたお金の言い伝えは、展示には書かない。

::: exhibit eg_exhibit_cairo_tower_lattice
name: カイロタワー
place: カイロタワー（ゲジーラ島）
description: ナイル川の中州、ゲジーラ島に立つ、高さ187メートルのコンクリートの塔です。エジプトの建築家ナウーム・シェビーブが設計し、1956年から1961年にかけて建てられました。
description: 外の壁は、すきまの開いた格子でできています。この格子は、古代エジプトの印だったハスの花を思わせるように考えられたものです。
description: 1998年までの37年のあいだ、エジプトでいちばん高い建物でした。
photo_note: Mark Muehlhaeusler さんが2013年に撮った写真です（Flickr、CC BY 2.0）。昼に、塔の下から見上げています
image: eg_img_cairo_tower_below
:::

// カイロタワーのデート。夜だけ。2026-12-21 に、ここが何か・見どころ・コツを足した。
// ここが何か：ナイルの中州に1961年にできた塔。三十七年、エジプトでいちばん高かった。見どころ：①ハスのつぼみの形の格子の壁 ②てっぺんの展望台からの夜景。
// コツ：上に、回る食堂もある（座ったまま夜景が一周する）。
// 芯：塔の古いあだ名。翻訳者だったムニール（架空）が、言い伝え（アメリカの男がナセルに渡した金で建った）と、
//   「ワクフ（寄進）」に縦の棒アリフが一本入ると「ワーキフ（立っている）」になる取り違えを、入場券の裏に書いて見せる。最後の一語は主人公に訳させる（噛み合い）。
// 照れた彼女が話を変えようと、ミニゲーム「夜の灯り探し」を言い出す。負けたほうが、あだ名をアラビア語で言う。
=== eg_cairo_date_tower ===
# scene
# title: 縦の棒一本
# when: count cairo_stories >= 1
# when: time night
# hint: 夜、カイロの観光を一つ終えてから
# person: eg_munir
# on_done: count dates
# background: eg_bg_cairo_tower
# speaker: narrator
# exhibit: eg_exhibit_cairo_tower_lattice
ナイル川の中州から、細い塔が一本、夜空へ伸びていた。網の目のような格子の壁で、下から見上げると、細長い、閉じたつぼみの形をしている。
# speaker: heroine
# emotion: smile
# term: eg_term_lotus
# exhibit: eg_exhibit_cairo_tower_lattice
この形、ハスのつぼみなんだって。……咲く前のところで、ずっと止まってるの
# speaker: heroine
カイロタワー。六十年くらい前にできて、それから三十七年も、エジプトでいちばん高い建物だったんだって
{
- relationship_tone == "reserved" || relationship_tone == "strained":
    # speaker: heroine
    上まで行ってみませんか。夜の街を、上から見てみたくて
- else:
    # speaker: heroine
    # emotion: teasing
    上に行こう。つぼみのてっぺんから、街を見ようよ
}
# speaker: narrator
エレベーターを降りると、塔のてっぺんをぐるりと囲む展望台だった。格子のすきまを抜ける風が、細い笛のような音を立てている。
# speaker: heroine
# reaction: heroine,surprised_big,sparkle
わ……。街の灯りが、足もとまで広がってる。川のところだけ、黒い帯が一本通ってるみたい
# speaker: heroine
# emotion: teasing
上には、ゆっくり回る食堂もあるんだって。座ったままで、夜景が一周するの。……足が疲れたら、そっちね
# speaker: narrator
手すりのそばで、分厚い眼鏡の老紳士が、魔法瓶のふたにお茶をついでいた。こちらに気づくと、ゆっくりした英語で話しかけてくる。
# speaker: eg_munir
# unnamed
ハスのつぼみ、か。……この街の古い人間は、この塔を別の名前で呼んでいたよ
# speaker: heroine
# reaction: heroine,surprised,question
別の名前？
# speaker: eg_munir
# cutin: name
わたしはムニール。四十年、アラビア語と英語の翻訳をしてきた。名前の話には、目がなくてね
// 言い伝え【伝説】。ムニールが「と、言われている」と言い分ける。
# speaker: eg_munir
# term: eg_term_nasser
昔、アメリカの情報機関の男が、この国を率いていたナセルに、こっそり大金を渡した
# speaker: eg_munir
# term: eg_term_kermit_roosevelt
男の名は、ルーズベルト。大統領じゃない。大統領の孫だ
# speaker: eg_munir
ナセルは怒って、その金でこの塔を建てた。川向こうのアメリカ大使館から、いやでも見える場所にな。……と、言われている
# speaker: heroine
# reaction: heroine,teasing,music
仕返しに、こんなに高い塔を建てちゃったんだ……。意地の張り方が大きすぎる
# speaker: eg_munir
# local_word: eg_cairo_word_waqf
だから街の人は、この塔を「ワクフ・ルーズベルト」と呼んだ。ワクフは「寄進」。お金を出して、みんなのものを建てることだ
# speaker: heroine
# emotion: smile
ふふ。「ルーズベルトさんの寄付で建った塔」……お礼みたいな名前で、怒ってるんだ
# speaker: narrator
ムニールは入場券の裏に、万年筆でアラビア語の言葉を二つ書いた。
# speaker: eg_munir
# local_word: eg_cairo_word_waqif
上が「ワクフ」、寄進。下が「ワーキフ」。「立っている」という意味だ
# speaker: narrator
二つの言葉は、ほとんど同じ形だった。違うのは、下の言葉に縦の棒が一本、すっと立っていることだけだ。
# speaker: eg_munir
この棒は、アリフという字だ。このあだ名がワシントンのエジプト大使館に伝わったとき、だれかが、この棒を一本足して読んでしまった。……と、言われている
# speaker: heroine
# reaction: heroine,surprised,question
棒を一本足すと……「ルーズベルトの、立っているもの」？　立っているものって、何ですか？
# speaker: narrator
ムニールは眼鏡を押し上げて、塔のてっぺんより上の暗い空を見上げた。それから、こちらを見た。
# speaker: eg_munir
……この先は、若い人に訳してもらおう。わたしの英語は、品がよすぎるのでね
# speaker: heroine
# emotion: surprised
……え、何？　立ってるものって、塔のことだよね？
* [「塔のことじゃないと思う」 # option: say_it]
    # profile: bold
    # memory: eg_cairo_date_tower_memory
    { romance_result == "negative":
        # speaker: narrator
        彼女は三つ数えるくらいの間、こちらの顔を見ていた。それから目をそらした。耳が、みるみる赤くなっていく。
        # speaker: heroine
        # reaction: heroine,shy,anger
        ……分かった。分かったから、それ以上言わないで。ムニールさんのほうが、まだ品があったよ
    - else:
        # speaker: heroine
        # reaction: heroine,shy,blush
        ……わたしたち、今、その「立ってるもの」のてっぺんにいるの？
        # speaker: heroine
        # emotion: teasing_big
        待って、笑っちゃう。……まさか、下でつぼみの話をしたときから分かってたの？
    }
* [「ずっと咲く前で止まってる、つぼみの話」 # option: bud]
    # profile: playful
    # memory: eg_cairo_date_tower_memory
    # speaker: heroine
    # reaction: heroine,surprised,question
    つぼみ？　……あ
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,exasperated,anger
        ……今の、ムニールさんより品がないよ。わたしが言ったことを使って、うまいこと言わないで
    - else:
        # speaker: narrator
        彼女はしゃがみこんで、手すりの柱に額をつけた。肩が小刻みに揺れている。
        # speaker: heroine
        # reaction: heroine,teasing_big,music
        わたし、下で言っちゃった……！　「咲く前のところで、ずっと止まってるの」って……！
    }
* [「ムニールさん、続きをどうぞ」 # option: pass_back]
    # profile: attentive
    # memory: eg_cairo_date_tower_memory
    # speaker: eg_munir
    逃げたな
    { romance_result == "negative":
        # speaker: narrator
        ムニールは咳ばらいを一つして、その言葉をずばり英語で言った。展望台の反対側で、知らない家族がそろって振り向いた。
        # speaker: heroine
        # reaction: heroine,shy,sweat
        ムニールさん、声が大きい……！　もう。半分は、あなたのせいだからね
    - else:
        # speaker: narrator
        ムニールが彼女の耳もとで、ひと言ささやいた。彼女は両手で口をおさえて、そのまま、こちらを見た。
        # speaker: heroine
        # reaction: heroine,shy,blush
        ……あなたの口から聞かなくて、よかった。聞いてたら、今夜はずっとあなたの顔が見られなかった
    }
-
// ミニゲーム「夜の灯り探し」。照れた彼女が、話を変えるために言い出す。賭けは、負けたほうがあだ名をアラビア語で言うこと。
// 結果の選択肢に関係値は付けない（docs/13 4.4）。おまかせは together。灯りは場所の名前を言わない。
# speaker: narrator
彼女は手すりをつかんで、夜の街のほうへぐっと向き直った。話を変えたいらしく、少し早口になっている。
# speaker: heroine
# emotion: serious
灯り探しをしよう。今すぐ。わたしが言う灯りを、先に指さしたほうが勝ちね。負けたほうは、さっきのあだ名をアラビア語で言うの
# speaker: eg_munir
審判は、わたしがしよう。発音も見てあげるよ
# speaker: heroine
探すのは、川の上を動いてる船の灯り。丘の上の、塔が二本あるモスクの明かり。それから、車が流れていく橋。……この順番ね
# speaker: narrator
# minigame: tower_lights auto together
彼女は手すりから身を乗り出して、目を細めた。
* [灯り：三つとも、こちらが先に見つけた # option: all_you]
    # speaker: eg_munir
    決まりだ。お嬢さん、どうぞ
    # speaker: heroine
    # emotion: serious
    ワクフ・ルーズベルト！
    # speaker: eg_munir
    ……棒を抜いたな
    # speaker: heroine
    # reaction: heroine,teasing_big,music
    最初から入れてないの。わたしが言ったのは「寄進」のほう。ちゃんと、街の人がつけたあだ名だよ
* [灯り：彼女と分けあって見つけた # option: together]
    # speaker: eg_munir
    引き分けだ。二人で、いっしょに言いなさい
    # speaker: narrator
    「せーの」で声を出した。ちょうど強い風が吹いて、格子が笛のように鳴り、二人の声をかき消した。
    # speaker: heroine
    # reaction: heroine,teasing,question
    ……今、棒を入れたでしょ。わたし、聞こえたよ
    # speaker: eg_munir
    わたしには、どちらも入っていないように聞こえたがね。審判は甘いんだ
* [灯り：三つとも、彼女が先に見つけた # option: all_her]
    # speaker: heroine
    # emotion: teasing_big
    はい、どうぞ。大きな声でね
    # speaker: narrator
    こちらがあだ名を言うと、展望台の反対側で、知らない家族がそろって振り向いた。
    # speaker: heroine
    # reaction: heroine,teasing,question
    今の、棒が入ってた？　……入ってたよね？
    # speaker: eg_munir
    発音は、満点だ
-
# speaker: narrator
ムニールは魔法瓶のふたを閉めて、さっきの入場券を、彼女の手のひらにのせた。
# speaker: eg_munir
持っていきなさい。どっちの言葉で読むかは、あなたに任せるよ
# speaker: heroine
# emotion: smile
……「寄進」のほうで読みます。たぶん
# speaker: eg_munir
「たぶん」か。いい翻訳者になれるよ
# speaker: narrator
# leave: eg_munir
ムニールはエレベーターのほうへ歩いていった。塔を下りて、足もとからもう一度見上げると、細い格子の塔が、灯りに照らされて立っていた。
{ cond("stage >= 3"):
    # speaker: heroine
    # emotion: shy_deep
    ……もう、ハスのつぼみには見えなくなっちゃった。でもね、つぼみは咲かないんじゃないよ。まだ咲いてないだけ
    # speaker: heroine
    # emotion: teasing
    ……今の、塔の話だからね
- else:
    # speaker: heroine
    # reaction: heroine,exasperated,sigh
    ……もう、ハスのつぼみには見えないよ。ムニールさんのせいだからね
    # speaker: narrator
    そう言いながら、彼女は入場券を、手帳のいちばん後ろに大事そうにはさんだ。
}
-> END
