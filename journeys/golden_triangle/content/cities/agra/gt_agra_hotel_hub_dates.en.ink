INCLUDE modules.ink
-> DONE

// アーグラの宿の屋上：告白のデートと、「待って」と言われた後のデート（どちらも2026-11-09 に足すと決めたデート）。
// 告白のデートでは噛み合いの札（# profile:）と関係値の札を書かない。返事は confession_result で分ける。前置きも、同じ返事で分ける（2026-11-09 の直し）。
// 都市ごとに同じ形のファイルがある（gt_jaipur_hotel_hub_dates.ink）。デリーには告白のデートを置かない（2026-11-20 のユーザー判断：
// 告白は物語の中盤〜後半の方が盛り上がる）。旅で最初の告白は、アーグラのこのデート。
// 選択肢は、告白する3つと、告白しない2つ（# withhold。2026-11-20 のユーザー判断）。告白しない選択肢を選ぶと、返事は決まらず
// （告白の記録は前のまま）、このデートは遊んだことになるので、アーグラではもう告白できない。告白した選択肢は gt_agra_confessed を立てる
// （ジャイプールの告白の言い出し・彼女からの告白が読む）。
// 告白のデートが出るのは、断られた後に新しい通常デートを1つ終えてから（# when: date_since_rejection。2026-11-15 から書く人が決める）。
// 旅で最初の告白なので、今は通らない（このデートを繰り返せるように JSON の repeatable にしたときに通る）。

::: date gt_agra_date_confession
kind: confession
title: What I Want to Say on the Roof
description: At night on the roof of the hotel in Agra. She doesn't miss the look of someone about to say something. "You first. Tell me."
min_romance_stage: 2
min_affection: 0
reward_only_once: true
background: gt_bg_agra_hotel_rooftop_night
repeatable: false
needs_deferred: false
choice_count: 1
effect_count: 1
:::

// 【3】
=== gt_agra_date_confession ===
# scene: date
# title: What I Want to Say on the Roof
# when: count agra_stories >= 1
# when: not couple
# when: time night
# when: date_since_rejection
# background: gt_bg_agra_hotel_rooftop_night
# tint: off
# bgm: immersed
# speaker: narrator
From the hotel roof, you could see the dome of the Taj. In the night, only that spot was white, glowing faintly.
# photo: gt_album_a123 # photo_caption: Sitting with my back to the Taj
She started toward the railing, then turned right around.
# speaker: narrator
With her back to the dome, she sat down on the opposite edge, where there was nothing but laundry and a water tank.
# speaker: heroine
# voice: gt_agra_date_confession_001
When I face the Taj, I feel like I'm inside someone's famous love story. This way feels calmer.
{ cond("date gt_agra_date_chini_rauza"):
    # speaker: heroine
    # emotion: smile
    # voice: gt_agra_date_confession_002
    I kind of understand what we heard at Chini ka Rauza. A place that isn't the background of someone else's story is nice.
}
-> gt_agra_confession_lead ->
* [“Even after this trip ends, I want to be with you. Will you go out with me?” # option: stay_together]
    # set: gt_agra_confessed
    # speaker: narrator
    A piece of laundry swelled in the wind, then went flat again. All that time, she didn't even blink.
* [“I like you. How do you feel?” # option: ask_her_heart]
    # set: gt_agra_confessed
    # speaker: narrator
    Still sitting on the edge, she straightened her back and looked up at you.
* [“If I stay quiet, nobody will notice. So I'll say it. ...I like you.” # option: say_it_now]
    # set: gt_agra_confessed
    # speaker: narrator
    # emotion: smile
    They were the words Kamla said in Delhi. She let out a small laugh, then pressed her lips together right away.
* [“...No. First, tell me about you.” # option: hear_her_out]
    # withhold
    -> listen_to_her
* [“The night breeze feels nice.” # option: night_breeze]
    # withhold
    -> night_breeze
-
{
- confession_result == "accepted":
    # speaker: heroine
    # reaction: heroine,shy_deep,blush
    # pause: 800
    # voice: gt_agra_date_confession_003
    ...Yeah. I like you too.
    # speaker: heroine
    # emotion: serious
    # voice: gt_agra_date_confession_034
    I hesitated, but I wanted to say it in my own words.
    # speaker: heroine
    # voice: gt_agra_date_confession_035
    Not nodding just because you said it.
    # speaker: heroine
    # voice: gt_agra_date_confession_036
    ...I want to be with you, too. Even after the trip ends.
    # speaker: heroine
    # reaction: heroine,teasing,heart
    # photo: gt_album_a125 # photo_caption: A confession with my back to the Taj
    # voice: gt_agra_date_confession_005
    Heh. Your face is a mess. Mine probably looks the same, though.
    # speaker: heroine
    # emotion: smile
    # voice: gt_agra_date_confession_006
    Let's decide together what happens after the trip. Where we go, what we eat. Not you deciding for me, but the two of us.
- confession_result == "rejected":
    # speaker: heroine
    # emotion: serious
    # voice: gt_agra_date_confession_007
    Thank you. I was happy that you said it. That's true.
    # speaker: heroine
    # voice: gt_agra_date_confession_008
    But I'm sorry. Right now I can't answer with the same feeling. Answering with a lie would be even worse.
    # speaker: narrator
    # emotion: serious
    # photo: gt_album_a126 # photo_caption: The dome hidden behind her back
    She stood up from the edge. The dome beyond her shoulder was hidden behind her back.
    # speaker: heroine
    # emotion: smile
    # voice: gt_agra_date_confession_009
    I want to go on the trip with you until the end. That's true, too. Tomorrow, will you decide where to go together, like always?
- else:
    # speaker: heroine
    # emotion: serious
    # voice: gt_agra_date_confession_010
    I'm happy. I'm really happy.
    # speaker: heroine
    # voice: gt_agra_date_confession_019
    But if I answer right now, I think I'd blame it on the night of the trip. On the roof, the faraway dome, the night wind.
    # speaker: heroine
    # voice: gt_agra_date_confession_020
    ...I don't want that. I want to decide it properly, myself.
    # speaker: heroine
    # emotion: worried
    # voice: gt_agra_date_confession_012
    I know it's unfair to make you wait. But I don't want to answer lightly. ...Will you wait a little?
    # speaker: narrator
    # stand: close
    # photo: gt_album_a127 # photo_caption: Gently, by the edge of your sleeve
    She gently pinched the edge of your sleeve. She never looked back toward the Taj.
}
-> END

// 告白しない選択肢（# withhold）の後。返事は決まらない。前置きで彼女から誘った（confession_result が accepted）か、
// こちらから誘ったかで、彼女の受け止め方を分ける。彼女から誘った道では、彼女も言いかけたことを言わずに終わる
// （ジャイプールの彼女からの告白 gt_jaipur_date_her_confession が、この夜を受ける）。
= listen_to_her
{
- confession_result == "accepted":
    # speaker: narrator
    She blinked twice. Then she put her hand, which had been on the edge, back on her knee.
    # speaker: heroine
    # reaction: heroine,teasing,sweat
    # voice: gt_agra_date_confession_021
    Mine? ...That's not fair. I'm the one who said you go first.
    # speaker: heroine
    # emotion: serious
    # voice: gt_agra_date_confession_037
    There are things I want to say. There are, but...
    # speaker: heroine
    # voice: gt_agra_date_confession_038
    ...Now that it's my turn, all the words flew away, past the laundry.
    # speaker: narrator
    On the clothesline, one shirt was flipped over by the wind.
    # speaker: heroine
    # emotion: smile
    # voice: gt_agra_date_confession_023
    I'll skip it tonight. Even though Kamla told me to say what I want to say.
    # speaker: heroine
    # voice: gt_agra_date_confession_024
    ...But when the day comes that I can say it properly, I'll say it myself. That's a promise.
- else:
    # speaker: heroine
    # reaction: heroine,surprised,question
    # voice: gt_agra_date_confession_025
    My story? ...I thought you were going to say something.
    # speaker: narrator
    She thought for a moment, then pointed her thumb at the dome behind her.
    // エピローグでは白鳥が片付けられる（gt_agra_hotel_hub.ink の gt_agra_epilogue）。その後にこのデートを選んだときは、片付いた後の話にする（2026-11-30 のユーザー判断）。
    { cond("started gt_agra_epilogue"):
        # speaker: heroine
        # voice: gt_agra_date_confession_039
        Okay, then, the swan story. Samir's swans finally got cleaned away. When I went back to my room, it was just a plain white bed.
        # speaker: heroine
        # reaction: heroine,teasing,sweat
        # voice: gt_agra_date_confession_040
        They looked at me every night and I didn't know what to do. Now that they're gone, I feel a little lonely. ...You can laugh.
    - else:
        # speaker: heroine
        # voice: gt_agra_date_confession_026
        # photo: gt_album_a128 # photo_caption: Sleeping with the swans
        Okay, then, the swan story. Samir's swans are still in my room. Every night they look at me, with their necks making a heart.
        # speaker: heroine
        # reaction: heroine,teasing,sweat
        # voice: gt_agra_date_confession_027
        I could just ask them to clear it away. But I can't, so tonight I'll sleep with the swans again. ...You can laugh.
    }
    # speaker: narrator
    When you laughed, she laughed along. What you had been about to say, you left behind in the night, on the side where the dome can't be seen.
}
-> END

= night_breeze
{
- confession_result == "accepted":
    # speaker: narrator
    She looked at your face for a little while. Then she let her shoulders relax.
    # speaker: heroine
    # emotion: smile
    # voice: gt_agra_date_confession_028
    ...Yeah. It feels nice. It's hard to believe it was so hot in the daytime.
    # speaker: heroine
    # reaction: heroine,teasing
    # voice: gt_agra_date_confession_029
    You still have that face like you were about to say something. ...Okay, tonight let's talk about the wind. I'll save my story for another time.
    # speaker: heroine
    # voice: gt_agra_date_confession_030
    Let's say tonight is the night we both missed our chance.
    # speaker: narrator
    # photo: gt_album_a129 # photo_caption: The night we both missed our chance
    The laundry swelled in the wind, then went flat again. Neither of you said anything more.
- else:
    # speaker: heroine
    # reaction: heroine,surprised,question
    # voice: gt_agra_date_confession_031
    Yeah. ...Huh, that's all? You looked so serious.
    # speaker: narrator
    # photo: gt_album_a129 # photo_caption: The night we both missed our chance
    She laughed softly and hugged her knees.
    # speaker: heroine
    # reaction: heroine,teasing,music
    # voice: gt_agra_date_confession_032
    You need that much courage to talk about the night wind? Heh. ...But I get it. The breeze is nice here.
    # speaker: heroine
    # voice: gt_agra_date_confession_033
    I wonder if it's blowing from the Taj. ...No, I feel restless when I face that way, so I won't check.
    # speaker: narrator
    The words you were going to say fell asleep again in the back of your throat.
}
-> END

// 告白の前置き。返事（confession_result）はデートを始めたときに決まっているので、前置きもそれで分ける。
// 交際が始まる道だけ、彼女から屋上に誘い、背中の字を明かす（交際は旅で1回なので、背中の字も1回）。ロータス寺院のデートを
// した人に明かす（あの場面では読めない。「読めなかった」と答えた人には、約束どおり声で言い直す形で）。
// 断る・「待って」の道は、主人公から誘って言い出す。前に告白していれば、挑み直しの言い出しにする。
// 告白のデートは、ほかのデートと同じく各都市で1回（2026-11-13。返事にかかわらず思い出になる）。アーグラは旅で最初の告白なので、
// 下の cond("date gt_agra_date_confession")・cond("date gt_agra_date_reassurance") は、この告白のデートを繰り返せるように
// （JSON の repeatable）したときだけ真になる（声の収録があるので消さない）。
// 【3】手伝いの knot：告白の前置き（選択なし）
=== gt_agra_confession_lead ===
# speaker: narrator
# quiet: scene
For a while, neither of you spoke. Beyond her shoulder, the white dome floated in the night.
{
- confession_result == "accepted":
    {
    - cond("date gt_agra_date_reassurance"):
        # speaker: heroine
        # emotion: serious
        # voice: gt_agra_confession_lead_001
        I wanted to continue from last time, so I asked you up to the roof. I wanted to give the answer myself.
        # speaker: heroine
        # voice: gt_agra_confession_lead_002
        But before I answer, I want to hear it once more. This time, I'll really take it in.
    - cond("date gt_agra_date_confession"):
        # speaker: heroine
        # emotion: serious
        # voice: gt_agra_confession_lead_003
        Tonight, I'm the one who asked. I've been thinking about what you said ever since.
        # speaker: heroine
        # voice: gt_agra_confession_lead_004
        So I want to hear it just once more. This time, I'll really take it in.
    - else:
        # speaker: heroine
        # emotion: serious
        # voice: gt_agra_confession_lead_005
        I asked you to the roof because there's something I want to say. I wanted to talk about us facing this way.
        # speaker: heroine
        # voice: gt_agra_confession_lead_006
        But first. ...You've had that face, like you're about to say something, this whole time. Tell me first.
    }
    {
    - cond("flag gt_delhi_back_word_secret"):
        // 「読めなかった」と答えた人：ロータス寺院で約束したとおり、声で言い直す。
        # speaker: heroine
        # recall: gt_album_d069
        # voice: gt_agra_confession_lead_011
        Oh, but first, one thing. At the Lotus Temple, the characters I wrote on your back. You said you couldn't read them, right?
        # speaker: heroine
        # voice: gt_agra_confession_lead_012
        They said, “I want to stay a little longer.”
        # speaker: heroine
        # reaction: heroine,shy,blush
        # voice: gt_agra_confession_lead_008
        # photo: gt_album_a124 # photo_caption: The letters on your back: “I want to stay a little longer”
        I promised to say it with my voice, not on your back. ...There, I said it. Now it's your turn.
    - cond("date gt_delhi_date_lotus_temple"):
        // ほかの答えの人：あの場面では読めなかった字を、ここで初めて明かす（2026-11-16）。
        # speaker: heroine
        # recall: gt_album_d069
        # voice: gt_agra_confession_lead_013
        Oh, but first, one thing. The last characters I wrote on your back at the Lotus Temple.
        # speaker: heroine
        # voice: gt_agra_confession_lead_014
        They said, “I want to stay a little longer.”
        # speaker: heroine
        # reaction: heroine,shy,blush
        # voice: gt_agra_confession_lead_015
        # photo: gt_album_a124 # photo_caption: The letters on your back: “I want to stay a little longer”
        When I wrote them, I didn't have the courage to say it out loud. ...There, I said it. Now it's your turn.
    }
- else:
    {
    - cond("date gt_agra_date_confession"):
        # speaker: narrator
        It was you who asked her up to the roof again tonight. She probably knew.
        # speaker: narrator
        Still sitting on the edge, she waited for you to open your mouth.
        { cond("date gt_agra_date_reassurance"):
            # speaker: narrator
            She had once told you that the answer would come from her. Even so, you couldn't help but say it.
        }
        # speaker: heroine
        # voice: gt_agra_confession_lead_009
        You have something to say, right? Okay. I'll listen to the end.
    - else:
        # speaker: narrator
        After dinner, it was you who asked her up to the roof to cool off. She sat on the edge, watching the laundry sway in the wind.
        You thought, if you were going to say it, it was now.
        # speaker: heroine
        # voice: gt_agra_confession_lead_010
        Hm? What's wrong? You have such a serious face.
    }
}
- ->->

::: date gt_agra_date_reassurance
kind: reassurance
title: Until the Chai Gets Cold
description: On the roof after she said "Wait." You don't talk about the answer. Until the chai gets cold, you talk about the usual, silly things.
min_romance_stage: 2
min_affection: 0
reward_only_once: true
background: gt_bg_agra_hotel_rooftop_night
repeatable: false
needs_deferred: true
choice_count: 1
effect_count: 1
:::

// 【3】「待って」と言われた後のデート（kind: reassurance。JSON の needsDeferred で出る。噛み合いの選択は1回）
=== gt_agra_date_reassurance ===
# scene: date
# title: Until the Chai Gets Cold
# when: count agra_stories >= 1
# when: not couple
# when: time night
# background: gt_bg_agra_hotel_rooftop_night
# tint: off
# bgm: stages_of_grief
# speaker: narrator
# photo: gt_album_a130 # photo_caption: Until the Chai Gets Cold
When you got to the hotel roof, she was waiting with two clay cups. Two lines of steam drifted toward the dome of the Taj.
# speaker: heroine
# voice: gt_agra_date_reassurance_001
I got two chai. One is yours.
# speaker: narrator
When you told her your feelings on this roof, she asked you to wait a little. You still haven't heard her answer.
# speaker: heroine
# emotion: serious
# voice: gt_agra_date_reassurance_002
I won't talk about my answer today. ...Instead, until the chai gets cold, let's talk about normal things. The usual silly stuff.
* [“Where should we go tomorrow?” # option: where_tomorrow]
    # profile: attentive
    { romance_result == "negative":
        # speaker: heroine
        # voice: gt_agra_date_reassurance_003
        Tomorrow... Yeah, that's normal. It's normal, but I'm a little nervous.
    - else:
        # speaker: heroine
        # emotion: smile
        # voice: gt_agra_date_reassurance_004
        That's the most normal topic. I'm happy. Tomorrow, can I pick one place I want to go?
    }
* [“The strangest thing you saw today.” # option: strangest_thing]
    # profile: playful
    { romance_result == "negative":
        # speaker: heroine
        # emotion: worried
        # voice: gt_agra_date_reassurance_005
        Something strange... Sorry, I might not have been looking around much today.
    - else:
        # speaker: heroine
        # reaction: heroine,teasing,music
        # voice: gt_agra_date_reassurance_006
        Something strange? The goat walking on the roof. How did it get up there?
    }
* [“When we get back to Japan, what will you eat first?” # option: first_meal_home]
    # profile: honest
    { romance_result == "negative":
        # speaker: heroine
        # emotion: worried
        # voice: gt_agra_date_reassurance_007
        When we get back... Talking about going home makes me a little sad right now.
    - else:
        { cond("date gt_agra_date_ram_bagh"):
            # speaker: heroine
            # reaction: heroine,teasing,music
            # voice: gt_agra_date_reassurance_008
            Salmon onigiri. The convenience store kind, where you peel the wrapper in three steps. Do you remember I said that at Ram Bagh?
        - else:
            # speaker: heroine
            # reaction: heroine,teasing,music
            # voice: gt_agra_date_reassurance_009
            Salmon onigiri. The convenience store kind, where you peel the wrapper in three steps. I miss it a little.
        }
    }
-
# speaker: narrator
Until the chai got cold, you two really talked only about silly things. Like which of Samir's swans had the longer neck.
# speaker: narrator
Grains of spice sank to the bottom of the cups.
# speaker: heroine
# voice: gt_agra_date_reassurance_010
Thank you for waiting. I don't want to say sorry for making you wait. I wanted to say thank you.
# speaker: heroine
# emotion: smile
# voice: gt_agra_date_reassurance_011
I'll tell you my answer myself. When I've really decided. Until then, stay just as you are. Being the same as always helps me the most.
-> END
