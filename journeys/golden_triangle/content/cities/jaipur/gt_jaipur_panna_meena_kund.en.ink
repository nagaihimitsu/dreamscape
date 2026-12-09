INCLUDE modules.ink
-> DONE

// パンナー・ミーナー・カ・クンドのデート（二人きり。噛み合いの選択は2回）。
// 旅で会った人たちの噂話をする。噂の中身は、遊んだデートや回の記録で変わる（全部は出さず、数件に絞る）。
// 階段を下りられるかどうかは確かめられていないので、二人は井戸のふちに座るだけにする。

::: destination jaipur_panna_meena_kund
name: Panna Meena ka Kund
description: A stepwell in Amber.
background: gt_bg_jaipur_panna_meena_kund
:::

::: date gt_jaipur_date_panna_meena_kund
kind: normal
title: A Literal Well-Side Chat
description: At the edge of a stepwell with crossing stairs, you gossip about the people you met on the trip.
clear_title: The Gossip Left at the Bottom of the Well
clear_description: At the edge of a stepwell with crossing stairs, you gossiped about the people you met on the trip. The last gossip was about the two of you.
min_romance_stage: 1
destination: jaipur_panna_meena_kund
reward_only_once: true
background: gt_bg_jaipur_panna_meena_kund
min_affection: 0
repeatable: false
needs_deferred: false
choice_count: 2
effect_count: 2
allow_after_ending: true
:::

::: memory gt_jaipur_date_panna_meena_kund_memory
title: A Literal Well-Side Chat
description: At the edge of a well you can't climb back from by the same steps, the trip's gossip. The last gossip was about the two of you.
:::

// 【3】
=== gt_jaipur_date_panna_meena_kund ===
# scene: date
# title: A Literal Well-Side Chat
# when: count jaipur_stories >= 1
# hint: After finishing one sight in Jaipur
# background: gt_bg_jaipur_panna_meena_kund
# speaker: narrator
On the edge of the town of Amber, a square hole opened deep in the ground.
# speaker: narrator
Panna Meena ka Kund. A sixteenth-century stepwell for collecting rainwater.
Fine stairs crossed each other at angles and filled the walls on three sides.
# speaker: narrator
From above, it was as neat as a pattern, and the more you followed it with your eyes, the less you knew which step went where.
# speaker: heroine
# reaction: heroine,surprised_big,dizzy
# voice: gt_jaipur_date_panna_meena_kund_001
# photo: gt_album_j082 # photo_caption: Dizzy From the Crossing Stairs
My head is spinning. They all look like the same stairs. Where do you go down, and where do you end up?
# speaker: narrator
There is a legend about this well. You cannot climb back up by the same stairs you went down.
# speaker: heroine
# voice: gt_jaipur_date_panna_meena_kund_002
It's true. Even if I follow it one step at a time with my eyes, I can't get back to the first step. Once you go down, you have to come back by another way.
# speaker: narrator
The two of you sat down in the shade at the edge of the well.
# speaker: narrator
Long ago, the women of the village gathered here to draw water, and while they did, they shared stories of their homes and rumors of the town.
# speaker: heroine
# emotion: teasing
# voice: gt_jaipur_date_panna_meena_kund_003
So it was literally a chat by the well. In Japanese we say “idobata kaigi,” a meeting at the edge of the well, and here they really did it.
# speaker: heroine
# voice: gt_jaipur_date_panna_meena_kund_004
# photo: gt_album_j083 # photo_caption: Well-Side Gossip in the Shade
Hey, let's do it. Gossip by the well. Rumors about the people we met on this trip. Not mean ones, just wild guesses.
* [“Start with Samir.” # option: gossip_samir]
    # profile: playful
    # memory: gt_jaipur_date_panna_meena_kund_memory
    { romance_result == "negative":
        # speaker: heroine
        # emotion: exasperated
        # recall: gt_album_a002
        # voice: gt_jaipur_date_panna_meena_kund_005
        Samir... If I remember him, there will be more misunderstandings. I bet he practices folding swans every night.
    - else:
        # speaker: heroine
        # reaction: heroine,teasing_big,music
        # recall: gt_album_a002
        # voice: gt_jaipur_date_panna_meena_kund_006
        I'm sure he practices folding swans every night. I bet he changes the angle of the neck for every new guest.
    }
    # speaker: narrator
    He was the manager who had put out a “Honeymoon Special” swan at the inn in Agra.
* [“Next, Kamla.” # option: gossip_kamla]
    # profile: honest
    # memory: gt_jaipur_date_panna_meena_kund_memory
    { romance_result == "negative":
        # speaker: heroine
        # emotion: serious
        # voice: gt_jaipur_date_panna_meena_kund_007
        Gossip about Kamla is a little scary. ...I feel like she can hear it.
    - else:
        # speaker: heroine
        # emotion: teasing
        # voice: gt_jaipur_date_panna_meena_kund_008
        I bet that on the very day she arrived in Jaipur, she was already bargaining with someone. Like a driver. In thirty seconds.
    }
    # speaker: narrator
    Kamla, whom you met in an alley in Delhi, had already moved to her son's house in Jaipur.
* [“You go first.” # option: gossip_you_first]
    # profile: attentive
    # memory: gt_jaipur_date_panna_meena_kund_memory
    { romance_result == "negative":
        # speaker: heroine
        # emotion: worried
        # voice: gt_jaipur_date_panna_meena_kund_009
        Me? ...Well, I'm the one who started it. Um...
    - else:
        # speaker: heroine
        # voice: gt_jaipur_date_panna_meena_kund_010
        Me? Then...
    }
    # speaker: heroine
    # voice: gt_jaipur_date_panna_meena_kund_033
    Aman. Every night he practices the words he'll say to his bride, in front of a mirror, thirty times.
    # speaker: heroine
    # voice: gt_jaipur_date_panna_meena_kund_034
    Because Kamla told him, “Say it in words every day.”
    # speaker: narrator
    He was Kamla's grandson, the groom who had invited you to his wedding.
-
# speaker: heroine
# voice: gt_jaipur_date_panna_meena_kund_012
And then...
{
- cond("flag gt_delhi_suresh_encouraged"):
    # speaker: heroine
    # emotion: teasing
    # voice: gt_jaipur_date_panna_meena_kund_013
    Suresh and Mina. I'm sure they meet outside the laughing club now too. I bet he picks a different color of rose every time.
    # speaker: narrator
    They were the former inspector you met at Humayun's Tomb, and his college classmate who sat next to him at the laughing club.
- cond("done gt_delhi_main_humayun_tomb_battle"):
    # speaker: heroine
    # emotion: teasing
    # voice: gt_jaipur_date_panna_meena_kund_014
    Suresh. Right about now, he's walking with the rose in his breast pocket, hiding it behind a newspaper.
    # speaker: narrator
    He was the former inspector who had been questioning his niece and her classmate at Humayun's Tomb.
}
{ cond("done gt_agra_main_taj_mahal_battle"):
    # speaker: heroine
    # voice: gt_jaipur_date_panna_meena_kund_031
    Nikhil turns even the wedding plans into thirty slides.
    # speaker: heroine
    # voice: gt_jaipur_date_panna_meena_kund_032
    And Tanvi is telling him, “Next time, let's decide the place together, from the start.”
    # speaker: narrator
    The two who missed their chance to bring out the ring on the bench at the Taj Mahal.
}
{
- cond("date gt_agra_date_guru_ka_taal"):
    # speaker: heroine
    # voice: gt_jaipur_date_panna_meena_kund_016
    Harbans will never stay a car washer in Canada. By the third day, I bet he's rewriting the dispatch table of his son's company.
    # speaker: narrator
    He was the man you met at the diner at Guru ka Taal, who had driven a truck for forty years.
- cond("date gt_agra_date_mehtab_bagh"):
    # speaker: heroine
    # voice: gt_jaipur_date_panna_meena_kund_017
    Sonia will be a state representative in ten years. And her photo fee will be much higher.
    # speaker: narrator
    The twelve-year-old captain on the empty lot outside Mehtab Bagh.
- else:
    # speaker: heroine
    # voice: gt_jaipur_date_panna_meena_kund_018
    The people who gave us directions. All of them pointing in different directions. Right now, I bet they're confidently sending the next tourists the wrong way too.
}
# speaker: narrator
# se: pigeon_flutter
# photo: gt_album_j084 # photo_caption: One Pigeon Along the Slanting Stairs
From the bottom of the well, one pigeon flew up along the slanting stairs.
# speaker: heroine
# emotion: teasing
# voice: gt_jaipur_date_panna_meena_kund_019
Then, the last rumor. What do you think everyone says about us?
* [“Samir's notebook has something new written in it again.” # option: rumor_newlyweds]
    # profile: playful
    { romance_result == "negative":
        # speaker: heroine
        # emotion: exasperated
        # voice: gt_jaipur_date_panna_meena_kund_020
        Enough about that... Don't chase me all the way here.
    - else:
        # speaker: heroine
        # reaction: heroine,exasperated,sigh
        # voice: gt_jaipur_date_panna_meena_kund_021
        I gave up on that. It feels like every time I correct it, the story only gets bigger.
    }
* [“Kamla said, ‘A good man stays quiet.’” # option: rumor_kamla_words]
    # profile: honest
    { romance_result == "negative":
        # speaker: heroine
        # emotion: worried
        # voice: gt_jaipur_date_panna_meena_kund_022
        ...Was that a compliment? I still don't know.
    - else:
        # speaker: heroine
        # reaction: heroine,teasing,music
        # voice: gt_jaipur_date_panna_meena_kund_023
        I think that was a compliment, probably. Kamla's compliments are hard to understand.
    }
* [“Everyone already thinks we're a pair.” # option: rumor_a_pair]
    # profile: bold
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,surprised,sweat
        # voice: gt_jaipur_date_panna_meena_kund_024
        D-do we look like that? Rumors go ahead on their own, and that's a problem.
    - else:
        {
        - cond("couple"):
            # speaker: heroine
            # reaction: heroine,shy,heart
            # voice: gt_jaipur_date_panna_meena_kund_025
            # photo: gt_album_j085 # photo_caption: “We are a pair.”
            ...We are a pair. It's not a rumor. It's the truth.
        - cond("stage >= 3"):
            # speaker: heroine
            # reaction: heroine,shy_deep,blush
            # voice: gt_jaipur_date_panna_meena_kund_026
            ...Hehe. I thought so a little too. The rumor is walking ahead of us.
        - else:
            # speaker: heroine
            # reaction: heroine,surprised,blush
            # voice: gt_jaipur_date_panna_meena_kund_027
            Do we look like that? We've spent so much time together. Rumors are fast.
        }
    }
-
# speaker: heroine
# voice: gt_jaipur_date_panna_meena_kund_028
Maybe a rumor is the truth seen from outside. Before we put it into words, the people around us already did.
# speaker: narrator
She looked down once more at the crossing stairs. A well you can only climb out of by a different way than you came down.
# speaker: heroine
# emotion: smile
# voice: gt_jaipur_date_panna_meena_kund_029
# photo: gt_album_j086 # photo_caption: Let's Leave It at the Bottom of the Well
Let's leave all the gossip we heard here at the bottom of the well. And take home only our own.
-> END
