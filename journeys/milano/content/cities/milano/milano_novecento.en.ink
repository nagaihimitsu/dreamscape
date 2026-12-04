INCLUDE modules.ink
-> DONE

// ノヴェチェント美術館の場所のファイル（2026-11-13 に1場面1ファイルから移した）。
// デート。

::: destination milano_novecento
name: Museo del Novecento
description: See Fontana's neon and Piazza del Duomo through the same window.
background: milano_novecento_date
:::

::: date milano_novecento_date_01
kind: normal
destination: milano_novecento
title: A Name Written in the Air
description: In front of the neon at Museo del Novecento, the two of you draw a line just before it becomes a letter.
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
title: A Name Written in the Air
description: The last stroke stopped in midair.
:::

// デート（本筋）。
// 恋愛の選択は、選択肢のすぐ下の # profile:（と # memory:）。もとの 1場面1ファイルの # effect: と同じ噛み合いと思い出。
=== milano_novecento_date_01 ===
# scene: date
# title: A Name Written in the Air
# background: milano_novecento_date
# speaker: narrator
Museo del Novecento. She had been following Fontana's neon lines with her eyes. Then she drew a small curve in the air with her finger.
# speaker: heroine
If you write letters in the air, do you think they look like that person's handwriting?
They say he made that line by bending a neon tube by hand. I wonder if his habits are still in it.
# speaker: player
Let me guess. What was that?
# speaker: heroine
# emotion: surprised
That was only one stroke. If you guess from that, it's a little scary.
{
- relationship_tone == "strained" || relationship_tone == "reserved":
# speaker: narrator
Her finger moved in front of her chest, at a speed only she could read.
- relationship_tone == "romantic_tension" || relationship_tone == "warm":
# speaker: narrator
She moved her finger again, this time at the height of your eyes.
}

* [“I'll read it after I see it all.” # option: first_attentive]
    # profile: attentive
    { romance_result == "negative":
        # speaker: heroine
        If I write it all, it's too easy. Guess just once, in the middle.
    - else:
        # speaker: heroine
        All of it, okay. Then don't look away. The curves show a person's habits the most.
    }
    -> join_1

* [“Just one more stroke, please.” # option: first_playful]
    # profile: playful
    { romance_result == "negative":
        # speaker: heroine
        If I give hints, I'll end up telling you the answer. I'll stay quiet for a bit.
    - else:
        # speaker: heroine
        Hints are three seconds per stroke. ...Writing on a timer makes my letters really bad.
    }
    -> join_1

* [“It looks more like the writer than the letters.” # option: first_bold]
    # profile: bold
    { romance_result == "negative":
        # speaker: heroine
        If you don't tell me how, I don't know if that was a compliment.
    - else:
        # speaker: heroine
        What does that mean? ...But stopping halfway to think, yes, that's really me.
    }
    -> join_1

= join_1
# speaker: narrator
Lines drawn with a finger don't shine. By the time she drew the next stroke, the one before was already gone.
# speaker: narrator
Just before the last stroke, she closed her hand around her finger.
# speaker: heroine
It's really my own name. If I write it all, it feels like I'm drawing on the walls here.

* [“My hand is free, if you want.” # option: second_bold]
    # profile: bold
    # memory: sound_memory_novecento_date_01
    { romance_result == "negative":
        # speaker: heroine
        That's a bit too close. I want to write somewhere a little bigger.
    - else:
        # speaker: heroine
        # emotion: shy
        ...Then in the air. I'll write it just above your hand.
    }
    -> join_2

* [“I'll remember just the last stroke.” # option: second_honest]
    # profile: honest
    # memory: sound_memory_novecento_date_01
    { romance_result == "negative":
        # speaker: heroine
        That alone could be anyone's name. Maybe today I'll just say my name out loud.
    - else:
        # speaker: heroine
        You'll remember a stroke you can't even read? Hehe, I like that way of taking it home.
    }
    -> join_2

* [“Disappearing is part of the art.” # option: second_playful]
    # profile: playful
    # memory: sound_memory_novecento_date_01
    { romance_result == "negative":
        # speaker: heroine
        It's embarrassing when you call it “art” so fast. I just want to play.
    - else:
        # speaker: heroine
        I found one more artist. Then putting it away takes one second. I drop my hand, and it's over.
    }
    -> join_2

= join_2
{ relationship_tone_after == "romantic_tension" || relationship_tone_after == "guarded_attraction":
# speaker: narrator
She left the last curve of her name between you two.
}
# speaker: narrator
When she dropped her hand, only the neon was shining. Without a word, you each added the last stroke.
-> END
