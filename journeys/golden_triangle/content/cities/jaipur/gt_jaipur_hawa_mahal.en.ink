INCLUDE modules.ink
-> DONE

// ハワー・マハルの場所のファイル（2026-11-10 に新しい書き方へ形を移した）。
// バトル（対決）と都市フィナーレは、このファイルの最後の knot。

::: landmark jaipur_hawa_mahal
name: Hawa Mahal
description: A pink palace with countless small windows. On the sidewalk below it is a woman who has been selling vegetables for forty years.
image_asset: gt_img_jaipur_hawa_mahal
battle: gt_jaipur_main_hawa_mahal_battle
observation: false
clues:
:::

::: episode gt_jaipur_main_hawa_mahal
kind: episode
landmark: jaipur_hawa_mahal
battle: gt_jaipur_main_hawa_mahal_battle
title: Me, Seen From the Window
description: A woman who has sold vegetables under the window for forty years asks you to report the view from above.
clear_title: The Day She Goes in on Her Own Feet
clear_description: Seen from the window, she was the most alive person on the street. She turned down the kind offer, but said that someday she will climb up with her own money.
:::

// 観光案内。
=== gt_jaipur_hawa_mahal_guide ===
# scene: guide
# background: gt_bg_jaipur_hawa_mahal
# speaker: narrator
The main road of the old city was packed with cars, rickshaws, cows and people.
# speaker: narrator
Above it, a pink wall rose up, lined with tiny windows.
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
# voice: gt_jaipur_hawa_mahal_guide_001
# photo: gt_album_j022 # photo_caption: A wall made of windows
Windows, windows, windows...! It's not a building. It's a wall made of windows.
# speaker: narrator
# term: gt_term_jharokha
Each small window had a fine lattice screen.
# speaker: narrator
The bay windows jutted out and grew a little narrower toward the top, gathering under pointed roofs.
# speaker: heroine
# voice: gt_jaipur_hawa_mahal_guide_002
If someone were looking out at us from every window... that would give me a little shiver.
# speaker: narrator
# se: car_horn
To take a photo from the front, {heroine_name} crossed to the other side of the road. Horns honked three times, and a cow strolled calmly past.
# speaker: heroine
# reaction: heroine,exasperated,sweat
# voice: gt_jaipur_hawa_mahal_guide_003
# photo: gt_album_j023 # photo_caption: A cow, more than a crosswalk
I made it across... The cow was more like a traffic light than the crosswalk.
# speaker: narrator
Street stalls with vegetables and fruit lined the sidewalk. Under an old sun umbrella, a woman was brushing the dirt off a radish.
# speaker: heroine
# emotion: smile
# voice: gt_jaipur_hawa_mahal_guide_004
The people on this street live under these windows every day. They don't even look up.
# speaker: narrator
# photo: gt_album_j024 # photo_caption: An umbrella and a radish at the edge of the frame # photo_with: gt_jaipur_hawa_woman
She raised her camera. The edge of the frame caught the umbrella and the radish.
-> END

::: battle gt_jaipur_main_hawa_mahal_battle
title: Me, Seen From the Window
description: A woman who has sold vegetables below Hawa Mahal for forty years asks you a favour. She wants you to tell her how she looks from the windows above.
landmark: jaipur_hawa_mahal
enemy_name: Gaura
enemy_title: Vegetable seller under the window
enemy_description: Every morning at four, she buys stock at the wholesale market, and she sits on the same pavement until after noon. She has counted the windows for forty years, but she has never been inside the palace. She does not accept charity.
quiz: gt_jaipur_main_hawa_mahal_quiz
background: gt_bg_jaipur_hawa_mahal
portrait: abstract
:::

// ───── バトル（本筋）。1本の流れ（「::: quiz」の欄でクイズ）。
// 頭の札（結果を初めて記録したとき1回当たる）：報告のお礼のガウラの大根を受け取る。宿で休むと、眠る前に宿の台所へ渡り（持ち物から消える）、
// 起きた後の朝食に戻ってくる（gt_jaipur_inserts.ink の gt_jaipur_hotel_radish_night・gt_jaipur_hotel_radish_morning）。
=== gt_jaipur_main_hawa_mahal_battle ===
# scene: battle
# on_done: item gt_jaipur_gaura_radish
# background: gt_bg_jaipur_hawa_mahal
# speaker: narrator
The front of the Hawa Mahal opened countless small windows toward the street. When {heroine_name} stopped and looked up, a voice came from near her feet.
# speaker: gt_jaipur_hawa_woman
# unnamed
# voice: gt_jaipur_main_hawa_mahal_battle_gaura_001
Hey, you're putting a shadow on my radishes.
# speaker: narrator
A woman sat at the edge of the sidewalk on a spread cloth, selling vegetables.
# speaker: narrator
Radishes, carrots, okra, small tomatoes. An old sun umbrella was tied to a pole.
# speaker: heroine
# reaction: heroine,surprised,sweat
# voice: gt_jaipur_main_hawa_mahal_001
# photo: gt_album_j025 # photo_caption: "You're putting a shadow on my radishes." # photo_with: gt_jaipur_hawa_woman
S-sorry! I was trying to take a photo...
# speaker: gt_jaipur_hawa_woman
# unnamed
# voice: gt_jaipur_main_hawa_mahal_battle_gaura_002
If you're taking one, put the radishes in too. I've sat under those windows for forty years, not them.
# speaker: enemy
# cutin: name
# voice: gt_jaipur_main_hawa_mahal_battle_gaura_019
I'm Gaura. I've sold vegetables on this sidewalk for forty years.
# speaker: enemy
# voice: gt_jaipur_main_hawa_mahal_battle_gaura_020
I buy at the wholesale market at four in the morning, and I sit here until past noon.
# speaker: enemy
# voice: gt_jaipur_main_hawa_mahal_battle_gaura_021
My knees have hurt for thirty years.
# speaker: heroine
# voice: gt_jaipur_main_hawa_mahal_002
Forty years... Then you've been inside many times?
# speaker: enemy
# voice: gt_jaipur_main_hawa_mahal_battle_gaura_004
Never. Do you know how many kilos of tomatoes the ticket price buys? Besides, that was a house for the king's women. Not ours.
# speaker: narrator
Gaura polished a tomato and looked up at the windows. It was the practiced angle of someone who had looked up for forty years.
# speaker: narrator
Then her eyes stopped on the ticket in {heroine_name}'s hand.
# speaker: enemy
# voice: gt_jaipur_main_hawa_mahal_battle_gaura_005
Hey, foreign girl. If you go up, I have a favor to ask.
# speaker: heroine
# voice: gt_jaipur_main_hawa_mahal_003
A favor?
# speaker: enemy
# voice: gt_jaipur_main_hawa_mahal_battle_gaura_006
Look at me from the windows. Tell me how I look from above. Tell me when you come back.
# speaker: narrator
She said it like a joke. But the hand polishing the tomato had stopped.
# speaker: heroine
# emotion: serious
# voice: gt_jaipur_main_hawa_mahal_004
...Yes. I'll look carefully.
# speaker: enemy
# voice: gt_jaipur_main_hawa_mahal_battle_gaura_007
And that roof shape. The guides compare it to something every day. I've listened for forty years, but a customer always comes halfway through and I miss the end.

::: quiz gt_jaipur_hawa_crown_shape
difficulty: easy
question: The vegetable seller says that guides always say the pointed top of Hawa Mahal looks like something. What is it?
answer: A beehive. The windows look like its small holes.
answer: The crown of Lord Krishna.
answer: The sail of a ship in the wind.
correct: 2
hint: The king who built it had a deep faith in a certain god.
right: The pyramid-like shape at the top is said to be the crown of Lord Krishna. Hawa Mahal is also called the "Crown of Jaipur."
wrong: The shape of the top is introduced as the crown of Lord Krishna. A beehive or a sail may look similar, but the guides talk about a crown.
:::

# background: gt_bg_jaipur_hawa_mahal
{ quiz_correct:
    # speaker: enemy
    # voice: gt_jaipur_main_hawa_mahal_battle_gaura_008
    # term: gt_term_krishna
    Krishna's crown! That's it. It took forty years, but I finally heard the whole thing.
- else:
    # speaker: narrator
    Right next to them, a guide with a group of tourists was pointing at the roof and saying something.
    # speaker: enemy
    # voice: gt_jaipur_main_hawa_mahal_battle_gaura_009
    # term: gt_term_krishna
    ...The guide next to us just said it. Krishna's crown. Thanks to you, I heard it to the end for the first time in forty years.
}
# speaker: narrator
Gaura rearranged her pile of okra, looking pleased. Then she added, as if she'd just remembered.
# speaker: enemy
# voice: gt_jaipur_main_hawa_mahal_battle_gaura_010
And one more thing. I counted the windows too. On slow days, a little at a time. Every time I get nine hundred fifty-one. It doesn't match what the guides say.
# speaker: narrator
The entrance was not at the front, but in an alley at the back.
# speaker: narrator
After you bought tickets and went in, {heroine_name} tilted her head.
# speaker: narrator
You could see the upper floors, but there were no stairs anywhere.
# speaker: heroine
# reaction: heroine,surprised,question
# voice: gt_jaipur_main_hawa_mahal_005
Huh... How do we go up?

::: quiz gt_jaipur_hawa_ramps
difficulty: medium
question: Inside Hawa Mahal, how do visitors go up to the higher floors?
answer: They climb a small wooden ladder behind each window.
answer: They take an old lift. It was put in for the royal family.
answer: They walk up ramps, not stairs.
correct: 3
hint: You go inside and look, but you cannot find any stairs.
right: You go up to the higher floors of Hawa Mahal by ramps, not stairs. There is no entrance at the front, so you enter from the back.
wrong: You go up to the higher floors by ramps. They are not ladders or lifts.
:::

# background: gt_bg_jaipur_hawa_mahal
{ quiz_correct:
    # speaker: heroine
    # voice: gt_jaipur_main_hawa_mahal_006
    # photo: gt_album_j026 # photo_caption: A palace without stairs
    It's a slope. Not stairs, a gentle ramp that winds up.
- else:
    # speaker: narrator
    # photo: gt_album_j026 # photo_caption: A palace without stairs
    A staff member pointed to a gentle ramp. You go up to the next floor by a slope, not by stairs.
}
# speaker: narrator
# term: gt_term_hawa_ramps
The higher you went, the narrower the passages became. When you put your face to a small lattice window, the street spread out right below.
# speaker: narrator
Cars, rickshaws, cows, people. All of them flowed by without noticing you.
# speaker: narrator
# minigame: parasol_search at middle auto found art.street gt_img_jaipur_view_from_hawa_mahal art.canopy_juice gt_mg_parasol_canopy_juice art.canopy_chai gt_mg_parasol_canopy_chai art.canopy_fruit gt_mg_parasol_canopy_fruit art.canopy_bangles gt_mg_parasol_canopy_bangles art.canopy_spices gt_mg_parasol_canopy_spices art.canopy_greens gt_mg_parasol_canopy_greens art.canopy_old gt_mg_parasol_canopy_old art.canopy_marigold gt_mg_parasol_canopy_marigold art.canopy_old_garland gt_mg_parasol_canopy_old_garland art.canopy_new_greens gt_mg_parasol_canopy_new_greens art.canopy_black gt_mg_parasol_canopy_black art.canopy_floral gt_mg_parasol_canopy_floral art.canopy_white gt_mg_parasol_canopy_white art.stall_juice gt_mg_parasol_stall_juice art.stall_chai gt_mg_parasol_stall_chai art.stall_fruit gt_mg_parasol_stall_fruit art.stall_bangles gt_mg_parasol_stall_bangles art.stall_spices gt_mg_parasol_stall_spices art.stall_greens gt_mg_parasol_stall_greens art.stall_vegetables gt_mg_parasol_stall_vegetables art.stall_garlands gt_mg_parasol_stall_garlands art.seller gt_mg_parasol_seller art.handover gt_mg_parasol_handover art.vendor_man gt_mg_parasol_vendor_man art.vendor_woman gt_mg_parasol_vendor_woman art.customer_argue gt_mg_parasol_customer_argue art.customer_argue_act gt_mg_parasol_customer_argue_act art.customer_cheer gt_mg_parasol_customer_cheer art.customer_cheer_act gt_mg_parasol_customer_cheer_act art.customer_stretch gt_mg_parasol_customer_stretch art.customer_stretch_act gt_mg_parasol_customer_stretch_act art.customer_wave gt_mg_parasol_customer_wave art.customer_wave_act gt_mg_parasol_customer_wave_act art.customer_ask gt_mg_parasol_customer_ask art.customer_laugh gt_mg_parasol_customer_laugh art.customer_basket gt_mg_parasol_customer_basket art.child_tomato_empty gt_mg_parasol_child_tomato_empty art.child_tomato gt_mg_parasol_child_tomato art.child_kite gt_mg_parasol_child_kite art.child_ball gt_mg_parasol_child_ball art.child_red_ball gt_mg_parasol_child_red_ball art.child_flower gt_mg_parasol_child_flower art.jali gt_mg_parasol_jali art.arch gt_mg_parasol_arch art.sill gt_mg_parasol_sill
Umbrellas were open here and there along the street. One of them was Gaura's.
// 日傘探し：選択肢の代わりにミニゲーム「日傘を探す」（格子の窓から通りを見下ろし、古い日傘・値段で揉める客・トマトを
// もらう子どもを順に押す）。古い日傘は手前の歩道の真ん中（at middle）。見間違いは3つを合わせて数え、pointed は3つの
// どれかを彼女が指さしたとき（どれかは物語に渡らないので、台詞はどれにも合う形にする）。
// どの結果も同じ見下ろしの場面へ合流する。手間取ったときだけフラグを立て、クイズ3の後の報告の前に一往復が増える（関係値なし）。
* [Umbrella: found it right away # option: found]
    # speaker: narrator
    You found the old umbrella right away.
* [Umbrella: found it after a few mistakes # option: found_slow]
    # set: gt_jaipur_parasol_hard_to_find
    # speaker: narrator
    From above, umbrellas and people all looked like the same circles. After a few mistakes, you finally found it.
* [Umbrella: found it together with her # option: pointed]
    # speaker: heroine
    # reaction: heroine,teasing,question
    # voice: gt_jaipur_main_hawa_mahal_battle_001
    Look, over there. ...See it?
-
# speaker: narrator
# photo: gt_album_j027 # photo_caption: An old umbrella seen through a lattice window # photo_with: gt_jaipur_hawa_woman
Gaura was arguing with a customer about the price.
# speaker: narrator
Then she quietly handed a tomato to a child passing by.
# speaker: narrator
In the shade of the umbrella, she fixed her hair and rubbed her knee.
# speaker: heroine
# emotion: neutral
# voice: gt_jaipur_main_hawa_mahal_007
...The people who lived here must have watched like this every day too. The people below never know who is above.
# speaker: narrator
{heroine_name} tried to count the windows, but gave up right away.
# speaker: narrator
You can't possibly count them from inside. Gaura had been counting from outside for forty years.

::: quiz gt_jaipur_hawa_window_count
difficulty: medium
question: The seller has counted the windows for forty years. He always gets 951. What number do most people give for Hawa Mahal's windows?
answer: There are 953 windows.
answer: There are 365, one for each day of the year.
answer: There are 108, like the number of beads for prayer.
correct: 1
hint: It is very close to the number he has counted for forty years.
right: Hawa Mahal's windows (jharokhas) are said to be 953. If you count 951 from the street, you are almost right.
wrong: The number usually given for the windows is 953. It is not the number of days in a year or the beads on a prayer string.
:::

# background: gt_bg_jaipur_hawa_mahal
{ quiz_correct:
    # speaker: heroine
    # voice: gt_jaipur_main_hawa_mahal_008
    It says nine hundred fifty-three. Gaura's nine hundred fifty-one is almost right.
- else:
    # speaker: narrator
    The sign at the exit gave the number of windows. Nine hundred fifty-three. Only two away from Gaura's number.
}
# speaker: narrator
Back on the street, Gaura was waiting impatiently and waved you over.
# speaker: enemy
# voice: gt_jaipur_main_hawa_mahal_battle_gaura_011
Well? How did I look?
// 日傘探しで手間取ったときだけの一往復（フラグは上の日傘探しの found_slow）。報告そのものは、この後の彼女の言葉のまま。
{ cond("flag gt_jaipur_parasol_hard_to_find"):
    # speaker: heroine
    # voice: gt_jaipur_main_hawa_mahal_battle_002
    From above, umbrellas all look like the same circle.
    # speaker: enemy
    # voice: gt_jaipur_main_hawa_mahal_battle_gaura_012
    They look the same from below too. The windows all stand in a row with the same face. And I've counted them one by one for forty years.
}
# speaker: heroine
# voice: gt_jaipur_main_hawa_mahal_battle_003
You were arguing with a customer about the price.
# speaker: heroine
# voice: gt_jaipur_main_hawa_mahal_battle_004
And you gave a tomato to a child. You thought no one was watching.
# speaker: heroine
# voice: gt_jaipur_main_hawa_mahal_010
# photo: gt_album_j028 # photo_caption: The most alive person on the street # photo_with: gt_jaipur_hawa_woman
...From above, you looked like the most alive person on the street.
# speaker: narrator
Gaura said nothing and gripped the umbrella pole again. Her eyes were a little red.
# speaker: heroine
# emotion: smile
# voice: gt_jaipur_main_hawa_mahal_011
Um, someday, would you like to go up together? I'll pay for the ticket...
# speaker: enemy
# reaction: enemy,anger
# shake: window
# voice: gt_jaipur_main_hawa_mahal_battle_gaura_013
I don't need charity.
# speaker: narrator
# photo: gt_album_j029 # photo_caption: "I don't need charity." # photo_with: gt_jaipur_hawa_woman
The voice was sharp. {heroine_name} realized what her words had done.
# speaker: heroine
# emotion: worried
# voice: gt_jaipur_main_hawa_mahal_012
...I'm sorry. I decided without even asking.
# speaker: enemy
# voice: gt_jaipur_main_hawa_mahal_battle_gaura_014
If I go, I go with my own money and my own feet. ...After hearing that story, I want to go. On a day when my knees behave.
{
- battle_score == 3:
    # speaker: enemy
    # voice: gt_jaipur_main_hawa_mahal_battle_gaura_015
    You looked at everything properly. The roof, the ramp, the number of windows. And me.
- battle_score == 2:
    # speaker: enemy
    # voice: gt_jaipur_main_hawa_mahal_battle_gaura_016
    It's all right to miss one thing. I missed two windows for forty years.
- else:
    # speaker: enemy
    # voice: gt_jaipur_main_hawa_mahal_battle_gaura_017
    Your answers were wrong a lot, I'd say. But you did the most important favor.
}
# speaker: narrator
# item_show: gt_jaipur_gaura_radish
Gaura wrapped one radish in newspaper and held it out. A thank-you for the report, she said.
# speaker: heroine
# reaction: heroine,exasperated,sweat
# voice: gt_jaipur_main_hawa_mahal_013
# photo: gt_album_j030 # photo_caption: A radish wrapped in newspaper # photo_with: gt_jaipur_hawa_woman
A r-radish... What do I do with it at the hotel...
# speaker: enemy
# voice: gt_jaipur_main_hawa_mahal_battle_gaura_018
Give it to the hotel kitchen. Tomorrow morning it'll come back on your plate.
-> END

::: episode gt_jaipur_finale
kind: city_finale
required_episodes: gt_jaipur_main_amber_fort gt_jaipur_main_hawa_mahal gt_jaipur_main_city_palace gt_jaipur_main_jantar_mantar
epilogue_story: gt_jaipur_epilogue
battle: gt_jaipur_finale_battle
title: Out the Window
description: On the last night of the trip, a groom's procession. At the gate of the bride's house, you answer questions as the groom's representative.
clear_title: The Night We Danced in the Street
clear_description: You answered in front of a crowd and danced in the middle of the street. The bride's grandmother, who had watched processions from her window for sixty years, came out into the street with her cane.
:::

::: battle gt_jaipur_finale_battle
title: Out the Window
description: On the last night of the trip, a groom's procession moves in front of Hawa Mahal. At the bride's gate, Kamla pushes you forward, and you have to answer questions as the groom's side's representative.
scope: city_finale
city: jaipur
enemy_name: Kamla
enemy_title: The grandmother who stayed silent for sixty years
enemy_description: Sixty years in Delhi, only a few days in Jaipur. She finally said the words she never said, in a fort in Delhi. This time she will not forgive those who only watch in silence.
quiz: gt_jaipur_finale_quiz
background: gt_bg_jaipur_hawa_mahal
portrait: abstract
:::

// ───── 都市フィナーレ。1本の流れ（「::: quiz」の欄でクイズ）。
// 最後の踊りはミニゲーム「花婿の行列で踊る」（# minigame: baraat_dance）。結果で変わるのは結びの前の数行だけ。
=== gt_jaipur_finale_battle ===
# scene: battle
# background: gt_bg_jaipur_hawa_mahal
# ambience: gt_amb_street_traffic
# speaker: narrator
# leave: enemy
On the last day of the trip, the two of you went up the Hawa Mahal in the daytime and checked the road the procession would pass from the windows. Then the sun set.
# background: gt_bg_jaipur_hawa_mahal_night
# tint: off
# speaker: narrator
# bgm: gt_naraina
# ambience: amb_crowd_outdoor
Night in the old city. In front of the Hawa Mahal, lit up by lights, a groom's procession was moving slowly.
# speaker: narrator
# term: gt_term_sehra
# term: gt_term_light_bearers
A marching band in red uniforms. Men walking with lamps on their heads.
# speaker: narrator
On a white horse sat the groom, Aman, his face hidden behind strings of flowers.
# speaker: narrator
In front of him, relatives were dancing across the whole road.
# speaker: narrator
The two of you, as invited guests, walked at the edge of the procession. Half a step away from the ring of dancers.
# speaker: narrator
# recall: gt_album_d113
In the middle of the ring, a bright pink sari bounced. You couldn't believe she was the same small old lady with a shawl you'd seen in Delhi.
# speaker: enemy
# voice: gt_jaipur_finale_battle_kamla_001
You two there! Don't just stand like window customers!
# speaker: heroine
# reaction: heroine,surprised_big,interrobang
# voice: gt_jaipur_finale_001
K-Kamla! You're dancing...!
# speaker: enemy
# voice: gt_jaipur_finale_battle_kamla_002
# photo: gt_album_j117 # photo_caption: A pink sari bounced # photo_with: gt_kamla
Of course I'm dancing. It's my grandson's procession. You come too.
# speaker: heroine
# reaction: heroine,worried,sweat
# voice: gt_jaipur_finale_002
I c-can't, I've never danced!
# speaker: narrator
While you argued, the procession stopped. In front of the gate of an old mansion across from the Hawa Mahal. The bride's house.
# speaker: narrator
# together: enemy gt_pooja
# term: gt_term_ribbon_ceremony
A red ribbon was stretched across the gate, and the bride's cousins stood in front of it, arms linked, blocking the way. The girl at the front announced loudly.
# speaker: gt_pooja
# unnamed
# voice: gt_jaipur_finale_battle_pooja_001
# photo: gt_album_j118 # photo_caption: The red ribbon on the gate # photo_with: gt_pooja
To let the groom through, it's fifty-one thousand rupees! If you want a discount, answer questions about Jaipur!
# speaker: narrator
Boos and laughter rose together from all around. Not one face looked truly angry.
# speaker: narrator
The bride's side blocks the gate and begs the groom's side for a gift. It seemed to be a traditional wedding game.
# speaker: narrator
The groom's relatives from Delhi looked at one another.
# speaker: narrator
Not one face looked ready to answer a Jaipur question at the gate. Kamla pushed {heroine_name} on the back.
# speaker: enemy
# voice: gt_jaipur_finale_battle_kamla_003
This girl will answer. She's the one who read all my maps in Delhi.
# speaker: heroine
# reaction: heroine,surprised,interrobang
# voice: gt_jaipur_finale_003
Wh-what!? In front of all these people...
# speaker: enemy
# voice: gt_jaipur_finale_battle_kamla_004
You just say the answer. It's practice for saying what you want to say. ...You can do it.
# speaker: narrator
# photo: gt_album_j119 # photo_caption: "I'll answer." # photo_with: gt_kamla
Dozens of eyes turned toward you. {heroine_name} took one deep breath and stepped up to the gate.
# speaker: heroine
# emotion: serious
# voice: gt_jaipur_finale_004
...I'll do it. I'll answer.
# speaker: narrator
The girl at the front of the cousins grinned.
# speaker: gt_pooja
# cutin: name
# voice: gt_jaipur_finale_battle_pooja_002
I'm Pooja. I'm the bride's cousin. First question. Why is this city pink? Do you know?

::: quiz gt_jaipur_finale_pink_city
difficulty: easy
question: The bride's cousin stands in the door and asks, 'Why is our old city pink?' What is the best answer?
answer: You can find pink stone only in the hills near Jaipur.
answer: Many people say the king painted the city pink for a royal visit in 1876. Pink is a colour of welcome.
answer: A paint company gave the city free paint in the 1950s.
correct: 2
hint: It is not the colour of the stone. It is said that the whole city was repainted to welcome a guest.
right: It is widely said that, for the visit of the British Prince of Wales in 1876, Maharaja Ram Singh II had the city painted pink, a colour of welcome. Even today, keeping the old city pink is the rule.
wrong: The pink is not the colour of the stone. It is paint. It is widely said that it began as a welcome in a colour of hospitality for the British prince's visit in 1876.
:::

# background: gt_bg_jaipur_hawa_mahal_night
{ quiz_correct:
    # speaker: narrator
    Pooja clicked her tongue in frustration.
    # speaker: gt_pooja
    # voice: gt_jaipur_finale_battle_pooja_003
    ...Correct. We'll lower the price.
    # speaker: narrator
    Cheers rose from the groom's side.
- else:
    # speaker: gt_pooja
    # voice: gt_jaipur_finale_battle_pooja_004
    Wrong! It was painted to welcome guests. The price goes up.
    # speaker: narrator
    At Pooja's announcement, cheers rose from the bride's side.
}
# speaker: enemy
# voice: gt_jaipur_finale_battle_kamla_005
# term: gt_term_pink_city
Your voice is too small. Say it louder. This is a street.
# speaker: heroine
# reaction: heroine,exasperated,sweat
# voice: gt_jaipur_finale_005
This is... the loudest I can do...
# speaker: narrator
On the white horse, Aman raised one hand through a gap in the flowers.
# speaker: narrator
It seemed to mean thank you. The horse, bored, scratched the ground with its front hoof.
# speaker: narrator
Pooja held up two fingers. Question two. She glanced sideways at the groom's side.
# speaker: gt_pooja
# voice: gt_jaipur_finale_battle_pooja_005
The title of this city's king is Sawai. People from Delhi don't know what it means, do they?

::: quiz gt_jaipur_finale_sawai_title
difficulty: medium
question: The kings of Jaipur used the special name 'Sawai'. What does it mean?
answer: One and a quarter.
answer: Son of the sun.
answer: The one who keeps the pink city safe.
correct: 1
hint: As a number, it is only a little more than one.
right: "Sawai" means "one and a quarter." It is a title the emperor Aurangzeb gave to Jai Singh II, and his descendants kept it.
wrong: Sawai means "one and a quarter." Aurangzeb gave the title to Jai Singh II, and it passed to his descendants.
:::

# background: gt_bg_jaipur_hawa_mahal_night
{ quiz_correct:
    # speaker: heroine
    # local_word: gt_jaipur_word_sawai
    # voice: gt_jaipur_finale_006
    One and a quarter. ...I think!
    # speaker: narrator
    # photo: gt_album_j120 # photo_caption: One and a quarter # photo_with: gt_pooja gt_kamla gt_aman
    This time her voice came out louder than before. Pooja's eyes went wide.
    # speaker: narrator
    But she quickly puffed out her chest and glanced sideways at the groom's side.
- else:
    # speaker: gt_pooja
    # local_word: gt_jaipur_word_sawai
    # voice: gt_jaipur_finale_battle_pooja_006
    # photo: gt_album_j120 # photo_caption: One and a quarter # photo_with: gt_pooja gt_kamla gt_aman
    One and a quarter!
    # speaker: narrator
    Pooja smiled proudly.
}
# speaker: gt_pooja
# voice: gt_jaipur_finale_battle_pooja_007
It means the king is one and a quarter times greater than ordinary people. And the people of Jaipur are too, compared with the people of Delhi.
# speaker: enemy
# voice: gt_jaipur_finale_battle_kamla_006
One and a quarter, my foot. I've lived sixty years in Delhi and only a few days in Jaipur. Still, I've lived longer than any of you.
# speaker: narrator
Kamla's comeback made both families laugh. The cousins' linked arms loosened a little.
# speaker: heroine
# reaction: heroine,smile,music
# voice: gt_jaipur_finale_007
Kamla is really competing with Pooja... Neither of them likes to lose.
# speaker: narrator
Pooja did not back down. She puffed out her chest and held up three fingers.
# speaker: gt_pooja
# voice: gt_jaipur_finale_battle_pooja_008
Question three. This city was carefully designed and built. Who designed it, and how?

::: quiz gt_jaipur_finale_city_planner
difficulty: medium
question: Who gets most of the thanks for planning Jaipur? And how did he plan the city?
answer: A British engineer. He copied the streets of London.
answer: The king's astrologer. He chose each street only by looking at the stars.
answer: Vidyadhar Bhattacharya. He followed the Shilpa Shastra, an old Indian book about building.
correct: 3
hint: One planner drew the lines of this city, following an old Indian guide to building.
right: Much of the credit for planning Jaipur goes to Vidyadhar Bhattacharya. The city was laid out by the ancient Indian architecture text, the Shilpa Shastra, and is said to be one of the best-planned cities in India.
wrong: The name given as the planner is Vidyadhar Bhattacharya. The city was laid out following an architecture guide called the Shilpa Shastra.
:::

# background: gt_bg_jaipur_hawa_mahal_night
{ quiz_correct:
    # speaker: heroine
    # voice: gt_jaipur_finale_008
    # term: gt_term_vidyadhar
    A man named Vidyadhar drew the lines of the city, following an old guide to architecture.
    # speaker: narrator
    The cousins groaned together. For some reason, a relative on the groom's side clapped.
- else:
    # speaker: gt_pooja
    # voice: gt_jaipur_finale_battle_pooja_009
    # term: gt_term_vidyadhar
    Vidyadhar! He drew the lines one by one, following the guide to architecture.
    # speaker: gt_pooja
    # voice: gt_jaipur_finale_battle_pooja_010
    It's not like Delhi, a city that just grew on its own.
}
# speaker: narrator
# se: wooden_window
# together: enemy gt_pooja gt_jaipur_bride_grandmother
# term: gt_term_grid_city
Just then, a lattice window on the second floor of the mansion rattled. Behind it was the shadow of an old woman with white hair.
# speaker: narrator
She was the bride's grandmother. Pooja whispered.
# speaker: gt_pooja
# voice: gt_jaipur_finale_battle_pooja_011
My grandma can't walk well. She watches the procession from the window.
# speaker: narrator
The old woman at the window told Pooja something. Pooja nodded and raised her voice.
# speaker: gt_pooja
# local_word: gt_jaipur_word_nani
# voice: gt_jaipur_finale_battle_pooja_012
She says Nani will ask the last two questions! First one. Every spring, a procession of women passes down this street. What festival is it?

::: quiz gt_jaipur_finale_gangaur
difficulty: medium
question: Every spring there is a women's festival. Its parade leaves the women's part of the City Palace and goes through these streets. Which festival is it?
answer: Holi, the festival of colours.
answer: Gangaur. It is for the goddess Gauri.
answer: Diwali, the festival of lights.
correct: 2
hint: A spring festival when women pray to a goddess for a happy marriage.
right: Gangaur, held in the spring month of Chaitra, honours the goddess Gauri (Parvati), and women especially celebrate it. In Jaipur, the procession leaves the gate of the women's quarters of the City Palace and moves through the old city.
wrong: This procession is Gangaur. It is a spring festival that honours the goddess Gauri, and it walks from the women's quarters of the City Palace into the old city.
:::

# background: gt_bg_jaipur_hawa_mahal_night
{ quiz_correct:
    # speaker: heroine
    # term: gt_term_gangaur
    # voice: gt_jaipur_finale_009
    Gangaur. A spring festival to honor the goddess.
- else:
    # speaker: narrator
    A hoarse voice answered from above the window.
    # speaker: gt_jaipur_bride_grandmother
    # term: gt_term_gangaur
    # voice: gt_jaipur_finale_battle_jaipur_bride_grandmother_001
    Gangaur. The goddess's spring festival.
}
# speaker: narrator
The old woman at the window was quiet for a while. Then she began to speak slowly through the window. Pooja passed it on to you, one phrase at a time.
# speaker: gt_jaipur_bride_grandmother
# voice: gt_jaipur_finale_battle_jaipur_bride_grandmother_002
I came to this house at sixteen. Sixty years. Every year I watched the Gangaur procession from this window. Not once have I walked in it, down below.
# speaker: narrator
It must not be only because of her legs. Not once since she was sixteen.
# speaker: narrator
Kamla looked up at the window. It was the same look she had in the dark fort in Delhi, when she talked to her late husband.
# speaker: narrator
She was the one who had finally answered a "I like you" from sixty years ago, the night before leaving Delhi.
# speaker: enemy
# voice: gt_jaipur_finale_battle_kamla_007
If you've watched for sixty years, that's enough. ...I kept quiet for sixty years too.
# speaker: narrator
# quiet: line
The two grandmothers looked at each other, one inside the window and one outside. For a moment, the noise of the street felt far away.
# speaker: narrator
The voice behind the window announced the last question.
# speaker: gt_jaipur_bride_grandmother
# voice: gt_jaipur_finale_battle_jaipur_bride_grandmother_003
This window is made like the windows of the palace across the way. What do you think such fine lattices were for?

::: quiz gt_jaipur_finale_screened_windows
difficulty: easy
question: The bride's grandmother asks why they built the windows of Hawa Mahal with stone screens. What is the answer?
answer: So the royal women could watch the street and the market, and nobody could see them.
answer: So the guards could shoot arrows at enemies in the street.
answer: So the king could count the people shopping in the market.
correct: 1
hint: The people inside the windows were not to be seen from outside.
right: Hawa Mahal was built as an extension of the royal women's rooms. Through its fine screened windows, they could watch the people in the street and Johari Bazaar without being seen.
wrong: The screened windows let the royal women watch the street and the bazaar without being seen from outside. They were not for fighting or for counting people.
:::

# background: gt_bg_jaipur_hawa_mahal_night
{ quiz_correct:
    # speaker: heroine
    # em: without being seen
    # voice: gt_jaipur_finale_010
    So the people inside can look outside without being seen. The street, the festival, the market...
- else:
    # speaker: narrator
    The voice behind the window answered by itself.
    # speaker: gt_jaipur_bride_grandmother
    # em: without being seen
    # voice: gt_jaipur_finale_battle_jaipur_bride_grandmother_004
    To look without being seen. The street, the festival, the market.
}
# speaker: narrator
# leave: gt_jaipur_bride_grandmother
# term: gt_term_purdah
Beyond the lattice, you felt the old woman give a small laugh.
# speaker: narrator
# se: wooden_window
# together: enemy gt_pooja gt_jaipur_bride_grandmother
# photo: gt_album_j123 # photo_caption: Out through the gate, on a cane # photo_with: gt_jaipur_bride_grandmother gt_pooja gt_kamla
The window closed. After a while, an old woman with a cane appeared from inside the mansion gate. A cry of surprise rose from the bride's side.
# speaker: gt_jaipur_bride_grandmother
# voice: gt_jaipur_finale_battle_jaipur_bride_grandmother_005
To see, you had to be unseen. ...But tonight, it's all right to be seen.
{
- battle_score == 5:
    # speaker: narrator
    Pooja held up the ribbon and shouted.
    # speaker: gt_pooja
    # voice: gt_jaipur_finale_battle_pooja_013
    All correct! We'll cut the toll to a hundred and one rupees!
- battle_score >= 3:
    # speaker: narrator
    Pooja held up the ribbon and shouted.
    # speaker: gt_pooja
    # voice: gt_jaipur_finale_battle_pooja_014
    Well done! We'll settle the toll at eleven thousand one rupees!
- else:
    # speaker: narrator
    Pooja held up the ribbon and shouted.
    # speaker: gt_pooja
    # voice: gt_jaipur_finale_battle_pooja_015
    Full toll! But for the courage to answer, we'll cut the ribbon!
}
# speaker: narrator
# shake: window
# se: scissors_snip
# shake
# weather: petals
# term: gt_term_dhol
The ribbon was cut. The band started all at once, and the street shook. Kamla grabbed {heroine_name} by the wrist.
# speaker: enemy
# voice: gt_jaipur_finale_battle_kamla_008
# photo: gt_album_j124 # photo_caption: The ribbon was cut # photo_with: gt_pooja gt_kamla
In Delhi, you told me that leaving without a word is not freedom.
# speaker: enemy
# voice: gt_jaipur_finale_battle_kamla_009
Tonight, it's my turn to say it. Just watching in silence is not freedom either.
# speaker: heroine
# emotion: serious
# pause: 700
# voice: gt_jaipur_finale_011
...Yes. ...I'm scared, but I want to dance.
# speaker: narrator
# stand: apart
# photo: gt_album_j125 # photo_caption: I'm scared, but I want to dance
One step into the middle of the street. Clumsily, she raised her arms to the clapping.
# speaker: narrator
Someone laughed, someone copied her, and soon it became a ring of dancers.
# speaker: narrator
# stand: close
# photo: gt_album_j126 # photo_caption: A hand that did not hesitate
{heroine_name} looked back and took your hand, as you had been left at the edge of the procession. Her hand did not hesitate.
# speaker: heroine
# reaction: heroine,happy,sparkle
# size: large
# minigame: baraat_dance auto off_beat_together bg gt_bg_jaipur_baraat_night art.drummer gt_mg_baraat_drummer art.drummer_rest gt_mg_baraat_drummer_rest art.hand gt_mg_baraat_paw
# voice: gt_jaipur_finale_012
Together! We're both bad at it, so it's the same!
// 踊り：選択肢の代わりにミニゲーム「花婿の行列で踊る」。どの結果も同じ結びへ合流し、変わるのは結びの前の数行の色だけ（関係値なし）。
* [Dance: you kept up with the drum beat # option: in_step]
    # speaker: narrator
    Your feet followed the drum on their own. Kamla, still dancing, opened her eyes wide.
    # speaker: enemy
    # voice: gt_jaipur_finale_battle_kamla_010
    Well, well. You can do it when you try.
    # speaker: heroine
    # reaction: heroine,surprised,sweat
    # voice: gt_jaipur_finale_battle_001
    # photo: gt_album_j127 # photo_caption: I was the only bad one # photo_show: small # photo_with: gt_kamla
    I was the only bad one...!
* [Dance: you were off the beat, and danced together # option: off_beat_together]
    # speaker: narrator
    You just couldn't match the drum. Still, raising and lowering your arms, you were the same as {heroine_name}.
    # speaker: heroine
    # reaction: heroine,teasing,music
    # voice: gt_jaipur_finale_battle_002
    We're off the beat. But we're off by exactly the same amount.
* [Dance: you tripped over your feet # option: stumble]
    # speaker: narrator
    On the third step, your feet got tangled. Your shoulder bumped {heroine_name}, and the two of you stumbled together.
    # speaker: heroine
    # reaction: heroine,teasing_big,music
    # voice: gt_jaipur_finale_battle_003
    Heh. Let's say that was dancing too.
* [Dance: you just stood there # option: stood_still]
    # speaker: narrator
    Your feet seemed stuck to the ground. Only the drum kept going on ahead.
    # speaker: heroine
    # emotion: serious
    # voice: gt_jaipur_finale_battle_004
    Just watching isn't freedom, right? ...Come on.
    # speaker: narrator
    She pulled you, hand and all, into the middle of the ring.
-
// 踊りの写真は、どの結果の後も、合流したこの行で1回（踊りの前の行に付けると、遊ぶ場の上に写真の札が重なるため）。
# speaker: narrator
# photo: gt_album_j129 # photo_caption: "Together! We're both bad at it, so it's the same!" # photo_with: gt_kamla gt_jaipur_bride_grandmother gt_aman
The old woman with the cane and Kamla swayed with their arms around each other's shoulders. On the horse, Aman was laughing.
# speaker: narrator
Above, the more than nine hundred windows of the Hawa Mahal, lit by lights, simply looked down on the street.
-> END
