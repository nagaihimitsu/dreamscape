INCLUDE modules.ink
-> DONE

// ジャイプールの宿の屋上：告白のデートと、「待って」と言われた後のデート（どちらも2026-11-09 に足すと決めたデート）。
// 告白のデートでは噛み合いの札（# profile:）と関係値の札を書かない。返事は confession_result で分ける。前置きも、同じ返事で分ける（2026-11-09 の直し）。
// 都市ごとに同じ形のファイルがある（gt_agra_hotel_hub_dates.ink）。デリーには告白のデートを置かない（2026-11-20 のユーザー判断）。
// ジャイプールだけ、最後に「待って」の後の彼女の返事（gt_jaipur_date_answer。2026-11-13）がある。地図の出来事は宿で、場面は宿の近くの通り。
// ジャイプールだけ、彼女から先に告白するデート（gt_jaipur_date_her_confession。2026-11-20）がある。出る間は、主人公の告白のデートは出ない。
// 前の都市の告白で断られた後は、新しい通常デートを1つ終えてから告白のデートが出る（# when: date_since_rejection。2026-11-15 から書く人が決める）。
// 選択肢は、告白する3つと、告白しない2つ（# withhold。2026-11-20 のユーザー判断）。告白しない選択肢を選ぶと、返事は決まらず
// （告白の記録は前のまま）、このデートは遊んだことになるので、ジャイプールではもう告白できない。告白した選択肢は gt_jaipur_confessed を立てる
// （「待って」の後の彼女の返事が読む）。前の町で告白したかは、アーグラの告白で立つ gt_agra_confessed で読む（告白しない選択肢では立たない）。

::: date gt_jaipur_date_confession
kind: confession
title: What I Want to Say on the Roof
description: At night on the roof of the hotel in Jaipur. She doesn't miss the look of someone about to say something. "You first. Tell me."
min_romance_stage: 2
min_affection: 0
reward_only_once: true
background: gt_bg_jaipur_hotel_rooftop_night
repeatable: false
needs_deferred: false
choice_count: 1
effect_count: 1
:::

// 【3】
=== gt_jaipur_date_confession ===
# scene: date
# title: What I Want to Say on the Roof
# when: count jaipur_stories >= 1
# when: not couple
# when: time night
# when: date_since_rejection
# when: not condition gt_jaipur_her_turn
# background: gt_bg_jaipur_hotel_rooftop_night
# tint: off
# bgm: immersed
# speaker: narrator
# photo: gt_album_j098 # photo_caption: A rooftop at night, with a band playing
# term: gt_term_dhol
Seen from the hotel roof, the old city turns from pink to orange at night.
# speaker: narrator
Somewhere far away, a wedding band was playing. Drums, trumpets, and someone cheering.
# speaker: heroine
# voice: gt_jaipur_date_confession_001
Is someone getting married in this city every night? The band's music is for strangers, but it makes me happy too.
-> gt_jaipur_confession_lead ->
* [“Even after this trip ends, I want to stay with you. Please go out with me.” # option: stay_together]
    # set: gt_jaipur_confessed
    # speaker: narrator
    Below, a stranger's groom's procession slowly crossed the old city. She held her breath and did not move until it turned the corner.
* [“I like you. What do you think?” # option: ask_her_heart]
    # set: gt_jaipur_confessed
    # speaker: narrator
    The far-off band suddenly went quiet. She did not look away from you.
* [“If I stay quiet, no one will notice. So I'll say it. ...I like you.” # option: say_it_now]
    # set: gt_jaipur_confessed
    # speaker: narrator
    # emotion: smile
    They were words borrowed from Kamla in Delhi. Even the one who said them is somewhere in this city now. She glanced toward the old city and smiled.
* [“...No. More importantly, tell me about you.” # option: hear_her_out]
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
    # voice: gt_jaipur_date_confession_002
    ...Yes. I like you too.
    # speaker: heroine
    # emotion: serious
    # voice: gt_jaipur_date_confession_018
    I wasn't sure, but I wanted to say it in my own words. Not nod just because you said it.
    # speaker: heroine
    # emotion: serious
    # voice: gt_jaipur_date_confession_019
    ...I want to be with you too. Even after the trip ends.
    # speaker: heroine
    # reaction: heroine,teasing,heart
    # photo: gt_album_j100 # photo_caption: A confession on the roof, to the sound of a band
    # voice: gt_jaipur_date_confession_004
    Heh. Your face is something else. I probably have the same face, though.
    # speaker: heroine
    # emotion: smile
    # voice: gt_jaipur_date_confession_005
    Let's decide what happens after the trip together. Where we go, what we eat. Not you deciding for me, but the two of us.
// 前の町（アーグラ）で告白していた場合（2026-11-15）：前と同じ断り方・「待って」を二度聞かせない。
// 前の返事が断りだったか「待って」だったかはゲームの記録で分けられないので、どちらの後でも本当になる言い方にする。
// ここの「待って」の後は、次の日の昼の返事（gt_jaipur_date_answer）が「楽隊と、灯りのせいに」を受けるので、その言葉を残す。
- confession_result == "rejected":
    {
    - cond("flag gt_agra_confessed"):
        # speaker: heroine
        # emotion: serious
        # voice: gt_jaipur_date_confession_012
        I remember the last time on the roof, too. So tonight, I'll say it clearly.
        # speaker: heroine
        # voice: gt_jaipur_date_confession_013
        I'm sorry. I can't be your girlfriend. I thought about it all the way to the last city, and I decided.
        # speaker: narrator
        On a far street, the band played especially loud. Some groom must have turned a corner.
        # speaker: heroine
        # emotion: smile
        # voice: gt_jaipur_date_confession_014
        That's someone else's celebration. ...But this trip we took to get here is ours.
    - else:
        # speaker: heroine
        # emotion: serious
        # voice: gt_jaipur_date_confession_006
        Thank you. I was happy that you said it. That's true.
        # speaker: heroine
        # voice: gt_jaipur_date_confession_007
        But I'm sorry. Right now I can't answer with the same feeling. Answering with a lie would be even worse.
        # speaker: narrator
        On some far street, another band started to play.
        # speaker: heroine
        # emotion: smile
        # voice: gt_jaipur_date_confession_008
        I want to travel with you to the end. That's true too. Tomorrow, like always, will you decide with me where we go?
    }
- else:
    {
    - cond("flag gt_agra_confessed"):
        # speaker: heroine
        # emotion: serious
        # voice: gt_jaipur_date_confession_015
        I heard you last night, and tonight too. Not once did I take it lightly.
        # speaker: heroine
        # emotion: worried
        # voice: gt_jaipur_date_confession_016
        But if I answer tonight, I'll blame the band and the lights. ...It's just so lively.
        # speaker: heroine
        # emotion: smile
        # voice: gt_jaipur_date_confession_017
        So I'll say it myself, somewhere bright. Next time, I'll bring my answer.
        # speaker: narrator
        # stand: close
        The far-off band started again. In time with the beat, she bumped her shoulder against yours just once.
    - else:
        # speaker: heroine
        # emotion: serious
        # voice: gt_jaipur_date_confession_009
        I'm happy. Really happy.
        # speaker: heroine
        # voice: gt_jaipur_date_confession_020
        But if I answer here, I think I'd blame it on the night of the trip. On the roof, the band, the far-off lights.
        # speaker: heroine
        # voice: gt_jaipur_date_confession_021
        ...I don't want that. I want to decide it properly myself.
        # speaker: heroine
        # emotion: worried
        # voice: gt_jaipur_date_confession_011
        I know it's unfair to make you wait. But I don't want to answer lightly. ...Will you wait a little?
        # speaker: narrator
        # stand: close
        # photo: gt_album_j101 # photo_caption: Pinching the edge of your sleeve, gently
        When she finished, she kept looking down at the orange city and, with her fingertips, gently pinched the edge of your sleeve.
    }
}
-> END

// 告白しない選択肢（# withhold）の後。返事は決まらない。前置きで彼女から誘った（confession_result が accepted）か、
// こちらから誘ったかで、彼女の受け止め方を分ける。彼女から誘った道では、彼女も言いかけたことを言わずに終わる
// （この後、彼女からの告白 gt_jaipur_date_her_confession が出ることがある。アーグラの告白で告白していなければ）。
= listen_to_her
{
- confession_result == "accepted":
    # speaker: narrator
    She looked as if she'd been stopped in the middle of a sentence.
    # speaker: heroine
    # reaction: heroine,teasing,sweat
    # voice: gt_jaipur_date_confession_022
    Me? ...I'm the one who said you should go first. Isn't that unfair of me?
    # speaker: heroine
    # emotion: serious
    # voice: gt_jaipur_date_confession_023
    I do have something to say. Ever since the day in Agra when I could say it in front of everyone.
    # speaker: heroine
    # voice: gt_jaipur_date_confession_024
    ...But when my turn came, the band took it all away.
    # speaker: narrator
    On a far street, a trumpet sounded especially high.
    # speaker: heroine
    # emotion: smile
    # voice: gt_jaipur_date_confession_025
    Tonight is fine. I say what I want to say when I want to say it. ...It seems this isn't the time yet. When it comes, I'll say it properly.
- else:
    # speaker: heroine
    # reaction: heroine,surprised,question
    # voice: gt_jaipur_date_confession_026
    My story? ...I thought you were the one who was going to say something.
    # speaker: narrator
    She leaned back on the railing and looked toward the sound of the band.
    # speaker: heroine
    # voice: gt_jaipur_date_confession_027
    Did you notice this city's band plays a different song every night? Yesterday there was one trumpet that was a half-tone off the whole time.
    # speaker: heroine
    # voice: gt_jaipur_date_confession_028
    # photo: gt_album_j102 # photo_caption: A trumpet a half-tone off
    It was off, but it looked like the happiest one. I bet it's better to play, even if you're off.
    # speaker: heroine
    # reaction: heroine,teasing,music
    # voice: gt_jaipur_date_confession_029
    ...I wasn't saying that to anyone in particular, okay?
    # speaker: narrator
    The words you meant to say were lost in the sound of the band, and went somewhere.
}
-> END

= night_breeze
{
- confession_result == "accepted":
    # speaker: narrator
    She looked straight at your face, and then gave a small laugh.
    # speaker: heroine
    # emotion: smile
    # voice: gt_jaipur_date_confession_030
    ...Yeah, it feels nice. Like the daytime heat is leaving the stones.
    # speaker: heroine
    # reaction: heroine,teasing
    # voice: gt_jaipur_date_confession_031
    With a face that was about to say something, you talk about the wind. ...Okay, I'll go along. Tonight I'll fail to say it too.
    # speaker: narrator
    The band's sound moved away, then came close again. Both of you, having missed the moment, looked at the orange city.
- else:
    # speaker: heroine
    # reaction: heroine,surprised,question
    # voice: gt_jaipur_date_confession_032
    Yeah, it feels nice. ...Wait, you needed that face to say that?
    # speaker: narrator
    # photo: gt_album_j103 # photo_caption: So much courage for a comment on the night breeze
    She almost burst out laughing and hid her mouth with her hand.
    # speaker: heroine
    # reaction: heroine,teasing,music
    # voice: gt_jaipur_date_confession_033
    So it takes that much courage to talk about the night breeze. ...Heh. But maybe the night breeze of this city is worth it.
    # speaker: narrator
    The words you meant to say, lost in the band's beat, went back deep into your chest once more.
}
-> END

// 告白の前置き。返事（confession_result）はデートを始めたときに決まっているので、前置きもそれで分ける。
// 交際が始まる道だけ、彼女から屋上に誘い、背中の字を明かす（交際は旅で1回なので、背中の字も1回）。ロータス寺院のデートを
// した人に明かす（あの場面では読めない。「読めなかった」と答えた人には、約束どおり声で言い直す形で）。
// 断る・「待って」の道は、主人公から誘って言い出す。前に告白していれば、挑み直しの言い出しにする。
// 告白のデートは、ほかのデートと同じく各都市で1回（2026-11-13。返事にかかわらず思い出になる）。前の告白はアーグラのもので、
// アーグラで告白する選択肢を選んだときに立つ gt_agra_confessed で読む。
// 【3】手伝いの knot：告白の前置き（選択なし）
=== gt_jaipur_confession_lead ===
# speaker: narrator
# quiet: scene
The shop lights on the street below went out, one by one. In which city was it that you first noticed that silence was not awkward?
{ cond("flag gt_agra_confessed"):
    # speaker: narrator
    You had also told her your feelings once on the roof of the hotel in Agra.
}
{
- confession_result == "accepted":
    {
    - cond("date gt_agra_date_reassurance") or cond("date gt_jaipur_date_reassurance"):
        # speaker: heroine
        # emotion: serious
        # voice: gt_jaipur_confession_lead_001
        I wanted to continue from last time, so I asked you up to the roof. I wanted to say my answer myself.
        # speaker: heroine
        # voice: gt_jaipur_confession_lead_002
        But before I answer, I want to hear it one more time. This time, I'll really take it in.
    - cond("flag gt_agra_confessed"):
        # speaker: heroine
        # emotion: serious
        # voice: gt_jaipur_confession_lead_003
        Tonight, I'm the one who asked you here. I've been thinking about what you said, ever since.
        # speaker: heroine
        # voice: gt_jaipur_confession_lead_004
        So I want to hear it just one more time. This time, I'll really take it in.
    - else:
        # speaker: heroine
        # emotion: serious
        # voice: gt_jaipur_confession_lead_005
        There's something I want to say, so I asked you up to the roof. Tonight, I wanted to be the one to ask.
        # speaker: heroine
        # voice: gt_jaipur_confession_lead_006
        But first. ...You've had a face like you're about to say something this whole time. You go first.
    }
    {
    - cond("flag gt_delhi_back_word_secret"):
        // 「読めなかった」と答えた人：ロータス寺院で約束したとおり、声で言い直す。
        # speaker: heroine
        # recall: gt_album_d069
        # voice: gt_jaipur_confession_lead_012
        Oh, but first, one thing. At the Lotus Temple, the characters I wrote on your back. You said you couldn't read them, right?
        # speaker: heroine
        # voice: gt_jaipur_confession_lead_013
        They said, “I want to stay a little longer.”
        # speaker: heroine
        # reaction: heroine,shy,blush
        # voice: gt_jaipur_confession_lead_008
        I promised to say it with my voice, not on your back. ...There, I said it. So next, it's your turn.
    - cond("date gt_delhi_date_lotus_temple"):
        // ほかの答えの人：あの場面では読めなかった字を、ここで初めて明かす（2026-11-16）。
        # speaker: heroine
        # recall: gt_album_d069
        # voice: gt_jaipur_confession_lead_014
        Oh, but first, one thing. The last characters I wrote on your back at the Lotus Temple.
        # speaker: heroine
        # voice: gt_jaipur_confession_lead_015
        They said, “I want to stay a little longer.”
        # speaker: heroine
        # reaction: heroine,shy,blush
        # voice: gt_jaipur_confession_lead_016
        When I wrote them, I didn't have the courage to say them out loud. ...There, I said it. So next, it's your turn.
    }
    { cond("flag gt_jaipur_mehndi_her_secret") and cond("seen gt_jaipur_hotel_mehndi_morning"):
        # speaker: narrator
        # recall: gt_album_j096
        She opened her palm once and closed it again. At the base of the peacock feather, your name, hidden in mehndi, was still dark.
    }
- else:
    {
    - cond("flag gt_agra_confessed"):
        # speaker: narrator
        Tonight too, it was you who had asked her up to the roof. She probably knew.
        # speaker: narrator
        Looking toward the sound of the band, she waited for you to speak.
        { cond("date gt_agra_date_reassurance") or cond("date gt_jaipur_date_reassurance"):
            # speaker: narrator
            She had once said the answer would come from her. Even so, you couldn't help but say it.
        }
        # speaker: heroine
        # voice: gt_jaipur_confession_lead_009
        You have something to say, right? Okay. I'll listen to the end.
    - else:
        # speaker: narrator
        After dinner, it was you who suggested going up to the roof to cool off.
        # speaker: narrator
        She leaned on the railing, tapping the beat with her fingers to the far-off band.
        You thought, if you were going to say it, it was now.
        # speaker: heroine
        # voice: gt_jaipur_confession_lead_010
        Hm? What's wrong, with that serious face?
    }
}
- ->->

::: date gt_jaipur_date_reassurance
kind: reassurance
title: Until the Chai Gets Cold
description: On the roof after she said "Wait." You don't talk about the answer. Until the chai gets cold, you talk about the usual, silly things.
min_romance_stage: 2
min_affection: 0
reward_only_once: true
background: gt_bg_jaipur_hotel_rooftop_night
repeatable: false
needs_deferred: true
choice_count: 1
effect_count: 1
:::

// 【3】「待って」と言われた後のデート（kind: reassurance。JSON の needsDeferred で出る。噛み合いの選択は1回）
=== gt_jaipur_date_reassurance ===
# scene: date
# title: Until the Chai Gets Cold
# when: count jaipur_stories >= 1
# when: not couple
# when: time night
# until: date gt_agra_date_reassurance
# background: gt_bg_jaipur_hotel_rooftop_night
# tint: off
# bgm: stages_of_grief
# speaker: narrator
# photo: gt_album_j104 # photo_caption: Two chai
When you went up to the hotel roof, she was waiting with two clay cups. With the orange old city behind her, two lines of steam rose side by side.
# speaker: narrator
Since you told her your feelings on the roof, you still hadn't heard her answer.
# speaker: heroine
# voice: gt_jaipur_date_reassurance_001
I got two chai. One is yours.
# speaker: heroine
# emotion: serious
# voice: gt_jaipur_date_reassurance_002
I won't talk about the answer today. ...Instead, until the chai gets cold, let's talk about ordinary things. The usual silly stuff.
* [“Where shall we go tomorrow?” # option: where_tomorrow]
    # profile: attentive
    { romance_result == "negative":
        # speaker: heroine
        # voice: gt_jaipur_date_reassurance_003
        Talking about tomorrow... Yeah, that's ordinary. It's ordinary, but I'm a little nervous.
    - else:
        # speaker: heroine
        # emotion: smile
        # voice: gt_jaipur_date_reassurance_004
        That's the most ordinary kind of talk. I like it. Tomorrow, can I pick one place I want to go?
    }
* [“The weirdest thing you saw today.” # option: strangest_thing]
    # profile: playful
    { romance_result == "negative":
        # speaker: heroine
        # emotion: worried
        # voice: gt_jaipur_date_reassurance_005
        Weird things... Sorry, I think I wasn't looking around much today.
    - else:
        # speaker: heroine
        # reaction: heroine,teasing,music
        # voice: gt_jaipur_date_reassurance_006
        Weird things? The goat walking on the roof. How do you think it got up there?
    }
* [“What will you eat first when we get back to Japan?” # option: first_meal_home]
    # profile: honest
    { romance_result == "negative":
        # speaker: heroine
        # emotion: worried
        # voice: gt_jaipur_date_reassurance_007
        When we get back... Talking about going back feels a little sad right now.
    - else:
        { cond("date gt_agra_date_ram_bagh"):
            # speaker: heroine
            # reaction: heroine,teasing,music
            # voice: gt_jaipur_date_reassurance_008
            A salmon rice ball. The kind where you peel off three parts. Do you remember I said that at Ram Bagh?
        - else:
            # speaker: heroine
            # reaction: heroine,teasing,music
            # voice: gt_jaipur_date_reassurance_009
            A salmon rice ball. From the convenience store, the kind where you peel off three parts. I kind of miss it.
        }
    }
-
# speaker: narrator
Until the chai got cold, the two of you really talked only about silly things. Grains of spice sank to the bottom of the cups.
# speaker: heroine
# voice: gt_jaipur_date_reassurance_010
# photo: gt_album_j105 # photo_caption: Until the Chai Gets Cold
Thank you for waiting. I don't want to say sorry for making you wait. I want to say thank you.
# speaker: heroine
# emotion: smile
# voice: gt_jaipur_date_reassurance_011
I'll give you my answer myself, once I've really decided. Until then, please stay the same as always. That helps me the most.
-> END

::: date gt_jaipur_date_answer
kind: answer
title: An Answer That Doesn't Blame the Night
description: Daytime, after she said "Wait." She leaves the hotel first and turns around in front of Hawa Mahal.
min_romance_stage: 2
min_affection: 0
reward_only_once: true
background: gt_bg_jaipur_hawa_mahal
repeatable: false
needs_deferred: true
choice_count: 1
effect_count: 1
:::

::: memory gt_jaipur_date_answer_memory
title: An Answer That Doesn't Blame the Night
description: In front of Hawa Mahal, in the light of day, her answer. A cow walked right behind you.
:::

// 【3】「待って」の後の、彼女の返事（kind: answer。2026-11-13 のユーザー判断「彼女から返事をする場面を足す」）。
// ジャイプールは旅の最後の都市なので、ここの告白で「待って」と言われると、後の都市の告白で告白し直せない。そこで、彼女から返事をする。
// 主人公はもう一度告白しない（告白は各都市で1回）。彼女が誘い、彼女が先に話す。
// 地図に出るのは、ジャイプールの告白のデートで「待って」と言われた後（JSON の needsDeferred と、頭の # when: flag。ジャイプールで告白する
// 選択肢を選んだ印。告白しない選択肢を選んだときは、アーグラの「待って」が残っていても出ない）の昼（# when: time day）。
// 告白は夜にしか出ないので、返事は早くても次の日の昼になる（「旅の夜のせいにしたくない」と言った彼女が、昼を選ぶ）。
// 地図の # when: は出かける前の時刻で読むので、遠くから夕方に出ると夜に始まってしまう。そこで travel/jaipur.json のこの出来事に
// endWindows（18:00までに終わる）を書き、宿に着くのが17:30を過ぎる日は始められないようにした（2026-11-23）。
// ジャイプールのエピローグを読むと旅が終わる（最後の都市）。「待って」は夜で、フィナーレは昼なので、
// 次の日の朝、宿の出来事として、フィナーレより先に選べる（強制はしない）。フィナーレを先に遊んでも、旅の後の街歩きにまだ出る（# until: を書かない）。
// 返事は、デートを始めたときの関係の値で決まる（confession_result：告白が成立する条件を満たせば accepted、満たさなければ rejected。
// 乱数では決めず、もう一度「待って」にもならない）。噛み合いの札（# profile:）と関係値の札は書かない。
// 選択は、返事を聞いた後の主人公の返し（1回。choiceCount）。交際が始まる道だけ、思い出 gt_jaipur_date_answer_memory を残す。
// 場所：宿（バディー・チャウパル付近）から角をひとつ曲がったハワー・マハルの正面の通り。格子窓の目的・窓の数・入口・町の色の由来は
// 観光とフィナーレのクイズの答えなので、ここでは言わない（見えるもの：桃色の正面と、たくさんの小さな窓だけ）。
// 前の「待って」の後のデート（どの都市でも）を遊んでいれば、「わたしから言う」の約束を一言。フィナーレの後なら、通りで踊った夜を一言。
=== gt_jaipur_date_answer ===
# scene: date
# title: An Answer That Doesn't Blame the Night
# when: flag gt_jaipur_confessed
# when: time day
# background: gt_bg_jaipur_hawa_mahal
# bgm: inner_light
# speaker: narrator
She was already waiting at the hotel entrance. She said only “It's just nearby,” and turned one corner.
Sunlight was shining on the front of the Hawa Mahal. The city that looked orange from the night roof was now properly pink.
# speaker: heroine
# voice: gt_jaipur_date_answer_001
# photo: gt_album_j110 # photo_caption: In the pink city by day
Look. The color is totally different from the night. ...Maybe this is the city's everyday face.
# speaker: narrator
The sound of a shop shutter going up somewhere. A cow slowly crossing the street. There was no sound of a band anywhere.
# speaker: narrator
Since the night you told her your feelings on the roof, you still hadn't heard her answer.
# speaker: heroine
# emotion: serious
# voice: gt_jaipur_date_answer_002
On the roof I said I didn't want to blame the night. The band, the lights. That's why I chose daytime. The most ordinary time.
{ cond("date gt_agra_date_reassurance") or cond("date gt_jaipur_date_reassurance"):
    # speaker: heroine
    # voice: gt_jaipur_date_answer_003
    I promised my answer would come from me. So today, it comes from me.
}
{ cond("done gt_jaipur_finale_battle"):
    # speaker: heroine
    # emotion: smile
    # voice: gt_jaipur_date_answer_004
    Besides, I danced in the middle of the street. I felt like I could say it properly in the middle of a street.
}
{ confession_result == "accepted":
    -> yes
- else:
    -> not_now
}

= yes
# speaker: heroine
# quiet: scene
# pause: 600
# voice: gt_jaipur_date_answer_005
I like you. ...I want to go out with you. Even after the trip ends, I want to be with you.
# speaker: heroine
# reaction: heroine,teasing,blush
# voice: gt_jaipur_date_answer_006
# photo: gt_album_j111 # photo_caption: Saying “I like you” next to a cow
I'm saying this in the daytime, next to a cow. Now I can't blame it on the night.
# speaker: narrator
The cow from before passed right behind her. She held back a laugh and kept looking at you.
* [“I like you too. Even in daylight, it's the same.” # option: same_by_day]
    # memory: gt_jaipur_date_answer_memory
    # speaker: heroine
    # reaction: heroine,shy_deep,heart
    # voice: gt_jaipur_date_answer_007
    I knew. ...That's a lie. I was a little scared. I'm glad I could hear it now.
* [“Say it again.” # option: say_it_again]
    # memory: gt_jaipur_date_answer_memory
    # speaker: heroine
    # reaction: heroine,teasing_big,music
    # voice: gt_jaipur_date_answer_008
    No. Only once a day. ...Just kidding. I like you. There, that's twice. The third one I'm saving for tonight.
* [Silently hold out your hand # option: offer_hand]
    # memory: gt_jaipur_date_answer_memory
    # speaker: narrator
    She hesitated for a moment, then laid her hand over yours.
    # speaker: heroine
    # reaction: heroine,shy,blush
    # voice: gt_jaipur_date_answer_009
    # photo: gt_album_j112 # photo_caption: With so many windows
    ...Heh. With so many windows, too. Well, fine. Let them see.
-
# speaker: heroine
# emotion: smile
# voice: gt_jaipur_date_answer_010
So, can I decide the first place we go as a couple? ...I've already decided, though.
-> END

= not_now
# speaker: heroine
# quiet: scene
# voice: gt_jaipur_date_answer_011
I thought about it properly. Not with the feelings of the night, but in the brightness of day. ...And I decided.
# speaker: heroine
# voice: gt_jaipur_date_answer_012
I can't be with you as a couple right now. That's my answer. I'm sorry I made you wait.
# speaker: narrator
# photo: gt_album_j113 # photo_caption: Under many small windows
She did not look away. Many small windows looked down on the two of you from above.
# speaker: heroine
# voice: gt_jaipur_date_answer_013
I was really happy that you were beside me on this trip. That's true, apart from my answer.
* [“Thank you for telling me.” # option: thank_her]
    # speaker: heroine
    # voice: gt_jaipur_date_answer_014
    Yeah. ...I was scared to say it. But ending the trip in silence would have been worse.
* [“I'll walk by myself for a little while.” # option: walk_alone]
    # speaker: heroine
    # voice: gt_jaipur_date_answer_015
    Okay. I'll wait at the hotel. When you come back, let's have chai. This time, my treat.
* [“Let's keep the rest of the trip just like always.” # option: as_usual]
    # speaker: heroine
    # reaction: heroine,exasperated,sweat
    # voice: gt_jaipur_date_answer_016
    I was going to say that. ...You said it first.
-
# speaker: narrator
Across the street, another shutter went up. The city was moving as usual.
-> END

::: date gt_jaipur_date_her_confession
kind: confession
title: Let Me Say It First
description: At night on the roof of the hotel in Jaipur. Tonight, she was the one who tugged your sleeve. "Come to the roof. ...Tonight, it's my turn to ask."
min_romance_stage: 2
min_affection: 0
reward_only_once: true
background: gt_bg_jaipur_hotel_rooftop_night
repeatable: false
needs_deferred: false
choice_count: 1
effect_count: 1
:::

// 【3】彼女から先に告白するデート（kind: confession。2026-11-20 のユーザー判断「インド編ではヒロインから先に告白される展開も作りたい」）。
// デリーでカムラに言われた「言いたいことは言いなさい」（デリーのエピローグ）と、アーグラで、人前で自分の言葉で言えたこと（アーグラの
// フィナーレとエピローグ）を受けて、彼女が自分から言う。アーグラはエピローグの後も街に残れる（2026-11-29から、
// インド編は自分で出発を選ぶ。manifest.json の cityTransition）が、物語の流れとして、成長の後の告白はジャイプールに置く。
// 出る条件は名前付きの条件 gt_jaipur_her_turn（progression/story.json）：まだ恋人でない、今告白すれば受け入れられる関係
// （confession_ready。親しさ・信頼・恋愛の意識・終えたデートの数が、告白が成立するしきい値に届いている）、主人公がアーグラ・
// ジャイプールの告白のデートで告白していない（gt_agra_confessed・gt_jaipur_confessed）、まだこのデートを遊んでいない。
// アーグラで条件を満たしていれば、ジャイプールで観光を1つ終えた最初の夜から、ジャイプールで満たせば、その後の夜から出る。
// これが出る間は、主人公の告白のデート（gt_jaipur_date_confession）は出ない（彼女が先）。
// 返事（confession_result）は、ほかの告白と同じく、デートを始めたときの関係の値で決まる（乱数では決めない）。出る条件が
// confession_ready なので、ふつうは accepted。始めるまでに関係の値が変わって受け入れられない値になったときだけ、彼女は言いかけて
// やめる（告白しない選択肢 # withhold だけの道。返事は決まらず、主人公の告白のデートがまた出る）。
// 交際が始まる道では、ほかの屋上の告白と同じく、背中の字（ロータス寺院）とメヘンディの名前を一度だけ受ける。
=== gt_jaipur_date_her_confession ===
# scene: date
# title: Let Me Say It First
# when: count jaipur_stories >= 1
# when: time night
# when: condition gt_jaipur_her_turn
# background: gt_bg_jaipur_hotel_rooftop_night
# tint: off
# bgm: immersed
# speaker: narrator
After dinner, in front of the stairs to the room, someone tugged your sleeve. When you turned, she was pointing upward.
# speaker: heroine
# emotion: serious
# voice: gt_jaipur_date_her_confession_001
# photo: gt_album_j106 # photo_caption: “Come to the roof.”
Come to the roof. ...Tonight, it's my turn to ask.
# speaker: narrator
The old city seen from the roof was blurred in orange. On a far street, some band was playing again tonight.
She turned around in front of the railing and stood facing you before you could stand next to her.
# speaker: heroine
# voice: gt_jaipur_date_her_confession_002
# photo: gt_album_j107 # photo_caption: “Don't stand beside me.”
Don't stand beside me. ...Tonight I want to say it looking at your face.
{ confession_result == "accepted":
    -> say_it
- else:
    -> not_tonight
}

= say_it
# speaker: heroine
# emotion: serious
# voice: gt_jaipur_date_her_confession_003
On the last morning in Delhi, Kamla said it, remember? Say what you want to say.
# speaker: heroine
# voice: gt_jaipur_date_her_confession_026
It was heavy, coming from someone who didn't say it for sixty years.
# speaker: heroine
# voice: gt_jaipur_date_her_confession_027
In Agra, when I couldn't say we weren't newlyweds, it kept ringing in my ears.
# speaker: heroine
# emotion: smile
# voice: gt_jaipur_date_her_confession_005
But in front of the Taj, in front of everyone, I could say it. And when I said it, it was less scary than I thought.
{ cond("date gt_agra_date_confession"):
    # speaker: heroine
    # voice: gt_jaipur_date_her_confession_006
    On the roof in Agra, you were about to say something, weren't you? ...I was about to say something then too.
}
# speaker: heroine
# quiet: scene
# pause: 800
# voice: gt_jaipur_date_her_confession_007
So I'll say it. ...I like you.
# speaker: heroine
# emotion: serious
# voice: gt_jaipur_date_her_confession_008
When I stop, you wait without saying anything. You don't tell me to decide, you ask what I want to do.
# speaker: heroine
# voice: gt_jaipur_date_her_confession_009
...That's what I like about you.
# speaker: heroine
# voice: gt_jaipur_date_her_confession_010
I want you to go out with me. Even after the trip ends, I want to be with you. Not because someone told me to. Because I want to.
{
- cond("flag gt_delhi_back_word_secret"):
    // 「読めなかった」と答えた人：ロータス寺院で約束したとおり、声で言い直す。
    # speaker: heroine
    # recall: gt_album_d069
    # voice: gt_jaipur_date_her_confession_011
    The characters I wrote on your back at the Lotus Temple. You said you couldn't read them, right? They said, “I want to stay a little longer.”
    # speaker: heroine
    # reaction: heroine,shy,blush
    # voice: gt_jaipur_date_her_confession_012
    I promised to say it with my voice, not on your back. ...That was the rest of it.
- cond("date gt_delhi_date_lotus_temple"):
    # speaker: heroine
    # recall: gt_album_d069
    # voice: gt_jaipur_date_her_confession_013
    The last characters I wrote on your back at the Lotus Temple. They said, “I want to stay a little longer.”
    # speaker: heroine
    # reaction: heroine,shy,blush
    # voice: gt_jaipur_date_her_confession_014
    When I wrote them, I didn't have the courage to say them out loud. ...That was the rest of it.
}
{ cond("flag gt_jaipur_mehndi_her_secret") and cond("seen gt_jaipur_hotel_mehndi_morning"):
    # speaker: narrator
    # recall: gt_album_j096
    She opened the palm she had been holding closed. At the base of the peacock feather, your name, hidden in mehndi, was still dark.
}
# speaker: narrator
# photo: gt_album_j108 # photo_caption: So I'll say it
When she finished, she let out a big breath. Even in the orange light, you could see she was red up to her ears.
# speaker: heroine
# reaction: heroine,teasing,blush
# voice: gt_jaipur_date_her_confession_015
...There, I said it. It didn't take sixty years. Now it's your turn.
* [“I like you too. ...I didn't think you'd say it first.” # option: me_too]
    # speaker: heroine
    # reaction: heroine,teasing_big,music
    # voice: gt_jaipur_date_her_confession_016
    Heh. Whoever says it first wins, I guess.
    # speaker: heroine
    # reaction: heroine,shy_deep,heart
    # voice: gt_jaipur_date_her_confession_017
    ...But I'm glad I heard it. I really was scared.
* [“I've been wanting to say it for a long time. ...Let's stay together.” # option: stay_together]
    # speaker: heroine
    # reaction: heroine,teasing,heart
    # voice: gt_jaipur_date_her_confession_018
    I knew. Every time we came up to the roof, you had that face.
    # speaker: heroine
    # reaction: heroine,shy_deep,blush
    # voice: gt_jaipur_date_her_confession_019
    ...Yeah. Let's stay together.
* [“We have to report to Kamla.” # option: tell_kamla]
    # speaker: heroine
    # reaction: heroine,surprised,interrobang
    # voice: gt_jaipur_date_her_confession_020
    ...You're saying that now? Before my answer?
    # speaker: narrator
    When you answered shortly, “I like you,” she burst out laughing, and then pressed her forehead against your shoulder just once.
    # speaker: heroine
    # reaction: heroine,shy,blush
    # voice: gt_jaipur_date_her_confession_021
    Yeah. Let's report. The two of us. “We said what we wanted to say.”
-
# speaker: heroine
# reaction: heroine,teasing,heart
# photo: gt_album_j109 # photo_caption: The roof, where you spoke first
# voice: gt_jaipur_date_her_confession_022
Let's decide what happens after the trip together. ...Though I already decided the first thing.
# speaker: narrator
In the distance, the band played especially loud.
# speaker: narrator
Even knowing it was someone else's celebration, tonight it felt a little like it was playing for you two.
-> END

// 始めるまでに関係の値が変わり、今は受け入れられない値になった道（ふつうは通らない）。彼女は言いかけてやめる。返事は決まらない。
= not_tonight
# speaker: heroine
# emotion: worried
# voice: gt_jaipur_date_her_confession_023
Um... I'm sorry. I think I'll skip it tonight after all.
# speaker: heroine
# voice: gt_jaipur_date_her_confession_024
What I was going to say suddenly won't take a proper shape. I'm sorry for calling you here.
* [“I'll listen anytime.” # option: anytime]
    # withhold
    # speaker: heroine
    # emotion: smile
    # voice: gt_jaipur_date_her_confession_025
    ...Yeah. Thank you. I knew you'd say that.
-
# speaker: narrator
The two of you listened to the band for a while. What she'd started to say was still in her hands.
-> END
