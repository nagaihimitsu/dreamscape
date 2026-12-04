INCLUDE modules.ink
-> DONE

// サン・サティロ教会の場所のファイル（2026-11-13 に1場面1ファイルから移した）。
// デート。

::: destination milano_san_satiro
name: San Satiro church
description: Look at the altar with its strange depth, from the side too.
background: milano_san_satiro_date
:::

::: date milano_san_satiro_date_01
kind: normal
destination: milano_san_satiro
title: A Secret One Step Wide
description: At San Satiro church, who gets the moment of noticing it first?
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
title: A Secret One Step Wide
description: The two of you swapped places.
:::

// デート（本筋）。
// 恋愛の選択は、選択肢のすぐ下の # profile:（と # memory:）。もとの 1場面1ファイルの # effect: と同じ噛み合いと思い出。
=== milano_san_satiro_date_01 ===
# scene: date
# title: A Secret One Step Wide
# background: milano_san_satiro_date
# speaker: narrator
San Satiro church. She looked deep behind the altar, said “Huh?”, and quickly covered her mouth.
# speaker: heroine
# emotion: teasing
I think I noticed it first. Should I tell you the answer, or watch your surprised face? I can't decide.
{
- relationship_tone == "strained" || relationship_tone == "reserved":
# speaker: narrator
With just her eyes, she checked where you were looking.
- relationship_tone == "romantic_tension" || relationship_tone == "warm":
# speaker: narrator
She leaned in from the other side, looking for the spot where it would look the same.
}

* [“I'll show you my surprised face, then.” # option: first_playful]
    # profile: playful
    { romance_result == "negative":
        # speaker: heroine
        You don't have to act. I want to see you really surprised.
    - else:
        # speaker: heroine
        You haven't seen anything yet. That face is too early. Come here, just one step.
    }
    -> join_1

* [“I want to hear it from the one who noticed.” # option: first_honest]
    # profile: honest
    { romance_result == "negative":
        # speaker: heroine
        If I say it, it's over in a second. Let me hold it in for just five seconds.
    - else:
        # speaker: heroine
        Hehe. It looks deep, but when you move to the side, the view goes flat.
    }
    -> join_1

* [“Where should I stand?” # option: first_attentive]
    # profile: attentive
    { romance_result == "negative":
        # speaker: heroine
        Hmm, if I guide you too much, I'll give away the answer. Walk around however you like.
    - else:
        # speaker: heroine
        Here. Just one shoe to the side. Oh, I saw your eyebrows just now.
    }
    -> join_1

= join_1
# speaker: narrator
Right behind the altar was a street. There was no room to build back. Perspective made up for the missing depth.
# speaker: narrator
The two of you switched places.
# speaker: heroine
They say the ceiling you see in the back is fake, made of plaster. I didn't notice from the front.
If you could go back to before you knew the secret, what would you look at this time?

* [“The moment you covered your mouth.” # option: second_bold]
    # profile: bold
    # memory: sound_memory_san_satiro_date_01
    { romance_result == "negative":
        # speaker: heroine
        Look at the building properly today, too. I asked you here because I wanted to see it together.
    - else:
        # speaker: heroine
        You were watching that? It's a little annoying that I was easier to read than the church.
    }
    -> join_2

* [“Get fooled again, from the front.” # option: second_playful]
    # profile: playful
    # memory: sound_memory_san_satiro_date_01
    { romance_result == "negative":
        # speaker: heroine
        The strange feeling after you know is fun too. I want to keep that.
    - else:
        # speaker: heroine
        I'll come with you. If it fools us twice, the church gets the last laugh.
    }
    -> join_2

* [“Let's look on our own first, then talk.” # option: second_attentive]
    # profile: attentive
    # memory: sound_memory_san_satiro_date_01
    { romance_result == "negative":
        # speaker: heroine
        Next time I want you next to me. I want to see that face of yours again, too.
    - else:
        # speaker: heroine
        Let's try that. If I start to say the answer first, hold up one finger.
    }
    -> join_2

= join_2
{ relationship_tone_after == "romantic_tension" || relationship_tone_after == "guarded_attraction":
# speaker: narrator
This time, neither of you moved from that one-shoe space.
}
# speaker: narrator
Back at the front, the depth was the same as before. Even when you know the trick, your eyes don't quite listen.
-> END
