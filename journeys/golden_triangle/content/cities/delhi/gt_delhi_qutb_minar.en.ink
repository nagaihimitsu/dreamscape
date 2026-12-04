INCLUDE modules.ink
-> DONE

// クトゥブ・ミナールの場所のファイル（2026-11-10 に新しい書き方へ形を移した）。
// バトル（対決）は、このファイルの最後の knot。

::: landmark delhi_qutb_minar
name: Qutb Minar
description: At the foot of the tower reaching to the sky, in front of the iron pillar inside a fence, a father is measuring the height of the fence.
image_asset: gt_img_delhi_qutb_minar
battle: gt_delhi_main_qutb_minar_battle
observation: false
clues:
:::

::: episode gt_delhi_main_qutb_minar
kind: episode
landmark: delhi_qutb_minar
battle: gt_delhi_main_qutb_minar_battle
title: A Pillar You Can't Hug
description: A father is about to step over the fence around the iron pillar at the Qutb Minar again.
clear_title: A Story Instead of a Hug
clear_description: The father took home to his daughter the story of an iron pillar that kept standing though it was carried from far away. He had stopped himself, but she scolded him anyway.
:::

// 観光案内。
=== gt_delhi_qutb_minar_guide ===
# scene: guide
# background: gt_bg_delhi_qutb_minar
# speaker: narrator
# photo: gt_album_d015 # photo_caption: Looking up, the hat slipped off
{heroine_name} looked up at Qutb Minar, and her hat slipped off backward. She put it back, but her face was still turned to the sky.
# speaker: heroine
# reaction: heroine,surprised,exclamation
# voice: gt_delhi_qutb_minar_guide_001
It's so tall...! Up close, the tower's surface is covered with carved letters.
# speaker: narrator
# term: gt_term_red_sandstone
# term: gt_term_qutb_calligraphy
Between bands of red sandstone, bands of writing wound upward.
# speaker: narrator
Families lined up with their backs to the tower, and somebody kept shouting every time, “Step back a little more.”
# speaker: heroine
# reaction: heroine,exasperated,dizzy
# voice: gt_delhi_qutb_minar_guide_002
# photo: gt_album_d016 # photo_caption: “Tall things are unfair”
My neck hurts. Tall things are unfair. They take all of your eyes.
# speaker: narrator
# item_out: gt_delhi_kamla_memo 2
She took the scrap of cardboard out of her guidebook. The second line.
# speaker: heroine
# voice: gt_delhi_qutb_minar_guide_003
An iron pillar... Oh, maybe that one. The black pillar near the tower.
# speaker: narrator
# term: gt_term_iron_pillar
In the courtyard at the foot of the tower stood a blackish iron pillar. It was several times a person's height. Its base was surrounded by a low fence.
# speaker: heroine
# emotion: neutral
# voice: gt_delhi_qutb_minar_guide_004
# term: gt_term_pillar_hug
“Can't hug it anymore” means that people could hug it long ago. ...I wonder if Kamla ever hugged it. With someone.
# speaker: narrator
# emotion: smile
# photo: gt_album_d017 # photo_caption: The iron pillar and the second line of the note
She seemed to imagine it, and she laughed a little to herself.
# speaker: narrator
Then she noticed a man in front of the fence, moving his hands as if measuring something, and tilted her head.
# speaker: heroine
# reaction: heroine,worried,question
# voice: gt_delhi_qutb_minar_guide_005
...Isn't that man measuring the height of the fence?
-> END

::: battle gt_delhi_main_qutb_minar_battle
title: A Pillar You Can't Hug
description: A father is about to step over the fence around the iron pillar at Qutb Minar. It is a wish his grandfather made, for his daughter's exam.
landmark: delhi_qutb_minar
enemy_name: Ramkishan
enemy_title: Science teacher who wants to climb the fence
enemy_description: A science teacher who came by night bus from a town in Uttar Pradesh. He taught his daughter that the pillar is not magic. But a promise she asked for in tears is something science cannot settle.
quiz: gt_delhi_main_qutb_minar_quiz
background: gt_bg_delhi_qutb_minar
portrait: abstract
:::

// ───── バトル（本筋）。1本の流れ（「::: quiz」の欄でクイズ）。
=== gt_delhi_main_qutb_minar_battle ===
# scene: battle
# background: gt_bg_delhi_qutb_minar
# speaker: narrator
At the foot of the tower, in front of the black iron pillar inside the low fence, a man was measuring the height of the fence with his palm.
# speaker: narrator
A neatly ironed short-sleeved shirt. A worn-out backpack. His eyes went back and forth between the pillar and a guard far away.
# speaker: narrator
The next moment, one of his legs went over the fence.
# speaker: narrator
# shake: window
# se: cloth_grab
# photo: gt_album_d018 # photo_caption: Grabbing the backpack strap in a flash # photo_with: gt_delhi_qutb_man
Before she could think, {heroine_name}'s hand had grabbed the strap of his backpack.
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
# voice: gt_delhi_main_qutb_minar_001
N-no, please don't!
# speaker: gt_delhi_qutb_man
# unnamed
# reaction: enemy,sweat
# voice: gt_delhi_main_qutb_minar_battle_ramkishan_001
Please let go. It will take thirty seconds. I just put my back against it and wrap my arms around.
# speaker: narrator
Standing on one leg on the fence, the man said his name.
# speaker: enemy
# cutin: name
# voice: gt_delhi_main_qutb_minar_battle_ramkishan_002
I'm Ramkishan. I came by night bus from a town in Uttar Pradesh.
# speaker: enemy
# voice: gt_delhi_main_qutb_minar_battle_ramkishan_003
# term: gt_term_pillar_hug
My grandfather hugged this pillar before his wedding. My father, before his job interview. Next month, my daughter takes her high school exams.
# speaker: heroine
# voice: gt_delhi_main_qutb_minar_002
Did your daughter ask you to?
# speaker: enemy
# voice: gt_delhi_main_qutb_minar_battle_ramkishan_004
On the phone. “Dad, if you go to Delhi, hug the iron pillar for me.” ...I promised.
# speaker: narrator
The man's weight pulled on the hand holding the strap. If she let go, he would be inside the fence.
# speaker: heroine
# emotion: serious
# voice: gt_delhi_main_qutb_minar_003
I think there's a reason for the fence. If you get thrown out, the promise won't matter anymore.
# speaker: enemy
# reaction: enemy,anger
# voice: gt_delhi_main_qutb_minar_battle_ramkishan_005
A reason? I know it. There are people who don't like it when poor people's wishes come true.
# speaker: narrator
It had the shape of a joke, but his eyes weren't laughing.

::: quiz gt_delhi_qutb_iron_pillar_fence
difficulty: easy
question: A man wants to put his arms around the Iron Pillar, but a fence is in his way. Why did they put the fence around the bottom of the pillar?
answer: The pillar is slowly going down into the ground, so nobody may stand near it.
answer: To keep it safe from the many, many visitors who touched it before.
answer: Now the pillar belongs to a person who collects old things.
correct: 2
hint: People said that if you put your back to it and wrapped your arms around it, your wish would come true. What happens when thousands and thousands of people do the same?
right: There was a custom that you would have good luck if you could put your back to the pillar and reach your arms around it. So many people came that a fence was put up to protect its base.
wrong: It is not sinking, and it does not belong to anyone. So many people touched it in the hugging custom that a fence was made to protect its base.
:::

# background: gt_bg_delhi_qutb_minar
{ quiz_correct:
    # speaker: narrator
    After hearing {heroine_name}'s answer, Ramkishan let the strength go from his shoulders. The leg over the fence slowly came back to the outside.
    # speaker: enemy
    # voice: gt_delhi_main_qutb_minar_battle_ramkishan_006
    ...I know. I knew it, and I just said it. Too many people touch it, and it gets damaged.
- else:
    # speaker: narrator
    Ramkishan shook his head and brought the leg that was over the fence back outside.
    # speaker: enemy
    # voice: gt_delhi_main_qutb_minar_battle_ramkishan_007
    No. It's because too many people touch it, and it gets damaged. ...I know that. I knew it, and I took it out on you.
}
# speaker: narrator
He pulled a ballpoint pen from his breast pocket and spun it. It was a handy habit.
# speaker: enemy
# voice: gt_delhi_main_qutb_minar_battle_ramkishan_008
I'm a science teacher. Every year I talk about this pillar in class. The students always ask, “Is it magic?”
# speaker: heroine
# reaction: heroine,surprised,question
# voice: gt_delhi_main_qutb_minar_004
You were a teacher?
# speaker: enemy
# voice: gt_delhi_main_qutb_minar_battle_ramkishan_009
So I'll ask you too. After sixteen hundred years in the rain, why doesn't it rust?
# speaker: narrator
# photo: gt_album_d019 # photo_caption: The tip of the pen points at you # photo_with: gt_delhi_qutb_man
The tip of the pen pointed at you. It was the angle he had used hundreds of times in the classroom.

::: quiz gt_delhi_qutb_iron_pillar_rust
difficulty: medium
question: The science teacher asks a question. Why has the Iron Pillar not rusted for about 1,600 years? What is the best answer?
answer: Workers have put a special oil on it every year since it was made.
answer: It is a new metal pillar. It took the place of the old one around 1900.
answer: A very thin layer forms on its surface and protects it. Phosphorus in the iron helps.
correct: 3
hint: It is not that someone cares for it every year, or that it was swapped. The secret is in the iron itself.
right: According to research, the phosphorus in the iron helps a thin layer form on the surface that slows rust. It is not magic. It is about how it was made and what it is made of.
wrong: It is not yearly painting or a replacement with a modern metal. The phosphorus in the iron is thought to help form a protective layer on the surface.
:::

# background: gt_bg_delhi_qutb_minar
{ quiz_correct:
    # speaker: enemy
    # reaction: enemy,music
    # voice: gt_delhi_main_qutb_minar_battle_ramkishan_010
    Pass. Faster than my students. ...It's not magic. It's about the material and how it was made.
- else:
    # speaker: enemy
    # voice: gt_delhi_main_qutb_minar_battle_ramkishan_011
    Close. The answer is the phosphorus in the iron. A thin film forms on the surface and stops the rust. It's not magic.
}
# speaker: heroine
# voice: gt_delhi_main_qutb_minar_005
Then why do you want to hug it? You don't believe it grants wishes.
# speaker: narrator
Ramkishan was silent for a while and put the pen back in his breast pocket.
# speaker: enemy
# voice: gt_delhi_main_qutb_minar_battle_ramkishan_022
I told my daughter it isn't magic. When she was nine.
# speaker: enemy
# voice: gt_delhi_main_qutb_minar_battle_ramkishan_023
Then last month she called me, crying. “Dad, please hug it for me.”
# speaker: enemy
# voice: gt_delhi_main_qutb_minar_battle_ramkishan_013
She asked me for something science can't answer. A father is weaker than a science teacher.
# speaker: narrator
# se: whistle
A whistle blew in the distance. The guard was looking this way. Ramkishan stepped back from the fence and raised both hands.
# speaker: heroine
# emotion: worried
# voice: gt_delhi_main_qutb_minar_006
Isn't there something we can do instead of hugging it...
# speaker: narrator
# photo: gt_album_d020 # photo_caption: Following the small letters on the board with a finger
{heroine_name} went around to the information board. She followed the small letters with her finger. Where did this pillar come from?

::: quiz gt_delhi_qutb_iron_pillar_journey
difficulty: medium
question: Research on the Iron Pillar tells us something. Where did it stand first?
answer: Far away in the middle of India. Later, people moved it to Delhi.
answer: In the same place in Delhi where it is today.
answer: In a museum in London, until India became free.
correct: 1
hint: An old inscription on the pillar says it was first on top of a different hill.
right: Researchers think the pillar was made and set up in central India about 1,600 years ago. Later it was carried to Delhi, several hundred kilometres away, and set up where it stands now.
wrong: It was not here from the start. Research says it was first set up near Udayagiri in central India and was later moved to Delhi.
:::

# background: gt_bg_delhi_qutb_minar
{ quiz_correct:
    # speaker: heroine
    # reaction: heroine,smile,sparkle
    # voice: gt_delhi_main_qutb_minar_007
    This pillar wasn't born here, was it? It was carried from hills far away, and it has stood for hundreds of years in a town it didn't know.
- else:
    # speaker: enemy
    # voice: gt_delhi_main_qutb_minar_battle_ramkishan_014
    No. It first came from hills in central India. It was carried hundreds of kilometers and set up in a strange town.
}
# speaker: narrator
Ramkishan looked up at the pillar. It was a different face from when he had tried to hug it.
# speaker: enemy
# voice: gt_delhi_main_qutb_minar_battle_ramkishan_015
...My daughter says she wants to apply to a university in Delhi next year. I'm against it. I say it's too far.
# speaker: heroine
# voice: gt_delhi_main_qutb_minar_008
So your daughter isn't the only one who's afraid of exams.
# speaker: enemy
# reaction: enemy,sweat
# voice: gt_delhi_main_qutb_minar_battle_ramkishan_016
You say terrible things. ...And the worst part is that you're right.
{
- battle_score == 3:
    # speaker: enemy
    # voice: gt_delhi_main_qutb_minar_battle_ramkishan_017
    You're the first traveler to answer all three. Next year, may I tell your story in class? I'll keep your name secret.
- battle_score == 2:
    # speaker: enemy
    # voice: gt_delhi_main_qutb_minar_battle_ramkishan_018
    Two right. That's above my students' average. Though the average is low.
- else:
    # speaker: enemy
    # voice: gt_delhi_main_qutb_minar_battle_ramkishan_019
    Don't worry about the score. At first, I thought this pillar was magic too.
}
# speaker: narrator
# photo: gt_album_d021 # photo_caption: One photo from outside the fence, facing front # photo_with: gt_delhi_qutb_man
He took one photo of the pillar's inscription with his smartphone. From outside the fence, facing front, not with his back.
# speaker: enemy
# voice: gt_delhi_main_qutb_minar_battle_ramkishan_020
I won't hug it. Instead, I'll take home the story of this pillar's journey. The story of iron that was carried far away and could still stand firm.
# speaker: narrator
He started to walk away, then turned back. With a teacher's face, he pointed straight at {heroine_name}.
# speaker: enemy
# voice: gt_delhi_main_qutb_minar_battle_ramkishan_021
And. Suddenly grabbing a stranger's backpack is dangerous. Don't do it next time.
# speaker: heroine
# reaction: heroine,exasperated,sweat
# voice: gt_delhi_main_qutb_minar_009
I stopped him, and I still got scolded...
# speaker: narrator
# leave: enemy
# photo: gt_album_d022 # photo_caption: I stopped him, and I got scolded
The man's back disappeared into the crowd. {heroine_name} looked at her palm. The weight of the strap was still there.
# speaker: heroine
# voice: gt_delhi_main_qutb_minar_010
...I think this is the first time I've ever grabbed someone's bag.
-> END
