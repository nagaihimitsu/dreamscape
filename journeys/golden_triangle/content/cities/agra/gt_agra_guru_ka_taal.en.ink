INCLUDE modules.ink
-> DONE

// グル・カ・タールのデート（噛み合いの選択は2回）。
// デリーのバングラー・サーヒブのデートで会っていれば、ハルバンスとの再会になる。会っていなければ、ここで初めて会う。

::: destination agra_guru_ka_taal
name: Guru ka Taal
description: A house of worship linked to a story of the ninth Sikh Guru and a 17th-century water tank.
background: gt_bg_agra_guru_ka_taal
:::

::: date gt_agra_date_guru_ka_taal
kind: normal
title: To the Cold Country, Only in Summer
description: At an old reservoir by the highway, a son says "Come to Canada" and his father says "I won't go." She is made the messenger between them.
clear_title: In His Own Words
clear_description: By an old reservoir, you met a son who says "Come to Canada" and a father who says he won't go. {heroine_name} did not carry the message. It seems he will go to the cold country, but only in summer.
min_romance_stage: 1
destination: agra_guru_ka_taal
reward_only_once: true
background: gt_bg_agra_guru_ka_taal
min_affection: 0
repeatable: false
needs_deferred: false
choice_count: 2
effect_count: 2
allow_after_ending: true
:::

::: memory gt_agra_date_guru_ka_taal_memory
title: To the Cold Country, Only in Summer
description: Beside the noise of trucks, the one-person gap between a father and son was filled. Not by a message, but in his own words.
:::

// 【3】
=== gt_agra_date_guru_ka_taal ===
# scene: date
# title: To the Cold Country, Only in Summer
# when: count agra_stories >= 1
# hint: After finishing one sight in Agra
# background: gt_bg_agra_guru_ka_taal
# speaker: narrator
# photo: gt_album_a103 # photo_caption: An old stone pond by the highway
Trucks roared nonstop along the highway to Delhi.
# speaker: narrator
Beside that road stood an old stone reservoir with a red sandstone tower left standing. It was Guru ka Taal.
It was built more than four hundred years ago as a pond to hold rainwater. Next to it stands a Sikh place of worship.
# speaker: narrator
# term: gt_term_tegh_bahadur
# term: gt_term_aurangzeb
There is a story about the ninth Guru, Tegh Bahadur.
# speaker: narrator
They say he came here, walked up to Emperor Aurangzeb himself, and was arrested.
# speaker: heroine
# voice: gt_agra_date_guru_ka_taal_001
The road noise is loud. But when you face the pond, it gets a little quieter.
# speaker: narrator
# term: gt_term_langar
You had just taken a plate of steaming dal in the dining hall of the gurdwara.
{ cond("date gt_delhi_date_bangla_sahib"):
    # speaker: narrator
    From the end of a long mat in the back, a familiar loud voice came flying.
    # speaker: gt_harbans
    # voice: gt_agra_date_guru_ka_taal_harbans_001
    # photo: gt_album_a104 # photo_caption: “Aren't you the world-map girl!” # photo_with: gt_harbans
    World map! Aren't you the world-map girl!
    # speaker: heroine
    # reaction: heroine,surprised_big,exclamation
    # voice: gt_agra_date_guru_ka_taal_002
    Harbans! Why are you in Agra?
    # speaker: narrator
    He was the old man who had rolled roti dough with you at Bangla Sahib in Delhi.
    # speaker: narrator
    The one who looked at her first roti and said, “This is India.”
- else:
    # speaker: narrator
    A big voice came flying from the end of the long mat in the back.
    # speaker: narrator
    A large old man with a white beard was waving you over.
    # speaker: narrator
    He seemed to find the two young foreigners interesting.
    # speaker: gt_harbans
    # cutin: name
    # voice: gt_agra_date_guru_ka_taal_harbans_002
    I'm Harbans Singh. Forty years I drove trucks all over this country.
}
# speaker: narrator
# together: gt_harbans gt_gurmeet
Next to Harbans sat a man in his forties, with the same nose and the same wide shoulders.
# speaker: narrator
Between the two of them was a gap, just big enough for one person.
# speaker: gt_harbans
# voice: gt_agra_date_guru_ka_taal_harbans_003
This is my son, Gurmeet. He came from Canada. He wants to take me back with him.
# speaker: narrator
Gurmeet gave a small nod, without looking at his father.
# speaker: gt_gurmeet
# cutin: name
# voice: gt_agra_date_guru_ka_taal_gurmeet_001
I run a trucking company in Brampton, Canada.
# speaker: gt_gurmeet
# voice: gt_agra_date_guru_ka_taal_gurmeet_002
My father kept saying he wanted to show me his old road. All the way along this highway from Delhi. ...We argued three times in the car.
# speaker: gt_harbans
# voice: gt_agra_date_guru_ka_taal_harbans_004
Four times.
# speaker: narrator
After that, both of them were quiet. Only the plates of dal slowly grew cold.
After a while, Harbans tugged at her sleeve.
# speaker: gt_harbans
# voice: gt_agra_date_guru_ka_taal_harbans_005
Tell him for me. I'm not going to a cold country.
# speaker: narrator
From the other side, Gurmeet spoke in a low voice.
# speaker: gt_gurmeet
# voice: gt_agra_date_guru_ka_taal_gurmeet_003
Tell my father for me. Stop being so stubborn.
# speaker: heroine
# reaction: heroine,exasperated,sweat
# voice: gt_agra_date_guru_ka_taal_003
...They're sitting right next to each other.
* [Signal with your eyes, “You decide.” # option: leave_it_to_her]
    # profile: attentive
    # memory: gt_agra_date_guru_ka_taal_memory
    { romance_result == "negative":
        # speaker: heroine
        # emotion: worried
        # voice: gt_agra_date_guru_ka_taal_004
        Huh, me, alone? ...Okay, I'll try.
    - else:
        # speaker: heroine
        # emotion: smile
        # voice: gt_agra_date_guru_ka_taal_005
        Okay. Leave it to me. I might be a little good at this.
    }
* [Take chai to Gurmeet # option: tea_for_gurmeet]
    # profile: bold
    # memory: gt_agra_date_guru_ka_taal_memory
    { romance_result == "negative":
        # speaker: narrator
        You put down the steaming clay cup, but Gurmeet didn't touch it. From his father's side came the sound of a snort.
        # speaker: heroine
        # emotion: exasperated
        # voice: gt_agra_date_guru_ka_taal_006
        ...Um, please drink it before it gets cold.
    - else:
        # speaker: narrator
        When you put down the steaming clay cup, Gurmeet took it, a little surprised. With his back still to his father, he took a sip.
    }
* [Sit in the gap between the two of them # option: sit_between]
    # profile: playful
    # memory: gt_agra_date_guru_ka_taal_memory
    # set: gt_agra_sat_between
    { romance_result == "negative":
        # speaker: narrator
        When you sat down in the gap on the mat, equally sized stares stabbed at you from left and right. For a while, nobody spoke.
    - else:
        # speaker: narrator
        When you sat down in the gap on the mat, equally sized sighs came from left and right.
    }
-
# speaker: heroine
# emotion: serious
# voice: gt_agra_date_guru_ka_taal_007
I'm sorry. I can't carry messages.
# speaker: heroine
# photo: gt_album_a107 # photo_caption: “What are you afraid of?” # photo_with: gt_harbans gt_gurmeet
# voice: gt_agra_date_guru_ka_taal_018
If I tell it, it won't be your own words anymore.
# speaker: heroine
# voice: gt_agra_date_guru_ka_taal_019
...Instead, can I ask each of you one thing? What are you afraid of?
# speaker: narrator
They both looked at her at the same time. They weren't angry. It was more like nobody had ever asked them that before.
{ cond("flag gt_delhi_harbans_fear_told"):
    # speaker: heroine
    # voice: gt_agra_date_guru_ka_taal_009
    Harbans, can you say what you told me in Delhi by yourself?
    # speaker: narrator
    Harbans looked at his plate of dal for a while. Then, without looking at his son, he began to speak.
    # speaker: gt_harbans
    # voice: gt_agra_date_guru_ka_taal_harbans_012
    ...If I go there, I'll become a man who carries nothing.
    # speaker: gt_harbans
    # voice: gt_agra_date_guru_ka_taal_harbans_013
    For forty years, I carried things. I don't want my son to see me not carrying.
    # speaker: narrator
    For the first time, Gurmeet turned toward his father. It seemed he had never heard this before.
- else:
    # speaker: gt_harbans
    # voice: gt_agra_date_guru_ka_taal_harbans_014
    ...If I go there, I'll become a man who carries nothing.
    # speaker: gt_harbans
    # voice: gt_agra_date_guru_ka_taal_harbans_015
    For forty years, I carried things. I don't want my son to see me not carrying.
    # speaker: narrator
    For the first time, Gurmeet turned toward his father.
}
# speaker: gt_gurmeet
# voice: gt_agra_date_guru_ka_taal_gurmeet_004
I... I'm afraid of the phone ringing. If it rings in the middle of the night, it might be about my father. At ten thousand kilometers away, I can't get there in time, whatever happens.
# speaker: gt_gurmeet
# voice: gt_agra_date_guru_ka_taal_gurmeet_005
You don't have to carry anything. If you're alive, that's enough.
# speaker: narrator
# se: truck_horn
# photo: gt_album_a108 # photo_caption: A long honk, “Not in winter. The roads are white.” # photo_with: gt_harbans gt_gurmeet
Outside the dining hall window, a truck passed with a long honk.
# speaker: narrator
Harbans listened in silence until the sound faded away.
# speaker: gt_harbans
# pause: 900
# voice: gt_agra_date_guru_ka_taal_harbans_008
...Not in winter. The roads are white.
# speaker: gt_gurmeet
# voice: gt_agra_date_guru_ka_taal_gurmeet_006
Then summer. In summer, the roads aren't white. Just three months. You can ride in the passenger seat of my truck.
# speaker: gt_harbans
# voice: gt_agra_date_guru_ka_taal_harbans_009
I don't like the passenger seat.
# speaker: gt_gurmeet
# voice: gt_agra_date_guru_ka_taal_gurmeet_007
...Then you can be the car washer.
# speaker: narrator
Harbans snorted. Then he closed the gap on the mat himself.
{ cond("flag gt_agra_sat_between"):
    # speaker: narrator
    # emotion: happy
    # photo: gt_album_a106 # photo_caption: Sitting in the gap, the same sigh from both sides # photo_with: gt_harbans gt_gurmeet
    You, sitting in the gap, got squeezed between them and couldn't move. She saw that and burst out laughing.
}
# speaker: gt_harbans
# voice: gt_agra_date_guru_ka_taal_harbans_010
Only summer. To the cold country, only in summer. ...And if the chai there is weak, I'm coming straight home.
# speaker: gt_gurmeet
# voice: gt_agra_date_guru_ka_taal_gurmeet_008
I'll look for strong chai. In Brampton there are plenty of Punjabi shops.
{ cond("date gt_delhi_date_bangla_sahib"):
    # speaker: gt_harbans
    # voice: gt_agra_date_guru_ka_taal_harbans_011
    World-map girl. Someday I'll bake you a roti shaped like the map of Canada. ...Probably it'll turn out to be another country again.
    // 次の行は else の行と同じ文。どちらでも、父と息子の2人とも下ろす（together の札で並んで立っている）。文を直すときは両方。
    # speaker: narrator
    # leave: gt_harbans
    # leave: gt_gurmeet
    You left the dining hall and stood at the edge of the old reservoir.
- else:
    # speaker: narrator
    # leave: gt_gurmeet
    # leave: gt_harbans
    You left the dining hall and stood at the edge of the old reservoir.
}
# speaker: narrator
# photo: gt_album_a109 # photo_caption: The bottom of four hundred years of rain
The deep stone bottom had held four hundred years of rain. Beyond the road, trucks were still running as always.
# speaker: heroine
# voice: gt_agra_date_guru_ka_taal_010
I didn't take either side, did I? ...Maybe I just couldn't.
* [“I think that was fine.” # option: it_was_right]
    # profile: attentive
    { romance_result == "negative":
        # speaker: heroine
        # emotion: worried
        # voice: gt_agra_date_guru_ka_taal_011
        You think? ...Maybe the truth is I just couldn't do anything.
    - else:
        # speaker: heroine
        # emotion: smile
        # voice: gt_agra_date_guru_ka_taal_012
        Yeah. I'm glad I didn't carry messages. Even if it's the same words, it reaches better when you say it with your own mouth.
    }
* [“Honestly, I was a little on his son's side.” # option: honest_side]
    # profile: honest
    { romance_result == "negative":
        # speaker: heroine
        # emotion: serious
        # voice: gt_agra_date_guru_ka_taal_013
        Really? ...I think I was on his father's side. I understand not wanting to show yourself as someone who carries nothing.
    - else:
        # speaker: heroine
        # emotion: surprised
        # voice: gt_agra_date_guru_ka_taal_014
        Really? Actually, me too. What he said about being afraid of the phone ringing was almost unfairly true.
    }
* [“Next summer, let's go to Brampton and help wash the trucks.” # option: go_wash_trucks]
    # profile: playful
    { romance_result == "negative":
        # speaker: heroine
        # emotion: exasperated
        # voice: gt_agra_date_guru_ka_taal_015
        ...I was just having a serious moment.
    - else:
        # speaker: heroine
        # reaction: heroine,teasing_big,music
        # voice: gt_agra_date_guru_ka_taal_016
        # photo: gt_album_a110 # photo_caption: The car washer's assistant's assistant
        Ha ha, the car washer's assistant's assistant? Harbans will definitely butt in. Even about how to hold the hose.
    }
-
# speaker: heroine
# emotion: smile
# voice: gt_agra_date_guru_ka_taal_017
If they're sitting next to each other, even more so. Not by message, but in their own words.
-> END
