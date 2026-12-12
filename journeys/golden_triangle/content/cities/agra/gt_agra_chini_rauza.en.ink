INCLUDE modules.ink
-> DONE

// チーニー・カ・ラウザーのデート（噛み合いの選択は2回）。
// タージ・マハルの回を終えていれば、遅れてくる二人はニキルとタンヴィ（「次は、場所から一緒に決めて」の続き）。
// 終えていなければ、プネーから来た婚約中の二人。試し撮りを残すかは、手伝いの knot の選択。

::: memory gt_agra_date_chini_rauza_memory
title: The Two Stand-Ins
description: A test shoot, kneeling as stand-ins in a tomb where a little peeled tile remains.
:::

// 【3】
=== gt_agra_date_chini_rauza ===
# scene
# title: The Two Stand-Ins
# when: count agra_stories >= 1
# hint: After finishing one sight in Agra
# on_done: count dates
# background: gt_bg_agra_chini_rauza
# speaker: narrator
On the east bank of the Yamuna, at the end of a narrow road, a square tomb stood alone. It was Chini ka Rauza.
# speaker: narrator
# term: gt_term_afzal_khan
# term: gt_term_shah_jahan
The man who sleeps here is Afzal Khan Shirazi. He was a scholar and a poet, and he served as Shah Jahan's prime minister.
# speaker: narrator
# photo: gt_album_a094 # photo_caption: Tile colors left like islands
They say the walls were once covered all over with colorful glazed tiles.
# speaker: narrator
Now most of them have fallen off. Blue, green, and yellow remain like small islands.
# speaker: heroine
A little color is still left. What was it like when all of it was there? Maybe it sparkled so much it hurt your eyes.
# speaker: narrator
Under the arch, a man with a mustache was shouting into his phone, holding a silver reflector.
# speaker: narrator
When he hung up, he looked the two of you over from head to toe, and his face suddenly lit up.
# speaker: gt_jagdeep
# unnamed
I have a favor to ask. A couple is late because of a traffic jam on the bridge.
# speaker: gt_jagdeep # unnamed
I want to set the light, but nobody is standing there.
# speaker: gt_jagdeep # unnamed
...Your height is just right, both of you. Can you stand in for them?
# speaker: gt_jagdeep
# cutin: name
# term: gt_term_prewedding
I'm Jagdeep. I take pre-wedding photos in Agra.
# speaker: heroine
# emotion: surprised
# photo: gt_album_a095 # photo_caption: Asked by a photographer to stand in # photo_with: gt_jagdeep
Stand in... for a couple?
# speaker: gt_jagdeep
Just standing is enough. No lines. You don't even have to make a face. You only look at the light.
# speaker: gt_jagdeep
Okay, face each other under the arch. Closer. ...Closer. Until your foreheads almost touch.
* [Move closer, as told # option: step_closer]
    # profile: bold
    # memory: gt_agra_date_chini_rauza_memory
    { romance_result == "negative":
        # speaker: narrator
        # stand: apart
        When you took one step closer, she stepped back half a step, without thinking.
        # speaker: heroine
        # reaction: heroine,surprised_big,sweat
        T-too close! Sorry, it was a reflex. And I'm only a stand-in.
    - else:
        # speaker: narrator
        # stand: close
        One step. Another step. Her bangs were about to touch your forehead.
        # speaker: heroine
        # reaction: heroine,shy_deep,blush
        # photo: gt_album_a096 # photo_caption: Until our foreheads almost touch # photo_with: gt_jagdeep
        ...I'm a stand-in, okay? It's just for the light.
    }
* [“Not any closer, not until I ask her.” # option: ask_her_first]
    # profile: attentive
    # memory: gt_agra_date_chini_rauza_memory
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,shy,sweat
        If you ask me that now, it's even more embarrassing... I-I'm fine.
    - else:
        # speaker: heroine
        # reaction: heroine,surprised,blush
        Oh, yeah. Thank you for asking. I'm fine. I'm just a stand-in.
        # speaker: narrator
        # stand: close
        As she said that, she moved half a step closer on her own.
    }
* [Stand as far away as you can, as a joke # option: stand_far]
    # profile: playful
    # memory: gt_agra_date_chini_rauza_memory
    { romance_result == "negative":
        # speaker: heroine
        # emotion: worried
        ...You didn't have to stand that far away.
        # speaker: gt_jagdeep
        Too far! Is this a photo for a breakup?
    - else:
        # speaker: gt_jagdeep
        Too far! Is this a photo for a breakup?
        # speaker: heroine
        # reaction: heroine,teasing_big,music
        # photo: gt_album_a096 # photo_caption: Until our foreheads almost touch # photo_with: gt_jagdeep
        Ha ha! No, stop, my face won't go back. If the stand-in is laughing, the light won't be right, will it?
    }
-
# speaker: gt_jagdeep
Good. Next is the real pose. Kneel down and hold this out.
# speaker: narrator
# photo: gt_album_a097 # photo_caption: An empty ring box, a kneeling stand-in
# stand: near
# emotion: shy
What he handed you was an empty ring box. When you knelt, the stone floor felt cool.
# speaker: narrator
When you looked up, she was standing there, not sure where to look.
# speaker: heroine
# emotion: surprised_big
T-this is just a stand-in, right? I know. I know it is.
* [Quietly open the empty box # option: open_empty_box]
    # profile: honest
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,surprised,sweat
        # se: box_open
        Don't open it...! It's bad for my heart. I know it's empty.
    - else:
        # speaker: narrator
        # se: box_open
        # emotion: smile
        There was nothing inside. She looked at it, and laughed, half relieved and half let down.
        # speaker: heroine
        I'm glad it's empty. If there was something in it, I don't know what I'd do.
    }
* [Say, “Just follow the script.” # option: by_the_script]
    # profile: playful
    { romance_result == "negative":
        # speaker: heroine
        # emotion: worried
        The script, huh. ...Right. I'm only a stand-in.
    - else:
        # speaker: heroine
        # emotion: teasing
        So there's a script. Heh. Jagdeep said no lines.
    }
* [Say, “Let's pretend it's real.” # option: like_the_real_one]
    # requires: stage >= 3
    # profile: bold
    { romance_result == "negative":
        # speaker: heroine
        # emotion: serious
        Don't say that as a joke. ...Even as a stand-in, I really listen.
    - else:
        # speaker: heroine
        # reaction: heroine,shy_deep,blush
        ...Ugh. Even for a stand-in, that's not fair.
        # speaker: narrator
        # emotion: shy_deep
        # photo: gt_album_a098 # photo_caption: “Even as a stand-in, that's not fair” # photo_with: gt_jagdeep
        She fanned her face with her hand and glared at Jagdeep behind the reflector. The shutter clicked again and again.
    }
-
# speaker: narrator
# se: car_door
A car door shut. Two sets of running footsteps.
{ cond("done gt_agra_main_taj_mahal_battle"):
    # speaker: narrator
    # together: gt_nikhil gt_tanvi
    A young man dripping with sweat and a woman in a green kurta. The man saw you and stopped.
    # speaker: gt_nikhil
    You two... the bench at the Taj!
    # speaker: gt_tanvi
    We met again. ...Today we don't need a bench. We chose the place together.
    # speaker: narrator
    Nikhil and Tanvi. They were the couple who missed their chance to take out the ring at the Taj Mahal.
    # speaker: gt_tanvi
    We looked at the map together and picked a place we couldn't even read the name of. I wanted a place that isn't the background of someone else's famous love story.
    # speaker: gt_tanvi
    And a little color is still left, right? That feels truer than if it were all perfectly kept.
    # speaker: narrator
    Nikhil held out a folded paper to Jagdeep.
    # speaker: narrator
    It was a list of the poses they wanted. Thirty of them.
    # speaker: narrator
    Tanvi gently took the paper and put it in her bag.
    # speaker: gt_tanvi
    Today, take the photos without deciding any. ...Calling a photographer was this man's one selfish wish.
    # speaker: narrator
    # leave: gt_tanvi
    # leave: gt_nikhil
    The two stand-ins hid behind a pillar. Under the arch, Nikhil knelt. This time the box was not empty.
    Tanvi's answer reached all the way behind the pillar.
    # speaker: gt_tanvi
    # pause: 800
    # leave: gt_tanvi
    # photo: gt_album_a099 # photo_caption: “...Haan” # photo_with: gt_nikhil gt_tanvi gt_jagdeep
    ...Haan.
    # speaker: narrator
    # local_word: gt_agra_word_haan
    It was a short “yes” in Hindi.
    # speaker: heroine
    # reaction: heroine,happy,heart
    She said it. She really said it just now. When they chose the place together, they gave the same answer.
- else:
    # speaker: narrator
    They had come from Pune. They would marry in six months. It was the bride-to-be who chose this place.
    # speaker: gt_agra_chini_bride
    Everyone takes photos at the Taj. I didn't want another person's love story in the background of our pictures.
    # speaker: gt_agra_chini_bride
    Here, a little color is left. That feels truer than everything being kept, and it seems like us.
    # speaker: narrator
    # leave: gt_agra_chini_bride
    When the shoot began, the two stand-ins stepped back behind the pillar.
    # speaker: narrator
    Under the arch, the groom-to-be was seriously brushing dust from the bride-to-be's hair.
    # speaker: narrator
    # photo: gt_album_a100 # photo_caption: The photo that wasn't in any pose # photo_with: gt_jagdeep
    Jagdeep shot that moment, which was not in any pose, for the longest time.
    # speaker: heroine
    # emotion: smile
    The photo we didn't plan is better than the poses we did.
}
# speaker: narrator
# photo: gt_album_a101 # photo_caption: A stand-in test shot # photo_with: gt_jagdeep
At the end of the shoot, Jagdeep showed you his phone.
# speaker: narrator
The test shots for setting the light.
# speaker: narrator
One person kneeling under the arch, and one standing there, not sure where to look.
# speaker: gt_jagdeep
It's a stand-in photo. I'll delete it if you don't want it. ...Honestly, it's the best face in today's test shots.
-> gt_agra_chini_rauza_test_shot ->
# speaker: narrator
# leave: gt_jagdeep
# photo: gt_album_a102 # photo_caption: The blue tile that never fell
On the way out, she stopped in front of a blue tile left on the tomb's wall.
# speaker: narrator
For almost four hundred years, through rain and sun, this one tile never fell.
# speaker: heroine
A little left feels truer, huh. Somehow, I get it.
-> END

// 【3】手伝いの knot：代役の試し撮りを残すか（噛み合いでない選択）
=== gt_agra_chini_rauza_test_shot ===
* [“Please keep it.” # option: keep_test_shot]
    # rel: affection +1
    # speaker: heroine
    # reaction: heroine,shy,blush
    Then send it to my phone too. ...As a souvenir of being stand-ins.
* [“Please delete it.” # option: delete_test_shot]
    # speaker: heroine
    ...Yeah. Right. It isn't the real thing.
    # speaker: narrator
    While Jagdeep deleted the photo, she looked away from the screen. When she saw it was gone, she said quietly:
    # speaker: heroine
    That was a little bit of a waste.
* [“You decide.” # option: she_decides_shot]
    # rel: trust +1
    # speaker: heroine
    # emotion: smile
    Me? ...Keep it. I was only a stand-in, but the nerves were real.
- ->->
