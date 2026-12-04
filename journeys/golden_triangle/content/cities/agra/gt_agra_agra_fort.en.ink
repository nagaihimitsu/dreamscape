INCLUDE modules.ink
-> DONE

// アーグラ城の場所のファイル（2026-11-10 に新しい書き方へ形を移した）。
// バトル（対決）は、このファイルの最後の knot。

::: landmark agra_agra_fort
name: Agra Fort
description: Behind the red walls is an octagonal tower with a view of the Taj in the distance. In a tour group, there is one old man who does not move.
image_asset: gt_img_agra_agra_fort
battle: gt_agra_main_agra_fort_battle
observation: false
clues:
:::

::: episode gt_agra_main_agra_fort
kind: episode
landmark: agra_agra_fort
battle: gt_agra_main_agra_fort_battle
title: The Sit-In Colonel
description: In a tower of Agra Fort, you are named the international observer of a retired colonel's sit-in.
clear_title: Front-Row Guide
clear_description: The real reason for the sit-in was a car sickness he could not admit. Keeping his pride, the colonel took the front row and explained the view from the window.
:::

// 観光案内。
=== gt_agra_agra_fort_guide ===
# scene: guide
# background: gt_bg_agra_agra_fort
# speaker: narrator
The red walls of Agra Fort looked even thicker than those of the Red Fort in Delhi. On both sides of the slope up to the gate, tall walls rose.
# speaker: heroine
# reaction: heroine,surprised,question
# voice: gt_agra_agra_fort_guide_001
# photo: gt_album_a020 # photo_caption: Red walls like brothers
The colour is just like the fort in Delhi. ...They look like brothers.
# speaker: narrator
# term: gt_term_monkey
A line of monkeys walked along the top of the wall. One of them stared hard at a tourist's water bottle.
# speaker: heroine
# reaction: heroine,worried,sweat
# voice: gt_agra_agra_fort_guide_002
# photo: gt_album_a021 # photo_caption: The monkey eyeing the bottle
That one is aiming for it. Let's put the bottle away. ...And let's not look it in the eye.
# speaker: narrator
# photo: gt_album_a022 # photo_caption: A red palace and a white palace
Inside the gate, a palace of red stone and a palace of white marble stood side by side.
# speaker: narrator
A tour group moved in a line behind a guide holding a flag.
# speaker: heroine
# voice: gt_agra_agra_fort_guide_003
A red building and a white building. Inside the same fort, they feel so different.
# speaker: narrator
# photo: gt_album_a023 # photo_caption: A small Taj seen from the terrace
On the terrace of the white building, a small white dome appeared far across the river.
# speaker: heroine
# reaction: heroine,surprised,sparkle
# voice: gt_agra_agra_fort_guide_004
That's the Taj Mahal. You can see it clearly from this far away.
# speaker: narrator
From the railing of an octagonal tower facing the river, the tour group took turns looking at the Taj. Someone said:
# speaker: gt_agra_fort_tourist
# voice: gt_agra_agra_fort_guide_agra_fort_tourist_001
They say an emperor spent his last years here.
# speaker: heroine
# emotion: neutral
# voice: gt_agra_agra_fort_guide_005
# photo: gt_album_a024 # photo_caption: The octagonal tower, the emperor's last years
His last years, looking at the Taj from far away... I wonder how he felt.
# speaker: narrator
# leave: gt_agra_fort_tourist
The tour group began to flow toward the exit. Only one old man in a flat cap sat down heavily on the floor of the tower.
# speaker: heroine
# reaction: heroine,surprised,question
# voice: gt_agra_agra_fort_guide_006
...That man isn't moving.
-> END

::: battle gt_agra_main_agra_fort_battle
title: The Sit-In Colonel
description: On the octagonal tower of Agra Fort, you are made a member of the "international observers" for a retired colonel who refuses to leave and sits in protest of the tour.
landmark: agra_agra_fort
enemy_name: Colonel Duggal
enemy_title: Retired army colonel who won't leave the tower
enemy_description: A retired army colonel. He says he spent forty years being the one who takes orders. He explains his reasons for protest grandly, but he does not say the real one.
quiz: gt_agra_main_agra_fort_quiz
background: gt_bg_agra_agra_fort
portrait: abstract
:::

// ───── バトル（本筋）。1本の流れ（「::: quiz」の欄でクイズ）。
=== gt_agra_main_agra_fort_battle ===
# scene: battle
# background: gt_bg_agra_agra_fort
# speaker: narrator
At the front of the tour group moving toward the exit, the guide was waving a flag.
# speaker: narrator
The old man in the flat cap still sat cross-legged on the tower floor. He did not move.
# speaker: gt_agra_fort_old_man
# unnamed
# voice: gt_agra_main_agra_fort_battle_duggal_001
I refuse.
# speaker: narrator
# photo: gt_album_a025 # photo_caption: The colonel's sit-in, the guide bowing # photo_with: gt_agra_fort_old_man gt_riya
The young woman guide bowed, holding two phones. The name tag on her chest said Riya.
# speaker: gt_riya
# cutin: name
# voice: gt_agra_main_agra_fort_battle_riya_001
Colonel, the bus is leaving. It's five hours to Jaipur.
# speaker: narrator
The moment he heard “bus,” the old man turned his face away from the parking lot.
# speaker: gt_agra_fort_old_man
# unnamed
# term: gt_term_shah_jahan
# term: gt_term_dharna
# voice: gt_agra_main_agra_fort_battle_duggal_022
Shah Jahan, who built the Taj, sat in this tower for eight years.
# speaker: gt_agra_fort_old_man # unnamed
# voice: gt_agra_main_agra_fort_battle_duggal_023
Eighty minutes is enough for me. This is a sit-in. A peaceful protest.
# speaker: narrator
The old man's eyes caught {heroine_name} and you, standing nearby. His back straightened even more.
# speaker: gt_agra_fort_old_man
# unnamed
# voice: gt_agra_main_agra_fort_battle_duggal_003
Just in time. I appoint you the international watch team. Make sure this protest stays peaceful.
# speaker: heroine
# reaction: heroine,surprised_big,interrobang
# voice: gt_agra_main_agra_fort_001
I-international...? We're just tourists.
# speaker: enemy
# cutin: name
# voice: gt_agra_main_agra_fort_battle_duggal_004
I am Duggal. A retired army colonel. Even tourists have two eyes. That is enough.
# speaker: narrator
# photo: gt_album_a026 # photo_caption: Appointed to the international watch team # photo_with: gt_agra_fort_old_man gt_riya
Riya looked at you with pleading eyes. {heroine_name} nervously crouched down next to the colonel.
# speaker: heroine
# voice: gt_agra_main_agra_fort_002
Um, Colonel. What are you protesting against?
# speaker: enemy
# voice: gt_agra_main_agra_fort_battle_duggal_005
Against everyone who locks people up. Do you know who locked up the master of this tower?

::: quiz gt_agra_fort_who_confined
difficulty: easy
question: The colonel asks a question. Who kept Shah Jahan inside Agra Fort and did not let him leave?
answer: The British army, after the fighting of 1857.
answer: A king from Persia who attacked Delhi.
answer: His own son Aurangzeb, who became the new emperor.
correct: 3
hint: When the emperor fell ill, his sons fought over who would follow him. The one who won put his father in this fort.
right: Aurangzeb, the son who won the throne, shut his father Shah Jahan up in Agra Fort. Shah Jahan lived here until he died in 1666.
wrong: It was not the British or a Persian king. It was his own son Aurangzeb. The son who won the fight for the throne put his father in Agra Fort.
:::

# background: gt_bg_agra_agra_fort
{ quiz_correct:
    # speaker: enemy
    # voice: gt_agra_main_agra_fort_battle_duggal_006
    Yes. His own son. ...And now, what is trying to lock me up is a tour company bus.
- else:
    # speaker: enemy
    # voice: gt_agra_main_agra_fort_battle_duggal_007
    # term: gt_term_aurangzeb
    His own son, Aurangzeb. ...And now, what is trying to lock me up is a tour company bus.
}
# speaker: narrator
# se: phone_ring
Riya's two phones rang at the same time. Probably the company and the bus driver.
# speaker: narrator
Apologizing to one phone, Riya waved her flag and showed the colonel the way to the exit.
# speaker: enemy
# reaction: enemy,anger
# voice: gt_agra_main_agra_fort_battle_duggal_008
Young lady, don't think waving a flag is enough. I was the one taking orders for forty years.
# speaker: heroine
# emotion: serious
# voice: gt_agra_main_agra_fort_003
# photo: gt_album_a027 # photo_caption: “I think that's a terrible way to talk.” # photo_with: gt_agra_fort_old_man gt_riya
Colonel. ...I think that's a terrible way to talk to Riya. She has to carry everyone else for five hours.
# speaker: narrator
The colonel's eyebrows shot up. A protest from the watch team was not in his plan.
# speaker: enemy
# voice: gt_agra_main_agra_fort_battle_duggal_009
...I will record the watch team's opinion. Miss Riya, I was rude just now.
# speaker: narrator
The colonel took a candy from his pocket and put it in his mouth. It smelled of ginger. It was already his third. His face was as white as the marble of the tower.
# speaker: enemy
# voice: gt_agra_main_agra_fort_battle_duggal_010
Now I ask the watch team. Who do you think took care of the locked-up emperor to the end?

::: quiz gt_agra_fort_jahanara_care
difficulty: medium
question: Who took care of Shah Jahan in the fort until he died in 1666?
answer: A guard at the palace. Later, he wrote a famous book about him.
answer: His daughter Jahanara.
answer: The younger sister of Mumtaz Mahal.
correct: 2
hint: The emperor's daughter, who is said to have built a great street in Delhi.
right: Shah Jahan's daughter Jahanara took care of him until he died in 1666. She is the princess known for building Chandni Chowk in Delhi.
wrong: His daughter Jahanara cared for him to the end. She is also known for building Chandni Chowk in Delhi.
:::

# background: gt_bg_agra_agra_fort
{ quiz_correct:
    # speaker: enemy
    # voice: gt_agra_main_agra_fort_battle_duggal_011
    # term: gt_term_jahanara
    His daughter. Jahanara. ...A daughter is a blessing.
- else:
    # speaker: enemy
    # voice: gt_agra_main_agra_fort_battle_duggal_012
    # term: gt_term_jahanara
    His daughter, Jahanara. ...A daughter is a blessing.
}
# speaker: enemy
# voice: gt_agra_main_agra_fort_battle_duggal_013
My daughter, whenever I ride a bus with her, always takes the front seat for me. Without asking why.
# speaker: narrator
Ginger candy. A white face. Eyes that wouldn't look at the parking lot. The front seat. Pieces that had been scattered came together in {heroine_name}'s mind.
# speaker: heroine
# emotion: worried
# voice: gt_agra_main_agra_fort_004
# photo: gt_album_a028 # photo_caption: Ginger candy and a white face # photo_with: gt_agra_fort_old_man
...Colonel. Are you, maybe, not good with cars?
# speaker: enemy
# reaction: enemy,anger
# em_shake: How dare you
# voice: gt_agra_main_agra_fort_battle_duggal_014
How dare you say that to a soldier!
# speaker: narrator
His angry voice shrank at once. Still looking at the Taj beyond the railing, the colonel said quietly:
# speaker: enemy
# voice: gt_agra_main_agra_fort_battle_duggal_024
...In a back seat, I can't last ten minutes. On today's seating chart, I'm in the last row.
# speaker: enemy
# voice: gt_agra_main_agra_fort_battle_duggal_025
How could I say that? In front of a young lady, a retired colonel.
# speaker: narrator
Riya was on the phone and didn't notice. The colonel cleared his throat and raised his voice.
# speaker: enemy
# voice: gt_agra_main_agra_fort_battle_duggal_016
Besides, I have another good reason to stay here. There is still an army in this fort.

::: quiz gt_agra_fort_army_today
difficulty: medium
question: The colonel says there are still soldiers at the fort today. Is that true?
answer: Yes. The Indian Army uses part of the fort, and visitors cannot go there.
answer: No. The army left the fort in 1858 and never came back.
answer: Only one day a year, when soldiers walk through it on a holiday.
correct: 1
hint: On the map of the fort, there are areas you cannot enter.
right: Part of Agra Fort is still used by the Indian Army, and the public cannot enter that area. Visitors can see only part of the fort.
wrong: The colonel is right. The Indian Army uses part of the fort, and it is not open to the public.
:::

# background: gt_bg_agra_agra_fort
{ quiz_correct:
    # speaker: heroine
    # voice: gt_agra_main_agra_fort_battle_001
    Yes. Part of the fort is still army land.
    # speaker: heroine
    # voice: gt_agra_main_agra_fort_battle_002
    ...Then, Colonel, the fort is well protected. You don't need to sit here.
- else:
    # speaker: enemy
    # voice: gt_agra_main_agra_fort_battle_duggal_017
    Part of the fort is still used by the army. ...So the fort is safe even without me. By logic, I have no answer.
}
# speaker: narrator
# photo: gt_album_a029 # photo_caption: A whisper to Riya # photo_with: gt_riya gt_agra_fort_old_man
While the colonel looked for words to answer, {heroine_name} went to Riya's side and said something in a low voice.
# speaker: narrator
Riya's face suddenly brightened. She lowered her flag and stood in front of the colonel.
# speaker: gt_riya
# voice: gt_agra_main_agra_fort_battle_riya_003
Colonel. On the way to Jaipur, could you sit in the front seat and explain what we see out the window?
# speaker: gt_riya
# voice: gt_agra_main_agra_fort_battle_riya_004
Everyone wants to hear the colonel's stories.
# speaker: enemy
# voice: gt_agra_main_agra_fort_battle_duggal_018
...If it's a mission.
# speaker: narrator
The colonel stood up and fixed his cap. The sit-in was over. As the result of his protest, he kept a front seat and the title of guide.
{
- battle_score == 3:
    # speaker: enemy
    # voice: gt_agra_main_agra_fort_battle_duggal_019
    The watch team's report was perfect. You'd do well in the army too. ...Delete the car sickness from the report.
- battle_score == 2:
    # speaker: enemy
    # voice: gt_agra_main_agra_fort_battle_duggal_020
    Two right answers. You pass as the watch team. ...Delete the car sickness from the report.
- else:
    # speaker: enemy
    # voice: gt_agra_main_agra_fort_battle_duggal_021
    Never mind your history score. Your eye for details was first class. ...Delete the car sickness from the report.
}
# speaker: narrator
The colonel took a ginger candy from his pocket and placed it in {heroine_name}'s hand. It was a medal for the watch team, he said.
# speaker: narrator
{heroine_name} put it in her mouth right away.
# speaker: heroine
# reaction: heroine,exasperated,sweat
# voice: gt_agra_main_agra_fort_006
# photo: gt_album_a030 # photo_caption: The medal is ginger candy
The medal is a little spicy...
# speaker: narrator
# photo: gt_album_a031 # photo_caption: The colonel explaining at the front, Riya with her hands together # photo_show: small # photo_with: gt_agra_fort_old_man gt_riya
At the front of the group heading for the exit, the colonel began explaining the fort louder than anyone.
# speaker: narrator
Riya turned around and put her hands together to you in thanks.
-> END
