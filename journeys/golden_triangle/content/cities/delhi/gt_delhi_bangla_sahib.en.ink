INCLUDE modules.ink
-> DONE

// バングラー・サーヒブのデート（噛み合いの選択は2回）。一回目は、主人公がミニゲーム「ローティーを伸ばす」で生地を伸ばし、伸びた形で話が進む（下の注）。
// ハルバンス・シンは、アーグラのグル・カ・タールのデートで息子と一緒に再登場する。

::: destination delhi_bangla_sahib
name: Gurudwara Bangla Sahib
description: A Sikh house of worship, said to be where the eighth Sikh Guru stayed.
background: gt_bg_delhi_bangla_sahib
:::

::: date gt_delhi_date_bangla_sahib
kind: normal
title: The Roti Shaped Like a World Map
description: In the kitchen of a free dining hall, you roll roti with a former truck driver.
clear_title: Saying "Bas" Herself
clear_description: In the kitchen of a free dining hall, you rolled roti. {heroine_name}'s piece baked into the shape of India, and for a second helping of lentil stew, she was able to say "bas" by herself.
min_romance_stage: 1
destination: delhi_bangla_sahib
reward_only_once: true
background: gt_bg_delhi_bangla_sahib
min_affection: 0
repeatable: false
needs_deferred: false
choice_count: 2
effect_count: 2
allow_after_ending: true
:::

::: memory gt_delhi_date_bangla_sahib_memory
title: The Roti Shaped Like a World Map
description: A roti shaped like a map, and no one knows whose stomach it went into. The highway story of a man who drove for forty years.
:::

// 【3】
=== gt_delhi_date_bangla_sahib ===
# scene: date
# title: The Roti Shaped Like a World Map
# when: count delhi_stories >= 1
# hint: After finishing one sight in Delhi
# background: gt_bg_delhi_bangla_sahib
# speaker: narrator
# local_word: gt_delhi_word_gurdwara
# term: gt_term_head_covering
Under the golden dome, people at the entrance were covering their heads with cloth, one after another.
# speaker: narrator
Gurudwara Bangla Sahib.
# speaker: narrator
It is a Sikh place of worship, and here both men and women cover their heads before they go in.
# emotion: happy
She tied the orange cloth, handed out at the entrance, with quick hands. When she saw you wrapping yours in your own way, she couldn't help laughing.
# speaker: heroine
# reaction: heroine,teasing,music
# voice: gt_delhi_date_bangla_sahib_001
# photo: gt_album_d082 # photo_caption: The orange cloth: “much better”
Wait, that's coming loose. Hold still. There. Yes, that looks much better than before.
# speaker: narrator
# term: gt_term_jora_ghar
# term: gt_term_shabad_kirtan
You left your shoes and walked barefoot on the white stone. A song of prayer drifted from the hall inside.
# speaker: narrator
# local_word: gt_delhi_word_langar
# term: gt_term_langar
Beyond it was a huge kitchen. The langar. Every day, it feeds thousands of people. Almost all of the cooking and serving is done by volunteers.
# term: gt_term_dal
# photo: gt_album_d083 # photo_caption: Waved into the big langar kitchen # photo_with: gt_harbans
Beans were boiling in giant pots. In front of long tables, dozens of people stood in rows, silently rolling dough.
# speaker: narrator
One of them, a big old man with a white beard, waved the two of you over.
# speaker: gt_harbans
# unnamed
# term: gt_term_roti
# voice: gt_delhi_date_bangla_sahib_harbans_001
Just watching? Wash your hands and come here. You'll be better at rolling roti than watching it.
# speaker: gt_harbans
# cutin: name
# voice: gt_delhi_date_bangla_sahib_harbans_002
I'm Harbans Singh. For forty years I drove a truck on the big highways across the country. Since I stopped, I roll dough here every day.
# speaker: narrator
# photo: gt_album_d084 # photo_caption: A roti shaped like India # photo_with: gt_harbans
The first one she rolled wasn't round from any side. Harbans lifted it up to the light.
# speaker: gt_harbans
# voice: gt_delhi_date_bangla_sahib_harbans_003
Hm. This is India. Here is Gujarat in the west, and this bump is Bengal. ...After forty years on the road, I can tell you, I'm right.
# speaker: heroine
# reaction: heroine,exasperated,sweat
# voice: gt_delhi_date_bangla_sahib_002
I was trying to make it round... I wasn't trying to make a world map.
// 一回目の噛み合いの代わりに、ミニゲーム「ローティーを伸ばす」（2026-11-16。前は「真剣に、丸を目指す」を選んだときだけ遊んだ）。
// ゲームの結果と同じ ID の選択肢をゲームが選ぶ（噛み合いはここで1回）。地図のようにいびつな形（country）は、ハルバンスが
// 「ハート」と読み、前の「ハートの形にしてみる」の道の台詞へつなぐ。
# speaker: narrator
# term: gt_term_belan
Harbans put a new ball of dough in front of you. He handed you a rolling pin.
# speaker: gt_harbans
# minigame: roti_rolling auto truck_bed art.kitchen gt_img_delhi_bangla_sahib_langar art.board gt_mg_roti_board art.pin gt_mg_roti_pin art.dough gt_mg_roti_dough art.tava gt_mg_roti_tava art.hand gt_mg_roti_hand_flat art.hand_flour gt_mg_roti_hand_pinch
# voice: gt_delhi_date_bangla_sahib_harbans_004
Press, turn. Press, turn. ...After that, ask your hands.
* [Roti: you rolled it perfectly round. # option: round]
    # profile: honest
    # memory: gt_delhi_date_bangla_sahib_memory
    # speaker: narrator
    The dough you rolled was almost round. Harbans lifted it up to the light.
    # speaker: gt_harbans
    # voice: gt_delhi_date_bangla_sahib_harbans_005
    Round. ...The most boring map in forty years.
    { romance_result == "negative":
        # speaker: heroine
        # emotion: exasperated
        # voice: gt_delhi_bangla_sahib_roti_001
        ...That's not fair. Mine became India.
    - else:
        # speaker: heroine
        # reaction: heroine,teasing,music
        # voice: gt_delhi_bangla_sahib_roti_002
        Heh. I've never seen anyone get scolded for being too round.
    }
* [Roti: it came out square. # option: truck_bed]
    # profile: playful
    # memory: gt_delhi_date_bangla_sahib_memory
    { romance_result == "negative":
        # speaker: narrator
        You rolled it with all your strength, and somehow it came out square.
        # speaker: gt_harbans
        # voice: gt_delhi_date_bangla_sahib_harbans_006
        ...A truck bed.
        # speaker: heroine
        # emotion: exasperated
        # voice: gt_delhi_date_bangla_sahib_003
        ...It's neater than mine. That's a little annoying.
    - else:
        # speaker: narrator
        You rolled it with all your strength, and somehow it came out square. Harbans looked at it closely.
        # speaker: gt_harbans
        # voice: gt_delhi_date_bangla_sahib_harbans_007
        A truck bed. Easy to load. Good.
        # speaker: heroine
        # reaction: heroine,teasing_big,music
        # voice: gt_delhi_date_bangla_sahib_004
        Heh. It looks more useful than my map.
    }
* [Roti: it came out shaped like a map. # option: country]
    # profile: bold
    # memory: gt_delhi_date_bangla_sahib_memory
    # speaker: narrator
    The dough didn't stretch the way you wanted. Harbans narrowed his eyes.
    # speaker: gt_harbans
    # voice: gt_delhi_date_bangla_sahib_harbans_008
    Hm. ...Is this a heart?
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,surprised,sweat
        # voice: gt_delhi_date_bangla_sahib_005
        H-here, of all places? In a kitchen for prayer? That's a little embarrassing.
    - else:
        # speaker: heroine
        # reaction: heroine,shy,blush
        # voice: gt_delhi_date_bangla_sahib_006
        ...Hey, who's that one for?
    }
    # speaker: gt_harbans
    # voice: gt_delhi_date_bangla_sahib_harbans_009
    Once it's baked, who gets it on their plate, nobody knows. At the langar, it doesn't matter who made it for whom.
    # speaker: heroine
    # voice: gt_delhi_date_bangla_sahib_007
    I see. So some stranger will eat a heart. ...That's nice in its own way.
* [Roti: you rolled too hard and made a hole. # option: torn]
    # profile: provocative
    # memory: gt_delhi_date_bangla_sahib_memory
    # speaker: narrator
    You pressed once more with all your strength, and a hole opened right in the middle of the dough.
    # speaker: gt_harbans
    # voice: gt_delhi_date_bangla_sahib_harbans_010
    A tunnel. ...Roll it again. You can redo dough as many times as you like.
    { romance_result == "negative":
        # speaker: heroine
        # emotion: exasperated
        # voice: gt_delhi_bangla_sahib_roti_005
        You're too serious. ...I don't think a roti needs a tunnel.
    - else:
        # speaker: heroine
        # reaction: heroine,teasing,music
        # voice: gt_delhi_bangla_sahib_roti_006
        Heh. Congratulations, the tunnel is open. ...Next one, no hole, okay?
    }
-
# speaker: narrator
# term: gt_term_chai
While rolling dough, Harbans talked about the highways.
# speaker: narrator
Which town's tea stall made the strongest chai. How he fought off sleep at the checkpoints in the middle of the night.
# speaker: narrator
The summer when a river flooded and he couldn't move for three days.
# speaker: gt_harbans
# voice: gt_delhi_date_bangla_sahib_harbans_011
I carried rice, cement, and flowers for festivals. There were almost no days I drove with an empty truck bed.
# speaker: gt_harbans
# voice: gt_delhi_date_bangla_sahib_harbans_012
My son is in Canada. He runs a trucking company there. He says he has three trucks. Every week he calls and says, come, come.
# speaker: gt_harbans
# voice: gt_delhi_date_bangla_sahib_harbans_013
I don't like cold countries. The roads are white. I've never driven on a white road.
# speaker: heroine
# voice: gt_delhi_date_bangla_sahib_010
He calls you every week, doesn't he?
# speaker: gt_harbans
# voice: gt_delhi_date_bangla_sahib_harbans_014
Every week. Sunday morning. For him it's Saturday night.
* [“Maybe it would be better than you think if you went.” # option: suggest_go]
    # profile: bold
    { romance_result == "negative":
        # speaker: narrator
        Harbans' hands stopped, and he gave you a hard look. One piece of dough started to dry on the table.
        # speaker: heroine
        # reaction: heroine,exasperated,sweat
        # voice: gt_delhi_date_bangla_sahib_011
        Oh, um... the dough will dry out.
    - else:
        # speaker: gt_harbans
        # voice: gt_delhi_date_bangla_sahib_harbans_015
        Everyone says that. My son, my daughter, the neighbors. ...The ones who say it are always the ones who aren't going.
        # speaker: heroine
        # emotion: worried
        # voice: gt_delhi_date_bangla_sahib_012
        You're right. We're not going to Canada either, and we still said it.
    }
* [“Is it just that you don't like the cold?” # option: ask_real_reason]
    # profile: honest
    # set: gt_delhi_harbans_fear_told
    { romance_result == "negative":
        # speaker: narrator
        Harbans was silent for a long time. After he rolled three pieces of dough, he said bluntly.
    - else:
        # speaker: narrator
        For the first time, Harbans' hands stopped.
    }
    # speaker: gt_harbans
    # voice: gt_delhi_date_bangla_sahib_harbans_021
    If I go there, I'll become a man who carries nothing.
    # speaker: gt_harbans
    # voice: gt_delhi_date_bangla_sahib_harbans_022
    For forty years, I carried something. I don't want my son to see me carrying nothing.
    # speaker: heroine
    # emotion: serious
    # voice: gt_delhi_date_bangla_sahib_013
    I get anxious too when I feel useless... so I understand a little. I can't give you a proper answer, though.
    # speaker: gt_harbans
    # voice: gt_delhi_date_bangla_sahib_harbans_017
    I don't need an answer. If someone says they understand, that's enough.
* [You kept rolling dough in silence. # option: keep_rolling]
    # profile: attentive
    { romance_result == "negative":
        # speaker: gt_harbans
        # voice: gt_delhi_date_bangla_sahib_harbans_018
        ...Silence can be lonely, sometimes.
        # speaker: heroine
        # voice: gt_delhi_date_bangla_sahib_014
        Oh... I'm sorry. It's not that we weren't listening.
    - else:
        # speaker: gt_harbans
        # voice: gt_delhi_date_bangla_sahib_harbans_019
        Good students. The ones who keep their hands moving without a word get good first.
        # speaker: heroine
        # emotion: teasing
        # voice: gt_delhi_date_bangla_sahib_015
        If I stay quiet too, will I get good?
        # speaker: gt_harbans
        # voice: gt_delhi_date_bangla_sahib_harbans_020
        You can talk while you work. It's fun that your map becomes a different country every time.
    }
-
# speaker: narrator
In the dining hall, long mats were laid out in many rows, and people sat in lines on the floor.
# speaker: narrator
Next to you was a man in a suit, and next to him, a barefoot child.
# speaker: narrator
No matter who sat where, the food was the same.
# term: gt_term_cupped_hands
Volunteers came around with baskets. The two of you copied the barefoot child and held out both hands, cupped like a bowl.
# photo: gt_album_d086 # photo_caption: My own map comes back to my palm # photo_with: gt_harbans
Harbans picked two rotis just for you and dropped them in your palms.
# speaker: narrator
One in the shape of India, and one more. What you had rolled yourself had come back to your own hands.
# speaker: heroine
# reaction: heroine,surprised,sparkle
# voice: gt_delhi_date_bangla_sahib_016
It's my map! Once it's baked, it really looks delicious.
# speaker: narrator
# leave: gt_harbans
The other pieces you had rolled stayed mixed in the basket and were handed out to strangers' plates.
# speaker: narrator
A man pouring bean stew from a bucket stopped in front of her plate. Here, the custom is to take only what you can eat and leave nothing.
{
- cond("flag gt_delhi_said_bas"):
    # speaker: narrator
    At a stall in Chandni Chowk, she had learned how to say “that's enough.”
    # speaker: heroine
    # emotion: smile
    # voice: gt_delhi_date_bangla_sahib_017
    # photo: gt_album_d087 # photo_caption: “Bas. Thank you.”
    Bas. Thank you.
    # speaker: narrator
    The man with the bucket smiled and moved on to the next person. She looked at you and puffed out her chest a little.
    # speaker: heroine
    # reaction: heroine,teasing,music
    # voice: gt_delhi_date_bangla_sahib_018
    See? I can say it properly now.
- cond("flag gt_delhi_bas_for_her"):
    # speaker: narrator
    At a stall in Chandni Chowk, you were the one who said “that's enough” for her.
    # speaker: heroine
    # size: large
    # voice: gt_delhi_date_bangla_sahib_019
    This time I'll say it myself. Bas!
    # speaker: narrator
    # photo: gt_album_d087 # photo_caption: “Bas. Thank you.”
    Her voice was a little too loud, and people three places down the line turned around. Even so, the man with the bucket stopped properly.
- else:
    # speaker: narrator
    She nodded with a smile. A second serving. She nodded again. A third serving.
    # speaker: heroine
    # reaction: heroine,exasperated,gloom
    # voice: gt_delhi_date_bangla_sahib_020
    I can't leave any, right? Yes. I'll eat it. I'll eat it, but... someone, please teach me how to say no.
}
# speaker: narrator
# term: gt_term_sarovar
Outside, a big pond reflected the golden dome upside down. People believe the water of this pond can heal illness.
# speaker: narrator
# term: gt_term_guru_harkrishan
A story is told here about the eighth Sikh Guru.
# speaker: narrator
They say he stayed here long ago and helped people suffering from smallpox and cholera with water from the well.
# photo: gt_album_d088 # photo_caption: A pond reflecting the golden dome
The two of you sat down in the white corridor around the pond. The marble felt cool on your bare feet.
# speaker: heroine
# voice: gt_delhi_date_bangla_sahib_023
I don't know who ate it, but my roti is already in someone's stomach.
# speaker: heroine
# voice: gt_delhi_date_bangla_sahib_024
It feels strange. Like I reached a stranger, just a little.
# speaker: heroine
# emotion: smile
# voice: gt_delhi_date_bangla_sahib_022
Did I carry something today? One world map.
-> END
