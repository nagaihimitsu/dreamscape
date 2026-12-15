INCLUDE modules.ink
-> DONE

::: memory eg_cairo_date_tower_memory
title: 縦の棒一本
description: カイロタワーの展望台で、翻訳者だったムニールに、塔の古いあだ名を教わった夜。「寄進」と「立っている」の違いは、アリフという縦の棒一本だった。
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
川の中州から、細い塔が一本、夜空へ伸びていた。
# speaker: narrator
外の壁は網の目の格子で、下から見上げると、すらりと細長い、閉じたつぼみの形をしている。
# speaker: heroine
# emotion: smile
ハスのつぼみなんだって、この形。……咲く前のところで、ずっと止まってるの
{
- relationship_tone == "reserved" || relationship_tone == "strained":
    # speaker: heroine
    上まで、行ってみませんか。……夜の街を、上から見てみたくて
- else:
    # speaker: heroine
    # emotion: teasing
    上、行こう。つぼみのてっぺんから、街を見るの
}
# speaker: narrator
エレベーターを降りると、塔のてっぺんをぐるりと囲む展望台に出た。
# speaker: narrator
風が真横から吹きつけて、格子のすきまで、細い笛のような音を立てている。
# speaker: heroine
# reaction: heroine,surprised_big,sparkle
わ……。灯りが、足もとまで来てる。川のところだけ、黒い帯が一本、ぬけてるみたい
# speaker: narrator
{heroine_name}が、手すりの案内板のハスのつぼみの絵と、頭の上の格子を見比べた。
# speaker: narrator
手すりの先で、分厚い眼鏡の老紳士が一人、魔法瓶のふたにお茶をついでいた。こちらを見て、ゆっくりした英語で言う。
# speaker: eg_munir
# unnamed
ハス、か。……そう呼ぶのは、観光の案内くらいだよ
# speaker: heroine
# reaction: heroine,surprised,question
え？　違うんですか？
# speaker: eg_munir
# unnamed
違わない。設計した人は、そのつもりだった。ただ、この街の古い人間は、別の名前で呼んだ
# speaker: eg_munir
# cutin: name
ムニールだ。四十年、アラビア語と英語の翻訳をしてきた。名前の話には、目がなくてね
# speaker: heroine
# emotion: teasing
……その顔、話したくてしかたない人の顔ですね
# speaker: eg_munir
分かるかね。では、遠慮なく
// 言い伝え【伝説】。ムニールが「と、言われている」と言い分ける。
# speaker: eg_munir
これが建つ少し前。アメリカの情報機関の男が、この国を率いていたナセルに、こっそり大金を渡した
# speaker: eg_munir
よその国の独立を手伝うのをやめてくれ、という金だ
# speaker: eg_munir
男の名前は、ルーズベルト。大統領じゃない。大統領の孫だ
# speaker: eg_munir
ナセルは怒って、その金をそっくり国に回して、これを建てた
# speaker: eg_munir
川の向こうのアメリカの大使館から、いやでも見える所に。……と、言われている
# speaker: heroine
# reaction: heroine,teasing,music
仕返しで、こんなに高い塔……。意地の張り方が、大きい
# speaker: eg_munir
# local_word: eg_cairo_word_waqf
だから街の人は、この塔を「ワクフ・ルーズベルト」と呼んだ
# speaker: eg_munir
ワクフは、寄進。お金を出して、モスクや泉を、みんなのものにすることだ
# speaker: eg_munir
ルーズベルトさんの寄進で建った塔。……皮肉としては、上等だろう
# speaker: heroine
# emotion: smile
ふふ。お礼の名前をつけて、ありがとうって言いながら、怒ってるんだ
# speaker: eg_munir
ところが、だ
# speaker: narrator
ムニールは胸のポケットから展望台の入場券を出して、その裏に、万年筆で短い言葉を二つ書いた。
# speaker: narrator
右から左へ、曲がった線がつながっていく。
# speaker: eg_munir
こっちが、ワクフ。寄進。……こっちは、ワーキフ。同じ根から出た言葉で、「立っている」という意味だ
# speaker: narrator
二つの言葉は、ほとんど同じだった。違うのは、下の言葉の右から二つ目に、縦の棒が一本、すっと立っていることだけ。
# speaker: eg_munir
アリフという字だ。まっすぐな、縦の棒。これが一本入ると、寄進が、立っているに変わる
# speaker: eg_munir
ワシントンのエジプト大使館で、誰かが、この棒を一本、足してしまった。聞き違えたのか、読み違えたのか、そこまでは知らない
# speaker: heroine
# reaction: heroine,surprised,question
棒を足すと……「ルーズベルトの、立っている」？　立っている、何ですか？
# speaker: narrator
ムニールは眼鏡を押し上げて、塔のてっぺんの、さらに上の暗い空を見上げた。それから、こちらを見た。
# speaker: eg_munir
……この先は、若いのに訳してもらおう。わたしの英語は、品がよすぎる
# speaker: heroine
# emotion: surprised
……え、何？　立ってるものって、塔のこと、だよね？
* [「塔のことじゃない、と思う」 # option: say_it]
    # profile: bold
    # memory: eg_cairo_date_tower_memory
    { romance_result == "negative":
        # speaker: narrator
        彼女は三つ数えるくらい、こちらの顔を見ていた。それから、手すりの外の夜を見た。耳が、みるみる赤くなる。
        # speaker: heroine
        # reaction: heroine,shy,anger
        ……知ってた。今、分かった。分かったから、そんなに、きっぱり訳さないで
        # speaker: heroine
        # emotion: teasing
        ムニールさんのほうが、まだ品があった。棒一本ぶん
    - else:
        # speaker: narrator
        彼女は一度まばたきをして、頭の上の天井を見上げた。それから、ゆっくりこちらに向き直った。
        # speaker: heroine
        # reaction: heroine,shy,blush
        ……わたしたち、今、それの、てっぺんにいるの？
        # speaker: heroine
        # emotion: teasing_big
        待って。笑っちゃう。……そっちは、いつから分かってたの？　まさか、下で、つぼみの話をしたときから？
    }
* [「つぼみが、咲かない話」 # option: bud]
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
        ……今の、ムニールさんより品がないよ。わたしの言ったことで、うまいこと言わないで
    - else:
        # speaker: narrator
        彼女はしゃがみこんで、手すりの柱に額をつけた。肩が、小刻みに揺れている。
        # speaker: heroine
        # reaction: heroine,teasing_big,music
        わたし、下で、言っちゃった……！　「咲く前のところで、ずっと止まってるの」って……！
    }
* [「ムニールさん、続きをどうぞ」 # option: pass_back]
    # profile: attentive
    # memory: eg_cairo_date_tower_memory
    # speaker: eg_munir
    逃げたな
    { romance_result == "negative":
        # speaker: narrator
        ムニールは咳ばらいを一つして、よく通る声で、正確な英語の一語を言った。
        # speaker: narrator
        手すりの反対側で、知らない家族が、そろってこちらを振り向いた。
        # speaker: heroine
        # reaction: heroine,shy,sweat
        ムニールさん、声……！　……もう。あなたが渡すからだよ。半分は、あなたのせいだからね
    - else:
        # speaker: eg_munir
        では、お嬢さん、耳を
        # speaker: narrator
        ムニールが彼女の耳もとで、ひと言ささやいた。彼女は両手で口をおさえて、そのまま、こちらを見た。
        # speaker: heroine
        # reaction: heroine,shy,blush
        ……あなたの口から聞かなくて、よかった。聞いてたら、今夜、ずっと顔が見られなかった
    }
-
# speaker: eg_munir
アメリカの人たちも、黙っていなかった。この塔に、ナセルの名前をつけて、言い返した
# speaker: eg_munir
……どんな名前かは、訳さない。棒の向きは、同じだ
# speaker: heroine
# reaction: heroine,exasperated,sweat
国どうしで、何を言い合ってるの……
# speaker: eg_munir
それだけじゃない。できたときの式で、設計した人は胸を張った。高さ百八十七メートル。大ピラミッドより、五十メートル高い、と
# speaker: heroine
# emotion: teasing
ピラミッドとも、張り合ってたんだ。……この塔、張り合ってばっかり
# speaker: eg_munir
九十年代には、こんな塔はエジプトの女たちをどきどきさせるから壊してしまえ、と言い出した人たちまでいた
# speaker: eg_munir
……壊されなかったがね。みんな、この塔が好きだった
# speaker: narrator
彼女は頭の上の格子を見上げて、それから、こちらの顔をちらりと見た。
# speaker: heroine
# emotion: teasing
……わたしは、エジプトの女の人じゃないから。どきどきしないから
# speaker: heroine
# reaction: heroine,shy,sweat
しないからね。……風が冷たいだけ
// ミニゲーム「夜の灯り探し」。照れた彼女が、話を変えるために言い出す。賭けは、負けたほうがあだ名をアラビア語で言うこと。
// 結果の選択肢に関係値は付けない（docs/13 4.4）。おまかせは together。ゲームの結果のカードの一言と、すぐ後の台詞を重ねない。
// 灯りは場所の名前を言わない（夜に見えるかを1点ずつ確かめていないので）。
# speaker: narrator
彼女は手すりをつかんで、ぐっと夜の街のほうへ向き直った。話を変えたいときの、少し速い口ぶりで言う。
# speaker: heroine
# emotion: serious
灯り探し、しよう。今すぐ。わたしが言う灯りを、先に指さしたほうが勝ち
# speaker: heroine
# emotion: teasing
負けたほうは……さっきのあだ名を、アラビア語で、ここで言う。大きな声で
# speaker: eg_munir
審判は、わたしがしよう。発音も、見てあげる
# speaker: heroine
川の上で、動きながら、ちかちかしてる船。丘の上の、塔が二本ある明かり。川をまたいで、車が流れていく橋。……この順ね
# speaker: narrator
# minigame: tower_lights auto together
彼女は手すりから身を乗り出して、目を細めた。
* [灯り：三つとも、こちらが先に見つけた # option: all_you]
    # speaker: narrator
    船も、丘の明かりも、橋も、彼女が言いおわる前に指をさした。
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
    抜いてません。最初から、入れてないの。わたしが言ったのは、寄進のほう。ちゃんと、あだ名だよ
* [灯り：彼女と分けあって見つけた # option: together]
    # speaker: narrator
    船はこちらが、橋は彼女が。丘の明かりは、二人の指がほとんど同時に、同じ所をさした。
    # speaker: eg_munir
    引き分けだ。二人で、いっしょに言いなさい
    # speaker: narrator
    せーの、で声を出した。ちょうど強い風が来て、格子が笛のように鳴り、二人の声をさらっていった。
    # speaker: heroine
    # reaction: heroine,teasing,question
    ……今、棒、入れたでしょ。わたし、聞こえたよ
    # speaker: eg_munir
    わたしには、どちらも入っていないように聞こえた。審判は、甘いんだ
* [灯り：三つとも、彼女が先に見つけた # option: all_her]
    # speaker: narrator
    船も、丘の明かりも、橋も、彼女が先に指をさした。最後の橋のときには、もう片手を高く上げていた。
    # speaker: heroine
    # emotion: teasing_big
    はい。どうぞ。大きな声で
    # speaker: narrator
    こちらが言うと、手すりの反対側で、知らない家族が、そろって振り向いた。
    # speaker: heroine
    # reaction: heroine,teasing,question
    今の、棒、入ってた？　……入ってたよね？
    # speaker: eg_munir
    発音は、満点だ
-
# speaker: narrator
ムニールは魔法瓶のふたを閉めて、さっきの入場券を、彼女の手のひらにのせた。
# speaker: eg_munir
持っていきなさい。どっちで読むかは、あなたに任せる
# speaker: heroine
# emotion: smile
……寄進のほうで、読みます。たぶん
# speaker: eg_munir
たぶん、か。いい翻訳者になれる
# speaker: narrator
# leave: eg_munir
ムニールは眼鏡を押し上げて、エレベーターのほうへ歩いていった。
# speaker: narrator
二人きりになった展望台で、彼女は入場券の裏の二つの言葉を、灯りにかざしていた。
# speaker: heroine
# emotion: teasing
ねえ。もし誰かに、こっそり大金を渡されて、「黙ってて」って言われたら、何を建てる？
* [「君の名前の塔」 # option: her_tower]
    # profile: bold
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,exasperated,sweat
        重い……！　百八十七メートル、重い！
        # speaker: heroine
        # emotion: teasing
        それに、塔はだめ。どんなあだ名をつけられるか、今、聞いたばっかりでしょ
    - else:
        # speaker: heroine
        # reaction: heroine,shy,blush
        ……わたしの名前の、塔
        # speaker: heroine
        # emotion: teasing
        いいよ。そのかわり、あだ名をつけられたら、あなたが一人で言い返してね。わたし、下で聞いてるから
    }
* [「もらわない。返す」 # option: give_back]
    # profile: honest
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,exasperated,sigh
        まじめ……！　今、そういう遊びじゃなかったでしょ
        # speaker: heroine
        # emotion: teasing
        ……返すとき、手紙もつけそう。「お気持ちだけ、いただきます」って
    - else:
        # speaker: heroine
        # emotion: smile
        ……うん。そう言うと思った
        # speaker: heroine
        # emotion: teasing
        だから、あなたには誰も渡さないんだよ。渡しても、つまらないもん
    }
* [「ベンチを一つ。ワクフで」 # option: bench]
    # profile: playful
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,surprised,question
        ベンチ一つ？　大金で？　……残りのお金、どうするの
        # speaker: heroine
        # emotion: teasing
        ……まあ、いいけど。背もたれに、名前を彫ってね。棒の入ってないほうの字で
    - else:
        # speaker: heroine
        # reaction: heroine,teasing_big,music
        ワクフで！　……誰が座ってもいいベンチ。いいね、それ
        # speaker: heroine
        # emotion: smile
        でも、二人ぶんの幅にしてね。三人座れると、知らない人が来ちゃうから
    }
-
# speaker: heroine
# emotion: teasing
わたしはね、建てない。もらったお金で、旅を続ける。行った先から、絵はがきを送るの。「おかげさまで」って
# speaker: heroine
# emotion: teasing_big
毎週、送る。向こうが、もうやめてくださいって言うまで
# speaker: narrator
エレベーターで下りて、塔の足もとから、もう一度見上げた。細い格子の塔が、灯りの中に立っていた。
{ cond("stage >= 3"):
    # speaker: heroine
    # emotion: shy
    ……もう、ハスには見えなくなっちゃった。ムニールさんのせい
    # speaker: narrator
    彼女は入場券を、手帳のいちばん後ろにはさんだ。
    # speaker: heroine
    # emotion: shy_deep
    でもね、つぼみって、咲かないんじゃないよ。まだ、咲いてないだけ
    # speaker: heroine
    # emotion: teasing
    ……今の、塔の話だからね
- else:
    # speaker: heroine
    # reaction: heroine,exasperated,sigh
    ……もう、ハスには見えない。ムニールさんのせいだからね
    # speaker: narrator
    そう言いながら、彼女は入場券を、手帳のいちばん後ろに、大事そうにはさんだ。
}
-> END
