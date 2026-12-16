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

// カイロタワーのデート（2026-12-14 に一から書き直した。前の稿の「回る食堂で知らない人の向かいに座る」「小銭の塔」はやめた）。夜だけ。
// 芯：塔の古いあだ名。アメリカの情報機関の男ルーズベルト（大統領の孫）がナセルに渡した金で建った、という言い伝えから、街の人は「ワクフ・ルーズベルト（ルーズベルトの寄進）」と呼んだ。
//   それを、ワシントンのエジプト大使館の誰かが「ワーキフ・ルーズベルト（ルーズベルトの、立っている……）」と取り違えた（Wikipedia が Cairo Times の記事から伝える。側近が初めからそう呼んだ、という別の伝えもある）。
//   書けば、違いはアリフ（ا）という縦の棒一本。翻訳者だったムニール（架空）が、展望台で入場券の裏に二つの言葉を書いて見せる。言い伝えは「と、言われている」と言い分ける。
// 下ネタは品よく：ムニールは最後の一語を自分で言わず、主人公に訳させる（噛み合い1回目）。彼女は、塔の下で自分が言った「咲く前のところで、ずっと止まってる」を思い出して笑う。
// 小話：設計した人の式の言葉「大ピラミッドより五十メートル高い」、アメリカ側の言い返し（訳さない）、九十年代の「女たちをどきどきさせるから壊せ」。
// ミニゲーム（夜の灯り探し）は、照れた彼女が話を変えるために言い出す。賭けは「負けたほうが、あだ名をアラビア語で言う」。結果で、誰がどちらの読みで言うかが変わる（彼女は棒を抜いて言う）。
// 噛み合い2回目：二人きりの展望台で、彼女が「こっそり大金を渡されて、黙っててと言われたら、何を建てる？」と聞く。彼女の答えは、建てずに旅を続けて絵はがきを送る（意地の張り方）。
// 悪い枝でも、しょんぼりにせず、照れ隠しに言い返す・すねる・からかう（REDESIGN 2-3）。
// 段階3以上：終わりで、つぼみは咲かないのではなく、まだ咲いていないだけ、と彼女が言う。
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
ナイル川の中州から、細い塔が一本、夜空へ伸びていた。
# speaker: narrator
# exhibit: eg_exhibit_cairo_tower_lattice
塔の外の壁は、網の目のような格子でできている。下から見上げると、細長い、閉じたつぼみのような形だった。
# speaker: heroine
# emotion: smile
# term: eg_term_lotus
# exhibit: eg_exhibit_cairo_tower_lattice
この形、ハスのつぼみなんだって。……咲く前のところで、ずっと止まってるの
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
エレベーターを降りると、塔のてっぺんをぐるりと囲む展望台に出た。
# speaker: narrator
風が真横から吹きつけてくる。格子のすきまを抜ける風が、細い笛のような音を立てていた。
# speaker: heroine
# reaction: heroine,surprised_big,sparkle
わ……。街の灯りが、足もとまで広がってる。川のところだけ、黒い帯が一本通ってるみたい
# speaker: narrator
# exhibit: eg_exhibit_cairo_tower_lattice
{heroine_name}は、手すりの案内板に描かれたハスのつぼみの絵と、頭の上の格子を見比べた。
# speaker: narrator
少し先の手すりのそばで、分厚い眼鏡をかけた老紳士が、魔法瓶のふたにお茶をついでいた。
# speaker: narrator
老紳士はこちらに気づくと、ゆっくりした英語で話しかけてきた。
# speaker: eg_munir
# unnamed
ハスのつぼみ、か。……そう呼んでいるのは、観光の案内くらいのものだよ
# speaker: heroine
# reaction: heroine,surprised,question
え？　違うんですか？
# speaker: eg_munir
# unnamed
違わないよ。設計した人は、ハスのつもりで作った。ただ、この街の古い人間は、別の名前で呼んでいた
# speaker: eg_munir
# cutin: name
わたしはムニール。四十年、アラビア語と英語の翻訳をしてきた。言葉や名前の話には、目がなくてね
# speaker: heroine
# emotion: teasing
……その顔、話したくてしかたないって顔ですね
# speaker: eg_munir
分かるかね。では、遠慮なく話そう
// 言い伝え【伝説】。ムニールが「と、言われている」と言い分ける。
# speaker: eg_munir
この塔が建つ少し前のことだ
# speaker: eg_munir
# term: eg_term_nasser
アメリカの情報機関の男が、当時この国を率いていたナセルに、こっそり大金を渡した
# speaker: eg_munir
よその国の独立を手伝うのをやめてくれ、という金だ
# speaker: eg_munir
# term: eg_term_kermit_roosevelt
男の名前は、ルーズベルト。大統領じゃない。大統領の孫だ
# speaker: eg_munir
ナセルは怒って、その金をそっくり国のものにして、この塔を建てた
# speaker: eg_munir
川の向こうにあるアメリカ大使館から、いやでも見える場所にな。……と、言われている
# speaker: heroine
# reaction: heroine,teasing,music
仕返しに、こんなに高い塔を建てちゃったんだ……。意地の張り方が大きすぎる
# speaker: eg_munir
# local_word: eg_cairo_word_waqf
だから街の人は、この塔を「ワクフ・ルーズベルト」と呼んだ
# speaker: eg_munir
ワクフというのは「寄進」のことだ。お金を出して、モスクや水飲み場を建てて、みんなのものにすることだよ
# speaker: eg_munir
「ルーズベルトさんの寄進で建った塔」というわけだ。……皮肉としては上等だろう
# speaker: heroine
# emotion: smile
ふふ。お礼みたいな名前をつけて、ありがとうって言いながら怒ってるんだ
# speaker: eg_munir
ところが、だ
# speaker: narrator
ムニールは胸のポケットから展望台の入場券を出して、その裏に万年筆で、アラビア語の短い言葉を二つ書いた。
# speaker: narrator
アラビア語の字は、右から左へ、曲がった線でつながっていく。
# speaker: eg_munir
# local_word: eg_cairo_word_waqif
こっちが「ワクフ」、寄進だ。そしてこっちが「ワーキフ」。根っこが同じ言葉で、「立っている」という意味になる
# speaker: narrator
二つの言葉は、ほとんど同じ形だった。違うのは、下の言葉の右から二つ目に、縦の棒が一本すっと立っていることだけだ。
# speaker: eg_munir
これはアリフという字だ。まっすぐな縦の棒だね。これが一本入るだけで、「寄進」が「立っている」に変わる
# speaker: eg_munir
ワシントンのエジプト大使館で、誰かがこの棒を一本、足してしまった
# speaker: eg_munir
聞き違えたのか、読み違えたのか、そこまでは知らないがね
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
        彼女は三つ数えるくらいの間、こちらの顔を見ていた。それから、手すりの外の夜に目をそらした。
        # speaker: narrator
        耳が、みるみる赤くなっていく。
        # speaker: heroine
        # reaction: heroine,shy,anger
        ……知ってたよ。いや、今分かった。分かったから、そんなにはっきり訳さないで
        # speaker: heroine
        # emotion: teasing
        ムニールさんのほうが、まだ品があったよ。棒一本ぶんくらい
    - else:
        # speaker: narrator
        彼女は一度まばたきをして、頭の上の天井を見上げた。それから、ゆっくりこちらに向き直った。
        # speaker: heroine
        # reaction: heroine,shy,blush
        ……わたしたち、今、その「立ってるもの」のてっぺんにいるの？
        # speaker: heroine
        # emotion: teasing_big
        待って、笑っちゃう。……いつから分かってたの？　まさか、下でつぼみの話をしたときから？
    }
* [「ずっと咲く前で止まってる、つぼみの話」 # option: bud]
    # profile: playful
    # memory: eg_cairo_date_tower_memory
    # speaker: heroine
    # reaction: heroine,surprised,question
    つぼみ？　……あ
    { romance_result == "negative":
        # speaker: narrator
        彼女の口が、「あ」の形のまま止まった。
        # speaker: heroine
        # reaction: heroine,exasperated,anger
        ……今の、ムニールさんより品がないよ。わたしが言ったことを使って、うまいこと言わないで
    - else:
        # speaker: narrator
        彼女はしゃがみこんで、手すりの柱に額をつけた。肩が小刻みに揺れている。笑いをこらえているらしい。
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
        ムニールは咳ばらいを一つすると、よく通る声で、その言葉をずばり英語で言った。
        # speaker: narrator
        展望台の反対側で、知らない家族が、そろってこちらを振り向いた。
        # speaker: heroine
        # reaction: heroine,shy,sweat
        ムニールさん、声が大きい……！　……もう。あなたがムニールさんに話を戻すからだよ
        # speaker: heroine
        半分は、あなたのせいだからね
    - else:
        # speaker: eg_munir
        では、お嬢さん、耳を貸しなさい
        # speaker: narrator
        ムニールが彼女の耳もとで、ひと言ささやいた。彼女は両手で口をおさえて、そのまま、こちらを見た。
        # speaker: heroine
        # reaction: heroine,shy,blush
        ……あなたの口から聞かなくて、よかった。聞いてたら、今夜はずっとあなたの顔が見られなかった
    }
-
# speaker: eg_munir
アメリカの人たちも、黙ってはいなかった。今度は、この塔にナセルの名前を使ったあだ名をつけて、言い返した
# speaker: eg_munir
……どんなあだ名かは、訳さないでおこう。さっきと同じ、棒の話だ
# speaker: heroine
# reaction: heroine,exasperated,sweat
国どうしで、何を言い合ってるの……
# speaker: eg_munir
それだけじゃない。塔ができたときの式で、設計した人は胸を張って言った
# speaker: eg_munir
高さは百八十七メートル。大ピラミッドより、五十メートル高い、とね
# speaker: heroine
# emotion: teasing
ピラミッドとも、張り合ってたんだ。……この塔、張り合ってばっかりだね
# speaker: eg_munir
九十年代には、「こんな塔はエジプトの女たちをどきどきさせるから、壊してしまえ」と言い出した人たちまでいた
# speaker: eg_munir
……結局、壊されなかったがね。みんな、この塔が好きだったんだ
# speaker: narrator
彼女は頭の上の格子を見上げて、それから、こちらの顔をちらりと見た。
# speaker: heroine
# emotion: teasing
……わたしは、エジプトの女の人じゃないもん。どきどきなんてしないから
# speaker: heroine
# reaction: heroine,shy,sweat
ほんとに、しないからね。……ほっぺたが赤いのは、風が冷たいせいだから
// ミニゲーム「夜の灯り探し」。照れた彼女が、話を変えるために言い出す。賭けは、負けたほうがあだ名をアラビア語で言うこと。
// 結果の選択肢に関係値は付けない（docs/13 4.4）。おまかせは together。ゲームの結果のカードの一言と、すぐ後の台詞を重ねない。
// 灯りは場所の名前を言わない（夜に見えるかを1点ずつ確かめていないので）。
# speaker: narrator
彼女は手すりをつかんで、夜の街のほうへぐっと向き直った。
# speaker: narrator
話を変えたいらしく、少し早口になっている。
# speaker: heroine
# emotion: serious
灯り探しをしよう。今すぐ。わたしが言う灯りを、先に指さしたほうが勝ちね
# speaker: heroine
# emotion: teasing
負けたほうは……さっきのあだ名を、ここでアラビア語で言うの。大きな声でね
# speaker: eg_munir
審判は、わたしがしよう。発音も見てあげるよ
# speaker: heroine
探すのは、川の上をちかちか光りながら動いてる船。丘の上の、塔が二本ある建物の明かり
# speaker: heroine
それから、川をまたいで車が流れていく橋。……この順番ね
# speaker: narrator
# minigame: tower_lights auto together
彼女は手すりから身を乗り出して、目を細めた。
* [灯り：三つとも、こちらが先に見つけた # option: all_you]
    # speaker: narrator
    船も、丘の明かりも、橋も、彼女が言いおわる前に、こちらが指をさした。
    # speaker: eg_munir
    決まりだ。お嬢さん、どうぞ
    # speaker: narrator
    彼女は咳ばらいをして、背すじを伸ばし、夜の街に向かって言った。
    # speaker: heroine
    # emotion: serious
    ワクフ・ルーズベルト！
    # speaker: eg_munir
    ……棒を抜いたな
    # speaker: heroine
    # reaction: heroine,teasing_big,music
    抜いてません。最初から入れてないの。わたしが言ったのは「寄進」のほう。ちゃんと、街の人がつけたあだ名だよ
* [灯り：彼女と分けあって見つけた # option: together]
    # speaker: narrator
    船はこちらが、橋は彼女が先に見つけた。丘の明かりは、二人の指がほとんど同時に、同じ所をさした。
    # speaker: eg_munir
    引き分けだ。二人で、いっしょに言いなさい
    # speaker: narrator
    「せーの」で、二人で声を出した。ちょうど強い風が吹いて、格子が笛のように鳴り、二人の声をかき消した。
    # speaker: heroine
    # reaction: heroine,teasing,question
    ……今、棒を入れたでしょ。わたし、聞こえたよ
    # speaker: eg_munir
    わたしには、どちらも入っていないように聞こえたがね。審判は甘いんだ
* [灯り：三つとも、彼女が先に見つけた # option: all_her]
    # speaker: narrator
    船も、丘の明かりも、橋も、彼女が先に指をさした。最後の橋のときには、もう片手を高く上げていた。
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
ムニールは眼鏡を押し上げて、エレベーターのほうへ歩いていった。
# speaker: narrator
二人きりになった展望台で、彼女は入場券の裏の二つの言葉を、灯りにかざしていた。
# speaker: heroine
# emotion: teasing
ねえ。もし誰かにこっそり大金を渡されて、「黙ってて」って言われたら、何を建てる？
* [「君の名前をつけた塔」 # option: her_tower]
    # profile: bold
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,exasperated,sweat
        重い……！　百八十七メートルぶん、重いよ！
        # speaker: heroine
        # emotion: teasing
        それに、塔はだめ。どんなあだ名をつけられるか、今聞いたばっかりでしょ
    - else:
        # speaker: heroine
        # reaction: heroine,shy,blush
        ……わたしの名前の塔、かあ
        # speaker: heroine
        # emotion: teasing
        いいよ。そのかわり、あだ名をつけられたら、あなたが一人で言い返してね。わたし、下で聞いてるから
    }
* [「お金はもらわない。返す」 # option: give_back]
    # profile: honest
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,exasperated,sigh
        まじめ……！　今、そういう遊びじゃなかったでしょ
        # speaker: heroine
        # emotion: teasing
        ……あなたなら、返すときに手紙もつけそう。「お気持ちだけいただきます」って
    - else:
        # speaker: heroine
        # emotion: smile
        ……うん。そう言うと思った
        # speaker: heroine
        # emotion: teasing
        だから、あなたには誰もお金を渡さないんだよ。渡しても、つまらないもん
    }
* [「ベンチを一つ作って、ワクフにする」 # option: bench]
    # profile: playful
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,surprised,question
        ベンチ一つ？　大金で？　……残りのお金は、どうするの？
        # speaker: heroine
        # emotion: teasing
        ……まあ、いいけど。背もたれに、棒の入ってないほうの「ワクフ」を彫ってね
    - else:
        # speaker: heroine
        # reaction: heroine,teasing_big,music
        ワクフにするんだ！　……誰が座ってもいいベンチ。いいね、それ
        # speaker: heroine
        # emotion: smile
        でも、二人ぶんの幅にしてね。三人座れると、知らない人が来ちゃうから
    }
-
# speaker: heroine
# emotion: teasing
わたしはね、何も建てない。もらったお金で、旅を続けるの
# speaker: heroine
# emotion: teasing
行った先から、お金をくれた人に絵はがきを送るの。「おかげさまで」って
# speaker: heroine
# emotion: teasing_big
毎週送るよ。向こうが「もうやめてください」って言うまで
# speaker: narrator
エレベーターで下りて、塔の足もとから、もう一度見上げた。細い格子の塔が、灯りに照らされて立っていた。
{ cond("stage >= 3"):
    # speaker: heroine
    # emotion: shy
    ……もう、ハスのつぼみには見えなくなっちゃった。ムニールさんのせいだよ
    # speaker: narrator
    彼女は入場券を、手帳のいちばん後ろにはさんだ。
    # speaker: heroine
    # emotion: shy_deep
    でもね、つぼみは咲かないんじゃないよ。まだ咲いてないだけ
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
