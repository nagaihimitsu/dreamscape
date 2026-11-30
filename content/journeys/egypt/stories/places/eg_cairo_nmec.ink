INCLUDE modules.ink
-> DONE

// 国立エジプト文明博物館のデート（単位3「博物館」。物語の設計 5章「パスポートのないミイラ」）。
// 開くのは大エジプト博物館（本筋）の後（頭の # when:）。あの大広間の像の「本人」に会いに行く、という入り方。
// 噛み合いの選択は2回：
//   1回目：王のミイラの部屋で。死者を見世物にしない彼女に、どう寄り添うか（静かに／どう感じたか聞く／外で話そう）。
//   2回目：外で。パスポートの話は誤りだった、と彼女が自分で調べて言い直す。「三千年たっても、引っ越しは書類」の軽口の後に。
// どの道でも、最後に彼女が「迎えてもらえる」ことの話をする（バイブル1章「いつか自分も誰かの支えになりたい」）。
// 段階で変わる所：入口の一言と、外での話し始め（段階3以上は彼女から話し出す）、最後の一言。
// 人前の触れ合いは控えめ（物語の設計 0章の5）。ミイラを笑いや小道具にしない。部屋の作り（暗さ・階段など）は確かめていないので書かない。
// 事実の元：romance/date_destinations.json の cairo_nmec の facts（sub N1・N2、Wikipedia「Ramesses II」「Pharaohs' Golden Parade」「Egyptian Museum」）。

=== eg_cairo_date_nmec ===
# scene: date
# when: episode eg_cairo_main_gem
# hint: 大エジプト博物館を見てから
# background: eg_bg_cairo_nmec
# speaker: narrator
フスタートの国立エジプト文明博物館。広い展示室のガラスの箱に、壺や小さな像が、ゆったりと並んでいる。
# speaker: heroine
# emotion: smile
大エジプト博物館の入口で、あの大きな石の王さまを見たでしょ。その王さま本人が、ここにいるんだって
# speaker: heroine
# emotion: serious
像じゃなくて、本人。……ちょっと、緊張する
{ cond("stage >= 3"):
    # speaker: heroine
    # emotion: teasing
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
# speaker: narrator
彼女は、声を落とした。
# speaker: heroine
# emotion: serious
思ってたより、ずっと小さい。あの見上げるほどの像と、同じ人なんだよね
# speaker: narrator
近くで、子どもが笑い声を上げかけて、母親に肩を抱かれた。部屋じゅうが、息をひそめているようだった。
* [「静かに」と目で合図する # option: first_quiet]
    # profile: attentive
    # memory: eg_cairo_date_nmec_memory
    { romance_result == "negative":
        # speaker: heroine
        # emotion: worried
        ……うん。わたし、うるさかった？
        # speaker: narrator
        首を振ると、彼女はほっとしたように、ガラスの箱へ向き直った。
    - else:
        # speaker: narrator
        彼女は小さくうなずいて、こちらと並んだまま、しばらく何も言わずに立っていた。
        # speaker: narrator
        # emotion: smile
        部屋を出るまで、二人とも一言も話さなかった。それが、少しも気まずくなかった。
    }
* [「どう感じた？」と小声で聞く # option: first_ask_feel]
    # profile: honest
    # memory: eg_cairo_date_nmec_memory
    { romance_result == "negative":
        # speaker: heroine
        # emotion: worried
        ごめん、ここじゃ、うまく言えない。……あとで話してもいい？
    - else:
        # speaker: heroine
        # emotion: serious
        見世物にしちゃいけない、って思った。でも、目をそらすのも、違う気がする
        # speaker: heroine
        ちゃんと見て、ちゃんと帰る。……それで、いいのかな
    }
* [「外で話そう」と出口を指さす # option: first_go_outside]
    # profile: bold
    # memory: eg_cairo_date_nmec_memory
    { romance_result == "negative":
        # speaker: heroine
        # emotion: worried
        え、もう？　……ううん、わたし、もう少しだけ見ていたい
        # speaker: narrator
        彼女はガラスの箱の前に残り、こちらは入口のそばで待った。出てきた彼女は、黙って隣に並んだ。
    - else:
        # speaker: heroine
        # emotion: smile
        うん。……ありがとう。胸がいっぱいで、ここだと息が詰まりそうだった
    }
-
# speaker: narrator
博物館の外に出ると、光がまぶしかった。並んで、ベンチに腰を下ろす。
{ cond("stage >= 3"):
    # speaker: heroine
    # emotion: smile
    ねえ、聞いて。中にいる間、ずっと考えてたことがあるの
- else:
    # speaker: narrator
    彼女はしばらく黙って、行き交う人を見ていた。それから、こちらを向いた。
    # speaker: heroine
    あの、一つ聞いてもいい？
}
# speaker: heroine
ラムセス2世のミイラって、パスポートを持って、飛行機でパリに行ったんでしょ？　有名な話だよね
# speaker: narrator
彼女は確かめるように携帯で調べはじめ、途中で、指を止めた。
# speaker: heroine
# emotion: surprised
……違うって。パスポートは、出てないんだって
# speaker: heroine
運ぶのに書類がたくさん要って、それをフランス語で「パスポール」って呼んだから、話が広まったのかも、って
# speaker: heroine
# emotion: smile
でも、パリの空港では、王さまにふさわしい儀礼で迎えられたんだって。兵隊さんが並んで
# speaker: heroine
それと、髪を顕微鏡で調べたら、もとは赤い髪だったって。……知らなかった
# speaker: narrator
彼女は画面をこちらに向けた。夜の大通りを、金色の車が列になって走っている。
# speaker: heroine
2021年には、ここまで金色の車で行進して、引っ越してきたの。二十二人の王さまと女王さまが、治めた順番に並んで
# speaker: heroine
運んだ人たち、きっと手が震えたね
# speaker: heroine
修復家のヤヒヤさんなら、動かした人の手も像の一部です、って言いそう
# speaker: heroine
# emotion: teasing
三千年たっても、引っ越しは書類なんだね
# speaker: narrator
言ってから、彼女は少し口をつぐんだ。
# speaker: heroine
# emotion: worried
……ごめん。笑うところじゃなかったかな
* [「笑っていいと思う」 # option: second_laugh]
    # profile: playful
    { romance_result == "negative":
        # speaker: heroine
        # emotion: worried
        そうかな。……わたし、言ったそばから、ちょっと笑えなくなっちゃった
        # speaker: heroine
        あの部屋の静かさ、まだ耳に残ってるから
    - else:
        # speaker: narrator
        # emotion: happy
        彼女は、こらえていた分を吐き出すように笑った。
        # speaker: heroine
        # emotion: happy
        よかった。王さまも、書類の山を見たら、笑ったかもね
    }
* [「ちゃんと扱われて、よかった」 # option: second_respect]
    # profile: attentive
    { romance_result == "negative":
        # speaker: heroine
        # emotion: serious
        うん。……でも、本人は、迎えてほしかったのかな。それは、分からないね
    - else:
        # speaker: heroine
        # emotion: smile
        うん。パリの空港でも、ここの入口でも、ちゃんと迎えてもらってた
        # speaker: heroine
        王さまの引っ越しとしては、悪くなかったのかも
    }
* [「自分なら、何を持って行く？」 # option: second_what_bring]
    # profile: bold
    { romance_result == "negative":
        # speaker: heroine
        # emotion: teasing
        えー、急に？　今それ聞くの、ずるいよ。……考えとく
    - else:
        # speaker: heroine
        # emotion: serious
        わたしなら……あの絵はがき。まだ、余白のままの
        # speaker: heroine
        # emotion: smile
        書類より軽いし。続きを書く前に引っ越すことになったら、困るけど
    }
-
# speaker: heroine
# emotion: smile
迎えてもらえるって、いいね。知らない場所に着いたとき、誰かが待っててくれるの
# speaker: heroine
わたしも、いつか、誰かを迎える側になれたらいいな
{ cond("stage >= 3"):
    # speaker: heroine
    # emotion: shy
    たとえば、旅から帰ってくる人とか。……誰とは、言わないけど
}
-> END
