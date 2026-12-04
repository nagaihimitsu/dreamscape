INCLUDE modules.ink
-> DONE

// ナヴィリオ地区の場所のファイル（2026-11-13 に1場面1ファイルから移した）。
// デート。

::: destination milano_naviglio_night
name: The Navigli at night
description: From a bridge over the canal, watch the moving lights and the life of the city.
background: milano_night_landmark
:::

::: date milano_night_01
kind: normal
title: Walking Off the Beat
description: At night in the Navigli, your walking speeds don't match. She tells you why.
min_romance_stage: 1
min_affection: 0
when: episodes milano >= 1
reward_only_once: true
background: milano_night_landmark
repeatable: false
needs_deferred: false
choice_count: 2
effect_count: 2
allow_after_ending: true
destination: milano_naviglio_night
:::

::: memory sound_memory_night_01
title: Walking Off the Beat
description: You stopped before the bridge and chose a pace of your own.
:::

// デート（本筋）。
// 恋愛の選択は、選択肢のすぐ下の # profile:（と # memory:）。もとの 1場面1ファイルの # effect: と同じ噛み合いと思い出。
=== milano_night_01 ===
# scene: date
# title: Walking Off the Beat
# background: milano_night_landmark
# speaker: narrator
Night in the Navigli. Voices from the other bank came across the water. Only the footsteps beside you were sometimes half a beat late.
# speaker: heroine
I've been trying to match your steps for a while. Now I forgot how to walk.
# speaker: player
# reaction: heroine,exasperated,sigh
No wonder your right foot looked so proud of itself.
# speaker: heroine
# emotion: exasperated
You saw that? You should have told me!
Some buildings by the canal have a shared hallway that connects the doors of the homes. I can't stop looking at the windows.
{
- relationship_tone == "strained" || relationship_tone == "reserved":
# speaker: narrator
She walked with room for one person between her and the edge of the water.
- relationship_tone == "romantic_tension" || relationship_tone == "warm":
# speaker: narrator
Only when your footsteps matched for a moment did she look at your hand.
}

* [“Let's race. Just three steps.” # option: first_playful]
    # profile: playful
    { romance_result == "negative":
        # speaker: heroine
        If we race, I'll try way too hard. Today I want to go slow.
    - else:
        # speaker: heroine
        Three steps? I'll win. Look, the one who said “ready” is already a step ahead.
    }
    -> join_1

* [“Try walking ahead of me.” # option: first_attentive]
    # profile: attentive
    { romance_result == "negative":
        # speaker: heroine
        Going first is a little embarrassing. Stay with me, and if I get slow, just let me be slow.
    - else:
        # speaker: heroine
        Then, about here. I always get slow on the canal side.
    }
    -> join_1

* [“We can walk side by side with different steps.” # option: first_honest]
    # profile: honest
    { romance_result == "negative":
        # speaker: heroine
        That's easy to say, but I keep looking at the feet next to me.
    - else:
        # speaker: heroine
        I wanted to try that. If we get out of step, let's wait for each other at the bridge.
    }
    -> join_1

= join_1
# speaker: narrator
Just before the bridge, she stopped. You thought she was going around a group drinking on the street, but she was looking past the railing.
# speaker: heroine
Did you think I was slow because I'm tired?

* [“A little, yes.” # option: second_honest]
    # profile: honest
    # memory: sound_memory_night_01
    { romance_result == "negative":
        # speaker: heroine
        A little, huh. ...I'm not tired. Right now, I just want to look at the water from the bridge.
    - else:
        # speaker: heroine
        Half right. I'm tired, and I don't want to go back yet.
    }
    -> join_2

* [“You didn't want to go back so soon?” # option: second_bold]
    # profile: bold
    # memory: sound_memory_night_01
    { romance_result == "negative":
        # speaker: heroine
        Don't run ahead of my feelings. When I want to say it, I'll say it myself.
    - else:
        # speaker: heroine
        ...That's not fair, you saying it first. Yes. A little longer.
    }
    -> join_2

* [Sit down and wait for her answer. # option: second_attentive]
    # profile: attentive
    # memory: sound_memory_night_01
    { romance_result == "negative":
        # speaker: heroine
        Can you stand next to me instead of sitting? I think that light is about to go out.
    - else:
        # speaker: heroine
        Thanks. The moment I sat down, I got enough energy for one more walk around. Now what do we do?
    }
    -> join_2

= join_2
{ relationship_tone_after == "romantic_tension" || relationship_tone_after == "guarded_attraction":
# speaker: narrator
On the bridge, you couldn't hear either of your footsteps.
}
# speaker: narrator
Down from the bridge, the two of you turned the same corner at different speeds.
-> END

::: destination milano_navigli
name: The Navigli
description: Walk along the canal and stop by a small lane where old washing places remain.
background: milano_navigli_date
:::

::: date milano_navigli_date_01
kind: normal
destination: milano_navigli
title: Just One Glove
description: On Vicolo dei Lavandai, you don't agree on how to wait for someone's lost glove.
min_romance_stage: 1
min_affection: 0
when: episode milano_castello_episode
allow_after_ending: true
reward_only_once: true
background: milano_navigli_date
repeatable: false
needs_deferred: false
choice_count: 2
effect_count: 2
:::

::: memory sound_memory_navigli_date_01
title: Just One Glove
description: By the stone washing place, you waited for the owner to come back.
:::

// デート（本筋）。
// 恋愛の選択は、選択肢のすぐ下の # profile:（と # memory:）。もとの 1場面1ファイルの # effect: と同じ噛み合いと思い出。
=== milano_navigli_date_01 ===
# scene: date
# title: Just One Glove
# background: milano_navigli_date
# speaker: narrator
Near the stone washing place in Vicolo dei Lavandai, a child's red glove lay on the ground. She picked it up and stopped, still crouching.
# speaker: heroine
I want to hang it where people can see it from far away. But a child's eyes are down here, aren't they?
Long ago, people doing laundry brought water to these slanted stones. If I put the glove here, will it get wet?
# speaker: player
The place that's easy for us to see isn't always the best, huh.
{
- relationship_tone == "strained" || relationship_tone == "reserved":
# speaker: narrator
She held only the dry part of the glove.
- relationship_tone == "romantic_tension" || relationship_tone == "warm":
# speaker: narrator
# reaction: heroine,smile
You crouched down next to her, and she laughed as your heads almost bumped.
}

* [Hold it down low and wait. # option: first_attentive]
    # profile: attentive
    { romance_result == "negative":
        # speaker: heroine
        I can do this alone. Go a little ahead and look for someone with one cold hand.
    - else:
        # speaker: heroine
        I'll stay next to you. With both of us down like this, we look like we're hiding something, though.
    }
    -> join_1

* [“Let's look for someone with one cold hand.” # option: first_playful]
    # profile: playful
    { romance_result == "negative":
        # speaker: heroine
        Instead of guessing just by looking, I want to check the way we came.
    - else:
        # speaker: heroine
        Good idea. ...That person has only one hand in a pocket. Oh, it's a grown-up.
    }
    -> join_1

* [Pick a spot together where it's easy to find. # option: first_honest]
    # profile: honest
    { romance_result == "negative":
        # speaker: heroine
        I want to hand it over right here. Can we wait a little?
    - else:
        # speaker: heroine
        Yes. That's better than carrying it far away on our own.
    }
    -> join_1

= join_1
# speaker: narrator
The stones of the washing place still had the slant from the days when people worked there. She put her hand at the same height.
# speaker: narrator
From the end of the lane, a parent and child came back, looking at the ground. Only one of the child's hands was bare.
# speaker: heroine
We found the owner. But I don't want to stand up. From down here, the water is a slightly different color.

* [“Let me borrow your view.” # option: second_playful]
    # profile: playful
    # memory: sound_memory_navigli_date_01
    { romance_result == "negative":
        # speaker: heroine
        Don't copy me and fall over. Let's look from a dry spot.
    - else:
        # speaker: heroine
        It's free to borrow. When you give it back, put your hands on your knees and go slowly.
    }
    -> join_2

* [“I'm glad we could wait.” # option: second_honest]
    # profile: honest
    # memory: sound_memory_navigli_date_01
    { romance_result == "negative":
        # speaker: heroine
        I wanted to wait a little longer. Not for the glove. For this view.
    - else:
        # speaker: heroine
        Yes. I'm actually bad at waiting and doing nothing. Thanks for staying with me.
    }
    -> join_2

* [Stand up first and give her a hand. # option: second_bold]
    # profile: bold
    # memory: sound_memory_navigli_date_01
    { romance_result == "negative":
        # speaker: heroine
        It's okay, I can stand by myself. It's easier when there's space next to me.
    - else:
        # speaker: heroine
        Thank you. ...I held on tighter than I meant to.
    }
    -> join_2

= join_2
{ relationship_tone_after == "romantic_tension" || relationship_tone_after == "guarded_attraction":
# speaker: narrator
As she stood up, she pointed at the sand on your knee.
}
# speaker: narrator
When {heroine_name} held out the glove, the child put it on right there.
# speaker: narrator
The child walked away, a red glove on each hand, swinging. The two of you took the path close to the water.
-> END
