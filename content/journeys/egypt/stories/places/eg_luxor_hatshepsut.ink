INCLUDE modules.ink
-> DONE

// ハトシェプスト女王葬祭殿のデート（2026-11-29、単位7b）。噛み合いの選択は2回。
// 小話：プントへの船旅と、女王が自分の正しさを語る壁（ルクソール A4-2）、王の力の印の付けひげ（文化 S16）、
// 壊された像は憎しみだけでなく儀式と後の再利用でも説明できる、という2025年の研究（A4-1【解釈】）。
// 芯：「女王を消した王」という分かりやすい悪者の物語を、彼女が自分で疑ってみる。段階3以上では、彼女自身の「付けひげ」
// （「どこでもいいよ」と言ってきたこと）を一つだけ話す。どの選択も正解にしない。
=== eg_luxor_date_hatshepsut ===
# scene: date
# when: episodes luxor >= 1
# hint: ルクソールの観光を一つ終えてから
# background: eg_bg_luxor_hatshepsut
# speaker: narrator
ハトシェプスト女王葬祭殿。切り立った崖の前に、白い段が三つ重なっていた。
# speaker: narrator
まっすぐな長い坂が、真ん中を上っていく。
{ romance_stage >= 3:
    # speaker: heroine
    # emotion: teasing
    坂、長いね。途中で休みたいって先に言った方が、帰りの水をおごる、ね
- else:
    # speaker: heroine
    崖を背中にして建ってる。……逃げ場がないくらい、まっすぐだね
}
# speaker: narrator
坂を上りきると、中段の柱廊の壁に、舟と、見たことのない家と、人と動物が描かれていた。
# speaker: narrator
# term: eg_term_punt
香りの国プントへの船旅だ。プントは、今のエリトリアのあたりだと考えられている。
# speaker: heroine
# emotion: happy
女王さまが、船を出したんだ。……遠くの国まで、何を探しに行ったんだろう
# speaker: narrator
# term: eg_term_amun
反対側の壁では、女王が自分の生まれを語っている。父の王に跡継ぎに選ばれた。そのうえ、本当の父はアメン神だ、と。
# speaker: heroine
# emotion: teasing
選ばれたうえに、神さまの子。念には念を、だね
{ cond("episode eg_luxor_main_karnak"):
    # speaker: heroine
    カルナックのオベリスクの女王さまだよね。アブドゥさんが、声をひそめてた人
}
# speaker: narrator
# term: eg_term_false_beard
柱の前に、女王の像が並んでいた。あごの先に、細く長い付けひげ。
# speaker: narrator
付けひげは、王の力の印だった。女王の公式の像も、それを着けている。
# speaker: heroine
付けひげ、着けてまで王でいたかったのかな
* [「着けたかったんだと思う」 # option: first_wanted]
    # profile: bold
    # memory: eg_luxor_date_hatshepsut_memory
    { romance_result == "negative":
        # speaker: heroine
        # emotion: worried
        そうかな。わたしは、そこまで言い切れないな。……着けないと、王だって言わせてもらえなかったのかもしれないし
    - else:
        # speaker: heroine
        # emotion: smile
        うん。わたしも、そう思いたい。似合うかどうかより、着けるって自分で決めた人
    }
* [「着けさせられたのかも」 # option: first_made]
    # profile: honest
    # memory: eg_luxor_date_hatshepsut_memory
    { romance_result == "negative":
        # speaker: heroine
        # emotion: serious
        させられた、かあ。……それだと、女王さまがちょっと、かわいそうな人になっちゃう
    - else:
        # speaker: heroine
        そうかも。王の形に合わせないと、王になれなかった。……合わせるの、きっと疲れたよね
    }
* [「君はどう思う？」 # option: first_ask]
    # profile: attentive
    # memory: eg_luxor_date_hatshepsut_memory
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,exasperated,sweat
        わたし？　……先に聞いたの、わたしなんだけどな
    - else:
        # speaker: heroine
        # emotion: smile
        わたしは、半分ずつ。着けたかったし、着けなきゃいけなかった。……両方って、ずるい答え？
    }
-
# speaker: narrator
坂を下りる途中、彼女が携帯の画面をこちらへ向けた。この葬祭殿の、壊された女王の像の記事だった。
# speaker: heroine
ここの女王さまの像、百年くらい前に、近くの穴から、ばらばらで見つかったんだって
# speaker: heroine
次の王さまが憎んで壊した、ってずっと言われてきた。でも、二〇二五年の研究が、壊れ方を見直したの
# speaker: heroine
# emotion: surprised
首と、腰と、ひざ。そこで割るのは、像の力を止める、昔の儀式のやり方なんだって
# speaker: narrator
後の時代には、人が石を建材や道具にして、さらに砕いた。顔がほとんど傷ついていない像も多い。
# speaker: narrator
女王が冷たく扱われたことは、研究も否定していない。ただ、壊れ方のすべてが憎しみのせいとは限らない、という。
# speaker: heroine
# emotion: worried
わたし、すぐ悪者を決めちゃう。女王さまを消した王さま、って
* [「決めてもいいと思う」 # option: second_decide]
    # profile: provocative
    { romance_result == "negative":
        # speaker: heroine
        # emotion: serious
        決めちゃったら、楽だよね。……でも、今日はそれ、やめておきたいな
    - else:
        # speaker: heroine
        # emotion: teasing
        いいの？　じゃあ、とりあえず悪者。研究の人に怒られたら、一緒に謝ってね
    }
* [「分からないままでいい」 # option: second_unknown]
    # profile: honest
    { romance_result == "negative":
        # speaker: heroine
        分からないまま、かあ。……わたし、そういうの、ちょっと落ち着かないんだ
    - else:
        # speaker: heroine
        # emotion: smile
        うん。分からないままで、ここに立ってるの、悪くない。女王さまも、王さまも、両方いる感じ
    }
* [「一緒に疑ってみよう」 # option: second_doubt]
    # profile: playful
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,exasperated,sweat
        二人で疑うの？　なんだか、探偵ごっこみたい。……わたし、すぐ犯人を決めちゃう探偵だけど
    - else:
        # speaker: heroine
        # emotion: happy
        うん。疑うの、一人だと意地悪な気がするけど、二人だと、ちょっと楽しいね
    }
-
{ romance_stage >= 3:
    # speaker: narrator
    坂の下で、彼女は一度だけ、葬祭殿を振り返った。
    # speaker: heroine
    # emotion: serious
    わたしもね、付けひげ、着けてたことある。『どこでもいいよ』って
    # speaker: heroine
    ほんとは行きたい所があるのに、そう言うの。……あれ、けっこう重いんだよ
    # speaker: heroine
    # emotion: smile
    少しずつ、外してるところ。……外したら、また言うね
- else:
    # speaker: narrator
    坂の下で、彼女は一度だけ、葬祭殿を振り返った。
    # speaker: heroine
    # emotion: smile
    付けひげを外した女王さまって、どんな顔だったんだろう。……ちょっと、見てみたかったな
}
-> END
