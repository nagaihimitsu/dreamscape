INCLUDE modules.ink
-> DONE

// アグラセン・キ・バオリのデート（噛み合いの選択は2回）。
// ここで撮られた短い動画は、アーグラの到着の後と、ジャイプールのフィナーレの後で話題になる（差し込み【4】）。
// 2回目の3択の後、主人公が鳩の役になり、布を広げる所がミニゲーム「鳩の役」（# minigame: cloth_flap、
// 手伝いの knot gt_delhi_agrasen_baoli_pigeon_flap）。3択のどれでも遊ぶ（2026-11-16）。どの結果でも、ジャスミートの本物の悲鳴で動画が撮れる。

::: destination delhi_agrasen_baoli
name: Agrasen ki Baoli
description: A remain that served as a stepwell. Legends about its origin must be told apart from proven history.
background: gt_bg_delhi_agrasen_baoli
:::

::: date gt_delhi_date_agrasen_baoli
kind: normal
title: A Real Scream
description: At the stepwell, you get pulled into college students filming a scary video. Somehow, her scream only comes out as a question.
clear_title: A Scream Like a Question
clear_description: At the stepwell, you helped with college students filming a scary video. To the end, {heroine_name}'s scream stayed a little like a question.
min_romance_stage: 1
destination: delhi_agrasen_baoli
reward_only_once: true
background: gt_bg_delhi_agrasen_baoli
min_affection: 0
repeatable: false
needs_deferred: false
choice_count: 2
effect_count: 2
allow_after_ending: true
:::

::: memory gt_delhi_date_agrasen_baoli_memory
title: A Real Scream
description: At the bottom of the stairs said to have a hundred and eight steps, a scream like a question, and a real scream. The worldly desires did not shrink even after the climb.
:::

// 【3】
=== gt_delhi_date_agrasen_baoli ===
# scene: date
# title: A Real Scream
# when: count delhi_stories >= 1
# hint: After finishing one sight in Delhi
# background: gt_bg_delhi_agrasen_baoli
# speaker: narrator
# photo: gt_album_d073 # photo_caption: A stepwell opening between buildings
At the end of an alley between glass buildings, it suddenly opened up in front of you.
# speaker: narrator
Stone steps went straight down into the ground.
# speaker: narrator
On both walls, arched hollows stood in many rows.
# term: gt_term_stepwell
Agrasen ki Baoli. It was an old stepwell, with steps down to the water. Now the water was gone, and only the sound of pigeons filled the bottom.
# speaker: heroine
# reaction: heroine,surprised,sparkle
# voice: gt_delhi_date_agrasen_baoli_001
Whoa... The noise from the buildings above just disappears here. It's like a hole in the middle of the city.
# speaker: narrator
# together: gt_kunal gt_jasmeet
# term: gt_term_dupatta
Halfway down the steps, two students were arguing. A young man held a phone, and a girl had a white dupatta over her head.
# speaker: gt_kunal
# unnamed
# voice: gt_delhi_date_agrasen_baoli_kunal_001
Jasmeet, that wasn't a scream. It was a yawn.
# speaker: gt_jasmeet
# cutin: name
# voice: gt_delhi_date_agrasen_baoli_jasmeet_001
If I'm not really scared, I can't make a real sound!
# speaker: narrator
The young man noticed the two of you. Or, to be exact, her.
# speaker: gt_kunal
# cutin: name
# voice: gt_delhi_date_agrasen_baoli_kunal_002
I'm Kunal. This is Jasmeet. We make scary videos and post them online. She's always the one who screams.
# speaker: gt_kunal
# voice: gt_delhi_date_agrasen_baoli_kunal_003
I have a favor to ask. A foreign traveler walking down to the bottom alone. That's the role. One scream at the end. It takes thirty seconds.
# speaker: narrator
Next to him, Jasmeet gripped the edge of her white dupatta.
# speaker: heroine
# reaction: heroine,exasperated,sweat
# voice: gt_delhi_date_agrasen_baoli_002
# photo: gt_album_d074 # photo_caption: Two people who want a scream that isn't a yawn # photo_with: gt_kunal gt_jasmeet
Me? I don't think I've ever screamed in my whole life...
* [“I'll be the ghost.” # option: play_ghost]
    # profile: playful
    # memory: gt_delhi_date_agrasen_baoli_memory
    { romance_result == "negative":
        # speaker: heroine
        # emotion: worried
        # voice: gt_delhi_date_agrasen_baoli_003
        A ghost... What if I'm really scared and fall down the steps?
        # speaker: narrator
        In the end, you hid in one of the hollows halfway down.
        # speaker: narrator
        She came down, counting the hollows one step at a time.
        # speaker: narrator
        Your usual shoes stuck out from the edge of the hollow.
        # speaker: narrator
        She had the look of someone who knew exactly where you were from the start.
    - else:
        # speaker: narrator
        You borrowed Jasmeet's dupatta, put it over your head, and hid in a hollow halfway down.
        # speaker: narrator
        She was coming down the steps alone. Her footsteps got closer. Now!
        # emotion: happy
        # photo: gt_album_d075 # photo_caption: The ghost's feet: your usual shoes # photo_with: gt_kunal
        The moment you jumped out, she burst out laughing instead of screaming.
        # speaker: heroine
        # reaction: heroine,teasing_big,music
        # voice: gt_delhi_date_agrasen_baoli_004
        S-sorry! I could see your feet. They were your usual shoes. Heh.
    }
    # speaker: gt_kunal
    # voice: gt_delhi_date_agrasen_baoli_kunal_004
    Cut. ...Ghosts, please change your shoes.
    # speaker: narrator
    And so the ghost idea was dropped. For the retake, they went back to the first plan: she would walk down to the bottom alone.
* [“Let's go down together.” # option: go_down_together]
    # profile: attentive
    # memory: gt_delhi_date_agrasen_baoli_memory
    { romance_result == "negative":
        # speaker: heroine
        # voice: gt_delhi_date_agrasen_baoli_005
        If we go together, I won't be a lone traveler. But stay behind me, okay?
    - else:
        # speaker: heroine
        # emotion: smile
        # voice: gt_delhi_date_agrasen_baoli_006
        Okay. If I'm not alone, I'll try. But in the video, say I'm alone.
    }
    # speaker: narrator
    You followed half a step behind her, just out of the camera's view.
* [“I don't think she'll do it,” you said, refusing for her. # option: refuse_for_her]
    # profile: bold
    # memory: gt_delhi_date_agrasen_baoli_memory
    { romance_result == "negative":
        # speaker: heroine
        # emotion: serious
        # voice: gt_delhi_date_agrasen_baoli_007
        Wait. Don't decide for me. ...I decide if I do it or not.
    - else:
        # speaker: heroine
        # emotion: serious
        # voice: gt_delhi_date_agrasen_baoli_008
        Thanks for worrying about me. But I'd like to decide for myself whether I do it.
    }
    # speaker: heroine
    # voice: gt_delhi_date_agrasen_baoli_009
    I'm scared, but I kind of want to try. If I'm not traveling, I probably won't do this kind of thing in my whole life.
-
# speaker: narrator
# photo: gt_album_d076 # photo_caption: The air gets colder with every step
With each step down, the air got colder. The heat of the alley above felt like a lie. She was counting the steps in a small voice.
# speaker: gt_jasmeet
# voice: gt_delhi_date_agrasen_baoli_jasmeet_006
People say there's something here.
# speaker: gt_jasmeet
# voice: gt_delhi_date_agrasen_baoli_jasmeet_007
A long time ago, black water filled the bottom. They say it called to people, and some jumped in. ...It's just a legend, though.
# speaker: heroine
# emotion: worried
# voice: gt_delhi_date_agrasen_baoli_010
Even without the water, the story stays. ...I didn't want to hear that right now.
# speaker: narrator
You reached the bottom. There was a fence around the dry well, and when you looked in, a round darkness went down and down.
# speaker: narrator
Kunal gave a signal with his hand. It was time to film.
# speaker: heroine
# voice: gt_delhi_date_agrasen_baoli_011
# photo: gt_album_d077 # photo_caption: “A-aah...?” # photo_with: gt_kunal
Ah... aah...?
# speaker: gt_kunal
# voice: gt_delhi_date_agrasen_baoli_kunal_005
Cut. That's not a scream. That's a question.
# speaker: heroine
# reaction: heroine,exasperated,sweat
# voice: gt_delhi_date_agrasen_baoli_012
A question... But I don't know what I'm supposed to scream at.
# speaker: narrator
She turned to the well to try again. Just then.
# speaker: narrator
# se: pigeon_flutter
# photo: gt_album_d078 # photo_caption: A pigeon in your face, one moment before the scream
From the hollow right beside her, a gray lump burst out in front of her face, wings flapping.
# speaker: heroine
# reaction: heroine,surprised_big,interrobang
# shake: window
# size: large
# voice: gt_delhi_date_agrasen_baoli_013
Kyaaaah!
# speaker: narrator
It was real. The scream bounced off the walls of the well, ran up the steps, and reached the alley above.
# speaker: narrator
The pigeon settled into a hollow on the other side as if nothing had happened.
# speaker: gt_kunal
# voice: gt_delhi_date_agrasen_baoli_kunal_006
That's it! We got it! That was the best one today!
# speaker: narrator
Kunal jumped up. Behind him, Jasmeet was clapping.
# speaker: narrator
She was smiling, but her clapping came a tiny bit late.
* [“Jasmeet, it's your turn next.” # option: jasmeet_turn]
    # profile: attentive
    # set: gt_delhi_baoli_player_pigeon
    { romance_result == "negative":
        # speaker: gt_jasmeet
        # voice: gt_delhi_date_agrasen_baoli_jasmeet_003
        ...I don't need your pity.
        # speaker: heroine
        # voice: gt_delhi_date_agrasen_baoli_014
        It's not pity. I just want to hear a real one. And for the pigeon role, there's the perfect person right here.
    - else:
        # speaker: heroine
        # reaction: heroine,surprised,sparkle
        # voice: gt_delhi_date_agrasen_baoli_015
        I was just about to say that too. For the pigeon role, there's the perfect person right here.
    }
* [“That was the best scream,” you said, praising her. # option: praise_scream]
    # profile: playful
    # set: gt_delhi_baoli_player_pigeon
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,shy_deep,gloom
        # voice: gt_delhi_date_agrasen_baoli_016
        Please don't talk about that anymore. I'm so embarrassed, I want to hide in the well.
    - else:
        # speaker: heroine
        # reaction: heroine,teasing,question
        # voice: gt_delhi_date_agrasen_baoli_017
        You're not really praising me, are you? Heh.
    }
    # speaker: narrator
    Then she noticed Jasmeet's face.
    # speaker: heroine
    # voice: gt_delhi_date_agrasen_baoli_018
    Kunal, this is Jasmeet's video, right? Let's film it again. This time, without the real pigeon.
* [“A real scream only happens once.” # option: once_only]
    # profile: provocative
    # set: gt_delhi_baoli_player_pigeon
    { romance_result == "negative":
        # speaker: heroine
        # emotion: serious
        # voice: gt_delhi_date_agrasen_baoli_019
        Don't say it like that in front of Jasmeet. ...With a pigeon, it'll come out any number of times.
    - else:
        # speaker: heroine
        # voice: gt_delhi_date_agrasen_baoli_020
        Do you think so? ...I think with a pigeon, it'll come out any number of times.
    }
    # speaker: heroine
    # emotion: smile
    # voice: gt_delhi_date_agrasen_baoli_021
    Jasmeet, let's do it again. For the pigeon role, there's the perfect person right here.
-
// 2回目の3択のどれでも、鳩の役は主人公（2026-11-16。前は「最高の悲鳴だった」の道だけ彼女が鳩の役で、ゲームが無かった）。
-> gt_delhi_agrasen_baoli_pigeon_flap ->
# speaker: gt_jasmeet
# voice: gt_delhi_date_agrasen_baoli_jasmeet_004
Kyaaaah!
# speaker: narrator
# photo: gt_album_d080 # photo_caption: A second real scream, laughing with a hand on her stomach # photo_with: gt_jasmeet gt_kunal
A second real scream flew from the bottom of the well up to the sky. Jasmeet was surprised by her own voice, and then she held her stomach and laughed.
# speaker: gt_jasmeet
# voice: gt_delhi_date_agrasen_baoli_jasmeet_005
It came out! It really came out! ...Hey, mine was better than that, right?
# speaker: heroine
# reaction: heroine,happy,music
# voice: gt_delhi_date_agrasen_baoli_022
Yeah, you got me. Mine was a question.
# speaker: narrator
They decided to end the video with Jasmeet's scream.
# speaker: gt_kunal
# voice: gt_delhi_date_agrasen_baoli_kunal_007
Your scream, the one that sounds like a question. I'd like to put it at the very end as a bonus.
# speaker: narrator
She thought for a moment, then nodded.
# speaker: heroine
# voice: gt_delhi_date_agrasen_baoli_023
Hide my face a little, okay?
# speaker: narrator
# leave: gt_kunal
# leave: gt_jasmeet
On the way back, it was uphill. Around the hundredth step, her breathing got heavy.
# speaker: heroine
# voice: gt_delhi_date_agrasen_baoli_024
They say this staircase has 108 steps. In Japan, 108 is the number of worldly desires. On New Year's Eve, we ring a bell 108 times, remember?
# speaker: heroine
# emotion: teasing
# voice: gt_delhi_date_agrasen_baoli_025
I hope one desire disappears with every step up. By the time I get to the top, maybe I won't want anything anymore.
# speaker: narrator
When you climbed the last step, the heat of the alley and the sound of cars came back all at once. She put her hands on her knees and stayed quiet for a while.
# speaker: heroine
# reaction: heroine,exasperated,sweat
# pause: 700
# voice: gt_delhi_date_agrasen_baoli_026
# photo: gt_album_d081 # photo_caption: At the top of 108 steps, not one desire gone
...No good. I want something cold to drink. Not one desire is gone.
-> END

// 【3】手伝いの knot：主人公の鳩の役（噛み合いでない、場面の中の選択。2回目の3択のどれの後でも来る）。
// 選択肢の代わりにミニゲーム「鳩の役」：足音がくぼみの前の段に来たときに布を広げる。結果の選択肢に関係値は付けない。
// どの結果も、戻った先のジャスミートの本物の悲鳴へつながる（後の動画の話：布を広げて飛び出す鳩の役）。
=== gt_delhi_agrasen_baoli_pigeon_flap ===
# speaker: narrator
# photo: gt_album_d079 # photo_caption: The pigeon role with the cloth # photo_with: gt_jasmeet
You were the pigeon. You borrowed Jasmeet's dupatta, hid in a hollow, held it in both hands, and got ready to flap.
# speaker: narrator
Jasmeet walked back up the steps part of the way.
# speaker: narrator
# minigame: cloth_flap auto perfect art.wall gt_img_delhi_agrasen_baoli_wall art.cloth_spread gt_mg_cloth_spread art.cloth_folded gt_mg_cloth_folded art.fist gt_mg_paw_fist art.pigeon_up gt_mg_pigeon_up art.pigeon_down gt_mg_pigeon_down art.boy gt_mg_cloth_boy
From above, Jasmeet's footsteps came down. One step, then another. Just a little more to the step in front of the hollow.
* [You opened the cloth just in front of her. # option: perfect]
    # speaker: narrator
    Now! The white cloth opened with a flap.
* [You opened the cloth too early. # option: early]
    # speaker: narrator
    Too early. Before Jasmeet reached the step in front of the hollow, the cloth you opened flapped loudly.
    # speaker: gt_jasmeet
    # voice: gt_delhi_agrasen_baoli_pigeon_flap_jasmeet_001
    I can see you. You're too big for a pigeon.
    # speaker: narrator
    Jasmeet was about to laugh, when.
    # speaker: narrator
    # se: pigeon_flutter
    Surprised by the sound of the cloth, a real pigeon flew out of the back of the hollow, right over your shoulder.
* [You opened the cloth too late. # option: late]
    # speaker: narrator
    Too late. Her footsteps had already left the step in front of the hollow.
    # speaker: narrator
    The cloth you opened flapped behind Jasmeet's back.
    # speaker: narrator
    When Jasmeet turned around, a white cloth was spread right in front of her face.
* [You couldn't open the cloth. # option: frozen]
    # speaker: narrator
    Your hands wouldn't move. Her footsteps passed the hollow and stopped a little lower down.
    Jasmeet came back and quietly looked into the hollow. Your eyes met.
    # se: cloth_flap
    You were the first one to be surprised. As you jumped back, the dupatta opened by itself with a flap.
- ->->
