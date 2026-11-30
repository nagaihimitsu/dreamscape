INCLUDE modules.ink
-> DONE

// メムノンの巨像のデート（2026-11-29、単位7b）。噛み合いの選択は2回。
// 小話：ストラボンは朝に音を聞いたと書き、同時にその音を疑った（ルクソール A5-1）。
// ユリア・バルビッラは石の声を聞いたと詩にして、像の左足に刻んだ（A5-2）。像は後に直され、それから歌わなくなったという。
// 直した皇帝の名は言い伝え（セプティミウス・セウェルス【伝説】）で、年は分かっていない。音が止んだ理由は仮説。
// 道ばたの像なので、その場所ならではの体験は「二人で黙って、石に耳をすます」。
// 段階3以上では、彼女が自分から「この旅が終わるの、少しさびしい」と言う（バイブル「大切な時間が終わる寂しさ」）。
=== eg_luxor_date_memnon ===
# scene: date
# when: episodes luxor >= 1
# hint: ルクソールの観光を一つ終えてから
# background: eg_bg_luxor_memnon
# speaker: narrator
畑の中を抜ける道のわきに、石の巨人が二人、並んで座っていた。
# speaker: narrator
すぐそばを走るトラックが、おもちゃのように小さく見える。
# speaker: heroine
# emotion: surprised
道ばたに、こんなに大きな人が……。信号待ちしてるみたい
# speaker: narrator
# term: eg_term_amenhotep_iii
二体とも、アメンヘテプ3世の像だ。ローマの時代、このうちの一体が、朝に声を出すと評判になった。
# speaker: narrator
地震で、その像の上の半分が崩れ落ちた後のことだ。
# speaker: narrator
# term: eg_term_strabo
二千年ほど前、地理学者のストラボンがここを訪ね、朝に、軽く打つような音を聞いたと書き残した。
# speaker: narrator
ただし彼は、その音が台座から出たのか、近くの誰かが鳴らしたのかは分からない、とも書いた。
# speaker: narrator
石から音が出たと信じるくらいなら、ほかの何でも信じる。そこまで書いている。
# speaker: heroine
# emotion: smile
疑いながら、ちゃんと聞いたって書いたんだね
* [「正直な人だね」 # option: first_honest]
    # profile: honest
    # memory: eg_luxor_date_memnon_memory
    { romance_result == "negative":
        # speaker: heroine
        正直、なのかな。聞こえたのに信じないのって、ちょっともったいない気もする
    - else:
        # speaker: heroine
        # emotion: smile
        うん。聞こえたことも、疑ったことも、両方書いた。……どっちか消した方が、話はきれいなのにね
    }
* [「ほんとは信じたかったんじゃない？」 # option: first_wanted]
    # profile: playful
    # memory: eg_luxor_date_memnon_memory
    { romance_result == "negative":
        # speaker: heroine
        # emotion: worried
        そうかなあ。二千年前の人の気持ちを、勝手に決めるのは、ちょっと悪い気がする
    - else:
        # speaker: heroine
        # emotion: teasing
        あ、それ分かる。信じたいから、わざと疑ってみせるの。……ストラボンさん、照れ屋だったのかも
    }
* [「君なら、何て書く？」 # option: first_write]
    # profile: attentive
    # memory: eg_luxor_date_memnon_memory
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,surprised,sweat
        えっ、わたし？　……まだ何も聞こえてないのに、書けないよ
    - else:
        # speaker: heroine
        # emotion: happy
        わたしなら……『聞こえた気がする。隣の人も、そう言った』。証人がいると、安心でしょ？
    }
-
# speaker: narrator
二人とも、なんとなく黙った。トラックが一台通り過ぎると、あとは畑の風の音だけになる。
# speaker: narrator
# quiet: line
彼女は目を閉じて、片方の耳を、像の方へ向けた。
# speaker: heroine
# emotion: smile
……風の音しかしない。でも、ちょっと聞こえそうな気がした
# speaker: narrator
声を出したという方の像の足には、細かい字がたくさん刻まれている。ローマの時代の旅人たちが残した字だ。
# speaker: narrator
皇帝ハドリアヌスの妻に付き従ったユリア・バルビッラは、石が語るのを聞いたと詩にして、この左足に刻んだ。
# speaker: heroine
# emotion: surprised
落書きなのに、詩なんだ。二千年近く残る、落書き
# speaker: narrator
やがて、崩れた所は石を積んで直された。直してから、石は歌わなくなったという。
# speaker: narrator
直したのはある皇帝だ、と伝わる話もある。けれど、いつ直したのかは分かっていない。
# speaker: heroine
# emotion: worried
直したら、黙っちゃったの？　……直すと、なくなるものもあるのかな
* [「それでも、直してよかったと思う」 # option: second_repair]
    # profile: honest
    { romance_result == "negative":
        # speaker: heroine
        # emotion: serious
        そうかな。……わたしは、壊れたまま歌ってる方が、好きだったかも
    - else:
        # speaker: heroine
        うん。直さなかったら、今ごろ座ってられなかったかもしれないもんね。歌うより、座ってる方が大事
    }
* [「壊れたままの方がよかったのかも」 # option: second_broken]
    # profile: bold
    { romance_result == "negative":
        # speaker: heroine
        # emotion: worried
        それは、ちょっと寂しい言い方。……直した人だって、よかれと思ってやったんだよ
    - else:
        # speaker: heroine
        # emotion: smile
        わたしも、ちょっとそう思った。割れ目から声が出てたなら、割れ目も、この人の一部だったんだね
    }
* [「直した後に、別の声が出てるかもよ」 # option: second_new]
    # profile: playful
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,exasperated,sweat
        別の声？　……今、トラックの音しかしなかったけど
    - else:
        # speaker: heroine
        # emotion: happy
        別の声。……わたしたちには、まだ聞こえないだけかもね。二千年後の人が、聞くのかも
    }
-
{ romance_stage >= 3:
    # speaker: narrator
    帰りの車を待つあいだ、彼女は像の足もとの字を、もう一度見上げた。
    # speaker: heroine
    # emotion: serious
    ねえ。この旅が終わるの、少しさびしい
    # speaker: heroine
    まだ終わってないのに、もう思っちゃった。……言っておきたかったの
- else:
    # speaker: narrator
    帰りの車を待つあいだ、彼女は像の足もとの字を、もう一度見上げた。
    # speaker: heroine
    # emotion: smile
    聞こえた人も、聞こえなかった人も、ここに来て、何か書いて帰ったんだね
}
-> END
