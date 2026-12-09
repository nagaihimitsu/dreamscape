INCLUDE modules.ink
-> DONE

// ナハルガル城のデート（二人きり。噛み合いの選択は2回）。
// かくれんぼはミニゲーム「かくれんぼ」（# minigame: nahargarh_hide_seek）。選択肢の代わりに、同じ形の扉が並ぶ廊下で彼女を探す。
// 彼女は七つ目の扉（hide 7）。扉を開ける（1つ目か2つ目で見つけたら door_quick、3つ目以降なら door_by_door）・
// 「名前を呼ぶ」を3回（call_her_name）・何もしないで待つ（just_wait）。結果の選択肢の # profile: で1回目の噛み合いが決まる。
// 扉には名前を描かない（扉に王妃の名前が書かれていたことは確かめられていないので、地の文でも言わない）。

::: destination jaipur_nahargarh_fort
name: Nahargarh Fort
description: A fort on a hill that looks over the city of Jaipur.
background: gt_bg_jaipur_nahargarh_fort
:::

::: date gt_jaipur_date_nahargarh_fort
kind: normal
title: Rooms of the Same Shape
description: Hide-and-seek in a palace with queens' rooms built in the same shape, side by side. A building where the king is said to have come to see them through the corridors.
clear_title: I Want You to Come Through the Front
clear_description: You played hide-and-seek in a palace with rooms of the same shape. In front of the room where the king is said to have come by the corridor, {heroine_name} said, "I don't want to only wait. I want to go to you, too."
min_romance_stage: 1
destination: jaipur_nahargarh_fort
reward_only_once: true
background: gt_bg_jaipur_nahargarh_fort
min_affection: 0
repeatable: false
needs_deferred: false
choice_count: 2
effect_count: 2
allow_after_ending: true
:::

::: memory gt_jaipur_date_nahargarh_fort_memory
title: Rooms of the Same Shape
description: A game of hide-and-seek in a maze of rooms of the same shape. Not through the corridor, but from the front.
:::

// 【3】
=== gt_jaipur_date_nahargarh_fort ===
# scene: date
# title: Rooms of the Same Shape
# when: count jaipur_stories >= 1
# hint: After finishing one sight in Jaipur
# background: gt_bg_jaipur_nahargarh_fort
# speaker: narrator
# photo: gt_album_j073 # photo_caption: An Old City in a Grid
Nahargarh Fort stood on a ridge above the town of Jaipur.
# speaker: narrator
Standing at the edge of the wall, you saw the pink old city spread at your feet, still in its grid.
# term: gt_term_nahar_singh_bhomia
There is a legend about the fort's name.
# speaker: narrator
They say a spirit named Nahar Singh Bhomia lived here and got in the way of the building work.
# speaker: narrator
When a shrine was built for him inside the fort, the spirit grew calm, and the fort came to be called by his name.
# speaker: heroine
# voice: gt_jaipur_date_nahargarh_fort_001
So the work went on once they greeted the ghost properly. It's a scary story, but kind of polite.
# speaker: narrator
# term: gt_term_madhavendra_bhawan
Deep in the fort stood a two-story palace. Madhavendra Bhawan.
# speaker: narrator
The rooms of the king and queens were divided into nine sections around a courtyard.
# speaker: heroine
# reaction: heroine,surprised,question
# voice: gt_jaipur_date_nahargarh_fort_002
# photo: gt_album_j074 # photo_caption: The Same Room, Again and Again
The same room, again and again... I think I'd lose track of where I am right away.
# speaker: narrator
The rooms were connected by corridors.
# speaker: narrator
It is said that the king used them to go to any queen's room without the other queens knowing.
# speaker: narrator
# emotion: teasing
She looked down the corridor, then back at you. Her eyes shone a little mischievously.
# speaker: heroine
# emotion: teasing
# voice: gt_jaipur_date_nahargarh_fort_003
# photo: gt_album_j075 # photo_caption: “Let's play hide-and-seek.”
Hey, let's play hide-and-seek. I'll hide. Count to a hundred, then come find me. Count properly!
# speaker: narrator
# se: footsteps_run
# leave: heroine
Without waiting for an answer, her footsteps vanished down the corridor.
Ninety-eight, ninety-nine, a hundred. When you stepped into the corridor, the same arches, the same doors, and the same colored walls went on and on.
# speaker: narrator
# minigame: nahargarh_hide_seek auto door_by_door hide 7 art.bay gt_img_jaipur_nahargarh_doorways art.room gt_img_jaipur_nahargarh_chamber art.door gt_mg_nahargarh_door art.fingers gt_mg_nahargarh_fingers art.curtain gt_mg_nahargarh_curtain art.pigeon_up gt_mg_pigeon_up art.pigeon_down gt_mg_pigeon_down
You could not even tell which queen's room you were standing in front of.
// かくれんぼ：選択肢の代わりにミニゲーム。探し方の ID の選択肢をゲームが選ぶ（噛み合いはここで1回）。
* [Hide-and-seek: you searched by calling her name # option: call_her_name]
    # profile: playful
    # memory: gt_jaipur_date_nahargarh_fort_memory
    { romance_result == "negative":
        # speaker: narrator
        When you called her name, your voice bounced off the corridor, and the same name came back from all four sides.
        # speaker: narrator
        Among the echoes, there was only a small laugh, and no answer.
        # speaker: narrator
        The third time you called, she finally came out from behind a door.
        # speaker: heroine
        # emotion: exasperated
        # voice: gt_jaipur_date_nahargarh_fort_004
        I felt like if I came out when you called, I'd lose. The game would be over, right?
    - else:
        # speaker: narrator
        When you called her name, your voice bounced off the corridor, and the same name came back from all four sides. You could not tell where your own voice was coming back from.
        # stand: close
        # photo: gt_album_j076 # photo_caption: Hide-and-Seek in a Corridor of Identical Doors
        The third time you called, a door close by opened and she ran to you, laughing.
        # speaker: heroine
        # reaction: heroine,teasing_big,music
        # voice: gt_jaipur_date_nahargarh_fort_005
        Hehe, when someone calls me, I want to come out. That's a sneaky way to search. But a happy way.
    }
* [Hide-and-seek: you found her by opening the doors one by one # option: door_by_door]
    # profile: attentive
    # memory: gt_jaipur_date_nahargarh_fort_memory
    { romance_result == "negative":
        # speaker: narrator
        # se: door_creak
        You opened a door. An empty room. The next door. The same room again.
        # speaker: narrator
        At some door, you found her leaning on the wall, looking tired of waiting.
        # speaker: heroine
        # emotion: exasperated
        # voice: gt_jaipur_date_nahargarh_fort_021
        Slow... I've been waiting the whole time. I almost came out halfway.
    - else:
        # speaker: narrator
        # se: door_creak
        # photo: gt_album_j077 # photo_caption: Turning Around in Front of the Painting
        You opened a door. An empty room. A painting on the wall. The next door. The same room again.
        # speaker: narrator
        At some door, she turned around from looking at a painting on the wall.
        # speaker: heroine
        # reaction: heroine,surprised,blush
        # voice: gt_jaipur_date_nahargarh_fort_007
        Oh... you found me. Did you open every single door?
        # speaker: heroine
        # emotion: smile
        # voice: gt_jaipur_date_nahargarh_fort_022
        You really looked for me. Even though it took so long.
    }
* [Hide-and-seek: you found her at the first door you opened # option: door_quick]
    # profile: bold
    # memory: gt_jaipur_date_nahargarh_fort_memory
    { romance_result == "negative":
        # speaker: narrator
        # se: door_creak
        When you opened the door, she was already there. Just as she was about to crouch by the wall, your eyes met.
        # speaker: heroine
        # emotion: exasperated
        # voice: gt_jaipur_date_nahargarh_fort_023
        ...Too fast. Did you really count to a hundred?
        # speaker: heroine
        # emotion: worried
        # voice: gt_jaipur_date_nahargarh_fort_031
        I only took a little peek. In hide-and-seek, I'd like you to search a bit more.
    - else:
        # speaker: narrator
        # se: door_creak
        # photo: gt_album_j078 # photo_caption: Standing There, Holding Her Breath
        When you opened the door, she was already there. She was standing in front of a painting on the wall, holding her breath.
        # speaker: heroine
        # reaction: heroine,surprised_big,interrobang
        # voice: gt_jaipur_date_nahargarh_fort_025
        What, already?
        # speaker: heroine
        # emotion: teasing
        # voice: gt_jaipur_date_nahargarh_fort_032
        Not fair. We just started, and the game is already over. ...Did you see me peek?
        # speaker: heroine
        # emotion: smile
        # voice: gt_jaipur_date_nahargarh_fort_027
        Next it's my turn to search. I'll find you right away, so get ready.
    }
* [Hide-and-seek: you waited in the middle of the corridor # option: just_wait]
    # profile: provocative
    # memory: gt_jaipur_date_nahargarh_fort_memory
    { romance_result == "negative":
        # speaker: narrator
        # stand: apart
        # photo: gt_album_j079 # photo_caption: Quietly, From the Corner of the Corridor
        You waited without moving. A long time passed. At last, she quietly peeked out from a corner of the corridor.
        # speaker: heroine
        # emotion: worried
        # voice: gt_jaipur_date_nahargarh_fort_009
        ...You're not going to look for me? I've been waiting all this time. ...I was a little lonely.
    - else:
        # speaker: narrator
        # stand: apart
        # photo: gt_album_j079 # photo_caption: Quietly, From the Corner of the Corridor
        You waited without moving. A long time passed. At last, she quietly peeked out from a corner of the corridor. She looked a little upset.
        # speaker: heroine
        # emotion: exasperated
        # voice: gt_jaipur_date_nahargarh_fort_033
        You're not going to look for me? In hide-and-seek, the fun isn't in hiding. It's in being found.
        # speaker: heroine
        # emotion: teasing
        # voice: gt_jaipur_date_nahargarh_fort_034
        Please remember that.
    }
-
# speaker: narrator
# stand: near
You walked side by side down the corridor. Behind every door you passed, there was the same room. They say a queen lived in each one.
# speaker: heroine
# voice: gt_jaipur_date_nahargarh_fort_030
They say the king could go to anyone's room without the others knowing. Convenient, but a lonely building.
# speaker: heroine
# emotion: serious
# voice: gt_jaipur_date_nahargarh_fort_012
Was the one who was visited just listening to the sounds in the corridor and waiting, thinking, “Is it my door tonight?”
* [“If it were me, I wouldn't use the corridor.” # option: no_corridor]
    # profile: bold
    { romance_result == "negative":
        # speaker: heroine
        # emotion: serious
        # voice: gt_jaipur_date_nahargarh_fort_013
        ...Do you really mean that? It's easy to say cool things.
    - else:
        # speaker: heroine
        # reaction: heroine,surprised,blush
        # voice: gt_jaipur_date_nahargarh_fort_014
        ...I see. Yes. I'd like that better too.
    }
* [“Maybe the one waiting enjoyed it, too.” # option: waiting_fun]
    # profile: playful
    { romance_result == "negative":
        # speaker: heroine
        # emotion: serious
        # voice: gt_jaipur_date_nahargarh_fort_015
        ...I can't think so. Just waiting is pretty painful.
    - else:
        # speaker: heroine
        # voice: gt_jaipur_date_nahargarh_fort_016
        Do you think so? ...I hope so. Me, I'd probably hate just waiting.
    }
* [“What would you want me to do?” # option: ask_what_she_wants]
    # profile: attentive
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,surprised,sweat
        # voice: gt_jaipur_date_nahargarh_fort_017
        ...You ask so seriously, all of a sudden. Let me think a little.
    - else:
        # speaker: heroine
        # voice: gt_jaipur_date_nahargarh_fort_018
        Me?
    }
-
# speaker: heroine
# emotion: serious
# voice: gt_jaipur_date_nahargarh_fort_035
# photo: gt_album_j080 # photo_caption: I Want You to Come Through the Front
I'd want you to come from the front, even if people see. Not through the corridor, but through the courtyard.
# speaker: heroine
# emotion: serious
# voice: gt_jaipur_date_nahargarh_fort_036
...And I want to go to you, too. Not just wait.
# speaker: narrator
When you came out on the palace roof, you could see the whole town. Pink roofs, white temple towers, the light of the far-off lake.
# speaker: heroine
# emotion: smile
# photo: gt_album_j081 # photo_caption: The Whole Town From the Roof
# voice: gt_jaipur_date_nahargarh_fort_037
Oh, look. Around there is probably our hotel.
# speaker: heroine
# voice: gt_jaipur_date_nahargarh_fort_038
From this height, the streets where I kept getting lost really are a grid.
-> END
