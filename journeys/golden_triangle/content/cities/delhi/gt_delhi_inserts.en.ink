INCLUDE modules.ink
-> DONE

// デリーの差し込み（旅の始まり・デートの後・宿・都市の出発）。どれも【4】の時点を使う。
// 土地の事実を言う場面は scenes/catalog.json に出典を書く（gt_delhi_arrive_hands・gt_delhi_hotel_homework・gt_delhi_hotel_sick_morning・gt_delhi_depart_scam・gt_delhi_depart_scam_office・gt_delhi_depart_station）。ほかは # sources: none。
// 推理クイズ（# scene: battle）の gt_delhi_depart_scam_quiz は出典の決まりの対象外。事実の出典は、問題と手がかりの出典に書く。

// 【4】到着・ロゴの前（-1）：旅のいちばん最初の場面。オープニングムービーの後、「デリー」のロゴの前に流れる（2026-11-23）。
// 意図：空港の到着の広間の「手の彫刻（ムドラー）」で、インド編の通し線「言わなかった言葉」を、最初の一枚の絵で見せる。
// 手で話す（ムドラー）→ 首で話す（首を揺らすしぐさ）→ 彼女は自分の声で答える、の三段。看板は読めるが、手と首はまだ読めない。
// 彼女の答え「写真でしか知らなかったものを、自分の目で」は、すぐ後のカムラの「写真がきれいすぎる」と、旅の願い（バイブル第II部02）につながる。
// 主人公の答え（英語の3択）に正解はない。どれも彼女が後ろで聞いていて、ひとこと返す。
// 「くじゃく」の手は、後の場面では回収していない（拾うなら、旅のどこで手の形を見せてもよい）。
=== gt_delhi_arrive_hands ===
# scene: talk
# at: arrive delhi
# priority: -1
# background: gt_bg_delhi_airport_mudras
# bgm: gt_mystical_bazaar
# speaker: narrator
After the moving walkways, you came out into the immigration hall, and {heroine_name} stopped right away.
# speaker: narrator
From a wall covered in copper-colored discs, many big white hands were reaching out.
# speaker: heroine
# reaction: heroine,surprised_big,sparkle
# voice: gt_delhi_arrive_hands_001
Whoa... look. Hands. Huge hands are growing out of the wall.
# speaker: heroine
# emotion: smile
# voice: gt_delhi_arrive_hands_002
Every hand makes a different shape. There's even a flower carved on that palm.
# speaker: heroine
# reaction: heroine,surprised,question
# voice: gt_delhi_arrive_hands_003
It's like they're saying something. ...I can read the signs, but I can't read these.
# speaker: narrator
Someone giggled in the next line. Behind the rope, a girl of about ten was looking up at you.
# speaker: gt_delhi_airport_girl
# term: gt_term_mudra
# voice: gt_delhi_arrive_hands_delhi_airport_girl_001
Those are mudras. Dance hands. In the dance I learn, we talk with our hands too.
# speaker: narrator
The girl raised one hand. She touched her thumb to her ring finger and held the other fingers straight up.
# speaker: gt_delhi_airport_girl
# voice: gt_delhi_arrive_hands_delhi_airport_girl_002
Guess what this is!
# speaker: heroine
# reaction: heroine,surprised,sweat
# voice: gt_delhi_arrive_hands_004
Huh? Um... a fox?
# speaker: gt_delhi_airport_girl
# term: gt_term_peacock
# voice: gt_delhi_arrive_hands_delhi_airport_girl_003
No! A peacock!
# speaker: narrator
She turned her wrist, and her straight fingers swayed softly.
# speaker: heroine
# reaction: heroine,happy,sparkle
# voice: gt_delhi_arrive_hands_005
Oh, it really is a peacock. The touching fingers are the beak, and the straight ones are the feathers on its head.
# speaker: narrator
A woman who looked like her grandmother tapped her shoulder and waved her palm forward. The line was moving.
# speaker: gt_delhi_airport_girl
# voice: gt_delhi_arrive_hands_delhi_airport_girl_004
That one isn't a dance hand. It means "Hurry up and move."
# speaker: narrator
The girl waved and walked to the counter with her grandmother.
# speaker: narrator
{heroine_name} tried to make a peacock with her own fingers. Her ring finger didn't quite reach her thumb.
# speaker: heroine
# emotion: happy
# voice: gt_delhi_arrive_hands_006
Look, a peacock. ...The first word I learned in India was a hand.
# speaker: narrator
Then it was your turn. The officer looked at your passport photo, then at your face, and asked one short question.
# speaker: gt_delhi_immigration_officer
# voice: gt_delhi_arrive_hands_delhi_immigration_officer_001
Purpose of your visit?
* [Sightseeing. Delhi, Agra, Jaipur. # option: say_the_route]
    # speaker: narrator
    The officer nodded and gave your passport back without another question.
    # speaker: heroine
    # reaction: heroine,exasperated,sweat
    # voice: gt_delhi_arrive_hands_007
    One line, and you were through... I practiced three different answers.
* [To see the Taj Mahal. # option: say_the_taj]
    # rel: affection +1
    # speaker: gt_delhi_immigration_officer
    # voice: gt_delhi_arrive_hands_delhi_immigration_officer_002
    Only the Taj? There's a lot to see in Delhi too.
    # speaker: heroine
    # reaction: heroine,shy,sweat
    # voice: gt_delhi_arrive_hands_008
    Right?! ...Oh, sorry. It wasn't my turn yet.
* [I don't know yet. That's why I came. # option: say_not_yet]
    # rel: spark +1
    # speaker: narrator
    The officer looked up, studied you for a moment, and gave your passport back.
    # speaker: gt_delhi_immigration_officer
    # voice: gt_delhi_arrive_hands_delhi_immigration_officer_003
    When you find out, tell me on your way home.
    # speaker: heroine
    # reaction: heroine,teasing,music
    # voice: gt_delhi_arrive_hands_009
    Heh. You were trying to sound cool just now, weren't you?
-
# speaker: narrator
Next was {heroine_name}'s turn. At the counter, she looked back once at you, already through.
# speaker: gt_delhi_immigration_officer
# voice: gt_delhi_arrive_hands_delhi_immigration_officer_004
Purpose of your visit?
# speaker: heroine
# emotion: serious
# voice: gt_delhi_arrive_hands_010
Sightseeing. ...And I came to see with my own eyes the things I only knew from photos.
# speaker: narrator
# se: stamp
The officer stamped her passport and gave it back. Then he tilted his head a little from side to side.
# speaker: heroine
# reaction: heroine,surprised,question
# voice: gt_delhi_arrive_hands_011
Hey, that head move. Does it mean yes? Or no?
# speaker: narrator
# term: gt_term_head_bobble
Her passport had a stamp in it. It probably meant yes.
# speaker: heroine
# reaction: heroine,teasing,music
# voice: gt_delhi_arrive_hands_012
I can read the signs. I learned one hand. The head... I can't read that yet.
-> END

// 【4】デートの後：写真屋に頼んだときだけ、刷った写真をもらう
=== gt_delhi_date_india_gate_print ===
# scene: talk
# at: date gt_delhi_date_india_gate
# priority: +1
# when: flag gt_delhi_photo_both_in
# on_done: item gt_delhi_family_photo
# sources: none
# background: gt_bg_delhi_india_gate
# speaker: narrator
# item_show: gt_delhi_family_photo
As you said goodbye, Monu asked for one more print of the photo. One for the village. One for you.
# speaker: heroine
# emotion: smile
# voice: gt_delhi_date_india_gate_print_001
# photo: gt_album_d098 # photo_caption: Fourteen printed photos # photo_with: gt_monu
Fourteen people. Now there are relatives in our trip album we don't even know.
-> END

// 【4】宿・眠る前：宿の娘ルーヒーの作文（腹を壊した夜の場面より先に流すため -2）
=== gt_delhi_hotel_homework ===
# scene: talk
# person: gt_roohi
# at: hotel delhi_hotel_hub
# priority: -2
# when: episodes delhi >= 1
# when: time night
# background: gt_bg_delhi_hotel_hub_night
# tint: off
{ cond("seen gt_delhi_hotel_sick_morning"):
    # speaker: narrator
    # term: gt_term_cumin_water
    At the desk in the guesthouse lobby, Roohi was chewing a pencil. She was the owner's daughter who had brought the cumin water.
    # speaker: enemy
    # voice: gt_delhi_hotel_homework_roohi_001
    It's homework for English class. A composition. The title is "My Favorite Place in Delhi."
- else:
    # speaker: narrator
    At the desk in the guesthouse lobby, a girl in a school uniform was chewing a pencil.
    # speaker: enemy
    # cutin: name
    # voice: gt_delhi_hotel_homework_roohi_002
    Oh, a guest. I'm Roohi. I'm the daughter of this guesthouse, and I'm thirteen. It's homework for English class. The title is "My Favorite Place in Delhi."
}
# speaker: enemy
# voice: gt_delhi_hotel_homework_roohi_003
The teacher wants me to write India Gate or the Red Fort. But my favorite place is the women's car on the metro
# speaker: heroine
# reaction: heroine,surprised,question
# voice: gt_delhi_hotel_homework_001
The women's car? On the metro?
# speaker: enemy
# voice: gt_delhi_hotel_homework_roohi_012
The front car. Only women can ride. I take it with my aunt to and from school
# speaker: enemy
# voice: gt_delhi_hotel_homework_roohi_013
Everyone talks and laughs, some people share snacks, and some kids do homework on the floor
# speaker: enemy
# voice: gt_delhi_hotel_homework_roohi_005
Grandma Kamla next door rides it all the time, too. She says she doesn't have to fight with auto drivers. ...But she's moving soon
# speaker: narrator
In Roohi's notebook, there was only the title and the first line, "The women's car." After that, it was still white.
* [“You should write that.” # option: write_the_metro]
    # rel: trust +1
    # set: gt_delhi_roohi_metro_essay
    # speaker: enemy
    # voice: gt_delhi_hotel_homework_roohi_006
    But what if I get a low score?
    # speaker: heroine
    # emotion: smile
    # voice: gt_delhi_hotel_homework_002
    Even if it's low, your favorite place stays the same, Roohi. Isn't it a little fun to teach your teacher about a place she doesn't know?
    # speaker: enemy
    # voice: gt_delhi_hotel_homework_roohi_007
    ...Maybe it is fun
* [“India Gate might get you a better score.” # option: write_the_monument]
    # speaker: enemy
    # voice: gt_delhi_hotel_homework_roohi_008
    I thought so! ...Yeah, I'll do that. Mama won't be angry, either
    # speaker: narrator
    # emotion: worried
    Roohi started to rub out "women's car" with an eraser. {heroine_name} watched her hand, a little sadly.
    # speaker: heroine
    # voice: gt_delhi_hotel_homework_003
    Hey. How about handing in the India Gate one, and writing the women's car one just for yourself? I think there can be a composition that nobody sees
* [“Why do you like it there?” # option: ask_why_metro]
    # rel: affection +1
    # set: gt_delhi_roohi_metro_essay
    # speaker: enemy
    # voice: gt_delhi_hotel_homework_roohi_009
    At home, I'm the lowest. My brother, Mama, the guests all say, "Roohi, bring that!"
    # speaker: enemy
    # voice: gt_delhi_hotel_homework_roohi_010
    In the women's car, I'm just one passenger. ...That's why I like it. Is that strange?
    # speaker: heroine
    # reaction: heroine,surprised,sparkle
    # voice: gt_delhi_hotel_homework_004
    It's not strange. Not at all. Yeah, I really understand that
-
# speaker: narrator
The chewed pencil finally began to move on the paper.
# speaker: heroine
# emotion: smile
# photo: gt_album_d099 # photo_caption: Roohi at the desk, and the "women's car" composition # photo_with: gt_roohi
# voice: gt_delhi_hotel_homework_008
You know, when I was in elementary school, I wrote about the laundromat in my neighborhood for "My Favorite Place."
# speaker: heroine
# voice: gt_delhi_hotel_homework_009
Watching the laundry go around makes me calm
# speaker: heroine
# reaction: heroine,teasing,music
# voice: gt_delhi_hotel_homework_006
My teacher looked so troubled. But that composition is still my favorite
# speaker: enemy
# voice: gt_delhi_hotel_homework_roohi_011
A laundromat... Japanese kids are strange
# speaker: heroine
# voice: gt_delhi_hotel_homework_007
Yeah. We think the same about each other
-> END

// 【4】宿・眠る前：腹を壊したのが主人公のとき（夜中の場面なので夜だけ）
=== gt_delhi_hotel_sick_night_player ===
# scene: talk
# at: hotel delhi_hotel_hub
# priority: -1
# when: flag gt_delhi_player_sick
# when: time night
# until: seen gt_delhi_hotel_sick_morning
# sources: none
# background: gt_bg_delhi_hotel_corridor
# bgm: meditation_impromptu_01
# speaker: narrator
# quiet: scene
Two in the morning. On the bench in the guesthouse hallway, you looked up at the ceiling fan. It was your third trip to the bathroom already.
# speaker: narrator
Your stomach hurt, sharp and tight. The likely cause was the golgappa you ate in Chandni Chowk.
# se: door_open
The door of the next room opened quietly. She stuck out only her face, in a hoodie.
# speaker: heroine
# reaction: heroine,exasperated,sigh
# voice: gt_delhi_hotel_sick_night_player_001
I knew it. I heard your door three times. It was the last one, right?
# speaker: narrator
She came out with a small pouch. Inside, medicine, bandages, a disposable heat pack, and packets of powder were lined up neatly.
# speaker: heroine
# voice: gt_delhi_hotel_sick_night_player_002
I worry a lot, so I brought everything. You can laugh. But today it's useful, right?
# speaker: narrator
She put the powder into a water bottle and shook it. It was salt and sugar powder, she said, to stop you from drying out.
* [“I'm fine. Go back to sleep.” # option: im_fine]
    # rel: trust -1
    # speaker: heroine
    # emotion: serious
    # voice: gt_delhi_hotel_sick_night_player_003
    A person who's fine isn't in the hallway at two.
    # speaker: heroine
    # voice: gt_delhi_hotel_sick_night_player_004
    I get that you didn't want to wake me. But I want to be relied on once in a while, too. ...I'm not going back until you drink this
* [“...Could you stay a little?” # option: stay_a_little]
    # rel: affection +1, trust +1
    # speaker: heroine
    # reaction: heroine,surprised,blush
    # voice: gt_delhi_hotel_sick_night_player_005
    Huh? ...Yeah. I'm glad you said it
    # speaker: heroine
    # emotion: smile
    # voice: gt_delhi_hotel_sick_night_player_006
    Usually I'm the one you listen to. Today it's the other way around
* [“I'll beat you next time.” # option: next_time_i_win]
    # rel: spark +1
    # speaker: heroine
    # reaction: heroine,teasing_big,music
    # voice: gt_delhi_hotel_sick_night_player_007
    Were we competing? Oh, heh. Don't make me laugh in the middle of the night
-
# speaker: narrator
You took the bottle and drank. It tasted like a sports drink with little salt. She sat at the end of the bench and leaned her head against the wall.
# speaker: heroine
# voice: gt_delhi_hotel_sick_night_player_008
I wonder if the man at the stall is upsetting someone's stomach there again tomorrow
# speaker: narrator
# photo: gt_album_d101 # photo_caption: The hallway at two a.m., the caretaker asleep first
While you were thinking of an answer, you heard quiet breathing beside you.
# speaker: narrator
The one who came to take care of you had fallen asleep first. Only the ceiling fan kept turning faithfully.
-> END

// 【4】宿・眠る前：腹を壊したのがヒロインのとき（夜だけ）
=== gt_delhi_hotel_sick_night_heroine ===
# scene: talk
# at: hotel delhi_hotel_hub
# priority: -1
# when: flag gt_delhi_heroine_sick
# when: time night
# until: seen gt_delhi_hotel_sick_morning
# sources: none
# background: gt_bg_delhi_hotel_room
# bgm: meditation_impromptu_01
# speaker: narrator
# quiet: scene
# se: phone_vibrate
Two in the morning. Your phone buzzed once. It was from her.
# speaker: heroine
# phone: received
Are you awake?
# speaker: narrator
Before you could reply, a second message came.
# speaker: heroine
# phone: received
Never mind. Go to sleep
# background: gt_bg_delhi_hotel_corridor
# speaker: narrator
# emotion: worried
# photo: gt_album_d102 # photo_caption: A pale face, hugging knees
When you went out in the hallway, she was hugging her knees on the bench. Her face was pale. One hand was pressing her stomach.
# speaker: heroine
# emotion: worried
# voice: gt_delhi_hotel_sick_night_heroine_001
...I woke you. Sorry. I'm fine, I'm fine
# speaker: heroine
# voice: gt_delhi_hotel_sick_night_heroine_002
I'm the one who said I wanted the last one. It's my own fault. The man at the stall looked so happy, I couldn't say no
* [Sit down next to her without a word # option: sit_beside]
    # rel: affection +1
    # speaker: heroine
    # voice: gt_delhi_hotel_sick_night_heroine_003
    ...I said it's okay
    # speaker: narrator
    # stand: close
    She said nothing more, and leaned a little against your shoulder.
* [“If you're fine, I'll go back.” # option: take_her_word]
    # rel: trust +1
    # speaker: heroine
    # voice: gt_delhi_hotel_sick_night_heroine_004
    ...Yeah
    # speaker: narrator
    As you started to turn away, she pulled your sleeve.
    # speaker: heroine
    # reaction: heroine,shy_deep,blush
    # voice: gt_delhi_hotel_sick_night_heroine_005
    Wait. ...Please stay. I'm not fine. I'm still bad at saying it properly, aren't I
* [“I'll get some hot water from the guesthouse kitchen.” # option: fetch_hot_water]
    # rel: trust +1
    # speaker: heroine
    # voice: gt_delhi_hotel_sick_night_heroine_006
    It's the middle of the night. It's bad to wake someone... but you're going anyway, aren't you
    # speaker: heroine
    # voice: gt_delhi_hotel_sick_night_heroine_007
    Then bring my blue pouch, too. The powder is inside. I brought it because I worry too much, but I never thought it would work on me
    # speaker: narrator
    You got hot water in the kitchen, took the blue pouch, and went back to the hallway.
-
# speaker: narrator
# photo: gt_album_d103 # photo_caption: The night I gave up the last one
The ceiling fan turned slowly. She rested her chin on her knees and let out a small breath.
# speaker: heroine
# voice: gt_delhi_hotel_sick_night_heroine_008
I should have said I was full. I should have said "bus." ...Next time, I will. At a stall, or anywhere else
-> END

// 【4】宿・起きた後：宿の家族が来る
=== gt_delhi_hotel_sick_morning ===
# scene: talk
# person: gt_roohi
# at: hotel delhi_hotel_hub
# priority: +1
# when: flag gt_delhi_golgappa_sick
# background: gt_bg_delhi_hotel_corridor
# bgm: morning
{ cond("flag gt_delhi_player_sick"):
    # speaker: narrator
    # se: door_knock
    { not cond("seen gt_delhi_hotel_sick_night_player"):
        # speaker: narrator
        Since before dawn, your stomach hurt and you couldn't sleep. The golgappa from Chandni Chowk must have been bad.
    }
    # speaker: narrator
    In the morning, there was a knock on your door.
    # speaker: narrator
    When you opened it, the landlady stood there, holding a steaming pot.
    # speaker: narrator
    Behind her, her daughter in her school uniform held a cup in both hands.
    { cond("seen gt_delhi_hotel_sick_night_player"):
        # speaker: narrator
        # emotion: neutral
        On the bench in the hallway, she was sitting up, rubbing her eyes. Your blanket from your room was on her shoulders.
    - else:
        # speaker: narrator
        # emotion: worried
        At the sound of the knock, the door of the next room opened too. She looked out, worried.
    }
- else:
    # speaker: narrator
    # se: door_knock
    { not cond("seen gt_delhi_hotel_sick_night_heroine"):
        # speaker: narrator
        Before dawn, a message had come from her in the next room.
        # speaker: heroine
        # phone: received
        My stomach hurts. I think the golgappa was bad. The last one...
    }
    # speaker: narrator
    In the morning, there was a knock on the next room's door.
    # speaker: narrator
    When you went out in the hallway, the landlady stood there, holding a steaming pot.
    # speaker: narrator
    Behind her, her daughter in her school uniform held a cup in both hands.
    # speaker: narrator
    # emotion: worried
    The door of her room opened a crack.
}
// おかみはここが初登場。誰で、なぜ朝から来たかを一行で（2026-12-03）。
# speaker: narrator
She was the guesthouse owner's wife. From the front desk, it seemed, she had seen a room light go on and off again and again in the night.
# speaker: gt_delhi_hotel_okami
# together: gt_delhi_hotel_okami enemy
# local_word: gt_delhi_word_khichdi
# term: gt_term_khichdi
# voice: gt_delhi_hotel_sick_morning_delhi_hotel_okami_001
Khichdi. When your stomach is bad, we give this in our house
# speaker: gt_delhi_hotel_okami
# voice: gt_delhi_hotel_sick_morning_delhi_hotel_okami_002
...Foreigners all get sick from golgappa. From Chandni Chowk, right? I can tell by your face
{ cond("seen gt_delhi_hotel_homework"):
    # speaker: enemy
    # voice: gt_delhi_hotel_sick_morning_roohi_001
    # term: gt_term_cumin_water
    Cumin water. I made it. ...Half a thank-you for helping with my homework
- else:
    # speaker: enemy
    # cutin: name
    # voice: gt_delhi_hotel_sick_morning_roohi_002
    # term: gt_term_cumin_water
    I'm Roohi. Thirteen. This is water boiled with cumin
}
# speaker: enemy
# voice: gt_delhi_hotel_sick_morning_roohi_003
I can eat a hundred golgappa and be fine. I'm a Delhi kid
# speaker: gt_delhi_hotel_okami
# voice: gt_delhi_hotel_sick_morning_delhi_hotel_okami_003
A hundred is a lie. This girl cried all night after forty. And you, go to school. It's already seven thirty
# speaker: enemy
# voice: gt_delhi_hotel_sick_morning_roohi_004
Even my teacher said taking care of a sick person is more important than school
# speaker: gt_delhi_hotel_okami
# voice: gt_delhi_hotel_sick_morning_delhi_hotel_okami_004
She didn't say that
{ cond("flag gt_delhi_player_sick"):
    # speaker: narrator
    She took the pot and, with gestures and broken English, settled something with the landlady.
    # speaker: narrator
    Sleep in the room until noon. Get porridge again in the evening.
    # speaker: heroine
    # emotion: smile
    # voice: gt_delhi_hotel_sick_morning_001
    # photo: gt_album_d106 # photo_caption: “Today is the day I decide” # photo_with: gt_delhi_hotel_okami
    Today is the day I decide. Rest in the morning. No objections
    # speaker: heroine
    # reaction: heroine,teasing,music
    # voice: gt_delhi_hotel_sick_morning_002
    You always decide where we go. So once in a while, let me
- else:
    # speaker: narrator
    # emotion: smile
    # photo: gt_album_d105 # photo_caption: Wrapped in a blanket, smiling weakly
    Wrapped in the blanket, she leaned on the door, listening to the mother and daughter, and smiled weakly.
    # speaker: heroine
    # emotion: smile
    # voice: gt_delhi_hotel_sick_morning_003
    I'm jealous. Our mornings were this noisy, too. Khichdi tastes gentle
}
# speaker: narrator
Roohi, pushed on the back by her mother, finally headed for the door. She looked back and said one thing.
# speaker: enemy
# voice: gt_delhi_hotel_sick_morning_roohi_005
Next time, say "bus." Before the first one
-> END

// （この場面で変えたのは、下の3行のコメント、# priority:（-2 から -3 へ）、3つの選択肢の後の行き先（-> across_the_road をやめ、合流して -> END）だけ。across_the_road 以降は gt_delhi_depart_scam_office へ移した）
// 都市の出発の前：ニューデリー駅前の「劇場」（−3。全員が通る導入）
// 旅行者を狙う組織的な詐欺（「列車は運休」「本当の窓口は向かい」と言って近くの路地の私設の旅行会社へ連れて行き、何倍もの値段のツアーを売る）。
// 最初の3択の後は、道1（ドゥベイの話を聞いた人）は推理クイズ gt_delhi_depart_scam_quiz、道2・道3は案内所の場面 gt_delhi_depart_scam_office（どちらも −2）。
// 【4】
=== gt_delhi_depart_scam ===
# scene: talk
# at: depart delhi
# priority: -3
# background: gt_bg_delhi_station_front
# bgm: gt_vadodora
# ambience: gt_amb_street_traffic
# speaker: narrator
# term: gt_term_paharganj
When you got out of the guesthouse owner's car, the front of New Delhi Railway Station was full of people, luggage and shouting touts.
# speaker: narrator
Across the road was Paharganj. Signs of cheap hotels, souvenir shops and money changers overlapped so much you couldn't see the sky.
Fifty minutes until the train to Agra.
# speaker: narrator
While she checked the ticket on her phone, a young man in a white shirt with a name tag around his neck slipped in beside her.
# speaker: gt_delhi_scam_young_man
# voice: gt_delhi_depart_scam_delhi_scam_young_man_001
# photo: gt_album_d122 # photo_caption: 「Your train is cancelled today.」 # photo_with: gt_delhi_scam_young_man gt_delhi_scam_vest_man
Agra? Your train is cancelled today.
# speaker: narrator
He said the train to Agra was cancelled today. It was decided this morning.
# speaker: heroine
# reaction: heroine,surprised_big,interrobang
# voice: gt_delhi_depart_scam_001
What? Cancelled?
# speaker: gt_delhi_scam_young_man
# voice: gt_delhi_depart_scam_delhi_scam_young_man_006
For foreigners, changing tickets can only be done at the tourist counter
# speaker: gt_delhi_scam_young_man
# voice: gt_delhi_depart_scam_delhi_scam_young_man_007
But the counter inside the station is closed for work today
# speaker: gt_delhi_scam_young_man
# voice: gt_delhi_depart_scam_delhi_scam_young_man_008
There is a temporary counter across the road. Five minutes on foot
# speaker: narrator
Then a man in a reflective vest, holding a radio, passed by. When the young man called out, the man nodded as if bothered.
# speaker: gt_delhi_scam_vest_man
# voice: gt_delhi_depart_scam_delhi_scam_vest_man_001
Agra? Cancelled, cancelled. Hurry to the counter across the road. The replacement seats will run out
# speaker: heroine
# emotion: worried
# voice: gt_delhi_depart_scam_002
They're both saying the same thing... They went out of their way to tell us, so maybe we should at least listen?
* [“If it's just to listen,” you say, and follow him # option: just_listen]
    # speaker: gt_delhi_scam_young_man
    # voice: gt_delhi_depart_scam_delhi_scam_young_man_003
    Then this way, please. It's right there
* [“Let's look at the station board first,” you say # option: check_the_board]
    # set: gt_delhi_scam_doubted
    # speaker: gt_delhi_scam_young_man
    # voice: gt_delhi_depart_scam_delhi_scam_young_man_004
    The board is slow to update. If you wait, the replacement seats will be full. This way, hurry
    # speaker: narrator
    The young man had already taken her luggage and started to walk. You couldn't leave it behind.
* [Open the official railway app on your phone # option: open_the_app]
    # set: gt_delhi_scam_checked
    # speaker: narrator
    The signal was weak, and the screen was slow to change. What finally appeared said "On time."
    # speaker: gt_delhi_scam_young_man
    # voice: gt_delhi_depart_scam_delhi_scam_young_man_005
    The app has old information. What was decided this morning isn't on it yet
    # speaker: heroine
    # emotion: worried
    # voice: gt_delhi_depart_scam_003
    But... what if it's true? If we miss the train, our Agra hotel and everything else will shift
- -> END

::: landmark delhi_new_delhi_station
name: New Delhi Railway Station
description: The station where trains to Agra leave. In front of the station, a kind person tells you that the train is canceled.
image_asset: gt_img_delhi_station_front
battle: gt_delhi_special_station_battle
observation: false
clues: gt_delhi_clue_station_vest gt_delhi_clue_dubey_announcement gt_delhi_clue_station_office
:::

::: clue gt_delhi_clue_station_vest
landmark: delhi_new_delhi_station
kind: document
title: Name tag, vest and radio
description: A young man in a white shirt with a name tag, and a man in a reflective vest with a radio. Both look like station staff. In 2022, eleven people pretending to be ticket checkers were caught at New Delhi Railway Station. Many had fake hiring letters and ID cards, and wore a white shirt and black trousers, the same as the ticket checkers often seen on the platforms.
:::

::: clue gt_delhi_clue_dubey_announcement
landmark: delhi_new_delhi_station
kind: document
title: A former announcer's story
description: “Information about canceled or delayed trains is given through the station's public address system and the station's notice boards. A person who stops customers outside the station and tells them a train is canceled is, as far as I know, not from the station. If you are not sure, please check at a counter inside the station or call 139.” This is what we heard from Mr. Dubey, who made the station announcements for thirty years, at Lodhi Garden.
:::

::: clue gt_delhi_clue_station_office
landmark: delhi_new_delhi_station
kind: document
title: The "government-approved" sign
description: At the entrance of an alley across the road is a sign in English. Government-approved tourist information office. The arrow points to the back of the alley. According to the safety information of Japan's Ministry of Foreign Affairs, the India Tourism Office does not arrange tours. In 2019, the Delhi Police told private travel agencies not to use the government logo on their signs.
:::

::: battle gt_delhi_special_station_battle
title: A cancellation decided this morning
description: In front of New Delhi Railway Station, a young man with a name tag says your train is cancelled.
enemy_name: Young man
enemy_title: The "guide" in front of the station
enemy_description: He stands at the same corner in front of the station every morning. He wears a white shirt with a name tag, and he speaks first to any traveller who looks worried.
quiz: gt_delhi_special_station_quiz
format: B
landmark: delhi_new_delhi_station
background: gt_bg_delhi_station_front
portrait: abstract
:::

// 【4】都市の出発：道1（ロディ・ガーデンでドゥベイの話を聞いた人）。推理クイズB（矛盾追及）。
// 主張・追及は手伝いの knot _claim・_press。
// 道を渡る前に見抜くので、案内所の場面 gt_delhi_depart_scam_office（# when: not clue …）は流れない。
// 会話の選択肢の札（終わりの返事の3択の # rel:）は、このクイズを最初に遊んだときだけ当たる。
=== gt_delhi_depart_scam_quiz ===
# scene: battle
# at: depart delhi
# priority: -2
# when: clue gt_delhi_clue_dubey_announcement
# background: gt_bg_delhi_station_front
# bgm: gt_vadodora
# ambience: gt_amb_street_traffic
# speaker: narrator
Hurried by the young man, you passed between the lines of taxis in front of the station.
Across the road, at the entrance of an alley, you saw an English sign with an arrow pointing inside. Government-approved Tourist Information Office.
# speaker: enemy
# cutin: name
# voice: gt_delhi_depart_scam_quiz_delhi_scam_young_man_001
The station counter is under construction today. The temporary counter is at the end of that alley, up the stairs. Five minutes on foot

::: quiz gt_delhi_station_where_he_leads
difficulty: easy
question: The young man says the tourist ticket office in the station is closed for repairs. He says there is another office across the road. Everything he says leads to one action. What is it?
answer: Going into the station to look at the board.
answer: Walking away from the station with him.
answer: Calling the railway helpline about the train.
correct: 2
hint: Let's remember, one by one, the places the young man talked about.
right: The office inside the station is under repair. The temporary office is across the road, five minutes' walk. Everything the young man says leads to one thing: "leave the station and follow him."
wrong: The young man does not tell you to go and look at the board or to call the railway helpline. The office inside the station is under repair. The temporary office is across the road, five minutes' walk. Everything he says leads to one thing: "leave the station and follow him."
:::

# background: gt_bg_delhi_station_front
# speaker: enemy
# voice: gt_delhi_depart_scam_quiz_delhi_scam_young_man_002
We'll pass through the taxis. Watch your step
# speaker: narrator
By the young man's story, the counter in the station was closed, and the temporary counter was in an alley across the road. Every place he named was outside the station.
Outside the station, someone was telling you about the station. Your feet stopped there.
-> gt_delhi_depart_scam_quiz_claim ->
# background: gt_bg_delhi_station_front
# speaker: heroine
# emotion: worried
# voice: gt_delhi_depart_scam_quiz_001
If it's true, we have to hurry. ...But what is it? Something bothers me
- (stop)
-> reasoning ->
{ reasoning_action == "press":
    -> gt_delhi_depart_scam_quiz_press ->
    -> stop
}
{ evidence_result == "failure":
    # background: gt_bg_delhi_station_front
    # speaker: enemy
    # voice: gt_delhi_depart_scam_quiz_delhi_scam_young_man_003
    You only say the clothes and the sign look suspicious, right? Someone looking similar doesn't mean I'm not from the station
    # speaker: enemy
    # voice: gt_delhi_depart_scam_quiz_delhi_scam_young_man_004
    You don't know how the station announces a cancellation
    # speaker: narrator
    Doubting how they look was not enough to break the story that station staff were giving news outside.
    -> stop
}
# background: gt_bg_delhi_station_front
# speaker: narrator
You brought up what you heard in Lodhi Garden. The story of a man who had made station announcements for thirty years.
As far as he knew, anyone who stops you outside the station to tell you about a cancellation is not station staff.
# speaker: enemy
# reaction: enemy,sweat
# voice: gt_delhi_depart_scam_quiz_delhi_scam_young_man_005
...You know someone who does announcements?
# speaker: narrator
The young man's smile stopped, just for a moment.
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
# voice: gt_delhi_depart_scam_quiz_002
Dubey! I was listening right next to you, too. I was so rushed, I forgot everything
# speaker: heroine
# emotion: serious
# voice: gt_delhi_depart_scam_quiz_003
Let's check. By ourselves
# speaker: narrator
She turned to face the young man.
# speaker: heroine
# emotion: smile
# voice: gt_delhi_depart_scam_quiz_004
# photo: gt_album_d123 # photo_caption: 「Thank you. We'll check it ourselves.」 # photo_with: gt_delhi_scam_young_man
Thank you. We'll check it ourselves.
# speaker: narrator
A thank-you, and "We'll check it ourselves." Her voice was cheerful, and it would not give way.
# speaker: enemy
# voice: gt_delhi_depart_scam_quiz_delhi_scam_young_man_006
Then let me ask. Who did that man say announces a cancellation?

::: quiz gt_delhi_station_who_announces
difficulty: easy
question: For thirty years, Dubey made the announcements at the station. He tells you how a station tells passengers about a cancelled train. How does it do it?
answer: Workers wait outside the station and tell each passenger.
answer: A travel office across the road has a list of cancelled trains.
answer: It makes announcements and changes the train information boards.
correct: 3
hint: Read "The former announcer's story" in the clue book again.
right: Dubey said that cancelled or late trains are announced over the station speakers and on the station boards. According to news reports, in 2024 the Railway Board told its zones to connect the station's passenger information displays to the National Train Enquiry System (NTES) and show correct train information. The waiting area at New Delhi Railway Station also has public address equipment and electronic train information boards (the railway minister's answer, 2026).
wrong: Dubey said that, as far as he knew, anyone who stops you outside the station and says a train is cancelled does not work for the station. He also never mentioned an office across the road. Dubey said that cancelled or late trains are announced over the station speakers and on the station boards. According to news reports, in 2024 the Railway Board told its zones to connect the station's passenger information displays to the National Train Enquiry System (NTES) and show correct train information. The waiting area at New Delhi Railway Station also has public address equipment and electronic train information boards (the railway minister's answer, 2026).
:::

# background: gt_bg_delhi_station_front
{ quiz_correct:
    # speaker: enemy
    # voice: gt_delhi_depart_scam_quiz_delhi_scam_young_man_007
    ...Announcements and the board
- else:
    # speaker: heroine
    # voice: gt_delhi_depart_scam_quiz_005
    No. He said the station's announcements and the station's board
}
# speaker: narrator
The young man's eyes flicked up to above the station entrance.
On the electronic board above the entrance, train names scrolled by. Agra. On time. The platform number was shown, too.
{ cond("flag gt_delhi_scam_checked"):
    # speaker: heroine
    # emotion: smile
    # voice: gt_delhi_depart_scam_quiz_006
    So the "On time" from the app earlier was true, too
}
# speaker: enemy
# voice: gt_delhi_depart_scam_quiz_delhi_scam_young_man_008
The board is slow to update. And for a cancelled ticket, you can't get your money back anywhere but the temporary counter
# speaker: heroine
# emotion: serious
# voice: gt_delhi_depart_scam_quiz_007
If the train really were cancelled, what would happen to the ticket money?

::: quiz gt_delhi_station_auto_refund
difficulty: medium
question: The young man says you will not get your money back if you do not go to his office across the road. If your train is really cancelled and you have an e-ticket, what happens to your money?
answer: The railway gives you the money back. You do not have to do anything.
answer: You lose the money if you do not book again today.
answer: Only an office across the road can give the money back.
correct: 1
hint: The railway sold the ticket. The railway also decides when a train is cancelled.
right: Under Indian Railways' refund rules, when a train is cancelled, the fare of an e-ticket is refunded automatically (since July 2015). You do not even need to file a refund request (TDR). Even if the train is really cancelled, there is no reason to go to an office across the road. Travel guides describe a trick: in front of the station, people say "the office is closed" or "it has moved across the road" so that you do not go to the foreigners' office inside the station.
wrong: The railway refunds the fare of a cancelled e-ticket automatically, so you do not need to rebook today or go to an office outside the station. Under Indian Railways' refund rules, when a train is cancelled, the fare of an e-ticket is refunded automatically (since July 2015). You do not even need to file a refund request (TDR). Even if the train is really cancelled, there is no reason to go to an office across the road. Travel guides describe a trick: in front of the station, people say "the office is closed" or "it has moved across the road" so that you do not go to the foreigners' office inside the station.
:::

# background: gt_bg_delhi_station_front
{ quiz_correct:
    # speaker: heroine
    # emotion: smile
    # voice: gt_delhi_depart_scam_quiz_008
    Right. Just to be sure, let's check the railway rules
- else:
    # speaker: heroine
    # voice: gt_delhi_depart_scam_quiz_009
    Wait. Let's check the railway rules
}
# speaker: heroine
# voice: gt_delhi_depart_scam_quiz_010
For an e-ticket on a cancelled train, the fare is refunded automatically. You don't even have to apply, it says
# speaker: narrator
Before you knew it, the man in the vest had come up behind the young man.
# speaker: narrator
With the radio still at his ear, the man tapped the young man's shoulder lightly. He said something short in Hindi.
The young man looked back once toward the alley across the road. He looked like he was thinking of an excuse for someone waiting upstairs.
# speaker: enemy
# voice: gt_delhi_depart_scam_quiz_delhi_scam_young_man_009
...Not my day. Have a good trip
# speaker: narrator
# leave: enemy
The young man and the man in the vest weren't looking at you anymore. They walked off side by side toward an elderly couple pulling a big suitcase.
# photo: gt_album_d124 # photo_caption: Silently pointing at the board
When her eyes met the old couple's, she silently pointed at the board above the entrance.
# speaker: heroine
# reaction: heroine,teasing,music
# voice: gt_delhi_depart_scam_quiz_011
That was close. ...But you looked a little proud just now, didn't you?
// からかいへの返事の3択（任意。作者が決める：README の「作者に確かめてほしいこと」10）。外すなら、この3択と返事3行と下の「-」を消し、「次は、…」の行だけ残す。
* [“...I wasn't.” # option: not_smug]
    # rel: affection +1
    # speaker: heroine
    # emotion: teasing
    # voice: gt_delhi_depart_scam_quiz_012
    You were. You still are, a little
* [“Thanks to Dubey's announcements.” # option: thanks_dubey]
    # rel: trust +1
    # speaker: heroine
    # emotion: smile
    # voice: gt_delhi_depart_scam_quiz_013
    True. If we hadn't gone to the Laughing Club, we'd be at the top of those alley stairs right now
* [“I remembered it first.” # option: remembered_first]
    # rel: spark +1
    # speaker: heroine
    # emotion: teasing
    # voice: gt_delhi_depart_scam_quiz_014
    Yes, yes. Let's say so
-
# speaker: heroine
# emotion: smile
# voice: gt_delhi_depart_scam_quiz_015
Next time, I'll be the one to notice first
-> END

// 推理クイズ gt_delhi_depart_scam_quiz の主張（手伝いの knot。手がかり帳には相手の台詞が出る）。
=== gt_delhi_depart_scam_quiz_claim ===
# background: gt_bg_delhi_station_front
# speaker: enemy
# voice: gt_delhi_depart_scam_quiz_claim_delhi_scam_young_man_001
It was decided this morning. It isn't on the board or in the station announcements yet
# speaker: enemy
# voice: gt_delhi_depart_scam_quiz_claim_delhi_scam_young_man_002
That's why station staff are telling people one by one, out here
->->

// 推理クイズ gt_delhi_depart_scam_quiz の追及（手伝いの knot）。彼女が問い、青年は名札を見せる（はずれのカードへの誘い）。
=== gt_delhi_depart_scam_quiz_press ===
# background: gt_bg_delhi_station_front
# speaker: heroine
# emotion: serious
# voice: gt_delhi_depart_scam_quiz_press_001
You're from the station, right? Why tell us outside, not inside the station?
# speaker: enemy
# voice: gt_delhi_depart_scam_quiz_press_delhi_scam_young_man_001
There's a delay between a decision and the announcement. We do this so passengers aren't left in trouble
# speaker: narrator
The young man pinched the name tag around his neck and showed it to you.
->->

// （今の gt_delhi_depart_scam の across_the_road 以降を移した場面。文の変わらない行は、声の ID もそのまま）
// 【4】都市の出発：道2・道3（ドゥベイの話を聞いていない人）。偽の案内所。出典は scenes/catalog.json の gt_delhi_depart_scam_office。
// 道2（rel spark が仮のしきい値以上）：彼女がノートの筆跡を見抜き、手付金は払わない。
// 道3（それ以外）：見抜けない。彼女の「考えたい」を背広の男が売り文句に使う。使えるお金が 500 以上なら、主人公が手付金 ₹500 を払い（額は案）、彼女の「掲示板を自分の目で見たい」で事務所を出て、駅で本当のことを知る。足りなければ払えないまま追い出される（お金は動かない）。
=== gt_delhi_depart_scam_office ===
# scene: talk
# at: depart delhi
# priority: -2
# when: not clue gt_delhi_clue_dubey_announcement
# background: gt_bg_delhi_paharganj
# bgm: gt_vadodora
# ambience: stop
# speaker: narrator
Hurried by the young man, you crossed the road, went down an alley one street off the main road, and climbed narrow stairs.
# speaker: narrator
On the door, a big English sign. Government-approved Tourist Information Office.
# background: gt_bg_delhi_scam_office
# speaker: narrator
Inside, Indian flags hung, framed "certificates" lined the walls, and a ceiling fan turned slowly.
# speaker: narrator
The young man who had brought you bowed lightly at the door and went down the stairs.
# speaker: narrator
A man in a suit stood up with a smile.
# speaker: gt_delhi_scam_suit_man
# voice: gt_delhi_depart_scam_delhi_scam_suit_man_001
# term: gt_term_chai
Please sit. First, some chai
# speaker: gt_delhi_scam_suit_man
# voice: gt_delhi_depart_scam_delhi_scam_suit_man_002
Let me see your ticket. ...Ah, it's true. Cancelled. And it's wedding season, so trains to Agra are full for three days
# speaker: narrator
The man shook his head, looking at a screen turned away from you. Then he made a call and held out the receiver to you.
# speaker: gt_delhi_scam_suit_man
# voice: gt_delhi_depart_scam_delhi_scam_suit_man_003
This is the station master
# speaker: gt_delhi_scam_phone_voice
# voice: gt_delhi_depart_scam_delhi_scam_phone_voice_001
Cancelled. Cancelled
# speaker: gt_delhi_scam_suit_man
# voice: gt_delhi_depart_scam_office_delhi_scam_suit_man_003
Don't worry. I can arrange a car and a driver. Agra and Jaipur, hotels included
# speaker: gt_delhi_scam_suit_man
# voice: gt_delhi_depart_scam_office_delhi_scam_suit_man_004
It's a special price. If you pay just a deposit first, I'll hold a car right now
# speaker: narrator
The amount he showed was far beyond even the whole travel budget of the two of you.
# speaker: heroine
# reaction: heroine,surprised_big,sweat
# shake: window
# se: impact_thud
# voice: gt_delhi_depart_scam_004
This price!?
# speaker: narrator
# photo: gt_album_d125 # photo_caption: The fake tourist office, and a notebook in the same handwriting for three years # photo_with: gt_delhi_scam_suit_man
The man put a thick notebook on the desk. He said it held comments from people who had decided their trip here. When you opened it, it was full of Japanese.
// 道2の条件：rel spark 6 以上（2026-11-29 に決めた。デリーでデートを1〜2回、気持ちの通う選び方で過ごした二人が届く高さ）。
{ cond("rel spark >= 6"):
    -> sees_through
- else:
    -> taken_in
}

// 道2：彼女が見抜く（今の ask_the_caller・share_the_notebook と、筆跡の 005〜011。pay_deposit は道3へ移した）
= sees_through
* [“Let me talk directly to the person on that phone.” # option: ask_the_caller]
    # rel: trust +1
    # speaker: gt_delhi_scam_suit_man
    # voice: gt_delhi_depart_scam_delhi_scam_suit_man_006
    The station master is busy. I can't call twice. More important, please read these comments
    # speaker: narrator
    As if to change the subject, the man pushed the notebook toward her.
* [Pick up the notebook and show her, too # option: share_the_notebook]
    # rel: affection +1
    # speaker: narrator
    The two of you looked into the notebook together.
-
# speaker: narrator
They were very kind. This person can be trusted. I was satisfied.
# speaker: narrator
The names were Tanaka, Suzuki, Sato. The dates covered three years.
Her finger stopped on the page.
# speaker: heroine
# emotion: serious
# pause: 600
# voice: gt_delhi_depart_scam_005
...This is all the same person's writing
# speaker: heroine
# voice: gt_delhi_depart_scam_006
The stroke order of "to" has the same habit every time. And the ink is the same blue, even across three years. I don't think this is Japanese written by Japanese people
{
- cond("flag gt_delhi_scam_checked"):
    # speaker: heroine
    # voice: gt_delhi_depart_scam_007
    And the app said "On time" earlier. I think the old one is probably this man's story
- cond("flag gt_delhi_scam_doubted"):
    # speaker: heroine
    # voice: gt_delhi_depart_scam_008
    When he told us to look at the board, you hurried us so much. As if you'd be in trouble if we looked
}
# speaker: narrator
# se: book_close
She closed the notebook and set it beside the untouched chai, then stood up. She looked the suit man straight in the eye.
# speaker: heroine
# photo: gt_album_d126 # photo_caption: “No, thank you.” at the fake tourist office # photo_with: gt_delhi_scam_suit_man
# size: large
# voice: gt_delhi_depart_scam_009
No, thank you.
# speaker: narrator
She spoke in clear English. Then, so that you could hear, she said it again in Japanese.
# speaker: heroine
# voice: gt_delhi_depart_scam_010
No, thank you. We'll check it ourselves
# speaker: gt_delhi_scam_suit_man
# voice: gt_delhi_depart_scam_delhi_scam_suit_man_007
You'll miss your train. Don't cry about it later
# speaker: heroine
# voice: gt_delhi_depart_scam_011
Then we'll check ourselves, and miss it
-> gt_delhi_depart_scam_back_at_station ->
-> gt_delhi_depart_scam_on_platform ->
{ cond("flag gt_delhi_said_bas"):
    # speaker: narrator
    At the stall in Chandni Chowk, she had managed to say "enough" herself.
    # speaker: heroine
    # reaction: heroine,exasperated,sigh
    # voice: gt_delhi_depart_scam_016
    Saying "no, thank you" was much harder than "bus" for golgappa
}
* [“Good eye.” # option: well_spotted]
    # rel: trust +1
    # speaker: heroine
    # emotion: smile
    # voice: gt_delhi_depart_scam_017
    I like looking at writing. Handwritten signs, menus. Something I like turned out to be useful
* [“I should have stopped it sooner.” # option: should_have_stopped]
    # rel: affection +1
    -> gt_delhi_depart_scam_reply_stop ->
* [“From now on, let's believe strangers and the board half and half.” # option: half_and_half]
    # rel: spark +1
    -> gt_delhi_depart_scam_reply_half ->
- -> END

// 道3：見抜けない（手付金を払う／払えない）
= taken_in
# speaker: narrator
They were very kind. This person can be trusted. I was satisfied.
# speaker: narrator
The names were Tanaka, Suzuki, Sato. The dates covered three years.
# speaker: heroine
# emotion: worried
# voice: gt_delhi_depart_scam_office_001
...Wait. I want to think a little
# speaker: gt_delhi_scam_suit_man
# voice: gt_delhi_depart_scam_office_delhi_scam_suit_man_001
Then just the deposit. I promise you time to think
{ cond("money >= 500"):
    -> deposit
- else:
    -> short_of_money
}

= deposit
* [Pay only the deposit and get time to think # option: pay_deposit]
    # money: -500
    # set: gt_delhi_scam_paid
    # speaker: narrator
    The man counted the notes and put them in a drawer, looking satisfied.
    # speaker: gt_delhi_scam_suit_man
    # voice: gt_delhi_depart_scam_delhi_scam_suit_man_005
    I'll prepare the contract
-
# speaker: narrator
When the man disappeared into the back room, she said quietly:
# speaker: heroine
# emotion: serious
# voice: gt_delhi_depart_scam_office_002
Let's go outside for a bit. I want to see the station board with my own eyes
# speaker: narrator
Saying you would be right back, the two of you left the office.
-> back_to_station

= short_of_money
# speaker: narrator
# term: gt_term_rupee
The deposit was five hundred rupees, he said. You opened your wallet, but even together the two of you didn't have enough.
# speaker: gt_delhi_scam_suit_man
# voice: gt_delhi_depart_scam_office_delhi_scam_suit_man_002
...Then please come back after you have the money
# speaker: narrator
The man's smile disappeared before your wallet even closed. You were pushed out of the office.
# speaker: heroine
# emotion: serious
# voice: gt_delhi_depart_scam_office_003
...Let's go see the station board ourselves. To see if that man's story is true
-> back_to_station

= back_to_station
-> gt_delhi_depart_scam_back_at_station ->
# speaker: heroine
# reaction: heroine,surprised_big,interrobang
# voice: gt_delhi_depart_scam_office_004
On time...! Then the cancellation, and the station master's call...
{ cond("flag gt_delhi_scam_paid"):
    # speaker: narrator
    At least you wanted the deposit back. The two of you crossed the road again and went up those stairs once more.
    # background: gt_bg_delhi_scam_office
    # ambience: stop
    # speaker: narrator
    When you asked for the deposit back, the man's smile vanished.
    # speaker: gt_delhi_scam_suit_man
    # voice: gt_delhi_depart_scam_delhi_scam_suit_man_008
    No refunds. It's the rule of the contract
    # speaker: narrator
    # photo: gt_album_d127 # photo_caption: A locked drawer # photo_with: gt_delhi_scam_suit_man
    Across the desk, the drawer was already locked.
    # speaker: heroine
    # emotion: serious
    # voice: gt_delhi_depart_scam_012
    ...Let's go. The train matters more than getting it back. I don't want to lose even more by fighting here
    # background: gt_bg_delhi_station_front
    # ambience: gt_amb_street_traffic
    # speaker: narrator
    You went down the stairs and ran to the station.
- else:
    # speaker: heroine
    # reaction: heroine,exasperated,sweat
    # voice: gt_delhi_depart_scam_office_005
    We couldn't pay, so nothing was taken. Maybe this is the first time I've been glad my wallet was light
}
-> gt_delhi_depart_scam_on_platform ->
{ cond("flag gt_delhi_scam_paid"):
    # speaker: heroine
    # voice: gt_delhi_depart_scam_office_007
    The deposit was an expensive lesson. ...No, it still hurts
    # speaker: heroine
    # voice: gt_delhi_depart_scam_office_008
    But it's not one person's fault that we paid. We went to that room together
}
* [Hand her a bottle of water, and say nothing # option: hand_water]
    # rel: trust +1
    # speaker: heroine
    # emotion: smile
    # voice: gt_delhi_depart_scam_office_006
    ...Thanks for staying quiet. At the next station, I'll look at the board first
* [“I should have stopped it sooner.” # option: blame_myself]
    # rel: affection +1
    -> gt_delhi_depart_scam_reply_stop ->
* [“From now on, let's believe strangers and the board half and half.” # option: half_and_half_next]
    # rel: spark +1
    -> gt_delhi_depart_scam_reply_half ->
- -> END

// 手伝いの knot（頭の札なし）。案内所の場面の道2と道3の両方から呼ぶ（声の ID のある行を1か所に置くため）。駅前に戻り、荷運びの男に会う。
=== gt_delhi_depart_scam_back_at_station ===
# background: gt_bg_delhi_station_front
# ambience: gt_amb_street_traffic
# speaker: narrator
# photo: gt_album_d128 # photo_caption: A porter in a red shirt shakes his head # photo_with: gt_delhi_porter
You ran down the stairs and across the road. At the station entrance, a porter in a red shirt looked at the alley you had come from and shook his head.
# speaker: gt_delhi_porter
# voice: gt_delhi_depart_scam_delhi_porter_001
That room above the alley, right? Every day. ...The tourist counter is on the second floor of the station. Open today, too. For the train, look at that
# speaker: narrator
On the electronic board the man pointed at with his chin, the train to Agra was shown. On time. The platform number was properly displayed, too.
->->

// 手伝いの knot。ホームの検札係と、ベンチの彼女。地の文を一つ直した（「黒い上着の検札係」→「黒い上着を羽織った検札係」。声なし）。
=== gt_delhi_depart_scam_on_platform ===
# background: gt_bg_delhi_station
# ambience: gt_amb_railway_station
# speaker: narrator
Just to be sure, you showed your ticket to a ticket checker on the platform, in a black jacket. He glanced at the screen and only nodded.
# speaker: gt_delhi_ticket_checker
# voice: gt_delhi_depart_scam_delhi_ticket_checker_001
People run here every day after being told it's cancelled. ...The ones who make it are lucky
# speaker: narrator
# leave: gt_delhi_ticket_checker
# photo: gt_album_d129 # photo_caption: On a platform bench, hands trembling a little
When you sat down on a bench on the platform, she let out a big breath. Her hands were shaking a little.
# speaker: heroine
# voice: gt_delhi_depart_scam_on_platform_001
Everything that seemed kind was an act. The name tag, the vest, the voice on the phone
# speaker: heroine
# voice: gt_delhi_depart_scam_on_platform_002
...I'm so mad. I was the one who said we should follow him first
# speaker: heroine
# emotion: serious
# voice: gt_delhi_depart_scam_on_platform_003
But the porter who told us, and the ticket checker, were real
# speaker: heroine
# voice: gt_delhi_depart_scam_on_platform_004
The guesthouse owner, and Roohi, too
# speaker: heroine
# voice: gt_delhi_depart_scam_on_platform_005
...Doubting is tiring, but I don't want to become someone who doubts everything
->->

// 手伝いの knot。案内所の場面の終わりの返事「もっと早く止めればよかった」（道2・道3）。
=== gt_delhi_depart_scam_reply_stop ===
# speaker: heroine
# voice: gt_delhi_depart_scam_018
No. Don't carry it all alone. I couldn't stop it either. Next time, let's look at the board first, together
->->

// 手伝いの knot。案内所の場面の終わりの返事「半分ずつ信じよう」（道2・道3）。
=== gt_delhi_depart_scam_reply_half ===
# speaker: heroine
# reaction: heroine,teasing,music
# voice: gt_delhi_depart_scam_019
Half and half, good. I don't like doubting everything, or believing everything
->->

// 【4】都市の出発：ホーム（荷運び・ルーヒーの作文の結果・スレーシュからの知らせ）
=== gt_delhi_depart_station ===
# scene: talk
# at: depart delhi
# priority: -1
# background: gt_bg_delhi_station
# bgm: gt_vadodora_chill_mix
# ambience: gt_amb_railway_station
# speaker: narrator
The platform was full of people waiting to leave.
# speaker: narrator
Porters in red shirts with brass armbands slipped through the crowd, three suitcases stacked on each head.
# local_word: gt_delhi_word_sahayak
# term: gt_term_sahayak
They used to be called "coolies." Now their name is "sahayak"—people who help.
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
# voice: gt_delhi_depart_station_001
# photo: gt_album_d130 # photo_caption: Three suitcases on one head
Look, three on the head! And running. How is their neck okay?
{ cond("seen gt_delhi_hotel_homework"):
    -> roohi_news
- else:
    -> messages
}

= roohi_news
# speaker: narrator
A message arrived on your phone from the guesthouse owner, who had driven you to the station.
# speaker: narrator
He said Roohi had asked him. The girl who had spread her English homework at the desk.
{ cond("flag gt_delhi_roohi_metro_essay"):
    # speaker: gt_delhi_hotel_owner
    # phone: received
    The teacher read the composition out loud to the class. The score was so-so. But she was thrilled. The girls in the women's car clapped for her
    # speaker: heroine
    # reaction: heroine,happy,sparkle
    # voice: gt_delhi_depart_station_002
    # photo: gt_album_d131 # photo_caption: A message from the guesthouse owner
    I'm so glad! A so-so score, and she's thrilled. I think that's the best result
- else:
    # speaker: gt_delhi_hotel_owner
    # phone: received
    The India Gate one got full marks. ...And at home, she wrote another one. About the women's car. She says she won't show anyone. Not even her parents
    # speaker: heroine
    # emotion: smile
    # voice: gt_delhi_depart_station_003
    # photo: gt_album_d131 # photo_caption: A message from the guesthouse owner
    So she wrote it. Heh, I'm glad
}
# speaker: narrator
The message had a P.S.
# speaker: gt_delhi_hotel_owner
# phone: received
P.S. Even if someone at the station says the train is cancelled, don't believe it. Every year, one of our guests falls for it
// （案内所の場面を見た道2・道3は今の行。駅前の推理クイズで見抜いた道1は、新しい行）
{ cond("seen gt_delhi_depart_scam_office"):
    # speaker: heroine
    # reaction: heroine,exasperated,sweat
    # voice: gt_delhi_depart_station_004
    ...One hour too late
- else:
    # speaker: heroine
    # emotion: teasing
    # voice: gt_delhi_depart_station_008
    I'll reply. "This year's guests stopped just before falling for it."
}
-> messages

= messages
{
- cond("flag gt_delhi_suresh_encouraged"):
    # speaker: narrator
    # se: phone_vibrate
    Your phone buzzed. In the Lodhi Garden Laughing Club's group, one long message came through.
    # speaker: narrator
    The sender was that person who had hidden his face behind a newspaper.
    # speaker: narrator
    Whether to tell his family that he goes to the Laughing Club with Mina. He had said he would tell them the result in this group.
    # speaker: gt_suresh
    # phone: received
    I told them myself. At dinner. No one laughed. The first to clap was Mehr
    # speaker: gt_suresh
    # phone: received
    And Mehr says she has something to tell, too. Tonight a young man named Kabir is coming to dinner. ...I'll pretend I knew nothing
    # speaker: narrator
    Kabir. The classmate Mehr had been secretly meeting at Humayun's Tomb.
    # speaker: heroine
    # reaction: heroine,happy,heart
    # voice: gt_delhi_depart_station_005
    # photo: gt_album_d132 # photo_caption: News of telling the family
    They both said it in their own words. Maybe Mehr could say it because her uncle said it first?
- cond("flag gt_delhi_suresh_kept_secret"):
    # speaker: narrator
    A photo came through in the Laughing Club group. A group photo from Lodhi Garden.
    # speaker: narrator
    Only one person at the end had a big rose picture pasted over his face.
    # speaker: narrator
    That person had added just one line.
    # speaker: gt_suresh
    # phone: received
    Nobody is in this photo
    # speaker: heroine
    # reaction: heroine,teasing_big,music
    # voice: gt_delhi_depart_station_006
    # photo: gt_album_d132 # photo_caption: A group photo with a rose picture pasted on a face
    Heh. His face is hidden, but you know right away who it is
}
# background: gt_bg_delhi_train_window
# speaker: narrator
# se: old_bell
# photo: gt_album_d133 # photo_caption: The departure bell, red shirts drifting past
The departure bell rang. Outside the window, red shirts drifted past, one after another.
# speaker: heroine
# voice: gt_delhi_depart_station_007
At first I thought Delhi was a pushy city. While being pushed, I feel like I learned to push back a little
-> END
