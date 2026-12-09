INCLUDE modules.ink
-> DONE

// インド門のデート（噛み合いの選択は2回）。
// 写真屋を呼んだときの写真は、デートの後の差し込み（gt_delhi_inserts.ink）で渡す【4】。
// 1回目の3択のフラグ（写真屋 gt_delhi_photo_both_in・アイス gt_delhi_india_gate_ice）で、SNS のモヌの投稿の写真が変わる（stories/posts/delhi.ink）。

::: destination delhi_india_gate
name: India Gate
description: A war memorial gate built in the colonial period. Today it is loved as a public space of the capital.
background: gt_bg_delhi_india_gate
:::

::: date gt_delhi_date_india_gate
kind: normal
title: The Thirteenth Person
description: On the lawn in front of the war memorial gate, a family of twelve from Haryana asks you to take their photo.
clear_title: Fried Bread and an Early Question
clear_description: On the lawn in front of the war memorial gate, you took a photo of a family of twelve from Haryana and looked for the carved names together. As you left, you were given fried bread and an early question from the grandmother.
min_romance_stage: 1
destination: delhi_india_gate
reward_only_once: true
background: gt_bg_delhi_india_gate
min_affection: 0
repeatable: false
needs_deferred: false
choice_count: 2
effect_count: 2
allow_after_ending: true
:::

::: memory gt_delhi_date_india_gate_memory
title: The Thirteenth Person
description: On the lawn at India Gate, one person with a different face joined a stranger family's photo. A grandmother looking for a name, and a family that goes on.
:::

// 【3】
=== gt_delhi_date_india_gate ===
# scene: date
# title: The Thirteenth Person
# when: count delhi_stories >= 1
# hint: After finishing one sight in Delhi
# background: gt_bg_delhi_india_gate
# speaker: narrator
# term: gt_term_tiffin
The lawn in front of India Gate was dotted with mats. Balloon sellers, ice cream carts, families opening silver lunch boxes.
# speaker: narrator
At the foot of the memorial gate for fallen soldiers, the people of Delhi relaxed as if it were their living room on a Sunday.
# speaker: heroine
# reaction: heroine,surprised,question
# voice: gt_delhi_date_india_gate_001
# photo: gt_album_d054 # photo_caption: A picnic at the foot of the memorial gate
I thought a place in front of a memorial would be much quieter. Everyone is having a picnic.
# speaker: narrator
From one of the mats, a boy about sixteen ran over. He held out his phone and said one thing in English.
# speaker: gt_monu
# unnamed
# voice: gt_delhi_date_india_gate_monu_001
Photo, please!
# speaker: narrator
When you looked back, there were twelve people on the mat.
# speaker: narrator
From a grandmother with a bent back to a toddler just learning to walk.
# speaker: narrator
They had come from a village in Haryana for their yearly trip to see Delhi.
# speaker: heroine
# reaction: heroine,exasperated,sweat
# voice: gt_delhi_date_india_gate_002
# photo: gt_album_d055 # photo_caption: Taking twelve people: “too close” # photo_with: gt_monu
Twelve people! Um, please move a little closer. Oh, too close. Grandma is hidden behind Uncle's elbow.
# speaker: narrator
The grandmother beckoned to her with a thin hand.
The boy translated.
# speaker: gt_monu
# cutin: name
# local_word: gt_delhi_word_dadi
# voice: gt_delhi_date_india_gate_monu_002
I'm Monu. Dadi... my grandma says you should get in too. If she takes a photo with a foreigner, she can brag in the village.
# speaker: heroine
# voice: gt_delhi_date_india_gate_003
So honest! But if I get in, there's nobody to take the photo.
* [“I'll take it. You get in.” # option: shoot_for_family]
    # profile: attentive
    # memory: gt_delhi_date_india_gate_memory
    { romance_result == "negative":
        # speaker: heroine
        # emotion: worried
        # voice: gt_delhi_date_india_gate_004
        Just me? ...I wanted to be in it together. No, it's okay. Take it.
    - else:
        # speaker: heroine
        # emotion: shy
        # voice: gt_delhi_date_india_gate_005
        Okay, please. ...If I make a funny face, take it again.
    }
    # speaker: narrator
    She was squeezed in next to the grandmother. The grandmother held her hand and didn't let go.
    # speaker: narrator
    # photo: gt_album_d056 # photo_caption: The Thirteenth Person # photo_show: large # photo_with: gt_monu
    On the screen, a thirteenth person with a different face sat there, looking quite like part of the family.
* [You called the photographer and both got in. # option: hire_photographer]
    # profile: bold
    # memory: gt_delhi_date_india_gate_memory
    # money: -50
    # set: gt_delhi_photo_both_in
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,surprised,sweat
        # voice: gt_delhi_date_india_gate_006
        The two of us together? The family will definitely get the wrong idea.
    - else:
        # speaker: heroine
        # emotion: happy
        # voice: gt_delhi_date_india_gate_007
        Both of us? Yes, that's good. Since we're here.
    }
    # speaker: narrator
    # photo: gt_album_d057 # photo_caption: Calling the photographer, fourteen people
    A photographer who had been walking around the lawn came over with a small printer hanging from his neck.
    # speaker: narrator
    He printed the photos on the spot and sold them one by one.
    # speaker: narrator
    Fourteen people lined up, somebody's child started crying, and they took one more.
* [“I'll go buy ice cream for everyone.” # option: buy_ice]
    # profile: playful
    # memory: gt_delhi_date_india_gate_memory
    # money: -200
    # set: gt_delhi_india_gate_ice
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,exasperated,sigh
        # voice: gt_delhi_date_india_gate_008
        What, now? I have to line up for twelve people by myself?
    - else:
        # speaker: heroine
        # emotion: teasing
        # voice: gt_delhi_date_india_gate_009
        Everyone means fourteen, you know? Go on. I'll keep them lined up.
    }
    # speaker: narrator
    # photo: gt_album_d058 # photo_caption: One person running with ice cream in both hands
    When you came back holding fourteen ice creams, the photo was already taken.
    # speaker: narrator
    She had taken it, and in it were twelve people, and one person running toward them with ice cream in both hands.
-
# speaker: narrator
After the photo, the grandmother looked up at the gate and didn't move. It is a memorial gate for Indian soldiers who fought for the British army and died.
# speaker: narrator
Monu translated, as if it were a bother.
# speaker: gt_monu
# voice: gt_delhi_date_india_gate_monu_013
She says Dadi's grandfather's name is carved on that gate.
# speaker: gt_monu
# voice: gt_delhi_date_india_gate_monu_014
A soldier who died in a faraway country in the First World War. Every year she looks for it, and every year she can't find it.
# speaker: heroine
# emotion: serious
# voice: gt_delhi_date_india_gate_010
Every year... And still, she comes every year.
# speaker: gt_monu
# voice: gt_delhi_date_india_gate_monu_004
Last year she stood in front of the fence for an hour. I got bored. There are thirteen thousand names, and they're too far to read.
# speaker: heroine
# voice: gt_delhi_date_india_gate_011
# photo: gt_album_d059 # photo_caption: Grandma looking up at the gate, not moving # photo_with: gt_monu
...I want to look for it. I think that's what your grandma wants to see, more than a photo.
* [“Let's look for it together.” # option: search_together]
    # profile: attentive
    { romance_result == "negative":
        # speaker: heroine
        # emotion: worried
        # voice: gt_delhi_date_india_gate_012
        Yes. ...But if we look for an hour and don't find it, won't she be even more disappointed?
    - else:
        # speaker: heroine
        # emotion: smile
        # voice: gt_delhi_date_india_gate_013
        Yes. With four eyes, maybe we can get a little closer than last year.
    }
    -> searching
* [“Monu, can't you read it with your phone's zoom?” # option: ask_monu_zoom]
    # profile: playful
    # set: gt_delhi_monu_zoom
    { romance_result == "negative":
        # speaker: gt_monu
        # voice: gt_delhi_date_india_gate_monu_005
        ...My phone's battery is almost dead.
        # speaker: heroine
        # reaction: heroine,exasperated,sweat
        # voice: gt_delhi_date_india_gate_014
        Oh, sorry, I don't mean to force you...
    - else:
        # speaker: gt_monu
        # voice: gt_delhi_date_india_gate_monu_006
        Zoom? ...Oh, I didn't think of that.
    }
    -> searching
* [“Even if we can't find the name, the fact that she came today will stay.” # option: today_counts]
    # profile: honest
    { romance_result == "negative":
        # speaker: heroine
        # emotion: serious
        # voice: gt_delhi_date_india_gate_015
        ...I don't think it's for us to decide. Let's ask your grandma.
    - else:
        # speaker: heroine
        # voice: gt_delhi_date_india_gate_016
        ...Yes. I think that's true too. But she's the one who decides that, isn't she?
    }
    -> not_searching

= searching
# speaker: narrator
Looking up at the gate from outside the fence, it was much taller than you had thought. The names were lined up in tiny letters across the whole wall.
{ cond("flag gt_delhi_monu_zoom"):
    # speaker: narrator
    Monu reluctantly zoomed his phone's camera all the way in.
    # speaker: narrator
    On the screen, the stone letters got bigger, one by one.
    # speaker: narrator
    Before he knew it, he was moving the screen with more passion than anyone.
    # speaker: gt_monu
    # voice: gt_delhi_date_india_gate_monu_007
    Dadi, say the name again. ...Ram Singh. Wait, there's something that looks like it.
- else:
    # speaker: narrator
    She narrowed her eyes and followed the rows of letters with her finger.
    # speaker: narrator
    She could only read the big English headings. Unable to watch, Monu quietly held out his phone.
    # speaker: narrator
    With the zoom, the stone letters came much closer.
    # speaker: gt_monu
    # voice: gt_delhi_date_india_gate_monu_008
    I'm only lending it, okay? Ram Singh, right? Oh, wait.
}
# speaker: narrator
# photo: gt_album_d060 # photo_caption: Zooming in on the stone letters with a phone # photo_with: gt_monu
On the screen, the same name appeared many times. Ram Singh. Ram Singh. Another Ram Singh.
# speaker: heroine
# emotion: surprised_big
# voice: gt_delhi_date_india_gate_017
So many of the same name! Which one is your grandma's grandfather?
# speaker: narrator
When Monu showed her the screen, the grandmother narrowed her eyes and was silent for a while. Then she pointed at the nearest one on the screen.
# speaker: gt_monu
# voice: gt_delhi_date_india_gate_monu_009
# photo: gt_album_d061 # photo_caption: Grandma pointing: “any of them is fine” # photo_with: gt_monu
...She says any of them is fine. They are all somebody's grandfather, so nobody will be angry if she prays to any of them.
# speaker: heroine
# emotion: smile
# voice: gt_delhi_date_india_gate_018
Your grandma is one step ahead.
# speaker: narrator
Monu said quietly, still looking at the phone.
# speaker: gt_monu
# voice: gt_delhi_date_india_gate_monu_010
Next year, I'll get a phone with a better zoom.
-> family_talk

= not_searching
# speaker: heroine
# voice: gt_delhi_date_india_gate_019
Monu, could you ask your grandma something? Ask if she wants to look for the name.
# speaker: narrator
When Monu translated, the grandmother thought a little, then waved her palm slightly, as if to say, enough now.
# speaker: narrator
Then she pointed not at the gate, but at the lawn.
# speaker: gt_monu
# voice: gt_delhi_date_india_gate_monu_011
She says the name was only for until last year. This year she came to watch her great-grandchild run here. ...That's the first I've heard of it.
# speaker: narrator
# photo: gt_album_d062 # photo_caption: A great-grandchild chasing a pigeon
On the lawn, a toddler was chasing a pigeon. The grandmother watched with the same eyes she used to look up at the gate.
# speaker: heroine
# reaction: heroine,surprised,sparkle
# voice: gt_delhi_date_india_gate_020
What she was looking for had changed. Not the name, but what goes on.
-> family_talk

= family_talk
# speaker: narrator
# term: gt_term_achar
As you were leaving, the mothers held out their lunch boxes. Fried bread, and spicy pickles. When you said no, one more was added.
# speaker: gt_monu
# voice: gt_delhi_date_india_gate_monu_012
# photo: gt_album_d063 # photo_caption: “When are you two getting married?” # photo_with: gt_monu
Also, Dadi says to ask you two. When are you getting married? ...Sorry, in my village this is a greeting.
{
- cond("couple"):
    # speaker: heroine
    # emotion: shy_deep
    # voice: gt_delhi_date_india_gate_021
    M-marriage? Not yet. But we are really together. ...You don't have to translate that!
    # speaker: narrator
    # term: gt_term_blessing_hand
    Monu translated everything. The grandmother nodded with satisfaction and put her hand on each of your heads in turn.
- cond("stage >= 3"):
    # speaker: heroine
    # reaction: heroine,teasing,blush
    # voice: gt_delhi_date_india_gate_022
    That's a question I don't know the answer to either. ...Right?
    # speaker: narrator
    The last “right?” was aimed at you, so the grandmother laughed as if it were very funny.
- else:
    # speaker: heroine
    # reaction: heroine,exasperated,sweat
    # voice: gt_delhi_date_india_gate_023
    We won't! We're just traveling together. I answered a greeting with everything I had.
    # speaker: narrator
    The grandmother pretended not to hear and put one more fried bread in her hand.
}
-> END
