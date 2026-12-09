INCLUDE modules.ink
-> DONE

// ジャル・マハルのデート（噛み合いの選択は2回）。
// メヘンディと焼きとうもろこしの代金は、頭の # on_done: で払う（選択のない買い物。合わせた額の案）。
// 模様に隠したものは、その夜と翌朝の宿の差し込み（gt_jaipur_inserts.ink【4】）で見つかる。

::: destination jaipur_jal_mahal
name: Jal Mahal
description: A palace in the middle of Man Sagar Lake.
background: gt_bg_jaipur_jal_mahal
:::

::: date gt_jaipur_date_jal_mahal
kind: normal
title: The Name Hidden in a Palm
description: On a lakeside promenade, you have mehndi drawn. What will you hide in the design? She can't use her hands until it dries, so you get her roasted corn.
clear_title: Both Hands Until They Dry
clear_description: On a lakeside promenade, you had mehndi drawn and hid a name in the design. Until her hands dried, the only way to eat roasted corn was to be fed.
min_romance_stage: 1
destination: jaipur_jal_mahal
reward_only_once: true
background: gt_bg_jaipur_jal_mahal
min_affection: 0
repeatable: false
needs_deferred: false
choice_count: 2
effect_count: 2
allow_after_ending: true
:::

::: memory gt_jaipur_date_jal_mahal_memory
title: The Name Hidden in a Palm
description: Looking at the lake palace, what you hid in the design on your palm. Roasted corn, fed to you by hand.
:::

// 【3】
=== gt_jaipur_date_jal_mahal ===
# scene: date
# title: The Name Hidden in a Palm
# when: count jaipur_stories >= 1
# hint: After finishing one sight in Jaipur
# on_done: money -340
{ cond("time night"):
    # background: gt_bg_jaipur_jal_mahal_night
    # tint: off
    # ambience: amb_night_insects
    # speaker: narrator
    # photo: gt_album_j056 # photo_caption: A Palace Floating on the Lake
    In the middle of the lake, a palace outlined with lights floated. Jal Mahal.
    # speaker: narrator
    A second palace, reflected on the water, trembled every time the wind blew.
- else:
    # background: gt_bg_jaipur_jal_mahal
    # speaker: narrator
    # photo: gt_album_j056 # photo_caption: A Palace Floating on the Lake
    In the middle of the lake, an ochre palace floated. Jal Mahal. A second palace, reflected on the water, trembled every time the wind blew.
}
# speaker: narrator
It was said to have been a lodge for duck hunting. When the lake is full, they say, the lower floors sink under the water.
# term: gt_term_camel
Along the promenade there were roasted corn stalls, camels dressed up for photos, and balloon sellers.
# speaker: narrator
Among them sat a woman with a row of low stools.
# speaker: narrator
In her hand was a thin cone, like a piping bag.
# speaker: gt_farhana
# unnamed
# voice: gt_jaipur_date_jal_mahal_farhana_001
You can't go inside that palace. If you're only looking, your hands are free, right?
# speaker: gt_farhana
# unnamed
# local_word: gt_jaipur_word_mehndi
# term: gt_term_mehndi
# voice: gt_jaipur_date_jal_mahal_farhana_002
How about mehndi? A pattern drawn on the hand with henna. It stays for about two weeks.
# speaker: gt_farhana
# cutin: name
# voice: gt_jaipur_date_jal_mahal_farhana_008
I'm Farhana. Every day on this promenade, I draw on the hands of travelers and local girls.
# speaker: gt_farhana
# voice: gt_jaipur_date_jal_mahal_farhana_009
My dream is to have my own shop someday, with a fan and a mirror.
// 結婚式（フィナーレ）の後にも選べるので、式の前と後で入りの言葉を分ける（2026-12-03）。
{ cond("done gt_jaipur_finale_battle"):
    # speaker: heroine
    # reaction: heroine,surprised,sparkle
    # voice: gt_jaipur_date_jal_mahal_023
    Wow, so pretty! I went to a wedding in this city. I couldn't stop looking at the bride's hands. Could you draw some on me?
    # speaker: gt_farhana
    # term: gt_term_mehndi_name
    # voice: gt_jaipur_date_jal_mahal_farhana_013
    If you saw the bride's hands, you know already. The back of the hand and the palm, both.
- else:
    # speaker: heroine
    # reaction: heroine,surprised,sparkle
    # voice: gt_jaipur_date_jal_mahal_021
    Wow, it's beautiful! I've been invited to a wedding in this town. Could you draw one for me?
    # speaker: gt_farhana
    # term: gt_term_mehndi_name
    # voice: gt_jaipur_date_jal_mahal_farhana_010
    For a wedding, both the back of the hand and the palm.
}
# speaker: gt_farhana
# voice: gt_jaipur_date_jal_mahal_farhana_011
...In a bride's hands, we hide the groom's name inside the pattern.
# speaker: gt_farhana
# voice: gt_jaipur_date_jal_mahal_farhana_012
On the wedding night, the groom has to find it. If he can't, everyone teases him.
# speaker: gt_farhana
# voice: gt_jaipur_date_jal_mahal_farhana_005
# photo: gt_album_j057 # photo_caption: The Mehndi Artist on the Promenade # photo_with: gt_farhana
Would you hide something too?
* [“Hide my name.” # option: hide_my_name]
    # profile: bold
    # memory: gt_jaipur_date_jal_mahal_memory
    # set: gt_jaipur_mehndi_his_name
    { romance_result == "negative":
        # speaker: heroine
        # emotion: surprised_big
        # voice: gt_jaipur_date_jal_mahal_002
        R-really? Doing that in front of people is not fair.
        # speaker: heroine
        # reaction: heroine,shy,blush
        # voice: gt_jaipur_date_jal_mahal_003
        ...But okay. Not because I can't say no. Because I decided it's okay.
        # speaker: narrator
        # emotion: shy
        # photo: gt_album_j059 # photo_caption: Turning Red to the Ears, Holding Out a Hand # photo_with: gt_farhana
        Farhana laughed out loud and raised her cone. She turned red up to her ears and held out her hand.
    - else:
        # speaker: heroine
        # emotion: surprised_big
        # voice: gt_jaipur_date_jal_mahal_004
        What?! That's the bride's thing...
        # speaker: heroine
        # reaction: heroine,teasing,blush
        # voice: gt_jaipur_date_jal_mahal_005
        # photo: gt_album_j059 # photo_caption: Turning Red to the Ears, Holding Out a Hand # photo_with: gt_farhana
        ...Okay. But only if you find it yourself. If you can't, I'll never let you forget it.
    }
* [“You decide.” # option: you_decide]
    # profile: attentive
    # memory: gt_jaipur_date_jal_mahal_memory
    # set: gt_jaipur_mehndi_her_secret
    { romance_result == "negative":
        # speaker: heroine
        # emotion: worried
        # voice: gt_jaipur_date_jal_mahal_006
        Me? That's sudden... No, I've decided. Farhana, come closer.
    - else:
        # speaker: heroine
        # emotion: teasing
        # voice: gt_jaipur_date_jal_mahal_007
        Me? Then come closer, Farhana.
    }
    # speaker: narrator
    # photo: gt_album_j058 # photo_caption: A Whispered Secret # photo_with: gt_farhana
    She whispered something, and Farhana's eyes went round. Then she laughed, as if she couldn't help it.
    # speaker: heroine
    # voice: gt_jaipur_date_jal_mahal_008
    It's a secret. Even if you ask, I won't tell.
* [“Don't hide a name. Just the pattern.” # option: pattern_only]
    # profile: honest
    # memory: gt_jaipur_date_jal_mahal_memory
    { romance_result == "negative":
        # speaker: heroine
        # emotion: worried
        # voice: gt_jaipur_date_jal_mahal_009
        ...I see. Yes, the pattern alone is pretty too.
    - else:
        # speaker: heroine
        # emotion: smile
        # voice: gt_jaipur_date_jal_mahal_010
        Yes. The pattern alone is enough. Pretty is the best, after all.
    }
    # speaker: gt_farhana
    # voice: gt_jaipur_date_jal_mahal_farhana_006
    What a waste. ...Well, fine. It's the customer's choice.
    # speaker: narrator
    Even as she said so, the tip of Farhana's cone stayed oddly long in the middle of the palm.
-
# speaker: narrator
From the tip of the cone, dark brown paste came out in thin lines. Petals. Vines. Peacock feathers.
# speaker: narrator
From wrist to fingertips, sure lines filled her hand in no time.
# speaker: heroine
# voice: gt_jaipur_date_jal_mahal_011
# photo: gt_album_j060 # photo_caption: Not My Own Hand # photo_with: gt_farhana
Amazing. There was no sketch first. My palm is slowly becoming someone else's hand.
# speaker: gt_farhana
# voice: gt_jaipur_date_jal_mahal_farhana_007
Don't touch anything for a while. When it dries, don't wash it with water. Rub it off with your fingers. At first it's orange. After a night, it gets darker.
# speaker: narrator
When it was finished, she held both hands up in front of her chest and could not move.
# speaker: narrator
Right then, the smell of roasted corn passed under her nose.
# speaker: narrator
It was grilled over charcoal and rubbed with salt, lime, and chili.
# speaker: heroine
# emotion: exasperated
# voice: gt_jaipur_date_jal_mahal_012
# photo: gt_album_j061 # photo_caption: I Want to Eat It. But I Can't Use My Hands.
I want to eat it. It's what I want most right now. But I can't use my hands.
# speaker: narrator
You paid Farhana, bought one at the stall, and came back. Her eyes would not leave the corn.
* [Hold it up to her mouth # option: feed_corn]
    # profile: bold
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,shy,sweat
        # voice: gt_jaipur_date_jal_mahal_013
        P-people are watching... Just one bite. Just one.
    - else:
        # speaker: heroine
        # emotion: shy
        # voice: gt_jaipur_date_jal_mahal_014
        ...Thank you. It's a bit embarrassing not to be able to eat by myself. Being fed by someone is probably the first time since I was a child.
    }
    # speaker: narrator
    # emotion: smile
    # photo: gt_album_j062 # photo_caption: Roasted Corn for Someone Who Can't Use Her Hands
    She took a bite and narrowed her eyes. The chili and lime came chasing after.
* [Pull it away a little, on purpose # option: tease_corn]
    # profile: provocative
    { romance_result == "negative":
        # speaker: heroine
        # emotion: exasperated
        # voice: gt_jaipur_date_jal_mahal_015
        Really, stop it now. If I move my hand, the pattern will smear.
        # speaker: narrator
        # emotion: exasperated
        # photo: gt_album_j062 # photo_caption: Roasted Corn for Someone Who Can't Use Her Hands
        When you held it out right away, she was still a little sulky as she took a bite.
    - else:
        # speaker: heroine
        # reaction: heroine,teasing_big,anger
        # voice: gt_jaipur_date_jal_mahal_016
        Mean! When my hands dry, you'd better remember this.
        # speaker: narrator
        # emotion: teasing
        # photo: gt_album_j062 # photo_caption: Roasted Corn for Someone Who Can't Use Her Hands
        On the third try, she was finally allowed a bite. She chewed with the face of a winner.
    }
* [Show her how good it tastes by eating it yourself # option: eat_corn_myself]
    # profile: playful
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,exasperated,gloom
        # voice: gt_jaipur_date_jal_mahal_017
        That's terrible. Really terrible.
    - else:
        # speaker: heroine
        # reaction: heroine,exasperated,gloom
        # voice: gt_jaipur_date_jal_mahal_018
        Terrible... That was the worst thing on this trip. Hehe, but you look like you're enjoying it.
    }
    # speaker: narrator
    # emotion: exasperated
    # photo: gt_album_j062 # photo_caption: Roasted Corn for Someone Who Can't Use Her Hands
    When you held out the other half, she took a bite, still a little sulky.
-
# speaker: narrator
# leave: gt_farhana
# photo: gt_album_j064 # photo_caption: Looking at the Lake With Half-Dry Hands
At the end of the promenade, the two of you looked at the lake. She still held her half-dry hands up in front of her chest.
# speaker: heroine
# voice: gt_jaipur_date_jal_mahal_019
When you can't use your hands, you can't do anything. I'm not used to having things done for me, so it feels strange. But today was a little fun.
{ cond("done gt_jaipur_finale_battle"):
    # speaker: heroine
    # emotion: smile
    # voice: gt_jaipur_date_jal_mahal_022
    I didn't make it in time for the wedding. I wonder if this pattern will last until I go back to Japan. I hope it does.
- else:
    # speaker: heroine
    # emotion: smile
    # voice: gt_jaipur_date_jal_mahal_020
    I wonder if this pattern will last until the night of the wedding. I hope it does.
}
-> END
