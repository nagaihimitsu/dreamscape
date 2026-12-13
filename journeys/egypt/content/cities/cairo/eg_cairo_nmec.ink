INCLUDE modules.ink
-> DONE

// 国立エジプト文明博物館のデート（2026-11-29。2026-11-30 に作り直した：REWRITE_20261130.md 4章）。題「静かな部屋の笑い声」。
// 開くのは大エジプト博物館（本筋）の後（頭の # when:）。あの大広間の像の「本人」に会いに行く、という入り方は前の稿のまま。
// 前の稿は、外のベンチで彼女が携帯で調べて、パスポートの話・空港の儀礼・赤い髪・行進を次々に読み上げていた。並べ立てはやめる。
// 第三者：王のミイラの部屋の番の人、ラアファト（50代。架空）。
//   欲しいもの：部屋を静かに保つこと。それから、一日に何人も聞かれる「パスポートの話」を、もう聞かれないこと。
//   2021年の行進の夜は、博物館の入口にいた（架空の人の、実在の出来事の場での思い出。礼砲21発と、治めた順の車列は sub N2 の事実）。
// 体験と彼女の体：ガラスの箱の前で、気づくと小さくお辞儀をしている（彼女の挨拶）。それから、いちばんありふれた質問をしてしまう（番の人は、答える前に必ず一度息を吐く。数の落ちはタワーと重なるので言わない）。
// 揺れ：「三千年たっても、引っ越しは書類なんだね」を、彼女が部屋の中で小声で言う。静けさを守る係のラアファトが、吹き出してしまう。
//   部屋じゅうに見られたラアファトは、二人を部屋から出す（笑わせた人は外へ）。外で「笑うところじゃなかったかな」（前の稿から残した揺れ）。
//   最後に、休憩に出てきたラアファトが、同僚に言いたいので、さっきのをもう一度正確に言ってくれと頼む。
// 小話（sub N1）：パスポートは出ていない。運ぶのに要った山ほどの書類をフランス語でパスポールと呼んだのが元かもしれない（空港の儀礼・赤い髪は、事実を並べないために使わない）。
// 敬意の一行（「ちゃんと見て、ちゃんと帰る」）を部屋の入口に置き、後の「笑うところじゃなかったかな」がそれを破った揺れになるようにした（2026-11-30 の2回目）。
// 噛み合いの選択は2回：
//   1回目：よく聞かれる質問だと分かって、彼女が小さくなる：〈ぼくも聞きたかった〉〈代わりにラアファトに頭を下げる〉〈黙って隣でガラスの箱を見る〉
//   2回目：外のベンチで「笑うところじゃなかったかな」：〈書類のことなら笑っていい〉〈王さまは怒ってないと思う〉〈もう一回見に戻ろうか〉
// 段階で変わる所：入口の一言（段階3以上は「袖をつかむかも」）、最後の一言。
// 人前の触れ合いは控えめ（物語の設計 0章の5）。ミイラを笑いや小道具にしない（笑うのは書類のことで、王のことではない）。
// 部屋の作り（暗さ・階段など）は確かめていないので書かない。

::: memory eg_cairo_date_nmec_memory
title: パスポールの王
description: 王のミイラの部屋で、静けさの番の人を笑わせてしまった。三千年たっても、引っ越しは書類だった。
:::

=== eg_cairo_date_nmec ===
# scene
# title: 静かな部屋の笑い声
# when: done eg_cairo_main_gem_battle
# hint: 大エジプト博物館を見てから
# person: eg_raafat
# on_done: count dates
# background: eg_bg_cairo_nmec
# speaker: narrator
フスタートの国立エジプト文明博物館。広い展示室のガラスの箱に、壺や小さな像が、ゆったりと並んでいる。
# speaker: heroine
# emotion: smile
# voice: eg_cairo_date_nmec_034
大エジプト博物館の入口で、あの大きな石の王さまを見たでしょ。その王さま本人が、ここにいるんだって
# speaker: heroine
# emotion: serious
# voice: eg_cairo_date_nmec_002
像じゃなくて、本人。……ちょっと、緊張する
{ cond("stage >= 3"):
    # speaker: heroine
    # emotion: teasing
    # voice: eg_cairo_date_nmec_003
    怖くなったら、袖をつかむかも。先に言っておくね
- else:
    # speaker: narrator
    彼女は鞄の持ち手を、両手で握り直した。
}
# speaker: narrator
王のミイラの部屋に入ると、人の声が、ふっと小さくなった。
# speaker: narrator
ガラスの箱が、間をあけて一つずつ並んでいる。中には、布に包まれた、小さく乾いた体。
# speaker: narrator
# term: eg_term_ramesses_ii
名札の一つに、ラムセス2世の名があった。
# speaker: heroine
# emotion: serious
# voice: eg_cairo_date_nmec_004
思ってたより、ずっと小さい。あの見上げるほどの像と、同じ人なんだよね
# speaker: heroine
# voice: eg_cairo_date_nmec_035
見世物みたいに見ちゃ、いけないよね。でも、目をそらすのも、違う気がする
# speaker: heroine
# emotion: serious
# voice: eg_cairo_date_nmec_036
……ちゃんと見て、ちゃんと帰る。それだけにする
# speaker: narrator
# photo: eg_album_c222 # photo_caption: 気づくと、小さくお辞儀
彼女はガラスの前で、気づくと、小さくお辞儀をしていた。
# speaker: heroine
# reaction: heroine,shy,sweat
# voice: eg_cairo_date_nmec_037
……あ。つい
# speaker: eg_raafat
# unnamed
それは、何の挨拶ですか
# speaker: narrator
部屋の隅に立っていた制服の男が、低い声で言った。顔は、少しも笑っていない。
# speaker: heroine
# emotion: worried
# voice: eg_cairo_date_nmec_038
あ、日本の……よその家に上がるときの、挨拶みたいなもので
# speaker: eg_raafat
# unnamed
……そうですか。悪くない
# speaker: narrator
彼女はほっとして、それから、声をいっそう落とした。
# speaker: heroine
# voice: eg_cairo_date_nmec_039
あの、一つだけ。この王さまって、パスポートを持って、飛行機でパリへ行ったんですよね
# speaker: narrator
# photo: eg_album_c223 # photo_caption: 長い、長い息
男は目を閉じた。長い、長い息を吐いた。
# speaker: eg_raafat
# unnamed
……その質問には、答える前に、まず一度、息を吐くことにしています
# speaker: heroine
# reaction: heroine,surprised,sweat
# voice: eg_cairo_date_nmec_040
……いま、吐きましたね
# speaker: eg_raafat
# cutin: name
ラアファトです。この部屋の番をしています。……パスポートは、出ていません
# speaker: eg_raafat
パリへ運ぶのに、書類が山ほど要った。その書類を、フランス語でパスポールと呼んだ。それだけです
# speaker: heroine
# emotion: worried
# voice: eg_cairo_date_nmec_041
……よく、聞かれるんですね
* [「僕も、聞きたかった」と小声で言う # option: first_me_too]
    # profile: playful
    # memory: eg_cairo_date_nmec_memory
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,exasperated,sweat
        # voice: eg_cairo_date_nmec_042
        それ、同じ質問が一つ増えるだけだから……！
        # speaker: eg_raafat
        今のは、聞かなかったことにします
    - else:
        # speaker: narrator
        彼女の肩から、少し力が抜けた。
        # speaker: heroine
        # emotion: smile
        # voice: eg_cairo_date_nmec_043
        じゃあ、聞いたのは二人で一回。……それなら、少しはまし？
        # speaker: eg_raafat
        ……少しは、ましです
    }
    -> joke_child
* [代わりに、ラアファトさんに頭を下げる # option: first_bow]
    # profile: bold
    # memory: eg_cairo_date_nmec_memory
    { romance_result == "negative":
        # speaker: heroine
        # emotion: serious
        # voice: eg_cairo_date_nmec_044
        待って。わたしが聞いたんだから、頭を下げるのは、わたし
        # speaker: narrator
        彼女はこちらの前に半歩出て、もう一度、自分で頭を下げた。ラアファトは、二人の頭を順に見た。
    - else:
        # speaker: narrator
        彼女も慌てて、一緒に頭を下げた。二つ並んだお辞儀に、ラアファトの眉が少し上がった。
        # speaker: eg_raafat
        日本の挨拶が、二つ。……今日は、多い日だ
    }
    -> joke_flat
* [黙って、彼女の隣でガラスの箱を見る # option: first_quiet]
    # profile: attentive
    # memory: eg_cairo_date_nmec_memory
    { romance_result == "negative":
        # speaker: heroine
        # emotion: worried
        # voice: eg_cairo_date_nmec_045
        ……何か言ってよ。一人で恥ずかしいの、つらいんだから
    - else:
        # speaker: narrator
        彼女は小さくうなずいて、こちらと並んだまま、しばらく何も言わずに王の箱の前に立っていた。
        # speaker: narrator
        # emotion: smile
        ラアファトも、もう何も言わなかった。部屋の静けさが、少しも気まずくなかった。
    }
    -> joke_laugh

// 1回目の選択で、王の部屋での冗談の受け方が変わる（me_too → 子どもが笑う／bow → 番の人が真顔で返す／quiet → 番の人が吹き出す）。
// 2回目の選択で、終わり方が変わる（もう一度言ってと頼まれる／外から一礼する／部屋へ戻って、今度は黙って見る）。
= parade
# speaker: eg_raafat
2021年に、王たちはここへ引っ越してきました。夜の大通りを、金色の車で。治めた順に並んで
# speaker: eg_raafat
わたしは、入口にいました。大砲が、二十一発鳴った
# speaker: narrator
ラアファトは、それだけ言うと、また部屋の隅の自分の場所に戻った。
# speaker: narrator
彼女は王の箱の前で、さっきの話を、口の中で転がしているようだった。それから、こちらに顔を寄せて、ささやいた。
# speaker: heroine
# emotion: teasing
# voice: eg_cairo_date_nmec_020
三千年たっても、引っ越しは書類なんだね
->->

= joke_laugh
-> parade ->
# speaker: narrator
# pause: 600
部屋の隅で、ぶふっ、と音がした。
# speaker: narrator
ラアファトだった。口を押さえて、体を二つに折っている。部屋じゅうの人が、いっせいに番の人を見た。
# speaker: eg_raafat
……っ、失礼。……お二人、外へ。笑わせる人は、外へ
-> bench

= joke_flat
-> parade ->
# speaker: narrator
# pause: 600
部屋の隅から、低い声が返ってきた。
# speaker: eg_raafat
書類は、今も増えています。毎年
# speaker: narrator
# photo: eg_album_c228 # photo_caption: 床に落ちた冗談
ラアファトの顔は、少しも笑っていなかった。彼女の冗談は、静かな部屋の床に、そのまま落ちた。
# speaker: heroine
# reaction: heroine,shy,sweat
# voice: eg_cairo_date_nmec_046
……出よっか
-> bench

= joke_child
-> parade ->
# speaker: narrator
# pause: 600
ガラスの箱の向こうで、小さな男の子が、ぷっと吹き出した。聞こえていたらしい。
# speaker: narrator
男の子の母親が肩を抱き、ラアファトが、男の子と彼女を順ににらんだ。
# speaker: eg_raafat
……そこの、二人と一人。外へ
# speaker: narrator
男の子は母親に連れられて反対の出口へ、二人はもう一方の出口へ。すれ違いざま、男の子が小さく親指を立てた。
-> bench

= bench
# speaker: narrator
博物館の外に出ると、光がまぶしかった。並んで、ベンチに腰を下ろす。
# speaker: narrator
彼女はしばらく黙って、行き交う人を見ていた。それから、ぽつりと言った。
# speaker: heroine
# emotion: worried
# voice: eg_cairo_date_nmec_047
ちゃんと見て、ちゃんと帰る、って言ったのに。……笑うところじゃなかったかな
* [「書類のことなら、笑っていいと思う」 # option: second_he_laughed]
    # profile: playful
    { romance_result == "negative":
        # speaker: heroine
        # emotion: worried
        # voice: eg_cairo_date_nmec_048
        書類のこと、だったけど……王さまの前で言うことじゃなかったかも
    - else:
        # speaker: narrator
        # emotion: happy
        彼女は、こらえていた分を吐き出すように笑った。
        # speaker: heroine
        # emotion: happy
        # voice: eg_cairo_date_nmec_049
        そうだよね。笑ったのは、書類の山。王さまじゃない
    }
    -> end_repeat
* [「王さまは、怒ってないと思う」 # option: second_king_fine]
    # profile: attentive
    { romance_result == "negative":
        # speaker: heroine
        # emotion: serious
        # voice: eg_cairo_date_nmec_050
        そうかな。……王さまに聞けないから、分からないよ。それが、ちょっと引っかかる
    - else:
        # speaker: heroine
        # emotion: smile
        # voice: eg_cairo_date_nmec_051
        うん。笑ったのは、書類の山のほう。王さまのことじゃない
        # speaker: heroine
        # voice: eg_cairo_date_nmec_052
        それに、ちゃんとお辞儀はしたし
    }
    -> end_bow
* [「もう一回、見に戻ろうか」 # option: second_go_back]
    # profile: honest
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,exasperated,sweat
        # voice: eg_cairo_date_nmec_053
        戻ったら、また何か言っちゃいそう。……今日は、外からにしよう
        -> end_bow
    - else:
        # speaker: heroine
        # emotion: serious
        # voice: eg_cairo_date_nmec_054
        うん。……ううん、ちょっと待って。戻るなら、ちゃんと真面目な顔を作ってからにする
        # speaker: narrator
        # photo: eg_album_c232 # photo_caption: 真面目な顔は三秒
        彼女は両手で頬を軽く叩いた。真面目な顔は、三秒もたなかった。
    }
    -> end_return

= end_repeat
# speaker: narrator
入口のほうから、制服の男が歩いてきた。ラアファトだった。手に、鍵の束を下げている。
# speaker: eg_raafat
休憩です
# speaker: narrator
ラアファトは二人の前で止まると、少し咳払いをした。
# speaker: eg_raafat
さっきの、書類の。……もう一度、言ってください。正確に。同僚に言いたいので
# speaker: heroine
# reaction: heroine,surprised,question
# voice: eg_cairo_date_nmec_055
え……
# speaker: narrator
彼女はこちらを見て、ラアファトを見て、それから背筋を伸ばした。
# speaker: heroine
# emotion: teasing
# voice: eg_cairo_date_nmec_056
三千年たっても、引っ越しは書類なんですね
# speaker: eg_raafat
……三千年たっても。引っ越しは、書類。……ありがとう
# speaker: narrator
# photo: eg_album_c234 # photo_caption: 入口の手前で、ぶふっ
ラアファトは口の中で二回くり返すと、真面目な顔で建物へ戻っていった。入口の手前で、一度だけ、ぶふっと音がした。
-> last

= end_bow
# speaker: narrator
# photo: eg_album_c235 # photo_caption: 外から一礼
彼女は立ち上がって、博物館の建物のほうへ向き直った。それから、王の部屋のあるあたりに、小さくお辞儀をした。
# speaker: heroine
# emotion: smile
# voice: eg_cairo_date_nmec_057
笑っちゃって、お邪魔しました、の分。……これで、ちゃんと帰れる
-> last

= end_return
# speaker: narrator
二人で入口に戻ると、ラアファトが、腕を組んで立っていた。
# speaker: eg_raafat
笑わせる人は、入れません。……一分なら
# speaker: narrator
王の部屋は、さっきと同じ静けさだった。今度は二人とも、何も言わなかった。彼女はガラスの前で、最初と同じ小さなお辞儀をした。
# speaker: narrator
出口で、ラアファトが小声で言った。
# speaker: eg_raafat
さっきのは、もう同僚に言いました
-> last

= last
# speaker: heroine
# emotion: smile
# voice: eg_cairo_date_nmec_058
大砲で迎えられる引っ越し、いいな。わたしの引っ越しは、段ボールとガムテープだった
{ cond("stage >= 3"):
    # speaker: heroine
    # emotion: shy
    # voice: eg_cairo_date_nmec_059
    ……次に引っ越すときは、大砲はいいから、誰か一人、入口にいてくれたらいいな
}
-> END
