INCLUDE modules.ink
-> DONE

// ファテープル・シークリー日帰りツアー（tours/gt_agra_tour_fatehpur_sikri.json）の場面。15場面。
// 札：# scene: tour_leg（区間の語り）・# at: tour <ツアー> <行程>・# priority: after leg（車の中の交流）・-1・+1。書き方は authoring/CONTENT_GUIDE.md の「ツアー」。
// 販売ごとに「誰と行くか」が変わる（2026-11-26のユーザー判断）。販売で中を分ける所は cond("tour gt_agra_tour_fatehpur_sikri by <販売>")、頭の札は # when: に書く。
//   宿のフロント（hotel_desk）：ガイドつき。ガイドのルクサーナ（アンワルの弟子。シークリーに住む）と着いた所で合流する。車の中はヴィノードと二人。
//   予約サイト（web）：乗り合い。同じ車に、チェンナイから来た結婚四十年目の夫婦（スンダルとパドマ）。運転はヴィノード。
//   紹介（vinod_direct）：ヴィノードと二人きり。宿で休む前に大通りでヴィノードに会うと買える（places/gt_agra_hotel_hub.ink の gt_agra_hotel_vinod）。
//   前にヴィノードに会っていれば（cond("seen gt_agra_hotel_vinod")、どの販売でも）、朝は顔見知りとして迎える。
// 流れ：
//   out の前（-1）gt_agra_tour_morning（共通。宿の帳場のサミール：hotel_desk はガイドの話、ほかは叔父を断る。大通りのヴィノード：web は夫婦も乗っている）
//   → out の語り gt_agra_tour_out_leg（共通。web は夫婦の一言）
//   → out の車の中：web は gt_agra_tour_out_shared（四十年前のサンダル）、ほかは gt_agra_tour_out_mother（母への土産話）
//   → out の後（+1）gt_agra_tour_arrive（共通。着いた所）→（+2）gt_agra_tour_guide_gate（hotel_desk。ガイドと合流。最初の眺めは二人だけで）
//   → visit（本筋：観光案内・バトル。インド編の観光地に観察はない）
//   → visit の後（+1）gt_agra_tour_guide_palace（hotel_desk。宮殿で恋の伝説と、記録にあること）／gt_agra_tour_shared_sandals（web。サンダルの決着）
//   →（+2）gt_agra_tour_mathri（共通。ヴィノードの母のマトリー）→（+3）gt_agra_tour_mother_door（vinod_direct。母の家の戸口へ寄る）
//   → back の語り gt_agra_tour_back_leg（共通。web は彼女が眠らず、夫婦が眠る）
//   → back の車の中：web は gt_agra_tour_back_shared（同じ向きの寝顔）、ほかは gt_agra_tour_back_awake（眠ったふり）
//   → back の後（+1）gt_agra_tour_home（共通。宿）。
// 本筋より前の場面では、観光案内とバトルの中身（町が丸ごとあること・尾根の上の眺め・門の碑文・聖者と跡継ぎ・皇帝が町を出たこと）を先に言わない。
// 本筋のバトル（ムケーシュ）にふれる文は cond("battle gt_agra_main_fatehpur_sikri_battle") の中だけに書く。
// 文の中に時刻と金額は書かない。運転手のヴィノードはガイドではない（中の説明をしない）。
// 土地の事実を言う場面は scenes/catalog.json に出典を書く（gt_agra_tour_morning・gt_agra_tour_out_leg・gt_agra_tour_out_shared・gt_agra_tour_arrive・gt_agra_tour_guide_gate・
//   gt_agra_tour_guide_palace・gt_agra_tour_shared_sandals・gt_agra_tour_back_leg）。ほかは # sources: none。

// 【ツアー】out の前（-1）：宿の帳場のサミールと、大通りで待つ運転手のヴィノード
=== gt_agra_tour_morning ===
# scene: talk
# at: tour gt_agra_tour_fatehpur_sikri out
# priority: -1
# background: gt_bg_agra_hotel_hub
# bgm: morning
# speaker: narrator
At the front desk in the morning, Samir was waiting for you. In his hand was a business card you had seen before.
# speaker: narrator
It was the same card he had left in your room on the day you arrived. His uncle Anwar was the best guide in Agra.
{ cond("tour gt_agra_tour_fatehpur_sikri by hotel_desk"):
    # speaker: gt_samir
    # voice: gt_agra_tour_morning_samir_006
    Good morning. Today is Fatehpur Sikri. It's our best tour, with a guide.
    # speaker: gt_samir
    # voice: gt_agra_tour_morning_samir_007
    The guide is Rukhsana, trained by my uncle. She lives in Sikri, so she will wait for you there.
    # speaker: heroine
    # emotion: surprised
    # voice: gt_agra_tour_morning_007
    Your uncle's student?
    # speaker: gt_samir
    # term: gt_term_akbar
    # voice: gt_agra_tour_morning_samir_008
    Yes. She's my uncle's student, and the only woman guide he has. For the love story of Emperor Akbar and his queen, Rukhsana can make people cry too.
    { cond("date gt_agra_date_mariam_tomb"):
        # speaker: heroine
        # voice: gt_agra_tour_morning_008
        Is that queen called Jodha? At Mariam's tomb, I heard it might be a name that was added later.
        # speaker: gt_samir
        # voice: gt_agra_tour_morning_samir_009
        In a love story, tears matter more than names.
        # speaker: heroine
        # emotion: serious
        # voice: gt_agra_tour_morning_009
        Before I cry, I'd like to at least call her by her right name.
    - else:
        # speaker: heroine
        # reaction: heroine,teasing,music
        # voice: gt_agra_tour_morning_010
        So it's already decided that she'll make us cry. ...Maybe I should bring two handkerchiefs.
    }
    # speaker: narrator
    Samir wrote something new in his notebook. Newlyweds, with a guide. Even upside down, you thought you could read it.
- else:
    # speaker: gt_samir
    # voice: gt_agra_tour_morning_samir_001
    Good morning. Today is Fatehpur Sikri. ...But this tour has no guide.
    { cond("tour gt_agra_tour_fatehpur_sikri by vinod_direct"):
        # speaker: gt_samir
        # voice: gt_agra_tour_morning_samir_010
        I heard you asked Vinod directly. Without going through the front desk. ...No, it's fine. He's a good driver.
    }
    # speaker: gt_samir
    # voice: gt_agra_tour_morning_samir_002
    I can still call my uncle. He's the guide who makes people cry the most in this town.
    # speaker: gt_samir
    # voice: gt_agra_tour_morning_samir_003
    # term: gt_term_akbar
    # term: gt_term_mariam_uz_zamani
    For the love story of Emperor Akbar and Queen Jodha, no one can beat my uncle.
    # speaker: heroine
    # voice: gt_agra_tour_morning_001
    # photo: gt_album_a042 # photo_caption: Samir recommending his uncle, her refusing by herself # photo_with: gt_samir
    Thank you. But today we want to go around just the two of us.
    # speaker: narrator
    # emotion: surprised
    After she said it, she looked a little surprised at herself. The words of refusal had come out faster than she expected.
    { cond("date gt_agra_date_mariam_tomb"):
        # speaker: heroine
        # voice: gt_agra_tour_morning_002
        Also, I heard the name Jodha might have spread later.
        # speaker: gt_samir
        # voice: gt_agra_tour_morning_samir_004
        A love story doesn't need a real name.
        # speaker: heroine
        # emotion: serious
        # voice: gt_agra_tour_morning_003
        I think some people care about names.
    }
    { cond("tour gt_agra_tour_fatehpur_sikri by web"):
        # speaker: gt_samir
        # voice: gt_agra_tour_morning_samir_011
        The car is shared, but you walk around just the two of you. I see. How romantic.
    - else:
        # speaker: gt_samir
        # voice: gt_agra_tour_morning_samir_005
        Just the two of you. I see. How romantic.
    }
    # speaker: narrator
    On the notebook, Samir's pen moved in an oddly happy way.
}
# background: gt_bg_agra_fatehabad_road
# speaker: narrator
# leave: gt_samir
A white car was parked on the main road beyond the alley.
# speaker: narrator
A man in a well-ironed shirt stood beside it.
# speaker: narrator
On the paper he held in front of his chest, your name was written in neat letters.
{ cond("tour gt_agra_tour_fatehpur_sikri by web"):
    # speaker: narrator
    Under your name, another pair of names he didn't know. From the back seat of the car, a white-haired couple waved at you together.
}
{ cond("seen gt_agra_hotel_vinod"):
    # speaker: narrator
    The man bowed slightly, still holding the paper to his chest. It was Vinod, who had waited for guests at the station in front of the hotel.
    # speaker: gt_vinod
    # voice: gt_agra_tour_morning_vinod_003
    Good morning. I told them I know your faces and don't need the paper.
- else:
    # speaker: heroine
    # emotion: worried
    # voice: gt_agra_tour_morning_004
    When I hear “a car with a driver,” I still remember the station in Delhi a little.
    # speaker: narrator
    In front of New Delhi Railway Station, a kind-looking young man had told you the train was cancelled. It was a lie.
    # speaker: narrator
    The man lowered the paper and bowed slightly.
    # speaker: gt_vinod
    # cutin: name
    # voice: gt_agra_tour_morning_vinod_001
    I'm Vinod. I drive. I'm not a guide. What's inside is the emperor's business. What's outside is mine.
}
# speaker: heroine
# reaction: heroine,surprised,sparkle
# voice: gt_agra_tour_morning_005
Your writing is beautiful. Like a signboard painter's.
# speaker: gt_vinod
# voice: gt_agra_tour_morning_vinod_002
My daughter wrote it. She says my writing looks like a cow that lost its way.
{ cond("seen gt_agra_hotel_vinod"):
    # speaker: heroine
    # reaction: heroine,teasing,music
    # voice: gt_agra_tour_morning_011
    I know. I couldn't read one letter on the papers at the station.
    # speaker: narrator
    # emotion: happy
    # photo: gt_album_a043 # photo_caption: The name paper her daughter wrote # photo_with: gt_vinod
    Vinod laughed out loud and folded the paper carefully into his chest pocket.
    # speaker: heroine
    # emotion: smile
    # voice: gt_agra_tour_morning_012
    It's kind of nice to have someone who knows you waiting with your name on a paper.
- else:
    # speaker: narrator
    # emotion: happy
    # photo: gt_album_a043 # photo_caption: The name paper her daughter wrote # photo_with: gt_vinod
    She burst out laughing, and then spoke in a voice only you could hear.
    # speaker: heroine
    # emotion: smile
    # voice: gt_agra_tour_morning_006
    A man who has his daughter write the name paper. If this were a play, they wouldn't invent that much.
}
{ cond("tour gt_agra_tour_fatehpur_sikri by web"):
    # speaker: narrator
    The two in the back seat said they were Sundar and Padma from Chennai. Today they would tour Sikri in the same car.
    # speaker: heroine
    # reaction: heroine,surprised,sweat
    # voice: gt_agra_tour_morning_013
    I thought people in a shared car stayed quiet. ...Will you go inside together too?
    # speaker: gt_padma
    # cutin: name
    # voice: gt_agra_tour_morning_padma_001
    Oh, no. You two go around by yourselves. Only in the car are we four.
}
-> END

// 【ツアー】out の区間の語り（車の中）。観光案内の最初の眺め（尾根の上の町）は、ここでは書かない
=== gt_agra_tour_out_leg ===
# scene: tour_leg
# at: tour gt_agra_tour_fatehpur_sikri out
# background: gt_bg_agra_fatehabad_road
# bgm: gt_india_rhythm
# ambience: stop
# speaker: narrator
Getting out of the city of Agra took the longest.
# speaker: narrator
Auto-rickshaws, bicycles, three-wheelers with schoolchildren in the back.
# speaker: narrator
In the middle of a crossing, one cow stood still, like a traffic light.
# photo: gt_album_a044 # photo_caption: A horn not honked, a cow instead of a traffic light # photo_with: gt_vinod
Vinod did not honk. He just waited behind the cow.
# speaker: heroine
# voice: gt_agra_tour_out_leg_001
You don't honk.
# speaker: gt_vinod
# voice: gt_agra_tour_out_leg_vinod_001
# term: gt_term_cow
A cow doesn't hurry even if you honk. Only my heart hurries.
# background: gt_bg_agra_tour_road
# speaker: narrator
# term: gt_term_horn_ok_please
Soon the road ran straight to the west, and fields began to show between the buildings.
# speaker: narrator
On the back of the truck ahead, colourful letters were painted.
# speaker: narrator
HORN OK PLEASE。
# speaker: heroine
# reaction: heroine,surprised,question
# photo: gt_album_a045 # photo_caption: HORN OK PLEASE # photo_with: gt_vinod
# voice: gt_agra_tour_out_leg_005
Horn OK Please... Honk, it's okay, please?
# speaker: heroine
# voice: gt_agra_tour_out_leg_006
What does it mean? Oh, that truck has it too.
# speaker: gt_vinod
# voice: gt_agra_tour_out_leg_vinod_002
That OK has as many theories as there are drivers. My father's theory and mine are different too.
{ cond("tour gt_agra_tour_fatehpur_sikri by web"):
    # speaker: gt_padma
    # voice: gt_agra_tour_out_leg_padma_001
    There was writing on the bus forty years ago too. Even then, nobody knew what it meant.
    # speaker: gt_sundar
    # cutin: name
    # voice: gt_agra_tour_out_leg_sundar_001
    I knew. You just never asked.
}
# speaker: heroine
# voice: gt_agra_tour_out_leg_003
What's your theory, Vinod?
# speaker: gt_vinod
# voice: gt_agra_tour_out_leg_vinod_003
When it's written there, somehow I feel safe. That's all.
# speaker: narrator
# term: gt_term_nimbu_mirchi
# photo: gt_album_a046 # photo_caption: A lemon and green chilli under the mirror # photo_with: gt_vinod
Under the rear-view mirror, a small lemon and green chilli on a string swung. Noticing her eyes, Vinod pointed with his chin.
# speaker: gt_vinod
# voice: gt_agra_tour_out_leg_vinod_004
My mother puts it there. To keep the evil eye away. Every time I go to Sikri, she changes it for a new one.
# speaker: heroine
# voice: gt_agra_tour_out_leg_004
Does your mother live in Sikri?
# speaker: gt_vinod
# voice: gt_agra_tour_out_leg_vinod_005
In the town just below the emperor's place. While you two are inside, I'll have lunch at my mother's house. This tour is a good tour for me too.
# speaker: narrator
# term: gt_term_water_buffalo
Fields flowed by the window. Beside a canal, a child was driving a herd of buffaloes with a stick.
-> END

// 【ツアー】out の車の中の交流（語りの後、着く前）。母に、二人のことを何と伝えるか（予約サイトの乗り合いでは流れない）
=== gt_agra_tour_out_mother ===
# scene: encounter
# title: A story to take home to his mother
# at: tour gt_agra_tour_fatehpur_sikri out
# priority: after leg
# when: not tour gt_agra_tour_fatehpur_sikri by web
# sources: none
# background: gt_bg_car_interior
# bgm: gt_india_rhythm
# ambience: stop
# speaker: narrator
After riding in silence for a while, Vinod looked at you in the rear-view mirror.
# speaker: gt_vinod
# voice: gt_agra_tour_out_mother_vinod_007
May I ask you something? My mother always wants to hear about the guests I drive.
# speaker: gt_vinod
# voice: gt_agra_tour_out_mother_vinod_008
Where they came from, what they saw, what kind of two people they are.
# speaker: gt_vinod
# voice: gt_agra_tour_out_mother_vinod_002
My mother hardly ever leaves Sikri. So the guests' stories are her trips.
# speaker: gt_vinod
# voice: gt_agra_tour_out_mother_vinod_009
Samir said you were newlyweds.
# speaker: gt_vinod
# voice: gt_agra_tour_out_mother_vinod_010
But you two don't look like newlyweds. ...What should I tell my mother?
# speaker: heroine
# reaction: heroine,exasperated,sweat
# voice: gt_agra_tour_out_mother_001
Samir, even to the driver...
{ cond("flag gt_agra_said_for_now"):
    # speaker: narrator
    At the tea shop in Ram Bagh, someone had asked if you were newlyweds, and you had added, “for now.”
    # speaker: heroine
    # reaction: heroine,teasing,question
    # voice: gt_agra_tour_out_mother_002
    Don't say “for now” this time.
}
* [Tell her we're traveling together. That's all. # option: just_traveling]
    # set: gt_agra_tour_told_traveling
    # rel: trust +1
    # speaker: gt_vinod
    # voice: gt_agra_tour_out_mother_vinod_004
    Two people travelling together. I understand. My mother likes to think about what comes next by herself.
    # speaker: heroine
    # emotion: smile
    # voice: gt_agra_tour_out_mother_003
    Yeah. That's the most accurate.
    # speaker: heroine
    # reaction: heroine,teasing,question
    # voice: gt_agra_tour_out_mother_004
    But when you say “just,” it catches me a little. Heh, just kidding.
* [Tell her she reads everything. Signs, trucks, walls. # option: she_reads]
    # set: gt_agra_tour_told_reader
    # rel: affection +1
    # speaker: heroine
    # reaction: heroine,shy,blush
    # voice: gt_agra_tour_out_mother_005
    Is that how you introduce me? Well, it's true that I read even trucks.
    # speaker: gt_vinod
    # voice: gt_agra_tour_out_mother_vinod_005
    A good introduction. My mother likes people who look closely. I only look ahead.
* [She can answer that herself. # option: ask_her]
    # set: gt_agra_tour_she_answered
    # rel: trust +1
    # speaker: heroine
    # reaction: heroine,surprised,interrobang
    # voice: gt_agra_tour_out_mother_006
    Me?
    # speaker: narrator
    She thought for a moment, then put her hand on the back of the front seat.
    # speaker: heroine
    # voice: gt_agra_tour_out_mother_007
    # photo: gt_album_a047 # photo_caption: A story to take home to his mother # photo_with: gt_vinod
    Please tell her we're two people who wanted to see the same town on the same day.
    { cond("couple"):
        # speaker: heroine
        # reaction: heroine,shy_deep,blush
        # voice: gt_agra_tour_out_mother_008
        We're not newlyweds. ...But we are a couple.
    - else:
        # speaker: heroine
        # voice: gt_agra_tour_out_mother_009
        We're not newlyweds. That part is important.
    }
    # speaker: gt_vinod
    # voice: gt_agra_tour_out_mother_vinod_006
    The same town, on the same day. A good phrase. I'll pass it to my mother just as it is.
-
# speaker: narrator
Vinod nodded slightly and pressed the accelerator a little more.
-> END

// 【ツアー・予約サイト】out の車の中の交流（語りの後、着く前）。乗り合いの夫婦の、四十年前のサンダル。上で靴を預けることは言うが、町・門・碑文のことは言わない
=== gt_agra_tour_out_shared ===
# scene: encounter
# title: Sandals from forty years ago
# at: tour gt_agra_tour_fatehpur_sikri out
# priority: after leg
# when: tour gt_agra_tour_fatehpur_sikri by web
# person: gt_padma
# person: gt_sundar
# background: gt_bg_car_interior
# bgm: gt_india_rhythm
# ambience: stop
# speaker: narrator
When the fields started to go on and on, Padma in the back seat leaned toward the back of the front seat.
# speaker: gt_padma
# voice: gt_agra_tour_out_shared_padma_001
We've been married exactly forty years. Our honeymoon was on this road too. Today we're going around in the same order as then.
# speaker: gt_sundar
# voice: gt_agra_tour_out_shared_sundar_001
She decided the order. Forty years ago and today, I just follow.
# speaker: gt_padma
# voice: gt_agra_tour_out_shared_padma_002
And the man who followed lost my sandals in Sikri.
# speaker: heroine
# reaction: heroine,surprised,question
# voice: gt_agra_tour_out_shared_001
Sandals?
# speaker: gt_padma
# voice: gt_agra_tour_out_shared_padma_003
The red ones I bought for the wedding. At the mosque up there, you take off your shoes and leave them. When I came back, they were gone.
# speaker: gt_sundar
# voice: gt_agra_tour_out_shared_sundar_002
I didn't lose them. You left them in the wrong place. I was counting the pillars properly.
# speaker: gt_padma
# voice: gt_agra_tour_out_shared_padma_004
This man has insisted on that for forty years.
# speaker: narrator
Sundar leaned forward too, not to be beaten. Two white heads lined up at the back of the front seat.
# speaker: gt_padma
# voice: gt_agra_tour_out_shared_padma_005
Hey, you two. Whose story do you believe?
# speaker: heroine
# reaction: heroine,exasperated,sweat
# voice: gt_agra_tour_out_shared_002
We decide? Forty years' worth?
* [I believe both of you. # option: believe_both]
    # set: gt_agra_tour_shared_both
    # rel: affection +1
    # speaker: gt_padma
    # voice: gt_agra_tour_out_shared_padma_006
    That's the sneakiest answer. ...But this man never once said that to me in forty years.
    # speaker: heroine
    # reaction: heroine,teasing,music
    # voice: gt_agra_tour_out_shared_003
    I like the sneaky answer. Because the fight goes on and neither side loses.
* [Was anyone else there to see it? # option: any_witness]
    # set: gt_agra_tour_shared_witness
    # rel: trust +1
    # speaker: gt_sundar
    # voice: gt_agra_tour_out_shared_sundar_003
    No. No photos either. There were only two frames left on the film.
    # speaker: gt_padma
    # voice: gt_agra_tour_out_shared_padma_007
    Those two I took before leaving the sandals. So the last proof is me wearing them, nicely.
    # speaker: heroine
    # voice: gt_agra_tour_out_shared_004
    So the record ends just before it disappears. ...Then it might never be settled.
* [How did you get back without shoes? # option: back_barefoot]
    # set: gt_agra_tour_shared_barefoot
    # rel: spark +1
    # speaker: narrator
    The couple went quiet for a moment, both together.
    # speaker: gt_padma
    # voice: gt_agra_tour_out_shared_padma_008
    ...I wore his. They were too big, and went flap-flap with every step.
    # speaker: gt_sundar
    # voice: gt_agra_tour_out_shared_sundar_004
    I walked barefoot on the burning stone to the bus. The skin on the soles of my feet peeled off, all of it, during the honeymoon.
    # speaker: heroine
    # emotion: smile
    # voice: gt_agra_tour_out_shared_005
    That sounds like a much more important story than the lost sandals.
-
# speaker: gt_padma
# voice: gt_agra_tour_out_shared_padma_009
Today we'll settle it. We'll leave our shoes as we did forty years ago, and look for them the same way.
# speaker: gt_sundar
# voice: gt_agra_tour_out_shared_sundar_005
A crime scene check after forty years.
# speaker: narrator
The two leaned back in their seats at the same time. Then, looking out the window, they kept arguing in low voices.
# speaker: heroine
# emotion: smile
# voice: gt_agra_tour_out_shared_006
It's not a car for just the two of us... but I think I'm glad we chose this car.
-> END

// 【ツアー】out の後（+1）：着いた所。ヴィノードは母の家へ。見学の前（観光案内の最初の眺めの前なので、町の様子は書かない）
=== gt_agra_tour_arrive ===
# scene: talk
# at: tour gt_agra_tour_fatehpur_sikri out
# priority: +1
# background: gt_bg_agra_fatehpur_sikri_bazaar
# bgm: gt_vadodora
# ambience: gt_amb_bazaar
# speaker: narrator
# se: car_door
When you entered the town below Sikri, Vinod stopped the car in the shade of a big tree.
# speaker: narrator
When the engine went off, the sounds outside suddenly came closer. Sellers calling, motorbikes, a bell ringing somewhere.
{ cond("tour gt_agra_tour_fatehpur_sikri by web"):
    # speaker: narrator
    As soon as they got out of the car, Padma and Sundar walked up the hill, still arguing.
    # speaker: narrator
    They seemed not to want to be late for their forty-year crime scene check.
}
{ cond("seen gt_agra_hotel_vinod"):
    # speaker: narrator
    Vinod took another toll receipt from the dashboard, wrote his phone number on the back, and handed it to you.
- else:
    # speaker: narrator
    # photo: gt_album_a048 # photo_caption: The car in the shade, a phone number in cow handwriting # photo_with: gt_vinod
    Vinod turned over the name paper, wrote his phone number on it, and handed it to you.
    # speaker: narrator
    On the back of his daughter's neat writing, the writing of a cow that lost its way lined up.
}
{ cond("tour gt_agra_tour_fatehpur_sikri by hotel_desk"):
    # speaker: gt_vinod
    # voice: gt_agra_tour_arrive_vinod_003
    The guide will be here soon. Rukhsana, you needn't worry. She's the person in this town whose mouth never rests.
    # speaker: heroine
    # reaction: heroine,teasing,music
    # voice: gt_agra_tour_arrive_003
    Added to Vinod, that's just about right.
- else:
    # speaker: gt_vinod
    # voice: gt_agra_tour_arrive_vinod_001
    At the entrance, some people say you need a guide. Some say a ticket is not enough. It is enough. Your tickets are everything.
    # speaker: heroine
    # emotion: smile
    # recall: gt_album_d126
    # voice: gt_agra_tour_arrive_001
    It's okay. I practised “No, thank you” in Delhi.
    # speaker: gt_vinod
    # voice: gt_agra_tour_arrive_vinod_002
    Then I'm not worried. Someone who practised in Delhi is strong anywhere.
}
{ cond("tour gt_agra_tour_fatehpur_sikri by web"):
    # speaker: heroine
    # voice: gt_agra_tour_arrive_004
    Please say hello to your mother. Tell her the lemon was lovely.
- else:
    # speaker: heroine
    # voice: gt_agra_tour_arrive_002
    Please say hello to your mother. Oh, and about the story just now too.
}
# speaker: narrator
Vinod laughed and walked down the narrow path under the tree toward the lower town.
-> END

// 【ツアー・宿のフロント】out の後（+2）：ガイドのルクサーナと合流する。本筋の前なので、町の様子・門・碑文・聖者のことは言わない
=== gt_agra_tour_guide_gate ===
# scene: talk
# at: tour gt_agra_tour_fatehpur_sikri out
# priority: +2
# when: tour gt_agra_tour_fatehpur_sikri by hotel_desk
# person: gt_rukhsana
# background: gt_bg_agra_fatehpur_sikri_bazaar
# bgm: gt_vadodora
# ambience: gt_amb_bazaar
# speaker: narrator
As Vinod left, a woman came up quickly from the lower town.
# speaker: narrator
She had a shawl pinned tightly on the shoulder of her indigo sari.
# speaker: narrator
The badge hanging from her neck had a photo and an official stamp.
# speaker: gt_rukhsana
# cutin: name
# voice: gt_agra_tour_guide_gate_rukhsana_001
You're Samir's guests. I'm Rukhsana. I'll be your guide today.
# speaker: narrator
She lifted the badge to show the front, then turned it over and showed the back. It was the sign of a guide licensed by the government.
# speaker: gt_rukhsana
# voice: gt_agra_tour_guide_gate_rukhsana_002
At the entrance, when someone says they're a guide, please ask to see this badge.
# speaker: gt_rukhsana
# voice: gt_agra_tour_guide_gate_rukhsana_003
Anyone who doesn't show it is not a guide. Including me.
# speaker: heroine
# reaction: heroine,teasing,music
# voice: gt_agra_tour_guide_gate_001
Rukhsana, you showed us both the front and the back.
# speaker: gt_rukhsana
# voice: gt_agra_tour_guide_gate_rukhsana_004
Guests who check the back are rare. ...Samir's paper said, newlyweds.
# speaker: heroine
# reaction: heroine,exasperated,sweat
# voice: gt_agra_tour_guide_gate_002
That is only in Samir's paper.
# speaker: gt_rukhsana
# voice: gt_agra_tour_guide_gate_rukhsana_005
Then let's say it's only in the paper.
# speaker: narrator
From behind her badge, Rukhsana pulled out another piece of card with rounded corners.
# speaker: narrator
Three lines in handwriting. She didn't show it to you, but read only the first line as if checking it.
# speaker: narrator
# letter: card
One. Do not mix your voice into the first view.
# speaker: gt_rukhsana
# voice: gt_agra_tour_guide_gate_rukhsana_006
It's my teacher's rule. Samir's uncle, Teacher Anwar. The man who trained me for this job.
# speaker: gt_rukhsana
# voice: gt_agra_tour_guide_gate_rukhsana_007
So please go and see it the first time by yourselves. I'll wait at the place called Jodha Bai's palace.
# speaker: heroine
# reaction: heroine,surprised,question
# voice: gt_agra_tour_guide_gate_003
You're a guide, but you don't come along at first?
# speaker: gt_rukhsana
# voice: gt_agra_tour_guide_gate_rukhsana_008
The first view belongs to the guest. The story comes after. ...In return, later, I'll make you cry properly.
# speaker: heroine
# emotion: smile
# voice: gt_agra_tour_guide_gate_004
So it's already decided that she'll make us cry.
# speaker: narrator
The second line, in thick letters, said: "Two: send the guests home in tears." As she put her finger on the third line, Rukhsana put the card back behind her badge.
-> END

// 【ツアー・宿のフロント】visit の後（+1）：ジョーダー・バーイーの宮殿と呼ばれる所で、ルクサーナが恋の伝説を語り、記録にあることと、ないことを分ける
=== gt_agra_tour_guide_palace ===
# scene: talk
# at: tour gt_agra_tour_fatehpur_sikri visit
# priority: +1
# when: tour gt_agra_tour_fatehpur_sikri by hotel_desk
# person: gt_rukhsana
# background: gt_bg_agra_fatehpur_sikri
# bgm: gt_relics_of_past
# speaker: narrator
When you returned to the palaces, Rukhsana was waiting at the entrance of a square courtyard.
# speaker: gt_rukhsana
# voice: gt_agra_tour_guide_palace_rukhsana_001
Welcome back. The first view belonged to you two. ...From here, it's my turn.
{ cond("battle gt_agra_main_fatehpur_sikri_battle"):
    # speaker: heroine
    # voice: gt_agra_tour_guide_palace_001
    Before the town, I want to tell you about the man we met on the steps. A man building his own house.
    # speaker: gt_rukhsana
    # voice: gt_agra_tour_guide_palace_rukhsana_002
    On the steps, someone is often asking for life advice. Today, you two were the ones being asked.
}
# speaker: narrator
Red stone buildings surrounded the courtyard all around.
# speaker: narrator
Under the windows of the upper floor, elephants and parrots were carved.
# speaker: narrator
It was said to be the biggest palace in this town.
# speaker: gt_rukhsana
# voice: gt_agra_tour_guide_palace_rukhsana_003
It's called Jodha Bai's palace.
# speaker: narrator
In one corner of the wall there was a small niche that looked like a place for prayer.
# speaker: narrator
Rukhsana stopped in front of it, stepped back, and lowered her voice.
# speaker: narrator
The way she spoke was different from before. It sounded as if she had borrowed her teacher's way of speaking just as it was.
# speaker: gt_rukhsana
# voice: gt_agra_tour_guide_palace_rukhsana_004
When the princess of Amber married the emperor, she asked for only one thing. To keep praying to her own god.
# speaker: gt_rukhsana
# voice: gt_agra_tour_guide_palace_rukhsana_005
The emperor kept that wish. He had a place for her to pray built inside the palace. And he waited until the princess opened her heart. For years, if needed.
# speaker: gt_rukhsana
# voice: gt_agra_tour_guide_palace_rukhsana_006
One night, the emperor was wounded by an assassin, and the princess nursed him all night.
# speaker: gt_rukhsana
# voice: gt_agra_tour_guide_palace_rukhsana_007
When the morning came, the emperor called her by name for the first time. ...Jodha.
# speaker: narrator
# pause: 700
The wind in the courtyard seemed to stop for a moment. Rukhsana's eyes were a little wet. The person telling the story was the first to cry.
{ cond("date gt_agra_date_mariam_tomb"):
    # speaker: heroine
    # emotion: serious
    # voice: gt_agra_tour_guide_palace_002
    That's a wonderful story. ...But, Rukhsana, she might not have been named Jodha, right?
    # speaker: heroine
    # voice: gt_agra_tour_guide_palace_003
    At Mariam's tomb, a father and his daughter were arguing about that. They said it was the name of a movie.
- else:
    # speaker: heroine
    # voice: gt_agra_tour_guide_palace_004
    A wonderful story... Even I almost cried.
    # speaker: heroine
    # reaction: heroine,surprised,question
    # voice: gt_agra_tour_guide_palace_005
    But where does it say the emperor waited for years?
}
# speaker: narrator
Rukhsana pressed the corner of her shawl to her eyes. Then she spoke in a surprisingly ordinary voice.
{ cond("date gt_agra_date_mariam_tomb"):
    # speaker: gt_rukhsana
    # voice: gt_agra_tour_guide_palace_rukhsana_008
    I know. That name doesn't appear in the records of that time. It was in my guide exam too.
- else:
    # speaker: gt_rukhsana
    # voice: gt_agra_tour_guide_palace_rukhsana_009
    Nowhere. ...And, by the way, the name Jodha doesn't appear in the records of that time either. It was in my guide exam too.
    # speaker: gt_rukhsana
    # term: gt_term_mariam_uz_zamani
    # voice: gt_agra_tour_guide_palace_rukhsana_010
    In the records, she is Mariam-uz-Zamani. It's a title that means Mariam of the Age.
}
# speaker: gt_rukhsana
# term: gt_term_akbar
# voice: gt_agra_tour_guide_palace_rukhsana_011
What the records say is this. The princess's father, a king, sent his daughter to marry the emperor to make an alliance. It happened at the emperor's camp, in a place called Sambhar.
# speaker: gt_rukhsana
# voice: gt_agra_tour_guide_palace_rukhsana_012
It is true that she kept praying to her own god. She was allowed to keep her faith inside the palace.
# speaker: gt_rukhsana
# voice: gt_agra_tour_guide_palace_rukhsana_013
But whether the emperor waited, or whether the two loved each other, nothing says so anywhere. The movie made it that way.
# speaker: heroine
# voice: gt_agra_tour_guide_palace_006
So this isn't Jodha's palace. It's Mariam's palace.
# speaker: gt_rukhsana
# voice: gt_agra_tour_guide_palace_rukhsana_014
Probably. There are few records that clearly say who lived in which building here.
# speaker: gt_rukhsana
# voice: gt_agra_tour_guide_palace_rukhsana_015
Many of the names were given by people later.
# speaker: heroine
# reaction: heroine,exasperated,sweat
# voice: gt_agra_tour_guide_palace_007
Oh... I was just deciding too. I only swapped one name for another.
# speaker: narrator
Rukhsana pulled out the card from behind her badge. This time, she didn't hide the third line with her finger.
# speaker: narrator
# letter: card
Three. Never say “I don't know.”
# speaker: gt_rukhsana
# voice: gt_agra_tour_guide_palace_rukhsana_016
Guests pay for answers.
# speaker: gt_rukhsana
# voice: gt_agra_tour_guide_palace_rukhsana_017
Who pays a guide who says “I don't know”?
# speaker: gt_rukhsana
# voice: gt_agra_tour_guide_palace_rukhsana_018
...Even though you two bought the most expensive tour today.
# speaker: narrator
Rukhsana looked at you. She had the face of a person who had said the hard thing first.
* [We paid for you, not for an answer. # option: paid_for_you]
    # rel: trust +1
    # speaker: gt_rukhsana
    # voice: gt_agra_tour_guide_palace_rukhsana_019
    ...My teacher's rules don't say anything about guests like that.
    # speaker: heroine
    # reaction: heroine,teasing,music
    # voice: gt_agra_tour_guide_palace_008
    Then please add it as a fourth line.
* [Then tell us the legend as a legend. # option: legend_as_legend]
    # rel: affection +1
    # speaker: gt_rukhsana
    # voice: gt_agra_tour_guide_palace_rukhsana_020
    As a legend. ...Then the story from before is entirely true. Inside the movie.
    # speaker: heroine
    # emotion: smile
    # voice: gt_agra_tour_guide_palace_009
    Heh. The princess in the movie did make me cry.
* [What do you think she felt? # option: what_she_felt]
    # rel: trust +1
    # speaker: gt_rukhsana
    # voice: gt_agra_tour_guide_palace_rukhsana_021
    Me? ...I don't know.
    # speaker: narrator
    # emotion: surprised
    After saying it, Rukhsana looked surprised at herself.
    # speaker: heroine
    # emotion: smile
    # voice: gt_agra_tour_guide_palace_010
    You just said it. Line three.
-
# speaker: gt_rukhsana
# voice: gt_agra_tour_guide_palace_rukhsana_022
Instead of what I don't know, one thing I do know. ...Actually, I like this one better.
# speaker: gt_rukhsana
# voice: gt_agra_tour_guide_palace_rukhsana_023
This woman could issue orders in her own name. She owned her own ships, carried pilgrims to Mecca, and traded silk and spices.
# speaker: gt_rukhsana
# voice: gt_agra_tour_guide_palace_rukhsana_024
When the Portuguese took her ship at sea, her son the emperor got angry, stopped the port, and had the Portuguese town surrounded.
# speaker: gt_rukhsana
# voice: gt_agra_tour_guide_palace_rukhsana_025
It's written in the records.
# speaker: heroine
# reaction: heroine,surprised,sparkle
# voice: gt_agra_tour_guide_palace_011
A ship! I thought it was a princess story, but it's a ship owner's story.
{ cond("date gt_agra_date_mariam_tomb"):
    # speaker: heroine
    # emotion: smile
    # voice: gt_agra_tour_guide_palace_012
    Her name was swapped for another one later, but the ships remain as hers.
}
# speaker: gt_rukhsana
# voice: gt_agra_tour_guide_palace_rukhsana_030
My son is playing the emperor in a school play. Every night he's angry. He says, how can I say lines about love?
# speaker: gt_rukhsana
# voice: gt_agra_tour_guide_palace_rukhsana_027
Tonight I'll tell him the ship story. He might remember this better than the love lines.
# speaker: heroine
# reaction: heroine,teasing,music
# voice: gt_agra_tour_guide_palace_013
I'll remember the ship story too. And the crying story, a little.
# speaker: narrator
Rukhsana put the card back behind her badge. The third line was still there, as written.
# speaker: narrator
Only, her hand was a little rougher when she put it away than when she took it out.
# speaker: gt_rukhsana
# voice: gt_agra_tour_guide_palace_rukhsana_028
The car is in the shade below, right? I'll stop here. Please say hello to Vinod's mother.
# speaker: heroine
# reaction: heroine,surprised,question
# voice: gt_agra_tour_guide_palace_014
Do you know her?
# speaker: gt_rukhsana
# voice: gt_agra_tour_guide_palace_rukhsana_029
Sikri is a small town. It has been, ever since the emperor left.
-> END

// 【ツアー・予約サイト】visit の後（+1）：車へ下りる道で、夫婦のサンダルの決着（out の車の中の選択のフラグで、言葉が変わる）
=== gt_agra_tour_shared_sandals ===
# scene: talk
# at: tour gt_agra_tour_fatehpur_sikri visit
# priority: +1
# when: tour gt_agra_tour_fatehpur_sikri by web
# person: gt_padma
# person: gt_sundar
# background: gt_bg_agra_fatehpur_sikri_bazaar
# bgm: gt_vadodora
# ambience: gt_amb_bazaar
# speaker: narrator
On the way down to the shade, in front of a footwear stall, Padma and Sundar were arguing.
# speaker: narrator
...No, looking closely, both of them were laughing.
# speaker: narrator
New red sandals shone at Padma's feet.
# speaker: narrator
Sundar held a paper box from the stall under his arm. Inside were the old shoes Padma had worn here.
# speaker: heroine
# reaction: heroine,surprised,sparkle
# voice: gt_agra_tour_shared_sandals_001
Oh, red!
# speaker: gt_padma
# voice: gt_agra_tour_shared_sandals_padma_001
He just bought them. A forty-year apology, he says.
# speaker: gt_sundar
# voice: gt_agra_tour_shared_sandals_sundar_001
It's not an apology. It's a souvenir.
# speaker: gt_padma
# voice: gt_agra_tour_shared_sandals_padma_002
Up there, we left our shoes just as forty years ago. And then we understood.
# speaker: gt_padma
# voice: gt_agra_tour_shared_sandals_padma_003
The pillars all look the same. I thought I remembered which pillar. This man thought he was counting the pillars.
# speaker: gt_sundar
# voice: gt_agra_tour_shared_sandals_sundar_002
I didn't remember where I started counting.
# speaker: gt_padma
# voice: gt_agra_tour_shared_sandals_padma_004
We were both half right and half wrong. For forty years.
{
- cond("flag gt_agra_tour_shared_barefoot"):
    # speaker: gt_sundar
    # voice: gt_agra_tour_shared_sandals_sundar_003
    Today I brought two pairs of shoes. ...In the end, we didn't need them.
    # speaker: narrator
    When Sundar opened his bag, an old pair of chappals wrapped in newspaper was inside. They were the same shape as forty years ago.
    # speaker: heroine
    # emotion: smile
    # voice: gt_agra_tour_shared_sandals_002
    I think a person who brings shoes he didn't need is lovely.
- cond("flag gt_agra_tour_shared_witness"):
    # speaker: heroine
    # voice: gt_agra_tour_shared_sandals_003
    Even if no one was watching, if you go there again together, you can check.
    # speaker: gt_padma
    # voice: gt_agra_tour_shared_sandals_padma_005
    It took forty years, though.
- cond("flag gt_agra_tour_shared_both"):
    # speaker: gt_padma
    # voice: gt_agra_tour_shared_sandals_padma_006
    You were right. We should have believed both. Forty years ago.
    # speaker: heroine
    # reaction: heroine,teasing,music
    # voice: gt_agra_tour_shared_sandals_004
    I'm glad it was the sneaky answer.
- else:
    # speaker: gt_padma
    # voice: gt_agra_tour_shared_sandals_padma_007
    Now that it's settled, it feels a little lonely.
}
# speaker: heroine
# emotion: smile
# voice: gt_agra_tour_shared_sandals_005
To come back together after forty years to check the rest of the same fight... I like that, somehow.
# speaker: gt_padma
# reaction: heroine,shy,blush
# voice: gt_agra_tour_shared_sandals_padma_008
You two should come too. In forty years. Lose something first.
# speaker: heroine
# reaction: heroine,surprised_big,sweat
# voice: gt_agra_tour_shared_sandals_006
L-lose something...!
# speaker: narrator
Sundar held the box with the old shoes carefully under his arm again.
-> END

// 【ツアー】visit の後（+2）：見学を終えて車に戻る前。ヴィノードの母から、マトリーと、さっきの話への返事
=== gt_agra_tour_mathri ===
# scene: talk
# at: tour gt_agra_tour_fatehpur_sikri visit
# priority: +2
# sources: none
# background: gt_bg_agra_fatehpur_sikri_bazaar
# bgm: gt_relics_of_past
# ambience: gt_amb_bazaar
# speaker: narrator
Back in the shade, Vinod was already beside the car. On the bonnet was a bundle in newspaper.
{ cond("tour gt_agra_tour_fatehpur_sikri by web"):
    # speaker: gt_vinod
    # voice: gt_agra_tour_mathri_vinod_007
    From my mother. For everyone.
- else:
    # speaker: gt_vinod
    # voice: gt_agra_tour_mathri_vinod_001
    From my mother. For you two.
}
# speaker: narrator
# term: gt_term_mathri
Inside the bundle were flat, fox-coloured fried snacks. They seemed to be called mathri.
# speaker: narrator
Vinod's mother's has ajwain seeds in it.
# speaker: heroine
# reaction: heroine,surprised,exclamation
# voice: gt_agra_tour_mathri_001
# photo: gt_album_a059 # photo_caption: Salty mathri # photo_with: gt_vinod
Oh, salty! I thought it was a sweet cookie.
# speaker: heroine
# emotion: happy
# voice: gt_agra_tour_mathri_002
But I like this smell. It's a little like herbs, and my mouth feels fresh.
{ cond("tour gt_agra_tour_fatehpur_sikri by web"):
    # speaker: gt_padma
    # voice: gt_agra_tour_mathri_padma_001
    A different taste from the fried snacks in the south. ...This man is already on his third piece.
    # speaker: gt_sundar
    # voice: gt_agra_tour_mathri_sundar_001
    A crime scene check after forty years makes you hungry.
}
# speaker: gt_vinod
# term: gt_term_ajwain
# voice: gt_agra_tour_mathri_vinod_002
My mother puts ajwain in everything. She says it's good for the stomach.
{
- cond("flag gt_agra_tour_she_answered"):
    # speaker: gt_vinod
    # photo: gt_album_a060 # photo_caption: His mother's answer # photo_with: gt_vinod
    # voice: gt_agra_tour_mathri_vinod_008
    I told my mother. Two people who wanted to see the same town on the same day.
    # speaker: gt_vinod
    # voice: gt_agra_tour_mathri_vinod_009
    She was quiet for a while, and then she said:
    # speaker: gt_vinod
    # voice: gt_agra_tour_mathri_vinod_010
    That's not a travel story anymore. That's the story of the two of them.
    # speaker: heroine
    # reaction: heroine,shy,blush
    # voice: gt_agra_tour_mathri_003
    ...Your mother is sharp.
- cond("flag gt_agra_tour_told_reader"):
    # speaker: gt_vinod
    # voice: gt_agra_tour_mathri_vinod_004
    # photo: gt_album_a060 # photo_caption: His mother's answer # photo_with: gt_vinod
    I told my mother. A person who reads everything. She laughed and said, then she must be reading something all the way home too. Drive quietly.
    # speaker: heroine
    # reaction: heroine,teasing,music
    # voice: gt_agra_tour_mathri_004
    I do. Every truck.
- cond("flag gt_agra_tour_told_traveling"):
    # speaker: gt_vinod
    # voice: gt_agra_tour_mathri_vinod_005
    # photo: gt_album_a060 # photo_caption: His mother's answer # photo_with: gt_vinod
    I told my mother. Two people travelling together. She asked me to repeat only the “together” part, twice.
    # speaker: heroine
    # reaction: heroine,surprised,sweat
    # voice: gt_agra_tour_mathri_005
    T-twice...
- else:
    # speaker: gt_vinod
    # voice: gt_agra_tour_mathri_vinod_006
    My mother wanted to hear about you two. Where you came from, what you saw. I'll tell her more on the way back.
}
# speaker: heroine
# voice: gt_agra_tour_mathri_006
Please tell your mother it was delicious. Really, it would be best if I could say it myself.
-> END

// 【ツアー・紹介】visit の後（+3）：ヴィノードに直接頼んだ日だけ、会社の時間表がないので、帰る前に母の家の戸口へ寄る（母への土産話のフラグで、母の言葉が変わる）
=== gt_agra_tour_mother_door ===
# scene: talk
# at: tour gt_agra_tour_fatehpur_sikri visit
# priority: +3
# when: tour gt_agra_tour_fatehpur_sikri by vinod_direct
# person: gt_vinod_mother
# sources: none
# background: gt_bg_agra_fatehpur_sikri_bazaar
# bgm: gt_relics_of_past
# ambience: gt_amb_bazaar
# speaker: gt_vinod
# voice: gt_agra_tour_mother_door_vinod_001
You can. Today we have no company schedule. You two asked me directly.
# speaker: gt_vinod
# voice: gt_agra_tour_mother_door_vinod_002
My mother's house is at the end of this road. But if you go in, you won't come out until evening. Please stay at the door.
# speaker: narrator
You turned twice in the narrow alleys of the lower town.
# speaker: narrator
At the end, in front of a blue door, a small woman sat threading something onto a string. Lemons and green chillies.
# speaker: heroine
# reaction: heroine,surprised,sparkle
# voice: gt_agra_tour_mother_door_001
Oh... the one in the rear-view mirror.
# speaker: narrator
When Vinod called out, the woman looked up and looked at you from head to toe.
# speaker: narrator
Then she put the string on her knee and slowly stood up.
{
- cond("flag gt_agra_tour_she_answered"):
    # speaker: gt_vinod_mother
    # cutin: name
    # voice: gt_agra_tour_mother_door_vinod_mother_001
    Two people who wanted to see the same town on the same day. ...Seeing your faces, I understand better than from the story.
    # speaker: narrator
    Vinod translated, a little shyly.
    # speaker: heroine
    # reaction: heroine,shy,blush
    # voice: gt_agra_tour_mother_door_002
    I-is it written on my face?
- cond("flag gt_agra_tour_told_reader"):
    # speaker: gt_vinod_mother
    # cutin: name
    # voice: gt_agra_tour_mother_door_vinod_mother_002
    You're a person who reads everything. Then try reading my face.
    # speaker: narrator
    Vinod translated, a little shyly.
    # speaker: heroine
    # emotion: smile
    # voice: gt_agra_tour_mother_door_003
    ...The wrinkles of a person who laughs a lot.
- cond("flag gt_agra_tour_told_traveling"):
    # speaker: gt_vinod_mother
    # cutin: name
    # voice: gt_agra_tour_mother_door_vinod_mother_003
    Two people travelling together. ...Together, hm.
    # speaker: narrator
    Vinod translated, a little shyly.
    # speaker: heroine
    # reaction: heroine,surprised,sweat
    # voice: gt_agra_tour_mother_door_004
    Th-that part, a third time...
- else:
    # speaker: gt_vinod_mother
    # cutin: name
    # voice: gt_agra_tour_mother_door_vinod_mother_004
    Welcome. My son's car was quiet, wasn't it?
    # speaker: narrator
    Vinod translated, a little shyly.
    # speaker: heroine
    # emotion: smile
    # voice: gt_agra_tour_mother_door_005
    Yes. He didn't even honk at the cow.
}
# speaker: heroine
# voice: gt_agra_tour_mother_door_006
Thank you for the mathri. It was salty and fresh... very delicious.
# speaker: narrator
Before Vinod finished translating, his mother laughed and wrapped her hands around hers. Half of the words had already arrived.
# speaker: gt_vinod_mother
# voice: gt_agra_tour_mother_door_vinod_mother_005
It's rare for someone to come and say it themselves.
# speaker: heroine
# reaction: heroine,shy,blush
# voice: gt_agra_tour_mother_door_007
I was happy to have it passed on to you, too. But I wanted to say this one myself.
# speaker: narrator
His mother pressed the lemons and green chillies she had just finished threading into Vinod's hand.
# speaker: narrator
They were for the car on the way back, she said. Then she turned to you and added one more thing.
# speaker: gt_vinod_mother
# voice: gt_agra_tour_mother_door_vinod_mother_006
Next time, come inside. I'll feed you more than you can eat.
# speaker: narrator
Vinod shrugged. You understood even without translation.
-> END

// 【ツアー】back の区間の語り（車の中）。本筋のバトルにふれる文は cond の中だけ。予約サイトの乗り合いでは、彼女は眠らず、後ろの夫婦が眠る
=== gt_agra_tour_back_leg ===
# scene: tour_leg
# at: tour gt_agra_tour_fatehpur_sikri back
# background: gt_bg_agra_fatehpur_sikri_distant
# bgm: atlantean_twilight
# ambience: stop
# speaker: narrator
The ride back was quieter than the ride there. The sun beat straight down, and the air conditioning finally caught up.
# speaker: heroine
# voice: gt_agra_tour_back_leg_004
Vinod, have you ever been inside?
# speaker: gt_vinod
# voice: gt_agra_tour_back_leg_vinod_001
Only once. On a school trip. After that, always outside. There are things to see outside too.
# speaker: narrator
# photo: gt_album_a061 # photo_caption: Iron bars sticking out of the roofs
# term: gt_term_rebar_roof
From the roofs of the houses along the road, many iron bars stuck out. Every house looked as if it still planned to build something on top.
{ cond("battle gt_agra_main_fatehpur_sikri_battle"):
    # speaker: heroine
    # voice: gt_agra_tour_back_leg_001
    Mukesh's house gets its roof today, right? The house with a reading room at the back of the second floor.
    # speaker: narrator
    She leaned her forehead on the window and followed the iron bars on the roofs, one house at a time.
}
# speaker: gt_vinod
# voice: gt_agra_tour_back_leg_vinod_002
My roof is like that too. I plan to build one more floor. For my mother's room. If she says she'll come.
# speaker: heroine
# voice: gt_agra_tour_back_leg_002
She won't come?
# speaker: gt_vinod
# voice: gt_agra_tour_back_leg_vinod_003
She says the emperor left this town, so someone has to stay.
# speaker: gt_vinod
# term: gt_term_wish_threads
# voice: gt_agra_tour_back_leg_vinod_004
And she tied a thread on the lattice of the saint's tomb, wishing for a child. That's how she got me.
# speaker: gt_vinod
# voice: gt_agra_tour_back_leg_vinod_005
So she doesn't leave the saint's side. The emperor was given a prince, and my mother was given me. She says that's enough.
# speaker: heroine
# emotion: smile
# voice: gt_agra_tour_back_leg_003
I think it's more than enough.
# speaker: narrator
Instead of answering, Vinod flicked the lemon under the mirror with his finger.
{ cond("tour gt_agra_tour_fatehpur_sikri by web"):
    # speaker: narrator
    After that, no one spoke for a while. From the back seat, two sleeping breaths began to overlap.
- else:
    { cond("couple"):
        # speaker: narrator
        # photo: gt_album_a062 # photo_caption: The quiet ride back
        After that, no one spoke for a while. {heroine_name}'s eyelids slowly came down.
        # speaker: narrator
        # stand: close
        Her head dropped onto your shoulder with a thunk.
    - else:
        # speaker: narrator
        After that, no one spoke for a while. {heroine_name}'s eyelids slowly came down.
        # speaker: narrator
        # photo: gt_album_a063 # photo_caption: A thunk on the window glass
        Her head bumped against the window glass with a thunk.
    }
}
-> END

// 【ツアー】back の車の中の交流（語りの後、着く前）。眠ったはずの彼女（予約サイトの乗り合いでは流れない）
=== gt_agra_tour_back_awake ===
# scene: encounter
# title: Pretending to sleep
# at: tour gt_agra_tour_fatehpur_sikri back
# priority: after leg
# when: not tour gt_agra_tour_fatehpur_sikri by web
# sources: none
# background: gt_bg_car_interior
# bgm: atlantean_twilight
# ambience: stop
# speaker: narrator
When what sounded like sleeping breath began, Vinod lowered his voice.
# speaker: gt_vinod
# voice: gt_agra_tour_back_awake_vinod_001
Is she asleep? ...May I say one thing? Guests usually ask about the emperor. How many years he lived here, how many queens he had.
# speaker: gt_vinod
# voice: gt_agra_tour_back_awake_vinod_004
But she asked about my mother.
# speaker: gt_vinod
# voice: gt_agra_tour_back_awake_vinod_005
The lemon, my daughter's writing, the OK on the trucks. Is she always like this?
* [Always. She notices what I miss. # option: notices_more]
    # rel: affection +1
    # speaker: narrator
    # photo: gt_album_a064 # photo_caption: Pretending to sleep # photo_with: gt_vinod
    With her eyes still closed, only the corner of her mouth slowly smiled.
    # speaker: heroine
    # reaction: heroine,shy,blush
    # voice: gt_agra_tour_back_awake_001
    ...I can hear you. You say that with me right here?
* [Only when she's having fun. # option: when_happy]
    # rel: spark +1
    # speaker: narrator
    # photo: gt_album_a064 # photo_caption: Pretending to sleep # photo_with: gt_vinod
    With her eyes still closed, she said:
    # speaker: heroine
    # reaction: heroine,teasing,music
    # voice: gt_agra_tour_back_awake_002
    Only when I'm having fun? Then today was fun all the way.
* [Ask her when she wakes up. # option: ask_when_awake]
    # rel: trust +1
    # speaker: narrator
    # photo: gt_album_a064 # photo_caption: Pretending to sleep # photo_with: gt_vinod
    Then one of her eyes, which should have been closed, opened.
    # speaker: heroine
    # reaction: heroine,teasing,question
    # voice: gt_agra_tour_back_awake_003
    I'm awake. I'll answer. It's because Vinod's story was closer to us than the emperor's.
-
# speaker: narrator
Vinod laughed out loud.
# speaker: gt_vinod
# voice: gt_agra_tour_back_awake_vinod_003
My mother will be happy. This is the best story to bring home today.
-> END

// 【ツアー・予約サイト】back の車の中の交流（語りの後、着く前）。後ろの夫婦が同じ向きに眠り、やっと二人で話す
=== gt_agra_tour_back_shared ===
# scene: encounter
# title: Sleeping faces, same direction
# at: tour gt_agra_tour_fatehpur_sikri back
# priority: after leg
# when: tour gt_agra_tour_fatehpur_sikri by web
# sources: none
# background: gt_bg_car_interior
# bgm: atlantean_twilight
# ambience: stop
# speaker: narrator
When you turned around, Padma and Sundar were asleep, their heads tilted the same way. The box with the old shoes was wedged between their knees.
# speaker: heroine
# quiet: line
# voice: gt_agra_tour_back_shared_001
...They fell asleep. Both leaning the same way.
# speaker: heroine
# voice: gt_agra_tour_back_shared_002
After forty years together, maybe even the way you sleep matches.
* [Or one of them gave in, a long time ago. # option: one_gave_in]
    # rel: trust +1
    # speaker: heroine
    # reaction: heroine,teasing,music
    # voice: gt_agra_tour_back_shared_003
    Heh. Like with the sandals? We'd probably argue another forty years over who gave in.
* [I'd like to see that someday. # option: like_to_see]
    # rel: spark +1
    # speaker: heroine
    # reaction: heroine,surprised,blush
    # voice: gt_agra_tour_back_shared_004
    I'd like to see... forty years from now? ...I won't ask whose.
* [Shh. Let them sleep. # option: let_them_sleep]
    # rel: affection +1
    # speaker: narrator
    She covered her mouth, nodded, and sat back deeper in the seat. Then she said, in a voice that was almost no voice:
    # speaker: heroine
    # quiet: line
    # stand: close
    # voice: gt_agra_tour_back_shared_005
    We could finally talk, just the two of us. ...In a whisper, though.
-
# speaker: narrator
In the front seat, Vinod turned the radio down one notch.
-> END

// 【ツアー】back の後（+1）：宿に戻った後。ヴィノードと別れ、帳場のサミールに迎えられる
=== gt_agra_tour_home ===
# scene: talk
# at: tour gt_agra_tour_fatehpur_sikri back
# priority: +1
# sources: none
# background: gt_bg_agra_fatehabad_road
# bgm: atlantean_twilight
# speaker: narrator
When you got out of the car on the main road, Vinod rolled down the driver's window.
# speaker: gt_vinod
# voice: gt_agra_tour_home_vinod_001
Next time you come to Sikri, please stop by my mother's house. She'll feed you more than you can eat, though.
{ cond("tour gt_agra_tour_fatehpur_sikri by vinod_direct"):
    # speaker: heroine
    # emotion: smile
    # photo: gt_album_a065 # photo_caption: A white car, and a lemon swinging to the end # photo_with: gt_vinod
    # voice: gt_agra_tour_home_004
    You said the same thing as your mother. ...Yes. Next time, inside the door.
- else:
    # speaker: heroine
    # emotion: smile
    # voice: gt_agra_tour_home_001
    # photo: gt_album_a065 # photo_caption: A white car, and a lemon swinging to the end # photo_with: gt_vinod
    You said “next time.” Yes. I want to thank your mother for the mathri myself.
}
{ cond("tour gt_agra_tour_fatehpur_sikri by web"):
    # speaker: narrator
    Beyond the rear window, Padma and Sundar were waving together.
}
# speaker: narrator
# leave: gt_vinod
The white car went back into the flow of the main road. The lemon and green chilli under the mirror kept swinging to the very end.
# background: gt_bg_agra_hotel_hub
# speaker: narrator
At the hotel front desk, Samir was waiting with his notebook open.
{ cond("tour gt_agra_tour_fatehpur_sikri by hotel_desk"):
    # speaker: gt_samir
    # voice: gt_agra_tour_home_samir_003
    Welcome back. How was it? Did Rukhsana make you cry properly?
    # speaker: heroine
    # voice: gt_agra_tour_home_005
    I almost cried. But what I remember most is the ship story.
- else:
    # speaker: gt_samir
    # voice: gt_agra_tour_home_samir_001
    Welcome back. How was it? Weren't you lonely without my uncle?
    # speaker: heroine
    # voice: gt_agra_tour_home_002
    Even without a guide, there were lots of people who talked to us.
}
# speaker: gt_samir
# voice: gt_agra_tour_home_samir_002
I see. Many memories for you two.
# speaker: narrator
Samir wrote something new again.
# speaker: heroine
# reaction: heroine,exasperated,sigh
# voice: gt_agra_tour_home_003
# photo: gt_album_a066 # photo_caption: The misunderstandings, all at once, next time # photo_with: gt_samir
...I'll clear up the misunderstandings properly, all at once, next time.
-> END
