INCLUDE modules.ink
-> DONE

// ピラミッドの音と光のショー（地図にない場所 cairo_sound_and_light は、このデートだけ。設計 5章）。
// 小話：sub L1（語り手はスフィンクス。三人の王の歴史を語り直す。言葉は10から選べる）、
// sub L2（16世紀の旅人ヘルフリッヒは、神官が頭の中に入って話すとスフィンクスがしゃべるようだったと書いた【伝説】。
// 頭の上の穴は1926年にふさがれた【事実】）。出典は romance/date_destinations.json の cairo_sound_and_light の facts。
// ショーの台詞そのものは確かめていないので、語りの中身は書かない（「スフィンクスが語り直していく形だった」まで）。
// 地図に出るのは夜、スフィンクスの本筋を終えた後（頭の # when:）。夢の碑文の話を知っている前提で、1回目の3択の一つが拾う。
// 1回目：「スフィンクスに語らせるの、ずるいね」。2回目：絵はがきの余白を思い出して「わたしは、誰かに語らせたくない」。
// 語りの始めに、昼のまどろみの声（スフィンクスの本筋）を思い出す一言（夢だったかは言わない。拡張の設計 1.5）。
// どちらも正解を決めない。段階4で、まだフィナーレの前なら、告白のデートの前触れの一言（設計 5章）。
=== eg_cairo_date_sound_and_light ===
# scene: date
# when: time night
# when: episode eg_cairo_main_great_sphinx
# background: eg_bg_cairo_sound_and_light
# tint: off
# speaker: narrator
夜の台地のふもとに、客席の列が並んでいた。
# speaker: narrator
暗がりの奥に、スフィンクスとピラミッドの形が、空より少し黒く沈んでいる。
{ romance_stage >= 3:
    # speaker: heroine
    # emotion: teasing
    昼に見た顔だよね。……暗いと、ちょっと偉そう
- else:
    # speaker: heroine
    昼に見た顔のはずなのに、暗いと、別の人みたい
}
# speaker: narrator
光が一筋、スフィンクスの顔に当たった。客席のざわめきが、すっと引いていく。
# speaker: narrator
低い声が、語りはじめた。三人の王の話を、スフィンクスが語り直していく形だった。
# speaker: heroine
語りの言葉、十の中から選べるんだって。……十か国語のスフィンクス
# speaker: narrator
昼、スフィンクスの見物の台の陰でまどろんだときの、あの低い声を思い出した。
# speaker: heroine
昼間の声のほうが、ちょっと好きだったかも。短かったけど
# speaker: narrator
クフ王のピラミッドが、下から順に光に染まっていく。{heroine_name}は前を向いたまま、声を落とした。
# speaker: heroine
ガイドブックに、変な話が載ってたの。十六世紀に来た、旅の人の話
# speaker: heroine
神官がスフィンクスの頭の中に入って話すと、スフィンクスがしゃべってるみたいだった、って書いたんだって
# speaker: heroine
本当かは分からないけど、頭の上には本当に穴があって、百年くらい前に、ふたをされたらしいよ
# speaker: heroine
# emotion: teasing
昔から、語らされてたんだね、スフィンクス
# speaker: heroine
スフィンクスに語らせるの、ずるいね。本当は、人が書いた台本なのに
* [「ずるい。でも、聞き入っちゃう」 # option: sly_but_listening]
    # profile: honest
    # memory: eg_cairo_date_sound_and_light_memory
    { romance_result == "negative":
        # speaker: heroine
        ……聞き入ってたの、そっち？ わたし、さっきから話しかけてたのに
        # speaker: narrator
        彼女は少しだけ口をとがらせて、前を向き直した。
    - else:
        # speaker: heroine
        # emotion: smile
        でしょ。ずるいのに、ちゃんと聞いちゃう。……わたしも、さっきから
    }
* [「君なら、スフィンクスに何を言わせる？」 # option: what_would_you]
    # profile: playful
    # memory: eg_cairo_date_sound_and_light_memory
    { romance_result == "negative":
        # speaker: heroine
        # emotion: worried
        え、わたし？ 急に言われても……。台本なんて、書いたことないよ
        # speaker: narrator
        彼女はしばらく考えて、結局、首を横に振った。
    - else:
        # speaker: heroine
        # emotion: teasing
        うーん。『砂、まだ払ってもらってません』かな
        # speaker: heroine
        # emotion: happy
        ……ふふ。何千年分の苦情。絶対、怖いでしょ
    }
* [「自分の声より、信じてもらえるからかも」 # option: more_believable]
    # profile: attentive
    # memory: eg_cairo_date_sound_and_light_memory
    { romance_result == "negative":
        # speaker: heroine
        ……そうかも。でも、それって、ちょっとさびしいね
        # speaker: narrator
        彼女はそれきり、光の方を見ていた。
    - else:
        # speaker: heroine
        # emotion: serious
        そっか。人が言うより、石が言うほうが、本当っぽく聞こえるんだ
        # speaker: heroine
        夢の碑文の王さまも、そうだったのかな。自分で言うより、神さまに言わせたほうが
    }
-
# speaker: narrator
光がピラミッドからスフィンクスへ戻り、語りは終わりに近づいていった。
# speaker: narrator
{heroine_name}は、膝の上の鞄に手を置いた。中には、あの絵はがきが入っている。
# speaker: heroine
# emotion: serious
わたしは……誰かに語らせたくないな。自分のことは
* [「じゃあ、自分で語って」 # option: tell_it_yourself]
    # profile: bold
    { romance_result == "negative":
        # speaker: heroine
        # emotion: surprised
        えっ、今？ ショーの最中に？
        # speaker: heroine
        ……そういうことじゃなくて。もう、聞いてた？
    - else:
        # speaker: heroine
        # emotion: smile
        うん。……いつか、ね。いちばん最初に、聞かせてあげる
    }
* [「話したくなったら、聞く」 # option: listen_when_ready]
    # profile: attentive
    { romance_result == "negative":
        # speaker: heroine
        うん。ありがとう。そう言われると、なんだか、急がなきゃって思っちゃうけど
    - else:
        # speaker: heroine
        # emotion: shy
        そう言ってくれると思った。……待ってて。ちゃんと、自分の言葉にするから
    }
* [「何を語るか、一緒に考えようか」 # option: think_together]
    # profile: honest
    { romance_result == "negative":
        # speaker: heroine
        考えてくれるのは、うれしい。……でも、これは、わたしが決めたいの
    - else:
        # speaker: heroine
        # emotion: smile
        決めるのは、わたし。……でも、聞いてくれる人がいると、考えやすいかも
    }
-
# speaker: narrator
最後の光が消えて、客席の明かりがついた。人の列が、出口の方へゆっくり動きだす。
{ romance_stage >= 4 and not cond("episode eg_cairo_finale"):
    # speaker: heroine
    # emotion: shy
    ねえ。明るいうちに、もう一度ここに来たいな。……そのときは、わたしから誘うから
- else:
    # speaker: heroine
    # emotion: smile
    スフィンクス、明日の夜も、十か国語で語らされるんだね。……お疲れさま
}
# speaker: narrator
振り返ると、スフィンクスの顔は、もう暗がりの中に戻っていた。
-> END
