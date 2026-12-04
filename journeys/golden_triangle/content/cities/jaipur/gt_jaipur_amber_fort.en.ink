INCLUDE modules.ink
-> DONE

// アンベール城の場所のファイル（2026-11-10 に新しい書き方へ形を移した）。
// バトル（対決）は、このファイルの最後の knot。

::: landmark jaipur_amber_fort
name: Amber Fort
description: A fort with walls that follow the hill. In a corner of the courtyard, a young painter is drawing the fort with a very fine brush.
image_asset: gt_img_jaipur_amber_fort
battle: gt_jaipur_main_amber_fort_battle
observation: false
clues:
:::

::: episode gt_jaipur_main_amber_fort
kind: episode
landmark: jaipur_amber_fort
battle: gt_jaipur_main_amber_fort_battle
title: The Copied Painting
description: The same print as the painting you bought at Amber Fort was on sale at the shop next door.
clear_title: A Name on the Back
clear_description: It was the souvenir shop that had copied it. You took back in public what you had said in public. On the back of the first painting you bought for yourself, the painter's name was written.
:::

// 観光案内。
=== gt_jaipur_amber_fort_guide ===
# scene: guide
# background: gt_bg_jaipur_amber_fort
# speaker: narrator
Amber Fort clung to the slope of a hill. Its honey-colored walls ran on along the ridge, as far as you could see.
# speaker: heroine
# reaction: heroine,surprised,exclamation
# voice: gt_jaipur_amber_fort_guide_001
# photo: gt_album_j006 # photo_caption: Walls Along the Ridge
The walls keep going up the mountain behind the fort. ...Like the Great Wall of China.
# speaker: narrator
At the top of the slope, you came out into a big courtyard. Beyond it, you could see a gate decorated with bright paintings. It was the gate to the king's private palace.
# speaker: heroine
# voice: gt_jaipur_amber_fort_guide_002
# photo: gt_album_j007 # photo_caption: A Gate Too Pretty to Walk Through
A gate is something you walk through. But when it's decorated this much, it feels like a waste to walk through.
# speaker: narrator
In a corner of the courtyard, there was a small stall.
# speaker: narrator
A young man had pinned paper to a board and was painting with a very fine brush.
# speaker: narrator
On a piece of paper the size of a palm, the whole fort was there.
# speaker: heroine
# reaction: heroine,happy,sparkle
# voice: gt_jaipur_amber_fort_guide_003
# photo: gt_album_j008 # photo_caption: A Brush Thin as an Eyelash # photo_with: gt_saleem
Wow... even the patterns on the gate are painted. This brush is as thin as an eyelash.
# speaker: narrator
The painter did not look up. He only said “hand-painted” and the price. {heroine_name} started to open her wallet, then stopped.
# speaker: heroine
# emotion: neutral
# voice: gt_jaipur_amber_fort_guide_004
...It's not a souvenir. It's not for someone else. I want it for myself.
# speaker: narrator
She said it as if telling herself, then paid. The painter wrapped the painting in thin paper and nodded once.
# speaker: heroine
# reaction: heroine,smile,music
# voice: gt_jaipur_amber_fort_guide_005
# photo: gt_album_j009 # photo_caption: A First Purchase for Myself # photo_with: gt_saleem
This might be the first time on this trip I've bought something for myself. ...My heart was beating a little.
# speaker: narrator
She put the package carefully in her bag, and the two of you walked toward the gate. Beside the gate, a big souvenir shop stood open.
-> END

::: battle gt_jaipur_main_amber_fort_battle
title: The Copied Painting
description: The same painting you bought at Amber Fort was lined up thirty times at the souvenir shop next door. The painter you doubted told you to put two of them side by side.
landmark: jaipur_amber_fort
enemy_name: Saleem
enemy_title: Painter who has painted in the courtyard for eight years
enemy_description: A miniature painter with a stall in the courtyard of Amber Fort. Before he paints, he sits in the place for days. He puts no captions on his work. If he did, he would write what is true.
quiz: gt_jaipur_main_amber_fort_quiz
background: gt_bg_jaipur_amber_fort
portrait: abstract
:::

// ───── バトル（本筋）。1本の流れ（「::: quiz」の欄でクイズ）。
// 【3】頭の札（結果を初めて記録したとき1回当たる）。足した札：細密画を受け取り、細密画（-900）と印刷の写し（-300）の代金を払う。金額は案
=== gt_jaipur_main_amber_fort_battle ===
# scene: battle
# on_done: item gt_jaipur_salim_miniature
# on_done: money -900
# on_done: money -300
# background: gt_bg_jaipur_amber_fort
# speaker: narrator
# term: gt_term_miniature
# leave: enemy
In front of the souvenir shop by the gate, {heroine_name} put her hand on the package in her bag. It was the miniature of this fort that she had just bought for herself at the stall in the courtyard.
# speaker: narrator
# photo: gt_album_j010 # photo_caption: Thirty Copies at the Shop Front
That same painting was lined up in the shop, thirty copies. The same picture. The same colors. A third of the price. Printed on glossy paper.
# speaker: heroine
# reaction: heroine,surprised,gloom
# voice: gt_jaipur_main_amber_fort_001
...The same picture. He said it was hand-painted.
# speaker: narrator
Her feet had already taken her back to the stall in the courtyard. The painter kept moving his brush without looking up.
# speaker: heroine
# emotion: serious
# voice: gt_jaipur_main_amber_fort_002
Excuse me. You said that painting was hand-painted, right? The shop over there had many of the same one.
# speaker: narrator
The shopkeepers at the other stalls glanced over. The painter's brush stopped.
# speaker: enemy
# cutin: name
# voice: gt_jaipur_main_amber_fort_battle_saleem_001
...I'm Saleem. I've been painting in this courtyard for eight years.
# speaker: narrator
He slowly raised his face. He did not shout. That made his voice colder.
# speaker: enemy
# voice: gt_jaipur_main_amber_fort_battle_saleem_002
Which one do you think copied which?
# speaker: heroine
# reaction: heroine,worried,sweat
# voice: gt_jaipur_main_amber_fort_003
That's... well...
# speaker: enemy
# voice: gt_jaipur_main_amber_fort_battle_saleem_003
You don't need to answer. It's written on your face. ...Bring one from over there. Put them side by side. Some things only a person who has seen the real place can paint.
# speaker: narrator
{heroine_name} went and bought a printed one, then put the two side by side. The first thing that caught the eye was the bright gate to the king's palace. The figure painted above it was different in the two pictures.

::: quiz gt_jaipur_amber_ganesh_gate
difficulty: easy
question: In one painting, there is a peacock above Amber's Ganesh Pol. The other painting has a different picture. What is really painted above this gate?
answer: A royal peacock. It is a sign of the queen's rooms.
answer: An elephant. It is taking the king to a battle.
answer: Lord Ganesha, a sign of good luck.
correct: 3
hint: Read the name of the gate once more.
right: Ganesh Pol is the entrance to the kings' private palace, and Lord Ganesha is painted above the gate as a sign of good luck. It is just as the gate's name says.
wrong: What is painted above the gate is Ganesha. Ganesh Pol means the gate of Ganesha. As the gate into the private palace, it carries a figure that brings good luck.
:::

# background: gt_bg_jaipur_amber_fort
{ quiz_correct:
    # speaker: heroine
    # voice: gt_jaipur_main_amber_fort_004
    # term: gt_term_ganesha
    # photo: gt_album_j011 # photo_caption: Side by Side # photo_with: gt_saleem
    Saleem's painting has Ganesha. ...Like the name of the gate. The one over there has a peacock.
- else:
    # speaker: enemy
    # voice: gt_jaipur_main_amber_fort_battle_saleem_004
    # term: gt_term_ganesha
    # photo: gt_album_j011 # photo_caption: Side by Side # photo_with: gt_saleem
    It's Ganesha. Ganesh Pol, the Gate of Ganesha. You can tell by reading the name. The other one has a peacock.
}
# speaker: narrator
# term: gt_term_ganesh_pol
The owner of the souvenir shop heard the noise and came over. He was a man with a big belly and a gold chain around his neck.
# speaker: gt_jaipur_amber_shopkeeper
# voice: gt_jaipur_main_amber_fort_battle_jaipur_amber_shopkeeper_001
What are you accusing us of? Ours is the original. Our artist painted it, and we printed it.
# speaker: enemy
# voice: gt_jaipur_main_amber_fort_battle_saleem_005
What is the artist's name?
# speaker: narrator
The shopkeeper did not answer and changed the subject. Saleem was no longer looking at him. He pointed to the next place with the end of his brush.
# speaker: enemy
# voice: gt_jaipur_main_amber_fort_battle_saleem_006
The Mirror Hall. Look at the ceiling.
# speaker: narrator
In both pictures, the Mirror Hall deep in the fort was painted in the corner, all the way up to the ceiling.
# speaker: narrator
On the printed one, the ceiling had gold stars. On Saleem's painting, the ceiling was filled with a mass of tiny dots.
# speaker: heroine
# voice: gt_jaipur_main_amber_fort_005
...Saleem, how many days did this take you to paint?
# speaker: enemy
# voice: gt_jaipur_main_amber_fort_battle_saleem_007
# photo: gt_album_j012 # photo_caption: Four Days in the Mirror Hall # photo_with: gt_saleem
I sat in the Mirror Hall for four days. The guards learned my face.

::: quiz gt_jaipur_amber_mirror_hall
difficulty: easy
question: In the copy, the ceiling of the Sheesh Mahal has gold stars on it. What is really on its walls and ceilings?
answer: Thousands of very small mirrors.
answer: Pieces of real gold from Persia.
answer: Pictures of the night sky by the court astronomers.
correct: 1
hint: "Sheesh" in "Sheesh Mahal" means glass or mirror.
right: The walls and ceilings of the Sheesh Mahal (Hall of Mirrors) are decorated with thousands of tiny mirrors. When light hits them, the whole room sparkles.
wrong: What covers the walls and ceiling is thousands of tiny mirrors. It is not sheets of gold or a painting of stars.
:::

# background: gt_bg_jaipur_amber_fort
{ quiz_correct:
    # speaker: heroine
    # em: mirrors
    # voice: gt_jaipur_main_amber_fort_006
    Thousands of tiny mirrors. That's why you painted dots. ...They're not stars. They're mirrors.
- else:
    # speaker: enemy
    # em: mirrors
    # voice: gt_jaipur_main_amber_fort_battle_saleem_008
    Mirrors. Thousands of small mirrors. They look like stars because the photo was blurry. That's proof he never saw the real place.
}
# speaker: narrator
# term: gt_term_sheesh_mahal
{heroine_name} understood now. The printed one was a photo of Saleem's painting, then printed. Only the parts that went blurry in the photo had been swapped for something else.
# speaker: narrator
It was you who had doubted him.
# speaker: heroine
# emotion: worried
# voice: gt_jaipur_main_amber_fort_007
I...
# speaker: enemy
# voice: gt_jaipur_main_amber_fort_battle_saleem_009
Not yet. Last, read the sign over there.
# speaker: narrator
Under the printed picture, an English caption was printed. It said the fort was built by the king who founded Jaipur.
# speaker: enemy
# voice: gt_jaipur_main_amber_fort_battle_saleem_010
I don't write captions on my paintings. If I write, I write what is true.

::: quiz gt_jaipur_amber_who_built
difficulty: medium
question: The words under the copy say, 'Built by the king who started Jaipur.' Which words are right?
answer: Built in 1727, at the same time as the new city of Jaipur.
answer: Raja Man Singh I asked for it to be built in 1592, long before Jaipur began.
answer: Built by the British as a summer home for army officers.
correct: 2
hint: Jai Singh II built the city of Jaipur. Amber Fort had stood here much earlier than that.
right: Amber Fort was built in 1592 by order of Man Singh I. It was more than a hundred years later that Jai Singh II built the new capital, Jaipur, on the plain.
wrong: The fort was built by Man Singh I in 1592, long before the city of Jaipur. The caption on the copy mixed up the two kings.
:::

# background: gt_bg_jaipur_amber_fort
{ quiz_correct:
    # speaker: heroine
    # voice: gt_jaipur_main_amber_fort_008
    # term: gt_term_man_singh
    The one who built the fort was Man Singh I. That was long before Jaipur existed. The caption over there mixes up two kings.
- else:
    # speaker: enemy
    # term: gt_term_man_singh
    # voice: gt_jaipur_main_amber_fort_battle_saleem_017
    Man Singh I had the fort built. That is more than a hundred years before Jaipur.
    # speaker: enemy
    # voice: gt_jaipur_main_amber_fort_battle_saleem_018
    They got the king wrong. ...Whoever painted it has never even been here.
}
# speaker: narrator
Before you noticed, the souvenir shop owner was gone. The other shopkeepers were watching you in silence.
# speaker: narrator
# photo: gt_album_j013 # photo_caption: Bowing Deeply # photo_with: gt_saleem
{heroine_name} turned to Saleem and bowed deeply.
# speaker: heroine
# emotion: serious
# voice: gt_jaipur_main_amber_fort_009
I'm sorry. I doubted you without checking. In front of everyone.
# speaker: enemy
# voice: gt_jaipur_main_amber_fort_battle_saleem_012
I accept your apology. ...But what you said out loud here just now can't be taken back.
# speaker: heroine
# voice: gt_jaipur_main_amber_fort_010
...Yes. So to take it back, I'll go and raise my voice one more time.
# speaker: narrator
She stood in front of the souvenir shop. To the tourists picking up the printed pictures, she said in a clear voice:
# speaker: heroine
# voice: gt_jaipur_main_amber_fort_011
# photo: gt_album_j014 # photo_caption: One More Time, Out Loud
The real painting is at the stall at the back of the courtyard. The person who painted it is still there.
# speaker: narrator
Some of the tourists looked at each other and started walking toward the courtyard.
# speaker: narrator
When {heroine_name} came back to the stall, Saleem had stopped his brush and was looking at you.
{
- battle_score == 3:
    # speaker: enemy
    # voice: gt_jaipur_main_amber_fort_battle_saleem_013
    You told them all apart. ...A painter's eye. Doubting me was also because you have an eye for seeing. You only turned it the wrong way.
- battle_score == 2:
    # speaker: enemy
    # voice: gt_jaipur_main_amber_fort_battle_saleem_014
    You told two apart. I told you the last one. That's fine. Trying to look matters more.
- else:
    # speaker: enemy
    # voice: gt_jaipur_main_amber_fort_battle_saleem_015
    I told you most of them. But in the end, you were the one who spoke up.
}
# speaker: narrator
Saleem took his painting from {heroine_name}'s hand and turned it over. With a thin brush, he wrote his name.
# speaker: enemy
# item_show: gt_jaipur_salim_miniature
# voice: gt_jaipur_main_amber_fort_battle_saleem_016
I write my name only when I can say it's my work. ...This one is yours.
# speaker: heroine
# reaction: heroine,smile,sparkle
# voice: gt_jaipur_main_amber_fort_012
# photo: gt_album_j015 # photo_caption: A Name on the Back # photo_with: gt_saleem
...It's the first painting I bought for myself. I'll remember that I doubted you, too, together with it.
-> END
