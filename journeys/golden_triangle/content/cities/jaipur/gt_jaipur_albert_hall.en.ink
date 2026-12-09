INCLUDE modules.ink
-> DONE

// アルバート・ホールのデート（噛み合いの選択は2回）。
// 遠足の子は、展示室の前で先生とクラスが待っている所まで付き添うだけにする（知らない子を連れ回さない）。
// ミイラの展示室が何階にあるかは書かない（2017年に地下の展示室へ移ったが、2020年8月の浸水で上の階へ移され、今の階は確かめられていない。2026-11-15）。

::: destination jaipur_albert_hall
name: Albert Hall Museum
description: A museum in Ram Niwas Garden.
background: gt_bg_jaipur_albert_hall
:::

::: date gt_jaipur_date_albert_hall
kind: normal
title: Pigeons Over Mummies
description: A square full of pigeons, and a mummy in the museum. You meet a girl left behind on a school trip.
clear_title: Ek, Do, Teen
clear_description: In a square full of pigeons, you met a girl separated from her school trip, and counted to three together before entering the mummy room. The eight-year-old who could say she was scared ran off to show off to her teacher, "I saw it!"
min_romance_stage: 1
destination: jaipur_albert_hall
reward_only_once: true
background: gt_bg_jaipur_albert_hall
min_affection: 0
repeatable: false
needs_deferred: false
choice_count: 2
effect_count: 2
allow_after_ending: true
:::

::: memory gt_jaipur_date_albert_hall_memory
title: Pigeons Over Mummies
description: The stairs where you went to meet Tutu, and the girl who could say she was scared. The pigeons filling the square.
:::

// 【3】
=== gt_jaipur_date_albert_hall ===
# scene: date
# title: Pigeons Over Mummies
# when: count jaipur_stories >= 1
# hint: After finishing one sight in Jaipur
# background: gt_bg_jaipur_albert_hall
# speaker: narrator
# photo: gt_album_j040 # photo_caption: A Square Rippling Gray
Albert Hall was a museum of pale stone, full of domes and towers.
# speaker: narrator
The square in front of it was rippling gray. Pigeons.
# speaker: narrator
Hundreds of pigeons covered the ground.
# speaker: narrator
# term: gt_term_pigeon_feeding
At the edge of the square, a man was selling grain in small bags.
# speaker: narrator
# se: pigeons_takeoff
Each time a buyer threw some, the gray wave moved with a loud whoosh.
{ cond("date gt_delhi_date_agrasen_baoli"):
    # speaker: heroine
    # reaction: heroine,exasperated,sweat
    # recall: gt_album_d078
    # voice: gt_jaipur_date_albert_hall_001
    Pigeons... After the stepwell in Delhi, I have some feelings about pigeons.
    # speaker: narrator
    At the stepwell in Delhi, a pigeon burst out of a hollow and made her scream for real.
- else:
    # speaker: heroine
    # reaction: heroine,surprised_big,sweat
    # voice: gt_jaipur_date_albert_hall_002
    Pigeons! So many at once. It's like the ground is moving.
}
* [Buy a bag of grain and throw some # option: feed_pigeons]
    # profile: playful
    # memory: gt_jaipur_date_albert_hall_memory
    # money: -20
    { romance_result == "negative":
        # speaker: narrator
        The moment you threw a handful, the gray wave rushed at her feet, not yours.
        # speaker: narrator
        # photo: gt_album_j042 # photo_caption: One on the Shoulder
        One of the pigeons jumped up onto her shoulder.
        # speaker: heroine
        # emotion: surprised_big
        # voice: gt_jaipur_date_albert_hall_003
        Ah, on my shoulder! Get it off, quick!
    - else:
        # speaker: narrator
        # emotion: happy
        The moment you threw a handful, the wave rushed at your feet. One pigeon landed on your shoulder, another on your head. She burst out laughing, just before a scream.
        # speaker: heroine
        # reaction: heroine,teasing_big,music
        # voice: gt_jaipur_date_albert_hall_004
        On your head! It's on your head! Hehe, it really suits you, King of the Pigeons.
    }
* [Walk around the flock, far away # option: avoid_pigeons]
    # profile: honest
    # memory: gt_jaipur_date_albert_hall_memory
    { romance_result == "negative":
        # speaker: heroine
        # emotion: worried
        # voice: gt_jaipur_date_albert_hall_005
        ...I kind of wanted to play with the pigeons a little. No, it's okay. Let's go.
    - else:
        # speaker: heroine
        # emotion: smile
        # voice: gt_jaipur_date_albert_hall_006
        Smart. I vote for that too. Pigeons are best from far away.
    }
* [Stand in front of her to block the pigeons # option: shield_her]
    # profile: bold
    # memory: gt_jaipur_date_albert_hall_memory
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,shy,sweat
        # voice: gt_jaipur_date_albert_hall_007
        Being protected from pigeons is a little embarrassing... Everyone's just walking normally.
    - else:
        # speaker: heroine
        # reaction: heroine,shy,blush
        # voice: gt_jaipur_date_albert_hall_008
        You're protecting me? From pigeons? ...Hehe, thank you. But there's one sitting on your back.
    }
-
# speaker: narrator
# term: gt_term_miniature
Inside the museum, it was cool. Miniature paintings, carpets, metal and wood crafts.
# speaker: narrator
The liveliest group was a school trip of children in uniform.
# speaker: narrator
Led by their teacher, they were heading in a line to the stairs that went to another room.
Behind a pillar near the stairs, one girl had been left behind. She looked about eight. She was gripping the end of her braid tightly.
# speaker: heroine
# emotion: worried
# voice: gt_jaipur_date_albert_hall_009
...That girl can't go down, it seems.
# speaker: narrator
She crouched in front of the girl to meet her eyes. The girl pointed past the stairs and spoke in a small voice.
# speaker: gt_kavya
# cutin: name
# em_shake: scared
# voice: gt_jaipur_date_albert_hall_kavya_001
# term: gt_term_tutu
...I'm Kavya. There's a mummy over there. From Egypt. A real one. ...Everyone says it's okay. But I'm scared.
# speaker: heroine
# voice: gt_jaipur_date_albert_hall_010
I see. ...Actually, I'm a little scared too. I've never seen a real mummy.
# speaker: narrator
At the bottom of the stairs, the teacher was waving. The other children were already gathered in front of the room.
# speaker: heroine
# voice: gt_jaipur_date_albert_hall_011
# photo: gt_album_j044 # photo_caption: The Girl Behind the Pillar # photo_with: gt_kavya
The teacher is waiting down there. Shall we go down together? I'm scared too, so will you hold my hand?
# speaker: narrator
Kavya thought for a moment, then took her hand.
* [Walk ahead of the two of them # option: lead_ahead]
    # profile: bold
    { romance_result == "negative":
        # speaker: narrator
        When you started walking ahead, Kavya stopped and hid behind her. A stranger in front seemed even scarier.
        # speaker: heroine
        # emotion: smile
        # voice: gt_jaipur_date_albert_hall_012
        It's okay. This person is less scary than a pigeon. See? Let's go slowly.
    - else:
        # speaker: narrator
        You went ahead, one step at a time. Each time you looked back, Kavya's feet followed one step at a time.
    }
* [Follow slowly behind the two of them # option: walk_behind]
    # profile: attentive
    { romance_result == "negative":
        # speaker: narrator
        Kavya kept looking back to check on you behind her. She wasn't looking ahead, so she stopped every time.
    - else:
        # speaker: narrator
        From behind, she was holding Kavya's hand even more tightly than Kavya was holding hers.
    }
* [Tell her, “When you're scared, try counting.” # option: count_numbers]
    # profile: playful
    { romance_result == "negative":
        # speaker: gt_kavya
        # voice: gt_jaipur_date_albert_hall_kavya_002
        Ek, do, teen!
        # speaker: narrator
        Her voice was so loud that the teacher at the bottom of the stairs put a finger to her lips. Kavya pulled in her neck, and so did she.
    - else:
        # speaker: gt_kavya
        # voice: gt_jaipur_date_albert_hall_kavya_003
        # photo: gt_album_j045 # photo_caption: Ek, Do, Teen # photo_with: gt_kavya
        ...Ek, do, teen.
        # speaker: heroine
        # emotion: smile
        # voice: gt_jaipur_date_albert_hall_013
        One, two, three. If we count in two languages, we'll be twice as strong.
    }
-
# speaker: narrator
In the middle of the room, there was a glass case. Inside lay a long shape wrapped in cloth.
# speaker: narrator
# photo: gt_album_j046 # photo_caption: To Meet Tutu # photo_with: gt_kavya
Still holding her hand, Kavya traced the sign with her finger and read it out loud.
# speaker: gt_kavya
# voice: gt_jaipur_date_albert_hall_kavya_004
A woman from Egypt. Maybe from a priest's house. ...She lived about two thousand three hundred years ago.
# speaker: gt_kavya
# voice: gt_jaipur_date_albert_hall_kavya_005
She came from Cairo all the way to Jaipur, it says. ...Tutu? Does she have a name?
# speaker: gt_kavya
# voice: gt_jaipur_date_albert_hall_kavya_006
What a cute name. ...Tutu came from far away. Isn't she lonely?
# speaker: heroine
# emotion: smile
# voice: gt_jaipur_date_albert_hall_014
If so many children come to see her every day, I think she's probably not lonely.
# speaker: narrator
Kavya moved so close that her forehead almost touched the glass. Then she turned around and ran to her teacher.
# speaker: gt_kavya
# leave: gt_kavya
# voice: gt_jaipur_date_albert_hall_kavya_007
# photo: gt_album_j047 # photo_caption: “Teacher! I saw it!” # photo_with: gt_kavya
Teacher! I saw it!
# speaker: narrator
She had gone to show off.
Outside, the pigeons still filled the square.
# speaker: heroine
# voice: gt_jaipur_date_albert_hall_017
It's brave to say you're scared, isn't it?
# speaker: heroine
# voice: gt_jaipur_date_albert_hall_018
...When I was eight, I probably couldn't say it. I think I pretended I was fine and cried alone.
# speaker: heroine
# reaction: heroine,teasing,music
# voice: gt_jaipur_date_albert_hall_016
# photo: gt_album_j048 # photo_caption: Pigeons Are Scarier Than the Mummy
Still, the pigeons are much livelier than the mummy. I think I'm more scared of the pigeons after all.
-> END
