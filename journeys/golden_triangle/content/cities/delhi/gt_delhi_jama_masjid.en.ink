INCLUDE modules.ink
-> DONE

// ジャーマー・マスジドの場所のファイル（2026-11-10 に新しい書き方へ形を移した）。
// バトル（対決）は、このファイルの最後の knot。

::: landmark delhi_jama_masjid
name: Jama Masjid
description: The great mosque at the top of a long flight of stairs. The smell of perfume oil drifts from the alley at the bottom of the stairs.
image_asset: gt_img_delhi_jama_masjid
battle: gt_delhi_main_jama_masjid_battle
observation: false
clues:
:::

::: episode gt_delhi_main_jama_masjid
kind: episode
landmark: delhi_jama_masjid
battle: gt_delhi_main_jama_masjid_battle
title: One Bottle of Rain
description: In a lane below the Jama Masjid, you become the customer in a bet over whether a perfume shop will survive.
clear_title: Not a Bet, Because I Want It
clear_description: You bought the small bottle of rain scent at the full price. The shop's future will not be decided by a bet, but by a phone call with a son far away.
:::

// 観光案内。
=== gt_delhi_jama_masjid_guide ===
# scene: guide
# background: gt_bg_delhi_jama_masjid
# speaker: narrator
# term: gt_term_mosque_robe
In front of the gate of Jama Masjid, you took off your shoes and left them. {heroine_name} borrowed a thin jacket from the gate attendant, put it on, and checked the length of the sleeves.
# speaker: heroine
# reaction: heroine,smile,question
# voice: gt_delhi_jama_masjid_guide_001
# photo: gt_album_d032 # photo_caption: The borrowed jacket: “Does it suit me?”
Does it suit me? ...Oh, this isn't that kind of place. I'll go and look properly.
# speaker: narrator
Under your bare feet, you felt the warmth of stone that had soaked up the sun. Beyond the wide courtyard, red and white towers reached for the sky.
# speaker: narrator
# photo: gt_album_d033 # photo_caption: From the edge of the courtyard, all of Old Delhi
# term: gt_term_kabootarbazi
Looking down from the edge of the courtyard, the city lay at your feet. Roofs, laundry on drying lines, water tanks, a flock of circling pigeons.
# speaker: heroine
# reaction: heroine,surprised,sparkle
# voice: gt_delhi_jama_masjid_guide_002
We only climbed some steps, but I feel like I can see all of Old Delhi.
# speaker: narrator
# se: bicycle_bell
# term: gt_term_cycle_rickshaw
# term: gt_term_kebab
When the visit was over, you went down the long steps again. At the bottom of the steps was a different world. Smoke from grilled meat, the calls of sellers, bells on cycle rickshaws.
# speaker: narrator
# item_out: gt_delhi_kamla_memo 4
{heroine_name} took out the scrap of cardboard. The fourth line.
# speaker: heroine
# reaction: heroine,worried,gloom
# local_word: gt_delhi_word_nihari
# term: gt_term_nihari
# voice: gt_delhi_jama_masjid_guide_003
They say nihari is a breakfast stewed slowly all night. ...Breakfast time is already over. We're completely late.
# speaker: narrator
# emotion: worried
She was truly frustrated and peeked into the pots along the street one by one. In every pot, you could already see the bottom.
# speaker: heroine
# voice: gt_delhi_jama_masjid_guide_004
Should we come again tomorrow morning? ...I'd like to say that, but tomorrow morning we might be in another city.
# speaker: narrator
Just then, a sweet smell drifted from the back of an alley. It wasn't food. It was a smell like flowers, like wood, a little smoky.
# speaker: heroine
# emotion: smile
# voice: gt_delhi_jama_masjid_guide_005
# photo: gt_album_d035 # photo_caption: A sweet smell from the back of an alley
Can we stop by for a moment? Instead of food, just for the smell.
-> END

::: battle gt_delhi_main_jama_masjid_battle
title: One Bottle of Rain
description: In a lane below Jama Masjid, you are made the "customer" in a bet to save a perfume shop. You are told to leave if you buy out of pity.
landmark: delhi_jama_masjid
enemy_name: Hameed
enemy_title: Old man selling scents in the lane for sixty years
enemy_description: He has kept selling attar (perfume oil) at the foot of the mosque. He says a discount is pity, and he will not lower the price by one rupee. He does not know why the young man next door wants to buy his shop.
quiz: gt_delhi_main_jama_masjid_quiz
background: gt_bg_delhi_jama_masjid
portrait: abstract
:::

// ───── バトル（本筋）。1本の流れ（「::: quiz」の欄でクイズ）。
// 【3】頭の札（結果を初めて記録したとき1回当たる）。足した札：香油（雨の匂いの小瓶）を受け取り、代金を払う。金額は案
=== gt_delhi_main_jama_masjid_battle ===
# scene: battle
# on_done: item gt_delhi_rain_attar
# on_done: money -300
# background: gt_bg_delhi_jama_masjid
# speaker: narrator
At the end of the mosque's long stairs, in an alley just wide enough for one person, {heroine_name} stopped.
# speaker: narrator
A sweet, slightly smoky smell. On the shelves of a small shop, dozens of small bottles of different-colored liquids were lined up.
# speaker: gt_delhi_jama_old_man
# unnamed
# term: gt_term_attar
# voice: gt_delhi_main_jama_masjid_battle_hamid_001
Attar. Flowers and wood, shut inside oil. Your wrist.
# speaker: narrator
An old man with a white beard dipped a glass rod in a bottle and drew one line on {heroine_name}'s wrist.
# speaker: enemy
# cutin: name
# voice: gt_delhi_main_jama_masjid_battle_hamid_002
I'm Hameed. For sixty years, I have sold perfume oil in this alley.
# speaker: heroine
# reaction: heroine,happy,sparkle
# voice: gt_delhi_main_jama_masjid_001
# photo: gt_album_d036 # photo_caption: One line of rose attar on the wrist # photo_with: gt_delhi_jama_old_man
Oh... It's rose, but not too sweet. I could smell it forever.
# speaker: gt_zoheb
# unnamed
# together: enemy gt_zoheb
# voice: gt_delhi_main_jama_masjid_battle_zoheb_001
A customer! Start the clock!
# speaker: narrator
A young man looked out from the next shop. Phone cases and chargers hung in front of his shop.
# speaker: enemy
# voice: gt_delhi_main_jama_masjid_battle_hamid_003
That's Zoheb from next door. Don't mind him. ...No, you will have to mind him.
# speaker: narrator
# photo: gt_album_d037 # photo_caption: “A customer! Start the clock!” # photo_with: gt_zoheb gt_delhi_jama_old_man
At the back of the shop, the long hand of an old pendulum clock moved forward with a click. Hameed's explanation was short.
# speaker: enemy
# voice: gt_delhi_main_jama_masjid_battle_hamid_004
This one told me to sell the shop. I said no. Then he came to me with a bet.
# speaker: gt_zoheb
# cutin: name
# voice: gt_delhi_main_jama_masjid_battle_zoheb_013
If a foreign tourist buys attar within one hour, I stay away for one year.
# speaker: gt_zoheb
# voice: gt_delhi_main_jama_masjid_battle_zoheb_014
If nobody buys, the old man sells the shop. Tourists only buy phone cases.
# speaker: heroine
# reaction: heroine,surprised_big,interrobang
# voice: gt_delhi_main_jama_masjid_002
What? So I'm... the judge?
# speaker: enemy
# voice: gt_delhi_main_jama_masjid_battle_hamid_005
I'll say this first. If you buy because you feel sorry for me, please leave. A scent sold out of pity fades fast.
# speaker: narrator
The way out was blocked. “Because I feel sorry for him” was not allowed. {heroine_name} looked back and forth between the smell on her wrist and the old man's face.
# speaker: enemy
# voice: gt_delhi_main_jama_masjid_battle_hamid_006
This shop stands at the foot of the mosque that looks over the world. That's what the name means.
# speaker: gt_zoheb
# voice: gt_delhi_main_jama_masjid_battle_zoheb_003
That's the old man's made-up story again.
# speaker: narrator
Zoheb laughed. Hameed didn't laugh. He waited for your answer.

::: quiz gt_delhi_jama_world_view_name
difficulty: easy
question: The old perfume seller says the mosque's name was Masjid-i-Jahan Numa. What does the name mean?
answer: A mosque next to the river of the moon.
answer: A mosque only for travellers from far away.
answer: A mosque that can see the whole world.
correct: 3
hint: The mosque was built on a small hill in the city. When you climb all the stairs, what can you see?
right: Shah Jahan built this mosque on a small hill a little away from the fort. Its name means "the mosque that looks over the world."
wrong: Masjid-i-Jahan Numa means "the mosque that looks over the world." It was built on a small hill, and a long flight of stairs still leads up from the street.
:::

# background: gt_bg_delhi_jama_masjid
{ quiz_correct:
    # speaker: narrator
    Zoheb's eyes went wide.
    # speaker: gt_zoheb
    # voice: gt_delhi_main_jama_masjid_battle_zoheb_004
    ...Is that right?
    # speaker: enemy
    # voice: gt_delhi_main_jama_masjid_battle_hamid_007
    In sixty years here, I have never made up a story. The only thing I make bigger is the scent.
- else:
    # speaker: enemy
    # voice: gt_delhi_main_jama_masjid_battle_hamid_008
    The mosque that looks over the world. Because we built it on a hill. ...It's not a made-up story.
    # speaker: narrator
    Zoheb shrugged.
    # speaker: gt_zoheb
    # voice: gt_delhi_main_jama_masjid_battle_zoheb_005
    Even if the name is grand, no customers come.
}
# speaker: narrator
# se: cork_pop
Hameed pulled the stopper from another bottle.
# speaker: narrator
The glass rod drew one more line on {heroine_name}'s wrist. This time, the smell was not a flower.
# speaker: heroine
# reaction: heroine,surprised,question
# voice: gt_delhi_main_jama_masjid_003
...Huh. Is this rain? The smell of dry ground when it starts to fall.
# speaker: enemy
# local_word: gt_delhi_word_mitti
# term: gt_term_mitti_attar
# voice: gt_delhi_main_jama_masjid_battle_hamid_009
Mitti. We bake earth and shut it in. The first rain at the end of summer.
# speaker: narrator
# photo: gt_album_d038 # photo_caption: The smell of rain, mitti
{heroine_name} kept her wrist near her nose and didn't move for a while. Zoheb cut in from his shop front.
# speaker: gt_zoheb
# voice: gt_delhi_main_jama_masjid_battle_zoheb_006
Everybody says that, that it smells good. And then they don't buy. This street isn't a perfume street anymore. It's a charger street.
# speaker: enemy
# voice: gt_delhi_main_jama_masjid_battle_hamid_010
This street has come through worse times. So has that mosque.
# speaker: gt_zoheb
# voice: gt_delhi_main_jama_masjid_battle_zoheb_007
Here it comes, the old story.
# speaker: narrator
Hameed pointed with his chin at the stairs at the end of the alley.
# speaker: enemy
# voice: gt_delhi_main_jama_masjid_battle_hamid_011
After 1857, what happened to that mosque? Do you know?

::: quiz gt_delhi_jama_after_1857
difficulty: medium
question: What happened to the Jama Masjid after the fighting of 1857?
answer: British soldiers took it. People asked for it for five years, and then they got it back.
answer: Someone sold it to a rich trader, and it became a market with a roof.
answer: People took it to pieces and built it again on another hill outside the city.
correct: 1
hint: After the uprising, the British army stopped prayers there, and some even suggested pulling the mosque down. Even so, the mosque is here today.
right: After 1857, British troops occupied the mosque and stopped prayers. Pulling it down or turning it into a church was even discussed. After many petitions from Muslim residents, it was returned in November 1862.
wrong: It was neither sold nor moved. British troops occupied it and stopped prayers, and five years later, in 1862, the residents' petitions worked and it was returned.
:::

# background: gt_bg_delhi_jama_masjid
{ quiz_correct:
    # speaker: enemy
    # voice: gt_delhi_main_jama_masjid_battle_hamid_012
    That's right. It was taken away for five years. It came back because the people of the town asked again and again. Being stubborn is this town's strength.
- else:
    # speaker: enemy
    # voice: gt_delhi_main_jama_masjid_battle_hamid_013
    British soldiers took it for five years, and it came back because of the townspeople's petition. Being stubborn is this town's strength.
}
# speaker: narrator
# se: phone_ring
Just then, Zoheb's phone rang. He looked at the screen and moved away to the corner of the alley.
# speaker: narrator
# photo: gt_album_d039 # photo_caption: A phone call at the alley corner # photo_with: gt_zoheb
Even though he lowered his voice, in the narrow alley you could hear everything.
# speaker: gt_zoheb
# voice: gt_delhi_main_jama_masjid_battle_zoheb_008
Yes, Asad. ...Not yet. Dad is stubborn. Yes, I haven't talked about the room in Dubai yet either.
# speaker: heroine
# emotion: serious
# voice: gt_delhi_main_jama_masjid_004
...Asad?
# speaker: narrator
# emotion: serious
When Zoheb came back, he saw {heroine_name}'s face and let out a breath as if giving up. He spoke in a voice Hameed couldn't hear.
# speaker: gt_zoheb
# voice: gt_delhi_main_jama_masjid_battle_zoheb_015
He's the old man's son. He lives in Dubai.
# speaker: gt_zoheb
# voice: gt_delhi_main_jama_masjid_battle_zoheb_016
He wants to take his father to live with him, but he says Dad won't move as long as the shop is here.
# speaker: gt_zoheb
# voice: gt_delhi_main_jama_masjid_battle_zoheb_017
So I play the buyer. And the bet too, I made it up so that he can accept it even if he loses.
# speaker: gt_zoheb
# voice: gt_delhi_main_jama_masjid_battle_zoheb_010
I don't want the shop. When I was a kid, I spent every winter here, smelling the oils.
# speaker: heroine
# emotion: worried
# voice: gt_delhi_main_jama_masjid_005
...Did Hameed himself say he wants to go to Dubai?
# speaker: narrator
Zoheb didn't answer. He looked like someone who didn't know the answer.
# speaker: narrator
At the back of the shop, Hameed was turning the pages of an old ledger. He kept talking, as if to himself.
# speaker: enemy
# voice: gt_delhi_main_jama_masjid_battle_hamid_014
In the evening in the month of fasting, the whole street waited for the signal from the mosque. Just before it, my father sold attar to the men going to prayer.

::: quiz gt_delhi_jama_ramzan_signal
difficulty: medium
question: During Ramzan, people hear news from one of the mosque's pavilions. What is the news?
answer: The winners of the street's perfume contest this year.
answer: The time to stop the fast and eat.
answer: The names of new shops that can open near the mosque.
correct: 2
hint: On an evening in the fasting month, the whole street is waiting for a signal from the mosque.
right: During the fasting month of Ramzan, the time to end the day's fast is announced from one of the mosque's pavilions. People in the street wait for the signal and then begin to eat.
wrong: What is announced is the time to end the day's fast. On an evening in the fasting month, the street gets its meal ready and waits for the signal.
:::

# background: gt_bg_delhi_jama_masjid
{ quiz_correct:
    # speaker: enemy
    # voice: gt_delhi_main_jama_masjid_battle_hamid_015
    Yes, the time to end the fast. Just before the signal, the street smells the best. Fried food, perfume oil, and people's sweat.
- else:
    # speaker: enemy
    # voice: gt_delhi_main_jama_masjid_battle_hamid_016
    The time to end the fast. Just before the signal, the street smells the best. Fried food, perfume oil, and people's sweat.
}
# speaker: narrator
# term: gt_term_iftar
Zoheb gave a small laugh.
# speaker: gt_zoheb
# voice: gt_delhi_main_jama_masjid_battle_zoheb_011
My dad bought the same bottle here every year at that time.
# speaker: narrator
# photo: gt_album_d040 # photo_caption: Picking up the small bottle of mitti
While they talked, the long hand of the clock had moved a long way. Only a few minutes were left in the bet's hour. {heroine_name} picked up the small bottle of mitti.
# speaker: heroine
# emotion: serious
# voice: gt_delhi_main_jama_masjid_006
I'll buy this. Because I want the smell of rain. ...But please don't count it as winning the bet.
# speaker: enemy
# voice: gt_delhi_main_jama_masjid_battle_hamid_017
What do you mean?
# speaker: heroine
# voice: gt_delhi_main_jama_masjid_007
About the shop, I think you should decide by talking with your son, not by a bet. Directly, without going through Zoheb.
# speaker: narrator
The old man's eyes turned to the young man next to him. Zoheb didn't run away.
# speaker: gt_zoheb
# voice: gt_delhi_main_jama_masjid_battle_zoheb_012
...It was all something Asad asked me to do, old man.
# speaker: enemy
# reaction: enemy,anger
# voice: gt_delhi_main_jama_masjid_battle_hamid_018
...That Asad. If he has something to say, he can call me himself. Don't use the young punk next door.
# speaker: narrator
He was angry. But the hand that closed the ledger was a little slower than before.
{
- battle_score == 3:
    # speaker: enemy
    # voice: gt_delhi_main_jama_masjid_battle_hamid_019
    You learned the story of this town before the scent. A customer like that makes the scent last long.
- battle_score == 2:
    # speaker: enemy
    # voice: gt_delhi_main_jama_masjid_battle_hamid_020
    A customer who goes home remembering two stories of this town is a good one. The third can wait until next time.
- else:
    # speaker: enemy
    # voice: gt_delhi_main_jama_masjid_battle_hamid_021
    You can learn the stories again. You've already learned the scent, haven't you?
}
# speaker: narrator
# term: gt_term_rupee
# photo: gt_album_d041 # photo_caption: Not one rupee off, a small bottle in a cloth bag # photo_with: gt_delhi_jama_old_man
When you paid, Hameed didn't give a single rupee off.
# speaker: enemy
# voice: gt_delhi_main_jama_masjid_battle_hamid_022
A discount would be pity.
# speaker: narrator
# item_show: gt_delhi_rain_attar
Hameed put the small bottle in a little cloth bag and placed it in {heroine_name}'s hand.
# speaker: narrator
# se: phone_keypad
# leave: enemy
# leave: gt_zoheb
As you left the shop, behind you came the sound of someone pressing phone buttons. Slowly, one by one.
# speaker: narrator
Zoheb went back to his shop and rearranged the rows of chargers for no reason.
# speaker: heroine
# emotion: smile
# voice: gt_delhi_main_jama_masjid_008
# photo: gt_album_d042 # photo_caption: The smell of rain is still here
...The smell of rain is still here. When it rains in Japan, I think I'll remember this alley.
-> END
