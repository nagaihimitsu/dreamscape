INCLUDE modules.ink
-> DONE

// カイロタワーの場所のファイル。設計：authoring/journeys/egypt/drafts/STORY_DESIGN.md の5章（カイロのデート）。夜だけ。
// 小話は行き先の facts（romance/date_destinations.json の cairo_tower）：突き返された金で建てたと伝えられる塔（伝説。将軍の文書が元の話として、彼女が自分で言い分ける。
// 呼び名をめぐる下品な言葉遊びは使わない）、ハスの花の形と、アフリカでいちばん高かったのは1年だけ（事実）。
// 彼女はエレベーターを待つ間に、携帯で塔の話を読んでいた（調べたことを自分から話す）。
// 噛み合いは2回。1回目：意地で建てた塔をからかう。2回目：「いちばんじゃなくなっても、ずっと立ってる」。
// 段階3以上なら、終わりに彼女から「次は、わたしが行き先を決めてもいい？」。

=== eg_cairo_date_tower ===
# scene: date
# title: 突き返された塔
# when: episodes cairo >= 1
# when: time night
# hint: 夜、カイロの観光を一つ終えてから
# background: eg_bg_cairo_tower
# speaker: narrator
川の中州から、細い塔が一本、夜空へ伸びていた。
# speaker: narrator
近づくと、外の壁は網の目のような格子でできている。見上げると、籠を細長く編んだみたいだった。
# speaker: narrator
エレベーターを待つあいだ、{heroine_name}はずっと携帯で何かを読んでいた。
{
- relationship_tone == "reserved" || relationship_tone == "strained":
    # speaker: heroine
    あの、知ってました？　この塔、突き返したお金で建てた、って話があるんです
- else:
    # speaker: heroine
    # emotion: teasing
    ねえ、この塔、突き返したお金で建てたんだって。……って話があるの
}
# speaker: heroine
昔、アメリカが、エジプトのナセル大統領に、こっそり大金を渡したんだって。よその国の独立を手伝うのを、やめさせるために
# speaker: heroine
ナセルは怒って、そのお金で、川の向こうのアメリカの大使館から見える所に、この塔を建てた
# speaker: heroine
# emotion: serious
……って、伝えられてるの。エジプトの将軍が出した文書が、元なんだって
# speaker: heroine
だから、ほんとかどうかは、分からない
# speaker: narrator
エレベーターの扉が開いた。上っていくあいだ、彼女は階の数字を目で追っていた。
# speaker: narrator
展望台に出ると、風が吹きつけた。手すりの向こうに、黒い川と、街の灯りがどこまでも広がっている。
# speaker: heroine
# reaction: heroine,surprised_big,sparkle
わ……。川だけ、暗い。灯りの中に、黒い道が一本通ってるみたい
# speaker: narrator
しばらく黙って見下ろしてから、彼女は手すりに肘をついて、こちらを見た。
# speaker: heroine
# emotion: teasing
でもさ。お金を突き返して、わざわざ相手から見える所に塔を建てるって、意地っぱりすぎない？
* [「かっこいいと思う」 # option: first_cool]
    # profile: honest
    # memory: eg_cairo_date_tower_memory
    { romance_result == "negative":
        # speaker: heroine
        かっこいい、かなあ。意地で塔を建てるって、ずいぶんお金のかかる意地だよ
        # speaker: heroine
        でも、黙ってもらっておくよりは、いいのかも
    - else:
        # speaker: heroine
        # emotion: smile
        うん。わたしも、ちょっとそう思った。黙ってもらっておくより、ずっといい
        # speaker: heroine
        ほんとの話かどうかは、分からないけどね
    }
* [「もらっておけば、よかったのに」 # option: first_keep]
    # profile: playful
    # memory: eg_cairo_date_tower_memory
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,exasperated,sigh
        えー、夢がない。……今の、ちょっとがっかり
    - else:
        # speaker: heroine
        # reaction: heroine,teasing_big,music
        言うと思った。……でも、もらってたら、この景色はなかったんだよ
    }
* [「意地っぱりなところ、君に似てる」 # option: first_like_you]
    # profile: provocative
    # memory: eg_cairo_date_tower_memory
    { romance_result == "negative":
        # speaker: heroine
        # emotion: worried
        意地っぱり……。わたし、そう見えてる？
        # speaker: heroine
        ……ちょっと、考えとく
    - else:
        # speaker: heroine
        # reaction: heroine,surprised,question
        え、わたし？　どこが？
        # speaker: heroine
        # emotion: teasing
        ……認めないところが似てる、って言いたいんでしょ。分かってるもん
    }
-
# speaker: narrator
彼女は、足もとの格子を指さした。下から見上げた、あの網の目だ。
# speaker: heroine
この網の形、ハスの花をかたどってるんだって。昔のエジプトの、大事な花
# speaker: heroine
それでね、できたときは、アフリカでいちばん高かったの。……一年だけ
# speaker: heroine
次の年には、南アフリカの塔に抜かれちゃった。エジプトでいちばん、のほうは、三十七年続いたんだけど
# speaker: narrator
下の階のどこかで、食堂がゆっくり回っているらしい。窓の灯りが、少しずつ位置を変えていく。
# speaker: heroine
# emotion: serious
いちばんじゃなくなっても、ずっと立ってるんだね
* [「いちばんじゃなくても、いいと思う」 # option: second_enough]
    # profile: attentive
    { romance_result == "negative":
        # speaker: heroine
        それは、いちばんになったことがある人の言い方だよ
        # speaker: heroine
        ……ごめん。今の、ちょっと意地悪だった
    - else:
        # speaker: heroine
        # emotion: smile
        うん。……わたしも、そう思えたらいいな。いちばんじゃない日のほうが、ずっと多いから
    }
* [「一年でも、いちばんになってみたい」 # option: second_one_year]
    # profile: bold
    { romance_result == "negative":
        # speaker: heroine
        一年だけでいいの？　欲がないのか、あるのか、分からないね
    - else:
        # speaker: heroine
        # reaction: heroine,teasing,music
        ふふ、言うね。……一年、何のいちばん？　聞かせて
    }
* [「君は、何のいちばんになりたい？」 # option: second_ask_her]
    # profile: honest
    { romance_result == "negative":
        # speaker: heroine
        # emotion: worried
        急に言われても……。そういうの、すぐに答えられないんだ、わたし
    - else:
        # speaker: narrator
        彼女は、すぐには答えなかった。川の暗いところを、しばらく見ていた。
        # speaker: heroine
        ……まだ、分からない。でも、聞いてくれて、うれしい。考えてみる
    }
-
{ cond("stage >= 3"):
    # speaker: narrator
    帰りのエレベーターの前で、彼女がこちらの袖を軽く引いた。
    # speaker: heroine
    # emotion: shy
    ねえ。次は、わたしが行き先を決めてもいい？
    # speaker: heroine
    # emotion: teasing
    実は、もう決めてある。まだ、内緒だけど
- else:
    # speaker: narrator
    帰りのエレベーターは、上りより速く感じた。
    # speaker: heroine
    高い所から降りるときって、ちょっとさびしいね。……また、上ろうね
}
-> END
