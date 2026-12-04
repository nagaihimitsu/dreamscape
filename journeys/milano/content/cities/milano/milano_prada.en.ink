INCLUDE modules.ink
-> DONE

// プラダ財団の場所のファイル（2026-11-13 に1場面1ファイルから移した）。
// デート。

::: destination milano_fondazione_prada
name: Fondazione Prada
description: Walk through an old distillery and spaces for contemporary art.
background: milano_fondazione_prada_date
:::

::: date milano_fondazione_prada_date_01
kind: normal
destination: milano_fondazione_prada
title: Blame It on the Gold
description: In front of the golden building at Fondazione Prada, you start talking about a bright outfit she once chose herself.
min_romance_stage: 1
min_affection: 0
when: episode milano_last_supper_episode
allow_after_ending: true
reward_only_once: true
background: milano_fondazione_prada_date
repeatable: false
needs_deferred: false
choice_count: 2
effect_count: 2
:::

::: memory sound_memory_fondazione_prada_date_01
title: Blame It on the Gold
description: In front of the golden walls, you talked about the clothes she wants to wear.
:::

// デート（本筋）。
// 恋愛の選択は、選択肢のすぐ下の # profile:（と # memory:）。もとの 1場面1ファイルの # effect: と同じ噛み合いと思い出。
=== milano_fondazione_prada_date_01 ===
# scene: date
# title: Blame It on the Gold
# background: milano_fondazione_prada_date
# speaker: narrator
Fondazione Prada is in an old distillery. In front of the golden building, she took off her jacket, then put it right back on.
# speaker: heroine
I once bought a bright yellow coat. I never wore it outside, not once. Next to this place, it might have looked pretty plain.
# speaker: player
Did you return it?
# speaker: heroine
# emotion: smile
I couldn't. I wore it too much at home.
{
- relationship_tone == "strained" || relationship_tone == "reserved":
# speaker: narrator
She buttoned her jacket all the way to the top.
- relationship_tone == "romantic_tension" || relationship_tone == "warm":
# speaker: narrator
She held her sleeve next to your jacket to compare the colors.
}

* [“So it was the star of your home.” # option: first_playful]
    # profile: playful
    { romance_result == "negative":
        # speaker: heroine
        Is that funny? I really did want to wear it outside.
    - else:
        # speaker: heroine
        Yes! I did take it off for meals. Very special treatment.
    }
    -> join_1

* [“What do you like about that color?” # option: first_attentive]
    # profile: attentive
    { romance_result == "negative":
        # speaker: heroine
        It's not like I can only buy it if I have a reason, right? I just liked it.
    - else:
        # speaker: heroine
        It makes the kitchen bright in the morning. Just from me walking through.
    }
    -> join_1

* [“I want to see you wearing it.” # option: first_bold]
    # profile: bold
    { romance_result == "negative":
        # speaker: heroine
        If I have to show it, I might not be able to wear it again. Wait until I come out in it on my own.
    - else:
        # speaker: heroine
        Just once, when we get home. After you see it, no saying “Wow, it really stands out.”
    }
    -> join_1

= join_1
# speaker: narrator
Under the golden outside, the shape of the old building was still there. She stood next to the wall, like she was comparing shoulders with it.
# speaker: heroine
They say old buildings and new buildings stand side by side here. So the golden one was here from the start.
The days I want to stand out and the days I don't want to be seen can come on the same day, huh.

* [Stand next to her and stand out together. # option: second_bold]
    # profile: bold
    # memory: sound_memory_fondazione_prada_date_01
    { romance_result == "negative":
        # speaker: heroine
        Today I'll try standing alone. Don't take a picture yet, okay?
    - else:
        # speaker: heroine
        Come here. Now we share the job of standing out, half each... no, maybe it's twice as much now.
    }
    -> join_2

* [“I'll only look at the parts I want to see.” # option: second_attentive]
    # profile: attentive
    # memory: sound_memory_fondazione_prada_date_01
    { romance_result == "negative":
        # speaker: heroine
        It would be even better if you asked what I want to show you, too.
    - else:
        # speaker: heroine
        Then the sleeves first. On that coat, just the cuffs were a different yellow.
    }
    -> join_2

* [“I'd start wearing it in the evening.” # option: second_honest]
    # profile: honest
    # memory: sound_memory_fondazione_prada_date_01
    { romance_result == "negative":
        # speaker: heroine
        Hiding it at night feels a little unfair, too. If I wear it, I want a sunny day.
    - else:
        # speaker: heroine
        Because it slowly turns into night? Good idea. Maybe I'll start with one train stop in the evening.
    }
    -> join_2

= join_2
# speaker: narrator
On the way back, she folded up her cuff once. Just a thin line of the inside color showed.
{ relationship_tone_after == "romantic_tension" || relationship_tone_after == "guarded_attraction":
# speaker: narrator
After walking for a while, a little more of that inside color was showing than before.
}
-> END
