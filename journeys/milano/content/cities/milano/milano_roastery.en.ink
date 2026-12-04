INCLUDE modules.ink
-> DONE

// スターバックス・ロースタリーの場所のファイル（2026-11-13 に1場面1ファイルから移した）。
// デート。

::: destination milano_starbucks_roastery
name: Starbucks Reserve Roastery
description: Watch the roasting in a building that was once a post office.
background: milano_starbucks_roastery_date
:::

::: date milano_cafe_01
title: It Gets Good When It Cools
description: At the Roastery, you envy her cup, so the two of you decide the order of tasting together.
min_romance_stage: 1
when: episodes milano >= 1
reward_only_once: true
background: milano_starbucks_roastery_date
kind: normal
min_affection: 0
repeatable: false
needs_deferred: false
choice_count: 2
effect_count: 2
allow_after_ending: true
destination: milano_starbucks_roastery
:::

::: memory sound_memory_cafe_01
title: It Gets Good When It Cools
description: Watching the roast, you each chose the cup you wanted to drink.
:::

// デート（本筋）。
// 恋愛の選択は、選択肢のすぐ下の # profile:（と # memory:）。もとの 1場面1ファイルの # effect: と同じ噛み合いと思い出。
=== milano_cafe_01 ===
# scene: date
# title: It Gets Good When It Cools
# background: milano_starbucks_roastery_date
# speaker: narrator
# reaction: heroine,worried,sweat
While you were watching the roasting at the Roastery, her small cup came first. She brought her nose close and looked a little troubled.
# speaker: heroine
I really love the steam. Drinking it... I can't trust my tongue yet.
# speaker: player
You don't like hot drinks?
# speaker: heroine
Hot things burn my tongue, but I want to drink it when it smells the best. Not a great hobby for me.
They say the beans go through those clear tubes before roasting. Maybe it'll cool down while I follow them with my eyes.
{
- relationship_tone == "strained" || relationship_tone == "reserved":
# speaker: narrator
She turned the handle of the cup toward herself.
- relationship_tone == "romantic_tension" || relationship_tone == "warm":
# speaker: narrator
Your cup came too. She set the two side by side, then quietly turned the handle toward you.
}

* [“Should I give a play-by-play of your first sip?” # option: first_playful]
    # profile: playful
    { romance_result == "negative":
        # speaker: heroine
        If you do that, I might just gulp it down. Wait a second.
    - else:
        # speaker: heroine
        # emotion: teasing
        The game hasn't started yet. The player's tongue is still making a calm decision.
    }
    -> join_1

* [“Let's watch the roasting until it cools.” # option: first_attentive]
    # profile: attentive
    { romance_result == "negative":
        # speaker: heroine
        If we leave our seats now, I might miss the perfect moment. I want to wait here.
    - else:
        # speaker: heroine
        Sounds good. Every time the beans turn over there, the smell seems to change direction.
    }
    -> join_1

* [“I should have ordered the same thing.” # option: first_honest]
    # profile: honest
    { romance_result == "negative":
        # speaker: heroine
        I don't know if I like it yet, either. Wait a little before you decide.
    - else:
        # speaker: heroine
        Let's trade one sip each later. I want to compare.
    }
    -> join_1

= join_1
# speaker: narrator
When she could finally drink it, her eyes went round. She drank some of the water next to her and tasted it again.
# speaker: heroine
It's more sour than I thought. But it's not that I don't like it. What do you call this feeling?

* [“A taste that wants one more sip.” # option: second_honest]
    # profile: honest
    # memory: sound_memory_cafe_01
    { romance_result == "negative":
        # speaker: heroine
        Hmm. I'll decide about one more sip myself. Right now it's the water's turn.
    - else:
        # speaker: heroine
        That's it. I haven't decided if it's good, but my cup is already going up.
    }
    -> join_2

* [“Let's share what we think later.” # option: second_attentive]
    # profile: attentive
    # memory: sound_memory_cafe_01
    { romance_result == "negative":
        # speaker: heroine
        I'll forget if it's later. I want to say it now, while my face is still funny.
    - else:
        # speaker: heroine
        Okay. If you tell me first, I'll start looking for that taste.
    }
    -> join_2

* [“Your face already says it.” # option: second_bold]
    # profile: bold
    # memory: sound_memory_cafe_01
    { romance_result == "negative":
        # speaker: heroine
        I can't think about the taste if you're watching my face. Look at the cup instead.
    - else:
        # speaker: heroine
        Was it that clear? Then I'm definitely watching you when you drink.
    }
    -> join_2

= join_2
{ relationship_tone_after == "romantic_tension" || relationship_tone_after == "guarded_attraction":
# speaker: narrator
Your cups touched lightly. Before pulling hers back, she looked at you just once.
}
# speaker: narrator
As you were leaving, she looked into the bottom of her cup again. She tasted the one last drop herself.
-> END

::: date milano_starbucks_roastery_date_01
kind: normal
destination: milano_starbucks_roastery
title: The Souvenir We Didn't Buy
description: At the Roastery, a game of guessing each other's taste goes in a direction no one expected.
min_romance_stage: 1
min_affection: 0
when: episode milano_galleria_episode
allow_after_ending: true
reward_only_once: true
background: milano_starbucks_roastery_date
repeatable: false
needs_deferred: false
choice_count: 2
effect_count: 2
:::

::: memory sound_memory_starbucks_roastery_date_01
title: The Souvenir We Didn't Buy
description: You chose a scent you wanted to take home.
:::

// デート（本筋）。
// 恋愛の選択は、選択肢のすぐ下の # profile:（と # memory:）。もとの 1場面1ファイルの # effect: と同じ噛み合いと思い出。
=== milano_starbucks_roastery_date_01 ===
# scene: date
# title: The Souvenir We Didn't Buy
# background: milano_starbucks_roastery_date
# speaker: narrator
Watching the hands of people choosing beans, she turned both of her pockets inside out. One bit of lint fell out.
# speaker: heroine
I'm not buying beans today. On a day I don't buy, I can choose the one I like without looking at the price.
# speaker: player
Then which one would you choose for me?
# speaker: heroine
Wait. I want the person I'm guessing for to help, too.
{
- relationship_tone == "strained" || relationship_tone == "reserved":
# speaker: narrator
She carefully fixed the tops of her pockets.
- relationship_tone == "romantic_tension" || relationship_tone == "warm":
# speaker: narrator
She pretended to look into your pockets, too.
}

* [“My hint: I sleep late.” # option: first_playful]
    # profile: playful
    { romance_result == "negative":
        # speaker: heroine
        Sleeping late doesn't tell me a taste. Can I ask what breakfast you like first?
    - else:
        # speaker: heroine
        Then let's find a smell that can wake you up. The coffee can do that, and I'll go back to sleep.
    }
    -> join_1

* [“First, I'll guess what you like.” # option: first_bold]
    # profile: bold
    { romance_result == "negative":
        # speaker: heroine
        I want to decide for myself before you guess. Wait for my turn a little.
    - else:
        # speaker: heroine
        Go ahead. You can change your answer after looking at my face only once.
    }
    -> join_1

* [“Let's share why we chose them.” # option: first_attentive]
    # profile: attentive
    { romance_result == "negative":
        # speaker: heroine
        I don't know if I can explain why. Today, can I choose by smell only?
    - else:
        # speaker: heroine
        I agree. A souvenir with a reason on it, not a price tag.
    }
    -> join_1

= join_1
# speaker: narrator
In a spot where you could see the roasting, she moved a little closer to the sweet smell.
# speaker: heroine
They say this place used to be a post office. I wish they could mail the smell, too.
So what did you really want me to choose? The beans? Or the time spent thinking?

* [“You caught me. The time.” # option: second_honest]
    # profile: honest
    # memory: sound_memory_starbucks_roastery_date_01
    { romance_result == "negative":
        # speaker: heroine
        I see. I really wanted to find a taste you'd like.
    - else:
        # speaker: heroine
        Me too. I thought about it properly, so empty pockets today are a big success.
    }
    -> join_2

* [“A taste that goes with lint.” # option: second_playful]
    # profile: playful
    # memory: sound_memory_starbucks_roastery_date_01
    { romance_result == "negative":
        # speaker: heroine
        Let's wash that off. I'm choosing seriously right now.
    - else:
        # speaker: heroine
        That lint has traveled the longest. It got a souvenir before its owner did.
    }
    -> join_2

* [“Just for today, I'll take my answer home.” # option: second_bold]
    # profile: bold
    # memory: sound_memory_starbucks_roastery_date_01
    { romance_result == "negative":
        # speaker: heroine
        Too many secrets make me sad. Tell me, even just a word.
    - else:
        # speaker: heroine
        Then it's homework. Next time I ask, answer in your own words.
    }
    -> join_2

= join_2
{ relationship_tone_after == "romantic_tension" || relationship_tone_after == "guarded_attraction":
# speaker: narrator
She brought her nose close and laughed at the smell left on her jacket.
}
# speaker: narrator
She put her pockets back and left the store. The smell of roasting coffee stayed on her jacket for a while.
-> END
