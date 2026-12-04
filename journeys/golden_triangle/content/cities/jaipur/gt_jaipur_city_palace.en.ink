INCLUDE modules.ink
-> DONE

// シティ・パレスの場所のファイル（2026-11-10 に新しい書き方へ形を移した）。
// バトル（対決）は、このファイルの最後の knot。

::: landmark jaipur_city_palace
name: City Palace
description: A royal palace with connected courtyards. In front of a silver jar as tall as a person, a mother and son are arguing.
image_asset: gt_img_jaipur_city_palace
battle: gt_jaipur_main_city_palace_battle
observation: false
clues:
:::

::: episode gt_jaipur_main_city_palace
kind: episode
landmark: jaipur_city_palace
battle: gt_jaipur_main_city_palace_battle
title: Five Kilos of Pickles
description: At the City Palace, you are made the referee in an argument between a son leaving for Germany and a mother who wants to send him with pickles.
clear_title: Two Kilos and a Weekly Call
clear_description: You took neither side, and settled on two kilos and a call every Sunday. Your pay as referee: two hundred grams of lime pickle.
:::

// 観光案内。
=== gt_jaipur_city_palace_guide ===
# scene: guide
# background: gt_bg_jaipur_city_palace
# speaker: narrator
# term: gt_term_pagri
# term: gt_term_moustache
In front of the City Palace gate stood a guard in a red turban and white uniform.
# speaker: narrator
His fine mustache curled up in a swirl on each side.
# speaker: heroine
# reaction: heroine,surprised,sparkle
# voice: gt_jaipur_city_palace_guide_001
# photo: gt_album_j031 # photo_caption: The Guard's Mustache
That mustache is amazing... How does he shape it every morning?
# speaker: narrator
One tourist after another had a photo taken next to the guard. His face never changed. Only the angle of his mustache stayed perfect.
# speaker: narrator
Past the gate, courtyards followed one after another. White and pink buildings, pillars with fine carving.
# speaker: narrator
In the buildings at the back, some floors were closed to visitors.
# speaker: heroine
# voice: gt_jaipur_city_palace_guide_002
# photo: gt_album_j032 # photo_caption: A Town Inside the Town
It feels less like a palace and more like another town inside the town.
# speaker: narrator
In the middle of one courtyard, {heroine_name} stopped. Two silver jars as tall as a person stood side by side.
# speaker: heroine
# reaction: heroine,surprised_big,interrobang
# voice: gt_jaipur_city_palace_guide_003
# photo: gt_album_j033 # photo_caption: Is the Silver Jar a Bath?
What are these?! A bath? ...No, it can't be. What were these jars made to hold?
# speaker: narrator
Behind the jars, a woman in a sari and a young man were arguing about something.
# speaker: narrator
The young man held a small scale. A glass jar peeked out of the woman's bag.
# speaker: heroine
# voice: gt_jaipur_city_palace_guide_004
...Those two are fighting about something. A scale and a jar...?
-> END

::: battle gt_jaipur_main_city_palace_battle
title: Five Kilos of Pickles
description: In front of the silver jars at the City Palace, you are made the judge of an argument between a mother who wants her son to take pickle to Germany and the son who refuses.
landmark: jaipur_city_palace
enemy_name: Sushma
enemy_title: Mother who tries to keep her son with pickles
enemy_description: A mother in Jaipur. She wants to pack her son's travel bag with jars she made in each season. Her trump card is that even a king took his own water.
quiz: gt_jaipur_main_city_palace_quiz
background: gt_bg_jaipur_city_palace
portrait: abstract
:::

// ───── バトル（本筋）。1本の流れ（「::: quiz」の欄でクイズ）。
// 【3】頭の札（結果を初めて記録したとき1回当たる）。足した札：審判の報酬のライムの漬物を受け取る
=== gt_jaipur_main_city_palace_battle ===
# scene: battle
# on_done: item gt_jaipur_sushma_lime_pickle
# background: gt_bg_jaipur_city_palace
# speaker: narrator
Behind the person-sized silver jars, the argument got louder as you came closer.
# speaker: narrator
Just as {heroine_name} reached them, the woman's voice shot up.
# speaker: gt_jaipur_city_palace_woman
# unnamed
# voice: gt_jaipur_main_city_palace_battle_sushma_001
Five kilos! What is too much about five kilos!
# speaker: narrator
# together: enemy gt_vishal
# photo: gt_album_j034 # photo_caption: Five Kilos of Pickles and the Luggage Scale # photo_with: gt_jaipur_city_palace_woman gt_vishal
A woman in a sari and a man in his mid-twenties. When he hung her bag on the luggage scale, the jars inside clinked and the needle swung wide.
# speaker: gt_vishal
# unnamed
# term: gt_term_achar
# voice: gt_jaipur_main_city_palace_battle_vishal_001
Mom, checked bags can only be twenty-three kilos. Five kilos of pickles alone is impossible.
# speaker: gt_vishal
# cutin: name
# voice: gt_jaipur_main_city_palace_battle_vishal_002
Sorry for the noise. I'm Vishal. Next week I leave for Germany for work.
# speaker: gt_vishal
# voice: gt_jaipur_main_city_palace_battle_vishal_003
It's the last weekend, so we came to see the palace as a family.
# speaker: enemy
# cutin: name
# voice: gt_jaipur_main_city_palace_battle_sushma_002
Excuse me, traveler. You're from another country, right?
# speaker: heroine
# reaction: heroine,surprised,question
# voice: gt_jaipur_main_city_palace_001
Y-yes. From Japan...
# speaker: enemy
# voice: gt_jaipur_main_city_palace_battle_sushma_003
This boy says he'd be embarrassed if his room abroad smelled of pickles. Please be the judge.
# speaker: enemy
# voice: gt_jaipur_main_city_palace_battle_sushma_004
Tell me. Is it embarrassing to take the taste of home to another country?
# speaker: narrator
Two pairs of eyes turned to {heroine_name} at the same time. A mother's eyes and a son's eyes. Whichever she answered, one of them would be hurt.
# speaker: heroine
# reaction: heroine,worried,sweat
# voice: gt_jaipur_main_city_palace_002
Um, well... that's...
# speaker: narrator
Sushma did not wait for an answer. She pointed at the silver jars, like a lawyer presenting the final proof.
# speaker: enemy
# voice: gt_jaipur_main_city_palace_battle_sushma_005
A king of long ago took these jars abroad. What do you think he carried in them?

::: quiz gt_jaipur_palace_silver_water_jars
difficulty: easy
question: The mother points to the very big silver jars. Why did a Maharaja of Jaipur take jars like these to England?
answer: To take water from the Ganges with him to the crowning of King Edward VII.
answer: To give them to the British king as a wedding present.
answer: To bring English tea back to the palace.
correct: 1
hint: To keep his faith, the king did not want to drink water from other lands during his journey.
right: Maharaja Madho Singh II took giant silver jars filled with Ganges water on his trip to the coronation of King Edward VII. That way he did not have to use British water. Two of the jars are now on display in the palace.
wrong: What the jars carried was Ganges water. The king, invited to the coronation, took his own water so he could keep the rules of his faith on the journey.
:::

# background: gt_bg_jaipur_city_palace
{ quiz_correct:
    # speaker: enemy
    # voice: gt_jaipur_main_city_palace_battle_sushma_006
    That's right! Ganges water! Even a king took the water of his own home. What are five kilos of pickles?
- else:
    # speaker: enemy
    # voice: gt_jaipur_main_city_palace_battle_sushma_007
    Ganges water! Even a king packed the water of his own home in jars and took it. What are five kilos of pickles?
}
# speaker: gt_vishal
# term: gt_term_gangajali
# voice: gt_jaipur_main_city_palace_battle_vishal_004
The king had no weight limit on his baggage, Mom.
# speaker: narrator
# emotion: happy
# photo: gt_album_j035 # photo_caption: The Judge Bursts Out Laughing # photo_with: gt_jaipur_city_palace_woman gt_vishal
At Vishal's comeback, {heroine_name} burst out laughing. She covered her mouth in a hurry, but it was too late.
# speaker: enemy
# reaction: enemy,anger
# voice: gt_jaipur_main_city_palace_battle_sushma_008
You laughed. A judge who laughs!
# speaker: heroine
# reaction: heroine,exasperated,sweat
# voice: gt_jaipur_main_city_palace_003
I'm sorry! ...But I can understand a little of what both of you say.
# speaker: narrator
Vishal spoke in a low voice.
# speaker: gt_vishal
# voice: gt_jaipur_main_city_palace_battle_vishal_005
I don't want my new coworkers there to think my room smells of pickles. At least at the start, I want to begin light.
# speaker: narrator
Sushma pretended not to hear and pulled the two of them into the next courtyard. Four gates of different colors stood on four sides.
# speaker: enemy
# voice: gt_jaipur_main_city_palace_battle_sushma_009
Look, these gates. Do you know what they stand for? I brought you here when you were small, but you've surely forgotten.

::: quiz gt_jaipur_palace_four_season_gates
difficulty: medium
question: In one courtyard of the City Palace, there are four beautiful gates. What does each gate show?
answer: One of the four wives of the king who built them.
answer: One of the four seasons, with a Hindu god.
answer: One of the four countries that bought and sold things with Jaipur.
correct: 2
hint: The Peacock Gate, the Lotus Gate, the Green Gate, the Rose Gate. What is it that comes round again and again?
right: The four gates of the Pritam Niwas courtyard stand for the four seasons, and each is given to a Hindu god. The Peacock Gate is autumn, the Lotus Gate is summer, the Green Gate is spring and the Rose Gate is winter.
wrong: The four gates stand for the four seasons. Peacock is autumn, lotus is summer, green is spring and rose is winter. A god is linked to each one.
:::

# background: gt_bg_jaipur_city_palace
{ quiz_correct:
    # speaker: enemy
    # photo: gt_album_j036 # photo_caption: The Gates of the Four Seasons # photo_with: gt_jaipur_city_palace_woman gt_vishal
    # voice: gt_jaipur_main_city_palace_battle_sushma_019
    Four seasons. Spring, summer, autumn and winter.
    # speaker: enemy
    # voice: gt_jaipur_main_city_palace_battle_sushma_020
    ...In our kitchen, we had pickles for every season. Even if you forget, the jars remember.
- else:
    # speaker: enemy
    # voice: gt_jaipur_main_city_palace_battle_sushma_011
    # photo: gt_album_j036 # photo_caption: The Gates of the Four Seasons # photo_with: gt_jaipur_city_palace_woman gt_vishal
    The four seasons. The peacock is autumn, the lotus is summer. ...In our kitchen, we had pickles for every season. Even if you forget, the jars remember.
}
# speaker: narrator
# term: gt_term_pritam_niwas
Vishal looked up at the green gate and said nothing. Then he spoke, too quietly for his mother to hear.
# speaker: gt_vishal
# voice: gt_jaipur_main_city_palace_battle_vishal_006
...If I take them, I'll eat them every day there. Then every day, I'll want to come home. That's why I don't want to take them.
# speaker: narrator
{heroine_name} thought for a moment, then spoke.
# speaker: heroine
# voice: gt_jaipur_main_city_palace_004
On my trip, sometimes I miss the miso soup from home. When I tried to hold it in, I missed it even more.
# speaker: heroine
# voice: gt_jaipur_main_city_palace_005
# photo: gt_album_j037 # photo_caption: Missing Home Means You Have a Place to Return To # photo_with: gt_jaipur_city_palace_woman gt_vishal
I think missing something means you have a place to return to. ...It's not embarrassing.
# speaker: narrator
Sushma looked at you. It was not a proud face. Then she looked up at her son beside her, without a word.
# speaker: enemy
# voice: gt_jaipur_main_city_palace_battle_sushma_012
...Hey, look up. Deep in this palace, people still live. They never moved out. Did you know?

::: quiz gt_jaipur_palace_still_home
difficulty: medium
question: Is the City Palace only a museum now?
answer: Yes. The British made the whole palace into a museum in 1900.
answer: Yes. Nobody has lived there since Jaipur began.
answer: No. The royal family of today still lives in part of it.
correct: 3
hint: Deep inside the palace, there is a floor that visitors cannot enter.
right: Part of the palace, a corner of the Chandra Mahal, is still home to the royal family. The other parts are open as a museum.
wrong: It is not only a museum. Part of the palace is still used as the home of the present-day royal family.
:::

# background: gt_bg_jaipur_city_palace
{ quiz_correct:
    # speaker: heroine
    # voice: gt_jaipur_main_city_palace_006
    Yes. Part of the palace is still the home of the royal family, isn't it?
- else:
    # speaker: narrator
    The sign said that part of the palace is still the royal family's home. It is not only a museum.
}
# speaker: enemy
# voice: gt_jaipur_main_city_palace_battle_sushma_013
The king's family still lives here. ...But my son is leaving.
# speaker: narrator
Her joking voice cracked halfway. Vishal put a hand on his mother's shoulder.
# speaker: narrator
The two were waiting for the judge's answer. {heroine_name} pointed at the scale Vishal was holding.
# speaker: heroine
# emotion: serious
# voice: gt_jaipur_main_city_palace_battle_001
If five kilos is too much, two kilos would fit, right?
# speaker: heroine
# voice: gt_jaipur_main_city_palace_battle_002
...And when the pickles run out, please call.
# speaker: heroine
# voice: gt_jaipur_main_city_palace_battle_003
Tell your mother to send the next batch.
# speaker: heroine
# voice: gt_jaipur_main_city_palace_008
Every time they run out, you'll have a reason to call.
# speaker: narrator
Sushma and Vishal fell silent at the same time. The mother spoke first.
# speaker: enemy
# voice: gt_jaipur_main_city_palace_battle_sushma_014
# photo: gt_album_j038 # photo_caption: Two Kilos and a Weekly Call # photo_with: gt_jaipur_city_palace_woman gt_vishal
...Every week. Sunday morning. If there's a time difference, I'll match yours.
# speaker: gt_vishal
# voice: gt_jaipur_main_city_palace_battle_vishal_007
Two kilos and a weekly call. ...All right.
{
- battle_score == 3:
    # speaker: enemy
    # voice: gt_jaipur_main_city_palace_battle_sushma_015
    Judge, every answer right! You know this palace better than my son.
- battle_score == 2:
    # speaker: enemy
    # voice: gt_jaipur_main_city_palace_battle_sushma_016
    Two answers right. As a judge, you pass. Though laughing costs you points.
- else:
    # speaker: enemy
    # voice: gt_jaipur_main_city_palace_battle_sushma_017
    Your answer was so-so. But your judgment was the best one.
}
# speaker: narrator
# item_show: gt_jaipur_sushma_lime_pickle
Sushma took a small jar from her bag and put it in {heroine_name}'s hand. Lime pickle. She said it was the judge's reward.
# speaker: heroine
# reaction: heroine,exasperated,sweat
# voice: gt_jaipur_main_city_palace_009
# photo: gt_album_j039 # photo_caption: The Judge's Reward: Lime Pickle # photo_with: gt_jaipur_city_palace_woman
Oh, thank you. ...I have a weight limit too...
# speaker: enemy
# voice: gt_jaipur_main_city_palace_battle_sushma_018
Two hundred grams. If you have a complaint, call me.
-> END
