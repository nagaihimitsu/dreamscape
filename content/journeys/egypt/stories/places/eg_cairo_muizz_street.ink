INCLUDE modules.ink
-> DONE

// ムイッズ通りの場所のファイル（2026-11-29）。夜のデート「二つの誓いの通り」。
// 小話：カラーウーンの病院の誓い（マクリーズィーの伝え。強制労働の影も：sub Z1）、ムアイヤドの牢の誓いとズワイラ門のミナレット（sub Z1）、
// 『カイロ三部作』の題は実在の通りの名・「宮殿の間」はこの通りの一部（sub Z2）。
// 人通りの多い通りなので、手をつながない（設計 0章の5）。恋の段階3以上なら、彼女から誘った冒頭。
// ルクソールのフィナーレを終えていれば、ユースフの「まだ決めていない約束」の一言。カルカデを知っていれば屋台の前で一言。

=== eg_cairo_date_muizz_street ===
# scene: date
# title: 二つの誓いの通り
# when: episodes cairo >= 1
# when: time night
# hint: カイロの観光を一つ終えて、夜に
# background: eg_bg_cairo_muizz_street
{ cond("stage >= 3"):
    # speaker: heroine
    # emotion: smile
    ここ、来たかったの。……今夜は、わたしが誘ったんだからね。案内も、わたしがする
- else:
    # speaker: heroine
    夜なのに、昼より人が多いみたい
}
# speaker: narrator
# term: eg_term_minaret
古い通りの両側に、石の建物が続いている。丸屋根、細いミナレット、格子の窓。
# speaker: narrator
建物の壁に灯りが当たり、通りを歩く人の影が、石畳に長く伸びていた。
# speaker: narrator
彼女は、ひときわ大きな建物の前で足を止め、携帯の画面とその正面を見比べた。
# speaker: heroine
この建物、病院だったんだって。七百年以上前の
# speaker: heroine
建てたスルタンは、よその町の病院で病気になって、治ったら同じ病院を建てるって誓ったんだって。……そう伝わってる、って
# speaker: heroine
# emotion: worried
でも、建てるとき、通りがかりの人や捕虜を、無理やり働かせたとも書いてある。誓いの話を伝えたのと、同じ人の本に
# speaker: narrator
彼女は、灯りに照らされた正面を見上げた。
# speaker: heroine
約束って、守ればいいってものでもないね
* [「病院ができたなら、よかったと思う」 # option: first_result]
    # profile: bold
    # memory: eg_cairo_date_muizz_street_memory
    { romance_result == "negative":
        # speaker: heroine
        # emotion: worried
        ……そうかな。無理に働かされた人は、ここに治しに来られたのかな
        # speaker: narrator
        彼女はそれきり、少し黙って歩いた。
    - else:
        # speaker: heroine
        # emotion: serious
        うん。治った人は、何百年分もいたんだよね。……それでも、わたしは少し引っかかる。そこは、ちがうままでいい？
    }
* [「やり方も、約束のうちだと思う」 # option: first_way]
    # profile: honest
    # memory: eg_cairo_date_muizz_street_memory
    { romance_result == "negative":
        # speaker: heroine
        そうだね。……でも、それを言えるのは、わたしたちが七百年後にいるからかも
    - else:
        # speaker: heroine
        # emotion: smile
        うん。わたしも、そう思う。……言ってくれて、ちょっとほっとした
    }
* [「まずは、小さい約束からでいいんじゃないかな」 # option: first_small]
    # profile: playful
    # memory: eg_cairo_date_muizz_street_memory
    { romance_result == "negative":
        # speaker: heroine
        # emotion: teasing
        小さい約束……。今、話をそらしたでしょ
    - else:
        # speaker: heroine
        # reaction: heroine,teasing,music
        ふふ。じゃあ、小さいのを一つ、あとで言うね。覚えておいて
    }
-
# speaker: narrator
# term: eg_term_bab_zuwayla
通りを南へ歩くと、両脇に塔を一本ずつ載せた、大きな門が見えてきた。ズワイラ門だ。
{ cond("episode eg_cairo_main_khan_el_khalili"):
    # speaker: heroine
    さっきの病院の辺りが「宮殿の間」。香油の店のマフムードさんが言ってた、カフェの作家の小説の題になった所
- else:
    # speaker: heroine
    さっきの病院の辺りが「宮殿の間」。ノーベル賞の作家が書いた小説の、題になった所なんだって
}
# speaker: heroine
三冊の小説の題が、どれもカイロの本当の通りの名前なの。……自分の町の通りの名前で、本が書けるんだね
{ cond("seen eg_cairo_citadel_karkade"):
    # speaker: narrator
    門の手前に、赤い水の器を据えた屋台があった。
    # speaker: heroine
    # emotion: shy
    あ、カルカデ。……今日は、見るだけにしておく
}
# speaker: narrator
彼女は門の上の、二本のミナレットを見上げた。
# speaker: heroine
あの塔も、誓いなんだって。昔、この門の横に牢屋があって、閉じこめられた人が誓ったの
# speaker: heroine
王さまになったら、この牢を、祈りと学びの場所にするって
# speaker: heroine
……その人、本当に王さまになって、牢を壊して、モスクを建てたの
# speaker: heroine
# emotion: smile
こっちの誓いは、ちょっと好き。自分がいちばんつらかった場所を、別のものに変えたんだもん
{ cond("episode eg_luxor_finale"):
    # speaker: heroine
    ルクソールのユースフさん、来年の祭りの日は、馬車を出すのかな。おばあさんと祭りに行くのかな
    # speaker: heroine
    ……あれも、まだ決まっていない約束だよね
}
# speaker: heroine
# emotion: serious
ねえ。わたしも一つ、誓ってもいい？　小さいの
# speaker: heroine
明日は、わたしが道を選ぶ。地図を見ないで、気になった方へ
* [「守れなくても、いいからね」 # option: second_ok]
    # profile: attentive
    { romance_result == "negative":
        # speaker: heroine
        # emotion: worried
        守れない前提なの？　……ちょっと、むっとした
        # speaker: narrator
        そう言いながら、彼女は門の下の暗がりで、少しだけ笑った。
    - else:
        # speaker: heroine
        # emotion: smile
        ……ありがと。でも、守るつもりで言ったんだよ。だから、安心して迷わせて
    }
* [「迷ったら、一緒に迷うよ」 # option: second_help]
    # profile: playful
    { romance_result == "negative":
        # speaker: heroine
        # emotion: teasing
        だめ。今回は、迷うのもわたしの係なの
    - else:
        # speaker: heroine
        # reaction: heroine,happy,music
        一緒に迷うの、楽しそう。……迷子になっても、わたしのせいにしないでね
    }
* [「覚えておく。明日、確かめるから」 # option: second_remember]
    # profile: bold
    { romance_result == "negative":
        # speaker: heroine
        # emotion: exasperated
        確かめる、って……先生みたい。……でも、まあ、いいか
    - else:
        # speaker: heroine
        # emotion: shy
        確かめられるの、ちょっと緊張する。……でも、覚えててくれるのは、うれしい
    }
-
# speaker: narrator
門をくぐる人の流れに押されて、二人は並んだまま、石の下を抜けた。
# speaker: narrator
振り返ると、二本のミナレットが、灯りの上の暗い空に立っていた。
# speaker: heroine
# emotion: smile
七百年前の約束と、六百年前の約束と、わたしの明日の約束。……いちばん小さいのが、いちばん守りやすいはず
-> END
