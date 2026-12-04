INCLUDE modules.ink
-> DONE

// イティマード・ウッダウラ廟の場所のファイル（2026-11-10 に新しい書き方へ形を移した）。
// バトル（対決）は、このファイルの最後の knot。

::: landmark agra_itimad_tomb
name: Itimad-ud-Daulah's Tomb
description: A white tomb with colored stones set into it, standing on the quiet bank across the river. In the shade of a tree is a former teacher holding a petition.
image_asset: gt_img_agra_itimad_tomb
battle: gt_agra_main_itimad_tomb_battle
observation: false
clues:
:::

::: episode gt_agra_main_itimad_tomb
kind: episode
landmark: agra_itimad_tomb
battle: gt_agra_main_itimad_tomb_battle
title: Please Sign
description: Because you said "Baby Taj," a retired teacher presses you to sign her petition.
clear_title: Signing With Your Own Sentence
clear_description: You did not sign the exaggerated line. The short sentence you wrote instead was pinned at the top of the petition.
:::

// 観光案内。
=== gt_agra_itimad_tomb_guide ===
# scene: guide
# background: gt_bg_agra_itimad_tomb
# speaker: narrator
# term: gt_term_e_rickshaw
# term: gt_term_cow
When your electric rickshaw crossed the bridge over the Yamuna, the sounds of the town grew more distant. The road on the far bank was narrow, and a cow crossed it slowly.
# speaker: heroine
# reaction: heroine,smile,music
# voice: gt_agra_itimad_tomb_guide_001
# photo: gt_album_a032 # photo_caption: Just across one river
Just across one river, and it's suddenly quiet. The busy streets near the Taj feel like a lie.
# speaker: narrator
# term: gt_term_bhutta
At a stall in front of the gate, they sold water and roasted corn. There were hardly any customers.
# speaker: narrator
Through the gate, a white tomb sat at the back of the garden. It was much smaller than the Taj.
# speaker: narrator
But the walls were covered with patterns drawn in colored stone.
# speaker: heroine
# reaction: heroine,surprised,sparkle
# term: gt_term_parchin_kari
# voice: gt_agra_itimad_tomb_guide_002
# photo: gt_album_a033 # photo_caption: Flowers of stone, not paint
Oh... the patterns aren't paint. They're stones set into the wall. The flowers, the bottles, all of it is stone.
# speaker: narrator
# term: gt_term_jali
The closer you got, the finer the patterns became, and {heroine_name}'s steps grew smaller. In the windows were lattices made of stone.
# speaker: heroine
# voice: gt_agra_itimad_tomb_guide_003
# photo: gt_album_a034 # photo_caption: Stone that looks like lace
The light through the lattice makes patterns on the floor. It's stone, but it looks like lace.
# speaker: narrator
She opened her guidebook and looked for the entry on this tomb. Next to the heading, a nickname was written in small letters.
# speaker: heroine
# reaction: heroine,happy,music
# voice: gt_agra_itimad_tomb_guide_004
# photo: gt_album_a035 # photo_caption: The nickname “Baby Taj”
The nickname is “Baby Taj.” What a cute name. ...It does look like a small Taj.
# speaker: narrator
# term: gt_term_neem
# photo: gt_album_a036 # photo_caption: The white-haired woman under the neem tree # photo_with: gt_vimla
Under a neem tree in the corner of the garden, a white-haired woman sat with a cloth bag on her knees. You felt her eyes turn toward you.
-> END

::: battle gt_agra_main_itimad_tomb_battle
title: Please Sign
description: At Itimad-ud-Daulah's Tomb, you said "Baby Taj," and a former teacher pushes you to sign her petition. Of its three claims, only one is exaggerated.
landmark: agra_itimad_tomb
enemy_name: Ms. Vimla
enemy_title: The former teacher who wants to restore the tomb's honour
enemy_description: She taught Hindi for thirty-eight years. She is angry that this tomb is called "the Taj's baby." She has collected forty-two signatures over three years.
quiz: gt_agra_main_itimad_tomb_quiz
background: gt_bg_agra_itimad_tomb
portrait: abstract
:::

// ───── バトル（本筋）。1本の流れ（「::: quiz」の欄でクイズ）。
=== gt_agra_main_itimad_tomb_battle ===
# scene: battle
# background: gt_bg_agra_itimad_tomb
# speaker: narrator
# leave: enemy
In front of the tomb, {heroine_name} turned and looked up again at the colored stone patterns on the white walls.
# speaker: heroine
# reaction: heroine,happy,sparkle
# voice: gt_agra_main_itimad_tomb_001
It really does feel like a “Baby Taj.” It's cute, just like the name.
# speaker: gt_vimla
# unnamed
# leave: gt_vimla
# voice: gt_agra_main_itimad_tomb_battle_vimla_001
# photo: gt_album_a037 # photo_caption: “It is not a baby!” # photo_with: gt_vimla
It is not a baby!
# speaker: narrator
From the shade of the neem tree, a woman in a sari stood up.
# speaker: narrator
Her white hair was tied neatly, and a cloth bag hung from her shoulder.
# speaker: narrator
A bundle of papers stuck out of the bag.
# speaker: enemy
# cutin: name
# voice: gt_agra_main_itimad_tomb_battle_vimla_002
I'm Vimla. I was a Hindi teacher for thirty-eight years. Now I work to restore the honor of this tomb.
# speaker: heroine
# reaction: heroine,surprised,sweat
# voice: gt_agra_main_itimad_tomb_002
R-restore its honor...?
# speaker: enemy
# voice: gt_agra_main_itimad_tomb_battle_vimla_003
This tomb is nobody's baby. A daughter built it for her dead parents. And people call it “the Taj's baby.”
# speaker: narrator
Vimla pulled a sheet from the bundle and held it out on a clipboard, with a pen. It was a petition to the tourist office.
# speaker: narrator
It asked them to take “Baby Taj” off the information sign.
# speaker: enemy
# voice: gt_agra_main_itimad_tomb_battle_vimla_004
Please sign. Only your name and country are fine.
# speaker: heroine
# emotion: serious
# voice: gt_agra_main_itimad_tomb_003
Um... may I read it first?
# speaker: narrator
# photo: gt_album_a038 # photo_caption: A person who reads before signing # photo_with: gt_vimla
Vimla's hand stopped. With a teacher's eyes, she looked {heroine_name} over from head to toe.
# speaker: enemy
# voice: gt_agra_main_itimad_tomb_battle_vimla_005
A person who reads before signing is rare. ...Go ahead. I wrote three claims.
# speaker: narrator
The first claim: this tomb is not the Taj Mahal's baby. This one was built first.

::: quiz gt_agra_itimad_before_taj
difficulty: easy
question: The letter says, 'This tomb is not the Taj's baby. It came first.' Is that true?
answer: No. People built it as a small copy after the Taj was finished.
answer: Yes. It was finished about four years before work on the Taj Mahal started.
answer: Nobody knows. They were both built in the same year.
correct: 2
hint: This tomb was built between 1622 and 1628. Work on the Taj Mahal began after that.
right: Itimad-ud-Daulah's Tomb was built in 1622-28, and it was finished about four years before work on the Taj Mahal began. It is not the "Taj's baby." It is the older one.
wrong: This tomb was built in 1622-28 and finished about four years before work on the Taj Mahal began. It is not a small copy. It is a tomb that came first.
:::

# background: gt_bg_agra_itimad_tomb
{ quiz_correct:
    # speaker: enemy
    # em: senior
    # voice: gt_agra_main_itimad_tomb_battle_vimla_006
    Good. It's the world that called its senior a baby.
- else:
    # speaker: enemy
    # em: came first
    # voice: gt_agra_main_itimad_tomb_battle_vimla_007
    No. This tomb came first. It was already finished four years before work on the Taj began. The world has the order backward.
}
# speaker: narrator
The second claim was about the person who sleeps here.
# speaker: narrator
When {heroine_name} began to read “Itimad...,” Vimla spoke first.
# speaker: enemy
# voice: gt_agra_main_itimad_tomb_battle_vimla_008
# term: gt_term_itimad_ud_daula
Itimad-ud-Daulah is not a name. It's a title. It means “Pillar of the State.” Do you know what kind of man he was?
# speaker: heroine
# voice: gt_agra_main_itimad_tomb_004
Um... an important man, right?
# speaker: enemy
# reaction: enemy,sigh
# voice: gt_agra_main_itimad_tomb_battle_vimla_009
A man who became important. He wasn't important from the start. That's what matters.
# speaker: narrator
Vimla looked up at the tomb, like a teacher who lowers her voice at the part she most wants you to hear.

::: quiz gt_agra_itimad_who_lies_here
difficulty: medium
question: Who was Itimad-ud-Daulah? He is buried here with his wife.
answer: An important man from Persia. He came to the Mughal court and got one of the top jobs in the government.
answer: The man who later planned the Taj Mahal.
answer: A Rajput prince from Jaipur. He married a woman from the royal family.
correct: 1
hint: "Itimad-ud-Daulah" is not a name. It is a title, given to a man who came from a faraway land.
right: The man who rests here is Mirza Ghiyas Beg, a Persian noble from Khorasan. He came to the Mughal court in Akbar's time and rose to the top of the government. His daughter was the empress Nur Jahan.
wrong: The man who rests here is Ghiyas Beg, who came from Persia and rose to the top of the court. Itimad-ud-Daulah was his title, and his daughter Nur Jahan built this tomb for her parents.
:::

# background: gt_bg_agra_itimad_tomb
{ quiz_correct:
    # speaker: enemy
    # voice: gt_agra_main_itimad_tomb_battle_vimla_010
    That's right. He came from a faraway country and rose by his own strength. His daughter became an empress and built this for her parents. It's a good story, isn't it?
- else:
    # speaker: enemy
    # voice: gt_agra_main_itimad_tomb_battle_vimla_011
    # term: gt_term_nur_jahan
    He was a noble from Persia. He came to the court and rose to the very top by his own strength. His daughter was the empress Nur Jahan.
}
# speaker: heroine
# emotion: smile
# voice: gt_agra_main_itimad_tomb_005
So the ones who built it and the ones it was built for were both people who came here on their own feet.
# speaker: enemy
# voice: gt_agra_main_itimad_tomb_battle_vimla_021
You're getting it. The first tomb covered in white marble, the patterns of set stone, all of it came first here.
# speaker: enemy
# voice: gt_agra_main_itimad_tomb_battle_vimla_022
The Taj only made it bigger.
# speaker: narrator
The third claim was at the very bottom, in the biggest letters.
# speaker: narrator
# letter: note
# term: gt_term_nur_jahan
Empress Nur Jahan, who built this tomb, also took part in designing the Taj Mahal.
# speaker: narrator
{heroine_name}'s pen stopped on the paper. Vimla leaned in to look at her hand.
# speaker: enemy
# voice: gt_agra_main_itimad_tomb_battle_vimla_013
What's wrong? All three are facts. Sign it.

::: quiz gt_agra_itimad_unsupported_claim
difficulty: hard
question: Which idea in the letter has NO proof in history?
answer: It was the first Mughal tomb with white marble on the outside.
answer: Its pictures made of small coloured stones came before the same work at the Taj Mahal.
answer: Nur Jahan also designed the Taj Mahal.
correct: 3
hint: Two of the three claims are about this tomb itself. One adds a story about a different building.
right: Sources support that it was the first Mughal tomb covered in white marble and that its inlay came before the Taj's. But there is no record that Nur Jahan designed the Taj Mahal.
wrong: The claim with no support is "Nur Jahan also designed the Taj Mahal." The white marble and the inlay are two sure features of this tomb.
:::

# background: gt_bg_agra_itimad_tomb
{ quiz_correct:
    # speaker: heroine
    # emotion: serious
    # voice: gt_agra_main_itimad_tomb_006
    # term: gt_term_shah_jahan
    I think only the third one can't be checked in the sources. The Taj was Shah Jahan's building, right?
- else:
    # speaker: narrator
    While {heroine_name} hesitated, Vimla looked away on her own. She covered the third line with her finger, as if to hide it.
}
# speaker: enemy
# reaction: enemy,sweat
# voice: gt_agra_main_itimad_tomb_battle_vimla_014
# photo: gt_album_a039 # photo_caption: The pen that stopped, “I exaggerated” # photo_with: gt_vimla
...I know. I exaggerated.
# speaker: enemy
# voice: gt_agra_main_itimad_tomb_battle_vimla_015
Nobody reads it if I write only the truth. I've collected signatures for three years, and I have forty-two. I thought if I wrote it big, a few people might stop.
# speaker: heroine
# voice: gt_agra_main_itimad_tomb_007
But if you exaggerate one thing, people will doubt the other two. And they're true.
# speaker: narrator
Vimla stayed silent for a long time. She looked like a student who had been marked with a red pen.
# speaker: heroine
# voice: gt_agra_main_itimad_tomb_008
I can't sign this paper. ...But could I have a blank sheet?
# speaker: narrator
# photo: gt_album_a040 # photo_caption: One short, strong line on a blank sheet # photo_with: gt_vimla
{heroine_name} wrote a short line on the new paper and added her own name and country below it.
# speaker: narrator
# letter: card
A daughter built this tomb for her parents. Before the Taj Mahal.
# speaker: enemy
# voice: gt_agra_main_itimad_tomb_battle_vimla_016
...Your sentence is shorter and stronger. As a former Hindi teacher, it annoys me.
{
- battle_score == 3:
    # speaker: enemy
    # voice: gt_agra_main_itimad_tomb_battle_vimla_017
    Full marks. If you were in my class, I'd make you class president. ...The kind who argues with me all the time.
- battle_score == 2:
    # speaker: enemy
    # voice: gt_agra_main_itimad_tomb_battle_vimla_018
    Two out of three. Not bad. You noticed the part you got wrong because you read before you signed.
- else:
    # speaker: enemy
    # voice: gt_agra_main_itimad_tomb_battle_vimla_019
    Your score is low, but you read before you signed. That alone makes you the best in these three years.
}
# speaker: narrator
# photo: gt_album_a041 # photo_caption: The third line crossed out, and a pronunciation lesson # photo_with: gt_vimla
Vimla clipped the new paper on top of the petition.
# speaker: narrator
The third line, in the biggest letters, now had one line drawn through it with a ballpoint pen.
# speaker: enemy
# voice: gt_agra_main_itimad_tomb_battle_vimla_020
And you. Your “Itimad” just now was wrong. It-ti-maad. Now, repeat after me.
# speaker: heroine
# reaction: heroine,teasing,music
# voice: gt_agra_main_itimad_tomb_009
...The lesson has started.
-> END
