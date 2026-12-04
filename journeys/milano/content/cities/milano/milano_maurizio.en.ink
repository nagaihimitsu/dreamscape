INCLUDE modules.ink
-> DONE

// サン・マウリツィオ教会の場所のファイル（2026-11-13 に1場面1ファイルから移した）。
// デート。

::: destination milano_san_maurizio
name: San Maurizio church
description: Look at the wall paintings on each side of the dividing wall on your own, then bring your colors together.
background: milano_san_maurizio_sound
:::

::: date milano_maurizio_date_sound
kind: normal
destination: milano_san_maurizio
title: Look Apart, Meet Here
description: From the two sides of the wall in San Maurizio church, you each bring back one color.
min_romance_stage: 1
min_affection: 0
when: episode milano_castello_episode
allow_after_ending: true
reward_only_once: true
background: milano_san_maurizio_sound
repeatable: false
needs_deferred: false
choice_count: 2
effect_count: 2
:::

::: memory sound_memory_maurizio_date_sound
title: Look Apart, Meet Here
description: You looked at both sides of the wall and each brought back one color.
:::

// デート（本筋）。
// 恋愛の選択は、選択肢のすぐ下の # profile:（と # memory:）。もとの 1場面1ファイルの # effect: と同じ噛み合いと思い出。
=== milano_maurizio_date_sound ===
# scene: date
# title: Look Apart, Meet Here
# background: milano_san_maurizio_sound
# speaker: narrator
Inside San Maurizio church, a wall divides the space in two.
# speaker: narrator
Long ago, ordinary people and the women who lived inside the convent each heard Mass on their own side.
# speaker: heroine
They say there are wall paintings on the other side too, where the nuns were. I wonder what colors they saw.
Shall we look at the paintings separately, remember just one color, and meet here?
# speaker: heroine
I always thought a date meant looking at the same things with someone you like. So I want to try the opposite.
# speaker: player
What if I'm late to meet you?
# speaker: heroine
I think I'll be the late one. I'm saying sorry now.
{
- relationship_tone == "strained" || relationship_tone == "reserved":
# speaker: narrator
She pointed to a spot by the dividing wall, where you'd meet again.
- relationship_tone == "romantic_tension" || relationship_tone == "warm":
# speaker: narrator
As she started to leave first, she gave one small wave.
}

* [“I'll wait, with no set time.” # option: first_attentive]
    # profile: attentive
    { romance_result == "negative":
        # speaker: heroine
        Let's set a little time. When I really start looking, I take forever.
    - else:
        # speaker: heroine
        Thank you. I'll worry less about being quick, and more about really looking.
    }
    -> join_1

* [“Try to guess my color too.” # option: first_playful]
    # profile: playful
    { romance_result == "negative":
        # speaker: heroine
        If I try to guess first, I'll only think about you. I want to see the paintings too.
    - else:
        # speaker: heroine
        Can I remember two? The color I like, and the color you might like. Oh, that's already cheating.
    }
    -> join_1

* [“When we meet, you say hi first.” # option: first_honest]
    # profile: honest
    { romance_result == "negative":
        # speaker: heroine
        I'd like it to be whoever finds the other first. I don't want to decide who waits.
    - else:
        # speaker: heroine
        Okay. I'll tell you as soon as I find you. We're in a church, so in a tiny voice.
    }
    -> join_1

= join_1
# speaker: narrator
You two went to opposite sides of the dividing wall and looked around at the wall paintings.
# speaker: narrator
When she came back to the meeting spot, she said “Blue,” then took a breath.
# speaker: heroine
On the way back I saw another blue, and I lost the first one. But I remember wanting to tell you, fast, as I came back.

* [“Then tell me both colors.” # option: second_attentive]
    # profile: attentive
    # memory: sound_memory_maurizio_date_sound
    { romance_result == "negative":
        # speaker: heroine
        I can't unmix the colors. Is it okay if I just tell you the one I remember now?
    - else:
        # speaker: heroine
        # reaction: heroine,smile,sparkle
        The first was cool. The next was like water in the sun. So I brought back two blues.
    }
    -> join_2

* [“My color is the color of waiting.” # option: second_bold]
    # profile: bold
    # memory: sound_memory_maurizio_date_sound
    { romance_result == "negative":
        # speaker: heroine
        That's not fair. I wanted to hear one you chose from the paintings.
    - else:
        # speaker: heroine
        Then isn't it the color of me making you wait? ...What color? I really want to know.
    }
    -> join_2

* [“Next time, let's find the same blue together.” # option: second_honest]
    # profile: honest
    # memory: sound_memory_maurizio_date_sound
    { romance_result == "negative":
        # speaker: heroine
        Just for today, let's go home with different ones. I'm not lending you my blue just yet.
    - else:
        # speaker: heroine
        Yes. Because we looked separately, now there's a place I want to see together.
    }
    -> join_2

= join_2
{ relationship_tone_after == "romantic_tension" || relationship_tone_after == "guarded_attraction":
# speaker: narrator
When you two came back, your feet stopped on the same floor, facing each other.
}
# speaker: narrator
Outside the church, her voice was finally back to normal.
# speaker: heroine
I want to meet like that again.
-> END
