INCLUDE modules.ink
-> DONE

// 宿の場所のファイル：到着とエピローグ（2026-11-10 に新しい書き方へ形を移した）

// 到着。都市に着いた時点の場面（# at: arrive jaipur・# priority: +1。都市の名前の絵の後に出る）。
=== gt_jaipur_arrival ===
# scene
# at: arrive jaipur
# priority: +1
# background: gt_bg_jaipur_hotel_window
# speaker: narrator
The hotel in Jaipur was near the wall of the old city.
# speaker: narrator
The wall outside the window, the house across the street, the gate on the road were all painted a dull pink.
# speaker: heroine
# reaction: heroine,happy,sparkle
# voice: gt_jaipur_arrival_001
# photo: gt_album_j001 # photo_caption: The whole city is pink
The whole city really is pink... A little redder than in the photos. The color of an evening sky.
# background: gt_bg_jaipur_hotel_room
# speaker: narrator
As soon as she put down her bags, {heroine_name} opened her phone. It was a message from Kamla's grandson, Aman.
# speaker: narrator
He was the groom of the wedding you'd been invited to in Delhi. After she decided on the roof in Agra, she had written back: "We'll come."
# speaker: gt_aman
# phone: received
# term: gt_term_baraat
The groom's procession will pass near the Hawa Mahal in the old city on the last night of your trip.
# speaker: gt_aman
# phone: received
My grandmother has already moved to my uncle's house in Jaipur. She says she'll make you dance. There is no escape.
# speaker: heroine
# reaction: heroine,surprised_big,interrobang
# voice: gt_jaipur_arrival_002
# photo: gt_album_j002 # photo_caption: “M-make me dance...!?”
M-make me dance...!? I said I'd go, but I didn't say I'd dance...!
# background: gt_bg_jaipur_hotel_hub
# speaker: narrator
What should you wear, and what should you bring as a gift? When you asked at the front desk, the woman there laughed.
# speaker: gt_jaipur_hotel_front
# term: gt_term_shagun
# voice: gt_jaipur_arrival_jaipur_hotel_front_001
# photo: gt_album_j003 # photo_caption: A number that doesn't divide is lucky # photo_with: gt_jaipur_hotel_front
A wedding gift is cash in an envelope. Add one rupee at the end of the amount. A number that doesn't divide evenly is lucky.
# speaker: heroine
# reaction: heroine,smile,question
# voice: gt_jaipur_arrival_003
So the number that doesn't divide is luckier. ...That's a nice way to think. It feels like it doesn't end, it keeps going.
# speaker: narrator
# leave: gt_jaipur_hotel_front
Away from the desk, she wrote it in her notebook. Envelope, one rupee, dancing to be discussed. Two lines were drawn through the last item.
# speaker: heroine
# reaction: heroine,exasperated,sweat
# voice: gt_jaipur_arrival_004
# photo: gt_album_j004 # photo_caption: Two lines through “dancing to be discussed”
There's probably no room to discuss it. It's Kamla, after all.
# speaker: heroine
# emotion: smile
# voice: gt_jaipur_arrival_006
The wedding is on the last night. Before that, I want to see this city properly. The fort, the palace full of windows, the instruments that measure the sky.
# speaker: heroine
# emotion: smile
# voice: gt_jaipur_arrival_007
# photo: gt_album_j005 # photo_caption: This time, from me too
...This time, I'll say where I want to go too.
-> END

// エピローグ。フィナーレの場面の頭の # then: がこの場面を開き、終えると都市クリア（# on_done: clear）。
=== gt_jaipur_epilogue ===
# scene
# on_done: clear
# person: gt_kamla
# bgm: touching_moments_four
# background: gt_bg_jaipur_hotel_courtyard
# tint: off
# speaker: narrator
# se: gt_auto_rickshaw_horn
The next morning, in the hotel courtyard. In front of the two of you, packed and ready, an auto-rickshaw stopped.
# speaker: narrator
The person who got out was Kamla, in a pink sari.
# speaker: narrator
In Delhi, you two saw Kamla off. This morning, Kamla came to you. She must have gotten the name of the guesthouse from Aman.
# speaker: narrator
The driver was complaining about something. It seemed she had bargained the fare down by half.
# speaker: heroine
# reaction: heroine,surprised,sparkle
# photo: gt_album_j133 # photo_caption: Kamla came by auto-rickshaw # photo_with: gt_kamla
# voice: gt_jaipur_epilogue_001
Kamla! It's only the day after yesterday, and you're already bargaining...
# speaker: enemy
# voice: gt_jaipur_epilogue_kamla_001
The drivers in Jaipur are more honest than in Delhi. He gave in after thirty seconds.
# speaker: narrator
Kamla sat down on a courtyard chair and held out her hand. It was a gesture that meant, hand over that scrap of cardboard I gave you in Delhi.
# speaker: narrator
# photo: gt_album_j134 # photo_caption: The sixth line on the cardboard: “The night we danced in the street” # photo_with: gt_kamla
When {heroine_name} took it out of the guidebook, Kamla added one more line under the five lines with a permanent marker.
# speaker: narrator
# item_out: gt_delhi_kamla_memo 6
At the very bottom of the scrap that came back, the ink was still wet.
# speaker: enemy
# recall: gt_album_j129
# voice: gt_jaipur_epilogue_kamla_002
Jaipur. The night we danced in the street.
# speaker: heroine
# reaction: heroine,shy,blush
# voice: gt_jaipur_epilogue_002
...Is that mine?
# speaker: enemy
# voice: gt_jaipur_epilogue_kamla_003
It's mine. But I'll give it to you too.
# speaker: enemy
# voice: gt_jaipur_epilogue_kamla_004
Last night, the bride's grandmother walked down the street with the procession for the first time in the sixty years since she married in.
# speaker: enemy
# voice: gt_jaipur_epilogue_kamla_005
Next year she'll go to see Gangaur with that woman. Not from a window, from below.
# speaker: narrator
# recall: gt_album_d001
# se: pen_click
Kamla capped the pen and looked at the two of you in turn. Then she spoke the way she had when you first met in an alley in Delhi.
# speaker: enemy
# photo: gt_album_j135 # photo_caption: “Don't stay quiet.” # photo_with: gt_kamla
# voice: gt_jaipur_epilogue_kamla_011
Your companion is quiet as ever. Good men are quiet.
# speaker: enemy
# voice: gt_jaipur_epilogue_kamla_012
...But you, don't stay quiet. Don't wait sixty years like me.
{
- ending_reached:
    # speaker: heroine
    # emotion: smile
    # voice: gt_jaipur_epilogue_003
    # photo: gt_album_j136 # photo_caption: “I already said it.” # photo_with: gt_kamla
    Yes. ...I already said it. And from now on I'll say it whenever I want to.
    # speaker: enemy
    # voice: gt_jaipur_epilogue_kamla_007
    Good. It's fine to say too much.
// 告白に「恋人にはなれない」と答えた後（2026-12-03）。段階は下がらないので、romance_stage >= 3 より先に分ける。
- cond("rejected"):
    # speaker: heroine
    # emotion: serious
    # voice: gt_jaipur_epilogue_013
    I said it. That I can't be his girlfriend. ...Even the hard thing, I said it myself.
    # speaker: enemy
    # voice: gt_jaipur_epilogue_kamla_013
    That needed saying too. Much better than sixty years of silence.
- romance_stage >= 3:
    # speaker: heroine
    # reaction: heroine,shy,blush
    # voice: gt_jaipur_epilogue_004
    ...Not yet. But I won't wait sixty years. I promise.
    # speaker: enemy
    # voice: gt_jaipur_epilogue_kamla_008
    Don't make promises lightly. ...If you make one, keep it.
- romance_stage == 2:
    # speaker: heroine
    # reaction: heroine,shy,sweat
    # voice: gt_jaipur_epilogue_005
    It's n-not like that... But I'll make sure to say what I want to say.
    # speaker: enemy
    # voice: gt_jaipur_epilogue_kamla_009
    A girl who says “it's not like that” is usually exactly like that.
- else:
    # speaker: heroine
    # voice: gt_jaipur_epilogue_006
    We're travel companions. ...But I can say clearly that I'm glad we could be together on this trip.
    # speaker: enemy
    # voice: gt_jaipur_epilogue_kamla_010
    That's enough. That's about right for a first word.
}
# speaker: narrator
# leave: enemy
Kamla stood up and got into the waiting auto-rickshaw.
# speaker: narrator
The driver said something again, and Kamla shot back.
# speaker: narrator
With laughter, she disappeared around a corner of the pink city.
# speaker: narrator
# quiet: scene
# item_out: gt_delhi_kamla_memo
{heroine_name} looked at the scrap of cardboard. Five lines from Delhi, and one line from Jaipur.
# speaker: narrator
# photo: gt_album_j137 # photo_caption: The line for Agra is empty
The line for Agra is empty.
# speaker: narrator
In Agra, {heroine_name} told a true story in front of everyone, instead of the famous guide's legend.
# speaker: heroine
# voice: gt_jaipur_epilogue_007
I have to write the Agra one myself. ...The true story, in short.
{
- ending_reached:
    # speaker: heroine
    # emotion: smile
    # voice: gt_jaipur_epilogue_008
    I'll tell you the most important thing I learned in India. ...I like you. I decided to say it when I want to.
    # speaker: heroine
    # reaction: heroine,teasing,blush
    # voice: gt_jaipur_epilogue_009
    # photo: gt_album_j138 # photo_caption: For not waiting sixty years
    Heh. That was for not waiting sixty years.
- cond("rejected"):
    # speaker: heroine
    # emotion: smile
    # voice: gt_jaipur_epilogue_014
    I won't take back my answer. ...But I'm really glad we were together on this trip. That's true too.
// 「待って」の後のデートで「答えは、わたしから言うね」と約束し、返事の場面がないまま旅が終わる道（2026-12-03）。
- cond("done gt_agra_date_reassurance") or cond("done gt_jaipur_date_reassurance"):
    # speaker: heroine
    # emotion: serious
    # voice: gt_jaipur_epilogue_015
    I promised I'd give you my answer, and I still haven't.
    # speaker: heroine
    # emotion: smile
    # voice: gt_jaipur_epilogue_016
    I don't want it to be because the trip is ending. So I'll tell you after we go home, on a normal day. ...I won't make you wait sixty years.
- romance_stage >= 3:
    # speaker: heroine
    # emotion: smile
    # voice: gt_jaipur_epilogue_010
    Can I say where we go on the next trip this time? ...There's a place I already want to go with you.
- romance_stage == 2:
    # speaker: heroine
    # reaction: heroine,smile,music
    # voice: gt_jaipur_epilogue_011
    It was fun. ...I'm glad I came with you. This isn't just the mood of the moment, okay?
- else:
    # speaker: heroine
    # voice: gt_jaipur_epilogue_012
    Thank you. If I'd been alone, I'd probably have just watched from inside the window.
}
# speaker: narrator
# photo: gt_album_j139 # photo_caption: The lightest and most important thing
She tucked the scrap back in the very front of the guidebook and closed her bag.
# speaker: narrator
Among the things in her travel bag, it had become the lightest and the most important.
-> END
