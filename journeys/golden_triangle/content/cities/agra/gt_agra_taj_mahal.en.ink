INCLUDE modules.ink
-> DONE

// タージ・マハルの場所のファイル（2026-11-10 に新しい書き方へ形を移した）。
// バトル（対決）と都市フィナーレは、このファイルの最後の knot。

::: landmark agra_taj_mahal
name: Taj Mahal
description: On the way along the water channel to the white tomb, there is a marble bench where a line forms for souvenir photos.
image_asset: gt_img_agra_taj_mahal
battle: gt_agra_main_taj_mahal_battle
observation: false
clues: gt_agra_clue_tavernier_tomb gt_agra_clue_moonlight_garden_dig gt_agra_clue_twenty_thousand gt_agra_clue_garden_marble
:::

::: clue gt_agra_clue_tavernier_tomb
landmark: agra_taj_mahal
kind: document
title: The oldest record: Tavernier
description: Tavernier, a French jeweler who visited Agra in 1665, wrote this in his travel book. “Shah Jahan began to build his own tomb on the other side of the river, but the plan was cut off by the war with his sons, and the present emperor, Aurangzeb, does not intend to finish it.” The story of the black tomb is said to come from this one sentence. But this record does not have the word "black."
:::

::: clue gt_agra_clue_moonlight_garden_dig
landmark: agra_taj_mahal
kind: document
title: The soil on this bank: the Mehtab Bagh survey
description: The Archaeological Survey of India and the Smithsonian in the USA spent seven years studying Mehtab Bagh (the Moonlight Garden) across from the Taj. What they found was not the foundation of a tomb but a garden with a raised octagonal pool. The survey said it was very likely a garden for viewing the Taj and its reflection in the water, and rejected the popular story that it was the planned site of a black marble tomb.
:::

::: clue gt_agra_clue_twenty_thousand
landmark: agra_taj_mahal
kind: document
title: The same travel book: twenty thousand people and twenty-two years
description: About the queen's tomb, Tavernier wrote that he saw its construction begin and end with his own eyes, and recorded that twenty thousand people worked without rest for twenty-two years. It is the same number as the "twenty thousand craftsmen" Anwar talks about. But he writes nothing about what happened to those hands afterward.
:::

::: clue gt_agra_clue_garden_marble
landmark: agra_taj_mahal
kind: document
title: The same travel book: marble on the garden paths
description: According to Tavernier, in the garden of the Taj, white and black marble was laid where gravel would be laid in Europe. Black stone was used in the white tomb's garden from the start.
:::

::: episode gt_agra_main_taj_mahal
kind: episode
landmark: agra_taj_mahal
battle: gt_agra_main_taj_mahal_battle
title: Guard of the Bench
description: At the famous bench at the Taj Mahal, you are asked to hold a spot for a marriage proposal.
clear_title: The Ring, Another Time
clear_description: What the girlfriend disliked was not the Taj, but never being asked. No ring came out. Only the two pretend lovers sat on the famous bench.
:::

// 観光案内。
=== gt_agra_taj_mahal_guide ===
# scene: guide
# background: gt_bg_agra_taj_mahal
# speaker: narrator
# term: gt_term_taj_electric_bus
# photo: gt_album_a007 # photo_caption: A family eating sweets in the bag check line
Cars can't go in front of the Taj Mahal.
# speaker: narrator
You two changed to a small electric bus and joined the line for the bag check.
# speaker: narrator
The family ahead was quickly eating the sweets they couldn't take inside.
# speaker: heroine
# reaction: heroine,teasing,music
# voice: gt_agra_taj_mahal_guide_001
They're eating it all here! I'll follow their example and get all my feelings ready.
# speaker: narrator
You passed through the big red sandstone gate. Beyond the dark arch, a square of white showed.
# speaker: narrator
# photo: gt_album_a008 # photo_caption: White spilling out past the gate arch # photo_show: large
# term: gt_term_makrana_marble
With every step, the white spilled out past the arch. With the last step, the whole thing appeared.
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
# pause: 700
# voice: gt_agra_taj_mahal_guide_002
...Oh.
# speaker: narrator
# emotion: surprised
# photo: gt_album_a009 # photo_caption: Standing still: “...Oh.”
{heroine_name} stopped, and for a while she said nothing.
# speaker: heroine
# emotion: neutral
# voice: gt_agra_taj_mahal_guide_003
It's the same shape as in the photos. But it's not the same at all. ...It's huge, but it looks like it's floating.
# speaker: narrator
# photo: gt_album_a010 # photo_caption: The upside-down Taj trembling in the water
A straight channel of water ran all the way to the building. On the water, another Taj trembled upside down.
# speaker: narrator
# term: gt_term_diana_bench
Halfway along the channel was a white marble bench. A long line for souvenir photos stretched in front of it.
# speaker: heroine
# reaction: heroine,smile,question
# voice: gt_agra_taj_mahal_guide_004
# photo: gt_album_a011 # photo_caption: A line of couples at the bench
That's the bench you always see in photos. Everyone takes a picture there. ...Almost everyone in line is a couple.
# speaker: narrator
At the side of the line, a young man kept pressing his chest pocket, looking around for someone.
# speaker: heroine
# voice: gt_agra_taj_mahal_guide_005
# photo: gt_album_a012 # photo_caption: A young man more nervous than the building # photo_with: gt_nikhil
That man looks more nervous than the building.
-> END

::: battle gt_agra_main_taj_mahal_battle
title: Guard of the Bench
description: At the famous bench at the Taj Mahal, you are asked to take a spot by pretending to be a couple, for a proposal plan.
landmark: agra_taj_mahal
enemy_name: Nikhil
enemy_title: The bank worker who proposes with thirty slides
enemy_description: A bank worker from Lucknow. He turned the steps of the proposal he decided on three months ago into thirty slides. He showed them to his mother, but not one to his girlfriend.
quiz: gt_agra_main_taj_mahal_quiz
background: gt_bg_agra_taj_mahal
portrait: abstract
:::

// ───── バトル（本筋）。1本の流れ（「::: quiz」の欄でクイズ）。
=== gt_agra_main_taj_mahal_battle ===
# scene: battle
# background: gt_bg_agra_taj_mahal
# speaker: narrator
# leave: enemy
# term: gt_term_diana_bench
You two joined the line for photos at the white marble bench. About twenty people were ahead of you.
# speaker: narrator
The young man from before jumped out in front of {heroine_name}. Sweat on his forehead. He kept pressing his chest pocket with his hand.
# speaker: gt_nikhil
# unnamed
# voice: gt_agra_main_taj_mahal_battle_nikhil_001
# photo: gt_album_a013 # photo_caption: “Please keep that bench for ten minutes!” # photo_with: gt_nikhil
Please, I need a favour! Please keep that bench for ten minutes!
# speaker: heroine
# reaction: heroine,surprised,interrobang
# voice: gt_agra_main_taj_mahal_001
K-keep it?
# speaker: enemy
# cutin: name
# voice: gt_agra_main_taj_mahal_battle_nikhil_013
I'm Nikhil. I'm a bank clerk in Lucknow.
# speaker: enemy
# voice: gt_agra_main_taj_mahal_battle_nikhil_014
My girlfriend Tanvi is waiting in the toilet line right now.
# speaker: enemy
# voice: gt_agra_main_taj_mahal_battle_nikhil_015
When she comes back, I'm going to take out the ring on that bench. I decided three months ago.
# speaker: enemy
# voice: gt_agra_main_taj_mahal_battle_nikhil_003
My friend was going to wait in line and take our photo, but he couldn't come. If I get in line now, she'll come back before I reach the bench.
# speaker: enemy
# voice: gt_agra_main_taj_mahal_battle_nikhil_004
Could you two sit on the bench and take your time with photos, like a couple? When she comes back, please change places with us.
# speaker: heroine
# reaction: heroine,shy,blush
# voice: gt_agra_main_taj_mahal_002
Us? There? Together? ...Take our time?
# speaker: narrator
# photo: gt_album_a014 # photo_caption: Thirty slides, a red circle on the seventh # photo_with: gt_nikhil
Nikhil showed his phone. His proposal plan was thirty slides. On the seventh slide, a photo of the bench with a red circle.
# speaker: heroine
# reaction: heroine,exasperated,sweat
# voice: gt_agra_main_taj_mahal_003
You even made slides... O-okay. We'll take our time.
# speaker: narrator
# photo: gt_album_a015 # photo_caption: The most romantic bench in the world, fixing her hair three times # photo_show: small
When your turn in line came, you two sat side by side on the bench. The eyes behind you hurt. {heroine_name} fixed her hair three times for no reason.
# speaker: narrator
# together: enemy gt_tanvi
# photo: gt_album_a016 # photo_caption: Tanvi, her face saying she understood everything # photo_with: gt_nikhil gt_tanvi
Earlier than planned, a woman in a green kurta came back. It was Tanvi.
# speaker: narrator
She looked at the two on the bench, at her sweating boyfriend, and at his chest pocket, one by one. Her face said she understood everything.
# speaker: narrator
Nikhil began his rehearsed speech. It started with the story of this white tomb that an emperor built for his late wife.
# speaker: enemy
# voice: gt_agra_main_taj_mahal_battle_nikhil_005
# term: gt_term_shah_jahan
Shah Jahan loved Mumtaz so much that...
# speaker: narrator
Tanvi quietly cut in.
# speaker: gt_tanvi
# cutin: name
# voice: gt_agra_main_taj_mahal_battle_tanvi_001
# term: gt_term_mumtaz_mahal
Hey, Nikhil. Do you know where and how Mumtaz died?

::: quiz gt_agra_taj_mumtaz_last_journey
difficulty: easy
question: Tanvi asks Nikhil where and how Mumtaz Mahal died. What is the answer?
answer: Quietly in her palace in Agra, when she was very old.
answer: In Burhanpur, in the Deccan, when she was having a baby. She was travelling with Shah Jahan's army.
answer: In an accident while hunting near the Yamuna river.
correct: 2
hint: Mumtaz went with her husband on his campaigns, even while she was often expecting a baby.
right: Mumtaz Mahal died in 1631 in Burhanpur, in the Deccan, during childbirth. Even with her many pregnancies, she travelled with Shah Jahan on his campaigns.
wrong: She died in 1631 in Burhanpur, on a campaign, while giving birth. Sources differ on whether the child was her thirteenth or fourteenth.
:::

# background: gt_bg_agra_taj_mahal
{ quiz_correct:
    # speaker: narrator
    Tanvi nodded.
    # speaker: gt_tanvi
    # voice: gt_agra_main_taj_mahal_battle_tanvi_002
    Right. On a war trip, in childbirth. Even the sources can't agree which child it was: thirteenth, fourteenth. That many times.
- else:
    # speaker: narrator
    Tanvi shook her head.
    # speaker: gt_tanvi
    # voice: gt_agra_main_taj_mahal_battle_tanvi_003
    Burhanpur. She followed her husband's campaign, and died in the middle of childbirth. Even the sources can't agree which child it was: thirteenth, fourteenth.
}
# speaker: enemy
# reaction: enemy,sweat
# voice: gt_agra_main_taj_mahal_battle_nikhil_006
B-but he loved her so much that he built this place right away...
# speaker: narrator
Tanvi looked up at the white dome. She didn't raise her voice. It was as if she had decided the order of what to say long ago.
# speaker: gt_tanvi
# voice: gt_agra_main_taj_mahal_battle_tanvi_004
It wasn't right away. Where do you think her first tomb was?
# speaker: narrator
On the bench, {heroine_name} could not move. If she stood up, Nikhil's plan would end. If she stayed seated, she had the best seat for their fight.

::: quiz gt_agra_taj_first_grave
difficulty: medium
question: 'He built this for her at once,' says Nikhil. Where did they first bury Mumtaz Mahal?
answer: In a garden with walls at Burhanpur, for some months. Then they brought her body to Agra.
answer: Right under the big dome of the Taj Mahal, on the day she died.
answer: In her family's home town in Persia.
correct: 1
hint: The place where she died and Agra were hundreds of kilometres apart.
right: Her body was first buried for a while in a garden called Zainabad in Burhanpur. In December 1631 it was dug up and carried to Agra. The tomb we see today was built after that.
wrong: Her first tomb was a walled garden in Burhanpur. Some months later her body was taken to Agra, and then work on the tomb went ahead.
:::

# background: gt_bg_agra_taj_mahal
{ quiz_correct:
    # speaker: gt_tanvi
    # voice: gt_agra_main_taj_mahal_battle_tanvi_005
    Right. They buried her there for a while in a faraway garden, and many months later she was brought here.
- else:
    # speaker: gt_tanvi
    # voice: gt_agra_main_taj_mahal_battle_tanvi_006
    She was buried for a while in a garden in Burhanpur. She was brought here many months later.
}
# speaker: enemy
# voice: gt_agra_main_taj_mahal_battle_nikhil_007
# term: gt_term_burhanpur
Tanvi... do you hate the Taj?
# speaker: gt_tanvi
# voice: gt_agra_main_taj_mahal_battle_tanvi_007
I love it. As a building, it's the best in the world. But being proposed to here is a different story.
# speaker: heroine
# emotion: serious
# voice: gt_agra_main_taj_mahal_004
...I understand a little. Because it's so beautiful, maybe there are things you don't want to put your own story next to.
# speaker: narrator
# emotion: surprised
# reaction: enemy,gloom
After saying it, {heroine_name} gasped. Nikhil's face sank one more step.
# speaker: heroine
# reaction: heroine,worried,sweat
# voice: gt_agra_main_taj_mahal_005
S-sorry. I don't mean to say Nikhil's three months were wrong...
# speaker: narrator
Tanvi pointed to the two red buildings, one on each side of the tomb, that looked exactly alike.
# speaker: gt_tanvi
# voice: gt_agra_main_taj_mahal_battle_tanvi_008
That one is the mosque. So what do you think the one on the other side, the identical one, was built for?

::: quiz gt_agra_taj_balancing_twin
difficulty: medium
question: Tanvi points to the building on the east side. It looks just like the mosque. Why did they build it?
answer: As a second mosque. One mosque was too small for all the people.
answer: As a home for the emperor's guards and their horses.
answer: As a copy of the mosque, so that both sides of the design look the same.
correct: 3
hint: The mosque on the west and the building on the east look exactly the same, like a mirror. What do you get when both sides match?
right: The building on the east was built as a copy of the mosque on the west, only to balance it. It was also a place for guests who gathered on Mumtaz's death anniversary.
wrong: The building on the east is a copy of the mosque, built to balance the whole design. The pool in front is also said to be a mirror image with no use of its own.
:::

# background: gt_bg_agra_taj_mahal
{ quiz_correct:
    # speaker: gt_tanvi
    # voice: gt_agra_main_taj_mahal_battle_tanvi_009
    Right. For balance. Because one exists, the other is needed. It's beautiful, but that's its only job.
- else:
    # speaker: gt_tanvi
    # voice: gt_agra_main_taj_mahal_battle_tanvi_010
    For balance. A copy of the mosque. It's beautiful, but it exists only for the other one.
}
# speaker: narrator
# term: gt_term_jawab
Tanvi turned to face Nikhil.
# speaker: gt_tanvi
# voice: gt_agra_main_taj_mahal_battle_tanvi_011
I don't want to be the one placed for the balance of someone else's plan.
# speaker: enemy
# voice: gt_agra_main_taj_mahal_battle_nikhil_008
A plan? I never...
# speaker: gt_tanvi
# voice: gt_agra_main_taj_mahal_battle_tanvi_012
Thirty slides. I haven't seen even one. Your mother has.
# speaker: narrator
# pause: 800
Silence. {heroine_name} finally put into words what had been bothering her all along.
# speaker: heroine
# voice: gt_agra_main_taj_mahal_006
# photo: gt_album_a017 # photo_caption: “It's that no one ever asked her. Right?” # photo_with: gt_nikhil gt_tanvi
What Tanvi hates isn't the Taj... It's that no one ever asked her. Right?
# speaker: narrator
Tanvi looked a little surprised, then slowly nodded.
# speaker: enemy
# voice: gt_agra_main_taj_mahal_battle_nikhil_009
...I should have asked. Where she wanted it, and how.
# speaker: narrator
Nikhil took his hand off his chest pocket. The ring box did not come out.
# speaker: gt_tanvi
# voice: gt_agra_main_taj_mahal_battle_tanvi_013
Next time, decide the place together with me. Then the answer will probably be the same.
{
- battle_score == 3:
    # speaker: enemy
    # voice: gt_agra_main_taj_mahal_battle_nikhil_010
    You gave Tanvi's answer to all three questions. ...Is no one on my side?
- battle_score == 2:
    # speaker: enemy
    # voice: gt_agra_main_taj_mahal_battle_nikhil_011
    Two were just as she said. Please cheer me up with the last one.
- else:
    # speaker: enemy
    # voice: gt_agra_main_taj_mahal_battle_nikhil_012
    You didn't know either. ...Good. I'm not the only one.
}
# speaker: narrator
From the line behind came a sound that was half applause, half complaint. The bench turn had run out long ago.
# speaker: narrator
# leave: enemy
# leave: gt_tanvi
# photo: gt_album_a018 # photo_caption: Toward the exit, not the bench, a little closer # photo_show: small # photo_with: gt_nikhil gt_tanvi
When you and {heroine_name} left the bench, Nikhil and Tanvi walked side by side, not to the bench but toward the exit.
# speaker: narrator
A little closer than before.
# speaker: heroine
# reaction: heroine,shy,blush
# voice: gt_agra_main_taj_mahal_007
# photo: gt_album_a019 # photo_caption: “Just pretending, though”
...Hey. We sat on the most romantic bench in the world. Just pretending, though.
-> END

::: episode gt_agra_finale
kind: city_finale
required_episodes: gt_agra_main_taj_mahal gt_agra_main_agra_fort gt_agra_main_itimad_tomb gt_agra_main_fatehpur_sikri
epilogue_story: gt_agra_epilogue
battle: gt_agra_finale_battle
title: The Best Story
description: A famous guide introduces you to the crowd as "newlyweds." A reasoning quiz to check where the tearful legend came from, using old records and the soil of this riverbank.
clear_title: The Story of Who Inherited the Hand
clear_description: You could say in public that you are not newlyweds. The guide will tell the old legend again tomorrow. But at the end, he says he will add the calligrapher's name and the story of the town outside the south gate.
:::

::: battle gt_agra_finale_battle
title: The Best Story
description: At the Taj Mahal, a famous guide introduces you to the audience as a "newlywed couple from Japan." Each time you break a tearful legend, he challenges you to make people cry with the true story.
scope: city_finale
city: agra
enemy_name: Anwar
enemy_title: The guide who makes people cry the most in Agra
enemy_description: He has told the story of the Taj for forty years. He believes the truth does not make people cry. He is the uncle of the hotel manager and knows guides all over town.
quiz: gt_agra_finale_quiz
background: gt_bg_agra_taj_mahal
portrait: abstract
format: C
:::

// ───── 都市フィナーレ。1本の流れ（「::: quiz」の欄でクイズ）。
// 【3】頭の札（結果を初めて記録したとき1回当たる）。足した札：アンワルの詫びのペーターを受け取る（アーグラのエピローグで食べ切る）
=== gt_agra_finale_battle ===
# scene: battle
# on_done: item gt_agra_anwar_petha
# background: gt_bg_agra_taj_mahal
# ambience: amb_crowd_outdoor
# speaker: narrator
Near the main gate of the Taj Mahal, an especially big crowd had gathered.
# speaker: narrator
In the middle stood an old guide in a white kurta, holding a cane with a silver handle.
# speaker: narrator
It's Anwar, a man who seemed to be a tour guest whispered to his companion. The guide who makes people cry the most in this town.
# speaker: narrator
It was the name on the business card. The uncle that Samir, the hotel manager, had recommended.
# speaker: enemy
# cutin: name
# voice: gt_agra_finale_battle_anwar_001
And on the day the last stone was laid, the emperor gave an order. So that nothing so great would ever be built again, cut off the hands of twenty thousand craftsmen.
# speaker: narrator
# photo: gt_album_a131 # photo_caption: The crowd around the guide who makes people cry the most # photo_with: gt_anwar
A sigh close to a scream rose from the crowd. A few people were really wiping their eyes.
# speaker: narrator
Anwar tapped his cane happily, looked around, and his eyes stopped on you.
# speaker: enemy
# voice: gt_agra_finale_battle_anwar_002
Oh, look! The newlywed couple from Japan, staying at my nephew's hotel. They came to swear their love at the monument of love!
# speaker: narrator
# se: applause
Applause broke out. The newlywed story that Samir had written in his notebook seemed to have gone through his uncle's mouth to all the guides in town.
# speaker: heroine
# reaction: heroine,surprised_big,interrobang
# voice: gt_agra_finale_001
# photo: gt_album_a132 # photo_caption: “The newlywed couple from Japan” # photo_with: gt_anwar
N-no! We're not newlyweds...!
# speaker: enemy
# voice: gt_agra_finale_battle_anwar_003
Look at her blush. In front of the Taj, everyone is honest about love.
# speaker: narrator
The laughter and applause grew louder. Each time, {heroine_name}'s words became part of the story.
# speaker: narrator
# recall: gt_album_d001
# emotion: serious
She pressed her lips together. In her head she heard what Kamla said from the car window on the last morning in Delhi.
# speaker: gt_kamla
# remembered
# recall: gt_album_d001
# reaction: heroine,serious
# voice: gt_agra_finale_battle_kamla_001
Say what you want to say in Agra too.
# speaker: heroine
# emotion: serious
# voice: gt_agra_finale_002
# photo: gt_album_a133 # photo_caption: Pressed lips, Kamla's words
...Anwar. That story about cutting off the craftsmen's hands. Is it true?
# speaker: narrator
The crowd turned to look at her all at once. Anwar's smile did not break.
# speaker: enemy
# voice: gt_agra_finale_battle_anwar_004
Young lady. In this town, everyone has told it this way for a long time. If you say it's wrong, can you prove it?

::: quiz gt_agra_finale_cut_hands
difficulty: easy
question: A guide says Shah Jahan cut off the workers' hands after they built the Taj Mahal. What do historians say?
answer: It is true. A court diary has the workers' names.
answer: There is no proof. It is an old story that many people tell.
answer: Only the main architect lost his hands. It was a punishment.
correct: 2
hint: People say the hands were cut off so the workers could never build another building like it. Is that written in any record?
right: There is no historical proof that the workers' hands were cut off. Historians say it is a legend that many people repeat.
wrong: No record supports this story, and historians call it a legend with no basis. There is also no record that only the architect was punished.
:::

# background: gt_bg_agra_taj_mahal
{ quiz_correct:
    # speaker: heroine
    # voice: gt_agra_finale_003
    There are no records. Historians say it's a legend with no evidence.
- else:
    # speaker: narrator
    A young man in the crowd, who looked like a student, said, looking at his phone.
    # speaker: gt_agra_finale_student
    # voice: gt_agra_finale_battle_agra_finale_student_001
    Historians say it's a legend with no records.
}
# speaker: narrator
# term: gt_term_cut_hands_legend
The crowd murmured. A few of the people who had wiped their eyes quickly put their handkerchiefs away.
# speaker: enemy
# voice: gt_agra_finale_battle_anwar_005
The truth doesn't make people cry. A guest who doesn't cry forgets the Taj. I have watched that for forty years.
# speaker: narrator
Anwar raised his cane.
# speaker: enemy
# voice: gt_agra_finale_battle_anwar_006
When the sun goes low, let's go to the garden on the far bank. The best story of today's tour, the last one, I will tell there.
# speaker: narrator
The tip of the cane pointed at you two. The newlyweds too, of course. Pushed by the guests' laughter, you missed your chance to say no.
# background: gt_bg_agra_mehtab_bagh_sunset
# tint: off
# ambience: amb_wind
# speaker: narrator
In the evening, the group crossed the river. The bank of Mehtab Bagh. The Taj, dyed by the sunset, stood in front of you across the river.
# speaker: enemy
# voice: gt_agra_finale_battle_anwar_026
The emperor planned to build a black Taj for himself on this bank.
# speaker: enemy
# voice: gt_agra_finale_battle_anwar_027
A white queen and a black emperor. Across the river, they were to gaze at each other forever.
# speaker: narrator
The crowd held its breath again. Anwar glanced at {heroine_name}. His eyes asked, What will you say this time?
# speaker: heroine
# voice: gt_agra_finale_battle_003
# photo: gt_album_a134 # photo_caption: The far bank at sunset, the Taj in front # photo_with: gt_anwar
Who first wrote about that black Taj?
# speaker: enemy
# term: gt_term_tavernier
# voice: gt_agra_finale_battle_anwar_028
The French jeweller, Tavernier.
# speaker: enemy
# voice: gt_agra_finale_battle_anwar_029
A man who saw the Taj being built with his own eyes, three hundred and sixty years ago.
# speaker: enemy
# voice: gt_agra_finale_battle_anwar_030
The number twenty thousand in the story of the cut hands is in that man's travel book too.
# speaker: narrator
Anwar tapped the earth at his feet lightly with the tip of his cane.
-> gt_agra_finale_battle_claim ->
// 手帳の資料をどこで得たかを一行で（2026-12-03）。推理クイズの資料は見つけていなくても読めるので、ここで手にした形にする。
# speaker: narrator
{heroine_name} opened her notebook. In it was a passage from Tavernier's travel book that she had found on her phone and copied, and notes from the riverside sign about the digs in this garden.
# speaker: heroine
# emotion: serious
# voice: gt_agra_finale_battle_004
What people long ago wrote, and what came out of this bank. I'll put them side by side in my notebook.
- (stop)
-> reasoning ->
{ evidence_result == "failure":
    # speaker: enemy
    # voice: gt_agra_finale_battle_anwar_031
    That's not about a black tomb. What did people long ago write about the far bank?
    # speaker: enemy
    # voice: gt_agra_finale_battle_anwar_032
    What came out of the soil of this bank? Those are the two things I want to hear.
    -> stop
}
# speaker: heroine
# voice: gt_agra_finale_battle_005
Tavernier's record only says that he began building his own tomb across the river. It never says black, not once.
# speaker: heroine
# voice: gt_agra_finale_battle_006
And some people dug this bank for many years.
# speaker: narrator
# photo: gt_album_a135 # photo_caption: A cane stopped on the soil # photo_with: gt_anwar
Anwar's cane stopped on the earth.

::: quiz gt_agra_finale_moonlight_garden
difficulty: medium
question: Look at the two records together. What can you say about the 'Black Taj' across the river?
answer: They kept black stones from the Taj garden for a second tomb.
answer: The oldest record does not call it black, and the place was a garden to look at the Taj.
answer: Twenty thousand workers built a black tomb, and then the river took it away.
correct: 2
hint: What do the oldest records say, and what do they not say? And what came out of the earth on this riverbank?
right: Tavernier, the source of the black tomb story, only wrote that Shah Jahan began to build his own tomb across the river. He did not write "black." And the digs on the far bank found a garden with a pool for looking at the Taj. Put the two together, and you can say the "Black Taj" cannot be found in the records or in the earth.
wrong: There is no record that the garden's black marble was saved for a second tomb, and no study says the river washed a tomb away. Tavernier does not write "black," and what came out of the ground across the river was a garden with a pool for looking at the Taj.
:::

# background: gt_bg_agra_mehtab_bagh_sunset
{ quiz_correct:
    # speaker: heroine
    # voice: gt_agra_finale_004
    What they found wasn't the base of a black tomb. It was a garden, for looking at the Taj and the Taj in the water.
    # speaker: enemy
    # voice: gt_agra_finale_battle_anwar_024
    ...Who added the black, I wonder. A guide before me? Or the one before him?
- else:
    # speaker: narrator
    On the sign at the bank, the result of the research was written. What they found was not the base of a tomb but a garden for looking at the Taj in the water.
    # speaker: enemy
    # voice: gt_agra_finale_battle_anwar_025
    It doesn't say black, then. ...It seems the old book helped my story only by half.
}
# speaker: narrator
# term: gt_term_black_taj
Anwar stayed silent for a while, leaning on his cane. Then he opened both arms to the crowd.
# speaker: enemy
# voice: gt_agra_finale_battle_anwar_033
Everyone, this young lady has broken two of my stories. So, I ask you.
# speaker: enemy
# voice: gt_agra_finale_battle_anwar_034
With your own true story, make these people cry.
# speaker: narrator
# photo: gt_album_a136 # photo_caption: In front of fifty pairs of eyes # photo_with: gt_anwar
The crowd pushed her to the front with applause. There was no way out. Fifty pairs of eyes were looking at her.
# speaker: heroine
# reaction: heroine,worried,sweat
# voice: gt_agra_finale_005
Me? I can't. Speaking in front of people...
# speaker: narrator
Her voice shook. But she did not step back.
# speaker: heroine
# emotion: serious
# voice: gt_agra_finale_006
...I'll try. Even if I'm bad at it, I'll tell a true story.
# speaker: enemy
# voice: gt_agra_finale_battle_anwar_009
Then I'll listen. If their hands were not cut, where did the craftsmen go after that?

::: quiz gt_agra_finale_builders_next
difficulty: medium
question: Many builders of the Taj Mahal were very good at their work. What did they do after it was finished?
answer: They went back to Persia and never came back to India.
answer: They stopped working. Nobody needed them anymore.
answer: They helped to build Shah Jahan's new capital city, Shahjahanabad, in Delhi.
correct: 3
hint: After the Taj, Shah Jahan built a new capital in Delhi. It was a city with the Red Fort and a great mosque.
right: It is said that the same craftsmen later helped to build Shah Jahan's new capital in Delhi, Shahjahanabad. It is the city of the Red Fort and the Jama Masjid. They could not have done that work with their hands cut off.
wrong: It is said that the craftsmen later helped to build the new capital, Shahjahanabad, in Delhi. Their skills did not end. They passed on to the next city.
:::

# background: gt_bg_agra_mehtab_bagh_sunset
{ quiz_correct:
    # speaker: heroine
    # voice: gt_agra_finale_battle_001
    To Delhi. The emperor's new capital. A city with a red fort and a big mosque.
    # speaker: heroine
    # voice: gt_agra_finale_battle_002
    ...We saw it in Delhi. Maybe those walls were made by the same hands.
- else:
    # speaker: narrator
    Anwar answered for her.
    # speaker: enemy
    # voice: gt_agra_finale_battle_anwar_010
    The new capital in Delhi. A red fort and a big mosque.
    # speaker: narrator
    Right after answering, Anwar closed his mouth in a hurry. It was too late.
    # speaker: heroine
    # voice: gt_agra_finale_008
    ...We saw it in Delhi. Maybe those walls were made by the same hands.
}
# speaker: narrator
# term: gt_term_shahjahanabad
The crowd became quiet. They were not crying. But they looked at the white building across the river with different faces than before.
# speaker: enemy
# voice: gt_agra_finale_battle_anwar_011
People don't cry for the story of nameless hands. People cry for a name.
# speaker: heroine
# voice: gt_agra_finale_009
There is a name. One person left his own name on the Taj.
# speaker: narrator
Anwar's eyebrows rose slightly. In forty years, no one had come at the story from this direction.

::: quiz gt_agra_finale_one_signature
difficulty: medium
question: One person's name is written among the words on the Taj Mahal's walls. Whose name is it?
answer: Shah Jahan's own name, above the main door.
answer: Amanat Khan's. He was the artist of the writing. It has the year 1638.
answer: The name of the leader of the stone workers, on Mumtaz's tomb.
correct: 2
hint: Beautiful writing decorates the walls. Only the man who wrote it was allowed to leave his own name.
right: The calligrapher Amanat Khan Shirazi, who wrote the inscriptions inside the tomb, left his signature with a date of 1048 AH (1638). He is said to be the only person allowed to sign his work at the Taj.
wrong: The signature belongs to the calligrapher Amanat Khan. In 1638 he finished the inscriptions inside and added his own name.
:::

# background: gt_bg_agra_mehtab_bagh_sunset
{ quiz_correct:
    # speaker: heroine
    # voice: gt_agra_finale_010
    # term: gt_term_amanat_khan
    The calligrapher Amanat Khan. The man who wrote the letters on the wall. He even wrote the date: 1638.
- else:
    # speaker: enemy
    # voice: gt_agra_finale_battle_anwar_012
    # term: gt_term_amanat_khan
    ...Amanat Khan. A calligrapher. Of course I knew. I just never told that story.
}
# speaker: narrator
# em: name
# photo: gt_album_a137 # photo_caption: Somewhere on the white wall, one person's name # photo_with: gt_anwar
A few people in the crowd narrowed their eyes at the Taj across the river. Somewhere on that white wall, there was one person's name.
# speaker: heroine
# voice: gt_agra_finale_011
And there is one more thing I want to say.
# speaker: narrator
{heroine_name} turned to face the crowd. Her ears were hot. Even so, her voice carried better than at first.
# speaker: heroine
# reaction: heroine,shy,blush
# photo: gt_album_a138 # photo_caption: “We will decide about ourselves, by ourselves.”
# voice: gt_agra_finale_battle_007
We are not newlyweds. ...But it is true that we came here together.
# speaker: heroine
# voice: gt_agra_finale_battle_008
We will decide about ourselves, by ourselves.
# speaker: narrator
# pause: 800
A moment of silence.
# speaker: narrator
# se: applause
Then applause burst out. It was a much warmer sound than the earlier applause.
# speaker: narrator
Anwar struck the ground with the tip of his cane and smiled wryly.
# speaker: enemy
# voice: gt_agra_finale_battle_anwar_035
I give up. ...Now it's my turn. Young lady, do you know where my house is?
# speaker: enemy
# voice: gt_agra_finale_battle_anwar_036
Outside the south gate of the Taj, in Taj Ganj. My family has lived there for seven generations.

::: quiz gt_agra_finale_taj_ganj
difficulty: hard
question: The guide's family lives in Taj Ganj, just outside the south gate of the Taj. What was Taj Ganj in the plan of the Taj Mahal?
answer: A place for the king to hunt. Ordinary people could not go in.
answer: A farm village. It was much older than the city of Agra.
answer: A market area with rooms for travelling traders. It was part of the Taj.
correct: 3
hint: From the very beginning, a place for travellers and merchants was planned outside the tomb's south gate.
right: Taj Ganj was a bazaar and caravanserai area outside the Taj Mahal's south gate. Part of the same plan as the tomb, it is now a town where people live.
wrong: Taj Ganj was not a hunting ground or an old farming village. It was a bazaar and caravanserai area outside the south gate, and part of the Taj complex.
:::

# background: gt_bg_agra_mehtab_bagh_sunset
{ quiz_correct:
    # speaker: heroine
    # term: gt_term_caravanserai
    # voice: gt_agra_finale_013
    Taj Ganj is a town of markets and caravanserais. It was part of the plan for the Taj from the start.
- else:
    # speaker: enemy
    # term: gt_term_caravanserai
    # voice: gt_agra_finale_battle_anwar_014
    Markets and caravanserais. A town built outside the south gate of the Taj from the very beginning. A town born together with the tomb.
}
# speaker: narrator
{heroine_name} moved her eyes from the white tomb across the river to Anwar's hand holding the cane.
# speaker: narrator
The hands people said were cut off, it is said, were not cut, and went to build the next capital.
# speaker: heroine
# bgm: touching_moments_four
# voice: gt_agra_finale_014
Anwar. I think the story that would make people cry the most today is yours.
# speaker: enemy
# voice: gt_agra_finale_battle_anwar_015
Mine?
# speaker: heroine
# voice: gt_agra_finale_015
Not the story of people whose hands were cut, but of people who inherited the hands. The story of a person who has lived seven generations in a town born with the Taj.
# speaker: narrator
# photo: gt_album_a139 # photo_caption: From white to grey, a hand holding a cane # photo_with: gt_anwar
Anwar did not answer. His fingers tightened a little on the cane. The sun set, and the Taj across the river turned from white to grey.
# speaker: enemy
# voice: gt_agra_finale_battle_anwar_016
...Tomorrow too, I will tell the story of the cut hands. The guests cry at that. A guest who cries comes back.
# speaker: heroine
# emotion: serious
# voice: gt_agra_finale_016
Yes. ...I thought you'd say that.
# speaker: enemy
# voice: gt_agra_finale_battle_anwar_017
But at the end, I will add one thing. The story of the calligrapher who left his name on the wall, and the story of the town outside the south gate.
{
- battle_score == 5:
    # speaker: enemy
    # voice: gt_agra_finale_battle_anwar_018
    All five were as you said. For the first time in forty years, my whole story was taken. ...It's annoying, but it was a good evening.
- battle_score >= 3:
    # speaker: enemy
    # voice: gt_agra_finale_battle_anwar_019
    I defended a few. But all the important parts, you took.
- else:
    # speaker: enemy
    # voice: gt_agra_finale_battle_anwar_020
    Your answers weren't even half right. Still, the guests were looking at you. That's what a story is.
}
# speaker: narrator
As they left, Anwar called his nephew Samir and said something short.
# speaker: narrator
# item_show: gt_agra_anwar_petha
# term: gt_term_petha
Then he held out a paper box to the two of you.
# speaker: enemy
# voice: gt_agra_finale_battle_anwar_021
# photo: gt_album_a140 # photo_caption: The apology petha # photo_with: gt_anwar
A sign of apology. Even if you're not newlyweds, you can eat sweets.
# speaker: heroine
# reaction: heroine,teasing,music
# voice: gt_agra_finale_017
...That I'll accept. I won't give in on that.
-> END

// 推理クイズC（証拠連結）の主張。battles/catalog.json の gt_agra_finale_battle の reasoning（roundIndex 1）が、1問目（1つ目のクイズの欄）の後にここを読む。
// 証拠は tourism/catalog.json のタージ・マハルの手がかり4つ。正しい組は、タヴェルニエの記録（「黒い」と書いていない）と、メヘターブ・バーグの調査（池のある庭）。
=== gt_agra_finale_battle_claim ===
# background: gt_bg_agra_mehtab_bagh_sunset
# speaker: enemy
# voice: gt_agra_finale_battle_claim_anwar_002
The black tomb was supposed to be built on this bank.
# speaker: enemy
# voice: gt_agra_finale_battle_claim_anwar_003
If you say it's wrong, show me one thing from the old records and one thing from the soil of this bank.
# speaker: enemy
# voice: gt_agra_finale_battle_claim_anwar_004
Put the two side by side and show me where my story is a lie.
->->
