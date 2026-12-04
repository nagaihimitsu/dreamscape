INCLUDE modules.ink
-> DONE

// レッド・フォートの場所のファイル（2026-11-10 に新しい書き方へ形を移した）。
// バトル（対決）と都市フィナーレは、このファイルの最後の knot。

::: landmark delhi_red_fort
name: Red Fort
description: In the old shopping street inside the gate, you are bombarded with English questions by junior high school students on a field trip.
image_asset: gt_img_delhi_red_fort
battle: gt_delhi_main_red_fort_battle
observation: false
clues:
:::

::: episode gt_delhi_main_red_fort
kind: episode
landmark: delhi_red_fort
battle: gt_delhi_main_red_fort_battle
title: Questions in English
description: At the Red Fort, a school trip class fires English questions at you.
clear_title: The Thirty-Ninth Listener
clear_description: A boy who had not spoken for a year told a story about the last emperor. His teacher said he would be quiet again tomorrow. Still, he had listened.
:::

::: person gt_delhi_red_fort_guide
name: Guide staff
character: gt_delhi_red_fort_guide
:::

// 観光案内。
=== gt_delhi_red_fort_guide ===
# scene: guide
# background: gt_bg_delhi_red_fort
# speaker: narrator
# photo: gt_album_d006 # photo_caption: Separate lines for men and women at Lahori Gate
The closer you got, the more the red walls cut into the sky.
# speaker: narrator
In front of Lahori Gate, there were two lines for the bag check: one for men, one for women.
# speaker: narrator
{heroine_name} joined the women's line, turned around, and gave you a small wave.
# speaker: heroine
# reaction: heroine,smile,music
# voice: gt_delhi_red_fort_guide_001
See you on the other side. ...It feels like crossing a border.
# speaker: narrator
At the front, a woman in uniform had {heroine_name} open her bag, glanced at the guidebook inside, and closed it.
# speaker: narrator
A scrap of cardboard tucked inside fluttered to the ground.
# speaker: heroine
# reaction: heroine,surprised,sweat
# voice: gt_delhi_red_fort_guide_002
Oh, Kamla's secret code! Sorry, that's really important!
# speaker: narrator
# item_out: gt_delhi_kamla_memo 1
# photo: gt_album_d007 # photo_caption: The guard picks up the fallen code
The guard picked it up first, read the Hindi on the first line, said only "After dark, hm?" and smiled a little.
# speaker: narrator
The next bag was already on the table.
# speaker: narrator
# item_out: gt_delhi_kamla_memo 1
{heroine_name} traced the first line of the scrap with her finger. Right now, it was still bright daytime.
# speaker: heroine
# voice: gt_delhi_red_fort_guide_003
"After dark"... what does that mean? A pretty sunset? The way Kamla wrote it, I think it's something more.
# speaker: narrator
Through the gate, the noise outside felt much farther away.
# speaker: narrator
An old covered market ran straight ahead into the fort.
# speaker: narrator
Small shops on both sides were packed with bangles and embroidered goods.
# speaker: heroine
# reaction: heroine,happy,sparkle
# voice: gt_delhi_red_fort_guide_004
A shopping street inside a fort? This is my first fort that starts with shopping.
# speaker: narrator
# photo: gt_album_d008 # photo_caption: A market inside the fort: "Just looking"
In front of the bangle shelves, her steps slowed all by themselves. From far away, a noise like a big children's choir was coming closer.
# speaker: heroine
# voice: gt_delhi_red_fort_guide_005
...Just looking. I'm just looking. I haven't bought anything yet.
-> END

::: battle gt_delhi_main_red_fort_battle
title: Questions in English
description: At the shopping street by the Red Fort, thirty-eight middle school students on a field trip fire English questions at you. One boy does not open his notebook.
landmark: delhi_red_fort
enemy_name: Ms. Nidhi
enemy_title: Teacher guarding the bus an hour from now
enemy_description: The teacher in charge of a school trip. She carries thirty-eight students, English homework and the time of the bus home. She is used to saying sorry, but she also counts the student who has not spoken for a year.
quiz: gt_delhi_main_red_fort_quiz
background: gt_bg_delhi_red_fort
portrait: abstract
:::

// ───── バトル（本筋）。1本の流れ（「::: quiz」の欄でクイズ）。
=== gt_delhi_main_red_fort_battle ===
# scene: battle
# background: gt_bg_delhi_red_fort
# speaker: narrator
Chhatta Chowk, an old covered market just inside the gate.
# speaker: narrator
Just as {heroine_name} reached for the bangle shelf, a wave of navy sweaters rushed in.
# speaker: narrator
Children about twelve or thirteen. Nearly forty of them. Every one had a notebook open, and every one said at the same time:
# speaker: gt_delhi_red_fort_children
# voice: gt_delhi_main_red_fort_battle_delhi_red_fort_children_001
# photo: gt_album_d009 # photo_caption: A wave of navy sweaters, “Interview, please!”
Interview, please!
# speaker: heroine
# reaction: heroine,surprised_big,interrobang
# voice: gt_delhi_main_red_fort_001
What, what, me? Wait, forty of you?
# speaker: enemy
# reaction: enemy,sigh
# cutin: name
# voice: gt_delhi_main_red_fort_battle_nidhi_001
Thirty-eight. Two are in the toilet. ...Sorry, I'm Nidhi, their teacher
# speaker: narrator
A woman with her shawl pulled back onto her shoulder bowed, a whistle hanging from her neck. She bowed fast. She was used to saying sorry.
# speaker: enemy
# term: gt_term_indian_english
# voice: gt_delhi_main_red_fort_battle_nidhi_013
It's an English homework. "Ask a foreign tourist about heritage."
# speaker: enemy
# voice: gt_delhi_main_red_fort_battle_nidhi_014
The bus leaves in an hour. A Korean group just ran away from us
# speaker: heroine
# emotion: worried
# voice: gt_delhi_main_red_fort_002
I can kind of understand why they ran...
# speaker: enemy
# voice: gt_delhi_main_red_fort_battle_nidhi_003
I understand. I want to run away every day, too. But if I send these kids home empty-handed, the ride back is hell
# speaker: narrator
Behind the teacher, the children pushed and shoved. A small war had already started over who would ask first.
# speaker: heroine
# emotion: serious
# voice: gt_delhi_main_red_fort_003
...All right. But one at a time, in order. If you promise not to push
# speaker: enemy
# reaction: enemy,exclamation
# voice: gt_delhi_main_red_fort_battle_nidhi_004
Did you hear that? One line! Anyone who breaks the promise sings on the bus
# speaker: narrator
# photo: gt_album_d010 # photo_caption: A line made in a second because nobody wants to sing # photo_with: gt_nidhi gt_anjali gt_faiz
A line formed in a second. They must really hate singing. At the front was a girl with braids. Her notebook was neat, and her questions even had numbers.
# speaker: gt_anjali
# cutin: name
# voice: gt_delhi_main_red_fort_battle_anjali_001
I'm Anjali, the class representative. We'll ask in number order
# speaker: narrator
At the very end of the line, one boy kept his notebook closed. He only looked at the back of the child in front.
# speaker: narrator
# term: gt_term_diwan_i_khas
Anjali puffed out her chest and pointed deep into the palace, to a white marble hall. She wanted to test how much a foreigner knew.

::: quiz gt_delhi_red_fort_paradise_line
difficulty: easy
question: A student points to the Hall of Private Audience. What famous words are cut into the stone inside?
answer: The world is a bridge. Pass over it, but build no house on it.
answer: If there is a paradise on earth, it is this, it is this, it is this.
answer: Truth alone wins, and every visitor must remember it.
correct: 2
hint: It is the most beautiful hall, where the emperor met a few special guests. What words might people say when they see it?
right: Above the inner arches of the Diwan-i-Khas, a Persian couplet is carved: "If there is a paradise on earth, it is this, it is this, it is this."
wrong: The carved couplet is "If there is a paradise on earth, it is this." "The world is a bridge" is written on a gate at Fatehpur Sikri, near Agra. That is a different place.
:::

# background: gt_bg_delhi_red_fort
{ quiz_correct:
    # speaker: narrator
    Anjali's eyebrows dropped a little. She was a bit annoyed that the foreigner knew. Still, she quickly added:
    # speaker: gt_anjali
    # voice: gt_delhi_main_red_fort_battle_anjali_002
    # term: gt_term_amir_khusrau
    It was written by Amir Khusrau!
- else:
    # speaker: narrator
    Anjali proudly read out the right answer.
    # speaker: gt_anjali
    # voice: gt_delhi_main_red_fort_battle_anjali_003
    # term: gt_term_amir_khusrau
    If there is a paradise on earth, it is here! It was written by Amir Khusrau!
}
# speaker: narrator
At the end of the line, the boy with the closed notebook said something. His voice was so small that only the child next to him heard it.
# speaker: narrator
The child next to him said it loudly for him.
# speaker: gt_delhi_red_fort_classmate
# voice: gt_delhi_main_red_fort_battle_delhi_red_fort_classmate_001
Faiz says, "Nobody knows who wrote it!"
# speaker: narrator
Anjali turned and glared. The boy pulled his head in and said nothing more. Some of the children laughed.
# speaker: heroine
# emotion: worried
# voice: gt_delhi_main_red_fort_004
Teacher. That boy...
# speaker: enemy
# voice: gt_delhi_main_red_fort_battle_nidhi_005
Faiz. He doesn't speak. Not once in class since last spring
# speaker: narrator
The teacher said it while looking at her watch. It was not cold. It was the speed of someone who had given this same explanation many times.
# speaker: enemy
# voice: gt_delhi_main_red_fort_battle_nidhi_006
Next! Sonu!
# speaker: narrator
The second boy stepped forward, still saluting. His salute was oddly serious, and the others laughed again.

::: quiz gt_delhi_red_fort_august_flag
difficulty: easy
question: A boy salutes and asks a question. What happens at the Red Fort every Independence Day?
answer: The Prime Minister puts up the national flag and talks to the country from its walls.
answer: The President opens the old royal treasure room to everyone for one day.
answer: Every school in Delhi has its last exams inside the fort.
correct: 1
hint: In 1947, what did the first prime minister of the new nation do on these walls? People still do it today.
right: Since Prime Minister Nehru raised the flag on the walls in 1947, the prime minister gives the Independence Day speech from the Red Fort.
wrong: Every Independence Day, the prime minister raises the flag on the Red Fort's walls and speaks to the nation. This custom began with Prime Minister Nehru in 1947.
:::

# background: gt_bg_delhi_red_fort
{ quiz_correct:
    # speaker: gt_sonu
    # cutin: name
    # voice: gt_delhi_main_red_fort_battle_sonu_001
    Correct!
    # speaker: narrator
    Sonu shouted that, then started to copy a speech toward the fort wall.
    # speaker: narrator
    His swinging hand hit a shelf at the souvenir shop by the passage.
    # speaker: narrator
    # se: shop_bells
    # photo: gt_album_d011 # photo_caption: Sonu's speech, the bells all ringing # photo_with: gt_sonu
    The hanging bells all rang at once.
- else:
    # speaker: gt_sonu
    # cutin: name
    # voice: gt_delhi_main_red_fort_battle_sonu_002
    Buzz!
    # speaker: narrator
    Sonu said that, then started to act like the prime minister raising the flag on the wall.
    # speaker: narrator
    His swinging hand hit a shelf at the souvenir shop by the passage.
    # speaker: narrator
    # se: shop_bells
    # photo: gt_album_d011 # photo_caption: Sonu's speech, the bells all ringing # photo_with: gt_sonu
    The hanging bells all rang at once.
}
# speaker: enemy
# reaction: enemy,anger
# voice: gt_delhi_main_red_fort_battle_nidhi_007
# term: gt_term_independence_day
Sonu! I'll send the bill for the bells to your father! ...All right, that's it. To the bus
# speaker: narrator
The line broke up and began to walk. The last boy walked too, holding his notebook. He never opened it.
# speaker: heroine
# emotion: serious
# voice: gt_delhi_main_red_fort_005
Please wait. There's a child who hasn't asked yet
# speaker: enemy
# voice: gt_delhi_main_red_fort_battle_nidhi_008
I have thirty-eight children and one hour. I don't have time to wait for a child who doesn't speak
# speaker: heroine
# voice: gt_delhi_main_red_fort_006
Then I'll use my time. Just one minute. ...I won't push. I'll only wait
# speaker: narrator
The teacher opened her mouth and closed it. She looked at her watch, then at {heroine_name} again.
# speaker: enemy
# reaction: enemy,sigh
# voice: gt_delhi_main_red_fort_battle_nidhi_009
...One minute. The children may hold that minute against you later
# speaker: narrator
# quiet: scene
{heroine_name} crouched in front of the boy. Their eyes were level. She asked nothing. She just waited.
# speaker: narrator
# pause: 1000
# photo: gt_album_d012 # photo_caption: Crouching down, one minute of just waiting # photo_with: gt_faiz
Thirty seconds. Faiz opened his notebook, wrote one line, and turned it toward you. Then he read it aloud in a rough voice.
# speaker: gt_faiz
# cutin: name
# voice: gt_delhi_main_red_fort_battle_faiz_001
What happened to the person who lived in this paradise, here?
# speaker: narrator
The noisy children went quiet, one by one.

::: quiz gt_delhi_red_fort_last_emperor_trial
difficulty: medium
question: A quiet student asks a question. What happened in 1858 to the man who lived in this palace?
answer: He moved to a new palace in Agra and never came back.
answer: He gave the palace to his friends, who were poets, and became a teacher.
answer: The last Mughal emperor had a trial in his own palace. The British judged him.
correct: 3
hint: After the great uprising of 1857, the master of this fort was put on trial as a prisoner in his own home.
right: In 1858, the last Mughal emperor, Bahadur Shah Zafar, was tried by the British in the Red Fort, his own home, and sent away to Burma. He is also known as a poet.
wrong: In January 1858, the last Mughal emperor, Bahadur Shah Zafar, was tried in the Red Fort, where he had lived. After the verdict, he was sent away to Burma.
:::

# background: gt_bg_delhi_red_fort
{ quiz_correct:
    # speaker: narrator
    For the first time, Faiz looked straight at you. And then he began to tell the rest himself.
    # speaker: gt_faiz
    # voice: gt_delhi_main_red_fort_battle_faiz_002
    The last emperor. He was a poet. He was put on trial in his own house, and sent far away
- else:
    # speaker: narrator
    Faiz shook his head a little and began to tell the answer himself.
    # speaker: gt_faiz
    # voice: gt_delhi_main_red_fort_battle_faiz_003
    The last emperor was put on trial in his own house. He was a poet. Then he was sent far away
}
# speaker: narrator
# term: gt_term_bahadur_shah_zafar
# photo: gt_album_d013 # photo_caption: The story thirty-eight children listened to in silence # photo_with: gt_faiz
His voice was small. But it did not break again.
# speaker: narrator
# em: prisoner
The story of the master of the hall called paradise, who became a prisoner in the same building.
# speaker: narrator
Thirty-eight children listened, and no one made fun.
# speaker: heroine
# reaction: heroine,surprised,sparkle
# voice: gt_delhi_main_red_fort_007
That was amazing. I think I'll remember that story all my life
{
- battle_score == 3:
    # speaker: narrator
    Anjali shouted from the line.
    # speaker: gt_anjali
    # voice: gt_delhi_main_red_fort_battle_anjali_004
    Foreigner, all answers right! No fair, come back next year! I'll ask harder ones!
- battle_score == 2:
    # speaker: narrator
    Anjali held up two fingers.
    # speaker: gt_anjali
    # voice: gt_delhi_main_red_fort_battle_anjali_005
    Two right. Pretty good, for a foreigner.
- else:
    # speaker: narrator
    Sonu thumped his chest.
    # speaker: gt_sonu
    # voice: gt_delhi_main_red_fort_battle_sonu_003
    It's okay! I'll teach you all of Indian history on the bus, so come with us!
}
# speaker: enemy
# voice: gt_delhi_main_red_fort_battle_nidhi_010
...That boy has never raised his hand in class since last year
# speaker: narrator
The teacher wrote something in her notebook, then looked up quickly. It wasn't the face of someone moved.
# speaker: enemy
# voice: gt_delhi_main_red_fort_battle_nidhi_011
But tomorrow he'll go quiet again. You won't be here tomorrow. The one next to him every day is me
# speaker: heroine
# emotion: serious
# voice: gt_delhi_main_red_fort_008
Yes. ...That's why I wanted you to see it. The moment he spoke today
# speaker: narrator
# se: whistle
The teacher didn't answer and blew her whistle. The line began to move. As she walked, she looked back once.
# speaker: enemy
# voice: gt_delhi_main_red_fort_battle_nidhi_012
# photo: gt_album_d014 # photo_caption: “The ones listening were thirty-nine” # photo_with: gt_nidhi gt_faiz
I said thirty-eight earlier. But the ones listening were thirty-nine
# speaker: narrator
# leave: enemy
At the end of the line heading to the bus, Faiz walked along hugging his notebook. The line he wrote stuck out from the edge of the closed notebook.
-> END

::: episode gt_delhi_finale
kind: city_finale
required_episodes: gt_delhi_main_red_fort gt_delhi_main_qutb_minar gt_delhi_main_humayun_tomb gt_delhi_main_jama_masjid
epilogue_story: gt_delhi_epilogue
battle: gt_delhi_finale_battle
title: The Street Where the Moon Fell
description: On the last day in Delhi, Kamla disappears. With a coded map as a clue, you search Old Delhi at night with her grandson Aman.
clear_title: A Reply After Sixty Years
clear_description: In the dark fort, Kamla answered her late husband. She scolded her grandson for bringing her, but he sat down beside her and listened to the rest of her story.
:::

::: battle gt_delhi_finale_battle
title: The Street Where the Moon Fell
description: On the last day in Delhi, Kamla disappears. With her grandson, who looks at you with suspicion, you read the coded map she left and search the old city at night.
scope: city_finale
city: delhi
enemy_name: Aman
enemy_title: The grandson who wants to take his grandmother home
enemy_description: Kamla's grandson. Between his grandmother's move and the preparations for his own wedding in a few days, he has taken on everyone's requests in the family. Only his grandmother, who asks for nothing, is a mystery to him.
quiz: gt_delhi_finale_quiz
background: gt_bg_delhi_red_fort
portrait: abstract
:::

// ───── 都市フィナーレ。1本の流れ（「::: quiz」の欄でクイズ）。
=== gt_delhi_finale_battle ===
# scene: battle
# background: gt_bg_delhi_red_fort
# ambience: gt_amb_street_traffic
# speaker: narrator
# leave: enemy
The Red Fort, after dark. You couldn't stop thinking about the first line of Kamla's list, and you were back in front of the Red Fort gate.
# speaker: narrator
# item_out: gt_delhi_kamla_memo 1
When you showed the note, the gate guard tilted his head.
# speaker: gt_delhi_red_fort_guide
# voice: gt_delhi_finale_battle_delhi_red_fort_guide_001
After dark? A daytime ticket is good only until sunset
# speaker: narrator
# photo: gt_album_d107 # photo_caption: The fort gate at sunset, “After dark?”
Wait for night, or come back? You looked at each other.
# speaker: narrator
# se: phone_ring
Then a call came from the guesthouse owner.
# speaker: gt_delhi_hotel_owner
# leave: gt_delhi_hotel_owner
# voice: gt_delhi_finale_battle_delhi_hotel_owner_001
Kamla's grandson next door is looking for you two
# background: gt_bg_delhi_hotel_alley
# ambience: amb_crowd_outdoor
# speaker: narrator
# bgm: gt_a_newcomer
You hurried back to the guesthouse. The alley was noisy. A truck stood half loaded.
# speaker: narrator
Neighbors had gathered. Every cardboard box said "JAIPUR."
# speaker: narrator
# photo: gt_album_d108 # photo_caption: Boxes marked “JAIPUR” and the shouting grandson # photo_with: gt_aman gt_delhi_hotel_owner
In the middle, a young man in a wrinkled shirt was shouting into a phone.
# speaker: narrator
Hindi and English swapped places with every sentence.
# speaker: narrator
The guesthouse owner pointed at you. The young man hung up and walked straight toward you.
# speaker: enemy
# cutin: name
# voice: gt_delhi_finale_battle_aman_001
I'm Aman. Kamla's grandson. You were the ones talking with my grandmother in the alley the other day, right?
# speaker: heroine
# reaction: heroine,surprised,question
# voice: gt_delhi_finale_001
Yes. ...Is something wrong with Kamla?
# speaker: enemy
# voice: gt_delhi_finale_battle_aman_002
She's been gone since morning. Her phone is on top of a box. And tomorrow at six in the morning, we leave for Jaipur
# speaker: narrator
Aman's eyes went to {heroine_name}'s bag. They were eyes with no room left to hide suspicion.
# speaker: enemy
# voice: gt_delhi_finale_battle_aman_003
What did you say to my grandmother? Did you promise to take her somewhere? She's not someone who follows tourists
# speaker: heroine
# item_out: gt_delhi_kamla_memo
# emotion: serious
# voice: gt_delhi_finale_002
Nothing. ...She only gave me this
# speaker: narrator
# item_out: gt_delhi_kamla_memo
Aman took the scrap, and the more he read his grandmother's handwriting, the more his face stiffened.
# speaker: enemy
# item_out: gt_delhi_kamla_memo
# voice: gt_delhi_finale_battle_aman_004
"The iron pillar, I can't hug it anymore, how annoying." "The shade of the third tree from the east gate."... It sounds like she's complaining to someone
# speaker: enemy
# voice: gt_delhi_finale_battle_aman_005
Lately my grandmother talks to my late grandfather. To an empty chair, saying "Prakash." This must be the same
# speaker: narrator
He began to look for the numbers of the police and the hospital. His fingers shook, and twice he pressed the wrong spot on the screen.
# speaker: heroine
# term: gt_term_auto_rickshaw
# voice: gt_delhi_finale_battle_001
Please wait. Kamla was very clear that day
# speaker: heroine
# voice: gt_delhi_finale_battle_002
She said she fights with auto-rickshaw drivers right away, so when she goes out she takes the metro's women's car
# speaker: enemy
# reaction: enemy,anger
# voice: gt_delhi_finale_battle_aman_006
A women's car? There's no such thing. ...See? What she says is strange after all
# speaker: narrator
Aman drove to work every day. It seemed he hadn't ridden the metro in years.

::: quiz gt_delhi_finale_ladies_coach
difficulty: easy
question: Aman thinks his grandmother is confused. She talked about a 'ladies' coach' on the Delhi Metro. Is she right?
answer: No. Delhi Metro trains do not have any special coaches.
answer: Yes. The first coach, at the front of the train, is only for women.
answer: Only on Sundays. Then one coach is for grandparents.
correct: 2
hint: On the platforms of the Delhi Metro, there is a sign at the front boarding spot.
right: On the Delhi Metro, the first coach in the direction of travel is for women only. Kamla was right. She was a woman who could use the metro on her own.
wrong: Delhi Metro trains have a women's coach, and it is the first coach in the direction of travel. Kamla was not confused. She was telling the truth.
:::

# background: gt_bg_delhi_hotel_alley
{ quiz_correct:
    # speaker: narrator
    Aman checked on his phone in silence, then stared at the screen without moving.
    # speaker: enemy
    # voice: gt_delhi_finale_battle_aman_007
    ...The front car. It's true. I didn't know. My grandmother can ride the metro by herself
- else:
    # speaker: narrator
    The guesthouse owner's daughter leaned out of a window.
    # speaker: gt_roohi
    # unnamed
    # voice: gt_delhi_finale_battle_roohi_001
    Brother Aman, there is a women's car. The front one
    # speaker: enemy
    # voice: gt_delhi_finale_battle_aman_008
    ...I didn't know. My grandmother can ride the metro by herself
}
# speaker: narrator
# term: gt_term_ladies_coach
His finger, which had been about to press the hospital's number, stopped. Aman slowly put the phone back in his pocket.
# speaker: heroine
# voice: gt_delhi_finale_004
If she can ride the metro, she can go anywhere. ...And in this list, only the last line has no place name
# speaker: narrator
# item_out: gt_delhi_kamla_memo 5
The fifth line. Only there, Kamla's writing was big.
# speaker: enemy
# item_out: gt_delhi_kamla_memo 5
# voice: gt_delhi_finale_battle_aman_009
There's no pond on any street in Old Delhi. ...She's talking about the old days again
# speaker: heroine
# emotion: serious
# voice: gt_delhi_finale_005
If it's about the old days, I think we should read it with an old map

::: quiz gt_delhi_finale_moonlight_square
difficulty: medium
question: Her note says, 'Where the moon fell into the water, my last shopping.' Which place in Old Delhi is the best answer?
answer: Chandni Chowk. Its name comes from the moon in a pool there.
answer: A market by the river. It opens only on nights with a full moon.
answer: The Lotus Temple. Its pools have the shape of a moon.
correct: 1
hint: The name of the great street in the old city means "Moonlight Square." Long ago, there were pools and water channels there.
right: Chandni Chowk means "Moonlight Square." It is explained that the name comes from the moon reflected in a large pool that used to be there.
wrong: Chandni Chowk is "Moonlight Square." The name comes from the moon reflected in an old pool. The street is said to have been built by Shah Jahan's daughter Jahanara.
:::

# background: gt_bg_delhi_hotel_alley
{ quiz_correct:
    # speaker: heroine
    # local_word: gt_delhi_word_chandni
    # em: moonlight
    # voice: gt_delhi_finale_006
    Chandni Chowk. The square of moonlight. Because the moon was reflected in the old pond
    # speaker: enemy
    # voice: gt_delhi_finale_battle_aman_010
    ...Where the moon fell into the water. In my grandmother's map, the pond is still there
- else:
    # speaker: enemy
    # local_word: gt_delhi_word_chandni
    # em: moonlight
    # voice: gt_delhi_finale_battle_aman_011
    ...Chandni Chowk. The square of moonlight. And there hasn't been a pond for ages
}
# speaker: narrator
# se: gt_auto_rickshaw_horn
The sun had gone down. At the mouth of the alley, Aman stopped an auto-rickshaw.
# speaker: gt_delhi_auto_driver
# voice: gt_delhi_finale_battle_delhi_auto_driver_001
The meter is broken.
# speaker: narrator
In Delhi, an auto's fare is set by the meter.
# speaker: narrator
"It's broken" seems to be the standard line when a driver wants to carry you at a price he picks himself.
# speaker: narrator
The driver named a very high price.
# speaker: narrator
Aman asked back at once.
# speaker: enemy
# voice: gt_delhi_finale_battle_aman_012
When did it break? This morning? Just now?
# speaker: narrator
# emotion: smile
# photo: gt_album_d109 # photo_caption: The meter is broken, half price in thirty seconds # photo_with: gt_aman gt_delhi_auto_driver
In thirty seconds, the price was half. {heroine_name} laughed a little. The way he said it was just like Kamla in the alley.
# background: gt_bg_delhi_chandni_chowk_night
# tint: off
# ambience: gt_amb_bazaar
# speaker: narrator
# term: gt_term_paratha
# term: gt_term_cycle_rickshaw
Chandni Chowk at night had even more people than by day. The smell of fresh parathas.
# speaker: narrator
Bells of cycle rickshaws. There must be a hundred old women in shawls.
# speaker: narrator
# photo: gt_album_d110 # photo_caption: Showing a photo around Chandni Chowk at night # photo_with: gt_aman gt_delhi_sweet_shopkeeper
Aman went around showing his grandmother's photo. At the third sweet shop, the owner clapped his hands.
# speaker: gt_delhi_sweet_shopkeeper
# term: gt_term_jalebi
# term: gt_term_bargaining
# voice: gt_delhi_finale_battle_delhi_sweet_shopkeeper_002
Oh, that old woman. She bargained three times for a hundred grams of jalebi. Then she asked me
# speaker: gt_delhi_sweet_shopkeeper
# voice: gt_delhi_finale_battle_delhi_sweet_shopkeeper_003
Where is the cheapest place to buy a year's worth of spices?
# speaker: enemy
# voice: gt_delhi_finale_battle_aman_013
A year's worth...? There are shops in Jaipur, too

::: quiz gt_delhi_finale_spice_market
difficulty: medium
question: A sweet seller says she asked where to buy spices for a whole year. Where would she most likely go?
answer: To the duty-free shop at Delhi airport.
answer: To the market with a roof inside the Red Fort. It sells only spices.
answer: To Khari Baoli. It is called Asia's biggest market for buying spices in large amounts.
correct: 3
hint: Go to the western end of Chandni Chowk, and you will find a street where the air alone makes you sneeze.
right: Khari Baoli, west of Chandni Chowk, is described as Asia's largest wholesale spice market. If you want a whole year of spices, this is the place.
wrong: She was going to Khari Baoli. This street, at the western end of Chandni Chowk, is described as Asia's largest wholesale spice market.
:::

# background: gt_bg_delhi_chandni_chowk_night
{ quiz_correct:
    # speaker: heroine
    # voice: gt_delhi_finale_007
    Khari Baoli. A spice market at the west end of the street
- else:
    # speaker: enemy
    # voice: gt_delhi_finale_battle_aman_014
    Khari Baoli. The spice wholesale street at the west end. ...My grandmother took me there when I was a child
}
# speaker: narrator
# term: gt_term_khari_baoli
# photo: gt_album_d111 # photo_caption: Sneezing together in the spice market # photo_with: gt_aman gt_delhi_spice_trader
As you walked west, the air got spicier. Mountains of chili sacks. All three of you could not stop sneezing.
# speaker: narrator
An older wholesaler narrowed his eyes and remembered.
# speaker: gt_delhi_spice_trader
# voice: gt_delhi_finale_battle_delhi_spice_trader_001
# term: gt_term_garam_masala
She came. A year's worth of garam masala. She said the one in Jaipur is too sweet
# speaker: gt_delhi_spice_trader
# voice: gt_delhi_finale_battle_delhi_spice_trader_002
And she asked what time the lights at the fort start. She left thirty minutes ago
# speaker: narrator
Aman put his hand on a sack of spices and breathed out deeply.
# speaker: enemy
# voice: gt_delhi_finale_battle_aman_026
My grandmother never asks anyone for anything
# speaker: enemy
# voice: gt_delhi_finale_battle_aman_027
For my wedding, everyone in the family asks me for something
# speaker: enemy
# voice: gt_delhi_finale_battle_aman_028
Only my grandmother says nothing. So I don't know what she is thinking
# speaker: heroine
# voice: gt_delhi_finale_008
I don't think Kamla is lost. She's just going to the places she wants to go, one by one
# speaker: enemy
# reaction: enemy,anger
# voice: gt_delhi_finale_battle_aman_016
A woman almost eighty, alone in Old Delhi at night. If something happens, can you take responsibility?
# speaker: heroine
# emotion: serious
# voice: gt_delhi_finale_009
...I can't. That's why we're looking for her together
# speaker: narrator
Aman started to answer back, then stopped. Instead, he looked toward the fort.
# speaker: enemy
# voice: gt_delhi_finale_battle_aman_017
But the fort is closed. You can't go in after dark
# speaker: narrator
# item_out: gt_delhi_kamla_memo 1
{heroine_name} opened the list. The first line. The note next to "The Red Fort" had bothered her since the first day.

::: quiz gt_delhi_finale_evening_show
difficulty: medium
question: Day visitors must leave the fort when the sun goes down. How could someone still be inside at seven in the evening?
answer: The guards let old visitors stay after dark.
answer: There is a sound-and-light show inside the fort in the evening.
answer: A night market opens in the Hall of Public Audience.
correct: 2
hint: The first line of the note said, "After dark."
right: In the evening, the Red Fort holds a walking sound-and-light show through the fort. The present show began in 2023, and the Diwan-i-Am and the Diwan-i-Khas are among its places.
wrong: After sunset, the fort holds a sound-and-light show. The present show began in 2023, and visitors walk through several places inside the fort.
:::

# background: gt_bg_delhi_chandni_chowk_night
{ quiz_correct:
    # speaker: heroine
    # voice: gt_delhi_finale_010
    The light and sound show. You walk through the fort and watch. After dark, it says
- else:
    # speaker: enemy
    # voice: gt_delhi_finale_battle_aman_018
    A light and sound show. Walking around inside the fort... So that's what "after dark" means
}
# background: gt_bg_delhi_red_fort_night
# ambience: gt_amb_street_traffic
# speaker: narrator
The three of you hurried to the fort. The daytime visit was long over. At Lahori Gate, Aman bought three tickets for the next show.
# speaker: narrator
# se: switch_clunk
# photo: gt_album_d112 # photo_caption: Light running across the dark walls # photo_with: gt_aman
# term: gt_term_light_sound_show
Inside, light ran across the dark walls. It was the "lights of the fort" the wholesaler had mentioned.
# speaker: narrator
There was no narrator in sight. From somewhere, a recorded voice began to tell the story of the emperors of this fort.
# speaker: narrator
Walking along with the line of visitors, Aman shook his head.
# speaker: enemy
# voice: gt_delhi_finale_battle_aman_019
My grandfather was a stiff man. His marriage was arranged by his parents, and he didn't watch movies. He would never have brought my grandmother to something like this
# speaker: heroine
# voice: gt_delhi_finale_011
But the first line of the list is here
# speaker: enemy
# voice: gt_delhi_finale_battle_aman_020
They married sixty years ago. There can't have been a light show. Her memories must be mixed up somewhere
# speaker: narrator
The light picked out the white arches of the Diwan-i-Khas. It was the hall of "paradise" that the school children had pointed at. Deep inside, no one was visible yet.

::: quiz gt_delhi_finale_first_show
difficulty: hard
question: Aman says there were no light shows at the fort sixty years ago. When did the Red Fort's sound-and-light show start?
answer: In 1965. It was one of the first shows like this in Asia.
answer: In 2023, when the fort first opened at night.
answer: In 1997, after people cleaned the fort for a royal birthday.
correct: 1
hint: Before the new show, there was an old show that ran for half a century.
right: The Red Fort's sound-and-light show began in 1965 and is said to be one of the first in Asia. The memory of the fort at night sixty years ago was not made up.
wrong: The first show began in 1965. It was one of the earliest sound-and-light shows in Asia, and it ran for about fifty years, until the 2018 renovation.
:::

# background: gt_bg_delhi_red_fort_night
{ quiz_correct:
    # speaker: heroine
    # voice: gt_delhi_finale_012
    It started in 1965. One of the first light and sound shows in Asia. Kamla's memory isn't mixed up at all
- else:
    # speaker: narrator
    A guide quietly told you.
    # speaker: gt_delhi_red_fort_guide
    # voice: gt_delhi_finale_battle_delhi_red_fort_guide_002
    The first show was in 1965. It was one of the earliest in Asia
}
# speaker: enemy
# voice: gt_delhi_finale_battle_aman_021
...Sixty years ago. My grandmother was nineteen
# speaker: narrator
# photo: gt_album_d113 # photo_caption: The light and sound show, a small figure at the Diwan-i-Khas # photo_with: gt_kamla gt_aman
Under the arch of the Diwan-i-Khas, on a step at the edge where the light did not reach, a small figure in a shawl sat. A bag of spices lay on her lap. Kamla.
# speaker: narrator
The seat next to her was empty. Kamla was facing it, her lips moving as if she were talking to someone.
# speaker: narrator
# photo: gt_album_d114 # photo_caption: “Just one minute. ...Please wait” # photo_with: gt_aman
{heroine_name} stepped in front of Aman, who had started to run.
# speaker: heroine
# emotion: serious
# voice: gt_delhi_finale_013
Just one minute. ...Please wait
# speaker: narrator
# quiet: scene
# bgm: touching_moments_four
The recorded voice stopped. In the quiet hall, you could hear Kamla's voice.
# speaker: gt_kamla
# leave: gt_kamla
# together: gt_kamla enemy
# voice: gt_delhi_finale_battle_kamla_001
Prakash. That winter night, in the dark of the show here, you said it. You said you loved me
# speaker: gt_kamla
# leave: gt_kamla
# voice: gt_delhi_finale_battle_kamla_002
In that sly way, saying you can't see my face because it's dark. I gave no answer. I was shy. And for sixty years after that, not once
# speaker: gt_kamla
# leave: gt_kamla
# voice: gt_delhi_finale_battle_kamla_003
And on the day your mother brought the match, I nodded right away, didn't I
# speaker: gt_kamla
# pause: 1000
# leave: gt_kamla
# voice: gt_delhi_finale_battle_kamla_004
...Me too. Me too. It's late, but me too
# speaker: narrator
# together: gt_kamla enemy
Aman held his breath. The light moved and lit all three of you. Kamla turned, saw her grandson, and then saw {heroine_name}.
# speaker: gt_kamla
# voice: gt_delhi_finale_battle_kamla_005
...You brought him
# speaker: heroine
# voice: gt_delhi_finale_battle_003
Yes. I thought leaving without a word is not the same as being free
# speaker: heroine
# voice: gt_delhi_finale_battle_004
Aman would never have known what you came here to say
# speaker: gt_kamla
# voice: gt_delhi_finale_battle_kamla_006
You cheeky foreign girl
# speaker: narrator
# photo: gt_album_d115 # photo_caption: The grandson sits in the empty seat # photo_with: gt_kamla gt_aman
Kamla's voice was angry. But she did not stop her grandson from sitting in the empty seat beside her.
# speaker: enemy
# local_word: gt_delhi_word_dadi
# voice: gt_delhi_finale_battle_aman_022
Dadi. ...Tell me from the beginning. What happened here with Grandfather?
# speaker: narrator
# pause: 1200
After a long silence, Kamla took the bag of spices off her lap.
# speaker: gt_kamla
# voice: gt_delhi_finale_battle_kamla_007
The winter of 1966. ...It was darker here then
{
- battle_score == 5:
    # speaker: enemy
    # voice: gt_delhi_finale_battle_aman_023
    Everything you read was right. You understood my grandmother better than I, her own grandson
- battle_score >= 3:
    # speaker: enemy
    # voice: gt_delhi_finale_battle_aman_024
    You missed a few, but you got there. I couldn't read one line of my grandmother's map
- else:
    # speaker: enemy
    # voice: gt_delhi_finale_battle_aman_025
    Where you were wrong, I looked it up and caught up. ...Together, we were finally one whole person
}
# speaker: narrator
# leave: enemy
# leave: gt_kamla
You two quietly went back to the line of visitors. Behind you, Kamla's voice went on with her story.
# speaker: gt_kamla
# leave: gt_kamla
# voice: gt_delhi_finale_battle_kamla_008
You two over there. Six tomorrow morning. If you come to see us off, don't be late. ...You don't have to come
# speaker: heroine
# reaction: heroine,exasperated,sweat
# voice: gt_delhi_finale_015
# photo: gt_album_d116 # photo_caption: “...I think she doesn't like me”
...I think she doesn't like me
# speaker: heroine
# emotion: smile
# voice: gt_delhi_finale_016
But I'm glad I said it. I think I have one more thing I can say now
-> END
