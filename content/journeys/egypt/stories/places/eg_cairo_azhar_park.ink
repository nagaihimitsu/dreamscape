INCLUDE modules.ink
-> DONE

// アズハル公園の場所のファイル（2026-11-29）。デート「がれきの丘の夕暮れ」。
// 小話：何百年もがれきを捨てた丘を公園にした（2005年開園）。工事の途中で、ごみの山の下から城壁が現れた（sub A1）。
// 公園の費用を出したアーガー・ハーン4世はファーティマ朝のカリフの子孫にあたる（sub A2【事実】）。
// 「カリフの骨を捨てた丘が、この丘かもしれない」は、ハーン・ハリーリを終えたときだけの、彼女の「もしかして」（sub A2【仮定】。言い切らない）。
// 2回目の選択の後、恋の段階3以上なら、彼女が「言わなかった希望」（絵はがきの続きを書いてみたい）を一つ話す。段階1〜2は景色の話のまま。
// 時間帯は決めていない（夜なら町の灯り、昼なら日の光の一行）。

=== eg_cairo_date_azhar_park ===
# scene: date
# title: がれきの丘の公園
# when: episodes cairo >= 1
# hint: カイロの観光を一つ終えてから
# background: eg_bg_cairo_azhar_park
# speaker: narrator
# term: eg_term_minaret
丘の上の公園は、町の音が一段遠かった。芝生の向こうに、城塞の丸屋根と、ミナレットがいくつも並んで見える。
{ cond("time night"):
    # speaker: narrator
    丘の下には、町の灯りが、どこまでも広がっていた。
- else:
    # speaker: narrator
    ミナレットの先が、日を受けて白く光っている。
}
# speaker: heroine
# emotion: happy
きれい……。いつも、あの下を歩いてるんだね
# speaker: narrator
彼女は、入口でもらった案内の紙を広げた。
# speaker: heroine
# emotion: surprised
ここ、昔はごみの山だったんだって。何百年も、町で壊した建物のがれきを捨ててきた丘
* [「信じられないな」 # option: first_unbelievable]
    # profile: honest
    # memory: eg_cairo_date_azhar_park_memory
    { romance_result == "negative":
        # speaker: heroine
        でしょ。……でも、足もとのこの芝生、全部その上なんだよ。そう思うと、ちょっと歩きにくくない？
    - else:
        # speaker: heroine
        # emotion: smile
        わたしも。紙を読んでから、二回、足もとを見ちゃった
    }
* [「だから、緑がきれいなのかも」 # option: first_green]
    # profile: playful
    # memory: eg_cairo_date_azhar_park_memory
    { romance_result == "negative":
        # speaker: heroine
        # emotion: teasing
        がれきは、栄養にならないと思う。……たぶん
    - else:
        # speaker: heroine
        # reaction: heroine,teasing,music
        ふふ。ごみの山ほど、緑がよく育つ。……なんだか、ことわざみたい
    }
* [「下に、何が埋まってたんだろう」 # option: first_buried]
    # profile: attentive
    # memory: eg_cairo_date_azhar_park_memory
    { romance_result == "negative":
        # speaker: heroine
        がれき、だと思うけど……。あ、でも、待って。続きがある
    - else:
        # speaker: heroine
        # emotion: surprised
        それ、ちょうど書いてある。……ねえ、聞いて
    }
-
# speaker: heroine
深いところは四十メートルもあって、家を建てる土台にもならないし、どかすには高すぎて、誰も使えなかったんだって
# speaker: heroine
それを公園にしようとして掘っていたら、ごみの山の下から、昔の城壁が出てきたの。一キロ半も
# speaker: narrator
彼女は、丘の西の端のほうを指さした。木々の向こうに、石の壁の連なりが見え隠れしている。
# speaker: heroine
捨てたものの下に、守るための壁があったんだね。……誰も、覚えてなかったのかな
{ cond("episode eg_cairo_main_khan_el_khalili"):
    # speaker: heroine
    # emotion: worried
    ハーン・ハリーリの香油の店で、マフムードさんが言ってたこと、覚えてる？
    # speaker: heroine
    市場を建てた人が、カリフたちの骨を、町の東のごみの丘へ捨てたって
    # speaker: heroine
    ……もしかして、この丘だったりして
    # speaker: narrator
    彼女は案内の紙を裏返し、もう一度表に戻した。
    # speaker: heroine
    そう書いてあるわけじゃないの。分からない。……でも、この公園にお金を出した人は、そのカリフたちの子孫なんだって
    # speaker: heroine
    もしそうなら、千年たって、子孫が、骨の丘を緑の丘にしたことになる。……もしそうなら、だけど
- else:
    # speaker: heroine
    この公園にお金を出した人は、昔この町を造ったカリフたちの子孫にあたるんだって
    # speaker: heroine
    千年ちょっとたって、子孫が、町を見下ろす公園を造ったんだね
}
# speaker: narrator
二人は、芝生の端のベンチに腰を下ろした。彼女は膝の上で案内の紙をたたんだ。
# speaker: heroine
# emotion: serious
……わたしにも、埋めてきたもの、あるかも。言わないでしまったこと、とか
* [「聞かせて」 # option: second_tell]
    # profile: bold
    { romance_result == "negative":
        # speaker: heroine
        # emotion: worried
        聞かせて、って言われると、急に言えなくなる。……ずるいよね、わたし
        -> unsaid_later
    - else:
        -> unsaid
    }
* [「今は、言わなくていいよ」 # option: second_wait]
    # profile: attentive
    { romance_result == "negative":
        # speaker: heroine
        # emotion: worried
        ……そっか。うん、そうだね
        # speaker: narrator
        彼女は少しだけ、言いかけた口を閉じた。
        -> unsaid_later
    - else:
        # speaker: heroine
        # emotion: smile
        ありがと。言わなくていいって言われたら、言いたくなった
        -> unsaid
    }
* [自分から先に、言わなかった小さな話を一つする # option: second_mine]
    # profile: honest
    { romance_result == "negative":
        # speaker: heroine
        # emotion: exasperated
        それ、ずるい。先に言われたら、わたしも言わなきゃいけないみたい
        -> unsaid_later
    - else:
        # speaker: heroine
        # reaction: heroine,happy,music
        ふふ。そんなこと、ずっと黙ってたの？　……じゃあ、交換ね
        -> unsaid
    }

= unsaid
{ cond("stage >= 3"):
    # speaker: heroine
    # emotion: serious
    ナビールさんに絵はがきを渡されたとき、本当は、続きを書いてみたいって思ったの
    # speaker: heroine
    でも、「どこから回ってもいいよ」って言っちゃった。書きたいなんて言ったら、大げさな気がして
    # speaker: heroine
    # emotion: shy
    ……今、初めて言った。がれきの下から出てきたみたいに
- else:
    # speaker: heroine
    # emotion: smile
    ……やっぱり、今日はやめておく。景色のほうが、わたしより話がうまいから
}
-> ending

= unsaid_later
# speaker: narrator
彼女はたたんだ紙を、もう一度、膝の上で半分に折った。
# speaker: heroine
いつか、言えるときに言うね。埋めたままには、しないから
-> ending

= ending
# speaker: narrator
風が、芝生の上を渡っていった。丘の下の町の音が、少しだけ近くなった。
# speaker: heroine
# emotion: smile
がれきの上に、こんなに静かな場所ができるんだね。……来てよかった
-> END
