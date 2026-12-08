INCLUDE modules.ink
-> DONE

// 宿の場所のファイル：到着とエピローグ（2026-11-10 に新しい書き方へ形を移した）

// 到着。都市に着いた時点の場面（# at: arrive delhi・# priority: +1。都市の名前の絵の後に出る）。
// 【3】足した札：カムラの段ボールのメモを受け取る
// 旅の最初の場面は、この前の空港の場面（gt_delhi_inserts.ink の gt_delhi_arrive_hands。ロゴの前）。
// 落花生の前振り（2026-11-23）：彼女が落花生を目で追う → カムラが一粒くれて「欲しいものは、欲しいと言いなさい」。
// 一粒は、目の前の落花生と、「旅の連れです！」と言ったばかりの連れの両方を指す。
// 2026-12-03 改稿：宿の主人の出迎えと挨拶を足し、メモを書く理由と「五つ回ってきなさい」を台詞にした。
// メモがデリー編の行き先の一覧（四つの観光地と、フィナーレの五行目）だと、ここで分かるようにする。
=== gt_delhi_arrival ===
# scene
# at: arrive delhi
# priority: +1
# person: gt_kamla
# on_done: item gt_delhi_kamla_memo
# background: gt_bg_delhi_hotel_alley
# speaker: narrator
You got out of the car from the airport. The guesthouse was at the end of a narrow alley in a quiet neighborhood. From the old house next door, cardboard boxes were being carried out one after another.
# speaker: narrator
# term: gt_term_peanuts
# photo: gt_album_d001 # photo_caption: Kamla, the general of the alley # photo_with: gt_kamla
In the middle of the alley, a small old woman in a shawl sat on a chair, cracking peanuts and giving orders to the movers. Like a general.
# speaker: gt_delhi_hotel_owner
# voice: gt_delhi_arrival_delhi_hotel_owner_001
Welcome. That was a long trip. ...Ah, that's Kamla from next door. She's the boss of this alley.
# speaker: narrator
{heroine_name} put her hands together in front of her chest and said hello in a slightly nervous voice.
# speaker: heroine
# emotion: smile
# voice: gt_delhi_arrival_007
Namaste. Nice to meet you. We're staying at the guesthouse next door from today.
# speaker: narrator
The old woman kept cracking peanuts. She looked the two of you up and down.
# speaker: enemy
# cutin: name
# voice: gt_delhi_arrival_kamla_001
Kamla, seventy-nine. Sixty years in this house. My husband, Prakash, went first. In a few days, I move to my son's home in Jaipur.
# speaker: narrator
# photo: gt_album_d002 # photo_caption: My guidebook failed at first sight # photo_show: small # photo_with: gt_kamla
She said it all in one breath. Then she pulled the guidebook from under {heroine_name}'s arm, flipped through it, and snorted.
# speaker: enemy
# voice: gt_delhi_arrival_kamla_002
The photos are too pretty.
# speaker: heroine
# reaction: heroine,exasperated,sweat
# voice: gt_delhi_arrival_001
My guidebook failed at first sight...
# speaker: enemy
# voice: gt_delhi_arrival_kamla_010
This Delhi doesn't exist anywhere. I'll write you mine.
# speaker: narrator
# term: gt_term_devanagari
# photo: gt_album_d003 # photo_caption: A map on a scrap of cardboard # photo_with: gt_kamla
Kamla took a box from a mover, tore off a corner, and started writing with a marker. Five lines in Hindi, without stopping once.
# speaker: heroine
# reaction: heroine,surprised,sweat
# voice: gt_delhi_arrival_008
Um... it would really help if you could write it in English.
# speaker: enemy
# voice: gt_delhi_arrival_kamla_011
My city, my language. I'll read it to you. Write it down.
# speaker: narrator
# item_show: gt_delhi_kamla_memo
She translated it line by line, in a blunt voice. {heroine_name} hurried to write the translation in the margin.
# speaker: enemy
# voice: gt_delhi_arrival_kamla_003
This is my map of Delhi. The Red Fort, after dark. Qutb Minar, the iron pillar, I can't hug it anymore, how annoying.
# speaker: enemy
# voice: gt_delhi_arrival_kamla_004
# term: gt_term_humayun
Humayun's Tomb, the shade of the third tree from the east gate. Jama Masjid, morning nihari, the shop at the bottom of the steps.
# speaker: narrator
Only the fifth line had no place name.
# speaker: enemy
# voice: gt_delhi_arrival_kamla_005
Your last shopping, where the moon fell into the water.
# speaker: narrator
When you asked what it meant, you got only one answer.
# speaker: enemy
# voice: gt_delhi_arrival_kamla_006
If I explain it, it's boring.
# speaker: enemy
# voice: gt_delhi_arrival_kamla_012
Go to all five. Not in photos. See them with your own eyes.
# speaker: narrator
Kamla turned back to the movers. The guesthouse owner picked up your bags and spoke quietly.
# speaker: gt_delhi_hotel_owner
# leave: gt_delhi_hotel_owner
# voice: gt_delhi_arrival_delhi_hotel_owner_002
I've never seen her write anything for a guest. And I've lived in this alley for twenty years.
# speaker: narrator
Another peanut shell cracked, nice and clean. {heroine_name}'s eyes followed her hands.
# speaker: enemy
# voice: gt_delhi_arrival_kamla_007
# term: gt_term_delhi_metro
If you go out, take the metro. I take the women's car. With auto-rickshaw drivers, I always fight about the price.
# speaker: narrator
Then she pointed her chin at you, standing behind {heroine_name}.
# speaker: enemy
# voice: gt_delhi_arrival_kamla_008
# photo: gt_album_d004 # photo_caption: “H-he's my travel companion!” # photo_with: gt_kamla
Your friend has been quiet all this time. A good man stays quiet.
{ ending_reached:
    # speaker: heroine
    # reaction: heroine,shy,blush
    # voice: gt_delhi_arrival_002
    H-he's my boyfriend. ...I'm not used to saying it to people yet.
- else:
    # speaker: heroine
    # reaction: heroine,surprised_big,blush
    # voice: gt_delhi_arrival_003
    H-he's my travel companion! ...Please don't translate that.
}
# speaker: narrator
# photo: gt_album_d005 # photo_caption: One peanut in my palm # photo_with: gt_kamla
Kamla didn't laugh. She put one peanut in {heroine_name}'s palm.
# speaker: enemy
# voice: gt_delhi_arrival_kamla_009
Delhi is a pushy city. If you want something, say you want it. If you stay quiet, no one notices.
# speaker: heroine
# reaction: heroine,teasing,music
# voice: gt_delhi_arrival_005
...Yes, I'll remember. Still, this is more like a code than a map.
# speaker: heroine
# voice: gt_delhi_arrival_006
Since we're here, I want to visit them all and solve it. ...Hey, will you solve it with me?
-> END

// エピローグ。フィナーレの場面の頭の # then: がこの場面を開き、終えると都市クリア（# on_done: clear）。
// 【3】足した札：アマンの結婚式の案内を受け取る
=== gt_delhi_epilogue ===
# scene
# on_done: clear
# person: gt_aman
# on_done: item gt_delhi_aman_wedding_invitation
# bgm: touching_moments_four
# background: gt_bg_delhi_hotel_room
# tint: off
# speaker: narrator
# photo: gt_album_d117 # photo_caption: Five lines of Delhi, all visited
Late at night, in the room. Packing for Agra had stopped halfway, and {heroine_name} was looking at the piece of cardboard.
# speaker: narrator
# item_out: gt_delhi_kamla_memo
Five lines of Delhi. We went to all of them.
# speaker: narrator
# se: door_knock
# term: gt_term_kulhad
There was a knock. Aman stood there, holding three small clay cups of chai between his fingers.
# speaker: enemy
# voice: gt_delhi_epilogue_aman_001
I'm sorry for what I said earlier. I decided you had taken my grandmother out.
# speaker: heroine
# voice: gt_delhi_epilogue_001
No. ...If I were in your place, Aman, I think I would have said the same.
# speaker: narrator
# term: gt_term_chai
# photo: gt_album_d118 # photo_caption: Three clay cups between his fingers # photo_with: gt_aman
Aman handed a cup of chai to each of you. The cup was still hot.
# speaker: enemy
# voice: gt_delhi_epilogue_aman_002
My grandmother talked until midnight. About what my grandfather said sixty years ago. About what she did not say.
# speaker: enemy
# voice: gt_delhi_epilogue_aman_003
She says the notes on that list are her memories with my grandfather. The iron pillar, the third tree, the nihari at the bottom of the steps.
# speaker: narrator
In the family, the two of them had married through an arrangement by their parents. The truth was, the story began in the dark of the fort.
# speaker: enemy
# voice: gt_delhi_epilogue_aman_004
My own marriage is with someone my parents introduced. I have no complaints. But I still don't know how to talk about it.
# speaker: enemy
# voice: gt_delhi_epilogue_aman_008
My grandmother told me: more than how you met, say it clearly in words every day.
# speaker: enemy
# voice: gt_delhi_epilogue_aman_009
...A person who didn't say it for sixty years is telling me this.
# speaker: heroine
# reaction: heroine,smile,music
# voice: gt_delhi_epilogue_002
That's convincing. It's from someone who knows.
# speaker: narrator
# item_show: gt_delhi_aman_wedding_invitation
Aman put down his chai and held out a folded paper. A wedding invitation.
# speaker: narrator
The place was the old city of Jaipur.
# speaker: narrator
The date was just when the two of you would be in Jaipur.
# speaker: enemy
# voice: gt_delhi_epilogue_aman_006
My grandmother said to call that cheeky girl. ...She also said, "You don't have to come." I think she means come.
# speaker: heroine
# emotion: serious
# voice: gt_delhi_epilogue_003
# photo: gt_album_d119 # photo_caption: The wedding invitation, “I want to decide it myself” # photo_with: gt_aman
Thank you. ...Please let me think a little about whether to go. I want to decide it myself.
# speaker: enemy
# voice: gt_delhi_epilogue_aman_007
My grandmother will like that answer.
# speaker: narrator
# quiet: scene
# leave: gt_aman
# photo: gt_album_d120 # photo_caption: Out the window, the loaded truck
After Aman left, {heroine_name} drank the last sip of chai and looked out the window. The truck in the alley was already fully loaded.
{
- ending_reached:
    # speaker: heroine
    # emotion: smile
    # voice: gt_delhi_epilogue_004
    Hey. I'll say what I want to say, when I want to say it. Not sixty years later.
    # speaker: heroine
    # reaction: heroine,shy,blush
    # voice: gt_delhi_epilogue_005
    ...There's one thing I want to say now, too. But I'll say it tomorrow, after I wake up.
- romance_stage >= 3:
    # speaker: heroine
    # voice: gt_delhi_epilogue_006
    Sixty years is long. ...I don't want to make someone wait that long. I won't say who.
- romance_stage == 2:
    # speaker: heroine
    # voice: gt_delhi_epilogue_010
    Things you didn't say get heavier later, don't they?
    # speaker: heroine
    # voice: gt_delhi_epilogue_011
    I'll say one thing today, too. ...Thank you for coming with me.
- else:
    # speaker: heroine
    # voice: gt_delhi_epilogue_008
    Maybe it's not something to say to a travel companion. But today, I'm glad I wasn't alone.
}
# background: gt_bg_delhi_hotel_alley
# speaker: narrator
Six the next morning, the alley. The landlord and his daughter Roohi came out too, looking sleepy.
# speaker: narrator
The window of the car at the end of the alley came down, and Kamla looked out. Even when she saw {heroine_name} and you there to see her off, her face did not change.
# speaker: gt_kamla
# voice: gt_delhi_epilogue_kamla_001
Say what you want to say in Agra, too.
# speaker: narrator
# leave: gt_kamla
# photo: gt_album_d121 # photo_caption: Six in the morning, the small hand that kept waving # photo_with: gt_kamla gt_delhi_hotel_owner gt_roohi
That was all she said, and the window went up. Until the car turned the corner, a small hand in the back window kept waving.
# speaker: heroine
# reaction: heroine,teasing,music
# voice: gt_delhi_epilogue_009
...The one who said "you don't have to come" waved the longest.
-> END
