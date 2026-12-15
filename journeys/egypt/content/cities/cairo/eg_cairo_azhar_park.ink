INCLUDE modules.ink
-> DONE

// アズハル公園のデート（2026-12-14 に一から書き直した。前の稿の「苗木を植える」「器のかけら」はやめた）。昼だけ（cairo.data.json の出来事の endWindows で18:00までに終わる）。
// 第三者：公園の年配の庭師（架空）。二十八年前、この丘のごみを運び出す工事で働き、ごみの下から城壁が出てくるのを見た。今は生け垣を刈っている。
// 小話：
//   丘は何百年も町のがれきを捨てた所で、深い所で四十メートル。百万立方メートルより多くを運び出して公園にし、2005年に開いた。
//   工事の途中（1998年）で、ごみの下からアイユーブ朝の城壁が、十五メートルの深さ・一・五キロにわたって出てきた。門の一つは中で道が折れている（攻める者に先を見せない）。
//   その門の名は、バルキーヤ門とされるが、本当は「新しい門」だったかもしれない、と学者が言う（八百年あまり前の「新しい門」）。
//   公園のお金は、カイロを造ったファーティマ朝のカリフの子孫、アーガー・ハーン4世の寄付。
//   ハリーリがカリフたちの墓を壊したとき、骨を町の東のごみの丘に捨てた、と伝わる（【伝説】。この丘のどこか、とは誰も確かめていない、と庭師が言い分ける）。
//   ハーン・ハリーリの本筋（第1問が、市場の下はカリフの墓）を終えていれば、彼女がつなげる。
// 体験：庭師が門のように直角に刈った生け垣の角を「向こうから見えないか、試してくれ」と頼まれ、彼女が角に隠れて驚かせる（噛み合い1回目は、驚かされた主人公の受け方）。
//   彼女が「交代」と言い、今度は主人公が角で待つ（噛み合い2回目は、彼女の迎え方）。
// 反転（最後）：庭師が角を門のように刈ったのは、昼寝のため。監督はいつも、向こうの道から来る（相手が勝つ）。
// 悪い枝でも、しょんぼりにせず、言い返す・すねる・からかう（REDESIGN 2-3）。人前の触れ合いは、手を貸すくらいにする。

::: memory eg_cairo_date_azhar_park_memory
title: 曲がり角の門番
description: ごみの丘だった公園で、庭師が門のように刈った生け垣の角に隠れて、二人で驚かせ合った。八百年前の門と同じ使い方をしていたのは、庭師のほうだった。
:::

=== eg_cairo_date_azhar_park ===
# scene
# title: 曲がり角の門番
# when: count cairo_stories >= 1
# hint: 昼、カイロの観光を一つ終えてから
# person: eg_cairo_azhar_gardener
# on_done: count dates
# background: eg_bg_cairo_azhar_park
# speaker: narrator
# term: eg_term_minaret
丘の上の公園は、町の音が一段遠かった。芝生と噴水の向こうに、城塞の丸屋根と、ミナレットの先がいくつも並んでいる。
# speaker: heroine
# reaction: heroine,surprised_big,sparkle
緑だ……。カイロに来てから、こんなに緑を見たの、初めてかも
# speaker: narrator
西の端まで歩くと、芝生がふいに切れた。見下ろすと、ずっと下のほうから、石の壁が立ち上がっている。
# speaker: narrator
丸い塔をいくつも挟んで、丘のふちに沿って、遠くまで続いている。
# speaker: heroine
# reaction: heroine,surprised,question
壁……？　公園の地面より、ずっと下から立ってる。どうして、こんなに低いところに
# speaker: eg_cairo_azhar_gardener
低いんじゃない。こっちが高いんだ
# speaker: narrator
生け垣の陰で、年配の庭師が、大きな刈り込みばさみを動かしていた。
# speaker: narrator
生け垣は、道の曲がり角で、定規を当てたように直角に刈りそろえてある。
# speaker: eg_cairo_azhar_gardener
この丘は、町が何百年も、壊した家やがれきを捨ててきた山だ。深いところで、四十メートル
# speaker: eg_cairo_azhar_gardener
二十八年前、わたしは、それをトラックで運び出していた。毎日、毎日。百万立方メートルより多い、と後で聞いた
# speaker: heroine
# emotion: surprised
じゃあ、この芝生の下は、ぜんぶ……
# speaker: eg_cairo_azhar_gardener
ごみだ。上に、新しい土をかぶせてある
# speaker: eg_cairo_azhar_gardener
ある朝、シャベルが石に当たった。掘っても、掘っても、石だった。……それが、あれだ
# speaker: eg_cairo_azhar_gardener
十五メートル下まで、一キロ半。ごみの中で、ずっと壁のままで立っていた
# speaker: heroine
# emotion: smile
埋まってても、壁のままだったんだ。……がんばり屋さんだね、あの壁
# speaker: eg_cairo_azhar_gardener
八百年あまり、門番をしていた壁だ。がんばり屋でなければ、つとまらん
# speaker: narrator
庭師は、はさみの先で、壁の途中の、ひときわ太い塔の組を指した。
# speaker: eg_cairo_azhar_gardener
あれが門だ。バルキーヤ門、と言われている。……ただ、学者には、本当は「新しい門」と呼ばれていた門だろう、と言う人もいる
# speaker: heroine
# reaction: heroine,teasing_big,music
八百年前の、新しい門……！　いつまで新しいの
# speaker: eg_cairo_azhar_gardener
名前は、建てた日のまま残る。……あの門はな、中で、道が折れている
# speaker: eg_cairo_azhar_gardener
攻めてくる者は、角を曲がるまで、先が見えない。曲がったところで、待っていた者に、上からやられる
# speaker: narrator
庭師は、自分の生け垣の直角の角を、はさみで、こん、と叩いた。
# speaker: eg_cairo_azhar_gardener
それで、だ。この角を、あの門と同じに刈った。向こうの道から歩いてきて、角の内側が見えないか、誰かに試してほしかった
# speaker: heroine
# reaction: heroine,teasing,exclamation
試します！　わたしが待つほう。……あなたは、向こうから歩いてきて。ゆっくりでいいから
# speaker: narrator
彼女はそれだけ言うと、生け垣の角の内側へ、するりと消えた。
# speaker: narrator
言われたとおり、道の向こうまで戻って、ゆっくり歩いてきた。生け垣は肩より高く、角の内側は、本当に何も見えない。
# speaker: narrator
角を曲がった。
# speaker: heroine
# reaction: heroine,teasing_big,exclamation
わっ！
* [「……やられた」と、芝生に倒れてみせる # option: play_dead]
    # profile: playful
    # memory: eg_cairo_date_azhar_park_memory
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,surprised,question
        あ。……そこ、さっき水をまいてたところ
        # speaker: narrator
        背中が、じわりと冷たくなった。彼女は口をおさえて、肩を震わせている。
        # speaker: heroine
        # emotion: teasing
        門番の勝ち。……倒れる場所まで、ちゃんと見てから倒れないと
    - else:
        # speaker: narrator
        彼女は一瞬きょとんとして、それから、声を出して笑った。芝生の上に膝をついて、手を差し出す。
        # speaker: heroine
        # emotion: teasing_big
        はい、捕虜。……門番、一人で勝っちゃった。起きて
    }
* [「心臓、止まるかと思った」 # option: really_scared]
    # profile: honest
    # memory: eg_cairo_date_azhar_park_memory
    { romance_result == "negative":
        # speaker: narrator
        彼女は、こちらの顔を下からのぞきこんだ。
        # speaker: heroine
        # emotion: exasperated
        ほんとに？　顔、ぜんぜん変わってないよ。……驚かせがいがないなあ、もう
    - else:
        # speaker: heroine
        # reaction: heroine,shy,music
        ほんと？　やった。……あ、喜んじゃいけないのか。でも、ちょっとうれしい
        # speaker: heroine
        # emotion: teasing
        八百年前の門番の気持ち、ちょっと分かった
    }
* [「足音で、分かってた」 # option: knew_it]
    # profile: bold
    # memory: eg_cairo_date_azhar_park_memory
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,exasperated,anger
        ……分かってたなら、驚いてよ。そういうのは、礼儀でしょ
        # speaker: narrator
        彼女は生け垣の葉を一枚つまんで、こちらの肩に、ぺたりとのせた。
    - else:
        # speaker: heroine
        # reaction: heroine,teasing,question
        うそ。……ほんとに？　じゃあ、次は足音、消す
        # speaker: narrator
        彼女はその場でつま先立ちになって、芝生の上を二、三歩、音を立てずに歩いてみせた。
    }
-
# speaker: eg_cairo_azhar_gardener
見えなかったか。……よし
# speaker: narrator
庭師は二人の顔ではなく、生け垣の角だけを見て、満足そうにうなずいた。
// 子孫とごみの丘【伝説】。暗くしない：庭師の「失礼します」で閉じる。
# speaker: heroine
# emotion: smile
ねえ、庭師さん。ごみの山を公園にするなんて、誰が考えたんですか
# speaker: eg_cairo_azhar_gardener
お金を出したのは、アーガー・ハーンという人だ。この町を造った、ファーティマ朝のカリフたちの子孫だそうだ
{ cond("done eg_cairo_main_khan_el_khalili_battle"):
    # speaker: heroine
    # reaction: heroine,surprised,exclamation
    カリフたち……！　ハーン・ハリーリの下が、その人たちのお墓だったんです。アドリーさんの娘さんの宿題に、あった
    # speaker: eg_cairo_azhar_gardener
    知っているなら、話が早い。市場に名を残したハリーリは、墓を壊したとき、骨を、町の東のごみの丘に捨てた、と伝わっている
- else:
    # speaker: eg_cairo_azhar_gardener
    カリフたちの墓は、昔、町の真ん中にあった。市場を建てるのに壊されて、骨は、町の東のごみの丘に捨てられた、と伝わっている
}
# speaker: eg_cairo_azhar_gardener
町の東のごみの丘。……つまり、ここだ。この丘のどこに、とは、誰も確かめていないがね
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
じゃあ……ご先祖が捨てられた丘を、何百年もたってから、子孫が、庭にしたの？
# speaker: eg_cairo_azhar_gardener
そういうことになる。だから、わたしは、花壇を掘るときには、ひと言、挨拶をする
# speaker: heroine
# reaction: heroine,teasing,question
挨拶？　なんて言うんですか
# speaker: eg_cairo_azhar_gardener
失礼します、だ。掘るからな
# speaker: heroine
# emotion: teasing_big
……ふふっ。礼儀正しい庭師さん
# speaker: narrator
彼女は芝生の端にしゃがんで、土の上に、そっと手のひらをのせた。
# speaker: heroine
# emotion: smile
失礼しました。……さっき、ここで、ちょっと騒ぎました
# speaker: narrator
立ち上がると、彼女はくるりとこちらを向いた。
# speaker: heroine
# emotion: teasing
じゃあ、交代。今度は、あなたが角で待つ番。わたしが向こうから歩いてくるから。……足音、消してくるからね
# speaker: narrator
彼女は道の向こうへ歩いていった。生け垣の角の内側で待つと、本当に、足音が聞こえない。
# speaker: narrator
葉のすきまから、ゆっくり近づいてくる影だけが、ちらちらと見えた。
* [角で待たずに、こちらから迎えに出る # option: meet_her]
    # profile: bold
    { romance_result == "negative":
        # speaker: narrator
        角を出たところで、つま先立ちの彼女と、正面から鉢合わせた。
        # speaker: heroine
        # reaction: heroine,exasperated,anger
        ずるい！　出てきたら、門の意味がないでしょ。……八百年分の門番に、怒られるよ
    - else:
        # speaker: narrator
        角を出たところで、つま先立ちの彼女と、正面から鉢合わせた。近すぎて、二人とも一歩も動けなかった。
        # speaker: heroine
        # reaction: heroine,shy,blush
        ……それ、隠れてない。迎えに来ただけでしょ
        # speaker: heroine
        # emotion: shy
        ……まあ、いいけど。驚いたのは、ほんとだから
    }
* [門番のふりをして、「通行料」と手を出す # option: toll]
    # profile: playful
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,teasing,anger
        払いません。……わたし、この丘のカリフの、知り合いの、知り合いなので
        # speaker: narrator
        彼女はつんとあごを上げて、差し出した手の横を、すたすたと通りすぎていった。三歩先で、こらえきれずに吹き出した。
    - else:
        # speaker: narrator
        彼女は足を止めて、ポケットを探るふりをした。
        # speaker: narrator
        それから、足もとに落ちていた小さな赤い花を一つ拾って、こちらの手のひらにのせた。
        # speaker: heroine
        # emotion: teasing_big
        はい、通行料。……この丘で、いちばん新しいもの
    }
* [角の向こうから、先に声をかける # option: call_out]
    # profile: attentive
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,exasperated,sigh
        ……もう。それじゃ、隠れた意味がないでしょ。門番、やさしすぎ。クビです
        # speaker: narrator
        クビを言いわたしてから、彼女は、少しだけ笑った。
    - else:
        # speaker: narrator
        彼女の足が止まった。角の向こうから、くすっと笑う声がした。
        # speaker: heroine
        # reaction: heroine,shy,music
        ……声で、驚いた。わっ、より、そっちのほうがずるい
    }
-
// 反転：庭師の角は、昼寝のためだった。
# speaker: narrator
生け垣のほうを振り返ると、庭師の姿がなかった。
# speaker: narrator
角の内側をのぞくと、庭師が芝生の上で、帽子を顔にのせて、あおむけに寝ていた。はさみは、胸の上で組んだ手の中にある。
# speaker: narrator
向こうの道を、帽子をかぶった男が、名簿のような板を持って歩いてきた。
# speaker: narrator
男が角を曲がる、ちょうどそのとき。庭師はもう立ち上がって、何ごともなかったように、ぱちん、ぱちんと、生け垣を刈っていた。
# speaker: narrator
男は庭師にうなずいて、通りすぎていった。
# speaker: heroine
# reaction: heroine,surprised,question
……庭師さん。もしかして、この角って
# speaker: eg_cairo_azhar_gardener
監督は、いつも、あっちから来る
# speaker: heroine
# reaction: heroine,teasing_big,music
八百年前の門と、同じ使い方……！　「試してほしい」って、そういうこと？
# speaker: eg_cairo_azhar_gardener
二人も試したんだ。間違いない。……この角は、よくできている
{ cond("stage >= 3"):
    # speaker: narrator
    丘を下る道にも、曲がり角がいくつもあった。最初の角の手前で、彼女が足を止めた。
    # speaker: heroine
    # emotion: shy
    ……次の角は、二人で曲がろう
    # speaker: heroine
    # emotion: teasing
    そしたら、どっちも驚かなくてすむでしょ。……驚くのも、ちょっと楽しかったけど
- else:
    # speaker: narrator
    丘を下りながら、彼女は、曲がり角が来るたびに、こちらの顔を横目で見た。
    # speaker: heroine
    # emotion: teasing
    ……隠れないよ。今日は、もうしない。……たぶん
}
-> END
