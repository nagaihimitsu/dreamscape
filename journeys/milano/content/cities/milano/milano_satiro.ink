INCLUDE modules.ink
-> DONE

// サン・サティロ教会の場所のファイル（2026-11-13 に1場面1ファイルから移した）。
// デート。

::: destination milano_san_satiro
name: サン・サティロ教会
description: 奥行きの不思議な祭壇を、横からも眺める。
background: milano_san_satiro_date
:::

::: date milano_san_satiro_date_01
kind: normal
destination: milano_san_satiro
title: 一歩ぶんの秘密
description: サン・サティロ教会で、初めて気づく瞬間を誰のものにするか。
min_romance_stage: 1
min_affection: 0
when: episode milano_duomo_episode
allow_after_ending: true
reward_only_once: true
background: milano_san_satiro_date
repeatable: false
needs_deferred: false
choice_count: 2
effect_count: 2
:::

::: memory sound_memory_san_satiro_date_01
title: 一歩ぶんの秘密
description: 二人で立ち位置を取り替えた。
:::

// デート（本筋）。
// 恋愛の選択は、選択肢のすぐ下の # profile:（と # memory:）。もとの 1場面1ファイルの # effect: と同じ噛み合いと思い出。
=== milano_san_satiro_date_01 ===
# scene: date
# title: 一歩ぶんの秘密
# background: milano_san_satiro_date
# speaker: narrator
サン・サティロ教会。祭壇の奥を見た彼女が「あれ」と言い、すぐ自分の口を押さえた。
# speaker: heroine
# emotion: teasing
わたし、先に気づいちゃったかも。答えを言うのと、びっくりする顔を見るの、いま迷ってます
{
- relationship_tone == "strained" || relationship_tone == "reserved":
# speaker: narrator
彼女は目だけで、こちらがどこを見たか確かめた。
- relationship_tone == "romantic_tension" || relationship_tone == "warm":
# speaker: narrator
彼女は反対側から身を寄せて、同じ見え方になる位置を探った。
}

* [「顔なら見せてあげる」 # option: first_playful]
    # profile: playful
    { romance_result == "negative":
        # speaker: heroine
        演技しなくていいよ。ほんとに驚くところが見たいんだから
    - else:
        # speaker: heroine
        まだ何も見てないのにその顔は早い。こっち、一歩だけ来て
    }
    -> join_1

* [「気づいた人の声で聞きたい」 # option: first_honest]
    # profile: honest
    { romance_result == "negative":
        # speaker: heroine
        言うと一瞬で終わっちゃう。わたしに五秒だけ我慢させて
    - else:
        # speaker: heroine
        えへへ。奥行きがあるように見えて、横に寄ると景色が薄くなるの
    }
    -> join_1

* [「どこに立てばいい？」 # option: first_attentive]
    # profile: attentive
    { romance_result == "negative":
        # speaker: heroine
        うーん、案内しすぎたらわたしが答えちゃう。好きに歩いてみて
    - else:
        # speaker: heroine
        ここ。靴一足ぶんだけ横へ。あっ、今の眉、ちゃんと見たよ
    }
    -> join_1

= join_1
# speaker: narrator
祭壇のすぐ裏は道路で、奥へ広げる場所がなかった。その足りない奥行きを、遠近法が補っている。
# speaker: narrator
二人は互いのいた場所を入れ替わった。
# speaker: heroine
奥に見える天井、漆喰で作られた見せかけなんだって。正面からだと気づかなかった
秘密を知る前に戻れたら、今度は何を見る？

* [「最初に君が口を押さえたところ」 # option: second_bold]
    # profile: bold
    # memory: sound_memory_san_satiro_date_01
    { romance_result == "negative":
        # speaker: heroine
        今日はちゃんと建物も見て。わたし、一緒に見たくて誘ったの
    - else:
        # speaker: heroine
        そこ見てたの？　教会よりわたしが分かりやすかったの、ちょっと悔しい
    }
    -> join_2

* [「正面から、もう一度だまされる」 # option: second_playful]
    # profile: playful
    # memory: sound_memory_san_satiro_date_01
    { romance_result == "negative":
        # speaker: heroine
        一度知った後の違和感も楽しいよ。そこは残しておきたい
    - else:
        # speaker: heroine
        ついてく。二度目もだませたら、向こうの圧勝だね
    }
    -> join_2

* [「別々に見てから話したい」 # option: second_attentive]
    # profile: attentive
    # memory: sound_memory_san_satiro_date_01
    { romance_result == "negative":
        # speaker: heroine
        次は隣にいてほしいな。今の顔、わたしももう一回見たい
    - else:
        # speaker: heroine
        それ、やってみよう。わたしが先に答えそうになったら指一本ね
    }
    -> join_2

= join_2
{ relationship_tone_after == "romantic_tension" || relationship_tone_after == "guarded_attraction":
# speaker: narrator
靴一足ぶんの距離を、今度は二人とも動かさなかった。
}
# speaker: narrator
戻った正面には、さっきと同じ奥行きがあった。仕組みを知っても、目は少しだけ言うことをきかない。
-> END
