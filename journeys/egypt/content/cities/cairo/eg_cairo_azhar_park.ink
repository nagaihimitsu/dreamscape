INCLUDE modules.ink
-> DONE

// アズハル公園のデート。昼だけ（cairo.data.json の出来事の endWindows で18:00までに終わる）。
// 庭師（架空）が、ごみの丘の下から出た城壁と、中で道が直角に折れる門の話をし、その門をまねて刈った生け垣の角を「試してくれ」と頼む。
// 二人で角に隠れて驚かせ合い（噛み合い2回）、最後に、庭師の角は監督から隠れて昼寝するためだったと分かる。

::: memory eg_cairo_date_azhar_park_memory
title: 曲がり角の門番
description: ごみの丘だった公園で、庭師が門のように直角に刈った生け垣の角に隠れて、二人で驚かせ合った。でも、八百年前の門と同じ使い方をしていたのは、庭師のほうだった。
:::

=== eg_cairo_date_azhar_park ===
# scene
# title: 曲がり角の門番
# when: count cairo_stories >= 1
# hint: 昼に、カイロの観光を一つ終えてから
# person: eg_cairo_azhar_gardener
# on_done: count dates
# background: eg_bg_cairo_azhar_park
# speaker: narrator
丘の上の公園に来ると、町の音が少し遠くなった。芝生と噴水の向こうに、古い町の丸屋根と塔が並んでいる。
# speaker: heroine
# reaction: heroine,surprised_big,sparkle
緑がいっぱい……。カイロに来てから、こんなにたくさんの緑を見たの、初めてかも
# speaker: narrator
公園の端まで歩くと、芝生がふいに途切れた。ずっと下のほうから、古い石の壁が立ち上がっている。
# speaker: heroine
# reaction: heroine,surprised,question
壁が、公園の地面よりずっと下から立ってる。どうしてあんなに低いところにあるんだろう
# speaker: eg_cairo_azhar_gardener
低いんじゃない。こっちが高いんだ
# speaker: narrator
生け垣の陰で、年配の庭師が大きな刈り込みばさみを動かしていた。
# speaker: eg_cairo_azhar_gardener
この丘は、町の人間が何百年もごみを捨ててきた山だ。わたしは若いころ、それをトラックで運び出す仕事をしていた
# speaker: eg_cairo_azhar_gardener
ある朝、シャベルが石に当たった。掘っても掘っても石だった。……それが、あの壁だ。八百年前の町の城壁が、ごみの下に埋まっていたんだ
# speaker: heroine
# emotion: smile
埋まってても、ちゃんと壁のまま立ってたんだ。がんばり屋さんだね、あの壁
# speaker: eg_cairo_azhar_gardener
八百年、町の門番をしてきた壁だ。がんばり屋でなければ、つとまらん
# speaker: eg_cairo_azhar_gardener
あそこの太い塔の間が門だ。あの門は、中で道が直角に折れている
# speaker: eg_cairo_azhar_gardener
攻めてくる者は、角を曲がるまで先が見えない。曲がったところで、待っていた兵にやられる
# speaker: narrator
庭師は、すぐそばの生け垣の角を、はさみでこんと叩いた。定規を当てたように、直角に刈りそろえてある。
# speaker: eg_cairo_azhar_gardener
それでだ。この角を、あの門と同じように刈ってみた。向こうから歩いてきて、角の内側が見えないかどうか、誰かに試してほしい
# speaker: heroine
# reaction: heroine,teasing,exclamation
試します！　わたしが角で待つ番ね。あなたは、向こうからゆっくり歩いてきて
# speaker: narrator
彼女は生け垣の角の内側へ、するりと消えた。生け垣は肩より高く、歩いてきても、角の向こうは本当に何も見えない。
# speaker: narrator
角を曲がった。
# speaker: heroine
# reaction: heroine,teasing_big,exclamation
わっ！
* [「やられた……」と言って、芝生に倒れてみせる # option: play_dead]
    # profile: playful
    # memory: eg_cairo_date_azhar_park_memory
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,surprised,question
        あ……そこ、さっき水をまいてたところだよ
        # speaker: narrator
        背中が、じわりと冷たくなった。彼女は口をおさえて、肩を震わせて笑っている。
        # speaker: heroine
        # emotion: teasing
        門番の勝ちだね。倒れるときは、倒れる場所をちゃんと見てからにしないと
    - else:
        # speaker: narrator
        彼女は声を出して笑い、芝生に膝をついて手を差し出した。
        # speaker: heroine
        # emotion: teasing_big
        はい、あなたは捕虜です。ほら、起きて
    }
* [「心臓、止まるかと思った」 # option: really_scared]
    # profile: honest
    # memory: eg_cairo_date_azhar_park_memory
    { romance_result == "negative":
        # speaker: heroine
        # emotion: exasperated
        ほんとに？　顔はぜんぜん変わってないよ。……驚かせがいがないなあ、もう
    - else:
        # speaker: heroine
        # reaction: heroine,shy,music
        ほんと？　やった。……あ、喜んじゃいけないのか。でも、ちょっとうれしい
        # speaker: heroine
        # emotion: teasing
        八百年前の門番の気持ちが、ちょっと分かったかも
    }
* [「足音で分かってた」 # option: knew_it]
    # profile: bold
    # memory: eg_cairo_date_azhar_park_memory
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,exasperated,anger
        分かってたなら、驚いてよ。そういうのは礼儀でしょ
        # speaker: narrator
        彼女は生け垣の葉を一枚つまんで、こちらの肩に、ぺたりとのせた。
    - else:
        # speaker: heroine
        # reaction: heroine,teasing,question
        うそ、ほんとに？　じゃあ次は、足音を消して歩く
        # speaker: narrator
        彼女はその場でつま先立ちになって、芝生の上を二、三歩、音を立てずに歩いてみせた。
    }
-
# speaker: eg_cairo_azhar_gardener
角の内側は、見えなかったんだな。……よし
# speaker: narrator
庭師は二人の顔ではなく、生け垣の角だけを見て、満足そうにうなずいた。
# speaker: heroine
# emotion: teasing
じゃあ、交代。今度は、あなたが角で待つ番ね。……足音、ちゃんと消してくるから
# speaker: narrator
角の内側で待っていると、本当に足音が聞こえない。葉のすきまから、近づいてくる影だけがちらちら見えた。
* [角で待たずに、こちらから迎えに出る # option: meet_her]
    # profile: bold
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,exasperated,anger
        ずるい！　出てきちゃったら、門の意味がないでしょ。……八百年前の門番に怒られるよ
    - else:
        # speaker: narrator
        角を出たところで、つま先立ちの彼女と正面から鉢合わせた。近すぎて、二人とも動けなかった。
        # speaker: heroine
        # reaction: heroine,shy,blush
        ……それ、隠れてないよ。迎えに来ちゃっただけでしょ。……驚いたのは、ほんとだけど
    }
* [門番のふりをして、「通行料」と手を出す # option: toll]
    # profile: playful
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,teasing,anger
        払いません。門番さんの顔パスです
        # speaker: narrator
        彼女はつんとあごを上げて通りすぎ、三歩先で、こらえきれずに吹き出した。
    - else:
        # speaker: narrator
        彼女は足もとの小さな赤い花を一つ拾って、こちらの手のひらにのせた。
        # speaker: heroine
        # emotion: teasing_big
        はい、通行料。この丘でいちばん新しいもの。八百年前の門より、ずっと新しいよ
    }
* [角の向こうから、先に声をかける # option: call_out]
    # profile: attentive
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,exasperated,sigh
        もう。それじゃ、隠れた意味がないでしょ。やさしすぎる門番は、クビです
    - else:
        # speaker: narrator
        彼女の足が止まった。角の向こうから、くすっと笑う声がした。
        # speaker: heroine
        # reaction: heroine,shy,music
        ……声をかけられて、驚いちゃった。「わっ」より、そっちのほうがずるいよ
    }
-
// 落ち：庭師の角は、昼寝のためだった。
# speaker: narrator
振り返ると、庭師の姿がない。角の内側をのぞくと、庭師は芝生にあおむけになり、帽子を顔にのせて寝ていた。
# speaker: narrator
そこへ、向こうの道から、名簿をはさんだ板を持った男が歩いてきた。
# speaker: narrator
男が角を曲がったときには、庭師はもう立ち上がって、何ごともなかったように生け垣を刈っていた。
# speaker: heroine
# reaction: heroine,surprised,question
庭師さん……。もしかして、この角って
# speaker: eg_cairo_azhar_gardener
監督は、いつもあっちの道から来るんだ
# speaker: heroine
# reaction: heroine,teasing_big,music
八百年前の門と、同じ使い方……！　「試してほしい」って、そういうことだったの？
# speaker: eg_cairo_azhar_gardener
二人で試して、見えなかったんだ。間違いない。……この角は、よくできている
{ cond("stage >= 3"):
    # speaker: narrator
    丘を下る道にも、曲がり角がいくつもあった。最初の角の手前で、彼女が足を止めた。
    # speaker: heroine
    # emotion: shy
    ……次の角は、二人いっしょに曲がろう
    # speaker: heroine
    # emotion: teasing
    そしたら、どっちも驚かなくてすむでしょ。……驚くのも、ちょっと楽しかったけど
- else:
    # speaker: narrator
    丘を下りながら、彼女は曲がり角が来るたびに、こちらの顔を横目で見た。
    # speaker: heroine
    # emotion: teasing
    ……もう隠れないよ。今日は、もうしない。……たぶん
}
-> END
