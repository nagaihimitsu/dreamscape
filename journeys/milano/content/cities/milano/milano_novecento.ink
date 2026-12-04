INCLUDE modules.ink
-> DONE

// ノヴェチェント美術館の場所のファイル（2026-11-13 に1場面1ファイルから移した）。
// デート。

::: destination milano_novecento
name: ノヴェチェント美術館
description: フォンタナのネオンとドゥオモ広場を同じ窓から眺める。
background: milano_novecento_date
:::

::: date milano_novecento_date_01
kind: normal
destination: milano_novecento
title: 空中に書いた名前
description: ノヴェチェント美術館のネオンの前で、文字になる直前の線を二人で描く。
min_romance_stage: 1
min_affection: 0
when: episode milano_duomo_episode
allow_after_ending: true
reward_only_once: true
background: milano_novecento_date
repeatable: false
needs_deferred: false
choice_count: 2
effect_count: 2
:::

::: memory sound_memory_novecento_date_01
title: 空中に書いた名前
description: 空中で最後の一画を止めた。
:::

// デート（本筋）。
// 恋愛の選択は、選択肢のすぐ下の # profile:（と # memory:）。もとの 1場面1ファイルの # effect: と同じ噛み合いと思い出。
=== milano_novecento_date_01 ===
# scene: date
# title: 空中に書いた名前
# background: milano_novecento_date
# speaker: narrator
ノヴェチェント美術館。フォンタナのネオンの線を目で追っていた彼女が、指で小さな曲線を描いた。
# speaker: heroine
空中に文字を書くと、その人の字に見えると思う？
あの線、ネオンの管を手で曲げて作ったんだって。作った人の癖、残ってるかな
# speaker: player
当ててみる。今のは何？
# speaker: heroine
# emotion: surprised
まだ一画。そこで当てたら、ちょっと怖いです
{
- relationship_tone == "strained" || relationship_tone == "reserved":
# speaker: narrator
人差し指は胸の前で、自分にしか読めない速さで動いた。
- relationship_tone == "romantic_tension" || relationship_tone == "warm":
# speaker: narrator
彼女はこちらの視線と重なる高さで、もう一度指を動かした。
}

* [「最後まで見てから読む」 # option: first_attentive]
    # profile: attentive
    { romance_result == "negative":
        # speaker: heroine
        最後まで書くと簡単すぎるよ。途中で一度だけ予想して
    - else:
        # speaker: heroine
        最後まで、ね。じゃあ目をそらさないで。曲がるところに、いちばん癖が出るから
    }
    -> join_1

* [「もう一画だけください」 # option: first_playful]
    # profile: playful
    { romance_result == "negative":
        # speaker: heroine
        ヒントを出すと答えまで言いそう。少し黙ってるね
    - else:
        # speaker: heroine
        ヒントは一画三秒。……時間を守って書く字って、ものすごく下手になる
    }
    -> join_1

* [「字より、書く人に似てる」 # option: first_bold]
    # profile: bold
    { romance_result == "negative":
        # speaker: heroine
        どう似てるか言ってくれないと、褒められたのか困るな
    - else:
        # speaker: heroine
        何それ。……でも、途中で止めて考えるところは、たしかにわたしだ
    }
    -> join_1

= join_1
# speaker: narrator
指で描く線は光らない。次の一画を描くころには、前の一画はもう見えない。
# speaker: narrator
最後の一画の手前で、彼女は人差し指を握りこんだ。
# speaker: heroine
ほんとは自分の名前。最後まで書くと、ここに落書きした気がして

* [「僕の手のひらなら空いてる」 # option: second_bold]
    # profile: bold
    # memory: sound_memory_novecento_date_01
    { romance_result == "negative":
        # speaker: heroine
        それは近すぎるかな。もう少し広いところに書きたい
    - else:
        # speaker: heroine
        # emotion: shy
        ……じゃあ、空中で。手のひらのすぐ上に書くね
    }
    -> join_2

* [「最後の一画だけ覚えるよ」 # option: second_honest]
    # profile: honest
    # memory: sound_memory_novecento_date_01
    { romance_result == "negative":
        # speaker: heroine
        それだけだと他の人の名前にもなるよ。今日は声で名乗ろうかな
    - else:
        # speaker: heroine
        読めない一画を覚えてくれるの？　ふふ、持ち帰り方として好き
    }
    -> join_2

* [「消えるのも作品のうち」 # option: second_playful]
    # profile: playful
    # memory: sound_memory_novecento_date_01
    { romance_result == "negative":
        # speaker: heroine
        すぐ「作品」って呼ばれると恥ずかしいよ。ただ遊んでいたい
    - else:
        # speaker: heroine
        作者もう一人見つけた。じゃあ撤収は一瞬。手を下ろして、おしまい
    }
    -> join_2

= join_2
{ relationship_tone_after == "romantic_tension" || relationship_tone_after == "guarded_attraction":
# speaker: narrator
名前の最後の曲線を、彼女は二人の間に残した。
}
# speaker: narrator
手を下ろすとネオンだけが光っていた。二人は声に出さず、最後の一画をそれぞれ足した。
-> END
